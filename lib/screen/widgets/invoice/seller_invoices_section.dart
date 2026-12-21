import 'package:flutter/material.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_create_flow.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_editor_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_list_screen.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';

/// "Invoices" block on the seller contract screen (T-0203 3.4): hours that can
/// still be invoiced, the "Create invoice" entry and this contract's invoices.
/// Only for the order's seller; the DB refuses everyone else.
class SellerInvoicesSection extends StatefulWidget {
  const SellerInvoicesSection({
    super.key,
    required this.orderId,
    this.openDetails = openInvoiceDetailsForm,
  });

  final String orderId;
  final InvoiceDetailsOpener openDetails;

  @override
  State<SellerInvoicesSection> createState() => _SellerInvoicesSectionState();
}

class _SellerInvoicesSectionState extends State<SellerInvoicesSection> {
  List<InvoiceableHourReport> _reports = const [];
  List<Invoice> _invoices = const [];
  bool _loading = true;
  Object? _error;
  bool _hoursFailed = false;

  /// Backend not installed: the whole section stays out of sight.
  bool _unavailable = false;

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

  @override
  void didUpdateWidget(covariant SellerInvoicesSection old) {
    super.didUpdateWidget(old);
    if (old.orderId != widget.orderId) _load();
  }

  /// Hours and invoices load together; whatever loaded is still shown.
  Future<void> _load() async {
    setState(() {
      _loading = _reports.isEmpty && _invoices.isEmpty;
      _error = null;
    });
    Object? hoursErr;
    Object? invErr;
    final results = await Future.wait<Object?>([
      InvoiceService.listInvoiceableHourReports(widget.orderId)
          .then<Object?>((v) => v)
          .catchError((Object e) {
        hoursErr = e;
        return null;
      }),
      InvoiceService.listMyInvoices(orderId: widget.orderId)
          .then<Object?>((v) => v)
          .catchError((Object e) {
        invErr = e;
        return null;
      }),
    ]);
    if (!mounted) return;
    final unavailable = [hoursErr, invErr].any((e) =>
        e != null && InvoiceError.from(e).code == InvoiceErrorCode.unavailable);
    setState(() {
      _unavailable = unavailable;
      if (hoursErr == null) {
        _reports = results[0] as List<InvoiceableHourReport>;
      }
      if (invErr == null) _invoices = results[1] as List<Invoice>;
      _hoursFailed = hoursErr != null;
      _error = hoursErr ?? invErr;
      _loading = false;
    });
  }

  Future<void> _create() async {
    await InvoiceCreateFlow.start(context,
        orderId: widget.orderId, openDetails: widget.openDetails);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (_unavailable) return const SizedBox.shrink();
    final lang = Localizations.localeOf(context).languageCode;
    final hours = _reports.fold<double>(0, (a, r) => a + r.suggestedQuantity);
    return Theme(
      data: invoiceTealTheme(context),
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
                const Icon(Icons.receipt_long_outlined,
                    color: kSecondaryOnTint),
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
            else ...[
              if (_error != null) ...[
                InvoiceErrorCard(
                    message: invoiceErrorMessage(l10n, _error!),
                    onRetry: _load),
                const SizedBox(height: 12),
              ],
              if (!_hoursFailed) ...[
                Text(
                  _reports.isNotEmpty
                      ? l10n.invSecHoursSummary(l10n.invHoursAbbrev(
                          InvoiceMoney.formatQuantity(hours, lang)))
                      : _invoices.isNotEmpty
                          ? l10n.invSecAllInvoiced
                          : l10n.invSecNoHours,
                  style: kTextStyle.copyWith(color: kSubTitleColor),
                ),
                const SizedBox(height: 12),
                invoiceCapScale(
                  _reports.isNotEmpty
                      ? ElevatedButton(
                          style: invoicePrimaryStyle(),
                          onPressed: _create,
                          child: Text(l10n.invCreateInvoice,
                              maxLines: 2, textAlign: TextAlign.center),
                        )
                      : OutlinedButton(
                          style: invoiceSecondaryStyle(),
                          onPressed: _create,
                          child: Text(l10n.invCreateOwnLines,
                              maxLines: 2, textAlign: TextAlign.center),
                        ),
                ),
              ],
              if (!_hoursFailed) ...[
                const SizedBox(height: 12),
                const PaymentNoticeBanner(variant: PaymentNoticeVariant.short),
              ],
              if (_invoices.isNotEmpty) ...[
                const SizedBox(height: 12),
                for (final inv in _invoices)
                  InvoiceRow(
                    invoice: inv,
                    onTap: () async {
                      await openInvoice(context, inv);
                      if (mounted) _load();
                    },
                  ),
                invoiceCapScale(
                  TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: kSecondaryFill,
                        minimumSize: const Size(48, 48)),
                    onPressed: () async {
                      await Navigator.of(context).push<void>(MaterialPageRoute(
                        builder: (_) =>
                            InvoiceListScreen(orderId: widget.orderId),
                      ));
                      if (mounted) _load();
                    },
                    child: Text(l10n.invSeeAll, textAlign: TextAlign.center),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
