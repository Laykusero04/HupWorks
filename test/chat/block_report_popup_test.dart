import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/seller screen/seller popUp/seller_popup.dart';

import '../support/qa_supabase.dart';

const _order = '00000000-0000-4000-8000-0000000000aa';

void main() {
  var openOrders = <String>[_order];
  var failReport = false;
  var blocks = 0;
  var blockedCallbacks = 0;
  final reports = <Map<String, dynamic>>[];

  setUpAll(() async {
    await initQaSupabase(signedIn: true, tables: {
      'pair_open_order_ids': (_) => openOrders,
      'block_user': (_) {
        blocks++;
        return {
          'has_open_obligation': openOrders.isNotEmpty,
          'open_order_ids': openOrders,
        };
      },
      'user_reports': (r) {
        if (failReport) throw Exception('offline');
        reports.add(jsonDecode(r.body) as Map<String, dynamic>);
        return null;
      },
    });
  });

  setUp(() {
    openOrders = [_order];
    failReport = false;
    blocks = 0;
    blockedCallbacks = 0;
    reports.clear();
  });

  Future<AppLocalizations> open(WidgetTester tester,
      {String lang = 'en',
      double scale = 1,
      Size size = const Size(400, 800)}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    late AppLocalizations l10n;
    await tester.pumpWidget(MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Scaffold(
        body: Builder(builder: (context) {
          l10n = AppLocalizations.of(context);
          return TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => Dialog(
                child: BlockingReasonPopUp(
                  blockedUserId: qaSellerId,
                  blockedUserName: 'Demo Dina',
                  onBlocked: () => blockedCallbacks++,
                ),
              ),
            ),
            child: const Text('open'),
          );
        }),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return l10n;
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('box starts unticked and a plain block sends no report',
      (tester) async {
    final l10n = await open(tester);
    expect(tester.widget<CheckboxListTile>(find.byType(CheckboxListTile)).value,
        isFalse);
    expect(find.byType(TextField), findsNothing);
    await tapText(tester, l10n.block);
    expect(blocks, 1);
    expect(reports, isEmpty);
    expect(blockedCallbacks, 1);
    expect(find.byType(BlockingReasonPopUp), findsNothing);
    expect(find.text(l10n.blockSuccessOpenObligation), findsOneWidget);
  });

  testWidgets('ticked without a description: nothing is sent or blocked',
      (tester) async {
    final l10n = await open(tester);
    await tapText(tester, l10n.blockAlsoReportPayment);
    await tapText(tester, l10n.block);
    expect(find.text(l10n.reportDetailsTooShort), findsOneWidget);
    expect(blocks, 0);
    expect(reports, isEmpty);
  });

  testWidgets('ticked: sends the words the person typed, with the contract',
      (tester) async {
    final l10n = await open(tester);
    await tapText(tester, l10n.blockAlsoReportPayment);
    await tester.enterText(
        find.byType(TextField), '  I was not paid for Friday. ');
    await tapText(tester, l10n.block);
    expect(blocks, 1);
    expect(reports.single['details'], 'I was not paid for Friday.');
    expect(reports.single['order_id'], _order);
    expect(reports.single['reported_user_id'], qaSellerId);
    expect(find.textContaining(l10n.reportSubmitted), findsOneWidget);
  });

  testWidgets('failed report is shown, keeps the text and retries only itself',
      (tester) async {
    final l10n = await open(tester);
    await tapText(tester, l10n.blockAlsoReportPayment);
    await tester.enterText(
        find.byType(TextField), 'I was not paid for Friday.');
    failReport = true;
    await tapText(tester, l10n.block);
    expect(find.text(l10n.blockReportFailed), findsOneWidget);
    expect(find.text('I was not paid for Friday.'), findsOneWidget);
    expect(blockedCallbacks, 1);
    failReport = false;
    await tapText(tester, l10n.retry);
    expect(blocks, 1);
    expect(blockedCallbacks, 1);
    expect(reports, hasLength(1));
    expect(find.byType(BlockingReasonPopUp), findsNothing);
  });

  testWidgets('no open or unpaid job: no report option', (tester) async {
    openOrders = [];
    final l10n = await open(tester);
    expect(find.byType(CheckboxListTile), findsNothing);
    await tapText(tester, l10n.block);
    expect(blocks, 1);
    expect(reports, isEmpty);
  });

  for (final lang in ['en', 'nl', 'bn']) {
    for (final scale in [1.0, 1.5, 2.0]) {
      testWidgets('fits a small phone: $lang at ${scale}x', (tester) async {
        final l10n = await open(tester,
            lang: lang, scale: scale, size: const Size(320, 569));
        await tapText(tester, l10n.blockAlsoReportPayment);
        await tapText(tester, l10n.block);
        expect(find.text(l10n.reportDetailsTooShort), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
