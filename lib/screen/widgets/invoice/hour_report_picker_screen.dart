import 'package:flutter/material.dart';
import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_editor_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:intl/intl.dart';

typedef HourReportLoader = Future<List<InvoiceableHourReport>> Function(
    String orderId);
typedef DraftCreator = Future<String> Function(String orderId,
    {List<String> hourReportIds});

/// Step before the editor: pick which accepted, not yet invoiced hour reports
/// go on the new draft (T-0207). All are selected by default. With no hours
/// the seller can still start a draft with their own lines.
///
/// Pops with `true` when a draft was created and edited/kept.
class HourReportPickerScreen extends StatefulWidget {
  const HourReportPickerScreen({
    super.key,
    required this.orderId,
    this.loader = InvoiceService.listInvoiceableHourReports,
    this.creator = InvoiceService.createDraft,
  });

  final String orderId;
  final HourReportLoader loader;
  final DraftCreator creator;

  @override
  State<HourReportPickerScreen> createState() => _HourReportPickerScreenState();
}

class _HourReportPickerScreenState extends State<HourReportPickerScreen> {
  List<InvoiceableHourReport> _reports = const [];
  final Set<String> _selected = {};
  bool _loading = true;
  Object? _loadError;
  bool _creating = false;
  Object? _createError;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final r = await widget.loader(widget.orderId);
      if (!mounted) return;
      setState(() {
        _reports = r;
        _selected
          ..clear()
          ..addAll(r.map((e) => e.hourReportId));
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e;
        _loading = false;
      });
    }
  }

  Future<void> _create() async {
    if (_creating) return;
    setState(() {
      _creating = true;
      _createError = null;
    });
    try {
      final ids = [
        for (final r in _reports)
          if (_selected.contains(r.hourReportId)) r.hourReportId,
      ];
      final id = await widget.creator(widget.orderId, hourReportIds: ids);
      if (!mounted) return;
      setState(() => _creating = false);
      final nav = Navigator.of(context);
      await nav.push<Object?>(MaterialPageRoute(
        builder: (_) => InvoiceEditorScreen(invoiceId: id),
      ));
      // The draft exists now, whatever happened in the editor.
      if (mounted) nav.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _creating = false;
        _createError = e;
      });
    }
  }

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
          title: Text(l10n.invPickerTitle,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.bold)),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _loadError != null
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: InvoiceErrorCard(
                          message: invoiceErrorMessage(l10n, _loadError!),
                          onRetry: _load),
                    ),
                  )
                : _body(l10n),
      ),
    );
  }

  Widget _body(AppLocalizations l10n) {
    final lang = Localizations.localeOf(context).languageCode;
    final hasReports = _reports.isNotEmpty;
    final allOn = _selected.length == _reports.length;
    final createError =
        _createError == null ? null : invoiceErrorMessage(l10n, _createError!);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              const PaymentNoticeBanner(variant: PaymentNoticeVariant.short),
              const SizedBox(height: 12),
              Text(hasReports ? l10n.invPickerIntro : l10n.invPickerNone,
                  style: kTextStyle.copyWith(color: kSubTitleColor)),
              if (hasReports) ...[
                const SizedBox(height: 8),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(l10n.invPickerSelected(_selected.length),
                        style: kTextStyle.copyWith(
                            color: kNeutralColor, fontWeight: FontWeight.w600)),
                    TextButton(
                      style: TextButton.styleFrom(
                          foregroundColor: kSecondaryFill,
                          minimumSize: const Size(48, 48)),
                      onPressed: () => setState(() {
                        if (allOn) {
                          _selected.clear();
                        } else {
                          _selected.addAll(_reports.map((e) => e.hourReportId));
                        }
                      }),
                      child: Text(allOn
                          ? l10n.invPickerClear
                          : l10n.invPickerSelectAll),
                    ),
                  ],
                ),
                for (final r in _reports) _row(l10n, r, lang),
              ],
              if (createError != null) ...[
                const SizedBox(height: 12),
                InvoiceErrorCard(message: createError),
              ],
            ],
          ),
        ),
        InvoiceBottomBar(children: [
          ElevatedButton(
            style: invoicePrimaryStyle(),
            onPressed: _creating ? null : _create,
            child: _creating
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: kWhite))
                : Text(
                    hasReports && _selected.isEmpty
                        ? l10n.invCreateOwnLines
                        : hasReports
                            ? l10n.invPickerCreate
                            : l10n.invCreateOwnLines,
                    maxLines: 2,
                    textAlign: TextAlign.center),
          ),
        ]),
      ],
    );
  }

  Widget _row(AppLocalizations l10n, InvoiceableHourReport r, String lang) {
    final on = _selected.contains(r.hourReportId);
    final date = DateFormat.yMMMEd(lang).format(r.workDate);
    final qty = l10n.invHoursAbbrev(invoiceQty(context, r.suggestedQuantity));
    final price = r.suggestedUnitPriceCents == null
        ? l10n.invPickerNoRate
        : l10n.invPickerPerHour(
            InvoiceMoney.format(r.suggestedUnitPriceCents!, lang));
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: on ? invoiceTealTint : kWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
              color: on ? kSecondaryFill : kBorderColorTextField,
              width: on ? 2 : 1),
        ),
        child: CheckboxListTile(
          value: on,
          onChanged: (v) => setState(() {
            if (v == true) {
              _selected.add(r.hourReportId);
            } else {
              _selected.remove(r.hourReportId);
            }
          }),
          activeColor: kSecondaryFill,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          title: Text(date,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.w600)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(qty,
                  style: kTextStyle.copyWith(
                      color: kNeutralColor, fontWeight: FontWeight.w600)),
              Text(price,
                  style:
                      kTextStyle.copyWith(color: kSubTitleColor, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
