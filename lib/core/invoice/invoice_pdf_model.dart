import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart'
    show localizedLineDescription;
import 'package:intl/intl.dart';

/// One printed invoice line.
class InvoicePdfRow {
  const InvoicePdfRow({
    required this.description,
    required this.quantity,
    required this.unitPrice,
    required this.vat,
    required this.amount,
  });
  final String description;
  final String quantity;
  final String unitPrice;
  final String vat;
  final String amount;
}

/// One row of the payment block.
class InvoicePdfPayRow {
  const InvoicePdfPayRow(this.label, this.value, {this.bold = false});
  final String label;
  final String value;
  final bool bold;
}

/// One totals row (label, amount).
class InvoicePdfTotal {
  const InvoicePdfTotal(this.label, this.value, {this.bold = false});
  final String label;
  final String value;
  final bool bold;
}

/// Everything that is printed on the PDF, as plain text, built ONLY from the
/// immutable snapshot of a sent invoice (`my_invoices` snapshot columns and
/// `my_invoice_lines`), never from live seller details. The PDF renderer
/// (`InvoicePdfBuilder`) draws exactly this, so tests can assert the content
/// without parsing a PDF.
///
/// Dutch mandatory content (T-0203 section 4, to be confirmed by an
/// accountant): sequential number, invoice date, seller name/address/KvK/BTW,
/// customer name/address, description + quantity, delivery date or period,
/// price per unit, VAT rate and amount per rate, total, KOR text when exempt,
/// payment term and IBAN.
class InvoicePdfModel {
  InvoicePdfModel({
    required this.language,
    required this.isCreditNote,
    required this.title,
    required this.sellerLines,
    required this.metaLines,
    required this.billToHeading,
    required this.billToLines,
    required this.showVatColumn,
    required this.headers,
    required this.rows,
    required this.totals,
    required this.taxNote,
    required this.paymentHeading,
    required this.paymentLines,
    required this.paymentRows,
    required this.noteLines,
    required this.footerLines,
    required this.fileName,
    required this.documentTitle,
    required this.author,
  });

  final String language;
  final bool isCreditNote;
  final String title;
  final List<String> sellerLines;
  final List<String> metaLines;
  final String billToHeading;
  final List<String> billToLines;
  final bool showVatColumn;

  /// Column headings: description, quantity, price, (vat), amount.
  final List<String> headers;
  final List<InvoicePdfRow> rows;
  final List<InvoicePdfTotal> totals;
  final String? taxNote;
  final String? paymentHeading;
  final List<String> paymentLines;

  /// Structured payment block (label, value, bold) for the renderer.
  final List<InvoicePdfPayRow> paymentRows;
  final List<String> noteLines;
  final List<String> footerLines;
  final String fileName;
  final String documentTitle;
  final String author;

  /// All printed text in reading order (tests, accessibility).
  List<String> get allText => [
        title,
        ...sellerLines,
        ...metaLines,
        billToHeading,
        ...billToLines,
        ...headers,
        for (final r in rows) ...[
          r.description,
          r.quantity,
          r.unitPrice,
          if (showVatColumn) r.vat,
          r.amount,
        ],
        for (final t in totals) ...[t.label, t.value],
        if (taxNote != null) taxNote!,
        if (paymentHeading != null) paymentHeading!,
        ...paymentLines,
        ...noteLines,
        ...footerLines,
      ];

  /// Invoices of Dutch sellers print in Dutch, all others in English. Taken
  /// from the snapshot so both parties get the same document.
  static String languageFor(Invoice inv) {
    final country = (inv.sellerCountry ?? '').toUpperCase();
    final regime = inv.sellerTaxRegime ?? '';
    if (country == 'NL' || regime == 'nl_standard' || regime == 'nl_kor') {
      return 'nl';
    }
    return 'en';
  }

  static bool _has(String? v) => (v ?? '').trim().isNotEmpty;

  /// [l10n] must be the localizations of [languageFor] (the builder looks it
  /// up). Throws for drafts: only sent invoices and credit notes have a
  /// snapshot and a number.
  static InvoicePdfModel compose(
    Invoice inv,
    List<InvoiceLine> lines,
    AppLocalizations l10n, {
    DateTime? creditsIssueDate,
  }) {
    if (inv.isDraft || !_has(inv.invoiceNumber)) {
      throw ArgumentError('A PDF needs a sent invoice (number + snapshot).');
    }
    final lang = l10n.localeName == 'nl' ? 'nl' : 'en';
    final number = inv.invoiceNumber!;
    final isCredit = inv.isCreditNote;
    String date(DateTime? d) =>
        d == null ? '' : DateFormat('dd-MM-yyyy', lang).format(d);
    String money(int c) => InvoiceMoney.format(c, lang);
    final isKor = inv.sellerTaxRegime == 'nl_kor' ||
        (inv.vatBreakdown.isNotEmpty &&
            inv.vatBreakdown.every((e) => e.vatCode == 'kor'));
    final isOther = inv.sellerTaxRegime == 'other';

    // Seller block.
    final sellerLines = <String>[
      if (_has(inv.sellerLegalName)) inv.sellerLegalName!.trim(),
      if (_has(inv.sellerTradeName) &&
          inv.sellerTradeName!.trim() != (inv.sellerLegalName ?? '').trim())
        inv.sellerTradeName!.trim(),
      if (_has(inv.sellerAddressLine1)) inv.sellerAddressLine1!.trim(),
      if (_has(inv.sellerAddressLine2)) inv.sellerAddressLine2!.trim(),
      [inv.sellerPostalCode, inv.sellerCity]
          .where(_has)
          .map((e) => e!.trim())
          .join(' '),
      if (_has(inv.sellerCountry) && inv.sellerCountry!.toUpperCase() != 'NL')
        inv.sellerCountry!.trim(),
      if (_has(inv.sellerKvkNumber) && !isOther)
        l10n.invKvkLine(inv.sellerKvkNumber!.trim()),
      if (_has(inv.sellerVatId))
        isOther
            ? l10n.pdfTaxIdLine(inv.sellerVatId!.trim())
            : l10n.invVatIdLine(inv.sellerVatId!.trim()),
    ].where((e) => e.isNotEmpty).toList();

    // Delivery period from the line dates (hour lines carry their work date).
    final dates = lines.map((l) => l.workDate).whereType<DateTime>().toList()
      ..sort();
    String? period;
    if (dates.isNotEmpty) {
      period = dates.first == dates.last
          ? date(dates.first)
          : '${date(dates.first)} - ${date(dates.last)}';
    }

    // No line carries a work date (manual lines): the delivery date is the
    // invoice date (accountant to confirm wording).
    period ??= inv.issueDate == null ? null : date(inv.issueDate);

    final meta = <String>[
      isCredit
          ? l10n.pdfCreditNumber(number)
          : l10n.pdfInvoiceNumber(number),
      if (inv.issueDate != null)
        isCredit
            ? l10n.pdfCreditDate(date(inv.issueDate))
            : l10n.pdfInvoiceDate(date(inv.issueDate)),
      if (period != null && !isCredit) l10n.pdfPeriod(period),
      if (!isCredit && inv.dueDate != null)
        l10n.pdfDueDate(date(inv.dueDate)),
      if (isCredit && _has(inv.creditsInvoiceNumber))
        creditsIssueDate == null
            ? l10n.pdfCreditRegards(inv.creditsInvoiceNumber!)
            : l10n.pdfCreditRegardsDate(
                inv.creditsInvoiceNumber!, date(creditsIssueDate)),
      if (_has(inv.reference)) l10n.pdfReference(inv.reference!.trim()),
    ];

    final billTo = <String>[
      if (_has(inv.billToName)) inv.billToName!.trim(),
      if (_has(inv.billToAddressLine1)) inv.billToAddressLine1!.trim(),
      if (_has(inv.billToAddressLine2)) inv.billToAddressLine2!.trim(),
      [inv.billToPostalCode, inv.billToCity]
          .where(_has)
          .map((e) => e!.trim())
          .join(' '),
      if (_has(inv.billToCountry) && inv.billToCountry!.toUpperCase() != 'NL')
        inv.billToCountry!.trim(),
      if (_has(inv.billToVatId)) l10n.invVatIdLine(inv.billToVatId!.trim()),
    ].where((e) => e.isNotEmpty).toList();

    String unit(InvoiceUnit u) => switch (u) {
          InvoiceUnit.hour => l10n.invUnitHour,
          InvoiceUnit.day => l10n.invUnitDay,
          InvoiceUnit.piece => l10n.invUnitPiece,
          InvoiceUnit.fixed => l10n.invUnitFixed,
        }
            .toLowerCase();

    final rows = [
      for (final l in lines)
        InvoicePdfRow(
          description: localizedLineDescription(l10n, lang, l),
          quantity:
              '${InvoiceMoney.formatQuantity(l.quantity, lang)} ${unit(l.unit)}',
          unitPrice: money(l.unitPriceCents),
          vat: l.vatCode == 'kor'
              ? ''
              : '${InvoiceValidators.bpToPercentText(l.vatRateBp)}%',
          amount: money(l.lineNetCents),
        ),
    ];

    final totals = <InvoicePdfTotal>[
      InvoicePdfTotal(l10n.invSubtotal, money(inv.netTotalCents)),
    ];
    if (!isKor) {
      for (final e in inv.vatBreakdown) {
        final rate = InvoiceValidators.bpToPercentText(e.rateBp);
        final label = isOther && _has(inv.sellerOtherTaxLabel)
            ? l10n.pdfTaxLine(inv.sellerOtherTaxLabel!.trim(), rate,
                money(e.netCents))
            : l10n.pdfVatLine(rate, money(e.netCents));
        totals.add(InvoicePdfTotal(label, money(e.vatCents)));
      }
    }
    totals.add(InvoicePdfTotal(
        isKor ? l10n.pdfTotal : l10n.invTotalInclVat, money(inv.grossTotalCents),
        bold: true));

    // Payment block: invoices only (never on a credit note); the IBAN comes
    // from the snapshot only.
    final payRows = <InvoicePdfPayRow>[];
    if (!isCredit && _has(inv.sellerIban)) {
      payRows.addAll([
        InvoicePdfPayRow(l10n.pdfPayAmount, money(inv.grossTotalCents)),
        InvoicePdfPayRow(
            l10n.pdfPayIban, InvoiceValidators.groupIban(inv.sellerIban!),
            bold: true),
        if (_has(inv.sellerLegalName))
          InvoicePdfPayRow(l10n.pdfPayHolder, inv.sellerLegalName!.trim()),
        if (_has(inv.sellerBic))
          InvoicePdfPayRow(l10n.pdfPayBic, inv.sellerBic!.trim()),
        InvoicePdfPayRow(l10n.pdfPayRef, number),
        if (inv.dueDate != null)
          InvoicePdfPayRow(l10n.pdfPayDue, date(inv.dueDate)),
      ]);
    }
    final pay = [for (final r in payRows) '${r.label}: ${r.value}'];

    // A credit note keeps its reason in `notes`; fall back to the cancel reason.
    final creditReason =
        _has(inv.notes) ? inv.notes!.trim() : (inv.cancelReason ?? '').trim();
    final notes = <String>[
      if (isCredit && creditReason.isNotEmpty) l10n.invReasonLine(creditReason),
      if (!isCredit && _has(inv.notes)) inv.notes!.trim(),
      if (_has(inv.sellerFooter)) inv.sellerFooter!.trim(),
    ];

    final prefix = isCredit ? l10n.pdfFileCredit(number) : l10n.pdfFileInvoice(number);
    final headers = [
      l10n.pdfColDescription,
      l10n.pdfColQuantity,
      l10n.pdfColPrice,
      if (!isKor) l10n.pdfColVat,
      l10n.pdfColAmount,
    ];
    return InvoicePdfModel(
      language: lang,
      isCreditNote: isCredit,
      title: isCredit ? l10n.pdfCreditTitle : l10n.pdfInvoiceTitle,
      sellerLines: sellerLines,
      metaLines: meta,
      billToHeading: l10n.pdfBillTo,
      billToLines: billTo,
      showVatColumn: !isKor,
      headers: headers,
      rows: rows,
      totals: totals,
      taxNote: _has(inv.taxNote) ? inv.taxNote!.trim() : null,
      paymentHeading: pay.isEmpty ? null : l10n.pdfPaymentHeading,
      paymentLines: pay,
      paymentRows: payRows,
      noteLines: notes,
      footerLines: [isCredit ? l10n.pdfMadeWithCredit : l10n.pdfMadeWith],
      fileName: prefix,
      documentTitle: prefix.replaceAll('.pdf', ''),
      author: inv.sellerLegalName ?? '',
    );
  }

  /// The locale used to render this invoice.
  static Locale localeFor(Invoice inv) => Locale(languageFor(inv));
}
