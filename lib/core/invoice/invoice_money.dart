import 'package:intl/intl.dart';

/// Money and quantity helpers for the invoice screens. Money is integer cents
/// (EUR). These only parse what the seller types and format what the DB
/// returned; authoritative totals always come from the DB.
abstract final class InvoiceMoney {
  /// DB bound for `unit_price_cents` (T-0205 contract).
  static const maxAbsPriceCents = 100000000;

  /// "12,50", "12.50", "-3", "1.234,50" -> cents. Null when not a valid amount
  /// (more than 2 decimals, letters, out of the DB range).
  static int? parseCents(String input) {
    var s = input.trim().replaceAll(RegExp(r'[\s€]'), '');
    if (s.isEmpty) return null;
    var neg = false;
    if (s.startsWith('-')) {
      neg = true;
      s = s.substring(1);
    }
    if (s.isEmpty || !RegExp(r'^[0-9.,]+$').hasMatch(s)) return null;
    // The last separator is the decimal one when it has 1-2 digits after it;
    // any other separator is a thousands separator.
    final lastSep = s.lastIndexOf(RegExp(r'[.,]'));
    String whole = s;
    String frac = '';
    if (lastSep >= 0) {
      final after = s.substring(lastSep + 1);
      final before = s.substring(0, lastSep);
      final hasOtherSep = before.contains(RegExp(r'[.,]'));
      if (after.length <= 2 && after.isNotEmpty) {
        whole = before;
        frac = after;
      } else if (after.length == 3 &&
          before.isNotEmpty &&
          !before.startsWith('0') &&
          hasOtherSep) {
        // "1.234.567": only a repeated separator is a thousands separator.
        // A single one followed by 3 digits ("12,505") is ambiguous: rejected.
        whole = s;
      } else {
        return null;
      }
    }
    // Thousands groups must be well formed: "1.234" yes, "1.23.456" no.
    if (whole.contains(RegExp(r'[.,]')) &&
        !RegExp(r'^[0-9]{1,3}([.,][0-9]{3})+$').hasMatch(whole)) {
      return null;
    }
    whole = whole.replaceAll(RegExp(r'[.,]'), '');
    if (whole.isEmpty) whole = '0';
    if (!RegExp(r'^[0-9]+$').hasMatch(whole) || whole.length > 9) return null;
    final cents = int.parse(whole) * 100 + int.parse(frac.padRight(2, '0'));
    final v = neg ? -cents : cents;
    if (v.abs() > maxAbsPriceCents) return null;
    return v;
  }

  /// Quantity with up to 2 decimals, > 0. "8", "7,5", "0.25".
  static double? parseQuantity(String input) {
    final s = input.trim().replaceAll(',', '.');
    if (!RegExp(r'^[0-9]+(\.[0-9]{1,2})?$').hasMatch(s)) return null;
    final v = double.tryParse(s);
    if (v == null || v <= 0 || v >= 10000000) return null;
    return v;
  }

  /// Plain editable text for a price, e.g. 1250 -> "12,50" (nl) / "12.50".
  static String centsToInput(int cents, String localeName) {
    final sep = _loc(localeName) == 'en' ? '.' : ',';
    final neg = cents < 0;
    final a = cents.abs();
    final t = '${a ~/ 100}$sep${(a % 100).toString().padLeft(2, '0')}';
    return neg ? '-$t' : t;
  }

  static String quantityToInput(double q, String localeName) {
    final sep = _loc(localeName) == 'en' ? '.' : ',';
    var t = q.toStringAsFixed(2);
    if (t.endsWith('.00')) {
      t = t.substring(0, t.length - 3);
    } else if (t.endsWith('0')) {
      t = t.substring(0, t.length - 1);
    }
    return t.replaceAll('.', sep);
  }

  /// Invoices are Dutch or English only: other app languages (bn) format
  /// money like English so digits and separators stay familiar.
  static String _loc(String l) => l == 'nl' ? 'nl' : 'en';

  static String format(int cents, String localeName) =>
      NumberFormat.currency(locale: _loc(localeName), symbol: '€', decimalDigits: 2)
          .format(cents / 100);

  static String formatQuantity(double q, String localeName) =>
      NumberFormat('#,##0.##', _loc(localeName)).format(q);

  /// Line net estimate: round(quantity * price). Preview only, never sent.
  static int estimateLineNet(double quantity, int unitPriceCents) =>
      (quantity * unitPriceCents).round();
}
