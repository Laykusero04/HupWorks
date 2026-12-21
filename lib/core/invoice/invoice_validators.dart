import 'package:freelancer/data/models/seller_invoice_details.dart';

/// Form fields of the seller invoice details (T-0206). Used for inline errors
/// and for the gate's "what is missing" list. Never carries a value.
enum InvoiceDetailsField {
  legalName,
  addressLine1,
  postalCode,
  city,
  country,
  kvkNumber,
  vatId,
  otherTaxLabel,
  otherTaxRate,
  iban,
  bic,
  paymentTerm,
}

enum InvoiceFieldIssue { required, invalid }

/// Client-side checks that mirror migration 0062 (the DB stays the authority).
abstract final class InvoiceValidators {
  static const maxPaymentTermDays = 90;
  static const maxOtherTaxLabelLength = 30;
  static const maxNameLength = 200;
  static const maxAddressLength = 200;
  static const maxPostalLength = 20;
  static const maxCityLength = 100;
  static const maxFooterLength = 500;

  static final _kvk = RegExp(r'^[0-9]{8}$');
  static final _nlVatId = RegExp(r'^NL[0-9]{9}B[0-9]{2}$');
  static final _ibanShape = RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$');
  static final _bic = RegExp(r'^[A-Z]{4}[A-Z]{2}[A-Z0-9]{2}([A-Z0-9]{3})?$');

  /// KvK number: exactly 8 digits.
  static bool isValidKvk(String? v) => _kvk.hasMatch((v ?? '').trim());

  /// Dutch BTW id: `NL` + 9 digits + `B` + 2 digits. Spaces and dots are
  /// ignored and case does not matter (the DB normalises the same way).
  static bool isValidNlVatId(String? v) =>
      _nlVatId.hasMatch(normalizeVatId(v ?? ''));

  /// IBAN with the ISO 13616 mod-97 check. Spaces are ignored.
  static bool isValidIban(String? v) {
    final s = normalizeIban(v ?? '');
    if (!_ibanShape.hasMatch(s)) return false;
    final r = s.substring(4) + s.substring(0, 4);
    var rem = 0;
    for (final unit in r.codeUnits) {
      if (unit >= 0x30 && unit <= 0x39) {
        rem = (rem * 10 + (unit - 0x30)) % 97;
      } else {
        rem = (rem * 100 + (unit - 55)) % 97; // A=10 .. Z=35
      }
    }
    return rem == 1;
  }

  static bool isValidBic(String? v) =>
      _bic.hasMatch((v ?? '').replaceAll(RegExp(r'\s'), '').toUpperCase());

  static String normalizeIban(String v) =>
      v.replaceAll(RegExp(r'\s'), '').toUpperCase();

  static String normalizeVatId(String v) =>
      v.replaceAll(RegExp(r'[\s.]'), '').toUpperCase();

  /// "NL91ABNA0417164300" -> "NL91 ABNA 0417 1643 00".
  static String groupIban(String v) {
    final s = normalizeIban(v);
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && i % 4 == 0) b.write(' ');
      b.write(s[i]);
    }
    return b.toString();
  }

  /// Parses a percent typed by the user ("21", "9,5", "9.5 %") to basis
  /// points. Null when it is not a number in 0..100 or has more than two
  /// decimals.
  static int? percentToBp(String? input) {
    if (input == null) return null;
    final t = input.replaceAll('%', '').trim().replaceAll(',', '.');
    if (t.isEmpty || !RegExp(r'^[0-9]+(\.[0-9]{1,2})?$').hasMatch(t)) {
      return null;
    }
    final bp = (double.parse(t) * 100).round();
    return bp > 10000 ? null : bp;
  }

  /// 2100 -> "21", 950 -> "9.5" (no trailing zeros). Locale formatting is up
  /// to the caller.
  static String bpToPercentText(int bp) {
    final whole = bp ~/ 100;
    final frac = bp % 100;
    if (frac == 0) return '$whole';
    final f = frac.toString().padLeft(2, '0').replaceAll(RegExp(r'0$'), '');
    return '$whole.$f';
  }

  /// All problems in [d] for its regime. Optional fields (trade name, address
  /// line 2, BIC when empty, footer) never appear. An empty map means the
  /// details can be saved AND used for an invoice.
  static Map<InvoiceDetailsField, InvoiceFieldIssue> validate(
      SellerInvoiceDetails d) {
    final out = <InvoiceDetailsField, InvoiceFieldIssue>{};
    bool blank(String? s) => (s ?? '').trim().isEmpty;

    void text(InvoiceDetailsField f, String? v, int max) {
      if (blank(v)) {
        out[f] = _req;
      } else if (v!.trim().length > max) {
        out[f] = _bad;
      }
    }

    text(InvoiceDetailsField.legalName, d.legalName, maxNameLength);
    text(InvoiceDetailsField.addressLine1, d.addressLine1, maxAddressLength);
    text(InvoiceDetailsField.postalCode, d.postalCode, maxPostalLength);
    text(InvoiceDetailsField.city, d.city, maxCityLength);
    if (!RegExp(r'^[A-Za-z]{2}$').hasMatch(d.country.trim())) {
      out[InvoiceDetailsField.country] = _bad;
    }

    if (blank(d.iban)) {
      out[InvoiceDetailsField.iban] = _req;
    } else if (!isValidIban(d.iban)) {
      out[InvoiceDetailsField.iban] = _bad;
    }
    if (!blank(d.bic) && !isValidBic(d.bic)) {
      out[InvoiceDetailsField.bic] = _bad;
    }
    if (d.paymentTermDays < 1 || d.paymentTermDays > maxPaymentTermDays) {
      out[InvoiceDetailsField.paymentTerm] = _bad;
    }

    switch (d.taxRegime) {
      case TaxRegime.nlStandard:
        if (d.country.trim().toUpperCase() != 'NL') {
          out[InvoiceDetailsField.country] = _bad;
        }
        _kvkRule(d, out);
        if (blank(d.vatId)) {
          out[InvoiceDetailsField.vatId] = _req;
        } else if (!isValidNlVatId(d.vatId)) {
          out[InvoiceDetailsField.vatId] = _bad;
        }
      case TaxRegime.nlKor:
        if (d.country.trim().toUpperCase() != 'NL') {
          out[InvoiceDetailsField.country] = _bad;
        }
        _kvkRule(d, out);
        // KOR sellers have no BTW id on invoices; if typed it must be valid.
        if (!blank(d.vatId) && !isValidNlVatId(d.vatId)) {
          out[InvoiceDetailsField.vatId] = _bad;
        }
      case TaxRegime.other:
        if (blank(d.otherTaxLabel)) {
          out[InvoiceDetailsField.otherTaxLabel] = _req;
        } else if (d.otherTaxLabel!.trim().length > maxOtherTaxLabelLength) {
          out[InvoiceDetailsField.otherTaxLabel] = _bad;
        }
        final bp = d.otherTaxRateBp;
        if (bp == null) {
          out[InvoiceDetailsField.otherTaxRate] = _req;
        } else if (bp < 0 || bp > 10000) {
          out[InvoiceDetailsField.otherTaxRate] = _bad;
        }
        if ((d.kvkNumber ?? '').trim().length > 40) {
          out[InvoiceDetailsField.kvkNumber] = _bad;
        }
        if ((d.vatId ?? '').trim().length > 40) {
          out[InvoiceDetailsField.vatId] = _bad;
        }
    }
    return out;
  }

  static const _req = InvoiceFieldIssue.required;
  static const _bad = InvoiceFieldIssue.invalid;

  static void _kvkRule(
      SellerInvoiceDetails d, Map<InvoiceDetailsField, InvoiceFieldIssue> out) {
    if ((d.kvkNumber ?? '').trim().isEmpty) {
      out[InvoiceDetailsField.kvkNumber] = _req;
    } else if (!isValidKvk(d.kvkNumber)) {
      out[InvoiceDetailsField.kvkNumber] = _bad;
    }
  }
}
