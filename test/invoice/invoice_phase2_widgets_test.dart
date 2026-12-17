import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/invoice/hour_report_picker_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_create_flow.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_editor_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_list_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_preview_screen.dart';
import 'package:freelancer/screen/widgets/invoice/seller_invoices_section.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../support/pd_harness.dart';

const _full = {
  'legal_name': 'Jan Jansen',
  'address_line1': 'Dorpsstraat 1',
  'postal_code': '1234 AB',
  'city': 'Utrecht',
  'country': 'NL',
  'tax_regime': 'nl_standard',
  'kvk_number': '12345678',
  'vat_id': 'NL123456789B01',
  'iban': 'NL91ABNA0417164300',
  'payment_term_days': 14,
};

Map<String, dynamic> _invRow({
  String id = 'inv-1',
  String status = 'draft',
  String kind = 'invoice',
  int net = 14500,
  int vat = 3045,
  int gross = 17545,
  String? number,
  String name = 'Acme BV',
  bool overdue = false,
}) =>
    {
      'id': id,
      'kind': kind,
      'status': status,
      'my_role': 'seller',
      'seller_id': 's',
      'client_id': 'c',
      'order_id': 'o1',
      'invoice_number': number,
      'bill_to_name': name,
      'bill_to_address_line1': 'Straat 1',
      'bill_to_postal_code': '1234 AB',
      'bill_to_city': 'Utrecht',
      'bill_to_country': 'NL',
      'net_total_cents': net,
      'vat_total_cents': vat,
      'gross_total_cents': gross,
      'vat_breakdown': [
        {
          'vat_code': 'nl_21',
          'rate_bp': 2100,
          'net_cents': net,
          'vat_cents': vat
        }
      ],
      'is_overdue': overdue,
      'created_at': '2026-12-01T10:00:00Z',
    };

Map<String, dynamic> _lineRow(
        {String id = 'l1', String? rep = 'r1', int price = 1500}) =>
    {
      'id': id,
      'invoice_id': 'inv-1',
      'position': 1,
      'description': rep == null ? 'Parking' : '2026-11-03, 480 min',
      'quantity': rep == null ? 1 : 8,
      'unit': rep == null ? 'fixed' : 'hour',
      'unit_price_cents': price,
      'vat_code': 'nl_21',
      'vat_rate_bp': 2100,
      'line_net_cents': rep == null ? price : price * 8,
      'hour_report_id': rep,
      'work_date': '2026-11-03',
    };

class _Backend {
  final calls = <String>[];
  final args = <String, Map<String, dynamic>>{};
  Map<String, dynamic>? details = {..._full};
  Map<String, dynamic> invoice = _invRow();
  List<Map<String, dynamic>> lines = [_lineRow()];
  List<Map<String, dynamic>> invoices = [];
  List<Map<String, dynamic>> reports = [
    {
      'hour_report_id': 'r1',
      'work_date': '2026-11-03',
      'minutes': 480,
      'suggested_quantity': 8,
      'suggested_unit_price_cents': 1500
    },
    {
      'hour_report_id': 'r2',
      'work_date': '2026-11-04',
      'minutes': 240,
      'suggested_quantity': 4,
      'suggested_unit_price_cents': null
    },
  ];
  Object? failOp;
  String? failWith;
  Map<String, dynamic>? afterSaveInvoice;

  void install() {
    InvoiceService.testTransport = (op, a) async {
      calls.add(op);
      args[op] = a;
      if (failOp == op) {
        throw failWith == null
            ? Exception('boom')
            : PostgrestException(message: failWith!, code: 'P0001');
      }
      switch (op) {
        case 'getMyDetails':
          return details;
        case 'getInvoice':
          return invoice;
        case 'listLines':
          return lines;
        case 'listMyInvoices':
          return invoices;
        case 'list_invoiceable_hour_reports':
          return reports;
        case 'create_invoice_draft':
          return 'inv-1';
        case 'save_invoice_draft':
          if (afterSaveInvoice != null) invoice = afterSaveInvoice!;
          return null;
        case 'delete_invoice_draft':
          return null;
      }
      return null;
    };
  }
}

Future<void> _pump(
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
    home: Scaffold(body: Builder(builder: (_) => home)),
  ));
  await t.pumpAndSettle();
}

Future<void> _scrollAll(WidgetTester t) async {
  final scroll = find.byType(SingleChildScrollView).first;
  for (var i = 0; i < 14; i++) {
    await t.drag(scroll, const Offset(0, -300));
    await t.pump();
  }
}

void main() {
  setUpAll(pdSetUp);
  late _Backend be;
  setUp(() {
    be = _Backend()..install();
  });
  tearDown(() => InvoiceService.testTransport = null);

  group('editor', () {
    testWidgets('shows prefilled lines and the DB totals', (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      // Carry-over polish: the label stays, the redundant helper is gone.
      expect(find.text('From accepted hours'), findsOneWidget);
      expect(find.textContaining('Quantity and date come from'), findsNothing);
      expect(find.text('Acme BV'), findsOneWidget);
      expect(find.textContaining('175.45'), findsWidgets); // DB gross
      expect(find.text('Hours Tue 3 Nov 2026'), findsOneWidget);
      expect(find.textContaining('480 min'), findsNothing);
      expect(find.text('Netherlands (NL)'), findsOneWidget);
      expect(find.textContaining('VAT scheme:'), findsOneWidget);
      expect(find.text('Totals (last saved)'), findsOneWidget);
      expect(find.textContaining('Draft saved'), findsOneWidget);
      expect(find.text('Save draft'), findsOneWidget);
      expect(find.text('Preview'), findsOneWidget);
      // Sending happens from the preview, not the editor.
      expect(find.text('Send invoice'), findsNothing);
      // payment notice present
      await _scrollAll(t);
      expect(find.textContaining('does not process payments'), findsOneWidget);
    });

    testWidgets(
        'editing a price keeps the DB total and shows a labelled estimate',
        (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.enterText(
          find.widgetWithText(TextField, 'Price excl. VAT'), '20,00');
      await t.pump();
      expect(find.textContaining('Unsaved changes'), findsWidgets);
      await _scrollAll(t);
      expect(find.textContaining('Estimate before saving, not final'),
          findsOneWidget);
      // authoritative total unchanged until the DB recomputes
      expect(find.textContaining('175.45'), findsWidgets);
      expect(find.textContaining('These totals are from your last save'),
          findsOneWidget);
    });

    testWidgets('save sends header+lines only, then re-reads DB totals',
        (t) async {
      be.afterSaveInvoice = _invRow(net: 16000, vat: 3360, gross: 19360);
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.enterText(
          find.widgetWithText(TextField, 'Price excl. VAT'), '20,00');
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      final sent = be.args['save_invoice_draft']!;
      expect(sent['p_invoice_id'], 'inv-1');
      final lines = sent['p_lines'] as List;
      expect(lines.single['unit_price_cents'], 2000);
      expect(lines.single['hour_report_id'], 'r1');
      expect(
          (lines.single as Map).keys.any((k) => k.toString().contains('net')),
          isFalse);
      expect((sent['p_header'] as Map)['bill_to_name'], 'Acme BV');
      // totals re-read from the DB after save
      expect(be.calls.last, 'getInvoice');
      expect(find.textContaining('193.60'), findsWidgets);
      expect(find.textContaining('Draft saved'), findsOneWidget);
    });

    testWidgets(
        'add manual line, invalid save is blocked and focuses the field',
        (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.ensureVisible(find.text('Add line'));
      await t.tap(find.text('Add line'));
      await t.pumpAndSettle();
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      expect(be.calls.contains('save_invoice_draft'), isFalse);
      expect(find.text('Check the fields marked in red.'), findsOneWidget);
      expect(find.text('Required'), findsWidgets);
      final desc = t.widget<TextField>(
          find.widgetWithText(TextField, 'Description').last);
      expect(desc.focusNode!.hasFocus, isTrue);
    });

    testWidgets('manual line payload has qty, unit, price, VAT', (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.ensureVisible(find.text('Add line'));
      await t.tap(find.text('Add line'));
      await t.pumpAndSettle();
      await t.enterText(
          find.widgetWithText(TextField, 'Description').last, 'Travel');
      await t.enterText(
          find.widgetWithText(TextField, 'Price excl. VAT').last, '25,00');
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      final lines = be.args['save_invoice_draft']!['p_lines'] as List;
      expect(lines, hasLength(2));
      expect(lines[1], {
        'description': 'Travel',
        'quantity': 1.0,
        'unit': 'hour',
        'unit_price_cents': 2500,
        'vat_code': 'nl_21',
      });
    });

    testWidgets('KOR regime: only the KOR code is offered', (t) async {
      be.details = {..._full, 'tax_regime': 'nl_kor'};
      be.lines = [_lineRow(rep: null)..['vat_code'] = 'kor'];
      be.invoice = _invRow(net: 1500, vat: 0, gross: 1500)
        ..['vat_breakdown'] = [
          {'vat_code': 'kor', 'rate_bp': 0, 'net_cents': 1500, 'vat_cents': 0}
        ];
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await _scrollAll(t);
      expect(find.text('No VAT (KOR)'), findsWidgets);
      expect(find.text('No VAT charged (KOR)'), findsOneWidget);
      expect(find.text('21% VAT'), findsNothing);
    });

    testWidgets('server error on save is mapped, not shown raw', (t) async {
      be.failOp = 'save_invoice_draft';
      be.failWith = 'invoice_wrong_status';
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.enterText(
          find.widgetWithText(TextField, 'Price excl. VAT'), '20,00');
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      expect(find.textContaining("can't be changed any more"), findsOneWidget);
      expect(find.textContaining('invoice_wrong_status'), findsNothing);
    });

    testWidgets('load error shows retry; retry loads', (t) async {
      be.failOp = 'getInvoice';
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      expect(find.text('Try again'), findsOneWidget);
      be.failOp = null;
      await t.tap(find.text('Try again'));
      await t.pumpAndSettle();
      expect(find.text('Save draft'), findsOneWidget);
    });

    testWidgets('delete draft asks, then deletes and leaves', (t) async {
      await _pump(
        t,
        Builder(
          builder: (c) => Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(c).push(MaterialPageRoute(
                  builder: (_) =>
                      const InvoiceEditorScreen(invoiceId: 'inv-1'))),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.byType(PopupMenuButton<String>));
      await t.pumpAndSettle();
      await t.tap(find.text('Delete draft'));
      await t.pumpAndSettle();
      expect(find.text('Delete this draft?'), findsOneWidget);
      await t.tap(find.text('Delete'));
      await t.pumpAndSettle();
      expect(be.calls, contains('delete_invoice_draft'));
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('back with unsaved changes asks to discard', (t) async {
      await _pump(
        t,
        Builder(
          builder: (c) => ElevatedButton(
            onPressed: () => Navigator.of(c).push(MaterialPageRoute(
                builder: (_) => const InvoiceEditorScreen(invoiceId: 'inv-1'))),
            child: const Text('open'),
          ),
        ),
      );
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.enterText(find.widgetWithText(TextField, 'Your reference'), 'X');
      await t.pump();
      expect(find.textContaining('Unsaved changes'), findsWidgets);
      await t.pageBack();
      await t.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      await t.tap(find.text('Keep editing'));
      await t.pumpAndSettle();
      expect(find.text('Save draft'), findsOneWidget);
    });

    for (final big in [true, false]) {
      testWidgets(
          'NL ${big ? '2.0x' : '1.0x'} 320x568: no overflow (lines, errors)',
          (t) async {
        be.lines = [
          _lineRow(),
          _lineRow(id: 'l2', rep: null)
            ..['description'] =
                'Reiskosten en parkeren op het terrein van de opdrachtgever te Amsterdam-Zuidoost',
        ];
        be.invoice = _invRow(
            net: 123456789,
            vat: 25925926,
            gross: 149382715,
            name: 'Van der Berg-Oosterhuis Administratie en Advies B.V.');
        await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'),
            locale: const Locale('nl'),
            scale: big ? 2.0 : 1.0,
            size: const Size(320, 568));
        await _scrollAll(t);
        expect(t.takeException(), isNull);
        // trigger the error state, then scroll again
        await t.enterText(
            find.widgetWithText(TextField, 'Omschrijving').last, '');
        await t.tap(find.text('Concept opslaan'));
        await t.pumpAndSettle();
        await _scrollAll(t);
        expect(t.takeException(), isNull);
        expect(find.text('Verplicht'), findsWidgets);
      });
    }

    testWidgets('error hint is docked at 1.0x, inside the scroll at 2.0x',
        (t) async {
      Future<void> run(double scale) async {
        await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'),
            scale: scale, size: const Size(320, 568));
        await t.ensureVisible(find.text('Add line'));
        await t.tap(find.text('Add line'));
        await t.pumpAndSettle();
        await t.tap(find.text('Save draft'));
        await t.pumpAndSettle();
      }

      await run(1.0);
      final bar = find.ancestor(
          of: find.text('Check the fields marked in red.'),
          matching: find.byType(SingleChildScrollView));
      expect(bar, findsNothing);
      await run(2.0);
      expect(
          find.ancestor(
              of: find.text('Check the fields marked in red.'),
              matching: find.byType(SingleChildScrollView)),
          findsWidgets);
    });
  });

  group('preview', () {
    testWidgets('draft preview: live seller details, masked IBAN, Send button',
        (t) async {
      await _pump(t, const InvoicePreviewScreen(invoiceId: 'inv-1'));
      expect(find.text('Preview, number assigned on send'), findsOneWidget);
      expect(find.text('Jan Jansen'), findsOneWidget);
      expect(find.textContaining('NL•• •••• 4300'), findsOneWidget);
      expect(find.textContaining('NL91'), findsNothing);
      // Phase 3: a draft can be sent from its preview.
      expect(find.text('Send invoice'), findsOneWidget);
      expect(find.textContaining('175.45'), findsWidgets);
    });

    testWidgets('NL 2.0x 320x568 no overflow', (t) async {
      be.lines = [_lineRow(), _lineRow(id: 'l2', rep: null)];
      await _pump(t, const InvoicePreviewScreen(invoiceId: 'inv-1'),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await _scrollAll(t);
      expect(t.takeException(), isNull);
    });
  });

  group('picker', () {
    testWidgets('all selected by default; deselect passes the subset',
        (t) async {
      await _pump(t, const HourReportPickerScreen(orderId: 'o1'));
      expect(find.text('2 selected'), findsOneWidget);
      expect(find.textContaining('No hourly rate'), findsOneWidget);
      await t.tap(find.byType(CheckboxListTile).last);
      await t.pumpAndSettle();
      expect(find.text('1 selected'), findsOneWidget);
      await t.tap(find.text('Create draft'));
      await t.pumpAndSettle();
      expect(be.args['create_invoice_draft']!['p_order_id'], 'o1');
      expect(be.args['create_invoice_draft']!['p_hour_report_ids'], ['r1']);
      // lands in the editor
      expect(find.text('Save draft'), findsOneWidget);
    });

    testWidgets('no hours: own lines still possible', (t) async {
      be.reports = [];
      await _pump(t, const HourReportPickerScreen(orderId: 'o1'));
      expect(
          find.textContaining('No accepted hours to invoice'), findsOneWidget);
      await t.tap(find.text('Create invoice with my own lines'));
      await t.pumpAndSettle();
      expect(be.args['create_invoice_draft']!['p_hour_report_ids'], isEmpty);
    });

    testWidgets('create error is mapped and the picker stays', (t) async {
      be.failOp = 'create_invoice_draft';
      be.failWith = 'hour_report_already_invoiced';
      await _pump(t, const HourReportPickerScreen(orderId: 'o1'));
      await t.tap(find.text('Create draft'));
      await t.pumpAndSettle();
      expect(find.text('Some hours are already on another invoice.'),
          findsOneWidget);
      expect(find.text('Create draft'), findsOneWidget);
    });

    testWidgets('NL 2.0x 320x568 no overflow', (t) async {
      await _pump(t, const HourReportPickerScreen(orderId: 'o1'),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(t.takeException(), isNull);
      expect(find.text('Concept maken'), findsOneWidget);
    });
  });

  group('gate + create flow', () {
    Future<void> pumpFlow(WidgetTester t, InvoiceDetailsOpener opener,
        {Future<SellerInvoiceDetails?> Function()? loader}) async {
      await _pump(
        t,
        Builder(
          builder: (c) => ElevatedButton(
            onPressed: () => InvoiceCreateFlow.start(c,
                orderId: 'o1',
                openDetails: opener,
                loadDetails: loader ?? InvoiceService.getMyDetails),
            child: const Text('go'),
          ),
        ),
      );
    }

    testWidgets('complete details go straight to the picker', (t) async {
      var opened = false;
      await pumpFlow(t, (_) async {
        opened = true;
        return true;
      });
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      expect(opened, isFalse);
      expect(find.text('Choose hours'), findsOneWidget);
    });

    testWidgets('incomplete: sheet, details form, then resumes into picker',
        (t) async {
      be.details = null;
      var opened = 0;
      await pumpFlow(t, (_) async {
        opened++;
        return true;
      });
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      expect(find.text('Add your invoice details first'), findsOneWidget);
      await t.tap(find.text('Add details'));
      await t.pumpAndSettle();
      expect(opened, 1);
      expect(find.text('Choose hours'), findsOneWidget);
    });

    testWidgets('Not now closes the sheet and does nothing else', (t) async {
      be.details = null;
      var opened = 0;
      await pumpFlow(t, (_) async {
        opened++;
        return true;
      });
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      await t.tap(find.text('Not now'));
      await t.pumpAndSettle();
      expect(opened, 0);
      expect(find.text('Choose hours'), findsNothing);
      expect(find.text('Add your invoice details first'), findsNothing);
    });

    testWidgets('form closed without saving does not resume', (t) async {
      be.details = null;
      await pumpFlow(t, (_) async => false);
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      await t.tap(find.text('Add details'));
      await t.pumpAndSettle();
      expect(find.text('Choose hours'), findsNothing);
    });

    testWidgets('failed details read shows an error, not the gate', (t) async {
      be.failOp = 'getMyDetails';
      await pumpFlow(t, (_) async => true);
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      expect(find.text('Add your invoice details first'), findsNothing);
      expect(find.textContaining("Couldn't load"), findsOneWidget);
    });

    testWidgets('gate sheet NL 2.0x 320x568 no overflow', (t) async {
      be.details = null;
      await _pump(
        t,
        Builder(
          builder: (c) => ElevatedButton(
            onPressed: () => InvoiceCreateFlow.start(c,
                orderId: 'o1', openDetails: (_) async => false),
            child: const Text('go'),
          ),
        ),
        locale: const Locale('nl'),
        scale: 2.0,
        size: const Size(320, 568),
      );
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      expect(find.text('Vul eerst je factuurgegevens in'), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  });

  group('contract section', () {
    testWidgets('with accepted hours: summary + Create invoice', (t) async {
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')));
      expect(find.text('12 h accepted, not yet invoiced'), findsOneWidget);
      expect(find.text('Create invoice'), findsOneWidget);
    });

    testWidgets('without hours: reason line and own-lines button', (t) async {
      be.reports = [];
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')));
      expect(find.textContaining('No accepted hours to invoice yet'),
          findsOneWidget);
      expect(find.text('Create invoice'), findsNothing);
      expect(find.text('Create invoice with my own lines'), findsOneWidget);
    });

    testWidgets('all hours invoiced + invoice rows with chip icon and word',
        (t) async {
      be.reports = [];
      be.invoices = [
        _invRow(),
        _invRow(id: 'i2', status: 'sent', number: '2026-0001', overdue: true),
        _invRow(id: 'i3', status: 'paid', number: '2026-0002'),
        _invRow(id: 'i4', status: 'cancelled', number: '2026-0003'),
      ];
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')),
          size: const Size(375, 1400));
      expect(
          find.text('All accepted hours are on an invoice.'), findsOneWidget);
      for (final w in ['Draft', 'Sent', 'Paid', 'Cancelled', 'Overdue']) {
        expect(find.text(w), findsWidgets, reason: w);
      }
      expect(find.byIcon(Icons.send_outlined), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      expect(find.byIcon(Icons.block), findsOneWidget);
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(find.text('See all invoices'), findsOneWidget);
    });

    testWidgets('load error: mapped message and retry', (t) async {
      be.failOp = 'list_invoiceable_hour_reports';
      be.failWith = 'order_not_found';
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')));
      expect(find.text('This invoice could not be found.'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('NL 2.0x 320x568 no overflow', (t) async {
      be.invoices = [
        _invRow(
            id: 'i2',
            status: 'sent',
            number: '2026-0001',
            overdue: true,
            gross: 123456789,
            name: 'Van der Berg-Oosterhuis Administratie en Advies B.V.'),
      ];
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')),
          locale: const Locale('nl'),
          scale: 2.0,
          size: const Size(320, 568));
      expect(t.takeException(), isNull);
      expect(find.text('Factuur maken'), findsOneWidget);
      expect(find.textContaining('1.234.567,89'), findsOneWidget);
    });
  });

  group('list', () {
    testWidgets('filters and empty state', (t) async {
      be.invoices = [
        _invRow(),
        _invRow(id: 'i2', status: 'sent', number: '2026-0001'),
        _invRow(id: 'i3', status: 'paid', number: '2026-0002'),
      ];
      await _pump(t, const InvoiceListScreen());
      expect(find.text('2026-0001'), findsOneWidget);
      expect(
          find.textContaining('Pay the freelancer directly'), findsOneWidget);
      await t.tap(find.widgetWithText(InkWell, 'Paid').first);
      await t.pumpAndSettle();
      expect(find.text('2026-0001'), findsNothing);
      expect(find.text('2026-0002'), findsOneWidget);
      await t.tap(find.widgetWithText(InkWell, 'Cancelled').first);
      await t.pumpAndSettle();
      expect(find.text('No invoices yet'), findsOneWidget);
    });

    testWidgets('credit note shows its own chip', (t) async {
      be.invoices = [
        _invRow(
            id: 'cn',
            kind: 'credit_note',
            status: 'sent',
            number: '2026-0004',
            net: -100,
            vat: -21,
            gross: -121)
      ];
      await _pump(t, const InvoiceListScreen());
      expect(find.text('Credit note'), findsOneWidget);
      expect(find.textContaining('1.21'), findsOneWidget);
    });

    testWidgets('tapping a draft opens the editor', (t) async {
      be.invoices = [_invRow()];
      await _pump(t, const InvoiceListScreen());
      await t.tap(find.text('Acme BV'));
      await t.pumpAndSettle();
      expect(find.text('Save draft'), findsOneWidget);
    });

    testWidgets('load error maps through InvoiceError', (t) async {
      be.failOp = 'listMyInvoices';
      await _pump(t, const InvoiceListScreen());
      expect(
          find.text('Something went wrong. Please try again.'), findsOneWidget);
    });

    testWidgets('NL 2.0x 320x568 no overflow with long rows', (t) async {
      be.invoices = [
        for (var i = 0; i < 4; i++)
          _invRow(
              id: 'i$i',
              status: ['draft', 'sent', 'paid', 'cancelled'][i],
              number: i == 0 ? null : '2026-000$i',
              gross: 123456789,
              name: 'Van der Berg-Oosterhuis Administratie en Advies B.V.'),
      ];
      await _pump(t, const InvoiceListScreen(),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      final list = find.byType(Scrollable).first;
      for (var i = 0; i < 10; i++) {
        await t.drag(list, const Offset(0, -300));
        await t.pump();
      }
      expect(t.takeException(), isNull);
    });
  });

  group('batch 2 (review, QA, designer fixes)', () {
    testWidgets('PGRST202 hides the whole contract section', (t) async {
      be.failOp = 'list_invoiceable_hour_reports';
      be.failWith = null;
      InvoiceService.testTransport = (op, a) async {
        throw const PostgrestException(
            message: 'Could not find the function', code: 'PGRST202');
      };
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')));
      expect(find.text('Invoices'), findsNothing);
      expect(find.text('Try again'), findsNothing);
      expect(find.textContaining('went wrong'), findsNothing);
    });

    for (final code in ['PGRST205', '42883', '42P01']) {
      testWidgets('$code is treated as unavailable', (t) async {
        InvoiceService.testTransport = (op, a) async {
          throw PostgrestException(message: 'missing', code: code);
        };
        await _pump(
            t,
            const SingleChildScrollView(
                child: SellerInvoicesSection(orderId: 'o1')));
        expect(find.text('Invoices'), findsNothing);
      });
    }

    testWidgets('network failure keeps the card with Try again', (t) async {
      be.failOp = 'list_invoiceable_hour_reports';
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')));
      expect(find.text('Invoices'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      // what did load is still shown
      be.invoices = [_invRow()];
    });

    testWidgets('hours failing does not hide loaded invoices', (t) async {
      be.invoices = [_invRow()];
      be.failOp = 'list_invoiceable_hour_reports';
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')),
          size: const Size(375, 1200));
      expect(find.text('Acme BV'), findsWidgets);
      expect(find.text('Try again'), findsOneWidget);
    });

    test('isAvailable: cached, false only for a missing backend', () async {
      InvoiceService.resetAvailability();
      var probes = 0;
      InvoiceService.testTransport = (op, a) async {
        probes++;
        throw const PostgrestException(message: 'x', code: 'PGRST205');
      };
      expect(await InvoiceService.isAvailable(), isFalse);
      expect(await InvoiceService.isAvailable(), isFalse);
      expect(probes, 1);
      InvoiceService.testTransport = (op, a) async => [];
      expect(await InvoiceService.isAvailable(), isFalse); // still cached
      expect(await InvoiceService.isAvailable(force: true), isTrue);
      InvoiceService.resetAvailability();
      InvoiceService.testTransport = (op, a) async => throw Exception('net');
      expect(await InvoiceService.isAvailable(), isTrue); // not hidden
      InvoiceService.resetAvailability();
    });

    testWidgets('list filter chips are compact and share rows', (t) async {
      be.invoices = [_invRow()];
      await _pump(t, const InvoiceListScreen());
      final all = t.getRect(find.widgetWithText(InkWell, 'All').first);
      final paid = t.getRect(find.widgetWithText(InkWell, 'Sent').first);
      expect(all.width, lessThan(200));
      expect(paid.width, lessThan(200));
      expect(all.top, paid.top, reason: 'chips wrap, not one per row');
    });

    testWidgets('draft row: customer as title, Draft once, number note',
        (t) async {
      be.invoices = [_invRow()];
      await _pump(t, const InvoiceListScreen());
      expect(find.text('Draft'), findsWidgets);
      expect(find.text('Draft').evaluate().length, 2); // filter chip + row chip
      expect(find.text('Acme BV'), findsOneWidget);
      expect(find.text('Number assigned when sent'), findsOneWidget);
    });

    testWidgets('overdue shows the due date', (t) async {
      be.invoices = [
        _invRow(id: 'i2', status: 'sent', number: '2026-0001', overdue: true)
          ..['due_date'] = '2026-11-20'
      ];
      await _pump(t, const InvoiceListScreen());
      expect(find.textContaining('Overdue since'), findsOneWidget);
      expect(find.textContaining('2026'), findsWidgets);
    });

    testWidgets('NL overdue wording', (t) async {
      be.invoices = [
        _invRow(id: 'i2', status: 'sent', number: '2026-0001', overdue: true)
          ..['due_date'] = '2026-11-20'
      ];
      await _pump(t, const InvoiceListScreen(), locale: const Locale('nl'));
      expect(find.textContaining('Te laat sinds'), findsOneWidget);
    });

    testWidgets('preview of a sent invoice says Back, not Back to edit',
        (t) async {
      be.invoice = _invRow(status: 'sent', number: '2026-0001')
        ..['seller_legal_name'] = 'Jan Jansen';
      await _pump(t, const InvoicePreviewScreen(invoiceId: 'inv-1'));
      expect(find.text('Back'), findsOneWidget);
      expect(find.text('Back to edit'), findsNothing);
    });

    testWidgets('preview: localised hour text, lowercase unit, no empty To',
        (t) async {
      be.invoice = _invRow()
        ..['bill_to_name'] = null
        ..['bill_to_address_line1'] = null
        ..['bill_to_postal_code'] = null
        ..['bill_to_city'] = null
        ..['bill_to_country'] = null;
      await _pump(t, const InvoicePreviewScreen(invoiceId: 'inv-1'),
          locale: const Locale('nl'));
      expect(find.text('Uren di 3 nov 2026'), findsOneWidget);
      expect(find.text('Aan'), findsNothing);
      expect(find.textContaining(' uur × '), findsOneWidget);
      // heading does not repeat the numbering sentence
      expect(find.text('Het nummer wordt toegekend bij het versturen.'),
          findsNothing);
    });

    testWidgets(
        'payment notice: short under Create invoice, in the picker, '
        'and short at 2.0x in the editor', (t) async {
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')));
      expect(find.text('Pay the freelancer directly. Not via HupWorks.'),
          findsOneWidget);
      await _pump(t, const HourReportPickerScreen(orderId: 'o1'));
      expect(find.text('Pay the freelancer directly. Not via HupWorks.'),
          findsOneWidget);
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'), scale: 2.0);
      await _scrollAll(t);
      expect(find.textContaining('does not process payments'), findsNothing);
      expect(find.text('Pay the freelancer directly. Not via HupWorks.'),
          findsOneWidget);
    });

    testWidgets('country is a dropdown defaulting to NL; payload has NL',
        (t) async {
      be.invoice = _invRow()..['bill_to_country'] = null;
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      expect(find.text('Netherlands (NL)'), findsOneWidget);
      expect(
          find.widgetWithText(TextField, 'Country (2 letters)'), findsNothing);
      await t.enterText(find.widgetWithText(TextField, 'Your reference'), 'r');
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      expect(
          (be.args['save_invoice_draft']!['p_header']
              as Map)['bill_to_country'],
          'NL');
    });

    testWidgets('KOR: read-only VAT field says why', (t) async {
      be.details = {..._full, 'tax_regime': 'nl_kor'};
      be.lines = [_lineRow(rep: null)..['vat_code'] = 'kor'];
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await _scrollAll(t);
      expect(find.text('Set by your VAT scheme'), findsOneWidget);
      expect(find.textContaining('VAT scheme: No VAT, KOR'), findsOneWidget);
    });

    testWidgets('brand-new empty draft does not say "Draft saved"', (t) async {
      be.lines = [];
      be.invoice = _invRow(net: 0, vat: 0, gross: 0)
        ..['bill_to_name'] = null
        ..['bill_to_address_line1'] = null
        ..['bill_to_postal_code'] = null
        ..['bill_to_city'] = null
        ..['bill_to_country'] = null;
      be.invoice['vat_breakdown'] = [];
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      expect(find.textContaining('Draft saved'), findsNothing);
      expect(find.text('Number assigned when sent'), findsOneWidget);
    });

    testWidgets('unsaved edits: totals titled last saved, unsaved row on top',
        (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.enterText(
          find.widgetWithText(TextField, 'Price excl. VAT'), '20,00');
      await t.pump();
      await _scrollAll(t);
      expect(find.text('Totals (last saved)'), findsOneWidget);
      expect(find.textContaining('Unsaved changes. Estimate'), findsOneWidget);
    });

    testWidgets('NL 2.0x 320x568: section heading and button do not overflow',
        (t) async {
      be.reports = [];
      await _pump(
          t,
          const SingleChildScrollView(
              child: SellerInvoicesSection(orderId: 'o1')),
          locale: const Locale('nl'),
          scale: 2.0,
          size: const Size(320, 568));
      expect(t.takeException(), isNull);
      expect(find.text('Factuur maken met eigen regels'), findsOneWidget);
    });

    testWidgets('picker row: date and hours on separate lines (NL 2.0x)',
        (t) async {
      await _pump(t, const HourReportPickerScreen(orderId: 'o1'),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(find.textContaining('·'), findsNothing);
      expect(t.takeException(), isNull);
    });
  });
  group('T-0208 carry-over polish', () {
    testWidgets(
        'a draft the server just created is not claimed as "saved" (updated_at = created_at)',
        (t) async {
      be.invoice = {
        ..._invRow(),
        'created_at': '2026-12-01T10:00:00Z',
        'updated_at': '2026-12-01T10:00:00Z',
      };
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      // lines and the prefilled customer name exist, but nobody saved yet
      expect(find.text('Acme BV'), findsOneWidget);
      expect(find.textContaining('Draft saved'), findsNothing);
      expect(find.text('Draft'), findsWidgets); // the chip is still there
    });

    testWidgets('after a real save the editor says "Draft saved"', (t) async {
      be.invoice = {
        ..._invRow(),
        'created_at': '2026-12-01T10:00:00Z',
        'updated_at': '2026-12-01T10:00:00Z',
      };
      be.afterSaveInvoice = {
        ..._invRow(),
        'created_at': '2026-12-01T10:00:00Z',
        'updated_at': '2026-12-01T10:05:00Z',
      };
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      await t.enterText(
          find.widgetWithText(TextField, 'Price excl. VAT'), '20,00');
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      expect(find.textContaining('Draft saved'), findsOneWidget);
    });

    testWidgets('a draft saved earlier (updated_at later) shows "Draft saved"',
        (t) async {
      be.invoice = {
        ..._invRow(),
        'created_at': '2026-12-01T10:00:00Z',
        'updated_at': '2026-12-01T10:30:00Z',
      };
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'));
      expect(find.textContaining('Draft saved'), findsOneWidget);
    });

    testWidgets(
        '"Number assigned when sent" is its own caption, dropped at big text',
        (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'),
          locale: const Locale('nl'));
      expect(find.text('Nummer volgt bij versturen'), findsOneWidget);
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(find.text('Nummer volgt bij versturen'), findsNothing);
      expect(find.textContaining('Concept opgeslagen'), findsOneWidget);
      expect(t.takeException(), isNull);
    });

    testWidgets('no redundant helper under hour lines', (t) async {
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'),
          locale: const Locale('nl'));
      expect(find.text('Uit goedgekeurde uren'), findsOneWidget);
      expect(find.textContaining('komen uit de goedgekeurde uren'), findsNothing);
    });

    testWidgets('NL KOR hint has no hyphenated compound to break at 2.0x',
        (t) async {
      be.details = {..._full, 'tax_regime': 'nl_kor'};
      be.lines = [
        {..._lineRow(), 'vat_code': 'kor', 'vat_rate_bp': 0}
      ];
      await _pump(t, const InvoiceEditorScreen(invoiceId: 'inv-1'),
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(find.text('Vast door je regeling'), findsOneWidget);
      expect(find.textContaining('btw-'), findsNothing);
      expect(t.takeException(), isNull);
    });
  });
}
