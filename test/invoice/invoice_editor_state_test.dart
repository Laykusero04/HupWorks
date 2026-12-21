import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/invoice/invoice_editor_state.dart';
import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';

Invoice _inv({String name = 'Acme BV'}) => Invoice(
      id: 'inv-1',
      billToName: name,
      billToAddressLine1: 'Straat 1',
      billToPostalCode: '1234 AB',
      billToCity: 'Utrecht',
      billToCountry: 'NL',
      reference: 'PO-9',
      notes: 'Thanks',
    );

InvoiceLine _hourLine({String id = 'l1', String rep = 'r1'}) => InvoiceLine(
      id: id,
      invoiceId: 'inv-1',
      position: 1,
      description: '2026-11-03, 480 min',
      quantity: 8,
      unit: InvoiceUnit.hour,
      unitPriceCents: 1500,
      vatCode: 'nl_21',
      vatRateBp: 2100,
      lineNetCents: 12000,
      hourReportId: rep,
      workDate: DateTime(2026, 11, 3),
    );

void main() {
  group('InvoiceMoney', () {
    test('parses euro input in both styles', () {
      expect(InvoiceMoney.parseCents('12,50'), 1250);
      expect(InvoiceMoney.parseCents('12.50'), 1250);
      expect(InvoiceMoney.parseCents('12'), 1200);
      expect(InvoiceMoney.parseCents('0,5'), 50);
      expect(InvoiceMoney.parseCents('-3,25'), -325);
      expect(InvoiceMoney.parseCents('€ 7,00'), 700);
      expect(InvoiceMoney.parseCents('1.234,50'), 123450);
      expect(InvoiceMoney.parseCents('1,234.50'), 123450);
      expect(InvoiceMoney.parseCents('999.999,99'), 99999999);
      expect(InvoiceMoney.parseCents('1.000.000'), 100000000);
    });
    test('rejects junk, 3 decimals and out of range', () {
      for (final bad in [
        '',
        'abc',
        '1,2,3x',
        '0.125',
        '12,505',
        '12.505',
        '-',
        '1000000.01',
        '1.234.567'
      ]) {
        expect(InvoiceMoney.parseCents(bad), isNull, reason: bad);
      }
    });
    test('quantity: > 0, up to 2 decimals', () {
      expect(InvoiceMoney.parseQuantity('8'), 8);
      expect(InvoiceMoney.parseQuantity('7,5'), 7.5);
      expect(InvoiceMoney.parseQuantity('0.25'), 0.25);
      for (final bad in ['0', '-1', '1,234', 'x', '']) {
        expect(InvoiceMoney.parseQuantity(bad), isNull, reason: bad);
      }
    });
    test('format uses locale separators', () {
      expect(InvoiceMoney.format(123456, 'en'), contains('1,234.56'));
      expect(InvoiceMoney.format(123456, 'nl'), contains('1.234,56'));
    });
  });

  group('regime VAT codes', () {
    test('per regime', () {
      expect(allowedVatCodes(TaxRegime.nlStandard), ['nl_21', 'nl_9', 'nl_0']);
      expect(allowedVatCodes(TaxRegime.nlKor), ['kor']);
      expect(allowedVatCodes(TaxRegime.other), ['other']);
      expect(defaultVatCode(TaxRegime.nlKor), 'kor');
    });
  });

  group('InvoiceDraftState', () {
    InvoiceDraftState make({TaxRegime r = TaxRegime.nlStandard}) =>
        InvoiceDraftState.fromSaved(_inv(), [_hourLine()],
            regime: r, localeName: 'nl');

    test('prefills header and hour lines, starts clean', () {
      final s = make();
      expect(s.header[HeaderField.billToName], 'Acme BV');
      expect(s.lines, hasLength(1));
      expect(s.lines.single.isHourLine, isTrue);
      expect(s.lines.single.priceText, '15,00');
      expect(s.isDirty, isFalse);
      expect(s.canSave, isTrue);
    });

    test('edits make it dirty; markSaved cleans', () {
      final s = make();
      s.lines.single.priceText = '16,00';
      expect(s.isDirty, isTrue);
      s.markSaved();
      expect(s.isDirty, isFalse);
      s.setHeader(HeaderField.reference, 'X');
      expect(s.isDirty, isTrue);
    });

    test('add and remove lines; new manual line uses regime default VAT', () {
      final std = make();
      final l = std.addLine();
      expect(l.vatCode, 'nl_21');
      expect(l.isHourLine, isFalse);
      expect(std.lines, hasLength(2));
      std.removeLine(l.key);
      expect(std.lines, hasLength(1));
      expect(make(r: TaxRegime.nlKor).addLine().vatCode, 'kor');
      expect(make(r: TaxRegime.other).addLine().vatCode, 'other');
    });

    test('max 50 lines', () {
      final s = make();
      while (s.canAddLine) {
        s.addLine();
      }
      expect(s.lines.length, 50);
    });

    test('manual line validation', () {
      final s = make();
      final l = s.addLine()..quantityText = '';
      final i = l.issues();
      expect(i[LineField.description], EditorIssue.required);
      expect(i[LineField.quantity], EditorIssue.required);
      expect(i[LineField.price], EditorIssue.required);
      l
        ..description = 'Travel'
        ..quantityText = '0'
        ..priceText = '12,505';
      final j = l.issues();
      expect(j[LineField.quantity], EditorIssue.invalidNumber);
      expect(j[LineField.price], EditorIssue.invalidNumber);
      expect(s.canSave, isFalse);
      l
        ..quantityText = '2'
        ..priceText = '12,50';
      expect(l.issues(), isEmpty);
      expect(s.canSave, isTrue);
    });

    test('hour line: description optional, quantity owned by the DB', () {
      final l = make().lines.single..description = '';
      expect(l.issues(), isEmpty);
      final j = l.toJson();
      expect(j['hour_report_id'], 'r1');
      expect(j.containsKey('quantity'), isFalse);
      expect(j.containsKey('unit'), isFalse);
      expect(j.containsKey('work_date'), isFalse);
      expect(j['unit_price_cents'], 1500);
    });

    test('payloads carry no totals, rates or status', () {
      final s = make();
      s.addLine()
        ..description = 'Parking'
        ..quantityText = '1'
        ..unit = InvoiceUnit.fixed
        ..priceText = '4,50';
      final lines = s.toLinesJson();
      final header = s.toHeaderJson();
      for (final l in lines) {
        expect(
            l.keys.toSet().difference({
              'hour_report_id',
              'description',
              'quantity',
              'unit',
              'unit_price_cents',
              'vat_code',
              'work_date',
            }),
            isEmpty);
      }
      expect(lines[1], {
        'description': 'Parking',
        'quantity': 1.0,
        'unit': 'fixed',
        'unit_price_cents': 450,
        'vat_code': 'nl_21',
      });
      expect(header['bill_to_name'], 'Acme BV');
      expect(header['bill_to_country'], 'NL');
      expect(header.keys.any((k) => k.contains('total') || k == 'status'),
          isFalse);
    });

    test('header country must be 2 letters; too long values flagged', () {
      final s = make();
      s.setHeader(HeaderField.billToCountry, 'NLD');
      expect(s.headerIssues()[HeaderField.billToCountry],
          EditorIssue.invalidCountry);
      s.setHeader(HeaderField.billToCountry, 'nl');
      expect(s.headerIssues(), isEmpty);
      expect(s.toHeaderJson()['bill_to_country'], 'NL');
      s.setHeader(HeaderField.notes, 'x' * 1001);
      expect(s.headerIssues()[HeaderField.notes], EditorIssue.tooLong);
    });

    test('send blockers list what is missing (advisory)', () {
      final empty =
          InvoiceDraftState(invoiceId: 'i', regime: TaxRegime.nlStandard);
      expect(empty.sendBlockers(detailsComplete: false), [
        SendBlocker.noLines,
        SendBlocker.billToName,
        SendBlocker.billToAddress,
        SendBlocker.billToPostalCode,
        SendBlocker.billToCity,
        SendBlocker.billToCountry,
        SendBlocker.detailsIncomplete,
      ]);
      expect(make().sendBlockers(), isEmpty);
    });

    test('estimate is a plain preview; null when a line is unparsable', () {
      final s = make();
      expect(s.estimatedNetCents, 12000);
      s.addLine()
        ..description = 'x'
        ..quantityText = '2'
        ..priceText = '12,50';
      expect(s.estimatedNetCents, 12000 + 2500);
      s.lines.last.priceText = 'abc';
      expect(s.estimatedNetCents, isNull);
    });

    test('applyRegime remaps VAT codes the new regime does not allow', () {
      final s = make();
      s.addLine();
      s.applyRegime(TaxRegime.nlKor);
      expect(s.regime, TaxRegime.nlKor);
      expect(s.lines.map((l) => l.vatCode), everyElement('kor'));
      expect(s.isDirty, isTrue);
      s.applyRegime(TaxRegime.nlStandard);
      expect(s.lines.first.vatCode, 'nl_21'); // KOR code is not allowed here
    });

    test('hour line with the English server text gets a localised one', () {
      final s = InvoiceDraftState.fromSaved(_inv(), [_hourLine()],
          regime: TaxRegime.nlStandard,
          autoDescription: (l) => 'Uren di 3 nov 2026');
      expect(s.lines.single.description, 'Uren di 3 nov 2026');
      expect(s.isDirty, isFalse);
    });
  });
}
