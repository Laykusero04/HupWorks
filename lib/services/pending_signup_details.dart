import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:freelancer/core/auth/app_secure_storage.dart';
import 'package:freelancer/core/utils/app_logger.dart';
import 'package:freelancer/services/user_private_details_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Date of birth and privacy consent typed at sign-up (T-0228).
///
/// They are saved together to `user_private_details` on the first session. When
/// email confirmation delays the session, they wait in the app's secure
/// storage (keystore / keychain), together with the sign-up email, so an app
/// restart does not lose them. Never in SharedPreferences, never in Supabase
/// user metadata (it would end up in the JWT).
///
/// Rules: only the matching email may save it, an existing date of birth is
/// never overwritten, a failed save is retried at the next sign-in, a save
/// never blocks login, the entry is deleted after a successful save and when
/// it is older than [maxAge]. Values and email are never logged.
class PendingSignupDetails {
  PendingSignupDetails._();

  static const storageKey = 'pending_signup_details_v1';

  /// Email confirmation links expire long before this; after it the entry is
  /// dropped so it is not kept forever for an account that was never confirmed.
  static const maxAge = Duration(days: 7);

  /// True while a save is on its way: a second flush then leaves the save to
  /// the first. Flushes are never joined, so one that started before [hold]
  /// wrote cannot swallow the sign-up's own flush.
  static bool _writing = false;

  /// Bumped after every successful save, so screens that show the "Personal
  /// details" to-do can reload (T-0228).
  static final ValueNotifier<int> saved = ValueNotifier<int>(0);

  /// Remembers what the user typed. The caller must only call this when the
  /// consent box was ticked: [consentVersion] is stored as given consent.
  /// Never throws.
  static Future<void> hold({
    required String email,
    required DateTime dateOfBirth,
    required String consentVersion,
    DateTime? now,
  }) async {
    try {
      await AppSecureStorage.instance.write(
        key: storageKey,
        value: jsonEncode({
          'email': email.trim().toLowerCase(),
          'dob': _dateOnly(dateOfBirth),
          'consent': consentVersion,
          'saved_at': (now ?? DateTime.now()).toUtc().millisecondsSinceEpoch,
        }),
      );
    } catch (e, st) {
      AppLogger.error('PendingSignupDetails.hold', e.runtimeType, st);
    }
  }

  /// True when a not yet expired entry is held for [email]. The setup wizard
  /// uses it so a date that is only waiting to be saved is not asked again.
  static Future<bool> hasPendingFor(String? email, {DateTime? now}) async {
    if (email == null) return false;
    final pending = await _read(now: now);
    return pending != null && pending.email == email.trim().toLowerCase();
  }

  static Future<void> clear() async {
    try {
      await AppSecureStorage.instance.delete(key: storageKey);
    } catch (e, st) {
      AppLogger.error('PendingSignupDetails.clear', e.runtimeType, st);
    }
  }

  /// Deletes the entry when it is stale or unreadable. Safe to call any time.
  static Future<void> purgeIfStale({DateTime? now}) async {
    await _read(now: now);
  }

  /// Saves the held details for the signed-in user when [signedInEmail]
  /// matches. Returns true when something was saved. Never throws; keeps the
  /// entry on a failed save so the next sign-in retries.
  static Future<bool> flushFor(String? signedInEmail, {DateTime? now}) =>
      _flush(signedInEmail, now);

  static bool _sameAccount(User? current, String id, String email) =>
      current != null &&
      current.id == id &&
      (current.email ?? '').trim().toLowerCase() == email;

  static Future<bool> _flush(String? signedInEmail, DateTime? now) async {
    final pending = await _read(now: now);
    if (pending == null) return false;
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null ||
        signedInEmail == null ||
        signedInEmail.trim().toLowerCase() != pending.email ||
        (user.email ?? '').trim().toLowerCase() != pending.email) {
      return false;
    }
    final uid = user.id;
    try {
      final existing = await UserPrivateDetailsService.getMine();
      // The user may have signed out or switched account while we waited.
      if (!_sameAccount(
          Supabase.instance.client.auth.currentUser, uid, pending.email)) {
        return false;
      }
      if (existing?.dateOfBirth != null) {
        // Never overwrite: a date typed for an already registered email must
        // not replace the owner's.
        await clear();
        return false;
      }
      // Checked and sent in the same turn: upsertMine reads the current user
      // synchronously, and the owner-only RLS rejects any other user id.
      if (_writing) return false;
      _writing = true;
      try {
        await UserPrivateDetailsService.upsertMine(
          dateOfBirth: pending.dob,
          consentVersion: pending.consentVersion,
        );
        await clear();
      } finally {
        _writing = false;
      }
      saved.value++;
      return true;
    } on PrivateDetailsValidationException {
      // The server rules will never accept this value: do not retry forever.
      await clear();
      return false;
    } catch (e, st) {
      AppLogger.error('PendingSignupDetails.flush', e.runtimeType, st);
      return false;
    }
  }

  static Future<_Pending?> _read({DateTime? now}) async {
    try {
      final raw = await AppSecureStorage.instance.read(key: storageKey);
      if (raw == null || raw.isEmpty) return null;
      final pending = _Pending.tryParse(raw);
      final age = pending == null
          ? null
          : (now ?? DateTime.now()).toUtc().difference(pending.savedAt);
      if (pending == null || age! > maxAge || age < -maxAge) {
        await clear();
        return null;
      }
      return pending;
    } catch (e, st) {
      AppLogger.error('PendingSignupDetails.read', e.runtimeType, st);
      return null;
    }
  }

  static String _dateOnly(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}

class _Pending {
  _Pending(this.email, this.dob, this.consentVersion, this.savedAt);
  final String email;
  final DateTime dob;
  final String consentVersion;
  final DateTime savedAt;

  static _Pending? tryParse(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final email = m['email'] as String;
      final dob = m['dob'] as String;
      final consent = m['consent'] as String;
      final savedAt = m['saved_at'] as int;
      if (email.isEmpty || consent.isEmpty || dob.length != 10) return null;
      return _Pending(
        email,
        DateTime(int.parse(dob.substring(0, 4)), int.parse(dob.substring(5, 7)),
            int.parse(dob.substring(8, 10))),
        consent,
        DateTime.fromMillisecondsSinceEpoch(savedAt, isUtc: true),
      );
    } catch (_) {
      return null;
    }
  }
}
