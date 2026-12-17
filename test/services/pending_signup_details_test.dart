import 'dart:async';
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/screen/app_config/app_config.dart';
import 'package:freelancer/services/pending_signup_details.dart';
import 'package:freelancer/services/user_private_details_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../support/qa_supabase.dart';

/// T-0228: date of birth + consent typed at sign-up are saved together on the
/// first session, survive an app restart (secure storage) and follow the
/// safety rules. Fake data only; the backend is an in-process mock.
/// Raw check of the secure storage entry (any email).
Future<bool> _held() => const FlutterSecureStorage()
    .containsKey(key: PendingSignupDetails.storageKey);

void main() {
  const email = 'qa-user@example.invalid'; // the harness' signed-in user
  Map<String, Object?>? row;
  late List<Map<String, dynamic>> writes;
  var failWrites = false;
  var switchDuringRead = false;

  setUpAll(() async {
    await initQaSupabase(
      signedIn: true,
      tables: {
        UserPrivateDetailsService.table: (request) {
          if (request.method == 'POST') {
            if (failWrites) throw Exception('offline');
            writes.add(jsonDecode(request.body) as Map<String, dynamic>);
            return null;
          }
          if (switchDuringRead) {
            switchDuringRead = false;
            // Another sign-out happens while the app waits for this read.
            unawaited(Supabase.instance.client.auth
                .signOut(scope: SignOutScope.local));
          }
          if (row == null) return null;
          return {...row!, 'user_id': qaSignedInUserId};
        },
      },
    );
  });

  setUp(() async {
    if (Supabase.instance.client.auth.currentUser == null) {
      await Supabase.instance.client.auth.recoverSession(qaSessionJson());
    }
    row = null;
    writes = [];
    failWrites = false;
    switchDuringRead = false;
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> hold({
    String forEmail = email,
    DateTime? dob,
    String consent = AppInfo.privacyConsentVersion,
    DateTime? now,
  }) =>
      PendingSignupDetails.hold(
        email: forEmail,
        dateOfBirth: dob ?? DateTime(1990, 5, 7),
        consentVersion: consent,
        now: now,
      );

  test('new user with an immediate session: date and consent saved together',
      () async {
    await hold();
    expect(await PendingSignupDetails.flushFor(email), isTrue);
    expect(writes, hasLength(1));
    expect(writes.single['date_of_birth'], '1990-05-07');
    expect(writes.single['consent_version'], AppInfo.privacyConsentVersion);
    // consented_at is set by the database trigger, never sent.
    expect(writes.single.containsKey('consented_at'), isFalse);
    expect(await _held(), isFalse);
  });

  test('email confirmed after an app restart: still saved', () async {
    await hold();
    // Restart: all in-memory state is gone, only the secure storage remains.
    final stored = await FlutterSecureStorage().readAll();
    expect(stored.keys, [PendingSignupDetails.storageKey]);
    FlutterSecureStorage.setMockInitialValues(stored);
    expect(await _held(), isTrue);
    expect(writes, isEmpty);

    expect(await PendingSignupDetails.flushFor(email.toUpperCase()), isTrue);
    expect(writes.single['date_of_birth'], '1990-05-07');
    expect(writes.single['consent_version'], AppInfo.privacyConsentVersion);
    expect(await _held(), isFalse);
  });

  test('stored in secure storage only: not in SharedPreferences', () async {
    await hold();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys(), isEmpty);
    expect(await FlutterSecureStorage().readAll(), isNotEmpty);
  });

  test('a different email signing in gets nothing; the entry is kept',
      () async {
    await hold(forEmail: 'someone-else@example.invalid');
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(await PendingSignupDetails.flushFor(null), isFalse);
    expect(writes, isEmpty);
    expect(await _held(), isTrue);
  });

  test('an existing date of birth is never overwritten; entry dropped',
      () async {
    row = {'date_of_birth': '1985-01-01'};
    await hold();
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(writes, isEmpty);
    expect(await _held(), isFalse);
  });

  test('a failed save keeps the entry and the next sign-in retries', () async {
    await hold();
    failWrites = true;
    expect(await PendingSignupDetails.flushFor(email), isFalse); // no throw
    expect(await _held(), isTrue);

    failWrites = false;
    expect(await PendingSignupDetails.flushFor(email), isTrue);
    expect(writes, hasLength(1));
    expect(await _held(), isFalse);
  });

  test('stale pending data is removed, even for another email', () async {
    final old = DateTime.now().subtract(const Duration(days: 8));
    await hold(now: old);
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(writes, isEmpty);
    expect(await _held(), isFalse);

    await hold(forEmail: 'someone-else@example.invalid', now: old);
    await PendingSignupDetails.purgeIfStale();
    expect(await _held(), isFalse);
  });

  test('fresh data (6 days) is still saved', () async {
    await hold(now: DateTime.now().subtract(const Duration(days: 6)));
    expect(await PendingSignupDetails.flushFor(email), isTrue);
  });

  test('unreadable or under-16 entries are dropped instead of retried forever',
      () async {
    FlutterSecureStorage.setMockInitialValues(
        {PendingSignupDetails.storageKey: 'not json'});
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(await _held(), isFalse);

    await hold(dob: DateTime.now().subtract(const Duration(days: 365 * 10)));
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(writes, isEmpty);
    expect(await _held(), isFalse);
  });

  test('two flushes at once save once', () async {
    await hold();
    final results = await Future.wait([
      PendingSignupDetails.flushFor(email),
      PendingSignupDetails.flushFor(email),
    ]);
    expect(results, containsAll([true, false]));
    expect(writes, hasLength(1));
  });

  test('a flush that started before hold() does not swallow the later one',
      () async {
    // The router's flush runs first and finds nothing...
    final early = PendingSignupDetails.flushFor(email);
    // ...then sign-up writes its entry and asks for its own flush.
    await hold();
    final own = PendingSignupDetails.flushFor(email);
    // Whichever flush sees the entry saves it; the sign-up's own flush is never
    // lost by joining one that started earlier.
    expect([await early, await own], containsAll([true, false]));
    expect(writes, hasLength(1));
    expect(await _held(), isFalse);
    expect(writes.single['date_of_birth'], '1990-05-07');
  });

  test('account switch during the save: nothing is written, entry kept',
      () async {
    await hold();
    switchDuringRead = true;
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(writes, isEmpty);
    expect(await _held(), isTrue);
  });

  test('signed out when the flush runs: nothing happens', () async {
    await hold();
    await Supabase.instance.client.auth.signOut(scope: SignOutScope.local);
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(writes, isEmpty);
    expect(await _held(), isTrue);
  });

  test('hasPendingFor: only for the held email, not after expiry', () async {
    await hold();
    expect(await PendingSignupDetails.hasPendingFor(email), isTrue);
    expect(
        await PendingSignupDetails.hasPendingFor('x@example.invalid'), isFalse);
    expect(await PendingSignupDetails.hasPendingFor(null), isFalse);
    await hold(now: DateTime.now().subtract(const Duration(days: 8)));
    expect(await PendingSignupDetails.hasPendingFor(email), isFalse);
  });

  test('a successful save notifies listeners (profile to-do refresh)',
      () async {
    var bumps = 0;
    void listener() => bumps++;
    PendingSignupDetails.saved.addListener(listener);
    addTearDown(() => PendingSignupDetails.saved.removeListener(listener));
    await hold();
    await PendingSignupDetails.flushFor(email);
    expect(bumps, 1);
  });

  test('nothing held: nothing happens', () async {
    expect(await PendingSignupDetails.flushFor(email), isFalse);
    expect(writes, isEmpty);
  });
}
