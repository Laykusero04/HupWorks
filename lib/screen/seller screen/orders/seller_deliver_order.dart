import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:freelancer/core/guide/guide_anchor.dart';
import 'package:freelancer/core/guide/guide_host.dart';
import 'package:freelancer/core/guide/guide_info_button.dart';
import 'package:freelancer/core/guide/guide_step.dart';
import 'package:freelancer/core/utils/contract_text.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/button_global.dart';
import 'package:freelancer/services/seller_orders_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../widgets/constant.dart';

class SellerDeliverOrder extends StatefulWidget {
  final String orderId;

  const SellerDeliverOrder({Key? key, required this.orderId}) : super(key: key);

  @override
  State<SellerDeliverOrder> createState() => _SellerDeliverOrderState();
}

class _SellerDeliverOrderState extends State<SellerDeliverOrder>
    with GuideHost<SellerDeliverOrder> {
  // Guide targets (long-lived, one widget each).
  final GlobalKey _guideAttachKey = GlobalKey();
  final GlobalKey _guideMessageKey = GlobalKey();
  final GlobalKey _guideSendKey = GlobalKey();

  @override
  String get guideScreenId => 'seller_deliver_work';
  @override
  String get guideRole => 'seller';
  @override
  int get guideVersion => 1;

  /// Static form: ready once the push animation is over.
  @override
  bool get guideDataReady => _routeSettled && !_isSubmitting;
  @override
  String get guideSkipLabel => context.l10n.guideSkip;
  @override
  String get guideNextLabel => context.l10n.guideNext;
  @override
  String get guideDoneLabel => context.l10n.guideDone;

  /// True once the push animation finished: targets are at their final place.
  bool _routeSettled = false;

  void _awaitRouteSettled() {
    if (!mounted) return;
    final anim = ModalRoute.of(context)?.animation;
    if (anim == null || anim.isCompleted) {
      _settleRoute();
      return;
    }
    void listener(AnimationStatus st) {
      if (st == AnimationStatus.completed) {
        anim.removeStatusListener(listener);
        _settleRoute();
      }
    }

    anim.addStatusListener(listener);
  }

  void _settleRoute() {
    if (!mounted) return;
    setState(() => _routeSettled = true);
    scheduleGuide();
  }

  GuideAnchor _anchor(GlobalKey key, String title, String desc) => GuideAnchor(
        key: key,
        scope: guideScope,
        title: title,
        description: desc,
      );

  @override
  List<GuideStep> buildGuideSteps(BuildContext context) {
    final l10n = context.l10n;
    return [
      GuideStep(
          key: _guideAttachKey,
          title: l10n.guideDeliverAttachTitle,
          description: l10n.guideDeliverAttachDesc),
      GuideStep(
          key: _guideMessageKey,
          title: l10n.guideDeliverMessageTitle,
          description: l10n.guideDeliverMessageDesc,
          enableAutoScroll: true),
      GuideStep(
          key: _guideSendKey,
          title: l10n.guideDeliverSendTitle,
          description: l10n.guideDeliverSendDesc,
          targetNearBottom: true),
    ];
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _awaitRouteSettled());
  }

  static const _maxAttachmentBytes = 1024 * 1024 * 1024; // 1 GB

  final _messageController = TextEditingController();
  final _imagePicker = ImagePicker();
  File? _attachment;
  bool _isSubmitting = false;
  bool _didSubmit = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  bool get _hasDraft =>
      !_didSubmit &&
      (_messageController.text.trim().isNotEmpty || _attachment != null);

  String _fileName(String path) => path.replaceAll('\\', '/').split('/').last;

  Future<void> _setAttachment(File file) async {
    final l10n = context.l10n;
    final size = await file.length();
    if (!mounted) return;
    if (size > _maxAttachmentBytes) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attachmentTooLarge)),
      );
      return;
    }
    setState(() => _attachment = file);
  }

  Future<void> _pickFromGallery() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (picked == null) return;
    await _setAttachment(File(picked.path));
  }

  Future<void> _pickFromCamera() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (picked == null) return;
    await _setAttachment(File(picked.path));
  }

  Future<void> _pickAnyFile() async {
    final result = await FilePicker.pickFiles(type: FileType.any);
    final path = result?.files.single.path;
    if (path == null || path.isEmpty) return;
    await _setAttachment(File(path));
  }

  Future<void> _showAttachOptions() async {
    if (_isSubmitting) return;
    final l10n = context.l10n;
    final choice = await showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(l10n.photoGallery),
                onTap: () => Navigator.pop(ctx, 'gallery'),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(l10n.takePhoto),
                onTap: () => Navigator.pop(ctx, 'camera'),
              ),
              ListTile(
                leading: const Icon(Icons.insert_drive_file_outlined),
                title: Text(l10n.chooseFile),
                onTap: () => Navigator.pop(ctx, 'file'),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted || choice == null) return;
    if (choice == 'gallery') {
      await _pickFromGallery();
    } else if (choice == 'camera') {
      await _pickFromCamera();
    } else if (choice == 'file') {
      await _pickAnyFile();
    }
  }

  Future<bool> _confirmLeaveIfNeeded() async {
    if (!_hasDraft) return true;
    final l10n = context.l10n;
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.leaveDeliveryDraftTitle),
        content: Text(l10n.leaveDeliveryDraftMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.keepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.leaveAnyway),
          ),
        ],
      ),
    );
    return leave == true;
  }

  Future<void> _handleSend() async {
    final l10n = context.l10n;
    // The database needs a non-empty message, so an empty note sends a short
    // default that the other side sees in their own language.
    final typed = _messageController.text.trim();
    final message = typed.isEmpty ? kDeliveryDefaultMessage : typed;

    setState(() => _isSubmitting = true);

    try {
      await SellerOrdersService.deliverOrder(
        orderId: widget.orderId,
        message: message,
        attachment: _attachment,
      );

      if (mounted) {
        _didSubmit = true;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.orderDeliveredSuccess)),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorWithDetail('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (_isSubmitting) return;
        // Back while the guide runs closes the guide (guideBackScope), not the screen.
        if (guideRunning.value) return;
        final navigator = Navigator.of(context);
        final leave = await _confirmLeaveIfNeeded();
        if (leave && mounted) navigator.pop();
      },
      child: guideBackScope(Scaffold(
        backgroundColor: kDarkWhite,
        appBar: AppBar(
          backgroundColor: kDarkWhite,
          elevation: 0,
          iconTheme: const IconThemeData(color: kNeutralColor),
          title: Text(
            l10n.deliverOrderTitle,
            style: kTextStyle.copyWith(
              color: kNeutralColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [GuideInfoButton(host: this)],
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(color: kWhite),
          child: ButtonGlobalWithoutIcon(
            guideAnchor: _anchor(_guideSendKey, l10n.guideDeliverSendTitle,
                l10n.guideDeliverSendDesc),
            buttontext: _isSubmitting ? l10n.sending : l10n.send,
            buttonDecoration: kButtonDecoration.copyWith(
              color: _isSubmitting ? kLightNeutralColor : kPrimaryFill,
              borderRadius: BorderRadius.circular(30.0),
            ),
            onPressed: _isSubmitting ? null : _handleSend,
            buttonTextColor: kWhite,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Container(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0),
            width: context.width(),
            decoration: const BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.0),
                topRight: Radius.circular(30.0),
              ),
            ),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20.0),
                  GuideAnchor.wrap(
                      _anchor(_guideAttachKey, l10n.guideDeliverAttachTitle,
                          l10n.guideDeliverAttachDesc),
                      GestureDetector(
                        onTap: _showAttachOptions,
                        child: TextFormField(
                          enabled: false,
                          decoration: kInputDecoration.copyWith(
                            labelText: l10n.uploadFileOrImage,
                            labelStyle:
                                kTextStyle.copyWith(color: kNeutralColor),
                            hintText: _attachment != null
                                ? _fileName(_attachment!.path)
                                : l10n.tapToAttachFile,
                            hintStyle: kTextStyle.copyWith(
                              color: _attachment != null
                                  ? kNeutralColor
                                  : kSubTitleColor,
                            ),
                            border: const OutlineInputBorder(),
                            suffixIcon: const Icon(
                              FeatherIcons.upload,
                              color: kLightNeutralColor,
                            ),
                          ),
                        ),
                      )),
                  if (_attachment != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: kPrimaryColor,
                            size: 16,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              _fileName(_attachment!.path),
                              style: kTextStyle.copyWith(color: kPrimaryText),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          GestureDetector(
                            onTap: _isSubmitting
                                ? null
                                : () => setState(() => _attachment = null),
                            child: const Icon(
                              Icons.close,
                              color: Colors.red,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 5.0),
                  Text(
                    l10n.maxSize1Gb,
                    style: kTextStyle.copyWith(color: kLightNeutralColor),
                  ),
                  const SizedBox(height: 20.0),
                  GuideAnchor.wrap(
                      _anchor(_guideMessageKey, l10n.guideDeliverMessageTitle,
                          l10n.guideDeliverMessageDesc),
                      TextFormField(
                        controller: _messageController,
                        enabled: !_isSubmitting,
                        keyboardType: TextInputType.multiline,
                        cursorColor: kNeutralColor,
                        maxLines: 4,
                        onChanged: (_) => setState(() {}),
                        decoration: kInputDecoration.copyWith(
                          labelText: l10n.deliveryNoteOptional,
                          labelStyle: kTextStyle.copyWith(color: kNeutralColor),
                          hintText: l10n.deliveryNoteHint,
                          hintStyle: kTextStyle.copyWith(color: kSubTitleColor),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(),
                        ),
                      )),
                  const SizedBox(height: 20.0),
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
}
