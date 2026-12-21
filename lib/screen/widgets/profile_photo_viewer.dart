import 'package:flutter/material.dart';
import 'package:freelancer/core/utils/profile_image.dart';
import 'package:freelancer/l10n/l10n.dart';

/// Full-screen view of a photo. Pinch to zoom; close button or system back
/// closes it. [isProfile] false (chat photos) shows a broken-image state on
/// error instead of the default avatar. The URL is never logged.
void showProfilePhoto(
  BuildContext context, {
  required String? imageUrl,
  bool isProfile = true,
}) {
  final url = isProfile ? ProfileImage.normalize(imageUrl) : imageUrl?.trim();
  showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.92),
    pageBuilder: (dialogContext, _, __) {
      // Transparent Material: gives text the app's default style (no debug
      // underline) without changing how the dialog looks.
      return Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  child: !isProfile
                      ? _ChatPhoto(url: url)
                      : Image(
                          image: url != null
                              ? NetworkImage(url)
                              : const AssetImage(ProfileImage.fallbackAsset)
                                  as ImageProvider,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Image.asset(
                            ProfileImage.fallbackAsset,
                            fit: BoxFit.contain,
                          ),
                        ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  tooltip: MaterialLocalizations.of(dialogContext)
                      .closeButtonTooltip,
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Chat photo with a loading spinner and a readable error state.
class _ChatPhoto extends StatelessWidget {
  const _ChatPhoto({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final u = url;
    if (u == null || u.isEmpty) return _error(l10n.chatPhotoLoadFailed);
    return Image.network(
      u,
      fit: BoxFit.contain,
      semanticLabel: l10n.chatPhoto,
      loadingBuilder: (_, child, progress) {
        if (progress == null) return child;
        return const SizedBox(
          width: 48,
          height: 48,
          child: CircularProgressIndicator(color: Colors.white54),
        );
      },
      errorBuilder: (_, __, ___) => _error(l10n.chatPhotoLoadFailed),
    );
  }

  Widget _error(String text) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.broken_image_outlined,
                color: Colors.white70, size: 48),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      );
}
