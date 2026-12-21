import 'package:flutter/material.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';

/// Which wording of the "HupWorks does not process payments" notice to show.
enum PaymentNoticeVariant {
  /// Full sentence for editors and detail screens.
  full,

  /// One short line for list rows, chat cards and PDF footers.
  short,

  /// Employer invoice view, above the pay block.
  employer,
}

/// Reusable neutral info card: HupWorks only creates and tracks invoices, it
/// never takes or holds money (T-0203 / T-0206). Neutral blue-grey, not a
/// warning. Text wraps at any text scale, never ellipsised.
class PaymentNoticeBanner extends StatelessWidget {
  const PaymentNoticeBanner({
    super.key,
    this.variant = PaymentNoticeVariant.full,
  });

  final PaymentNoticeVariant variant;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // At large text the long sentence is replaced by the short line.
    final v = variant == PaymentNoticeVariant.full && invoiceBigText(context)
        ? PaymentNoticeVariant.short
        : variant;
    final text = switch (v) {
      PaymentNoticeVariant.full => l10n.invPaymentNotice,
      PaymentNoticeVariant.short => l10n.invPaymentNoticeShort,
      PaymentNoticeVariant.employer => l10n.invPaymentNoticeEmployer,
    };
    return Semantics(
      container: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: StatusColors.neutralBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kBorderColorTextField),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, size: 20, color: kNeutralColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: kTextStyle.copyWith(
                    color: kNeutralColor, fontSize: 13, height: 1.35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
