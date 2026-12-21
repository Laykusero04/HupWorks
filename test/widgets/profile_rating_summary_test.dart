import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/profile_rating_summary.dart';

/// F3: the rating line in the employer card overflowed (29 px) at NL 2.0x on a
/// ~320dp phone when it sits next to an avatar and a chevron.
void main() {
  for (final compact in [false, true]) {
    testWidgets('rating line fits at NL 2.0x in a narrow slot (compact=$compact)',
        (t) async {
      await t.pumpWidget(MaterialApp(
        locale: const Locale('nl'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: const TextScaler.linear(2.0)),
          child: child!,
        ),
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 200,
              child: ProfileRatingSummary(
                  rating: 5.0, reviewCount: 1, compact: compact),
            ),
          ),
        ),
      ));
      expect(t.takeException(), isNull);
      expect(find.text('5.0'), findsOneWidget);
    });
  }
}
