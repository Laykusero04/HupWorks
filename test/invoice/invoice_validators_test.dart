import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/services/invoice_details_gate.dart';

SellerInvoiceDetails _nl({
  TaxRegime regime = TaxRegime.nlStandard,
  String? kvk = '12345678',
  String? vat = 'NL123456789B01',
}) =>
    SellerInvoiceDetails(
      legalName: 'Jan Jansen',
      addressLine1: 'Dorpsstraat 1',
      postalCode: '1234 AB',
      city: 'Utrecht',
      taxRegime: regime,
      kvkNumber: kvk,
      vatId: vat,
      iban: 'NL91 ABNA 0417 1643 00',
    );

void main() {
  group('KvK', () {
    test('exactly 8 digits', () {
      expect(InvoiceValidators.isValidKvk('12345678'), isTrue);
      expect(InvoiceValidators.isValidKvk(' 12345678 '), isTrue);
      expect(InvoiceValidators.isValidKvk('1234567'), isFalse);
      expect(InvoiceValidators.isValidKvk('123456789'), isFalse);
      expect(InvoiceValidators.isValidKvk('1234567a'), isFalse);
      expect(InvoiceValidators.isValidKvk(''), isFalse);
      expect(InvoiceValidators.isValidKvk(null), isFalse);
    });
  });

  group('NL BTW id', () {
    test('NL + 9 digits + B + 2 digits', () {
      expect(InvoiceValidators.isValidNlVatId('NL123456789B01'), isTrue);
      expect(InvoiceValidators.isValidNlVatId('nl123456789b01'), isTrue);
      expect(InvoiceValidators.isValidNlVatId('NL 1234.56.789 B01'), isTrue);
      expect(InvoiceValidators.isValidNlVatId('NL123456789B1'), isFalse);
      expect(InvoiceValidators.isValidNlVatId('NL123456789C01'), isFalse);
      expect(InvoiceValidators.isValidNlVatId('BE123456789B01'), isFalse);
      expect(InvoiceValidators.isValidNlVatId('123456789'), isFalse);
      expect(InvoiceValidators.isValidNlVatId(null), isFalse);
    });
  });

  group('IBAN mod-97', () {
    test('accepts real example IBANs, with spaces and lower case', () {
      expect(InvoiceValidators.isValidIban('NL91ABNA0417164300'), isTrue);
      expect(InvoiceValidators.isValidIban('NL91 ABNA 0417 1643 00'), isTrue);
      expect(InvoiceValidators.isValidIban('nl91abna0417164300'), isTrue);
      expect(InvoiceValidators.isValidIban('GB82WEST12345698765432'), isTrue);
      expect(InvoiceValidators.isValidIban('DE89370400440532013000'), isTrue);
    });
    test('rejects a wrong check digit, a typo and bad shapes', () {
      expect(InvoiceValidators.isValidIban('NL92ABNA0417164300'), isFalse);
      expect(InvoiceValidators.isValidIban('NL91ABNA0417164301'), isFalse);
      expect(InvoiceValidators.isValidIban('NL91'), isFalse);
      expect(InvoiceValidators.isValidIban('1234567890'), isFalse);
      expect(InvoiceValidators.isValidIban(''), isFalse);
      expect(InvoiceValidators.isValidIban(null), isFalse);
    });
    test('groups in blocks of four', () {
      expect(InvoiceValidators.groupIban('nl91abna0417164300'),
          'NL91 ABNA 0417 1643 00');
    });
  });

  group('BIC', () {
    test('8 or 11 characters', () {
      expect(InvoiceValidators.isValidBic('ABNANL2A'), isTrue);
      expect(InvoiceValidators.isValidBic('ABNANL2AXXX'), isTrue);
      expect(InvoiceValidators.isValidBic('ABNA'), isFalse);
    });
  });

  group('percent <-> basis points', () {
    test('parses user input', () {
      expect(InvoiceValidators.percentToBp('21'), 2100);
      expect(InvoiceValidators.percentToBp('9,5'), 950);
      expect(InvoiceValidators.percentToBp('9.25 %'), 925);
      expect(InvoiceValidators.percentToBp('0'), 0);
      expect(InvoiceValidators.percentToBp('100'), 10000);
      expect(InvoiceValidators.percentToBp('100.01'), isNull);
      expect(InvoiceValidators.percentToBp('101'), isNull);
      expect(InvoiceValidators.percentToBp('-1'), isNull);
      expect(InvoiceValidators.percentToBp('abc'), isNull);
      expect(InvoiceValidators.percentToBp('1.234'), isNull);
      expect(InvoiceValidators.percentToBp(''), isNull);
    });
    test('formats back', () {
      expect(InvoiceValidators.bpToPercentText(2100), '21');
      expect(InvoiceValidators.bpToPercentText(950), '9.5');
      expect(InvoiceValidators.bpToPercentText(925), '9.25');
      expect(InvoiceValidators.bpToPercentText(0), '0');
    });
  });

  group('required fields per regime', () {
    test('complete NL standard has no issues', () {
      expect(InvoiceValidators.validate(_nl()), isEmpty);
    });

    test('empty details report every required NL field', () {
      final m = InvoiceValidators.validate(const SellerInvoiceDetails());
      expect(
          m.keys,
          containsAll([
            InvoiceDetailsField.legalName,
            InvoiceDetailsField.addressLine1,
            InvoiceDetailsField.postalCode,
            InvoiceDetailsField.city,
            InvoiceDetailsField.kvkNumber,
            InvoiceDetailsField.vatId,
            InvoiceDetailsField.iban,
          ]));
      expect(m[InvoiceDetailsField.iban], InvoiceFieldIssue.required);
    });

    test('NL standard needs KvK and BTW id; bad ones are invalid', () {
      final m = InvoiceValidators.validate(_nl(kvk: '123', vat: 'NL1'));
      expect(m[InvoiceDetailsField.kvkNumber], InvoiceFieldIssue.invalid);
      expect(m[InvoiceDetailsField.vatId], InvoiceFieldIssue.invalid);
      final missing = InvoiceValidators.validate(_nl(kvk: null, vat: null));
      expect(
          missing[InvoiceDetailsField.kvkNumber], InvoiceFieldIssue.required);
      expect(missing[InvoiceDetailsField.vatId], InvoiceFieldIssue.required);
    });

    test('KOR needs KvK but not a BTW id', () {
      expect(
          InvoiceValidators.validate(_nl(regime: TaxRegime.nlKor, vat: null)),
          isEmpty);
      final m = InvoiceValidators.validate(
          _nl(regime: TaxRegime.nlKor, kvk: null, vat: null));
      expect(m.keys, [InvoiceDetailsField.kvkNumber]);
    });

    test('NL regimes need country NL', () {
      final d = _nl().copyWith(country: 'BE');
      expect(InvoiceValidators.validate(d)[InvoiceDetailsField.country],
          InvoiceFieldIssue.invalid);
    });

    test('other regime: label and rate required, no KvK/BTW format checks', () {
      const base = SellerInvoiceDetails(
        legalName: 'A. Peeters',
        addressLine1: 'Rue 1',
        postalCode: '1000',
        city: 'Brussel',
        country: 'BE',
        taxRegime: TaxRegime.other,
        iban: 'DE89370400440532013000',
        vatId: 'BE 0123.456.789',
      );
      final m = InvoiceValidators.validate(base);
      expect(m.keys.toSet(), {
        InvoiceDetailsField.otherTaxLabel,
        InvoiceDetailsField.otherTaxRate,
      });
      final ok = base.copyWith(otherTaxLabel: 'VAT', otherTaxRateBp: 0);
      expect(InvoiceValidators.validate(ok), isEmpty);
      expect(
          InvoiceValidators.validate(ok.copyWith(otherTaxRateBp: 10001))[
              InvoiceDetailsField.otherTaxRate],
          InvoiceFieldIssue.invalid);
      expect(
          InvoiceValidators.validate(ok.copyWith(otherTaxLabel: 'x' * 31))[
              InvoiceDetailsField.otherTaxLabel],
          InvoiceFieldIssue.invalid);
    });

    test('invalid IBAN and BIC are flagged, empty BIC is fine', () {
      final bad = _nl().copyWith(iban: 'NL00ABNA0417164300', bic: 'xx');
      final m = InvoiceValidators.validate(bad);
      expect(m[InvoiceDetailsField.iban], InvoiceFieldIssue.invalid);
      expect(m[InvoiceDetailsField.bic], InvoiceFieldIssue.invalid);
    });

    test('payment term must be 1..90', () {
      expect(
          InvoiceValidators.validate(_nl().copyWith(paymentTermDays: 0)).keys,
          contains(InvoiceDetailsField.paymentTerm));
      expect(
          InvoiceValidators.validate(_nl().copyWith(paymentTermDays: 91)).keys,
          contains(InvoiceDetailsField.paymentTerm));
      expect(InvoiceValidators.validate(_nl().copyWith(paymentTermDays: 90)),
          isEmpty);
    });
  });

  group('length limits mirror sid_*_len', () {
    test('too long values are invalid, limits are accepted', () {
      final ok = _nl().copyWith(
          legalName: 'a' * 200,
          addressLine1: 'a' * 200,
          postalCode: 'a' * 20,
          city: 'a' * 100);
      expect(InvoiceValidators.validate(ok), isEmpty);
      final m = InvoiceValidators.validate(_nl().copyWith(
          legalName: 'a' * 201,
          addressLine1: 'a' * 201,
          postalCode: 'a' * 21,
          city: 'a' * 101));
      expect(m[InvoiceDetailsField.legalName], InvoiceFieldIssue.invalid);
      expect(m[InvoiceDetailsField.addressLine1], InvoiceFieldIssue.invalid);
      expect(m[InvoiceDetailsField.postalCode], InvoiceFieldIssue.invalid);
      expect(m[InvoiceDetailsField.city], InvoiceFieldIssue.invalid);
    });
  });

  group('gate', () {
    test('null and incomplete are not complete', () {
      expect(InvoiceDetailsGate.isComplete(null), isFalse);
      expect(
          InvoiceDetailsGate.isComplete(const SellerInvoiceDetails()), isFalse);
      expect(InvoiceDetailsGate.missingFields(null), isNotEmpty);
    });
    test('complete details pass', () {
      expect(InvoiceDetailsGate.isComplete(_nl()), isTrue);
      expect(InvoiceDetailsGate.missingFields(_nl()), isEmpty);
    });
    test('check() maps loader result and failure', () async {
      expect(await InvoiceDetailsGate.check(loader: () async => _nl()),
          InvoiceGateResult.complete);
      expect(await InvoiceDetailsGate.check(loader: () async => null),
          InvoiceGateResult.incomplete);
      expect(await InvoiceDetailsGate.check(loader: () async => throw 'boom'),
          InvoiceGateResult.unknown);
    });
  });
}
