import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';

void main() {
  group('SellerInvoiceDetails', () {
    test('fromJson parses the table row', () {
      final d = SellerInvoiceDetails.fromJson({
        'user_id': 'u1',
        'legal_name': 'Jan',
        'address_line1': 'Dorpsstraat 1',
        'postal_code': '1234AB',
        'city': 'Utrecht',
        'country': 'NL',
        'tax_regime': 'nl_kor',
        'kvk_number': '12345678',
        'vat_id': null,
        'iban': 'NL91ABNA0417164300',
        'payment_term_days': 30,
      });
      expect(d.taxRegime, TaxRegime.nlKor);
      expect(d.paymentTermDays, 30);
      expect(d.ibanLast4, '4300');
      expect(d.vatId, isNull);
    });

    test('defaults: NL, standard regime, 14 days', () {
      final d = SellerInvoiceDetails.fromJson({});
      expect(d.country, 'NL');
      expect(d.taxRegime, TaxRegime.nlStandard);
      expect(d.paymentTermDays, 14);
    });

    test('select columns are explicit and match what fromJson reads', () {
      expect(SellerInvoiceDetails.selectColumns, isNot(contains('*')));
      for (final c in ['iban', 'tax_regime', 'kvk_number', 'vat_id']) {
        expect(SellerInvoiceDetails.selectColumns, contains(c));
      }
    });

    test('upsert payload clears other_* when not regime other', () {
      const d = SellerInvoiceDetails(
        legalName: ' Jan ',
        taxRegime: TaxRegime.nlStandard,
        otherTaxLabel: 'VAT',
        otherTaxRateBp: 2100,
        tradeName: '  ',
      );
      final j = d.toUpsertJson();
      expect(j['other_tax_label'], isNull);
      expect(j['other_tax_rate_bp'], isNull);
      expect(j['legal_name'], 'Jan');
      expect(j['trade_name'], isNull);
      expect(j['tax_regime'], 'nl_standard');
      expect(j.containsKey('user_id'), isFalse);
    });

    test('upsert payload keeps other_* for regime other', () {
      const d = SellerInvoiceDetails(
        country: 'be',
        taxRegime: TaxRegime.other,
        otherTaxLabel: 'VAT',
        otherTaxRateBp: 2100,
      );
      final j = d.toUpsertJson();
      expect(j['country'], 'BE');
      expect(j['other_tax_label'], 'VAT');
      expect(j['other_tax_rate_bp'], 2100);
      expect(j['tax_regime'], 'other');
    });

    test('toString never contains the IBAN', () {
      const d = SellerInvoiceDetails(iban: 'NL91ABNA0417164300');
      expect(d.toString(), isNot(contains('4300')));
    });
  });

  group('Invoice', () {
    test('parses a sent invoice with breakdown and dates', () {
      final i = Invoice.fromJson({
        'id': 'i1',
        'kind': 'invoice',
        'status': 'sent',
        'my_role': 'client',
        'seller_id': 's',
        'client_id': 'c',
        'invoice_number': '2026-0001',
        'issue_date': '2026-12-05',
        'due_date': '2026-12-19',
        'net_total_cents': 23750,
        'vat_total_cents': 4988,
        'gross_total_cents': 28738,
        'vat_breakdown': [
          {
            'vat_code': 'nl_21',
            'rate_bp': 2100,
            'net_cents': 23750,
            'vat_cents': 4988
          },
        ],
        'is_overdue': true,
        'sent_at': '2026-12-05T10:00:00Z',
        'employer_paid_notice_at': '2026-12-06T10:00:00Z',
      });
      expect(i.status, InvoiceStatus.sent);
      expect(i.isSeller, isFalse);
      expect(i.issueDate, DateTime(2026, 12, 5));
      expect(i.dueDate, DateTime(2026, 12, 19));
      expect(i.grossTotalCents, 28738);
      expect(i.vatBreakdown.single.rateBp, 2100);
      expect(i.isOverdue, isTrue);
      expect(i.employerSentPaidNotice, isTrue);
      expect(i.isCreditNote, isFalse);
    });

    test('credit note has negative totals and unknown values fall back', () {
      final i = Invoice.fromJson({
        'id': 'c1',
        'kind': 'credit_note',
        'status': 'sent',
        'my_role': 'seller',
        'gross_total_cents': -100,
        'vat_breakdown': 'not a list',
      });
      expect(i.isCreditNote, isTrue);
      expect(i.grossTotalCents, -100);
      expect(i.vatBreakdown, isEmpty);
      expect(Invoice.fromJson({'id': 'x', 'status': 'weird'}).status,
          InvoiceStatus.draft);
    });

    test('draft has null number and snapshot', () {
      final i =
          Invoice.fromJson({'id': 'd', 'status': 'draft', 'my_role': 'seller'});
      expect(i.isDraft, isTrue);
      expect(i.invoiceNumber, isNull);
      expect(i.sellerIban, isNull);
    });

    test('column lists are explicit and cover the contract', () {
      expect(Invoice.selectColumns, isNot(contains('*')));
      expect(InvoiceLine.selectColumns, isNot(contains('*')));
      final cols =
          Invoice.selectColumns.split(',').map((e) => e.trim()).toSet();
      // 59 columns of view my_invoices in the T-0205 contract.
      for (final c in [
        'id',
        'kind',
        'status',
        'my_role',
        'invoice_number',
        'credit_note_number',
        'seller_iban',
        'vat_breakdown',
        'paid_on',
        'employer_paid_notice_at',
        'is_overdue',
        'cancel_reason',
        'tax_note',
        'bill_to_vat_id',
      ]) {
        expect(cols, contains(c));
      }
    });

    test('toString has no IBAN', () {
      final i = Invoice.fromJson(
          {'id': 'i', 'status': 'sent', 'seller_iban': 'NL91ABNA0417164300'});
      expect(i.toString(), isNot(contains('NL91')));
    });
  });

  group('InvoiceLine / hour report rows', () {
    test('line parses numerics and units', () {
      final l = InvoiceLine.fromJson({
        'id': 'l1',
        'invoice_id': 'i1',
        'position': 1,
        'description': '2026-11-03, 480 min',
        'quantity': 8,
        'unit': 'hour',
        'unit_price_cents': 1500,
        'vat_code': 'nl_21',
        'vat_rate_bp': 2100,
        'line_net_cents': 12000,
        'work_date': '2026-11-03',
      });
      expect(l.quantity, 8.0);
      expect(l.unit, InvoiceUnit.hour);
      expect(l.workDate, DateTime(2026, 11, 3));
    });

    test('invoiceable hour report keeps a null suggested price', () {
      final r = InvoiceableHourReport.fromJson({
        'hour_report_id': 'h1',
        'work_date': '2026-11-03',
        'minutes': 480,
        'suggested_quantity': 8,
        'suggested_unit_price_cents': null,
      });
      expect(r.suggestedUnitPriceCents, isNull);
      expect(r.suggestedQuantity, 8.0);
    });
  });
}
