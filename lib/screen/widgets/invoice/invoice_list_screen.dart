import 'package:flutter/material.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_editor_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_detail_screen.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:intl/intl.dart';

enum InvoiceFilter { all, draft, sent, paid, cancelled }

/// Opens an invoice row: drafts in the editor, sent / paid / cancelled
/// invoices and credit notes in the detail screen (both roles). Returns after
/// the screen is closed.
Future<void> openInvoice(BuildContext context, Invoice inv) async {
  await Navigator.of(context).push<Object?>(MaterialPageRoute(
    builder: (_) => inv.isDraft
        ? InvoiceEditorScreen(invoiceId: inv.id)
        : InvoiceDetailScreen(invoiceId: inv.id, isSellerHint: inv.isSeller),
  ));
}

/// One invoice as a tappable row. Stacks at large text; money wraps, never cut.
class InvoiceRow extends StatelessWidget {
  const InvoiceRow({super.key, required this.invoice, required this.onTap});
  final Invoice invoice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final inv = invoice;
    final when = inv.issueDate ?? inv.createdAt;
    // The seller sees the customer, the employer sees who sent the invoice.
    final name =
        ((inv.isSeller ? inv.billToName : inv.sellerLegalName) ?? '').trim();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: kWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: kBorderColorTextField),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                          inv.invoiceNumber ??
                              (name.isEmpty ? l10n.invNoCustomerName : name),
                          style: kTextStyle.copyWith(
                              color: kNeutralColor,
                              fontWeight: FontWeight.bold)),
                      InvoiceStatusChip(invoice: inv),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                      inv.invoiceNumber == null
                          ? l10n.invNumberWhenSent
                          : (name.isEmpty ? l10n.invNoCustomerName : name),
                      style: kTextStyle.copyWith(color: kSubTitleColor)),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 12,
                    runSpacing: 2,
                    children: [
                      Text(invoiceMoney(context, inv.grossTotalCents),
                          style: kTextStyle.copyWith(
                              color: kNeutralColor,
                              fontWeight: FontWeight.w600)),
                      if (when != null)
                        Text(DateFormat.yMMMd(lang).format(when),
                            style: kTextStyle.copyWith(
                                color: kSubTitleColor, fontSize: 12)),
                    ],
                  ),
                  if (inv.status == InvoiceStatus.sent &&
                      !inv.isCreditNote) ...[
                    const SizedBox(height: 4),
                    if (inv.isOverdue)
                      Row(
                        children: [
                          const Icon(Icons.schedule,
                              size: 14, color: Color(0xFF9A3412)),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                                inv.dueDate == null
                                    ? l10n.invStatusOverdue
                                    : l10n.invOverdueSince(
                                        DateFormat.yMMMd(lang)
                                            .format(inv.dueDate!)),
                                style: kTextStyle.copyWith(
                                    color: const Color(0xFF9A3412),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      )
                    else
                      Text(l10n.invSubAwaiting,
                          style: kTextStyle.copyWith(
                              color: kSubTitleColor, fontSize: 12)),
                  ],
                  if (inv.status == InvoiceStatus.cancelled &&
                      (inv.creditNoteNumber ?? '').isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                          '${l10n.invSubCredited} ${inv.creditNoteNumber}',
                          style: kTextStyle.copyWith(
                              color: kSubTitleColor, fontSize: 12)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Seller invoice list: drafts and sent invoices, newest first, filter chips
/// (T-0203 3.7). With [orderId] only the invoices of that contract.
class InvoiceListScreen extends StatefulWidget {
  const InvoiceListScreen({super.key, this.orderId});
  final String? orderId;

  @override
  State<InvoiceListScreen> createState() => _InvoiceListScreenState();
}

class _InvoiceListScreenState extends State<InvoiceListScreen> {
  List<Invoice> _all = const [];
  bool _loading = true;
  Object? _error;
  InvoiceFilter _filter = InvoiceFilter.all;

  @override
  void initState() {
    super.initState();
    InvoiceService.changes.addListener(_onChanged);
    _load();
  }

  @override
  void dispose() {
    InvoiceService.changes.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted && !_loading) _load(silent: true);
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final r = await InvoiceService.listMyInvoices(orderId: widget.orderId);
      if (!mounted) return;
      setState(() {
        _all = r;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || silent) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  List<Invoice> get _shown => switch (_filter) {
        InvoiceFilter.all => _all,
        InvoiceFilter.draft =>
          _all.where((i) => i.status == InvoiceStatus.draft).toList(),
        InvoiceFilter.sent =>
          _all.where((i) => i.status == InvoiceStatus.sent).toList(),
        InvoiceFilter.paid =>
          _all.where((i) => i.status == InvoiceStatus.paid).toList(),
        InvoiceFilter.cancelled =>
          _all.where((i) => i.status == InvoiceStatus.cancelled).toList(),
      };

  String _filterLabel(AppLocalizations l10n, InvoiceFilter f) => switch (f) {
        InvoiceFilter.all => l10n.invFilterAll,
        InvoiceFilter.draft => l10n.invStatusDraft,
        InvoiceFilter.sent => l10n.invStatusSent,
        InvoiceFilter.paid => l10n.invStatusPaid,
        InvoiceFilter.cancelled => l10n.invStatusCancelled,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Theme(
      data: invoiceTealTheme(context),
      child: Scaffold(
        backgroundColor: kWhite,
        appBar: AppBar(
          backgroundColor: kWhite,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: const IconThemeData(color: kNeutralColor),
          centerTitle: true,
          title: Text(l10n.invListTitle,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.bold)),
        ),
        body: RefreshIndicator(
          color: kSecondaryFill,
          onRefresh: _load,
          child: _body(l10n),
        ),
      ),
    );
  }

  Widget _body(AppLocalizations l10n) {
    if (_loading) {
      return ListView(children: const [
        SizedBox(height: 120),
        Center(child: CircularProgressIndicator()),
      ]);
    }
    if (_error != null) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        InvoiceErrorCard(
            message: invoiceErrorMessage(l10n, _error!), onRetry: _load),
      ]);
    }
    final shown = _shown;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        const PaymentNoticeBanner(variant: PaymentNoticeVariant.short),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final f in InvoiceFilter.values) _chip(l10n, f),
          ],
        ),
        const SizedBox(height: 12),
        if (shown.isEmpty)
          _empty(l10n)
        else
          for (final inv in shown)
            InvoiceRow(
              invoice: inv,
              onTap: () async {
                await openInvoice(context, inv);
                if (mounted) _load();
              },
            ),
      ],
    );
  }

  Widget _chip(AppLocalizations l10n, InvoiceFilter f) {
    final on = _filter == f;
    return invoiceCapScale(
      Semantics(
        selected: on,
        button: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => setState(() => _filter = f),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: on ? invoiceTealTint : kWhite,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                  color: on ? kSecondaryFill : kBorderColorTextField,
                  width: on ? 2 : 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (on) ...[
                  const Icon(Icons.check, size: 16, color: kSecondaryOnTint),
                  const SizedBox(width: 4),
                ],
                Text(_filterLabel(l10n, f),
                    style: kTextStyle.copyWith(
                        color: on ? kSecondaryOnTint : kNeutralColor,
                        fontWeight: on ? FontWeight.bold : FontWeight.normal)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _empty(AppLocalizations l10n) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            const Icon(Icons.receipt_long_outlined,
                size: 40, color: kLightNeutralColor),
            const SizedBox(height: 12),
            Text(l10n.invEmptyTitle,
                textAlign: TextAlign.center,
                style: kTextStyle.copyWith(
                    color: kNeutralColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
            const SizedBox(height: 6),
            Text(l10n.invEmptyBody,
                textAlign: TextAlign.center,
                style: kTextStyle.copyWith(color: kSubTitleColor)),
          ],
        ),
      );
}
