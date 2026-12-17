import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/invoice/invoice_pdf_builder.dart';
import 'package:freelancer/core/invoice/invoice_pdf_share.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/core/notifications/notification_text.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/seller%20screen/seller%20message/model/chat_model.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/chat_invoice_card.dart';
import 'package:freelancer/screen/widgets/invoice/client_invoices_section.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_detail_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_preview_screen.dart';
import 'package:freelancer/screen/widgets/invoice/order_invoices_gate.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../support/pd_harness.dart';

const _iban = 'NL91ABNA0417164300';

Map<String, dynamic> row({
  String id = 'inv-1',
  String status = 'sent',
  String kind = 'invoice',
  String role = 'seller',
  String? number = '2026-0001',
  int net = 14500,
  int vat = 3045,
  int gross = 17545,
  String? iban = _iban,
  String? noticeAt,
  String? paidAt,
  String? creditNoteId,
  String? creditNoteNumber,
  String? creditsId,
  String? creditsNumber,
  bool overdue = false,
  String? cancelReason,
  String? notes,
}) =>
    {
      'id': id,
      'kind': kind,
      'status': status,
      'my_role': role,
      'seller_id': 's',
      'client_id': 'c',
      'order_id': 'o1',
      'invoice_number': number,
      'issue_date': status == 'draft' ? null : '2026-12-01',
      'due_date': status == 'draft' ? null : '2026-12-15',
      'credits_invoice_id': creditsId,
      'credits_invoice_number': creditsNumber,
      'credit_note_id': creditNoteId,
      'credit_note_number': creditNoteNumber,
      'bill_to_name': 'Acme BV',
      'bill_to_address_line1': 'Straat 1',
      'bill_to_postal_code': '3511 AB',
      'bill_to_city': 'Utrecht',
      'bill_to_country': 'NL',
      'seller_legal_name': 'Jan Jansen',
      'seller_address_line1': 'Dorpsstraat 1',
      'seller_postal_code': '1234 AB',
      'seller_city': 'Utrecht',
      'seller_country': 'NL',
      'seller_tax_regime': 'nl_standard',
      'seller_kvk_number': '12345678',
      'seller_vat_id': 'NL123456789B01',
      'seller_iban': iban,
      'seller_bic': 'ABNANL2A',
      'net_total_cents': net,
      'vat_total_cents': vat,
      'gross_total_cents': gross,
      'vat_breakdown': [
        {'vat_code': 'nl_21', 'rate_bp': 2100, 'net_cents': net, 'vat_cents': vat}
      ],
      'sent_at': status == 'draft' ? null : '2026-12-01T09:00:00Z',
      'paid_at': paidAt,
      'paid_on': paidAt == null ? null : '2026-12-03',
      'employer_paid_notice_at': noticeAt,
      'cancel_reason': cancelReason,
      'cancelled_at': status == 'cancelled' ? '2026-12-04T09:00:00Z' : null,
      'notes': notes,
      'is_overdue': overdue,
      'created_at': '2026-11-30T10:00:00Z',
      'updated_at': '2026-12-01T09:00:00Z',
    };

Map<String, dynamic> lineRow({String id = 'l1', int price = 1500}) => {
      'id': id,
      'invoice_id': 'inv-1',
      'position': 1,
      'description': '2026-11-03, 480 min',
      'quantity': 8,
      'unit': 'hour',
      'unit_price_cents': price,
      'vat_code': 'nl_21',
      'vat_rate_bp': 2100,
      'line_net_cents': price * 8,
      'hour_report_id': 'r1',
      'work_date': '2026-11-03',
    };

/// In-memory stand-in for the invoice backend (views + RPCs).
class Be {
  final rows = <String, Map<String, dynamic>>{};
  final lines = <String, List<Map<String, dynamic>>>{};
  final calls = <String>[];
  final args = <String, Map<String, dynamic>>{};
  String? failOp;
  String failWith = 'invoice_wrong_status';
  bool lostSendResponse = false; // server sends, the answer never arrives
  bool getFails = false;

  Be([List<Map<String, dynamic>> initial = const []]) {
    for (final r in initial) {
      rows[r['id'] as String] = Map.of(r);
      lines[r['id'] as String] = [lineRow()];
    }
  }

  void install() {
    InvoiceService.testTransport = (op, a) async {
      calls.add(op);
      args[op] = a;
      if (op == 'getInvoice' && getFails) throw Exception('offline');
      if (failOp == op) {
        throw PostgrestException(message: failWith, code: 'P0001');
      }
      switch (op) {
        case 'getInvoice':
          return rows[a['id']];
        case 'listLines':
          return lines[a['id']] ?? const [];
        case 'listMyInvoices':
          return rows.values
              .where((r) => a['orderId'] == null || r['order_id'] == a['orderId'])
              .toList();
        case 'getMyDetails':
          return {
            'legal_name': 'Jan Jansen',
            'address_line1': 'Dorpsstraat 1',
            'postal_code': '1234 AB',
            'city': 'Utrecht',
            'country': 'NL',
            'tax_regime': 'nl_standard',
            'kvk_number': '12345678',
            'vat_id': 'NL123456789B01',
            'iban': _iban,
            'payment_term_days': 14,
          };
        case 'send_invoice':
          final r = rows[a['p_invoice_id']]!;
          r['status'] = 'sent';
          r['invoice_number'] = '2026-0001';
          r['issue_date'] = '2026-12-05';
          r['due_date'] = '2026-12-19';
          r['seller_legal_name'] = 'Jan Jansen';
          r['seller_iban'] = _iban;
          if (lostSendResponse) throw Exception('connection lost');
          return {
            'invoice_id': r['id'],
            'invoice_number': '2026-0001',
            'chat_posted': true,
          };
        case 'mark_invoice_paid':
          final r = rows[a['p_invoice_id']]!;
          r['status'] = 'paid';
          r['paid_at'] = '2026-12-05T10:00:00Z';
          r['paid_on'] = a['p_paid_on'] ?? '2026-12-05';
          return null;
        case 'mark_invoice_unpaid':
          final r = rows[a['p_invoice_id']]!;
          r['status'] = 'sent';
          r['paid_at'] = null;
          r['paid_on'] = null;
          return null;
        case 'notify_invoice_paid':
          rows[a['p_invoice_id']]!['employer_paid_notice_at'] =
              '2026-12-05T11:00:00Z';
          return null;
        case 'cancel_invoice':
          final r = rows[a['p_invoice_id']]!;
          r['status'] = 'cancelled';
          r['credit_note_id'] = 'cn-1';
          r['credit_note_number'] = '2026-0002';
          r['cancel_reason'] = a['p_reason'];
          rows['cn-1'] = row(
              id: 'cn-1',
              kind: 'credit_note',
              number: '2026-0002',
              net: -r['net_total_cents'] as int,
              vat: -r['vat_total_cents'] as int,
              gross: -r['gross_total_cents'] as int,
              creditsId: r['id'] as String,
              creditsNumber: '2026-0001',
              notes: a['p_reason'] as String);
          lines['cn-1'] = [lineRow(id: 'cl1', price: -1500)];
          return 'cn-1';
      }
      return null;
    };
  }
}

Future<void> pump(
  WidgetTester t,
  Widget home, {
  Locale locale = const Locale('en'),
  double scale = 1.0,
  Size size = const Size(375, 667),
}) async {
  pdIgnoreFontErrors();
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (c, w) => MediaQuery(
      data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
      child: w!,
    ),
    home: home,
  ));
  await t.pumpAndSettle();
}

Future<void> scrollAll(WidgetTester t) async {
  final scroll = find.byType(SingleChildScrollView).first;
  for (var i = 0; i < 16; i++) {
    await t.drag(scroll, const Offset(0, -300));
    await t.pump();
  }
}

Widget detail({String id = 'inv-1', bool seller = true}) =>
    InvoiceDetailScreen(invoiceId: id, isSellerHint: seller);

void main() {
  setUpAll(() async {
    pdSetUp();
    await initializeDateFormatting('nl');
    await initializeDateFormatting('en');
  });
  late Be be;
  setUp(() {
    be = Be([row()])..install();
    final reg = File('assets/fonts/Roboto-Regular.ttf').readAsBytesSync();
    final bold = File('assets/fonts/Roboto-Bold.ttf').readAsBytesSync();
    InvoicePdfBuilder.testFonts = () async => (
          ByteData.sublistView(Uint8List.fromList(reg)),
          ByteData.sublistView(Uint8List.fromList(bold)),
        );
  });
  tearDown(() {
    InvoiceService.testTransport = null;
    InvoicePdfShare.testShare = null;
    InvoicePdfBuilder.testFonts = null;
  });

  Color? fill(WidgetTester t, Finder f) {
    final b = t.widget<ElevatedButton>(f);
    return b.style?.backgroundColor?.resolve({});
  }

  group('send from the preview', () {
    Widget host() => Builder(
          builder: (c) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(c).push(MaterialPageRoute(
                    builder: (_) =>
                        const InvoicePreviewScreen(invoiceId: 'inv-1'))),
                child: const Text('open'),
              ),
            ),
          ),
        );

    setUp(() {
      be = Be([row(status: 'draft', number: null, iban: null)])..install();
    });

    testWidgets(
        'confirm sheet shows name, total, term and payment notice; send calls send_invoice and opens the detail with the new number',
        (t) async {
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      expect(find.text('Send invoice to Acme BV?'), findsOneWidget);
      expect(find.textContaining('assigned now'), findsOneWidget);
      expect(find.textContaining('175.45'), findsWidgets);
      expect(find.text('Payment term: 14 days after sending'), findsOneWidget);
      expect(find.textContaining('Not via HupWorks'), findsOneWidget);
      expect(be.calls.contains('send_invoice'), isFalse);

      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(be.args['send_invoice'], {'p_invoice_id': 'inv-1'});
      // Draft screens are gone; the detail shows the number the DB assigned.
      expect(find.text('Preview, number assigned on send'), findsNothing);
      expect(find.text('2026-0001'), findsWidgets);
      expect(find.text('Share PDF'), findsOneWidget);
      expect(find.text('Invoice 2026-0001 sent'), findsOneWidget);
    });

    testWidgets('Cancel closes the sheet without sending', (t) async {
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      await t.tap(find.text('Cancel'));
      await t.pumpAndSettle();
      expect(be.calls.contains('send_invoice'), isFalse);
      expect(find.text('Send invoice to Acme BV?'), findsNothing);
      expect(find.text('Preview, number assigned on send'), findsOneWidget);
    });

    testWidgets(
        'a failed send says nothing was changed, keeps the sheet and can be retried',
        (t) async {
      be.failOp = 'send_invoice';
      be.failWith = 'invoice_incomplete';
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(find.textContaining('Not sent. Nothing was changed.'),
          findsOneWidget);
      expect(find.text('Send invoice to Acme BV?'), findsOneWidget);
      expect(be.rows['inv-1']!['status'], 'draft');
      be.failOp = null;
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(find.text('Invoice 2026-0001 sent'), findsOneWidget);
    });

    testWidgets(
        'lost response: the invoice is re-read and a sent invoice counts as success',
        (t) async {
      be.lostSendResponse = true;
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(find.textContaining('Nothing was changed'), findsNothing);
      expect(find.text('Invoice 2026-0001 sent'), findsOneWidget);
      expect(find.text('Share PDF'), findsOneWidget);
      expect(be.calls.where((c) => c == 'send_invoice').length, 1);
    });

    testWidgets('retry after invoice_wrong_status on a sent invoice is a success',
        (t) async {
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      // somebody (a retry, another phone) sent it meanwhile
      be.rows['inv-1']!['status'] = 'sent';
      be.rows['inv-1']!['invoice_number'] = '2026-0001';
      be.failOp = 'send_invoice';
      be.failWith = 'invoice_wrong_status';
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(find.textContaining('Nothing was changed'), findsNothing);
      expect(find.text('Invoice 2026-0001 sent'), findsOneWidget);
    });

    testWidgets('network error with a confirmed draft says nothing changed',
        (t) async {
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      InvoiceService.testTransport = (op, a) async {
        if (op == 'send_invoice') throw Exception('offline');
        return be.rows['inv-1'];
      };
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(find.textContaining('Nothing was changed'), findsOneWidget);
    });

    testWidgets(
        'network error and the re-read fails too: never claims nothing changed',
        (t) async {
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Send invoice'));
      await t.pumpAndSettle();
      InvoiceService.testTransport = (op, a) async => throw Exception('offline');
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(find.textContaining('Nothing was changed'), findsNothing);
      expect(find.textContaining('could not confirm'), findsOneWidget);
    });

    testWidgets('double tap on Send invoice opens one sheet', (t) async {
      await pump(t, host());
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      final b = find.text('Send invoice');
      await t.tap(b);
      await t.tap(b, warnIfMissed: false);
      await t.pumpAndSettle();
      expect(find.text('Send invoice to Acme BV?'), findsOneWidget);
      await t.tap(find.text('Send'));
      await t.pumpAndSettle();
      expect(be.calls.where((c) => c == 'send_invoice').length, 1);
    });

    testWidgets('error state at NL 2.0x on a small screen keeps both buttons reachable',
        (t) async {
      be.failOp = 'send_invoice';
      be.failWith = 'invoice_incomplete';
      await pump(t, host(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Factuur versturen'));
      await t.pumpAndSettle();
      await t.tap(find.text('Versturen'));
      await t.pumpAndSettle();
      expect(find.textContaining('Niet verstuurd'), findsOneWidget);
      for (final label in ['Versturen', 'Annuleren']) {
        final r = t.getRect(find.text(label));
        expect(r.bottom, lessThanOrEqualTo(568), reason: label);
        expect(r.top, greaterThanOrEqualTo(0), reason: label);
      }
      expect(t.takeException(), isNull);
    });

    testWidgets('NL 2.0x 320x568: sheet and preview do not overflow',
        (t) async {
      await pump(t, host(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Factuur versturen'));
      await t.pumpAndSettle();
      expect(find.textContaining('Factuur versturen aan Acme BV'),
          findsOneWidget);
      expect(t.takeException(), isNull);
    });
  });

  group('seller detail', () {
    testWidgets('sent invoice: mark paid, share, cancel; no employer actions',
        (t) async {
      await pump(t, detail());
      expect(find.text('2026-0001'), findsWidgets);
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsOneWidget);
      expect(find.text('Share PDF'), findsOneWidget);
      expect(find.text("I've paid, tell the freelancer"), findsNothing);
      await scrollAll(t);
      expect(find.text('Cancel invoice (credit note)'), findsOneWidget);
      expect(find.textContaining('does not process payments'), findsWidgets);
      // seller teal
      expect(fill(t, find.widgetWithText(ElevatedButton, 'Mark as paid')),
          kSecondaryFill);
    });

    testWidgets('mark paid: confirm dialog, RPC, status paid, then undo',
        (t) async {
      await pump(t, detail());
      await t.tap(find.widgetWithText(ElevatedButton, 'Mark as paid'));
      await t.pumpAndSettle();
      expect(find.text('Mark as paid?'), findsOneWidget);
      expect(find.textContaining('HupWorks does not process payments'),
          findsWidgets);
      await t.tap(find.widgetWithText(TextButton, 'Mark as paid'));
      await t.pumpAndSettle();
      // no explicit date chosen: the server default (today) is used
      expect(be.args['mark_invoice_paid'], {'p_invoice_id': 'inv-1'});
      expect(find.text('Marked as paid'), findsOneWidget);
      expect(find.text('Undo paid'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsNothing);
      expect(find.textContaining('Paid on'), findsWidgets);

      await t.tap(find.text('Undo paid'));
      await t.pumpAndSettle();
      expect(find.text('Undo paid?'), findsOneWidget);
      expect(find.textContaining('employer is not notified'), findsOneWidget);
      await t.tap(find.widgetWithText(TextButton, 'Undo paid'));
      await t.pumpAndSettle();
      expect(be.calls.contains('mark_invoice_unpaid'), isTrue);
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsOneWidget);
    });

    testWidgets('a mark-paid failure shows a friendly message and refetches',
        (t) async {
      be.failOp = 'mark_invoice_paid';
      be.failWith = 'invoice_wrong_status';
      await pump(t, detail());
      await t.tap(find.widgetWithText(ElevatedButton, 'Mark as paid'));
      await t.pumpAndSettle();
      await t.tap(find.widgetWithText(TextButton, 'Mark as paid'));
      await t.pumpAndSettle();
      expect(find.textContaining('invoice_wrong_status'), findsNothing);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(be.calls.where((c) => c == 'getInvoice').length, greaterThan(1));
    });

    testWidgets('cancel needs a reason, creates the credit note, shows it',
        (t) async {
      await pump(t, detail());
      await scrollAll(t);
      await t.tap(find.text('Cancel invoice (credit note)'));
      await t.pumpAndSettle();
      expect(find.text('Cancel this invoice?'), findsOneWidget);
      final confirm = find.widgetWithText(TextButton, 'Cancel invoice');
      expect(t.widget<TextButton>(confirm).onPressed, isNull);
      await t.enterText(find.byType(TextField), 'Wrong hours');
      await t.pump();
      expect(t.widget<TextButton>(confirm).onPressed, isNotNull);
      await t.tap(confirm);
      await t.pumpAndSettle();
      expect(be.args['cancel_invoice'],
          {'p_invoice_id': 'inv-1', 'p_reason': 'Wrong hours'});
      expect(find.text('Credit note 2026-0002 created'), findsOneWidget);
      expect(find.text('Cancelled'), findsWidgets);
      expect(find.text('Credited by credit note 2026-0002'), findsOneWidget);
      expect(find.text('Cancel invoice (credit note)'), findsNothing);
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsNothing);
    });

    testWidgets("shows the employer's I've paid notice as an attention note",
        (t) async {
      be = Be([row(noticeAt: '2026-12-04T10:00:00Z')])..install();
      await pump(t, detail());
      expect(find.textContaining('The employer says they paid'), findsOneWidget);
      expect(find.textContaining('Check your bank'), findsOneWidget);
      // status stays sent, seller still has to mark it
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsOneWidget);
    });

    testWidgets('credit note: negative total, link to the invoice, share only',
        (t) async {
      be = Be([
        row(
            id: 'cn-1',
            kind: 'credit_note',
            number: '2026-0002',
            net: -14500,
            vat: -3045,
            gross: -17545,
            creditsId: 'inv-1',
            creditsNumber: '2026-0001',
            notes: 'Wrong hours')
      ])
        ..install();
      await pump(t, detail(id: 'cn-1'));
      expect(find.text('Credit note'), findsWidgets);
      expect(find.textContaining('-€175.45'), findsWidgets);
      expect(find.text('View invoice 2026-0001'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsNothing);
      expect(find.text('Share PDF'), findsOneWidget);
      await scrollAll(t);
      expect(find.text('Cancel invoice (credit note)'), findsNothing);
    });

    testWidgets('share PDF builds the PDF from the snapshot and shares it',
        (t) async {
      String? name;
      int size = 0;
      InvoicePdfShare.testShare = (b, n) async {
        name = n;
        size = b.length;
      };
      await pump(t, detail());
      await t.tap(find.text('Share PDF'));
      await t.pumpAndSettle();
      expect(name, 'Factuur-2026-0001.pdf');
      expect(size, greaterThan(3000));
    });

    testWidgets('a PDF failure shows a message', (t) async {
      InvoicePdfShare.testShare = (b, n) async => throw StateError('x');
      await pump(t, detail());
      await t.tap(find.text('Share PDF'));
      await t.pumpAndSettle();
      expect(find.text('Could not create the PDF. Try again.'), findsOneWidget);
    });

    testWidgets('reloads when invoice data changes (notification)', (t) async {
      await pump(t, detail());
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsOneWidget);
      be.rows['inv-1']!['employer_paid_notice_at'] = '2026-12-05T12:00:00Z';
      InvoiceService.notifyChanged();
      await t.pumpAndSettle();
      expect(find.textContaining('The employer says they paid'), findsOneWidget);
    });
  });

  group('employer view', () {
    setUp(() {
      be = Be([row(role: 'client')])..install();
    });

    testWidgets(
        'pay block shows the snapshot IBAN with copy; only share and I paid; no seller actions',
        (t) async {
      await pump(t, detail(seller: false));
      expect(find.text('Pay Jan Jansen directly'), findsOneWidget);
      expect(find.text('NL91 ABNA 0417 1643 00'), findsOneWidget);
      expect(find.byTooltip('Copy IBAN'), findsOneWidget);
      expect(find.byTooltip('Copy reference'), findsOneWidget);
      expect(find.text('2026-0001'), findsWidgets);
      expect(find.textContaining('HupWorks never takes or holds money'),
          findsOneWidget);
      expect(find.text('Share PDF'), findsOneWidget);
      expect(find.text("I've paid, tell the freelancer"), findsOneWidget);
      // Role gating: the employer can never mark paid, undo or cancel.
      expect(find.widgetWithText(ElevatedButton, 'Mark as paid'), findsNothing);
      expect(find.text('Undo paid'), findsNothing);
      await scrollAll(t);
      expect(find.text('Cancel invoice (credit note)'), findsNothing);
      // employer orange
      expect(fill(t, find.widgetWithText(ElevatedButton, 'Share PDF')),
          kPrimaryFill);
    });

    testWidgets('copy IBAN puts the plain IBAN on the clipboard',
        (t) async {
      String? copied;
      t.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      });
      addTearDown(() => t.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null));
      await pump(t, detail(seller: false));
      await t.tap(find.byTooltip('Copy IBAN'));
      await t.pumpAndSettle();
      expect(copied, _iban);
      expect(find.text('Copied'), findsOneWidget);
    });

    testWidgets("I've paid: confirm, notify RPC once, then the button is gone",
        (t) async {
      await pump(t, detail(seller: false));
      await t.tap(find.text("I've paid, tell the freelancer"));
      await t.pumpAndSettle();
      expect(find.text('Tell the freelancer you paid?'), findsOneWidget);
      expect(find.textContaining('HupWorks does not process payments'),
          findsWidgets);
      await t.tap(find.text('Send notice'));
      await t.pumpAndSettle();
      expect(be.args['notify_invoice_paid'], {'p_invoice_id': 'inv-1'});
      expect(be.calls.contains('mark_invoice_paid'), isFalse);
      expect(find.text('The freelancer has been notified'), findsNothing); // note on screen instead
      expect(find.text("I've paid, tell the freelancer"), findsNothing);
      expect(find.textContaining('You told the freelancer you paid on'),
          findsOneWidget);
      expect(find.text('Share PDF'), findsOneWidget);
    });

    testWidgets('notice already sent: no I\'ve paid button on open', (t) async {
      be = Be([row(role: 'client', noticeAt: '2026-12-04T10:00:00Z')])
        ..install();
      await pump(t, detail(seller: false));
      expect(find.text("I've paid, tell the freelancer"), findsNothing);
      expect(find.textContaining('You told the freelancer you paid on'),
          findsOneWidget);
    });

    testWidgets('paid by the freelancer: no pay block, no actions', (t) async {
      be = Be([row(role: 'client', status: 'paid', paidAt: '2026-12-03T10:00:00Z')])
        ..install();
      await pump(t, detail(seller: false));
      expect(find.textContaining('The freelancer marked this invoice as paid'),
          findsOneWidget);
      expect(find.textContaining('Pay Jan Jansen directly'), findsNothing);
      expect(find.text("I've paid, tell the freelancer"), findsNothing);
    });

    testWidgets('cancelled invoice: no pay block, explains and links the credit note',
        (t) async {
      be = Be([
        row(
            role: 'client',
            status: 'cancelled',
            creditNoteId: 'cn-1',
            creditNoteNumber: '2026-0002')
      ])
        ..install();
      await pump(t, detail(seller: false));
      expect(find.textContaining('You do not have to pay it'), findsOneWidget);
      expect(find.text('View credit note'), findsOneWidget);
      expect(find.textContaining('Pay Jan Jansen directly'), findsNothing);
    });

    testWidgets('a draft-like row without IBAN shows no pay block', (t) async {
      be = Be([row(role: 'client', iban: null)])..install();
      await pump(t, detail(seller: false));
      expect(find.textContaining('Pay Jan Jansen directly'), findsNothing);
      expect(find.textContaining('NL91'), findsNothing);
    });

    testWidgets("employer I've paid failure is mapped, not shown raw", (t) async {
      be.failOp = 'notify_invoice_paid';
      be.failWith = 'invoice_notice_already_sent';
      await pump(t, detail(seller: false));
      await t.tap(find.text("I've paid, tell the freelancer"));
      await t.pumpAndSettle();
      await t.tap(find.text('Send notice'));
      await t.pumpAndSettle();
      expect(find.textContaining('invoice_notice_already_sent'), findsNothing);
      expect(find.byType(SnackBar), findsOneWidget);
    });
  });

  group('NL 2.0x on 320x568 (no overflow)', () {
    Future<void> check(WidgetTester t, Widget w) async {
      await pump(t, w,
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await scrollAll(t);
      expect(t.takeException(), isNull);
    }

    testWidgets('seller sent', (t) async {
      be = Be([row(overdue: true, noticeAt: '2026-12-04T10:00:00Z')])..install();
      await check(t, detail());
    });
    testWidgets('seller paid', (t) async {
      be = Be([row(status: 'paid', paidAt: '2026-12-03T10:00:00Z')])..install();
      await check(t, detail());
    });
    testWidgets('seller cancelled', (t) async {
      be = Be([
        row(
            status: 'cancelled',
            creditNoteId: 'cn-1',
            creditNoteNumber: '2026-0002',
            cancelReason: 'Verkeerde uren')
      ])
        ..install();
      await check(t, detail());
    });
    testWidgets('credit note, big amounts', (t) async {
      be = Be([
        row(
            id: 'cn-1',
            kind: 'credit_note',
            number: '2026-0002',
            net: -1195061727,
            vat: -250962963,
            gross: -1446024690,
            creditsId: 'inv-1',
            creditsNumber: '2026-0001',
            notes: 'Verkeerde uren')
      ])
        ..install();
      await check(t, detail(id: 'cn-1'));
    });
    testWidgets('employer sent with pay block', (t) async {
      be = Be([row(role: 'client', overdue: true)])..install();
      await check(t, detail(seller: false));
    });
    testWidgets('employer, huge amount', (t) async {
      be = Be([row(role: 'client', gross: 1195061727, net: 1000000000, vat: 195061727)])
        ..install();
      await check(t, detail(seller: false));
    });
    testWidgets('mark paid dialog and cancel dialog', (t) async {
      await pump(t, detail(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.widgetWithText(ElevatedButton, 'Markeer als betaald'));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      await t.tap(find.text('Annuleren'));
      await t.pumpAndSettle();
      await scrollAll(t);
      await t.tap(find.textContaining('Factuur annuleren (creditnota)'));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
    testWidgets('employer I paid dialog', (t) async {
      be = Be([row(role: 'client')])..install();
      await pump(t, detail(seller: false),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.text('Ik heb betaald, laat het weten'));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
  });

  group('T-0208 review and QA fixes', () {
    testWidgets('double tap on Mark as paid opens one dialog, one RPC',
        (t) async {
      await pump(t, detail());
      final b = find.widgetWithText(ElevatedButton, 'Mark as paid');
      await t.tap(b);
      await t.tap(b, warnIfMissed: false);
      await t.pumpAndSettle();
      expect(find.text('Mark as paid?'), findsOneWidget);
      await t.tap(find.widgetWithText(TextButton, 'Mark as paid'));
      await t.pumpAndSettle();
      expect(be.calls.where((c) => c == 'mark_invoice_paid').length, 1);
    });

    testWidgets('the paid-on date picker is teal', (t) async {
      await pump(t, detail());
      await t.tap(find.widgetWithText(ElevatedButton, 'Mark as paid'));
      await t.pumpAndSettle();
      await t.tap(find.text('Change date'));
      await t.pumpAndSettle();
      final ctx = t.element(find.byType(DatePickerDialog));
      expect(Theme.of(ctx).colorScheme.primary, kSecondaryFill);
      // Cancel / OK are teal, not orange
      final th = DatePickerTheme.of(ctx);
      expect(th.confirmButtonStyle?.foregroundColor?.resolve({}), kSecondaryFill);
      expect(th.cancelButtonStyle?.foregroundColor?.resolve({}), kSecondaryFill);
      for (final label in ['Cancel', 'OK']) {
        final btn = find.descendant(
            of: find.byType(DatePickerDialog),
            matching: find.widgetWithText(TextButton, label));
        expect(btn, findsOneWidget, reason: label);
      }
    });

    testWidgets('date picker at NL 2.0x on 320x568: capped text, no overflow',
        (t) async {
      await pump(t, detail(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.widgetWithText(ElevatedButton, 'Markeer als betaald'));
      await t.pumpAndSettle();
      await t.ensureVisible(find.text('Datum wijzigen'));
      await t.tap(find.text('Datum wijzigen'));
      await t.pumpAndSettle();
      final ctx = t.element(find.byType(DatePickerDialog));
      expect(MediaQuery.textScalerOf(ctx).scale(10), lessThanOrEqualTo(13.01));
      expect(t.takeException(), isNull);
    });

    testWidgets('seller buttons: short label, equal heights, outside-the-app in the dialog',
        (t) async {
      await pump(t, detail());
      final a = t.getSize(find.widgetWithText(ElevatedButton, 'Mark as paid'));
      final b = t.getSize(find.widgetWithText(OutlinedButton, 'Share PDF'));
      expect(a.height, b.height);
      await t.tap(find.widgetWithText(ElevatedButton, 'Mark as paid'));
      await t.pumpAndSettle();
      expect(find.textContaining('outside the app'), findsWidgets);
    });

    testWidgets('cancel dialog: Back dismisses, Cancel invoice confirms',
        (t) async {
      await pump(t, detail());
      await scrollAll(t);
      await t.tap(find.text('Cancel invoice (credit note)'));
      await t.pumpAndSettle();
      expect(find.widgetWithText(TextButton, 'Back'), findsOneWidget);
      expect(find.widgetWithText(TextButton, 'Cancel invoice'), findsOneWidget);
      await t.tap(find.widgetWithText(TextButton, 'Back'));
      await t.pumpAndSettle();
      expect(be.calls.contains('cancel_invoice'), isFalse);
    });

    testWidgets('payment notice only while a sent invoice is open', (t) async {
      for (final r in [
        row(status: 'paid', paidAt: '2026-12-03T10:00:00Z'),
        row(status: 'cancelled'),
        row(id: 'cn-1', kind: 'credit_note', number: '2026-0002'),
      ]) {
        be = Be([r])..install();
        await pump(t, KeyedSubtree(key: UniqueKey(), child: detail(id: r['id'] as String)));
        expect(find.textContaining('does not process payments'), findsNothing,
            reason: '${r['status']} ${r['kind']}');
      }
      be = Be([row()])..install();
      await pump(t, KeyedSubtree(key: UniqueKey(), child: detail()));
      expect(find.textContaining('does not process payments'), findsWidgets);
    });

    testWidgets('employer overdue: due date in amber with an Overdue suffix',
        (t) async {
      be = Be([row(role: 'client', overdue: true)])..install();
      await pump(t, detail(seller: false));
      final f = find.text('Dec 15, 2026 · Overdue');
      expect(f, findsOneWidget);
      expect(t.widget<Text>(f).style!.color, const Color(0xFF9A3412));
    });

    testWidgets('header amount is one scaled line, never split mid-number',
        (t) async {
      be = Be([row(gross: 1195061727, net: 1000000000, vat: 195061727)])
        ..install();
      await pump(t, detail(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      final f = find.textContaining('11.950.617,27').first;
      expect(t.widget<Text>(f).maxLines, 1);
      expect(find.ancestor(of: f, matching: find.byType(FittedBox)),
          findsOneWidget);
      expect(t.takeException(), isNull);
    });

    testWidgets('credit-note PDF reads the credited invoice date', (t) async {
      be = Be([
        row(
            id: 'cn-1',
            kind: 'credit_note',
            number: '2026-0002',
            net: -14500,
            vat: -3045,
            gross: -17545,
            creditsId: 'inv-1',
            creditsNumber: '2026-0001'),
        row(),
      ])
        ..install();
      String? name;
      InvoicePdfShare.testShare = (b, n) async => name = n;
      await pump(t, detail(id: 'cn-1'));
      await t.tap(find.text('Share PDF'));
      await t.pumpAndSettle();
      expect(name, 'Creditnota-2026-0002.pdf');
      expect(be.args['getInvoice'], {'id': 'inv-1'});
    });

    test('lock-screen text for invoice notifications is generic', () {
      final nl = lookupAppLocalizations(const Locale('nl'));
      final en = lookupAppLocalizations(const Locale('en'));
      final g = genericInvoiceNotificationText(nl, 'invoice')!;
      expect(g.title, 'Je hebt een nieuwe factuur');
      expect(genericInvoiceNotificationText(en, 'invoice')!.title,
          'You have a new invoice');
      for (final ty in ['invoice', 'invoice_paid', 'invoice_paid_notice', 'credit_note']) {
        for (final l in [nl, en]) {
          final x = genericInvoiceNotificationText(l, ty)!;
          expect('${x.title} ${x.body}', isNot(matches(RegExp(r'\d'))),
              reason: 'no number or amount');
        }
      }
      expect(genericInvoiceNotificationText(en, 'message'), isNull);
    });

    testWidgets('a failed refetch does not bring back a hidden old card',
        (t) async {
      be = Be([row()])..install();
      await pump(
          t,
          const Scaffold(
              body: HideWhenOrderHasInvoices(
                  orderId: 'o1', child: Text('OLD PAYMENT CARD'))));
      expect(find.text('OLD PAYMENT CARD'), findsNothing);
      InvoiceService.testTransport = (op, a) async => throw Exception('offline');
      InvoiceService.notifyChanged();
      await t.pumpAndSettle();
      expect(find.text('OLD PAYMENT CARD'), findsNothing);
    });
  });

  group('chat card', () {
    Message msg({String type = 'invoice', String? invoiceId = 'inv-1'}) =>
        Message(
          id: 'm1',
          conversationId: 'c1',
          senderId: 's',
          content: 'Invoice 2026-0001 - EUR 175.45',
          isRead: false,
          createdAt: DateTime(2026, 12, 1, 9),
          messageType: type,
          invoiceId: invoiceId,
        );

    Widget card([Message? m]) => Scaffold(
          body: SingleChildScrollView(
            child: ChatInvoiceCard(
              message: m ?? msg(),
              isMine: false,
              formatTime: (d) => '09:00',
              smallAvatar: const SizedBox(width: 28),
            ),
          ),
        );

    test('Message.isInvoiceMessage for the new types only', () {
      expect(msg().isInvoiceMessage, isTrue);
      expect(msg(type: 'credit_note').isInvoiceMessage, isTrue);
      expect(msg(type: 'text').isInvoiceMessage, isFalse);
      expect(msg(invoiceId: null).isInvoiceMessage, isFalse);
      expect(msg(type: 'something_new').isInvoiceMessage, isFalse);
      expect(
          Message.fromMap({
            'id': 'm',
            'conversation_id': 'c',
            'sender_id': 's',
            'content': 'x',
            'created_at': '2026-12-01T09:00:00Z',
            'message_type': 'invoice',
            'invoice_id': 'inv-9',
          }).invoiceId,
          'inv-9');
    });

    testWidgets('seller (teal) card: number, amount on its own line, due date, notice, button',
        (t) async {
      await pump(t, card());
      expect(find.text('Invoice 2026-0001'), findsOneWidget);
      expect(find.text('€175.45'), findsOneWidget);
      expect(find.textContaining('Due '), findsOneWidget);
      expect(find.textContaining('Pay the freelancer directly'), findsOneWidget);
      expect(find.text('View invoice'), findsOneWidget);
      expect(find.textContaining('NL91'), findsNothing); // never the IBAN
      expect(fill(t, find.byType(ElevatedButton)), kSecondaryFill);
    });

    testWidgets('employer (orange) card opens the employer view', (t) async {
      be = Be([row(role: 'client')])..install();
      await pump(t, card());
      // full-width button, at least 48 high
      final bs = t.getSize(find.byType(ElevatedButton));
      final cs = t.getSize(find.byType(ChatInvoiceCard));
      expect(bs.height, greaterThanOrEqualTo(48));
      expect(bs.width, greaterThan(cs.width * 0.7));
      expect(fill(t, find.byType(ElevatedButton)), kPrimaryFill);
      await t.tap(find.text('View invoice'));
      await t.pumpAndSettle();
      expect(find.text('Pay Jan Jansen directly'), findsOneWidget);
      expect(find.text("I've paid, tell the freelancer"), findsOneWidget);
    });

    testWidgets('credit note card', (t) async {
      be = Be([
        row(
            id: 'cn-1',
            kind: 'credit_note',
            number: '2026-0002',
            net: -14500,
            vat: -3045,
            gross: -17545,
            creditsId: 'inv-1',
            creditsNumber: '2026-0001')
      ])
        ..install();
      await pump(t, card(msg(type: 'credit_note', invoiceId: 'cn-1')));
      expect(find.text('Credit note 2026-0002'), findsOneWidget);
      expect(find.textContaining('-€175.45'), findsOneWidget);
      expect(find.text('View credit note'), findsOneWidget);
    });

    testWidgets('unreadable invoice falls back to the plain text line',
        (t) async {
      be = Be()..install();
      await pump(t, card());
      expect(find.text('Invoice 2026-0001 - EUR 175.45'), findsOneWidget);
      expect(find.text('View invoice'), findsNothing);
    });

    testWidgets('NL 2.0x 320x568: big money and long text do not overflow',
        (t) async {
      be = Be([row(role: 'client', gross: 1195061727, net: 1000000000, vat: 195061727)])
        ..install();
      await pump(t, card(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(find.textContaining('11.950.617,27'), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  });

  group('employer contract block', () {
    Widget host() => Scaffold(
        body: SingleChildScrollView(
            child: const ClientInvoicesSection(orderId: 'o1')));

    testWidgets('lists sent invoices only (never drafts), opens the view',
        (t) async {
      be = Be([
        row(role: 'client'),
        row(id: 'inv-2', role: 'client', status: 'draft', number: null),
      ])
        ..install();
      await pump(t, host());
      expect(find.text('2026-0001'), findsOneWidget);
      expect(find.text('Jan Jansen'), findsOneWidget); // sender, not bill-to
      expect(find.text('Draft'), findsNothing);
      await t.tap(find.text('2026-0001'));
      await t.pumpAndSettle();
      expect(find.text('Pay Jan Jansen directly'), findsOneWidget);
    });

    testWidgets('empty state', (t) async {
      be = Be()..install();
      await pump(t, host());
      expect(find.text('No invoice yet'), findsOneWidget);
    });

    testWidgets('hidden when the backend is not installed', (t) async {
      InvoiceService.testTransport = (op, a) async =>
          throw PostgrestException(message: 'x', code: 'PGRST205');
      await pump(t, host());
      expect(find.text('Invoices'), findsNothing);
    });

    testWidgets('NL 2.0x 320x568 no overflow', (t) async {
      be = Be([row(role: 'client', overdue: true), row(id: 'i2', role: 'client', status: 'paid', paidAt: '2026-12-03T10:00:00Z')])
        ..install();
      await pump(t, host(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(t.takeException(), isNull);
    });
  });

  group('old payment card is hidden when the contract has an invoice', () {
    Widget host() => const Scaffold(
          body: HideWhenOrderHasInvoices(
              orderId: 'o1', child: Text('OLD PAYMENT CARD')),
        );

    test('rule: only non-draft invoices hide it', () {
      Invoice i(String s) => Invoice.fromJson(row(status: s));
      expect(HideWhenOrderHasInvoices.hasNonDraft([]), isFalse);
      expect(HideWhenOrderHasInvoices.hasNonDraft([i('draft')]), isFalse);
      for (final s in ['sent', 'paid', 'cancelled']) {
        expect(HideWhenOrderHasInvoices.hasNonDraft([i('draft'), i(s)]), isTrue,
            reason: s);
      }
    });

    testWidgets('sent invoice: hidden', (t) async {
      be = Be([row()])..install();
      await pump(t, host());
      expect(find.text('OLD PAYMENT CARD'), findsNothing);
    });

    testWidgets('paid and cancelled invoices: hidden', (t) async {
      for (final s in ['paid', 'cancelled']) {
        be = Be([row(status: s)])..install();
        await pump(t, host());
        expect(find.text('OLD PAYMENT CARD'), findsNothing, reason: s);
      }
    });

    testWidgets('no invoice or only a draft: the old card stays', (t) async {
      be = Be()..install();
      await pump(t, host());
      expect(find.text('OLD PAYMENT CARD'), findsOneWidget);
      be = Be([row(status: 'draft', number: null)])..install();
      await pump(t, host());
      expect(find.text('OLD PAYMENT CARD'), findsOneWidget);
    });

    testWidgets('backend missing or read error: the old card stays (fail open)',
        (t) async {
      for (final code in ['PGRST202', '42501', 'XX000']) {
        InvoiceService.testTransport = (op, a) async =>
            throw PostgrestException(message: 'x', code: code);
        await pump(t, host());
        expect(find.text('OLD PAYMENT CARD'), findsOneWidget, reason: code);
      }
    });

    testWidgets('hides when the first invoice is sent while it is on screen',
        (t) async {
      be = Be()..install();
      await pump(t, host());
      expect(find.text('OLD PAYMENT CARD'), findsOneWidget);
      be.rows['inv-1'] = row();
      InvoiceService.notifyChanged();
      await t.pumpAndSettle();
      expect(find.text('OLD PAYMENT CARD'), findsNothing);
    });
  });
}
