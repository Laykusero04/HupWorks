import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/utils/chat_preview_text.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/client%20screen/client%20talent/client_public_profile.dart';
import 'package:freelancer/screen/widgets/client_attendance_today_card.dart';

import '../support/qa_supabase.dart';

/// T-0233: Dutch text fixes.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final nl = lookupAppLocalizations(const Locale('nl'));
  final en = lookupAppLocalizations(const Locale('en'));

  setUpAll(() async {
    await initQaSupabase(tables: {
      'profiles': (_) => {
            'id': qaSellerId,
            'role': 'client',
            'name': 'Acme Tester',
            'created_at': '2026-01-01T00:00:00Z',
            'rating': 0,
            'country': 'NL',
            'city': 'Leiden',
          },
      'reviews': (_) => <Object?>[],
      'job_posts': (_) => [
            {'id': 'a'},
            {'id': 'b'}
          ],
    });
  });


  group('chat preview localisation', () {
    test('application, bid, counter offer (with emoji, NL)', () {
      expect(localizeChatPreview(nl, '📋 Application for "Tuinwerk"'),
          '📋 Sollicitatie voor "Tuinwerk"');
      expect(localizeChatPreview(nl, '📋 New bid for "Tuinwerk"'),
          '📋 Nieuw bod voor "Tuinwerk"');
      expect(localizeChatPreview(nl, '💬 Counter offer for "Tuinwerk"'),
          '💬 Tegenbod voor "Tuinwerk"');
    });

    test('English keeps the same wording', () {
      expect(localizeChatPreview(en, '📋 New bid for "Garden"'),
          '📋 New bid for "Garden"');
    });

    test('only the first line changes; titles with quotes survive', () {
      expect(
          localizeChatPreview(nl,
              '📋 New bid for "The "big" job"\nAmount: €40 per hour\n\nHi'),
          '📋 Nieuw bod voor "The "big" job"\nAmount: €40 per hour\n\nHi');
    });

    test('old stored rows (trailing newline, extra spaces) are covered', () {
      expect(localizeChatPreview(nl, '📋  Application for "X"\n'),
          '📋 Sollicitatie voor "X"');
    });

    test('Attachment marker', () {
      expect(localizeChatPreview(nl, 'Attachment'), 'Bijlage');
      expect(localizeChatPreview(en, 'Attachment'), 'Attachment');
    });

    test('normal text is returned unchanged', () {
      for (final t in [
        'Hello there',
        'I sent an Attachment yesterday',
        'Application for the job?',
        '📋 Something else',
        '',
      ]) {
        expect(localizeChatPreview(nl, t), t);
      }
    });
  });

  test('app_nl.arb has no mojibake', () {
    final text = File('lib/l10n/app_nl.arb').readAsStringSync();
    expect(text.contains('Ã'), isFalse);
    expect(text.contains('Â'), isFalse);
    expect(text.contains('â€'), isFalse);
    expect(nl.attendanceQrOnceDailyHint, contains('één check-in'));
    expect(nl.onboardingEditorLead, contains('dag één'));
  });

  testWidgets('client attendance card says Vandaag in Dutch', (t) async {
    await t.pumpWidget(MaterialApp(
      locale: const Locale('nl'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: ClientAttendanceTodayCard(jobPostId: 'jp')),
    ));
    expect(find.text('Vandaag'), findsOneWidget);
    expect(find.text('Today'), findsNothing);
    await t.pumpWidget(const SizedBox.shrink());
    await t.pump(const Duration(seconds: 1));
  });

  Future<void> pumpClientProfile(WidgetTester t, Locale l, double scale) async {
    t.view.physicalSize = const Size(320, 900);
    t.view.devicePixelRatio = 1.0;
    addTearDown(t.view.reset);
    await t.pumpWidget(MaterialApp(
      locale: l,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: const ClientPublicProfile(clientId: qaSellerId),
    ));
    for (var i = 0; i < 300 && find.text('Acme Tester').evaluate().isEmpty; i++) {
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)));
      await t.pump();
    }
    await t.pump(const Duration(seconds: 1));
  }

  group('client public profile stats row', () {
    testWidgets('NL labels at 2.0x on 320dp, no overflow', (t) async {
      await pumpClientProfile(t, const Locale('nl'), 2.0);
      expect(find.text(nl.jobsPosted), findsOneWidget);
      expect(find.text(nl.memberSince), findsOneWidget);
      expect(find.text(nl.avgRating), findsOneWidget);
      expect(find.text('Jobs posted'), findsNothing);
      expect(find.text(nl.clientProfile), findsOneWidget);
      expect(find.text('Client profile'), findsNothing);
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox.shrink());
      await t.pump(const Duration(seconds: 1));
    });

    testWidgets('EN labels', (t) async {
      await pumpClientProfile(t, const Locale('en'), 1.0);
      expect(find.text('Jobs posted'), findsOneWidget);
      expect(find.text('Member since'), findsOneWidget);
      expect(find.text('Avg rating'), findsOneWidget);
      await t.pumpWidget(const SizedBox.shrink());
      await t.pump(const Duration(seconds: 1));
    });
  });

  test('legacy English no longer hardcoded on the two screens', () {
    final profile = File(
            'lib/screen/client screen/client talent/client_public_profile.dart')
        .readAsStringSync();
    expect(profile.contains("'Jobs posted'"), isFalse);
    expect(profile.contains("'Member since'"), isFalse);
    expect(profile.contains("'Avg rating'"), isFalse);
    final card =
        File('lib/screen/widgets/client_attendance_today_card.dart')
            .readAsStringSync();
    expect(card.contains("'Today'"), isFalse);
  });
}
