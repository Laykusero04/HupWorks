import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:freelancer/core/chat/chat_contact_policy.dart';
import 'package:freelancer/core/constants/support_contact.dart';
import 'package:freelancer/core/guide/guide_service.dart';
import 'package:freelancer/core/guide/guide_session.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/locale/locale_scope.dart';
import 'package:freelancer/core/notifications/push_notification_prefs.dart';
import 'package:freelancer/core/utils/profile_avatar_picker.dart';
import 'package:freelancer/core/utils/profile_image.dart';
import 'package:freelancer/core/utils/support_chat_navigation.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/router/route_names.dart';
import 'package:freelancer/services/auth_service.dart';
import 'package:freelancer/services/employer_verification_service.dart';
import 'package:freelancer/services/invoice_details_gate.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:freelancer/services/local_notification_service.dart';
import 'package:freelancer/services/profile_service.dart';
import 'package:freelancer/services/verification_service.dart';
import 'package:go_router/go_router.dart';
import 'package:nb_utils/nb_utils.dart';

import 'constant.dart';
import 'platform_rules_screen.dart';

class SettingsScreen extends StatefulWidget {
  final Widget languagePage;
  final Widget policyPage;
  final Widget aboutPage;

  /// Test hook: forces the role instead of reading the signed-in user.
  @visibleForTesting
  final String? debugRole;

  const SettingsScreen({
    Key? key,
    required this.languagePage,
    required this.policyPage,
    required this.aboutPage,
    this.debugRole,
  }) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  bool _pushEnabled = PushNotificationPrefs.enabled;
  bool _pushBusy = false;
  String? _profileImageUrl;
  String? _role;
  String _photoStatus = 'unverified';
  String? _photoRejectionReason;
  String _verificationStatus = 'unverified';
  String _chatContactPolicy = ChatContactPolicy.anyone;
  bool _savingChatPrivacy = false;
  bool _uploadingPhoto = false;
  bool _deletingAccount = false;

  /// Seller only: null while unknown (loading or failed), then true/false.
  bool? _invoiceDetailsComplete;

  /// False when the invoice backend is not installed: both invoice rows hide.
  bool _invoicesAvailable = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadProfile();
    _loadPushPref();
  }

  Future<void> _loadPushPref() async {
    final enabled = await PushNotificationPrefs.isEnabled();
    if (mounted) setState(() => _pushEnabled = enabled);
  }

  Future<void> _setPushEnabled(bool value) async {
    if (_pushBusy) return;
    setState(() {
      _pushBusy = true;
      _pushEnabled = value;
    });
    try {
      await PushNotificationPrefs.setEnabled(value);
      if (value) {
        final granted =
            await LocalNotificationService.instance.requestPermissions();
        if (!granted && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.pushNotificationsPermissionDenied),
            ),
          );
        }
      } else {
        await LocalNotificationService.instance.cancelAll();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _pushEnabled = !value);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorWithDetail('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _pushBusy = false);
    }
  }

  void _applyProfile(Map<String, dynamic>? profile) {
    final role = (profile?['role'] as String?)?.trim().toLowerCase();
    final photoStatus =
        VerificationService.profilePhotoStatusFromProfile(profile);
    final verificationStatus = role == 'seller'
        ? VerificationService.statusFromProfile(profile)
        : EmployerVerificationService.statusFromProfile(profile);
    setState(() {
      _profileImageUrl =
          ProfileImage.normalize(profile?['profile_image_url'] as String?);
      _role = role ?? AuthService.cachedRole;
      _photoStatus = photoStatus;
      _photoRejectionReason =
          profile?['profile_photo_rejection_reason'] as String?;
      _verificationStatus = verificationStatus;
      _chatContactPolicy = ChatContactPolicy.normalize(
        profile?['chat_contact_policy'] as String?,
      );
    });
    if (role == 'seller') _loadInvoiceDetailsStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _role == 'seller') {
      _loadInvoiceDetailsStatus();
    }
  }

  Future<void> _loadInvoiceDetailsStatus() async {
    final available = await InvoiceService.isAvailable();
    if (!mounted) return;
    if (available != _invoicesAvailable) {
      setState(() => _invoicesAvailable = available);
    }
    if (!available) return;
    final r = await InvoiceDetailsGate.check();
    if (!mounted) return;
    setState(() => _invoiceDetailsComplete = switch (r) {
          InvoiceGateResult.complete => true,
          InvoiceGateResult.incomplete => false,
          InvoiceGateResult.unknown => null,
        });
  }

  Future<void> _openInvoiceDetails() async {
    await context.push(AppRoutes.sellerInvoiceDetails);
    if (mounted) await _loadInvoiceDetailsStatus();
  }

  Future<void> _pickChatPrivacy() async {
    if (_savingChatPrivacy) return;
    final l10n = context.l10n;
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: kWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: RadioGroup<String>(
            groupValue: _chatContactPolicy,
            onChanged: (value) {
              if (value != null) Navigator.pop(ctx, value);
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                    child: Text(
                      l10n.chatPrivacyTitle,
                      style: kTextStyle.copyWith(
                        color: kNeutralColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
                    child: Text(
                      l10n.chatPrivacySubtitle,
                      style: kTextStyle.copyWith(
                        color: kSubTitleColor,
                        fontSize: 13,
                        height: 1.35,
                      ),
                    ),
                  ),
                  for (final policy in ChatContactPolicy.values)
                    RadioListTile<String>(
                      value: policy,
                      activeColor: kPrimaryColor,
                      title: Text(
                        ChatContactPolicy.label(l10n, policy),
                        style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        ChatContactPolicy.hint(l10n, policy),
                        style: kTextStyle.copyWith(
                          color: kSubTitleColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
    if (selected == null || selected == _chatContactPolicy || !mounted) return;

    final previous = _chatContactPolicy;
    setState(() {
      _savingChatPrivacy = true;
      _chatContactPolicy = selected;
    });
    try {
      await ProfileService.updateProfile({'chat_contact_policy': selected});
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.chatPrivacySaved)),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _chatContactPolicy = previous);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.errorWithDetail('$e'))),
      );
    } finally {
      if (mounted) setState(() => _savingChatPrivacy = false);
    }
  }

  Future<void> _loadProfile() async {
    try {
      final cached = ProfileService.peekCachedProfile();
      if (cached != null && mounted) {
        _applyProfile(cached);
      }
      final profile = await ProfileService.getProfile(forceRefresh: true);
      if (!mounted) return;
      _applyProfile(profile);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorWithDetail('$e'))),
        );
      }
    }
  }

  String _photoStatusLabel(AppLocalizations l10n) {
    switch (_photoStatus) {
      case 'pending':
        return l10n.settingsPhotoStatusPending;
      case 'rejected':
        final reason = _photoRejectionReason?.trim();
        if (reason != null && reason.isNotEmpty) {
          return '${l10n.settingsPhotoStatusRejected}: $reason';
        }
        return l10n.settingsPhotoStatusRejected;
      case 'verified':
        return l10n.settingsPhotoStatusVerified;
      default:
        return l10n.settingsPhotoStatusUnverified;
    }
  }

  String _verificationStatusLabel(AppLocalizations l10n) {
    switch (_verificationStatus) {
      case 'pending':
        return l10n.statusPending;
      case 'rejected':
        return l10n.statusRejected;
      case 'verified':
        return l10n.statusVerified;
      default:
        return l10n.settingsPhotoStatusUnverified;
    }
  }

  Future<void> _changePhoto() async {
    final file = await ProfileAvatarPicker.pickAndCrop(context);
    if (file == null || !mounted) return;
    setState(() => _uploadingPhoto = true);
    try {
      final url = await ProfileService.uploadProfileImage(file);
      if (!mounted) return;
      setState(() {
        _profileImageUrl = url;
        _photoStatus = 'pending';
        _photoRejectionReason = null;
        _uploadingPhoto = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.profileUpdatedShort)),
      );
      await _loadProfile();
    } catch (e) {
      if (!mounted) return;
      setState(() => _uploadingPhoto = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.errorWithDetail('$e'))),
      );
    }
  }

  /// Clears the show-once flags of the current user for their role, so each
  /// guide shows again the next time its screen opens. Does not navigate.
  Future<void> _replayGuides() async {
    final uid = AuthService.currentUser?.id;
    if (uid == null) return;
    // Same role source as the rest of this screen. If it is still unknown,
    // clear both roles of this user (flags are per uid, so nothing else is
    // touched).
    final role = _role ?? AuthService.cachedRole;
    final roles = role == 'seller'
        ? const ['seller']
        : role == 'client'
            ? const ['client']
            : const ['client', 'seller'];
    try {
      for (final r in roles) {
        await GuideService.resetAll(uid: uid, role: r);
      }
      GuideSession.requestReplay();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.guideReplayDone)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.errorWithDetail('$e'))),
      );
    }
  }

  Future<void> _openVerification() async {
    final role = _role ?? AuthService.cachedRole;
    final route = role == 'seller'
        ? AppRoutes.sellerProfileVerify
        : AppRoutes.clientProfileVerify;
    await context.push(route);
    if (mounted) await _loadProfile();
  }

  Future<void> _confirmDeleteAccount() async {
    if (_deletingAccount) return;
    final l10n = context.l10n;
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l10n.deleteAccountConfirmTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.deleteAccountConfirmBody),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.deleteAccountConfirmHint,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.characters,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(
                l10n.cancel,
                style: kTextStyle.copyWith(color: kSubTitleColor),
              ),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.trim() != 'DELETE') {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text(l10n.deleteAccountMismatch)),
                  );
                  return;
                }
                Navigator.pop(ctx, true);
              },
              child: Text(
                l10n.deleteAccountConfirmAction,
                style: kTextStyle.copyWith(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
    controller.dispose();
    if (confirmed != true || !mounted) return;

    setState(() => _deletingAccount = true);
    try {
      await AuthService.deleteAccount();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.deleteAccountSuccess)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errorWithDetail('$e'))),
      );
    } finally {
      if (mounted) setState(() => _deletingAccount = false);
    }
  }

  /// Icon + word chip (never colour only): amber "Missing" or green "Complete".
  Widget _invoiceStatusChip(AppLocalizations l10n, bool complete) {
    final fg = complete ? const Color(0xFF166534) : const Color(0xFF9A3412);
    final bg = complete ? StatusColors.successBg : StatusColors.warningBg;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(complete ? Icons.check_circle_outline : Icons.error_outline,
              size: 14, color: fg),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              complete
                  ? l10n.invDetailsCompleteChip
                  : l10n.invDetailsMissingChip,
              style: kTextStyle.copyWith(
                  color: fg, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeController = LocaleScope.of(context);
    final currentLanguage = LocaleController.displayName(
        l10n, localeController.locale.languageCode);
    final isSeller =
        (widget.debugRole ?? _role ?? AuthService.cachedRole) == 'seller';
    // From 1.5x text, tighten icon padding and gaps so long Dutch words
    // (Factuurgegevens, Identiteitsverificatie) fit on one line.
    final dense = MediaQuery.textScalerOf(context).scale(10) >= 15;
    final verificationTitle =
        isSeller ? l10n.identityVerification : l10n.employerVerification;

    return Scaffold(
      backgroundColor: kDarkWhite,
      appBar: AppBar(
        backgroundColor: kDarkWhite,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNeutralColor),
        title: Text(
          l10n.settings,
          style: kTextStyle.copyWith(
              color: kNeutralColor, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Container(
          padding: const EdgeInsets.only(
            left: 15.0,
            right: 15.0,
          ),
          width: context.width(),
          decoration: const BoxDecoration(
            color: kWhite,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
          ),
          // List text is capped at 1.3x (1.2x from 1.5x text up, with tighter icons) so titles wrap at spaces, never
          // mid-word. Rows keep their 48dp minimum height.
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: dense ? 1.2 : 1.3,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 24.0),
                  ListTile(
                    onTap: _uploadingPhoto ? null : _changePhoto,
                    visualDensity: const VisualDensity(vertical: -2),
                    horizontalTitleGap: dense ? 8 : 12,
                    contentPadding: const EdgeInsets.only(bottom: 8),
                    leading: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: kDarkWhite,
                          backgroundImage:
                              ProfileImage.provider(_profileImageUrl),
                        ),
                        if (_uploadingPhoto)
                          const SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                      ],
                    ),
                    title: Text(
                      l10n.selectProfileImage,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                        color: kNeutralColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      '${l10n.settingsProfilePhotoHint}\n${_photoStatusLabel(l10n)}',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right,
                        color: kLightNeutralColor),
                  ),
                  ListTile(
                    onTap: _openVerification,
                    visualDensity: const VisualDensity(vertical: -2),
                    horizontalTitleGap: dense ? 8 : 12,
                    contentPadding: const EdgeInsets.only(bottom: 12),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE8F8F0),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFF0D9488),
                      ),
                    ),
                    title: Text(
                      verificationTitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                        color: kNeutralColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      '${l10n.settingsVerificationSubtitle}\n${_verificationStatusLabel(l10n)}',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right,
                        color: kLightNeutralColor),
                  ),
                  if (isSeller && _invoicesAvailable)
                    ListTile(
                      onTap: _openInvoiceDetails,
                      visualDensity: const VisualDensity(vertical: -2),
                      horizontalTitleGap: dense ? 8 : 12,
                      contentPadding: const EdgeInsets.only(bottom: 12),
                      leading: Container(
                        padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFE0F7FA),
                        ),
                        child: const Icon(
                          Icons.receipt_long_outlined,
                          color: kSecondaryOnTint,
                        ),
                      ),
                      title: Text(
                        l10n.invDetailsTitle,
                        style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.invDetailsSettingsSubtitle,
                            style: kTextStyle.copyWith(
                                color: kSubTitleColor, fontSize: 12),
                          ),
                          if (_invoiceDetailsComplete != null) ...[
                            const SizedBox(height: 4),
                            _invoiceStatusChip(l10n, _invoiceDetailsComplete!),
                          ],
                        ],
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right,
                          color: kLightNeutralColor),
                    ),
                  if (isSeller && _invoicesAvailable)
                    ListTile(
                      onTap: () => context.push(AppRoutes.sellerInvoices),
                      visualDensity: const VisualDensity(vertical: -2),
                      horizontalTitleGap: dense ? 8 : 12,
                      contentPadding: const EdgeInsets.only(bottom: 12),
                      leading: Container(
                        padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFE0F7FA),
                        ),
                        child: const Icon(
                          Icons.description_outlined,
                          color: kSecondaryOnTint,
                        ),
                      ),
                      title: Text(
                        l10n.invListTitle,
                        style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        l10n.invListSubtitle,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right,
                          color: kLightNeutralColor),
                    ),
                  const Divider(
                      height: 1, thickness: 1, color: kBorderColorTextField),
                  const SizedBox(height: 8),
                  ListTile(
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE7FFED),
                      ),
                      child: const Icon(
                        IconlyBold.notification,
                        color: kPrimaryColor,
                      ),
                    ),
                    title: Text(
                      l10n.pushNotifications,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                    trailing: CupertinoSwitch(
                      value: _pushEnabled,
                      onChanged: _pushBusy ? null : _setPushEnabled,
                    ),
                  ),
                  ListTile(
                    onTap: _savingChatPrivacy ? null : _pickChatPrivacy,
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFF3E8FF),
                      ),
                      child: const Icon(
                        Icons.privacy_tip_outlined,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                    title: Text(
                      l10n.chatPrivacyTitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                    subtitle: Text(
                      ChatContactPolicy.label(l10n, _chatContactPolicy),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                    trailing: const Icon(Icons.chevron_right,
                        color: kLightNeutralColor),
                  ),
                  ListTile(
                    onTap: () => widget.languagePage.launch(context),
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE3EDFF),
                      ),
                      child: const Icon(
                        Icons.translate,
                        color: kSecondaryColor,
                      ),
                    ),
                    title: Text(
                      l10n.language,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                    trailing: Text(
                      currentLanguage,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kSubTitleColor),
                    ),
                  ),
                  ListTile(
                    onTap: _replayGuides,
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE3F6EC),
                      ),
                      child: const Icon(
                        Icons.school_outlined,
                        color: Color(0xFF1F9D63),
                      ),
                    ),
                    title: Text(
                      l10n.guideReplayTitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                    subtitle: Text(
                      l10n.guideReplaySubtitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                  ),
                  ListTile(
                    onTap: () => widget.policyPage.launch(context),
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFEFE0),
                      ),
                      child: const Icon(
                        IconlyBold.danger,
                        color: Color(0xFFFF7A00),
                      ),
                    ),
                    title: Text(
                      l10n.privacyPolicy,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                  ),
                  ListTile(
                    onTap: () => widget.aboutPage.launch(context),
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE8E1FF),
                      ),
                      child: const Icon(
                        IconlyBold.shieldDone,
                        color: Color(0xFF7E5BFF),
                      ),
                    ),
                    title: Text(
                      l10n.aboutUs,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                  ),
                  ListTile(
                    onTap: () => const PlatformRulesScreen().launch(context),
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE8FFF6),
                      ),
                      child: const Icon(
                        Icons.route_outlined,
                        color: Color(0xFF0D9488),
                      ),
                    ),
                    title: Text(
                      l10n.platformRulesTitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                    subtitle: Text(
                      l10n.platformRulesSubtitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                  ),
                  ListTile(
                    onTap: () => openSupportChat(context),
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE7F5FF),
                      ),
                      child: const Icon(
                        Icons.support_agent_outlined,
                        color: Color(0xFF0B7DD6),
                      ),
                    ),
                    title: Text(
                      l10n.helpSupport,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                  ),
                  ListTile(
                    onTap: () => openSupportEmail(context),
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 15),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFF4E5),
                      ),
                      child: const Icon(
                        Icons.email_outlined,
                        color: Color(0xFFE67E22),
                      ),
                    ),
                    title: Text(
                      l10n.supportEmail,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(color: kNeutralColor),
                    ),
                    subtitle: Text(
                      SupportContact.email,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                  ),
                  const Divider(
                      height: 24, thickness: 1, color: kBorderColorTextField),
                  ListTile(
                    onTap: _deletingAccount ? null : _confirmDeleteAccount,
                    visualDensity: const VisualDensity(vertical: -3),
                    horizontalTitleGap: dense ? 6 : 10,
                    contentPadding: const EdgeInsets.only(bottom: 24),
                    leading: Container(
                      padding: EdgeInsets.all(dense ? 6.0 : 10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFE8E8),
                      ),
                      child: _deletingAccount
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(
                              Icons.delete_forever_outlined,
                              color: Colors.red,
                            ),
                    ),
                    title: Text(
                      l10n.deleteAccount,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      l10n.deleteAccountSubtitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
