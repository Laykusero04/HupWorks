import 'dart:convert';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:freelancer/core/invoice/invoice_pdf_builder.dart';
import 'package:freelancer/core/invoice/invoice_pdf_model.dart';
import 'package:freelancer/core/invoice/invoice_pdf_share.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';

Map<String, dynamic> inv({
  String kind = 'invoice',
  String status = 'sent',
  String regime = 'nl_standard',
  String country = 'NL',
  String? iban = 'NL91ABNA0417164300',
  String? number = '2026-0007',
  String? taxNote,
  List<Map<String, dynamic>>? breakdown,
  int net = 26500,
  int vat = 5565,
  int gross = 32065,
  String? notes,
  String? creditsNumber,
}) =>
    {
      'id': 'inv-1',
      'kind': kind,
      'status': status,
      'my_role': 'seller',
      'seller_id': 's',
      'client_id': 'c',
      'order_id': 'o1',
      'invoice_number': number,
      'issue_date': '2026-12-05',
      'due_date': '2026-12-19',
      'reference': 'PO-77',
      'notes': notes,
      'credits_invoice_number': creditsNumber,
      'bill_to_name': 'Acme BV',
      'bill_to_address_line1': 'Straat 1',
      'bill_to_postal_code': '3511 AB',
      'bill_to_city': 'Utrecht',
      'bill_to_country': 'NL',
      'bill_to_vat_id': 'NL999999999B01',
      'seller_legal_name': 'Jan Jansen',
      'seller_trade_name': 'Jansen Klus',
      'seller_address_line1': 'Dorpsstraat 1',
      'seller_postal_code': '1234 AB',
      'seller_city': 'Utrecht',
      'seller_country': country,
      'seller_tax_regime': regime,
      'seller_kvk_number': '12345678',
      'seller_vat_id': regime == 'nl_kor' ? null : 'NL123456789B01',
      'seller_other_tax_label': regime == 'other' ? 'GST' : null,
      'seller_iban': iban,
      'seller_bic': 'ABNANL2A',
      'seller_footer': 'Bedankt!',
      'tax_note': taxNote,
      'net_total_cents': net,
      'vat_total_cents': vat,
      'gross_total_cents': gross,
      'vat_breakdown': breakdown ??
          [
            {
              'vat_code': 'nl_21',
              'rate_bp': 2100,
              'net_cents': net,
              'vat_cents': vat
            }
          ],
      'sent_at': '2026-12-05T08:00:00Z',
      'created_at': '2026-12-01T10:00:00Z',
    };

Map<String, dynamic> line({
  String id = 'l1',
  String desc = '2026-11-03, 480 min',
  String? rep = 'r1',
  double qty = 8,
  String unit = 'hour',
  int price = 1500,
  String vatCode = 'nl_21',
  int rate = 2100,
  String? workDate = '2026-11-03',
}) =>
    {
      'id': id,
      'invoice_id': 'inv-1',
      'position': 1,
      'description': desc,
      'quantity': qty,
      'unit': unit,
      'unit_price_cents': price,
      'vat_code': vatCode,
      'vat_rate_bp': rate,
      'line_net_cents': (qty * price).round(),
      'hour_report_id': rep,
      'work_date': workDate,
    };

InvoicePdfModel model(Map<String, dynamic> i, List<Map<String, dynamic>> ls,
    {String lang = 'nl'}) {
  final l10n = lookupAppLocalizations(Locale(lang));
  return InvoicePdfModel.compose(Invoice.fromJson(i),
      ls.map(InvoiceLine.fromJson).toList(), l10n);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await initializeDateFormatting('nl');
    await initializeDateFormatting('en');
  });

  group('content (NL required fields)', () {
    test('Dutch invoice has every mandatory field', () {
      final m = model(inv(), [
        line(),
        line(id: 'l2', desc: 'Reiskosten', rep: null, qty: 1, unit: 'fixed',
            price: 2500, workDate: null)
      ]);
      final t = m.allText.join('\n');
      expect(m.language, 'nl');
      expect(m.title, 'FACTUUR');
      expect(t, contains('Factuurnummer: 2026-0007')); // sequential number
      expect(t, contains('Factuurdatum: 05-12-2026')); // invoice date
      expect(t, contains('Leveringsdatum/periode: 03-11-2026')); // delivery
      expect(t, contains('Vervaldatum: 19-12-2026')); // due date
      expect(t, contains('Jan Jansen')); // seller name
      expect(t, contains('Dorpsstraat 1'));
      expect(t, contains('1234 AB Utrecht'));
      expect(t, contains('KvK: 12345678'));
      expect(t, contains('Btw-id: NL123456789B01'));
      expect(t, contains('Acme BV')); // customer name + address
      expect(t, contains('Straat 1'));
      expect(t, contains('3511 AB Utrecht'));
      expect(t, contains('Btw-id: NL999999999B01')); // customer BTW
      expect(t, contains('Omschrijving')); // description heading
      expect(t, contains('Reiskosten'));
      expect(t, contains('21%')); // VAT rate per line
      expect(t, contains('Subtotaal excl. btw'));
      expect(t, contains('Btw 21% over')); // VAT per rate
      expect(t, contains('Totaal incl. btw'));
      // payment block: structured rows, IBAN bold
      final rows = {for (final r in m.paymentRows) r.label: r};
      expect(rows['IBAN']!.value, 'NL91 ABNA 0417 1643 00');
      expect(rows['IBAN']!.bold, isTrue);
      expect(rows['T.n.v.']!.value, 'Jan Jansen');
      expect(rows['BIC']!.value, 'ABNANL2A');
      expect(rows['Betalingskenmerk']!.value, '2026-0007');
      expect(rows['Vervaldatum']!.value, '19-12-2026');
      expect(rows['Bedrag']!.value.replaceAll('\u00a0', ' '), '€ 320,65');
      expect(t, contains('HupWorks verwerkt geen betalingen'));
      expect(t, contains('Bedankt!'));
      expect(t, contains('Kenmerk: PO-77'));
      expect(m.fileName, 'Factuur-2026-0007.pdf');
    });

    test('hour lines use the localized description, not the English auto text',
        () {
      final nl = model(inv(), [line()]);
      expect(nl.rows.single.description, 'Uren di 3 nov 2026');
      final en = model(inv(country: 'DE', regime: 'other'), [line()],
          lang: 'en');
      expect(en.language, 'en');
      expect(en.rows.single.description, 'Hours Tue 3 Nov 2026');
      expect(en.allText.join(' '), isNot(contains('480 min')));
    });

    test('a seller own text on an hour line is kept as typed', () {
      final m = model(inv(), [line(desc: 'Shift Rotterdam')]);
      expect(m.rows.single.description, 'Shift Rotterdam');
    });

    test('without any work date the delivery date is the invoice date', () {
      final m = model(inv(), [line(desc: 'Reiskosten', rep: null, workDate: null)]);
      expect(m.metaLines.join('\n'), contains('Leveringsdatum/periode: 05-12-2026'));
    });

    test('amounts use the euro sign and Dutch separators', () {
      final m = model(inv(), [line()]);
      final money = m.totals.last.value;
      expect(money.replaceAll(' ', ' '), '€ 320,65');
    });

    test('delivery period spans the first to the last work date', () {
      final m = model(inv(), [
        line(workDate: '2026-11-03'),
        line(id: 'l2', workDate: '2026-11-14')
      ]);
      expect(m.metaLines.join('\n'),
          contains('Leveringsdatum/periode: 03-11-2026 - 14-11-2026'));
    });

    test('KOR: no VAT column or rows, tax note printed, no VAT amounts', () {
      final m = model(
          inv(
            regime: 'nl_kor',
            taxNote:
                'Vrijgesteld van btw op grond van de kleineondernemersregeling.',
            vat: 0,
            net: 12000,
            gross: 12000,
            breakdown: [
              {'vat_code': 'kor', 'rate_bp': 0, 'net_cents': 12000, 'vat_cents': 0}
            ],
          ),
          [line(vatCode: 'kor', rate: 0)]);
      expect(m.showVatColumn, isFalse);
      expect(m.headers, isNot(contains('Btw')));
      expect(m.totals.map((e) => e.label), ['Subtotaal excl. btw', 'Totaal']);
      expect(m.taxNote, contains('kleineondernemersregeling'));
      expect(m.allText.join(' '), isNot(contains('Btw 21%')));
    });

    test('credit note: own title, refers to the invoice, negative amounts, no payment block',
        () {
      final m = model(
          inv(
              kind: 'credit_note',
              number: '2026-0008',
              net: -26500,
              vat: -5565,
              gross: -32065,
              notes: 'Foutieve uren',
              creditsNumber: '2026-0007',
              breakdown: [
                {
                  'vat_code': 'nl_21',
                  'rate_bp': 2100,
                  'net_cents': -26500,
                  'vat_cents': -5565
                }
              ]),
          [line(price: -1500)]);
      expect(m.isCreditNote, isTrue);
      expect(m.title, 'CREDITNOTA');
      final t = m.allText.join('\n');
      expect(t, contains('Creditnotanummer: 2026-0008'));
      expect(t, contains('Datum creditnota: 05-12-2026'));
      expect(t, isNot(contains('Factuurdatum')));
      expect(t, contains('Betreft factuur 2026-0007'));
      expect(t, contains('Reden: Foutieve uren'));
      expect(m.totals.last.value.replaceAll(' ', ' '), '€ -320,65');
      expect(m.paymentHeading, isNull);
      expect(m.paymentRows, isEmpty);
      expect(t, isNot(contains('NL91')));
      // no "pay the freelancer" on a credit note, but the HupWorks line stays
      expect(t, isNot(contains('betaal rechtstreeks')));
      expect(t, contains('HupWorks verwerkt geen betalingen'));
      expect(m.fileName, 'Creditnota-2026-0008.pdf');
    });

    test('credit note names the credited invoice date and falls back to the cancel reason',
        () {
      final i = Invoice.fromJson({
        ...inv(kind: 'credit_note', number: '2026-0008', creditsNumber: '2026-0007'),
        'notes': null,
        'cancel_reason': 'Verkeerde uren',
      });
      final m = InvoicePdfModel.compose(
          i, [InvoiceLine.fromJson(line(price: -1500))],
          lookupAppLocalizations(const Locale('nl')),
          creditsIssueDate: DateTime(2026, 12, 1));
      final t = m.allText.join('\n');
      expect(t, contains('Betreft factuur 2026-0007 van 01-12-2026'));
      expect(t, contains('Reden: Verkeerde uren'));
    });

    test('non-NL seller prints in English with a tax id and its own tax label',
        () {
      final m = model(
          inv(country: 'DE', regime: 'other', breakdown: [
            {'vat_code': 'other', 'rate_bp': 750, 'net_cents': 26500, 'vat_cents': 1988}
          ], vat: 1988, gross: 28488),
          [line(vatCode: 'other', rate: 750)],
          lang: 'en');
      final t = m.allText.join('\n');
      expect(m.title, 'INVOICE');
      expect(t, contains('Tax ID: NL123456789B01'));
      expect(t, isNot(contains('KvK')));
      expect(t, contains('GST 7.5% over'));
      expect(t, contains('does not process payments'));
      expect(m.fileName, 'Invoice-2026-0007.pdf');
    });
  });

  group('IBAN only from the snapshot', () {
    test('the IBAN printed is the snapshot IBAN', () {
      final m = model(inv(iban: 'DE89370400440532013000'), [line()]);
      expect(m.allText.join(' '), contains('DE89 3704 0044 0532 0130 00'));
      expect(m.allText.join(' '), isNot(contains('NL91')));
    });

    test('no snapshot IBAN means no IBAN anywhere (nothing is read live)',
        () {
      final m = model(inv(iban: null), [line()]);
      expect(m.paymentLines, isEmpty);
      expect(m.paymentHeading, isNull);
      expect(m.allText.join(' '), isNot(contains('IBAN')));
    });

    test('compose takes no live seller details and refuses drafts', () {
      final draft = Invoice.fromJson(inv(status: 'draft', number: null));
      expect(
          () => InvoicePdfModel.compose(draft, const [],
              lookupAppLocalizations(const Locale('nl'))),
          throwsArgumentError);
    });

    test('Invoice.toString never contains the IBAN', () {
      expect(Invoice.fromJson(inv()).toString(), isNot(contains('NL91')));
    });
  });

  group('PDF file', () {
    test('builds a real PDF with the bundled font (euro sign, diacritics)',
        () async {
      final m = model(inv(), [
        line(),
        line(id: 'l2', desc: 'Café-bezoek à €5, Zoë', rep: null, qty: 1,
            unit: 'fixed', price: 500, workDate: null)
      ]);
      final bytes = await InvoicePdfBuilder.build(m);
      expect(utf8.decode(bytes.sublist(0, 5)), '%PDF-');
      expect(bytes.length, greaterThan(5000));
      expect(latin1.decode(bytes), contains('Roboto'));
    });

    test('share builds the same bytes and uses the localized file name',
        () async {
      String? name;
      int? size;
      InvoicePdfShare.testShare = (b, n) async {
        name = n;
        size = b.length;
      };
      addTearDown(() => InvoicePdfShare.testShare = null);
      await InvoicePdfShare.share(
          Invoice.fromJson(inv()), [InvoiceLine.fromJson(line())]);
      expect(name, 'Factuur-2026-0007.pdf');
      expect(size, greaterThan(5000));
    });

    test('language comes from the snapshot, not from the viewer', () {
      expect(InvoicePdfModel.languageFor(Invoice.fromJson(inv())), 'nl');
      expect(
          InvoicePdfModel.languageFor(
              Invoice.fromJson(inv(country: 'DE', regime: 'other'))),
          'en');
    });
  });
}
