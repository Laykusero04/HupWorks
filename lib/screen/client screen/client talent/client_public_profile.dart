import 'package:flutter/material.dart';
import 'package:freelancer/core/widgets/rubik_refresh_indicator.dart';
import 'package:freelancer/core/utils/app_date_format.dart';
import 'package:freelancer/core/utils/profile_image.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/seller%20screen/report/seller_report.dart';
import 'package:freelancer/screen/widgets/verification_status_badge.dart';
import 'package:freelancer/services/employer_verification_service.dart';
import 'package:freelancer/services/profile_service.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../widgets/constant.dart';
import '../../widgets/profile_photo_viewer.dart';
import '../../widgets/profile_detail_theme.dart';
import '../../widgets/profile_rating_summary.dart';
import '../../widgets/profile_skeleton.dart';

/// Seller-facing view of a client's public profile (find jobs).
class ClientPublicProfile extends StatefulWidget {
  const ClientPublicProfile({
    super.key,
    required this.clientId,
    this.initialName,
  });

  final String clientId;
  final String? initialName;

  @override
  State<ClientPublicProfile> createState() => _ClientPublicProfileState();
}

class _ClientPublicProfileState extends State<ClientPublicProfile> {
  Map<String, dynamic>? _profile;
  List<Map<String, dynamic>> _reviews = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final results = await Future.wait([
        ProfileService.getPublicClientProfile(widget.clientId),
        ProfileService.getReviewsReceived(widget.clientId),
      ]);
      if (!mounted) return;
      setState(() {
        _profile = results[0] as Map<String, dynamic>?;
        _reviews = List<Map<String, dynamic>>.from(
          results[1] as List<dynamic>? ?? const [],
        );
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.couldNotLoadProfile('$e'))),
        );
      }
    }
  }

  static String _formatMemberSince(String? iso, [String? locale]) {
    if (iso == null || iso.isEmpty) return '—';
    final d = DateTime.tryParse(iso);
    if (d == null) return '—';
    return AppDateFormat.mmmDY(d, locale);
  }

  static String _formatReviewDate(String? iso, [String? locale]) =>
      AppDateFormat.tryMmmDY(iso, locale) ?? '';

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: ProfileDetailsSkeleton(extraSection: true),
      );
    }

    if (_profile == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(
            context.l10n.clientNotFound,
            style: kTextStyle.copyWith(color: kSubTitleColor),
          ),
        ),
      );
    }

    final name = _profile!['name'] as String? ??
        widget.initialName ??
        context.l10n.roleClient;
    final bio = (_profile!['bio'] as String?)?.trim();
    final city = (_profile!['city'] as String?)?.trim() ?? '';
    final country = (_profile!['country'] as String?)?.trim() ?? '';
    final profileImageUrl =
        ProfileImage.normalize(_profile!['profile_image_url'] as String?);
    final jobCount = (_profile!['job_posts_count'] as num?)?.toInt() ?? 0;
    final memberSince = _formatMemberSince(
      _profile!['created_at'] as String?,
      AppDateFormat.localeOf(context),
    );
    final reviewStats = ProfileService.resolveReviewDisplay(
      profile: _profile,
      reviews: _reviews,
    );
    final rating = reviewStats.rating;
    final reviewCount = reviewStats.count;
    final avgLabel = reviewCount > 0 ? rating.toStringAsFixed(1) : '—';
    final locationParts = [city, country].where((s) => s.isNotEmpty).toList();
    final locationStr = locationParts.join(', ');
    final companyName = (_profile!['company_name'] as String?)?.trim();
    final verificationStatus =
        EmployerVerificationService.statusFromProfile(_profile);
    final isVerified = verificationStatus == 'verified';

    return Scaffold(
      backgroundColor: kDarkWhite,
      appBar: AppBar(
        backgroundColor: kDarkWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNeutralColor),
        title: Text(
          context.l10n.clientProfile,
          style: kTextStyle.copyWith(
            color: kPrimaryText,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: context.l10n.report,
            onPressed: () {
              SellerReport(
                reportedUserId: widget.clientId,
                reportedUserName: name,
              ).launch(context);
            },
            icon: const Icon(Icons.flag_outlined, color: kNeutralColor),
          ),
        ],
      ),
      body: RubikRefreshIndicator(
        onRefresh: _load,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Center(
                child: GestureDetector(
                  onTap: () => showProfilePhoto(
                    context,
                    imageUrl: profileImageUrl,
                  ),
                  child: Container(
                    height: 168,
                    width: 168,
                    decoration: ProfileDetailTheme.avatarDecoration(
                      ProfileImage.provider(profileImageUrl),
                      accent: kPrimaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  name,
                  textAlign: TextAlign.center,
                  style: kTextStyle.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: kNeutralColor,
                  ),
                ),
              ),
              if (companyName != null && companyName.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  companyName,
                  textAlign: TextAlign.center,
                  style: kTextStyle.copyWith(color: kSubTitleColor),
                ),
              ],
              const SizedBox(height: 8),
              Center(
                child: VerificationStatusBadge(
                  status: verificationStatus,
                  score: EmployerVerificationService.scoreFromProfile(_profile),
                  compact: true,
                  showScore: false,
                ),
              ),
              if (isVerified) ...[
                const SizedBox(height: 6),
                Center(
                  child: Text(
                    context.l10n.verifiedEmployer,
                    style: kTextStyle.copyWith(
                      color: const Color(0xFF0B7A3B),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
              if (locationStr.isNotEmpty) ...[
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: kPrimaryColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      locationStr,
                      style: kTextStyle.copyWith(color: kLightNeutralColor),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 10),
              Center(
                child: ProfileRatingSummary(
                  rating: rating,
                  reviewCount: reviewCount,
                  accentColor: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration:
                      ProfileDetailTheme.statsPanel(accent: kPrimaryColor),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _stat('$jobCount', context.l10n.jobsPosted),
                      _divider(),
                      _stat(memberSince, context.l10n.memberSince),
                      _divider(),
                      _stat(avgLabel, context.l10n.avgRating),
                    ],
                  ),
                ),
              ),
              if (bio != null && bio.isNotEmpty) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration:
                        ProfileDetailTheme.cardOnPage(accent: kPrimaryColor),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.about,
                          style: kTextStyle.copyWith(
                            color: kPrimaryText,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          bio,
                          style: kTextStyle.copyWith(
                            color: kSubTitleColor,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              ProfileDetailTheme.sectionDivider(
                gradientStart: kPrimaryColor,
                gradientEnd: kSecondaryColor,
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.l10n.reviews,
                        style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        reviewCount == 0
                            ? context.l10n.noReviewsYet
                            : context.l10n.countTotal(reviewCount),
                        textAlign: TextAlign.end,
                        style: kTextStyle.copyWith(
                            color: kLightNeutralColor, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              if (_reviews.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'No reviews for this client yet.',
                    style: kTextStyle.copyWith(color: kSubTitleColor),
                  ),
                )
              else
                ..._reviews.map((r) {
                  final reviewer = r['reviewer'];
                  final reviewerName = reviewer is Map
                      ? (reviewer['name'] as String?) ?? 'User'
                      : 'User';
                  final stars = ProfileService.ratingAsStars(r['rating']);
                  final comment = (r['comment'] as String?)?.trim();
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: ProfileDetailTheme.cardOnPage(
                        accent: kPrimaryColor,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  reviewerName,
                                  style: kTextStyle.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Row(
                                children: List.generate(
                                  5,
                                  (i) => Icon(
                                    i < stars
                                        ? Icons.star_rounded
                                        : Icons.star_outline_rounded,
                                    size: 16,
                                    color: ratingBarColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (comment != null && comment.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              comment,
                              style: kTextStyle.copyWith(
                                color: kSubTitleColor,
                                fontSize: 13,
                                height: 1.35,
                              ),
                            ),
                          ],
                          const SizedBox(height: 4),
                          Text(
                            _formatReviewDate(
                              r['created_at'] as String?,
                              AppDateFormat.localeOf(context),
                            ),
                            style: kTextStyle.copyWith(
                              color: kLightNeutralColor,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: kTextStyle.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: kNeutralColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: kTextStyle.copyWith(color: kSubTitleColor, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 36,
        color: kBorderColorTextField,
      );
}
