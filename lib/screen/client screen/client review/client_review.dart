import 'package:flutter/material.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/button_global.dart';
import 'package:freelancer/screen/widgets/interactive_star_rating.dart';
import 'package:freelancer/services/orders_service.dart';

import '../../widgets/constant.dart';

/// "Job marked complete" confirmation shown while the review screen opens.
/// Floating with a bottom margin that clears the review screen's pinned
/// "Publish review" bar, so it stays noticeable without covering the button.
SnackBar completionThanksSnackBar(String text) => SnackBar(
      content: Text(text),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      duration: const Duration(seconds: 3),
    );

class ClientOrderReview extends StatefulWidget {
  final String orderId;
  final String sellerId;

  /// Optional; set for service-based orders.
  final String? serviceId;

  /// Optional; set for job-offer orders.
  final String? jobOfferId;

  /// Shown in the header; falls back to a generic label if null.
  final String? sellerName;

  /// Optional profile photo URL from `profiles.profile_image_url`.
  final String? sellerProfileImageUrl;

  const ClientOrderReview({
    Key? key,
    required this.orderId,
    required this.sellerId,
    this.serviceId,
    this.jobOfferId,
    this.sellerName,
    this.sellerProfileImageUrl,
  }) : super(key: key);

  @override
  State<ClientOrderReview> createState() => _ClientOrderReviewState();
}

class _ClientOrderReviewState extends State<ClientOrderReview> {
  final TextEditingController _feedbackController = TextEditingController();

  int _stars = 0;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  /// Shows the thank-you as a snackbar on the root messenger (it stays
  /// visible on the screen underneath) and closes the review screen.
  void _showSuccessThenExit() {
    final messenger = ScaffoldMessenger.of(context);
    final text = context.l10n.reviewPublishedSnack;
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(text)));
    Navigator.of(context).maybePop();
  }

  String _displaySellerName(AppLocalizations l10n) {
    final n = widget.sellerName?.trim();
    if (n != null && n.isNotEmpty) return n;
    return l10n.freelancerDefault;
  }

  ImageProvider _sellerAvatar() {
    final url = widget.sellerProfileImageUrl?.trim();
    if (url != null && url.isNotEmpty) {
      return NetworkImage(url);
    }
    return const AssetImage('images/profilepic2.png');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: kDarkWhite,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: kDarkWhite,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNeutralColor),
        title: Text(
          l10n.writeReview,
          style: kTextStyle.copyWith(
              color: kNeutralColor, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed:
                _isSubmitting ? null : () => Navigator.of(context).maybePop(),
            child: Text(
              l10n.reviewSkip,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Material(
          color: kWhite,
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: ButtonGlobalWithoutIcon(
              buttontext: _isSubmitting ? l10n.publishing : l10n.publishReview,
              buttonDecoration: kButtonDecoration.copyWith(
                color: _isSubmitting ? kLightNeutralColor : kPrimaryFill,
                borderRadius: BorderRadius.circular(30.0),
              ),
              onPressed: _isSubmitting
                  ? null
                  : () async {
                      if (_stars <= 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text(context.l10n.pleaseChooseStarRating)),
                        );
                        return;
                      }
                      setState(() => _isSubmitting = true);
                      try {
                        await OrdersService.submitClientOrderReview(
                          orderId: widget.orderId,
                          sellerId: widget.sellerId,
                          rating: _stars,
                          comment: _feedbackController.text,
                          serviceId: widget.serviceId,
                          jobOfferId: widget.jobOfferId,
                        );
                        if (!context.mounted) return;
                        _showSuccessThenExit();
                      } catch (e) {
                        if (!context.mounted) return;
                        final s = e.toString();
                        final duplicate = s.contains('23505') ||
                            s.contains('reviews_order_reviewer_unique');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              duplicate
                                  ? l10n.reviewAlreadySubmitted
                                  : l10n.couldNotPublishReview('$e'),
                            ),
                          ),
                        );
                      } finally {
                        if (mounted) setState(() => _isSubmitting = false);
                      }
                    },
              buttonTextColor: kWhite,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.reviewYourExperience,
                      style: kTextStyle.copyWith(
                        color: kNeutralColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.rateOverallExperience,
                      style: kTextStyle.copyWith(
                        color: kSubTitleColor,
                        height: 1.4,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: kDarkWhite,
                            backgroundImage: _sellerAvatar(),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _displaySellerName(l10n),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: kTextStyle.copyWith(
                              color: kNeutralColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.freelancerForContract,
                            textAlign: TextAlign.center,
                            style: kTextStyle.copyWith(
                              color: kSubTitleColor,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      l10n.selectRating,
                      style: kTextStyle.copyWith(
                        color: kNeutralColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    InteractiveStarRating(
                      value: _stars,
                      onChanged: (s) => setState(() => _stars = s),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _feedbackController,
                      keyboardType: TextInputType.multiline,
                      cursorColor: kNeutralColor,
                      minLines: 4,
                      maxLines: 8,
                      decoration: kInputDecoration.copyWith(
                        alignLabelWithHint: true,
                        labelText: l10n.yourFeedback,
                        labelStyle: kTextStyle.copyWith(color: kNeutralColor),
                        hintText: l10n.feedbackHint,
                        hintStyle:
                            kTextStyle.copyWith(color: kLightNeutralColor),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
