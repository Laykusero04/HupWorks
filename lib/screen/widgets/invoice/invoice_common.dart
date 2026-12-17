import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';

/// Light cyan tint behind text in [kSecondaryOnTint].
const invoiceTealTint = Color(0xFFE0F7FA);

/// Seller teal regardless of where an invoice screen is mounted (T-0206 UX
/// lesson: dialogs and sheets outside the shell theme turned orange).
ThemeData invoiceTealTheme(BuildContext context) {
  final base = Theme.of(context);
  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: kSecondaryFill,
      secondary: kSecondaryFill,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: kSecondaryFill,
      selectionHandleColor: kSecondaryFill,
    ),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: kSecondaryFill),
  );
}

/// Role accent of an invoice screen: seller = teal, employer (client) =
/// orange (T-0203 conventions). Semantic colours (status chips, amber notices)
/// do not change with the role.
class InvoiceRoleColors {
  const InvoiceRoleColors._(this.fill, this.onTint, this.tint);
  final Color fill;
  final Color onTint;
  final Color tint;
  static const seller =
      InvoiceRoleColors._(kSecondaryFill, kSecondaryOnTint, invoiceTealTint);
  static const employer =
      InvoiceRoleColors._(kPrimaryFill, kPrimaryOnTint, kPrimaryTint);
  static InvoiceRoleColors of(bool isSeller) => isSeller ? seller : employer;
}

/// Teal for the seller, orange for the employer, whatever shell theme is above.
ThemeData invoiceRoleTheme(BuildContext context, bool isSeller) {
  if (isSeller) return invoiceTealTheme(context);
  final base = Theme.of(context);
  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: kPrimaryFill,
      secondary: kPrimaryFill,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: kPrimaryFill,
      selectionHandleColor: kPrimaryFill,
    ),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: kPrimaryFill),
  );
}

/// True from text scale 1.5 up: layouts stack and hints move into the scroll.
bool invoiceBigText(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(10) >= 15;

/// Caps the text scale of docked bars, dialogs and chips at 1.3.
Widget invoiceCapScale(Widget child, {double max = 1.3}) =>
    MediaQuery.withClampedTextScaling(maxScaleFactor: max, child: child);

String invoiceMoney(BuildContext context, int cents) =>
    InvoiceMoney.format(cents, Localizations.localeOf(context).languageCode);

String invoiceQty(BuildContext context, double q) =>
    InvoiceMoney.formatQuantity(
        q, Localizations.localeOf(context).languageCode);

String invoiceUnitLabel(AppLocalizations l10n, InvoiceUnit u) => switch (u) {
      InvoiceUnit.hour => l10n.invUnitHour,
      InvoiceUnit.day => l10n.invUnitDay,
      InvoiceUnit.piece => l10n.invUnitPiece,
      InvoiceUnit.fixed => l10n.invUnitFixed,
    };

String invoiceVatLabel(AppLocalizations l10n, String code) => switch (code) {
      'nl_21' => l10n.invVat21,
      'nl_9' => l10n.invVat9,
      'nl_0' => l10n.invVat0,
      'kor' => l10n.invVatKor,
      _ => l10n.invVatOther,
    };

/// Status chip: tint background, icon AND word (never colour only).
class InvoiceStatusChip extends StatelessWidget {
  const InvoiceStatusChip({super.key, required this.invoice});
  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (IconData icon, String word, Color fg, Color bg) =
        invoice.isCreditNote
            ? (
                Icons.receipt_long_outlined,
                l10n.invStatusCreditNote,
                StatusColors.neutral,
                StatusColors.neutralBg
              )
            : switch (invoice.status) {
                InvoiceStatus.draft => (
                    Icons.edit_outlined,
                    l10n.invStatusDraft,
                    StatusColors.neutral,
                    StatusColors.neutralBg
                  ),
                InvoiceStatus.sent => (
                    Icons.send_outlined,
                    l10n.invStatusSent,
                    const Color(0xFFC2410C),
                    StatusColors.warningBg
                  ),
                InvoiceStatus.paid => (
                    Icons.check_circle_outline,
                    l10n.invStatusPaid,
                    const Color(0xFF166534),
                    StatusColors.successBg
                  ),
                InvoiceStatus.cancelled => (
                    Icons.block,
                    l10n.invStatusCancelled,
                    const Color(0xFFB91C1C),
                    StatusColors.dangerBg
                  ),
              };
    return invoiceCapScale(
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 4),
            Flexible(
              child: Text(word,
                  style: kTextStyle.copyWith(
                      color: fg, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Totals as stored by the DB: net, VAT per rate, total. Never computed here.
/// Label and value share a Wrap, so at large text the amount drops under its
/// label instead of being cut.
class InvoiceTotalsView extends StatelessWidget {
  const InvoiceTotalsView(
      {super.key, required this.invoice, this.muted = false});
  final Invoice invoice;

  /// Unsaved edits exist: these are the last saved values, shown subdued.
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = <Widget>[
      _row(context, l10n.invSubtotal,
          invoiceMoney(context, invoice.netTotalCents)),
    ];
    final isKor = invoice.vatBreakdown.any((e) => e.vatCode == 'kor') ||
        invoice.sellerTaxRegime == 'nl_kor';
    if (isKor) {
      rows.add(_note(l10n.invKorNoVat));
    } else {
      for (final e in invoice.vatBreakdown) {
        if (e.rateBp == 0 && e.vatCents == 0) continue;
        rows.add(_row(
            context,
            l10n.invVatRow(InvoiceValidators.bpToPercentText(e.rateBp)),
            invoiceMoney(context, e.vatCents)));
      }
    }
    rows.add(const Divider(height: 16));
    rows.add(_row(context, l10n.invTotalInclVat,
        invoiceMoney(context, invoice.grossTotalCents),
        bold: true));
    return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, children: rows);
  }

  Widget _note(String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(t, style: kTextStyle.copyWith(color: kSubTitleColor)),
      );

  Widget _row(BuildContext context, String label, String value,
      {bool bold = false}) {
    final style = kTextStyle.copyWith(
      color: kNeutralColor,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: bold ? 16 : 14,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: 2,
        spacing: 12,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}

/// Amber error card with icon + text (never colour only) and optional retry.
class InvoiceErrorCard extends StatelessWidget {
  const InvoiceErrorCard(
      {super.key, required this.message, this.onRetry, this.seller = true});
  final String message;
  final VoidCallback? onRetry;
  final bool seller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: StatusColors.warningBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.error_outline, color: Color(0xFF9A3412)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(message,
                    style: kTextStyle.copyWith(color: kNeutralColor)),
              ),
            ],
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 12),
            invoiceCapScale(
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: InvoiceRoleColors.of(seller).fill,
                  side: BorderSide(color: InvoiceRoleColors.of(seller).fill),
                  minimumSize: const Size(48, 48),
                ),
                onPressed: onRetry,
                child: Text(l10n.invTryAgain, textAlign: TextAlign.center),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Pinned bottom bar: SafeArea, 16dp, min 48 high buttons, labels capped at 1.3.
class InvoiceBottomBar extends StatelessWidget {
  const InvoiceBottomBar({super.key, required this.children, this.hint});

  /// Buttons, primary first. Side by side at normal text, stacked when big.
  final List<Widget> children;
  final Widget? hint;

  @override
  Widget build(BuildContext context) {
    final big = invoiceBigText(context);
    return Material(
      color: kWhite,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: invoiceCapScale(
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hint != null) ...[hint!, const SizedBox(height: 8)],
                if (big)
                  for (final c in children) ...[
                    c,
                    if (c != children.last) const SizedBox(height: 8),
                  ]
                else
                  // Equal heights even when one label wraps.
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < children.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          Expanded(child: children[i]),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

ButtonStyle invoicePrimaryStyle({bool seller = true}) =>
    ElevatedButton.styleFrom(
      backgroundColor: InvoiceRoleColors.of(seller).fill,
      foregroundColor: kWhite,
      minimumSize: const Size(48, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

ButtonStyle invoiceSecondaryStyle({bool seller = true}) =>
    OutlinedButton.styleFrom(
      foregroundColor: InvoiceRoleColors.of(seller).fill,
      side: BorderSide(color: InvoiceRoleColors.of(seller).fill),
      minimumSize: const Size(48, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

/// Teal confirm dialog with capped text scale (T-0206 lessons).
Future<bool> showInvoiceConfirm(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  required String cancelLabel,
  bool seller = true,
}) async {
  final theme = invoiceRoleTheme(context, seller);
  final accent = InvoiceRoleColors.of(seller).fill;
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => Theme(
      data: theme,
      child: invoiceCapScale(
        AlertDialog(
          // Title and body scroll together on small screens at large text.
          scrollable: true,
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: accent, minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(cancelLabel),
            ),
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: accent, minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(confirmLabel),
            ),
          ],
        ),
      ),
    ),
  );
  return r ?? false;
}

final _autoLineDesc = RegExp(r'^\d{4}-\d{2}-\d{2}, \d+(\.\d+)? min$');

/// Hour lines get an English auto text from the server ("2026-11-03, 480
/// min"). It is derivable from the line's date, so show it in the app
/// language ("Uren di 3 nov"). Any other text is the seller's own: unchanged.
String localizedLineDescription(
    AppLocalizations l10n, String lang, InvoiceLine line) {
  final d = line.description;
  if (line.hourReportId != null &&
      line.workDate != null &&
      (d.isEmpty || _autoLineDesc.hasMatch(d))) {
    return l10n.invHourLineDesc(
        DateFormat('EEE d MMM y', lang).format(line.workDate!));
  }
  return d;
}
