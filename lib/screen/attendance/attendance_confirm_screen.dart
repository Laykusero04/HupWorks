import 'package:flutter/material.dart';
import 'package:freelancer/core/guide/guide_anchor.dart';
import 'package:freelancer/core/guide/guide_host.dart';
import 'package:freelancer/core/guide/guide_info_button.dart';
import 'package:freelancer/core/guide/guide_step.dart';
import 'package:freelancer/core/utils/attendance_location.dart';
import 'package:freelancer/core/widgets/loading_widget.dart';
import 'package:freelancer/core/utils/attendance_format.dart';
import 'package:freelancer/core/utils/attendance_mode.dart';
import 'package:freelancer/data/models/attendance_punch_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/services/attendance_service.dart';
import 'package:geolocator/geolocator.dart';

import '../widgets/button_global.dart';
import '../widgets/constant.dart';

class AttendanceConfirmScreen extends StatefulWidget {
  final String token;
  final AttendanceResolveResult resolve;

  const AttendanceConfirmScreen({
    super.key,
    required this.token,
    required this.resolve,
    this.readPosition,
  });

  /// Test seam: where the device position comes from (defaults to GPS).
  final Future<({double latitude, double longitude})> Function()? readPosition;

  @override
  State<AttendanceConfirmScreen> createState() =>
      _AttendanceConfirmScreenState();
}

class _AttendanceConfirmScreenState extends State<AttendanceConfirmScreen>
    with GuideHost<AttendanceConfirmScreen> {
  bool _isSubmitting = false;

  final GlobalKey _guideSummaryKey = GlobalKey();
  final GlobalKey _guideTypeKey = GlobalKey(); // the QR-once hint only
  final GlobalKey _guideLocationKey = GlobalKey();
  final GlobalKey _guideConfirmKey = GlobalKey();

  /// True once the push animation is over (targets at their final place).
  bool _routeSettled = false;

  @override
  String get guideScreenId => 'seller_attendance_confirm';
  @override
  String get guideRole => 'seller';
  @override
  int get guideVersion => 1;

  /// Static data (from `widget.resolve`). Not ready while submitting: the
  /// button is replaced by a spinner and the GPS permission dialog may show.
  @override
  bool get guideDataReady => _routeSettled && !_isSubmitting;
  @override
  String get guideSkipLabel => context.l10n.guideSkip;
  @override
  String get guideNextLabel => context.l10n.guideNext;
  @override
  String get guideDoneLabel => context.l10n.guideDone;

  /// The only punch this screen may send: the one the server suggested.
  /// (The other punch is refused by the server in every state.)
  String get _punchType => _isQrOnceMode
      ? 'in' // QR-once only ever records the check-in
      : (widget.resolve.suggestedAction == 'out' ? 'out' : 'in');

  /// Nothing left to record: QR-once already checked in today, or the shift
  /// is complete. The screen then offers only "Done" (no punch).
  bool get _isDone => _isQrOnceMode
      ? widget.resolve.checkedInToday
      : widget.resolve.shiftComplete;

  /// "Done" has no punch to explain, so it is not highlighted and has no step.
  bool get _confirmIsNoop => _isDone;

  @override
  List<GuideStep> buildGuideSteps(BuildContext context) {
    final l10n = context.l10n;
    return [
      GuideStep(
          key: _guideSummaryKey,
          title: l10n.guideAttConfirmJobTitle,
          description: l10n.guideAttConfirmJobDesc),
      if (_isQrOnceMode)
        GuideStep(
            key: _guideTypeKey,
            title: l10n.guideAttConfirmOnceTitle,
            description: l10n.guideAttConfirmOnceDesc),
      GuideStep(
          key: _guideLocationKey,
          title: l10n.guideAttConfirmLocationTitle,
          description: l10n.guideAttConfirmLocationDesc,
          enableAutoScroll: true),
      if (!_confirmIsNoop)
        GuideStep(
            key: _guideConfirmKey,
            title: l10n.guideAttConfirmButtonTitle,
            description: l10n.guideAttConfirmButtonDesc,
            targetNearBottom: true,
            enableAutoScroll: true),
    ];
  }

  GuideAnchor _anchor(GlobalKey key, String title, String desc,
          {BorderRadius? radius}) =>
      GuideAnchor(
        key: key,
        scope: guideScope,
        title: title,
        description: desc,
        borderRadius: radius,
      );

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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _awaitRouteSettled());
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final site = widget.resolve;
    if (_isDone) return; // never punch on a screen that only offers Done
    if (site.latitude == null || site.longitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceNoSitePin)),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final position =
          await (widget.readPosition ?? readAttendancePosition)();
      final result = await AttendanceService.recordAttendancePunch(
        token: widget.token,
        punchType: _punchType,
        latitude: position.latitude,
        longitude: position.longitude,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.hourReportId != null && result.punchType == 'out'
                ? '${l10n.attendancePunchRecorded(AttendanceFormat.punchLabel(result.punchType, l10n), AttendanceFormat.minutesLabel(result.minutesWorkedToday, l10n))} ${l10n.hoursSentForEmployerReview}'
                : l10n.attendancePunchRecorded(
                    AttendanceFormat.punchLabel(result.punchType, l10n),
                    AttendanceFormat.minutesLabel(
                        result.minutesWorkedToday, l10n),
                  ),
          ),
        ),
      );
      Navigator.of(context).pop(true);
    } on AttendanceGpsException catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      final openSettings = switch (e.block) {
        AttendanceGpsBlock.servicesOff => Geolocator.openLocationSettings,
        AttendanceGpsBlock.deniedForever => Geolocator.openAppSettings,
        _ => null,
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(attendanceGpsMessage(l10n, e.block)),
          action: openSettings == null
              ? null
              : SnackBarAction(
                  label: l10n.settings,
                  onPressed: () {
                    openSettings();
                  },
                ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(attendanceRpcMessage(l10n, e))),
        );
      }
    }
  }

  String _statusText(AppLocalizations l10n, String locale) {
    final r = widget.resolve;
    if (AttendanceMode.normalize(r.attendanceMode) == AttendanceMode.qrOnce) {
      if (r.checkedInToday) return l10n.alreadyCheckedInToday;
      return l10n.readyForDailyCheckIn;
    }
    if (r.shiftComplete) return l10n.attendanceShiftDone;
    if (r.isClockedIn && r.lastPunchedAt != null) {
      return l10n.clockedInAt(
        AttendanceFormat.timeOfDay(r.lastPunchedAt!, locale),
      );
    }
    return l10n.notClockedInToday;
  }

  bool get _isQrOnceMode =>
      AttendanceMode.normalize(widget.resolve.attendanceMode) ==
      AttendanceMode.qrOnce;

  /// The one action (punch or Done), pinned at the bottom so it is visible
  /// at large text sizes on small phones.
  Widget _buildActionBar(AppLocalizations l10n) {
    final primaryIsIn = _punchType == 'in';
    return SafeArea(
      top: false,
      child: Material(
        color: kWhite,
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_isSubmitting)
                const LoadingWidget()
              else if (_isDone)
                ButtonGlobalWithoutIcon(
                  buttontext: l10n.done,
                  buttonDecoration: kButtonDecoration.copyWith(
                    color: kPrimaryFill,
                  ),
                  buttonTextColor: kWhite,
                  onPressed: () => Navigator.of(context).pop(true),
                )
              else
                ButtonGlobalWithoutIcon(
                  guideAnchor: _anchor(
                      _guideConfirmKey,
                      l10n.guideAttConfirmButtonTitle,
                      l10n.guideAttConfirmButtonDesc,
                      radius: BorderRadius.circular(8)),
                  buttontext: _isQrOnceMode
                      ? l10n.checkInForToday
                      : AttendanceFormat.punchLabel(_punchType, l10n),
                  buttonDecoration: kButtonDecoration.copyWith(
                    color:
                        primaryIsIn ? const Color(0xFF2E7D32) : Colors.orange,
                  ),
                  buttonTextColor: kWhite,
                  onPressed: _submit,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final r = widget.resolve;

    return guideBackScope(Scaffold(
      backgroundColor: kDarkWhite,
      appBar: AppBar(
        backgroundColor: kDarkWhite,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNeutralColor),
        title: Text(
          l10n.confirmAttendance,
          style: kTextStyle.copyWith(
            color: kNeutralColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [GuideInfoButton(host: this)],
      ),
      bottomNavigationBar: _buildActionBar(l10n),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GuideAnchor.wrap(
              _anchor(_guideSummaryKey, l10n.guideAttConfirmJobTitle,
                  l10n.guideAttConfirmJobDesc,
                  radius: BorderRadius.circular(12)),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kBorderColorTextField),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.title,
                      style: kTextStyle.copyWith(
                        color: kNeutralColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      r.clientName,
                      style: kTextStyle.copyWith(color: kSubTitleColor),
                    ),
                    if (r.location != null && r.location!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 18, color: kPrimaryColor),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              r.location!,
                              style: kTextStyle.copyWith(color: kSubTitleColor),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: r.isClockedIn
                            ? const Color(0xFFE8F5E9)
                            : kDarkWhite,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _statusText(l10n, locale),
                        style: kTextStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: r.isClockedIn
                              ? const Color(0xFF2E7D32)
                              : kNeutralColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (r.todayPunches.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                l10n.calendarToday,
                style: kTextStyle.copyWith(
                  fontWeight: FontWeight.bold,
                  color: kNeutralColor,
                ),
              ),
              const SizedBox(height: 8),
              ...r.todayPunches.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Icon(
                          p.isClockIn ? Icons.login : Icons.logout,
                          size: 16,
                          color: p.isClockIn
                              ? const Color(0xFF2E7D32)
                              : Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${AttendanceFormat.punchLabel(p.punchType, l10n)} • ${AttendanceFormat.timeOfDay(p.punchedAt, locale)}',
                            style: kTextStyle.copyWith(
                              color: kSubTitleColor,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
            const SizedBox(height: 24),
            if (_isQrOnceMode) ...[
              // One Text is built at a time, so one key serves both.
              GuideAnchor.wrap(
                _anchor(_guideTypeKey, l10n.guideAttConfirmOnceTitle,
                    l10n.guideAttConfirmOnceDesc),
                r.checkedInToday
                    ? Text(
                        l10n.alreadyCheckedInTodayMessage,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, height: 1.35),
                      )
                    : Text(
                        l10n.attendanceQrOnceDailyHint,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, height: 1.35),
                      ),
              ),
            ],
            const SizedBox(height: 24),
            GuideAnchor.wrap(
              _anchor(_guideLocationKey, l10n.guideAttConfirmLocationTitle,
                  l10n.guideAttConfirmLocationDesc),
              Text(
                l10n.attendanceLocationCheckHint,
                style: kTextStyle.copyWith(color: kSubTitleColor, height: 1.35),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
