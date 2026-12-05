import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/locale/locale_scope.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/splash screen/onboard.dart';
import 'package:freelancer/screen/widgets/auth/auth_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// T-0202: onboarding pages scroll instead of overflowing at large text.
/// Host test (fallback fonts), not a device check.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpOnboard(WidgetTester t,
      {required String code, required double scale}) async {
    SharedPreferences.setMockInitialValues({'app_locale_code': code});
    final controller = (await t.runAsync(LocaleController.create))!;
    t.view.physicalSize = const Size(375, 667);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      LocaleScope(
        controller: controller,
        child: MaterialApp(
          locale: Locale(code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: OnBoard(key: UniqueKey()),
        ),
      ),
    );
    await t.pump();
  }

  Future<void> goToPage(WidgetTester t, int taps) async {
    for (var i = 0; i < taps; i++) {
      await t.tap(find.byType(AuthPrimaryButton), warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 400));
      await t.pump(const Duration(milliseconds: 400));
    }
  }

  guarded('NL x2.0: page 6 has no overflow, new title, controls docked',
      (t) async {
    await pumpOnboard(t, code: 'nl', scale: 2.0);
    // Page 1 is the language page; page 6 is the 5th step => 6 pages in.
    await goToPage(t, 6);
    final nl = lookupAppLocalizations(const Locale('nl'));
    expect(find.text('7 / 10'), findsOneWidget);
    expect(find.text(nl.appOnboardPage6Title), findsOneWidget);
    expect(nl.appOnboardPage6Title, 'Uren & betaling');
    expect(t.takeException(), isNull);
    expect(find.text(nl.appOnboardSkip), findsOneWidget);
    expect(find.text(nl.appOnboardNext), findsOneWidget);
  });

  guarded('every onboarding page: no overflow at NL x2.0 and EN x2.0',
      (t) async {
    for (final code in ['nl', 'en']) {
      await pumpOnboard(t, code: code, scale: 2.0);
      for (var i = 0; i < 10; i++) {
        expect(t.takeException(), isNull, reason: '$code page ${i + 1}');
        if (i < 9) await goToPage(t, 1);
      }
    }
  });
}

/// Runs [body] while ignoring google_fonts load errors (fonts are not bundled
/// for host tests), same approach as other widget tests in this repo.
void guarded(String description, Future<void> Function(WidgetTester t) body) {
  testWidgets(description, (t) {
    final done = Completer<void>();
    runZonedGuarded(() async {
      try {
        await body(t);
        if (!done.isCompleted) done.complete();
      } catch (e, s) {
        if (!done.isCompleted) done.completeError(e, s);
      }
    }, (error, stack) {
      final msg = error.toString();
      if (msg.contains('google_fonts') ||
          msg.contains('allowRuntimeFetching')) {
        return;
      }
      if (!done.isCompleted) done.completeError(error, stack);
    });
    return done.future;
  });
}
