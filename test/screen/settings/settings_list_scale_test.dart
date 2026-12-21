import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/constants/colors.dart';
import 'package:freelancer/core/constants/text_styles.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/locale/locale_scope.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/settings_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// T-0209: Settings list at NL text scale 2.0 on 320x568. Titles must wrap at
/// spaces only (longest word fits on one line), nothing overflows, rows stay
/// >= 48dp tall, and the dividers use the app border colour.
///
/// Limit: google_fonts cannot load Inter in tests, so Inter's family name is
/// backed by the bundled Roboto files (similar widths; Inter is a little
/// wider, so the fit check adds a 10% safety margin).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late LocaleController locale;

  Future<void> runGuarded(Future<void> Function() body) {
    final done = Completer<void>();
    runZonedGuarded(() async {
      try {
        await body();
        if (!done.isCompleted) done.complete();
      } catch (e, s) {
        if (!done.isCompleted) done.completeError(e, s);
      }
    }, (error, stack) {
      if (error.toString().contains('google_fonts') ||
          error.toString().contains('allowRuntimeFetching')) {
        return;
      }
      if (!done.isCompleted) done.completeError(error, stack);
    });
    return done.future;
  }

  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({'app_locale_code': 'nl'});
    await Supabase.initialize(
      url: 'https://qa-test.invalid',
      anonKey: 'qa-test-anon-key',
      debug: false,
      authOptions: const FlutterAuthClientOptions(
        localStorage: EmptyLocalStorage(),
        detectSessionInUri: false,
      ),
    );
    locale = await LocaleController.create();
    await runGuarded(() async {
      final loader = FontLoader(kTextStyle.fontFamily!)
        ..addFont(rootBundle.load('assets/fonts/Roboto-Regular.ttf'))
        ..addFont(rootBundle.load('assets/fonts/Roboto-Bold.ttf'));
      await loader.load();
    });
  });

  for (final role in ['client', 'seller']) {
    testWidgets(
        'settings list NL 2.0x 320x568 ($role): words fit, no overflow',
        (t) => runGuarded(() async {
              final old = FlutterError.onError;
              FlutterError.onError = (d) {
                final msg = d.toString();
                if (msg.contains('google_fonts')) return;
                // Existing debug-only hint: rows sit on a white DecoratedBox.
                if (msg.contains('ListTile background color')) return;
                old?.call(d);
              };
              addTearDown(() => FlutterError.onError = old);
              await t.binding.setSurfaceSize(const Size(320, 568));
              addTearDown(() => t.binding.setSurfaceSize(null));
              await t.pumpWidget(LocaleScope(
                controller: locale,
                child: MaterialApp(
                  locale: const Locale('nl'),
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  builder: (c, w) => MediaQuery(
                    data: MediaQuery.of(c)
                        .copyWith(textScaler: const TextScaler.linear(2.0)),
                    child: w!,
                  ),
                  home: SettingsScreen(
                    languagePage: const SizedBox(),
                    policyPage: const SizedBox(),
                    aboutPage: const SizedBox(),
                    debugRole: role,
                  ),
                ),
              ));
              await t.pump();
              await t.pump(const Duration(milliseconds: 100));
              expect(t.takeException(), isNull);

              final l10n = lookupAppLocalizations(const Locale('nl'));
              final tiles = t.widgetList<ListTile>(find.byType(ListTile));
              expect(tiles.length, greaterThanOrEqualTo(8));
              final seen = <String>[];
              for (final tile in tiles) {
                final title = tile.title;
                expect(title, isA<Text>());
                final text = (title as Text).data!;
                seen.add(text);
                final titleFinder = find.byWidget(title);
                final ctx = t.element(titleFinder);
                final scaler = MediaQuery.textScalerOf(ctx);
                // The cap works: 2.0x requested, at most 1.3x applied.
                expect(scaler.scale(10), lessThanOrEqualTo(12.01));
                final style = DefaultTextStyle.of(ctx)
                    .style
                    .merge(title.style)
                    .copyWith(fontFamily: kTextStyle.fontFamily);
                final avail = t.getSize(titleFinder).width;
                for (final word in text.split(RegExp(r'\s+'))) {
                  final tp = TextPainter(
                    text: TextSpan(text: word, style: style),
                    textDirection: TextDirection.ltr,
                    textScaler: scaler,
                  )..layout();
                  expect(tp.width * 1.10, lessThanOrEqualTo(avail),
                      reason:
                          '"$word" in "$text" needs ${tp.width} of $avail px');
                  tp.dispose();
                }
                final h = t.getSize(find.byWidget(tile)).height;
                expect(h, greaterThanOrEqualTo(48), reason: '"$text" row');
              }
              final hasInvoiceRows = seen.contains(l10n.invDetailsTitle);
              expect(hasInvoiceRows, role == 'seller');
              if (role == 'seller') {
                expect(seen, contains(l10n.invListTitle));
              }

              // Dividers use the border colour token, not the default black.
              final dividers = t.widgetList<Divider>(find.byType(Divider));
              expect(dividers, isNotEmpty);
              for (final d in dividers) {
                expect(d.color, kBorderColorTextField);
              }
              expect(t.takeException(), isNull);
            }));
  }
}
