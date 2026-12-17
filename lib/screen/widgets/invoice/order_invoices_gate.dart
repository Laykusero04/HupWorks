import 'package:flutter/material.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/services/invoice_service.dart';

/// Decides whether the legacy `OrderPaymentReceivedCard` is shown (owner
/// decision 6): hidden when the contract has at least one NON-draft invoice
/// (the invoice status is then the only payment record; the old
/// `set_order_payment_received` RPC raises `order_has_invoices`), shown
/// otherwise.
///
/// Fails open: when the invoice backend is not installed or the read fails,
/// the old card is shown so a contract is never left without a way to mark
/// payment. While the answer is loading nothing is shown (no wrong button to
/// tap for a moment). It reloads when invoices change.
class HideWhenOrderHasInvoices extends StatefulWidget {
  const HideWhenOrderHasInvoices({
    super.key,
    required this.orderId,
    required this.child,
    this.loading,
  });

  final String orderId;

  /// The legacy card.
  final Widget child;

  /// Shown until the answer is known (default: nothing).
  final Widget? loading;

  /// Pure rule, unit-tested: any invoice that is not a draft hides the card.
  static bool hasNonDraft(Iterable<Invoice> invoices) =>
      invoices.any((i) => i.status != InvoiceStatus.draft);

  @override
  State<HideWhenOrderHasInvoices> createState() =>
      _HideWhenOrderHasInvoicesState();
}

class _HideWhenOrderHasInvoicesState extends State<HideWhenOrderHasInvoices> {
  bool? _hidden;

  @override
  void initState() {
    super.initState();
    InvoiceService.changes.addListener(_load);
    _load();
  }

  @override
  void didUpdateWidget(covariant HideWhenOrderHasInvoices old) {
    super.didUpdateWidget(old);
    if (old.orderId != widget.orderId) _load();
  }

  @override
  void dispose() {
    InvoiceService.changes.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    bool hidden;
    try {
      final list = await InvoiceService.listMyInvoices(orderId: widget.orderId);
      hidden = HideWhenOrderHasInvoices.hasNonDraft(list);
    } catch (e) {
      // Fail open (the service already logged code + message in debug).
      // Fail open only when nothing is known yet. A failed refetch must not
      // bring back a card that was hidden (the old RPC would refuse it).
      hidden = _hidden ?? false;
    }
    if (!mounted) return;
    if (_hidden != hidden) setState(() => _hidden = hidden);
  }

  @override
  Widget build(BuildContext context) {
    final hidden = _hidden;
    if (hidden == null) return widget.loading ?? const SizedBox.shrink();
    return hidden ? const SizedBox.shrink() : widget.child;
  }
}
