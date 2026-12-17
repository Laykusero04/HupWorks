import 'package:flutter/material.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_list_screen.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';

/// "Invoices" block on the EMPLOYER contract screen (orange). Lists the
/// invoices and credit notes the freelancer sent for this contract (drafts are
/// never visible to the employer). Tapping one opens the employer invoice
/// view. The section hides itself when the invoice backend is not installed.
class ClientInvoicesSection extends StatefulWidget {
  const ClientInvoicesSection({
    super.key,
    required this.orderId,
    this.showEmptyState = true,
  });

  final String orderId;

  /// "No invoice yet" card when there is nothing to show.
  final bool showEmptyState;

  @override
  State<ClientInvoicesSection> createState() => _ClientInvoicesSectionState();
}

class _ClientInvoicesSectionState extends State<ClientInvoicesSection> {
  List<Invoice> _invoices = const [];
  bool _loading = true;
  bool _unavailable = false;
  Object? _error;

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
    if (mounted && !_loading) _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = _invoices.isEmpty;
      _error = null;
    });
    try {
      final list = await InvoiceService.listMyInvoices(orderId: widget.orderId);
      if (!mounted) return;
      setState(() {
        _invoices = list.where((i) => !i.isDraft).toList();
        _loading = false;
        _unavailable = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _unavailable = InvoiceError.from(e).code == InvoiceErrorCode.unavailable;
        _error = e;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (_unavailable) return const SizedBox.shrink();
    if (!_loading &&
        _error == null &&
        _invoices.isEmpty &&
        !widget.showEmptyState) {
      return const SizedBox.shrink();
    }
    return Theme(
      data: invoiceRoleTheme(context, false),
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kBorderColorTextField),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.receipt_long_outlined, color: kPrimaryOnTint),
                const SizedBox(width: 8),
                Expanded(
                  child: invoiceCapScale(Text(l10n.invSecTitle,
                      style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16))),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_loading)
              const Padding(
                padding: EdgeInsets.all(8),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_error != null)
              InvoiceErrorCard(
                  seller: false,
                  message: invoiceErrorMessage(l10n, _error!),
                  onRetry: _load)
            else if (_invoices.isEmpty) ...[
              Text(l10n.invClientEmptyTitle,
                  style: kTextStyle.copyWith(
                      color: kNeutralColor, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(l10n.invClientEmptyBody,
                  style: kTextStyle.copyWith(color: kSubTitleColor)),
            ] else ...[
              for (final inv in _invoices)
                InvoiceRow(
                  invoice: inv,
                  onTap: () async {
                    await openInvoice(context, inv);
                    if (mounted) _load();
                  },
                ),
              const PaymentNoticeBanner(variant: PaymentNoticeVariant.short),
            ],
          ],
        ),
      ),
    );
  }
}
