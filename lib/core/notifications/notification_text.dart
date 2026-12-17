import 'package:freelancer/data/models/notification_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:freelancer/core/invoice/invoice_money.dart';

/// Localized body for [n].
///
/// Message notifications are written by the database trigger
/// (migrations/0024_message_notifications.sql) in English only, and the row
/// carries no structured job title. So for `type == 'message'` we recognise
/// that trigger's exact templates and re-render them in the app language.
/// Anything that does not match is returned unchanged (stored body).
String? localizedNotificationBody(AppLocalizations l10n, AppNotification n) {
  final body = n.body;
  if (body != null && InvoiceService.isInvoiceNotificationType(n.type)) {
    return _localizedInvoiceBody(l10n, n.type!.toLowerCase(), body);
  }
  if (body == null || n.type != 'message') return body;

  const attachmentPreview = 'Sent an attachment';
  String preview(String p) =>
      p == attachmentPreview ? l10n.notificationSentAttachment : p;

  if (body == 'You have a new message.') return l10n.notificationNewMessage;

  final about = RegExp(
    r'^You have a new message about "(.+?)"\.(?: "(.*)")?$',
    dotAll: true,
  ).firstMatch(body);
  if (about != null) {
    final text = l10n.notificationNewMessageAbout(about.group(1)!);
    final p = about.group(2);
    return (p == null || p.isEmpty) ? text : '$text "${preview(p)}"';
  }

  // Preview-only body (no job context).
  if (body == attachmentPreview) return l10n.notificationSentAttachment;
  return body;
}

/// Localized title for [n]. Invoice notifications are written by the database
/// in English only (T-0205 contract), so the title is chosen from `type`.
/// Every other type keeps its stored title.
String localizedNotificationTitle(AppLocalizations l10n, AppNotification n) {
  switch ((n.type ?? '').toLowerCase()) {
    case 'invoice':
      return l10n.invNotifTitleInvoice;
    case 'invoice_paid':
      return l10n.invNotifTitlePaid;
    case 'invoice_paid_notice':
      return l10n.invNotifTitleNotice;
    case 'credit_note':
      return l10n.invNotifTitleCredit;
  }
  return n.title;
}

/// "EUR 287.38" / "-EUR 12.00" (server money text) -> "EUR" formatted in the
/// app language ("EUR 287,38" -> "EUR 287,38" with the euro sign). Returns the
/// original text when it does not look like the server format.
String _money(AppLocalizations l10n, String serverText) {
  final m = RegExp(r'^(-?)EUR (\d+(?:\.\d{1,2})?)$').firstMatch(serverText);
  if (m == null) return serverText;
  final cents = (double.parse(m.group(2)!) * 100).round();
  return InvoiceMoney.format(m.group(1) == '-' ? -cents : cents, l10n.localeName);
}

/// Body written by migration 0065 for every invoice notification type.
const kServerGenericInvoiceBody = 'Open HupWorks to view it.';

/// Re-renders the English server templates of migration 0064 in the app
/// language. A body that does not match is returned unchanged.
String _localizedInvoiceBody(AppLocalizations l10n, String type, String body) {
  // Since migration 0065 the server stores one generic body (no name/number/amount).
  if (body == kServerGenericInvoiceBody) return l10n.invLocalBody;
  switch (type) {
    case 'invoice':
      final m =
          RegExp(r'^(.+) sent you invoice (\S+) of (.+)\.$', dotAll: true)
              .firstMatch(body);
      if (m != null) {
        return l10n.invNotifBodyInvoice(
            m.group(1)!, m.group(2)!, _money(l10n, m.group(3)!));
      }
    case 'invoice_paid':
      final m = RegExp(r'^Invoice (\S+) was marked as paid').firstMatch(body);
      if (m != null) return l10n.invNotifBodyPaid(m.group(1)!);
    case 'invoice_paid_notice':
      final m = RegExp(r'^(.+) says invoice (\S+) is paid\.', dotAll: true)
          .firstMatch(body);
      if (m != null) return l10n.invNotifBodyNotice(m.group(1)!, m.group(2)!);
    case 'credit_note':
      final m = RegExp(
              r'^Invoice (\S+) was cancelled\. Credit note (\S+) of (.+)\.$')
          .firstMatch(body);
      if (m != null) {
        return l10n.invNotifBodyCredit(
            m.group(1)!, m.group(2)!, _money(l10n, m.group(3)!));
      }
  }
  return body;
}

/// Lock-screen / system-tray text for invoice notifications: generic and
/// localised, with no name, invoice number or amount (a locked phone must not
/// show them). Returns null for other types.
({String title, String body})? genericInvoiceNotificationText(
    AppLocalizations l10n, String? type) {
  final title = switch ((type ?? '').toLowerCase()) {
    'invoice' => l10n.invLocalNewInvoice,
    'invoice_paid' => l10n.invLocalPaid,
    'invoice_paid_notice' => l10n.invLocalNotice,
    'credit_note' => l10n.invLocalCredit,
    _ => null,
  };
  return title == null ? null : (title: title, body: l10n.invLocalBody);
}
