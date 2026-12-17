import 'package:flutter/material.dart';
import 'package:freelancer/core/utils/contract_text.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/l10n/l10n_labels.dart';
import 'package:freelancer/screen/widgets/constant.dart';

/// "14d 7h left" for a Row next to the contract id. Empty when no real
/// delivery deadline applies (see [ContractText.deadlineRemaining]).
List<Widget> contractDeadlineCountdown(
  BuildContext context,
  Map<String, dynamic>? order,
  Color color, {
  DateTime? now,
}) {
  final remaining = ContractText.deadlineRemaining(order, now: now);
  if (remaining == null) return const [];
  return [
    const SizedBox(width: 8),
    Expanded(
      child: Text(
        L10nLabels.formatContractDeadlineRemaining(context.l10n, remaining),
        textAlign: TextAlign.end,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: kTextStyle.copyWith(
          color: remaining == Duration.zero ? Colors.red.shade700 : color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  ];
}
