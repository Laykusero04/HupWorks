import 'package:equatable/equatable.dart';

/// Tax regime of the seller (column `tax_regime`, migration 0062).
enum TaxRegime {
  nlStandard('nl_standard'),
  nlKor('nl_kor'),
  other('other');

  const TaxRegime(this.wire);
  final String wire;

  bool get isNl => this != other;

  static TaxRegime parse(Object? v) => TaxRegime.values.firstWhere(
        (r) => r.wire == v,
        orElse: () => TaxRegime.nlStandard,
      );
}

/// Owner-only invoice details (table `seller_invoice_details`, T-0205).
///
/// Contains the IBAN: [toString] is redacted on purpose so values cannot leak
/// into logs. Never put this into a public profile model.
class SellerInvoiceDetails extends Equatable {
  final String? legalName;
  final String? tradeName;
  final String? addressLine1;
  final String? addressLine2;
  final String? postalCode;
  final String? city;
  final String country;
  final TaxRegime taxRegime;
  final String? kvkNumber;
  final String? vatId;
  final String? otherTaxLabel;

  /// Basis points, 2100 = 21 %. Only for [TaxRegime.other].
  final int? otherTaxRateBp;
  final String? iban;
  final String? bic;
  final int paymentTermDays;
  final String? invoiceFooter;

  const SellerInvoiceDetails({
    this.legalName,
    this.tradeName,
    this.addressLine1,
    this.addressLine2,
    this.postalCode,
    this.city,
    this.country = 'NL',
    this.taxRegime = TaxRegime.nlStandard,
    this.kvkNumber,
    this.vatId,
    this.otherTaxLabel,
    this.otherTaxRateBp,
    this.iban,
    this.bic,
    this.paymentTermDays = defaultPaymentTermDays,
    this.invoiceFooter,
  });

  static const defaultPaymentTermDays = 14;

  /// Own-row read columns. Keep in sync with [fromJson]. Never `select *`.
  static const selectColumns =
      'user_id, legal_name, trade_name, address_line1, address_line2, '
      'postal_code, city, country, tax_regime, kvk_number, vat_id, '
      'other_tax_label, other_tax_rate_bp, iban, bic, payment_term_days, '
      'invoice_footer';

  factory SellerInvoiceDetails.fromJson(Map<String, dynamic> json) {
    return SellerInvoiceDetails(
      legalName: _text(json['legal_name']),
      tradeName: _text(json['trade_name']),
      addressLine1: _text(json['address_line1']),
      addressLine2: _text(json['address_line2']),
      postalCode: _text(json['postal_code']),
      city: _text(json['city']),
      country: _text(json['country']) ?? 'NL',
      taxRegime: TaxRegime.parse(json['tax_regime']),
      kvkNumber: _text(json['kvk_number']),
      vatId: _text(json['vat_id']),
      otherTaxLabel: _text(json['other_tax_label']),
      otherTaxRateBp: (json['other_tax_rate_bp'] as num?)?.toInt(),
      iban: _text(json['iban']),
      bic: _text(json['bic']),
      paymentTermDays: (json['payment_term_days'] as num?)?.toInt() ??
          defaultPaymentTermDays,
      invoiceFooter: _text(json['invoice_footer']),
    );
  }

  /// Payload for an upsert (without `user_id`, the service adds it).
  ///
  /// Always sends every column so a regime switch clears the `other_*` fields
  /// in the same write (contract: `sid_other_tax_only_other`). Empty strings
  /// become null.
  Map<String, dynamic> toUpsertJson() {
    final other = taxRegime == TaxRegime.other;
    return {
      'legal_name': _text(legalName),
      'trade_name': _text(tradeName),
      'address_line1': _text(addressLine1),
      'address_line2': _text(addressLine2),
      'postal_code': _text(postalCode),
      'city': _text(city),
      'country': country.trim().toUpperCase(),
      'tax_regime': taxRegime.wire,
      'kvk_number': _text(kvkNumber),
      'vat_id': _text(vatId),
      'other_tax_label': other ? _text(otherTaxLabel) : null,
      'other_tax_rate_bp': other ? otherTaxRateBp : null,
      'iban': _text(iban),
      'bic': _text(bic),
      'payment_term_days': paymentTermDays,
      'invoice_footer': _text(invoiceFooter),
    };
  }

  SellerInvoiceDetails copyWith({
    String? legalName,
    String? tradeName,
    String? addressLine1,
    String? addressLine2,
    String? postalCode,
    String? city,
    String? country,
    TaxRegime? taxRegime,
    String? kvkNumber,
    String? vatId,
    String? otherTaxLabel,
    int? otherTaxRateBp,
    String? iban,
    String? bic,
    int? paymentTermDays,
    String? invoiceFooter,
  }) {
    return SellerInvoiceDetails(
      legalName: legalName ?? this.legalName,
      tradeName: tradeName ?? this.tradeName,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      postalCode: postalCode ?? this.postalCode,
      city: city ?? this.city,
      country: country ?? this.country,
      taxRegime: taxRegime ?? this.taxRegime,
      kvkNumber: kvkNumber ?? this.kvkNumber,
      vatId: vatId ?? this.vatId,
      otherTaxLabel: otherTaxLabel ?? this.otherTaxLabel,
      otherTaxRateBp: otherTaxRateBp ?? this.otherTaxRateBp,
      iban: iban ?? this.iban,
      bic: bic ?? this.bic,
      paymentTermDays: paymentTermDays ?? this.paymentTermDays,
      invoiceFooter: invoiceFooter ?? this.invoiceFooter,
    );
  }

  /// Last four characters of the IBAN for a masked display, or null.
  String? get ibanLast4 {
    final v = iban?.replaceAll(RegExp(r'\s'), '');
    if (v == null || v.length < 4) return null;
    return v.substring(v.length - 4);
  }

  @override
  List<Object?> get props => [
        legalName,
        tradeName,
        addressLine1,
        addressLine2,
        postalCode,
        city,
        country,
        taxRegime,
        kvkNumber,
        vatId,
        otherTaxLabel,
        otherTaxRateBp,
        iban,
        bic,
        paymentTermDays,
        invoiceFooter,
      ];

  @override
  String toString() => 'SellerInvoiceDetails(redacted)';

  static String? _text(Object? v) {
    if (v == null) return null;
    final s = v.toString().trim();
    return s.isEmpty ? null : s;
  }
}
