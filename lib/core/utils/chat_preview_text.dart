import 'package:freelancer/l10n/app_localizations.dart';

/// Re-renders the fixed English chat messages the app itself writes (and the
/// "Attachment" last-message marker) in the app language, for the chat-list
/// preview only. The stored text is untouched, so old and new rows are both
/// covered and older app builds still read the same data. Any other text is
/// returned unchanged.
String localizeChatPreview(AppLocalizations l10n, String raw) {
  final text = raw.trim();
  if (text == 'Attachment') return l10n.chatAttachment;

  final newline = text.indexOf('\n');
  final first = (newline < 0 ? text : text.substring(0, newline)).trim();
  final rest = newline < 0 ? '' : text.substring(newline);

  String? localizedFirst;
  final application = _application.firstMatch(first);
  final bid = _bid.firstMatch(first);
  final counter = _counter.firstMatch(first);
  if (application != null) {
    localizedFirst = '📋 ${l10n.chatPreviewApplication(application.group(1)!)}';
  } else if (bid != null) {
    localizedFirst = '📋 ${l10n.chatPreviewBid(bid.group(1)!)}';
  } else if (counter != null) {
    localizedFirst = '💬 ${l10n.chatPreviewCounter(counter.group(1)!)}';
  }
  if (localizedFirst == null) return raw;
  return '$localizedFirst$rest';
}

// The title sits between the first and the last quote, so titles that
// contain quotes themselves still match.
final _application = RegExp(r'^📋\s*Application for "(.*)"$');
final _bid = RegExp(r'^📋\s*New bid for "(.*)"$');
final _counter = RegExp(r'^💬\s*Counter offer for "(.*)"$');
