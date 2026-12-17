import 'package:equatable/equatable.dart';

enum InvoiceKind {
  invoice('invoice'),
  creditNote('credit_note');

  const InvoiceKind(this.wire);
  final String wire;
  static InvoiceKind parse(Object? v) => InvoiceKind.values
      .firstWhere((e) => e.wire == v, orElse: () => InvoiceKind.invoice);
}

enum InvoiceStatus {
  draft('draft'),
  sent('sent'),
  paid('paid'),
  cancelled('cancelled');

  const InvoiceStatus(this.wire);
  final String wire;
  static InvoiceStatus parse(Object? v) => InvoiceStatus.values
      .firstWhere((e) => e.wire == v, orElse: () => InvoiceStatus.draft);
}

enum InvoiceUnit {
  hour('hour'),
  day('day'),
  piece('piece'),
  fixed('fixed');

  const InvoiceUnit(this.wire);
  final String wire;
  static InvoiceUnit parse(Object? v) => InvoiceUnit.values
      .firstWhere((e) => e.wire == v, orElse: () => InvoiceUnit.piece);
}

/// One row of `vat_breakdown` (computed by the DB, never by the client).
class VatBreakdownEntry extends Equatable {
  final String vatCode;
  final int rateBp;
  final int netCents;
  final int vatCents;

  const VatBreakdownEntry({
    required this.vatCode,
    required this.rateBp,
    required this.netCents,
    required this.vatCents,
  });

  factory VatBreakdownEntry.fromJson(Map<String, dynamic> j) =>
      VatBreakdownEntry(
        vatCode: (j['vat_code'] as String?) ?? '',
        rateBp: (j['rate_bp'] as num?)?.toInt() ?? 0,
        netCents: (j['net_cents'] as num?)?.toInt() ?? 0,
        vatCents: (j['vat_cents'] as num?)?.toInt() ?? 0,
      );

  @override
  List<Object?> get props => [vatCode, rateBp, netCents, vatCents];
}

/// A row of view `my_invoices` (invoice or credit note). Money is integer
/// cents (EUR), rates are basis points. All totals come from the DB.
///
/// Draft rows have no number and no `seller_*` snapshot. [toString] omits the
/// IBAN so it cannot reach logs.
class Invoice extends Equatable {
  final String id;
  final InvoiceKind kind;
  final InvoiceStatus status;
  final bool isSeller;
  final String sellerId;
  final String clientId;
  final String? orderId;
  final String? invoiceNumber;
  final DateTime? issueDate;
  final DateTime? dueDate;
  final String currency;
  final String? creditsInvoiceId;
  final String? creditsInvoiceNumber;
  final String? creditNoteId;
  final String? creditNoteNumber;
  final String? reference;
  final String? notes;
  final String? billToName;
  final String? billToAddressLine1;
  final String? billToAddressLine2;
  final String? billToPostalCode;
  final String? billToCity;
  final String? billToCountry;
  final String? billToVatId;
  final String? sellerLegalName;
  final String? sellerTradeName;
  final String? sellerAddressLine1;
  final String? sellerAddressLine2;
  final String? sellerPostalCode;
  final String? sellerCity;
  final String? sellerCountry;
  final String? sellerTaxRegime;
  final String? sellerKvkNumber;
  final String? sellerVatId;
  final String? sellerOtherTaxLabel;
  final String? sellerIban;
  final String? sellerBic;
  final String? sellerFooter;
  final String? taxNote;
  final int netTotalCents;
  final int vatTotalCents;
  final int grossTotalCents;
  final List<VatBreakdownEntry> vatBreakdown;
  final DateTime? sentAt;
  final DateTime? paidAt;
  final DateTime? paidOn;
  final String? paidBy;
  final DateTime? employerPaidNoticeAt;
  final String? employerPaidNoticeBy;
  final DateTime? cancelledAt;
  final String? cancelReason;
  final bool isOverdue;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Invoice({
    required this.id,
    this.kind = InvoiceKind.invoice,
    this.status = InvoiceStatus.draft,
    this.isSeller = true,
    this.sellerId = '',
    this.clientId = '',
    this.orderId,
    this.invoiceNumber,
    this.issueDate,
    this.dueDate,
    this.currency = 'EUR',
    this.creditsInvoiceId,
    this.creditsInvoiceNumber,
    this.creditNoteId,
    this.creditNoteNumber,
    this.reference,
    this.notes,
    this.billToName,
    this.billToAddressLine1,
    this.billToAddressLine2,
    this.billToPostalCode,
    this.billToCity,
    this.billToCountry,
    this.billToVatId,
    this.sellerLegalName,
    this.sellerTradeName,
    this.sellerAddressLine1,
    this.sellerAddressLine2,
    this.sellerPostalCode,
    this.sellerCity,
    this.sellerCountry,
    this.sellerTaxRegime,
    this.sellerKvkNumber,
    this.sellerVatId,
    this.sellerOtherTaxLabel,
    this.sellerIban,
    this.sellerBic,
    this.sellerFooter,
    this.taxNote,
    this.netTotalCents = 0,
    this.vatTotalCents = 0,
    this.grossTotalCents = 0,
    this.vatBreakdown = const [],
    this.sentAt,
    this.paidAt,
    this.paidOn,
    this.paidBy,
    this.employerPaidNoticeAt,
    this.employerPaidNoticeBy,
    this.cancelledAt,
    this.cancelReason,
    this.isOverdue = false,
    this.createdAt,
    this.updatedAt,
  });

  /// Explicit column list for `my_invoices`. Keep in sync with [fromJson].
  static const selectColumns =
      'id, kind, status, my_role, seller_id, client_id, order_id, '
      'invoice_number, issue_date, due_date, currency, credits_invoice_id, '
      'credits_invoice_number, credit_note_id, credit_note_number, reference, '
      'notes, bill_to_name, bill_to_address_line1, bill_to_address_line2, '
      'bill_to_postal_code, bill_to_city, bill_to_country, bill_to_vat_id, '
      'seller_legal_name, seller_trade_name, seller_address_line1, '
      'seller_address_line2, seller_postal_code, seller_city, seller_country, '
      'seller_tax_regime, seller_kvk_number, seller_vat_id, '
      'seller_other_tax_label, seller_iban, seller_bic, seller_footer, '
      'tax_note, net_total_cents, vat_total_cents, gross_total_cents, '
      'vat_breakdown, sent_at, paid_at, paid_on, paid_by, '
      'employer_paid_notice_at, employer_paid_notice_by, cancelled_at, '
      'cancel_reason, is_overdue, created_at, updated_at';

  factory Invoice.fromJson(Map<String, dynamic> j) {
    final breakdown = j['vat_breakdown'];
    return Invoice(
      id: j['id'] as String,
      kind: InvoiceKind.parse(j['kind']),
      status: InvoiceStatus.parse(j['status']),
      isSeller: j['my_role'] == 'seller',
      sellerId: (j['seller_id'] as String?) ?? '',
      clientId: (j['client_id'] as String?) ?? '',
      orderId: j['order_id'] as String?,
      invoiceNumber: j['invoice_number'] as String?,
      issueDate: _date(j['issue_date']),
      dueDate: _date(j['due_date']),
      currency: (j['currency'] as String?) ?? 'EUR',
      creditsInvoiceId: j['credits_invoice_id'] as String?,
      creditsInvoiceNumber: j['credits_invoice_number'] as String?,
      creditNoteId: j['credit_note_id'] as String?,
      creditNoteNumber: j['credit_note_number'] as String?,
      reference: j['reference'] as String?,
      notes: j['notes'] as String?,
      billToName: j['bill_to_name'] as String?,
      billToAddressLine1: j['bill_to_address_line1'] as String?,
      billToAddressLine2: j['bill_to_address_line2'] as String?,
      billToPostalCode: j['bill_to_postal_code'] as String?,
      billToCity: j['bill_to_city'] as String?,
      billToCountry: j['bill_to_country'] as String?,
      billToVatId: j['bill_to_vat_id'] as String?,
      sellerLegalName: j['seller_legal_name'] as String?,
      sellerTradeName: j['seller_trade_name'] as String?,
      sellerAddressLine1: j['seller_address_line1'] as String?,
      sellerAddressLine2: j['seller_address_line2'] as String?,
      sellerPostalCode: j['seller_postal_code'] as String?,
      sellerCity: j['seller_city'] as String?,
      sellerCountry: j['seller_country'] as String?,
      sellerTaxRegime: j['seller_tax_regime'] as String?,
      sellerKvkNumber: j['seller_kvk_number'] as String?,
      sellerVatId: j['seller_vat_id'] as String?,
      sellerOtherTaxLabel: j['seller_other_tax_label'] as String?,
      sellerIban: j['seller_iban'] as String?,
      sellerBic: j['seller_bic'] as String?,
      sellerFooter: j['seller_footer'] as String?,
      taxNote: j['tax_note'] as String?,
      netTotalCents: (j['net_total_cents'] as num?)?.toInt() ?? 0,
      vatTotalCents: (j['vat_total_cents'] as num?)?.toInt() ?? 0,
      grossTotalCents: (j['gross_total_cents'] as num?)?.toInt() ?? 0,
      vatBreakdown: breakdown is List
          ? breakdown
              .whereType<Map>()
              .map((e) =>
                  VatBreakdownEntry.fromJson(Map<String, dynamic>.from(e)))
              .toList()
          : const [],
      sentAt: _ts(j['sent_at']),
      paidAt: _ts(j['paid_at']),
      paidOn: _date(j['paid_on']),
      paidBy: j['paid_by'] as String?,
      employerPaidNoticeAt: _ts(j['employer_paid_notice_at']),
      employerPaidNoticeBy: j['employer_paid_notice_by'] as String?,
      cancelledAt: _ts(j['cancelled_at']),
      cancelReason: j['cancel_reason'] as String?,
      isOverdue: j['is_overdue'] == true,
      createdAt: _ts(j['created_at']),
      updatedAt: _ts(j['updated_at']),
    );
  }

  bool get isCreditNote => kind == InvoiceKind.creditNote;
  bool get isDraft => status == InvoiceStatus.draft;
  bool get employerSentPaidNotice => employerPaidNoticeAt != null;

  @override
  List<Object?> get props => [
        id,
        kind,
        status,
        isSeller,
        invoiceNumber,
        issueDate,
        dueDate,
        netTotalCents,
        vatTotalCents,
        grossTotalCents,
        vatBreakdown,
        paidAt,
        paidOn,
        employerPaidNoticeAt,
        cancelledAt,
        isOverdue,
        updatedAt,
      ];

  @override
  String toString() => 'Invoice($id, ${kind.wire}, ${status.wire})';

  static DateTime? _ts(Object? v) =>
      v is String ? DateTime.tryParse(v)?.toLocal() : null;

  /// `date` columns arrive as `YYYY-MM-DD`: keep them as plain calendar dates.
  static DateTime? _date(Object? v) {
    if (v is! String) return null;
    final p = DateTime.tryParse(v);
    return p == null ? null : DateTime(p.year, p.month, p.day);
  }
}

/// A row of view `my_invoice_lines`.
class InvoiceLine extends Equatable {
  final String id;
  final String invoiceId;
  final int position;
  final String description;
  final double quantity;
  final InvoiceUnit unit;
  final int unitPriceCents;
  final String vatCode;
  final int vatRateBp;
  final int lineNetCents;
  final String? hourReportId;
  final DateTime? workDate;

  const InvoiceLine({
    required this.id,
    required this.invoiceId,
    required this.position,
    required this.description,
    required this.quantity,
    required this.unit,
    required this.unitPriceCents,
    required this.vatCode,
    required this.vatRateBp,
    required this.lineNetCents,
    this.hourReportId,
    this.workDate,
  });

  static const selectColumns =
      'id, invoice_id, position, description, quantity, unit, '
      'unit_price_cents, vat_code, vat_rate_bp, line_net_cents, '
      'hour_report_id, work_date';

  factory InvoiceLine.fromJson(Map<String, dynamic> j) => InvoiceLine(
        id: j['id'] as String,
        invoiceId: (j['invoice_id'] as String?) ?? '',
        position: (j['position'] as num?)?.toInt() ?? 0,
        description: (j['description'] as String?) ?? '',
        quantity: (j['quantity'] as num?)?.toDouble() ?? 0,
        unit: InvoiceUnit.parse(j['unit']),
        unitPriceCents: (j['unit_price_cents'] as num?)?.toInt() ?? 0,
        vatCode: (j['vat_code'] as String?) ?? '',
        vatRateBp: (j['vat_rate_bp'] as num?)?.toInt() ?? 0,
        lineNetCents: (j['line_net_cents'] as num?)?.toInt() ?? 0,
        hourReportId: j['hour_report_id'] as String?,
        workDate: Invoice._date(j['work_date']),
      );

  @override
  List<Object?> get props => [
        id,
        invoiceId,
        position,
        description,
        quantity,
        unit,
        unitPriceCents,
        vatCode,
        vatRateBp,
        lineNetCents,
        hourReportId,
        workDate,
      ];
}

/// Row of RPC `list_invoiceable_hour_reports`.
class InvoiceableHourReport extends Equatable {
  final String hourReportId;
  final DateTime workDate;
  final double minutes;
  final double suggestedQuantity;
  final int? suggestedUnitPriceCents;

  const InvoiceableHourReport({
    required this.hourReportId,
    required this.workDate,
    required this.minutes,
    required this.suggestedQuantity,
    this.suggestedUnitPriceCents,
  });

  factory InvoiceableHourReport.fromJson(Map<String, dynamic> j) =>
      InvoiceableHourReport(
        hourReportId: j['hour_report_id'] as String,
        workDate: Invoice._date(j['work_date']) ?? DateTime.now(),
        minutes: (j['minutes'] as num?)?.toDouble() ?? 0,
        suggestedQuantity: (j['suggested_quantity'] as num?)?.toDouble() ?? 0,
        suggestedUnitPriceCents:
            (j['suggested_unit_price_cents'] as num?)?.toInt(),
      );

  @override
  List<Object?> get props => [
        hourReportId,
        workDate,
        minutes,
        suggestedQuantity,
        suggestedUnitPriceCents
      ];
}
