import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/auth/auth_ui.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:freelancer/screen/app_config/app_config.dart';
import 'package:freelancer/screen/seller%20screen/setup%20seller%20profile/setup_profile.dart';
import 'package:freelancer/services/pending_signup_details.dart';
import 'package:freelancer/services/user_private_details_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../support/qa_supabase.dart';

/// T-0228: the freelancer setup wizard asks for the date of birth only when
/// none is stored (the owner decided: asked once, at sign-up; 16+ everywhere).
/// Fake data; the backend is an in-process mock.
void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  Map<String, Object?>? newRow;
  Map<String, Object?>? oldRow;
  var failLookup = false;
  late List<Map<String, dynamic>> writes;
  var profileWrites = 0;

  setUpAll(() async {
    await initQaSupabase(
      signedIn: true,
      tables: {
        UserPrivateDetailsService.table: (request) {
          if (request.method == 'POST') {
            if (writesFail) throw Exception('write refused');
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            writes.add(body);
            newRow = {
              ...?newRow,
              ...body
            }; // the database keeps what was written
            return null;
          }
          if (failLookup) throw Exception('offline');
          if (newRow == null) return null;
          return {...newRow!, 'user_id': qaSignedInUserId};
        },
        'seller_private_details': (_) => oldRow,
        'profiles': (request) {
          if (request.method == 'PATCH') profileWrites++;
          return null;
        },
      },
    );
  });

  setUp(() async {
    newRow = null;
    oldRow = null;
    failLookup = false;
    writesFail = false;
    writes = [];
    profileWrites = 0;
    FlutterSecureStorage.setMockInitialValues({});
    // Every wizard guide already seen, so no coach mark covers the page.
    SharedPreferences.setMockInitialValues({
      for (final id in [
        'seller_setup',
        'seller_setup_details',
        'seller_setup_photo',
        'seller_setup_id'
      ])
        'guide_seen_${qaSignedInUserId}_seller_${id}_v1': true,
      'guide_hint_${qaSignedInUserId}_seller': true,
    });
    if (Supabase.instance.client.auth.currentUser == null) {
      await Supabase.instance.client.auth.recoverSession(qaSessionJson());
    }
  });

  DateTime? pick;
  Future<void> pump(WidgetTester t) async {
    await t.binding.setSurfaceSize(const Size(375, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    final previous = FlutterError.onError;
    FlutterError.onError = (d) {
      if (d.toString().contains('google_fonts')) return;
      previous?.call(d);
    };
    addTearDown(() => FlutterError.onError = previous);
    await t.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: SetupSellerProfile(
        pickDate: (_, __) async => pick,
        pickIdSelfie: (_) async => File(
            'packages/flutter_iconly/example/android/app/src/main/res/mipmap-mdpi/ic_launcher.png'),
      ),
    ));
    await settle(t);
  }

  Future<void> tapContinue(WidgetTester t) async {
    await t.tap(find.text(en.continueLabel));
    await settle(t);
  }

  Future<void> typeJobTitle(WidgetTester t) async {
    await t.enterText(find.byType(TextField).first, 'Waiter');
    await t.pump();
  }

  void clearSnacks(WidgetTester t) => t
      .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger).first)
      .clearSnackBars();

  bool asksDob() => find.text(en.dateOfBirth).evaluate().isNotEmpty;
  bool onNextPage() => find.text(en.optionalDetails).evaluate().isNotEmpty;

  wtest('stored date of birth: not asked, Continue needs only the job',
      (t) async {
    newRow = {'date_of_birth': '1990-05-07'};
    await pump(t);
    expect(asksDob(), isFalse);
    await typeJobTitle(t);
    await tapContinue(t);
    expect(onNextPage(), isTrue);
    expect(writes, isEmpty);
  });

  wtest('date still waiting from sign-up: flushed, not asked again', (t) async {
    await PendingSignupDetails.hold(
      email: 'qa-user@example.invalid',
      dateOfBirth: DateTime(1990, 5, 7),
      consentVersion: AppInfo.privacyConsentVersion,
    );
    await pump(t);
    expect(asksDob(), isFalse);
    // The held entry was written together with its consent.
    expect(writes.single['date_of_birth'], '1990-05-07');
    expect(writes.single['consent_version'], AppInfo.privacyConsentVersion);
  });

  wtest('sign-up save failed and is still held: not asked again', (t) async {
    await PendingSignupDetails.hold(
      email: 'qa-user@example.invalid',
      dateOfBirth: DateTime(1990, 5, 7),
      consentVersion: AppInfo.privacyConsentVersion,
    );
    // Reads work, the write is refused (the mock fails the POST).
    writesFail = true;
    await pump(t);
    expect(asksDob(), isFalse);
    expect(await PendingSignupDetails.hasPendingFor('qa-user@example.invalid'),
        isTrue,
        reason: 'kept for the next retry');
  });

  wtest('freelancer teal: progress bar and Continue are not orange', (t) async {
    await pump(t);
    final bar =
        t.widget<StepProgressIndicator>(find.byType(StepProgressIndicator));
    expect(bar.selectedColor, kSellerPrimary);
    final button = t.widget<Container>(find
        .ancestor(
            of: find.text(en.continueLabel), matching: find.byType(Container))
        .first);
    final color = (button.decoration as BoxDecoration).color;
    expect(color, authAccentFill(kSellerPrimary));
    expect(color, isNot(kPrimaryFill));
  });

  wtest('old freelancer date only: not asked', (t) async {
    oldRow = {'date_of_birth': '1985-02-03'};
    await pump(t);
    expect(asksDob(), isFalse);
  });

  wtest('none stored: asked; missing refused, 15 refused, 16 accepted',
      (t) async {
    await pump(t);
    expect(asksDob(), isTrue);
    await typeJobTitle(t);

    await tapContinue(t); // no date yet
    expect(find.text(en.pleaseSetDateOfBirth), findsOneWidget);
    expect(onNextPage(), isFalse);
    clearSnacks(t);

    final now = DateTime.now().toUtc();
    pick = DateTime(now.year - 15, now.month, now.day);
    await t.tap(find.text(en.tapSetBirthDateRequired));
    await settle(t);
    await tapContinue(t);
    expect(find.text(en.pdDobErrorUnder16), findsOneWidget);
    expect(onNextPage(), isFalse);
    clearSnacks(t);

    pick = DateTime(now.year - 16, now.month, now.day); // exactly 16 today
    await t.tap(find.textContaining('Age 15'));
    await settle(t);
    await tapContinue(t);
    expect(onNextPage(), isTrue);
  });

  wtest('failed lookup: not stuck, age check not skipped', (t) async {
    failLookup = true;
    await pump(t);
    expect(find.text(en.pdLoadError), findsOneWidget);
    expect(asksDob(), isFalse);
    await typeJobTitle(t);

    await tapContinue(t); // still failing: cannot pass, says why
    expect(onNextPage(), isFalse);
    expect(find.text(en.pdLoadError), findsWidgets);

    failLookup = false; // connection is back
    await tapContinue(t);
    // The lookup now works and finds no date: the field is asked, not skipped.
    expect(asksDob(), isTrue);
    expect(onNextPage(), isFalse);
  });

  // Opens the wizard with a sign-up date whose save fails, then goes to the
  // last step and picks the selfie.
  Future<void> pumpLastStepWithHeldDate(WidgetTester t) async {
    await PendingSignupDetails.hold(
      email: 'qa-user@example.invalid',
      dateOfBirth: DateTime(1990, 5, 7),
      consentVersion: AppInfo.privacyConsentVersion,
    );
    writesFail = true;
    await pump(t);
    expect(asksDob(), isFalse);
    t.widget<PageView>(find.byType(PageView)).controller!.jumpToPage(3);
    await settle(t);
    await t.tap(find.text(en.uploadIdFaceSelfie));
    await settle(t);
  }

  Future<void> finish(WidgetTester t) async {
    await t.tap(find.text(en.saveProfile));
    await settle(t);
  }

  wtest('finish: held date still cannot be saved: setup does not complete',
      (t) async {
    await pumpLastStepWithHeldDate(t);
    await finish(t);
    expect(find.text(en.pdSaveError), findsOneWidget);
    expect(profileWrites, 0);

    writesFail = false; // connection is back: saved with consent, setup goes on
    await finish(t);
    expect(writes.single['date_of_birth'], '1990-05-07');
    expect(writes.single['consent_version'], AppInfo.privacyConsentVersion);
    expect(profileWrites, greaterThan(0));
  });

  wtest('finish: held date is gone: asked on step 1, setup does not complete',
      (t) async {
    await pumpLastStepWithHeldDate(t);
    await PendingSignupDetails.clear(); // for example expired
    await finish(t);
    expect(find.text(en.pleaseSetDateOfBirth), findsOneWidget);
    expect(asksDob(), isTrue);
    expect(profileWrites, 0);
  });

  test('saveDateOfBirthIfMissing: writes without consent, never overwrites',
      () async {
    expect(
        await UserPrivateDetailsService.saveDateOfBirthIfMissing(
            DateTime(1995, 1, 2)),
        isTrue);
    expect(writes.single['date_of_birth'], '1995-01-02');
    expect(writes.single.containsKey('consent_version'), isFalse);

    writes.clear();
    newRow = {'date_of_birth': '1980-01-01'};
    expect(
        await UserPrivateDetailsService.saveDateOfBirthIfMissing(
            DateTime(1995, 1, 2)),
        isFalse);
    expect(writes, isEmpty);

    failLookup = true; // a failed read must not turn into a blind write
    await expectLater(
        UserPrivateDetailsService.saveDateOfBirthIfMissing(
            DateTime(1995, 1, 2)),
        throwsA(anything));
    expect(writes, isEmpty);

    failLookup = false;
    newRow = null;
    await expectLater(
        UserPrivateDetailsService.saveDateOfBirthIfMissing(DateTime.now()),
        throwsA(isA<PrivateDetailsValidationException>()));
  });
}

var writesFail = false;

/// google_fonts cannot load fonts in tests; drop only those async errors.
void wtest(String name, Future<void> Function(WidgetTester t) body) {
  testWidgets(name, (t) {
    final done = Completer<void>();
    runZonedGuarded(() async {
      try {
        await body(t);
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(seconds: 1));
        if (!done.isCompleted) done.complete();
      } catch (e, st) {
        if (!done.isCompleted) done.completeError(e, st);
      }
    }, (error, stack) {
      if (error.toString().contains('google_fonts') ||
          error.toString().contains('allowRuntimeFetching')) {
        return;
      }
      if (!done.isCompleted) done.completeError(error, stack);
    });
    return done.future;
  });
}

Future<void> settle(WidgetTester t) async {
  await t
      .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
  for (var i = 0; i < 5; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}
