import 'package:intl/intl.dart';

import 'package:freelancer/core/utils/shift_schedule.dart';
import 'package:freelancer/l10n/app_localizations.dart';

/// Sent as the delivery message when the freelancer leaves the note empty
/// (the database refuses an empty one). Shown localised via
/// [ContractText.localizeLegacy].
const String kDeliveryDefaultMessage = 'Work finished.';

/// Display-time helpers for contract rows (T-0159 B9). Nothing here changes
/// stored data: legacy English values written by older builds are mapped to
/// localized strings when shown.
class ContractText {
  ContractText._();

  /// Money for the current locale, e.g. "€ 100,00" (nl) / "€100.00" (en).
  /// Accepts num or numeric String; anything else counts as 0.
  static String money(Object? value, String localeName) {
    final n = value is num ? value : num.tryParse('${value ?? ''}') ?? 0;
    String name;
    try {
      name = Intl.canonicalizedLocale(localeName);
    } catch (_) {
      name = 'en';
    }
    return NumberFormat.currency(locale: name, symbol: '€', decimalDigits: 2)
        .format(n);
  }

  /// Shift / hire contracts carry a work date and/or shift times (copied from
  /// the job post onto the order, migration 0031). For them
  /// `orders.delivery_deadline` is only "hire time + the offer's delivery
  /// days/hours" (migrations 0028/0031), not a promise to the client, so it
  /// must never be shown as a deadline or as "Overdue".
  static bool isShiftContract(Map<String, dynamic>? order) =>
      ShiftSchedule.fromOrderMap(order).hasAny;

  /// The real delivery deadline (raw ISO text) or null: null for shift
  /// contracts and when the order has none. One rule for the contract pages,
  /// the contract lists and the chat headers.
  static String? deliveryDeadlineRaw(Map<String, dynamic>? order) {
    if (order == null || isShiftContract(order)) return null;
    final raw = order['delivery_deadline'];
    if (raw is! String || DateTime.tryParse(raw) == null) return null;
    return raw;
  }

  /// Time left until the order's delivery deadline, or null when nothing
  /// should be shown: shift contract, no (or unparsable) deadline, or the
  /// contract is delivered, completed, cancelled or waiting for a
  /// cancellation decision. A deadline in the past returns [Duration.zero]
  /// ("Overdue").
  static Duration? deadlineRemaining(Map<String, dynamic>? order,
      {DateTime? now}) {
    if (order == null) return null;
    final status = '${order['status'] ?? ''}'.toLowerCase();
    if (const {'delivered', 'completed', 'cancelled', 'cancellation_requested'}
        .contains(status)) {
      return null;
    }
    final raw = deliveryDeadlineRaw(order);
    if (raw == null) return null;
    final r = DateTime.parse(raw).difference(now ?? DateTime.now());
    return r.isNegative ? Duration.zero : r;
  }

  /// Known legacy English phrases that older builds stored/derived. Returns
  /// the localized text for those, [raw] unchanged for anything else.
  static String localizeLegacy(AppLocalizations l10n, String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'agreed in chat':
        return l10n.contractAgreedInChat;
      case 'per job agreement':
        return l10n.contractPerJobAgreement;
      case 'unlimited revisions':
        return l10n.contractUnlimitedRevisions;
      case 'work finished.':
        return l10n.deliveryDefaultMessage;
    }
    final m = RegExp(r'^(\d+) (day|days|hour|hours|revision|revisions)$',
            caseSensitive: false)
        .firstMatch(raw.trim());
    if (m != null) {
      final n = int.parse(m.group(1)!);
      final unit = m.group(2)!.toLowerCase();
      if (unit.startsWith('day')) return l10n.contractDurationDays(n);
      if (unit.startsWith('hour')) return l10n.contractDurationHours(n);
      return l10n.contractRevisionsCount(n);
    }
    return raw;
  }
}
