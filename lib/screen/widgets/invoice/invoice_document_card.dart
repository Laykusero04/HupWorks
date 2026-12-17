import 'package:flutter/material.dart';
import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:intl/intl.dart';

/// The invoice as a card: from, to, dates, lines, totals, tax note, notes.
/// Shared by the preview, the seller detail and the employer view.
///
/// A draft has no snapshot, so its seller block comes from the live
/// [draftDetails] (IBAN masked). A sent invoice, a credit note and every
/// employer view read ONLY the snapshot columns of the invoice.
class InvoiceDocumentCard extends StatelessWidget {
  const InvoiceDocumentCard({
    super.key,
    required this.invoice,
    required this.lines,
    this.draftDetails,
    this.showIban = true,
    this.showStatusRow = true,
  });

  final Invoice invoice;
  final List<InvoiceLine> lines;
  final SellerInvoiceDetails? draftDetails;

  /// The employer view prints the IBAN in its own pay block instead.
  final bool showIban;
  final bool showStatusRow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final inv = invoice;
    final lang = Localizations.localeOf(context).languageCode;
    String date(DateTime? v) =>
        v == null ? '' : DateFormat.yMMMd(lang).format(v);
    final seller = _sellerLines(l10n);
    final to = <String>[
      if ((inv.billToName ?? '').isNotEmpty) inv.billToName!,
      if ((inv.billToAddressLine1 ?? '').isNotEmpty) inv.billToAddressLine1!,
      if ((inv.billToAddressLine2 ?? '').isNotEmpty) inv.billToAddressLine2!,
      [inv.billToPostalCode, inv.billToCity]
          .where((e) => (e ?? '').isNotEmpty)
          .join(' '),
      if ((inv.billToCountry ?? '').isNotEmpty) inv.billToCountry!,
      if ((inv.billToVatId ?? '').isNotEmpty)
        l10n.invVatIdLine(inv.billToVatId!),
    ].where((e) => e.isNotEmpty).toList();
    final days = draftDetails?.paymentTermDays;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorderColorTextField),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showStatusRow)
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                InvoiceStatusChip(invoice: inv),
                if (inv.invoiceNumber != null)
                  Text(inv.invoiceNumber!,
                      style: kTextStyle.copyWith(
                          color: kNeutralColor, fontWeight: FontWeight.bold)),
              ],
            ),
          if (showStatusRow) const SizedBox(height: 12),
          _block(l10n.invFromLabel, seller),
          const SizedBox(height: 12),
          if (to.isNotEmpty) ...[
            _block(l10n.invToLabel, to),
            const SizedBox(height: 12),
          ],
          if (inv.issueDate != null) _kv(l10n.invIssueDate, date(inv.issueDate)),
          if (inv.dueDate != null && !inv.isCreditNote)
            _kv(l10n.invDueDate, date(inv.dueDate))
          else if (inv.isDraft && days != null)
            _kv(l10n.invDueDate, l10n.invDueAfterSend(days)),
          if (inv.isCreditNote && (inv.creditsInvoiceNumber ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(l10n.invCreditFor(inv.creditsInvoiceNumber!),
                  style: kTextStyle.copyWith(color: kNeutralColor)),
            ),
          if ((inv.reference ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(l10n.invReferenceLine(inv.reference!),
                  style: kTextStyle.copyWith(color: kNeutralColor)),
            ),
          const Divider(height: 24),
          for (final line in lines) _lineRow(l10n, line, lang),
          const SizedBox(height: 8),
          InvoiceTotalsView(invoice: inv),
          if ((inv.taxNote ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(inv.taxNote!,
                style: kTextStyle.copyWith(color: kSubTitleColor, fontSize: 12)),
          ],
          if ((inv.notes ?? '').isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(inv.isCreditNote ? l10n.invReasonLine(inv.notes!) : inv.notes!,
                style: kTextStyle.copyWith(color: kNeutralColor)),
          ],
        ],
      ),
    );
  }

  List<String> _sellerLines(AppLocalizations l10n) {
    final inv = invoice;
    final String? name, a1, a2, pc, city, country, kvk, vat, iban;
    if (inv.isDraft) {
      final s = draftDetails;
      name = s?.legalName;
      a1 = s?.addressLine1;
      a2 = s?.addressLine2;
      pc = s?.postalCode;
      city = s?.city;
      country = s?.country;
      kvk = s?.kvkNumber;
      vat = s?.vatId;
      iban = s?.iban;
    } else {
      name = inv.sellerLegalName;
      a1 = inv.sellerAddressLine1;
      a2 = inv.sellerAddressLine2;
      pc = inv.sellerPostalCode;
      city = inv.sellerCity;
      country = inv.sellerCountry;
      kvk = inv.sellerKvkNumber;
      vat = inv.sellerVatId;
      iban = inv.sellerIban;
    }
    String? maskedOrGrouped(String? v) {
      if (v == null || v.length < 6) return v;
      if (!inv.isDraft) return InvoiceValidators.groupIban(v);
      final n = v.replaceAll(RegExp(r'\s'), '');
      return '${n.substring(0, 2)}•• •••• ${n.substring(n.length - 4)}';
    }

    bool has(String? v) => (v ?? '').isNotEmpty;
    return [
      if (has(name)) name!,
      if (has(a1)) a1!,
      if (has(a2)) a2!,
      [pc, city].where(has).join(' '),
      if (has(country)) country!,
      if (has(kvk)) l10n.invKvkLine(kvk!),
      if (has(vat)) l10n.invVatIdLine(vat!),
      if (showIban && has(iban)) l10n.invIbanLine(maskedOrGrouped(iban)!),
    ].where((e) => e.isNotEmpty).toList();
  }

  Widget _block(String title, List<String> lines) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: kTextStyle.copyWith(
                  color: kSubTitleColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          for (final t in lines)
            Text(t, style: kTextStyle.copyWith(color: kNeutralColor)),
        ],
      );

  Widget _kv(String k, String v) => Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Wrap(
          spacing: 8,
          children: [
            Text(k, style: kTextStyle.copyWith(color: kSubTitleColor)),
            Text(v,
                style: kTextStyle.copyWith(
                    color: kNeutralColor, fontWeight: FontWeight.w600)),
          ],
        ),
      );

  Widget _lineRow(AppLocalizations l10n, InvoiceLine line, String lang) {
    final calc = l10n.invLineCalc(
      InvoiceMoney.formatQuantity(line.quantity, lang),
      invoiceUnitLabel(l10n, line.unit).toLowerCase(),
      InvoiceMoney.format(line.unitPriceCents, lang),
    );
    final vat = line.vatCode == 'kor'
        ? l10n.invVatKor
        : l10n.invVatRow(InvoiceValidators.bpToPercentText(line.vatRateBp));
    final desc = localizedLineDescription(l10n, lang, line);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (desc.isNotEmpty)
            Text(desc,
                style: kTextStyle.copyWith(
                    color: kNeutralColor, fontWeight: FontWeight.w600)),
          Text('$calc · $vat',
              style: kTextStyle.copyWith(color: kSubTitleColor, fontSize: 12)),
          Text(InvoiceMoney.format(line.lineNetCents, lang),
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
