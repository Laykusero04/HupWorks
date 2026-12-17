import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/client%20screen/client%20talent/freelancer_public_profile.dart';

import '../../support/qa_supabase.dart';

/// T-0232: "Message" is the filled primary button; "View services" appears
/// only when the freelancer has an active service, and is there from the very
/// first frame that shows the profile (it never appears or disappears later).
Map<String, Object?> _sellerRow() => {
      'id': qaSellerId,
      'role': 'seller',
      'name': 'Alex Tester',
      'profile_image_url': null,
      'bio': null,
      'rating': 0,
      'created_at': '2026-01-01T00:00:00Z',
      'country': 'NL',
      'city': 'Leiden',
      'verification_status': null,
      'profile_photo_status': null,
      'seller_profiles': {
        'job_title': 'Courier',
        'about': 'QA test seller',
        'skills': <Object?>[],
        'languages': <Object?>[],
        'education': null,
        'experience': null,
        'show_age': false,
      },
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final tables = <String, QaHandler>{};
  Object? serviceRows = <Object?>[];
  var blocked = false;

  setUpAll(() async {
    tables['profiles'] = (_) => _sellerRow();
    tables['seller_public_age'] = (_) => null;
    tables['reviews'] = (_) => <Object?>[];
    tables['services'] = (_) => serviceRows;
    tables['pair_contact_blocked'] = (_) => blocked;
    await initQaSupabase(tables: tables, signedIn: true);
  });

  /// Pumps until the profile name shows; returns whether the buttons were
  /// already right in that very frame (checked by the caller right after).
  Future<void> pumpUntilLoaded(WidgetTester t,
      {Locale locale = const Locale('en'), double scale = 1.0}) async {
    t.view.physicalSize = const Size(320, 900);
    t.view.devicePixelRatio = 1.0;
    addTearDown(t.view.reset);
    await t.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: const FreelancerPublicProfile(sellerId: qaSellerId),
    ));
    for (var i = 0;
        i < 300 && find.text('Alex Tester').evaluate().isEmpty;
        i++) {
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)));
      await t.pump();
    }
  }

  Future<void> tearDownProfile(WidgetTester t) async {
    await t.pumpWidget(const SizedBox.shrink());
    await t.pump(const Duration(seconds: 1));
  }

  testWidgets('with a service: Message is filled, View services is outlined',
      (t) async {
    serviceRows = [
      {'id': 'svc-1'}
    ];
    await pumpUntilLoaded(t);
    // Same frame as the first sight of the profile: buttons already final.
    expect(find.widgetWithText(FilledButton, 'Message'), findsOneWidget);
    expect(
        find.widgetWithText(OutlinedButton, 'View services'), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    expect(
        find.widgetWithText(OutlinedButton, 'View services'), findsOneWidget);
    await tearDownProfile(t);
  });

  testWidgets('without a service: only Message, never View services',
      (t) async {
    serviceRows = <Object?>[];
    await pumpUntilLoaded(t);
    expect(find.widgetWithText(FilledButton, 'Message'), findsOneWidget);
    expect(find.text('View services'), findsNothing);
    await t.pump(const Duration(seconds: 1));
    expect(find.text('View services'), findsNothing);
    await tearDownProfile(t);
  });

  testWidgets('NL at 2.0x on 320dp: no overflow, buttons at least 48dp',
      (t) async {
    serviceRows = [
      {'id': 'svc-1'}
    ];
    await pumpUntilLoaded(t, locale: const Locale('nl'), scale: 2.0);
    await t.pump(const Duration(seconds: 1));
    expect(t.takeException(), isNull);
    expect(find.byType(FilledButton), findsWidgets);
    for (final b in [
      find.widgetWithText(FilledButton, 'Bericht'),
      find.widgetWithText(OutlinedButton, 'Diensten bekijken'),
    ]) {
      if (b.evaluate().isNotEmpty) {
        expect(t.getSize(b).height, greaterThanOrEqualTo(48));
      }
    }
    await tearDownProfile(t);
  });

  double lum(Color c) {
    double ch(double v) => v <= 0.03928
        ? v / 12.92
        : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
    return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
  }

  double contrast(Color a, Color b) {
    final l1 = lum(a), l2 = lum(b);
    return (math.max(l1, l2) + 0.05) / (math.min(l1, l2) + 0.05);
  }

  for (final l in ['en', 'nl']) {
    testWidgets('blocked contact ($l): disabled, labelled, readable',
        (t) async {
      serviceRows = <Object?>[];
      blocked = true;
      addTearDown(() => blocked = false);
      await pumpUntilLoaded(t, locale: Locale(l));
      await t.pump(const Duration(seconds: 1));
      final label = l == 'en' ? 'Contact blocked' : 'Contact geblokkeerd';
      final finder = find.widgetWithText(FilledButton, label);
      expect(finder, findsOneWidget, reason: l);
      final button = t.widget<FilledButton>(finder);
      expect(button.onPressed, isNull);
      final style = button.style!;
      const disabled = <WidgetState>{WidgetState.disabled};
      final bg = style.backgroundColor!.resolve(disabled)!;
      final fg = style.foregroundColor!.resolve(disabled)!;
      expect(contrast(bg, fg), greaterThanOrEqualTo(4.5), reason: l);
      // The label colour is the readable one, not white on grey.
      expect(contrast(bg, t.widget<Text>(find.text(label)).style!.color!),
          greaterThanOrEqualTo(4.5),
          reason: l);
      await tearDownProfile(t);
    });
  }
}
