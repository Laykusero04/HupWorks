import 'package:flutter/material.dart';
import 'package:freelancer/core/utils/app_date_format.dart';
import 'package:freelancer/core/utils/contract_text.dart';
import 'package:freelancer/core/utils/order_chat_navigation.dart';
import 'package:freelancer/core/utils/order_contract_display.dart';
import 'package:freelancer/data/models/chat_order_context.dart';
import 'package:freelancer/data/models/chat_thread_context.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/l10n/l10n_labels.dart';
import 'package:freelancer/screen/client%20screen/client%20job%20post/job_details.dart';
import 'package:freelancer/screen/seller%20screen/buyer%20request/buyer_request_details.dart';
import 'package:freelancer/screen/widgets/chat_preferred_contact_banner.dart';
import 'package:freelancer/services/auth_service.dart';
import 'package:freelancer/services/chat_service.dart';
import 'package:nb_utils/nb_utils.dart';

Future<List<ChatThreadContextItem>> loadThreadContext({
  required String clientId,
  required String sellerId,
  required AppLocalizations l10n,
  required bool isClientViewer,
}) async {
  final rows = await ChatService.getThreadContextRows(
    clientId: clientId,
    sellerId: sellerId,
  );

  final items = <ChatThreadContextItem>[];

  for (final order in rows.orders) {
    final status = ((order['status'] as String?) ?? 'pending').toLowerCase();
    final service = order['services'] as Map<String, dynamic>?;
    final preferred = preferredContactFromOrder(order);
    items.add(
      ChatThreadContextItem(
        kind: ChatThreadContextKind.order,
        id: order['id'] as String,
        title: OrderContractDisplay.title(order, service),
        statusKey: status,
        statusLabel: isClientViewer
            ? L10nLabels.clientOrderStatusForUi(l10n, status)
            : L10nLabels.orderFilterTabLabel(l10n, status),
        deadlineLabel: _formatDeadline(ContractText.deliveryDeadlineRaw(order)),
        jobPostId: OrderContractDisplay.jobPostIdFromOrder(order),
        preferredContactLabel: preferred.label,
        isWithinPreferredWindow: preferred.inWindow,
      ),
    );
  }

  for (final offer in rows.jobOffers) {
    final status = ((offer['status'] as String?) ?? 'pending').toLowerCase();
    final jobPost = offer['job_posts'] as Map<String, dynamic>? ?? {};
    final title = (jobPost['title'] as String?)?.trim();
    items.add(
      ChatThreadContextItem(
        kind: ChatThreadContextKind.jobOffer,
        id: offer['id'] as String,
        title: (title != null && title.isNotEmpty) ? title : l10n.bidOfferLabel,
        statusKey: status,
        statusLabel: _offerStatusLabel(l10n, status),
        jobPostId: jobPost['id']?.toString(),
      ),
    );
  }

  return items;
}

/// Status text for [item] in the current locale. Derived from
/// [ChatThreadContextItem.statusKey] at build time so a locale switch while
/// the chat is open does not leave a stale (e.g. English) label.
String localizedThreadStatusLabel(
  AppLocalizations l10n,
  ChatThreadContextItem item, {
  required bool isClientViewer,
}) {
  if (!item.isOrder) return _offerStatusLabel(l10n, item.statusKey);
  return isClientViewer
      ? L10nLabels.clientOrderStatusForUi(l10n, item.statusKey)
      : L10nLabels.orderFilterTabLabel(l10n, item.statusKey);
}

String _offerStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'accepted':
      return l10n.statusAccepted;
    case 'rejected':
      return l10n.statusRejected;
    case 'pending':
      return l10n.statusPending;
    default:
      return status;
  }
}

String? _formatDeadline(String? iso) => AppDateFormat.tryMmmDY(iso);

Future<void> openThreadContextItem(
  BuildContext context,
  ChatThreadContextItem item, {
  required bool isClientViewer,
}) async {
  if (item.isOrder) {
    openOrderDetailsFromChat(
      context,
      ChatOrderContext(
        orderId: item.id,
        title: item.title,
        statusLabel: item.statusLabel,
        statusKey: item.statusKey,
        deadlineLabel: item.deadlineLabel,
        preferredContactLabel: item.preferredContactLabel,
        isWithinPreferredWindow: item.isWithinPreferredWindow,
        isClientViewer: isClientViewer,
      ),
    );
    return;
  }

  final jobPostId = item.jobPostId;
  if (jobPostId == null || jobPostId.isEmpty) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotOpenChat)),
      );
    }
    return;
  }

  if (isClientViewer) {
    await JobDetails(jobPostId: jobPostId).launch(context);
  } else {
    await BuyerRequestDetails(jobPostId: jobPostId).launch(context);
  }
}

bool isClientViewerFromAuth() => AuthService.cachedRole != 'seller';
