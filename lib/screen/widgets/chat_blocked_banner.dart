import 'package:flutter/material.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';

/// Replaces the chat composer (or sits above it) while a block is active.
/// Only the person who placed the block gets the Unblock button.
class ChatBlockedBanner extends StatelessWidget {
  const ChatBlockedBanner({
    super.key,
    required this.message,
    required this.showUnblock,
    required this.onUnblock,
    this.busy = false,
    this.boxed = true,
  });

  final String message;

  /// True only for the user who blocked the other person.
  final bool showUnblock;

  /// Null-safe: ignored while [busy].
  final VoidCallback onUnblock;
  final bool busy;

  /// Grey rounded box (locked chat) or a plain note above the composer.
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          message,
          style: kTextStyle.copyWith(
            color: kSubTitleColor,
            fontSize: boxed ? 13 : 12,
          ),
        ),
        if (showUnblock)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: busy ? null : onUnblock,
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                foregroundColor: kPrimaryText,
                tapTargetSize: MaterialTapTargetSize.padded,
              ),
              child: busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      l10n.unblock,
                      style: kTextStyle.copyWith(fontWeight: FontWeight.w700),
                    ),
            ),
          ),
      ],
    );
    if (!boxed) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: content,
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: kDarkWhite,
        borderRadius: BorderRadius.circular(16),
      ),
      child: content,
    );
  }
}

/// Bottom area of the chat (blocked banner and/or composer). Text is capped at
/// 1.3x and the area never grows past [maxHeight]; if it would, it scrolls
/// (bottom first), so neither "Unblock" nor the message box can be pushed off
/// the screen at large text sizes on small phones, also with the keyboard open.
class ChatBottomBar extends StatelessWidget {
  const ChatBottomBar(
      {super.key, required this.maxHeight, required this.child});

  final double maxHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return MediaQuery(
      data: mq.copyWith(textScaler: mq.textScaler.clamp(maxScaleFactor: 1.3)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SingleChildScrollView(reverse: true, child: child),
      ),
    );
  }
}

/// Body of the chat: optional context strip, message list, bottom bar.
///
/// The bottom bar's budget is measured from the space really available (the
/// body after the keyboard took its part). When that space is short, the strip
/// gives way, and the bar may use all of it (it scrolls, bottom first), so the
/// message box is always on screen.
///
/// Goes by the height left, not by the keyboard inset: the chat can open inside
/// the tab page, whose Scaffold already consumed the inset (it reads 0 here).
class ChatBodyLayout extends StatelessWidget {
  const ChatBodyLayout({
    super.key,
    required this.header,
    required this.list,
    required this.bottomBuilder,
  });

  final Widget header;
  final Widget list;

  /// Builds the bottom area for the given maximum height.
  final Widget Function(double maxHeight) bottomBuilder;

  /// Below this much body height the strip is hidden. In practice: a small phone
  /// with the keyboard open; a normal phone keeps the strip while typing.
  static const double shortBodyHeight = 300;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final available = constraints.maxHeight;
      final compact = available < shortBodyHeight;
      return Column(
        children: [
          if (!compact) header,
          Expanded(child: list),
          bottomBuilder(compact ? available : available * 0.4),
        ],
      );
    });
  }
}
