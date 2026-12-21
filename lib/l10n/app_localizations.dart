import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('nl')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'HupWorks'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageBengali.
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get languageBengali;

  /// No description provided for @languageDutch.
  ///
  /// In en, this message translates to:
  /// **'Dutch'**
  String get languageDutch;

  /// No description provided for @languageChanged.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get languageChanged;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get notSpecified;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @inviteFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get inviteFriends;

  /// No description provided for @inviteBody.
  ///
  /// In en, this message translates to:
  /// **'Share your personal invite code so friends can join HupWorks. Referral rewards are not available yet.'**
  String get inviteBody;

  /// No description provided for @inviteCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite code copied'**
  String get inviteCodeCopied;

  /// No description provided for @inviteSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to get your invite code.'**
  String get inviteSignInRequired;

  /// No description provided for @shareInvite.
  ///
  /// In en, this message translates to:
  /// **'Share invite'**
  String get shareInvite;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted. Thank you.'**
  String get reportSubmitted;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search services or freelancers'**
  String get searchHint;

  /// No description provided for @popularServices.
  ///
  /// In en, this message translates to:
  /// **'Popular services'**
  String get popularServices;

  /// No description provided for @topFreelancers.
  ///
  /// In en, this message translates to:
  /// **'Top freelancers'**
  String get topFreelancers;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @freelancers.
  ///
  /// In en, this message translates to:
  /// **'Freelancers'**
  String get freelancers;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No services or freelancers match \"{query}\"'**
  String noSearchResults(String query);

  /// No description provided for @noPopularResults.
  ///
  /// In en, this message translates to:
  /// **'No popular results yet'**
  String get noPopularResults;

  /// No description provided for @couldNotLoadResults.
  ///
  /// In en, this message translates to:
  /// **'Could not load results'**
  String get couldNotLoadResults;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @logOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutConfirmTitle;

  /// No description provided for @logOutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to sign in again to use your account.'**
  String get logOutConfirmBody;

  /// No description provided for @sellerReport.
  ///
  /// In en, this message translates to:
  /// **'Freelancer report'**
  String get sellerReport;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get favorite;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdated;

  /// No description provided for @pleaseEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseEnterName;

  /// No description provided for @createProfile.
  ///
  /// In en, this message translates to:
  /// **'Create Profile'**
  String get createProfile;

  /// No description provided for @completeYourProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get completeYourProfileTitle;

  /// No description provided for @completeYourProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Add a photo and contact details so freelancers trust your jobs.'**
  String get completeYourProfileBody;

  /// No description provided for @completeProfileAction.
  ///
  /// In en, this message translates to:
  /// **'Complete profile'**
  String get completeProfileAction;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @setupProfile.
  ///
  /// In en, this message translates to:
  /// **'Setup Profile'**
  String get setupProfile;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfile;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorWithDetail.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorWithDetail(String message);

  /// No description provided for @errorLoading.
  ///
  /// In en, this message translates to:
  /// **'Could not load data'**
  String get errorLoading;

  /// No description provided for @couldNotOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Could not open chat'**
  String get couldNotOpenChat;

  /// No description provided for @pleaseFillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields'**
  String get pleaseFillAllFields;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @pushNotificationsPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission was denied. Enable it in system settings to receive alerts.'**
  String get pushNotificationsPermissionDenied;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @contracts.
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get contracts;

  /// No description provided for @findJobs.
  ///
  /// In en, this message translates to:
  /// **'Find Jobs'**
  String get findJobs;

  /// No description provided for @myJobs.
  ///
  /// In en, this message translates to:
  /// **'My Jobs'**
  String get myJobs;

  /// No description provided for @talent.
  ///
  /// In en, this message translates to:
  /// **'Talent'**
  String get talent;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @readAll.
  ///
  /// In en, this message translates to:
  /// **'Read All'**
  String get readAll;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// No description provided for @orderStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get orderStatusActive;

  /// No description provided for @orderStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get orderStatusPending;

  /// No description provided for @orderStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get orderStatusCompleted;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @orderStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get orderStatusDelivered;

  /// No description provided for @orderStatusCancellationPending.
  ///
  /// In en, this message translates to:
  /// **'Cancellation pending'**
  String get orderStatusCancellationPending;

  /// No description provided for @reportReasonNonOriginal.
  ///
  /// In en, this message translates to:
  /// **'Non original content'**
  String get reportReasonNonOriginal;

  /// No description provided for @reportReasonTrademark.
  ///
  /// In en, this message translates to:
  /// **'Trademark Violations'**
  String get reportReasonTrademark;

  /// No description provided for @reportReasonCopyright.
  ///
  /// In en, this message translates to:
  /// **'Copyright Violations'**
  String get reportReasonCopyright;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other reasons'**
  String get reportReasonOther;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment or inappropriate behavior'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonFakeJob.
  ///
  /// In en, this message translates to:
  /// **'Fake or misleading job'**
  String get reportReasonFakeJob;

  /// No description provided for @reportReasonNoShow.
  ///
  /// In en, this message translates to:
  /// **'No-show or incomplete work'**
  String get reportReasonNoShow;

  /// No description provided for @reportReasonPaymentDispute.
  ///
  /// In en, this message translates to:
  /// **'Payment or contract dispute'**
  String get reportReasonPaymentDispute;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or scam'**
  String get reportReasonSpam;

  /// No description provided for @reportDetailsTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please describe the issue (at least 10 characters).'**
  String get reportDetailsTooShort;

  /// No description provided for @reportDetailsHelp.
  ///
  /// In en, this message translates to:
  /// **'Include what happened, when, and any messages or job details that help us review.'**
  String get reportDetailsHelp;

  /// No description provided for @reportOpenFromContextHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: open Report from a chat, job, or contract to link the other person automatically.'**
  String get reportOpenFromContextHint;

  /// No description provided for @reportReportingUser.
  ///
  /// In en, this message translates to:
  /// **'Reporting: {name}'**
  String reportReportingUser(String name);

  /// No description provided for @reportReportingJob.
  ///
  /// In en, this message translates to:
  /// **'Job: {title}'**
  String reportReportingJob(String title);

  /// No description provided for @reportReportingContract.
  ///
  /// In en, this message translates to:
  /// **'Linked to this contract'**
  String get reportReportingContract;

  /// No description provided for @cancelReasonScheduleConflict.
  ///
  /// In en, this message translates to:
  /// **'Schedule conflict'**
  String get cancelReasonScheduleConflict;

  /// No description provided for @cancelReasonScopeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Scope does not match agreement'**
  String get cancelReasonScopeMismatch;

  /// No description provided for @cancelReasonSiteOrSafety.
  ///
  /// In en, this message translates to:
  /// **'Site or safety concern'**
  String get cancelReasonSiteOrSafety;

  /// No description provided for @cancelReasonPersonalEmergency.
  ///
  /// In en, this message translates to:
  /// **'Personal emergency'**
  String get cancelReasonPersonalEmergency;

  /// No description provided for @cancelReasonClientIssue.
  ///
  /// In en, this message translates to:
  /// **'Issue with client / communication'**
  String get cancelReasonClientIssue;

  /// No description provided for @cancelReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get cancelReasonOther;

  /// No description provided for @attendanceModeQrInOut.
  ///
  /// In en, this message translates to:
  /// **'QR clock in & out'**
  String get attendanceModeQrInOut;

  /// No description provided for @attendanceModeQrOnce.
  ///
  /// In en, this message translates to:
  /// **'QR check-in (once per shift)'**
  String get attendanceModeQrOnce;

  /// No description provided for @attendanceModeSelfReport.
  ///
  /// In en, this message translates to:
  /// **'Self-report in app'**
  String get attendanceModeSelfReport;

  /// No description provided for @attendanceModeDisabled.
  ///
  /// In en, this message translates to:
  /// **'Attendance off'**
  String get attendanceModeDisabled;

  /// No description provided for @attendanceClientHintQrInOut.
  ///
  /// In en, this message translates to:
  /// **'Post one QR at the pinned site for all hired freelancers. Each freelancer clocks in once and out once per shift within 200 meters of that pin.'**
  String get attendanceClientHintQrInOut;

  /// No description provided for @attendanceClientHintQrOnce.
  ///
  /// In en, this message translates to:
  /// **'Post one QR at the pinned site for all hired freelancers. Each freelancer scans once per shift to check in within 200 meters of that pin.'**
  String get attendanceClientHintQrOnce;

  /// No description provided for @attendanceClientHintSelfReport.
  ///
  /// In en, this message translates to:
  /// **'Freelancers clock in and out in the app — no QR needed.'**
  String get attendanceClientHintSelfReport;

  /// No description provided for @attendanceClientHintDisabled.
  ///
  /// In en, this message translates to:
  /// **'Attendance tracking is turned off for this job.'**
  String get attendanceClientHintDisabled;

  /// No description provided for @attendanceFreelancerHintQrInOut.
  ///
  /// In en, this message translates to:
  /// **'Scan the site QR to clock in and clock out once per shift. You must be within 200 meters of the job site.'**
  String get attendanceFreelancerHintQrInOut;

  /// No description provided for @attendanceFreelancerHintQrOnce.
  ///
  /// In en, this message translates to:
  /// **'Scan the site QR once per shift when you arrive. You must be within 200 meters of the job site.'**
  String get attendanceFreelancerHintQrOnce;

  /// No description provided for @attendanceFreelancerHintSelfReport.
  ///
  /// In en, this message translates to:
  /// **'Tap clock in when you start and clock out when you leave.'**
  String get attendanceFreelancerHintSelfReport;

  /// No description provided for @attendanceFreelancerHintDisabled.
  ///
  /// In en, this message translates to:
  /// **'Your client has not enabled attendance for this job.'**
  String get attendanceFreelancerHintDisabled;

  /// No description provided for @attendanceOnboardingQrInOut.
  ///
  /// In en, this message translates to:
  /// **'Open Attendance in HupWorks and scan the QR code at the job site to clock in when you arrive and clock out when you leave. The app checks that you are within 200 meters of the site pin.'**
  String get attendanceOnboardingQrInOut;

  /// No description provided for @attendanceOnboardingQrOnce.
  ///
  /// In en, this message translates to:
  /// **'When you arrive, open Attendance in HupWorks and scan the QR code posted on site. You only need to check in once per shift. The app checks that you are within 200 meters of the site pin.'**
  String get attendanceOnboardingQrOnce;

  /// No description provided for @attendanceOnboardingSelfReport.
  ///
  /// In en, this message translates to:
  /// **'Open Attendance in HupWorks on this contract and tap Clock in when you start and Clock out when you leave. No QR scan is required.'**
  String get attendanceOnboardingSelfReport;

  /// No description provided for @attendanceOnboardingDisabled.
  ///
  /// In en, this message translates to:
  /// **'Attendance is not tracked in the app for this job. Follow your supervisor\'s instructions on site.'**
  String get attendanceOnboardingDisabled;

  /// No description provided for @attendanceTracking.
  ///
  /// In en, this message translates to:
  /// **'Attendance tracking'**
  String get attendanceTracking;

  /// No description provided for @attendanceTrackingHint.
  ///
  /// In en, this message translates to:
  /// **'How freelancers record time on site.'**
  String get attendanceTrackingHint;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @aboutHupWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'About HupWorks'**
  String get aboutHupWorksTitle;

  /// No description provided for @aboutHupWorksBody.
  ///
  /// In en, this message translates to:
  /// **'HupWorks is a marketplace that connects clients with freelancers and local workers for jobs and services. We help people post work, hire talent, track attendance on-site, and manage orders from start to finish.\n\nOur goal is to make hiring and getting hired simpler, clearer, and more reliable—whether you need skilled help for a project or want to grow your freelance business.'**
  String get aboutHupWorksBody;

  /// No description provided for @aboutOwnershipTitle.
  ///
  /// In en, this message translates to:
  /// **'Become a shareholder of the platform'**
  String get aboutOwnershipTitle;

  /// No description provided for @aboutOwnershipBody.
  ///
  /// In en, this message translates to:
  /// **'We are building toward a model where strong performance and charity contributions help shape your standing — and, over time, a share in the platform story.\n\nThis is a roadmap vision for now: no live equity or transferable shares yet. Details on scoring, charity actions, and dashboards will follow in a later release.'**
  String get aboutOwnershipBody;

  /// No description provided for @privacySectionCollectTitle.
  ///
  /// In en, this message translates to:
  /// **'Information We Collect'**
  String get privacySectionCollectTitle;

  /// No description provided for @privacySectionCollectBody.
  ///
  /// In en, this message translates to:
  /// **'We collect account details you provide (such as name, email, phone, and profile information), content you post (jobs, messages, reviews), and technical data needed to operate the app (device and usage information). Payment-related data is processed by our payment providers when those features are enabled.'**
  String get privacySectionCollectBody;

  /// No description provided for @privacySectionUseTitle.
  ///
  /// In en, this message translates to:
  /// **'How We Use Information'**
  String get privacySectionUseTitle;

  /// No description provided for @privacySectionUseBody.
  ///
  /// In en, this message translates to:
  /// **'We use your information to create and manage your account, show relevant jobs and profiles, enable messaging and order workflows, improve safety and reliability, and communicate important service updates. We do not sell your personal information.'**
  String get privacySectionUseBody;

  /// No description provided for @privacySectionShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Sharing of Information'**
  String get privacySectionShareTitle;

  /// No description provided for @privacySectionShareBody.
  ///
  /// In en, this message translates to:
  /// **'We share information with other users only as needed for the marketplace (for example, your public profile and messages you send). We may share data with service providers who help us run HupWorks, or when required by law, to protect rights and safety, or to investigate fraud or abuse.'**
  String get privacySectionShareBody;

  /// No description provided for @privacySectionChoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Choices'**
  String get privacySectionChoicesTitle;

  /// No description provided for @privacySectionChoicesBody.
  ///
  /// In en, this message translates to:
  /// **'You can update profile details in the app and permanently delete your account from Settings. Depending on your location, you may have additional rights to access, correct, or delete personal data.'**
  String get privacySectionChoicesBody;

  /// No description provided for @privacySectionContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacySectionContactTitle;

  /// No description provided for @privacySectionContactBody.
  ///
  /// In en, this message translates to:
  /// **'If you have questions about this policy or your data, email us at support@hup-works.nl or use Help & Support in the app.'**
  String get privacySectionContactBody;

  /// No description provided for @appOnboardSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get appOnboardSkip;

  /// No description provided for @appOnboardNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get appOnboardNext;

  /// No description provided for @appOnboardGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get appOnboardGetStarted;

  /// No description provided for @appOnboardLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get appOnboardLanguageTitle;

  /// No description provided for @appOnboardLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll show the app in the language you pick. You can change it later in Settings.'**
  String get appOnboardLanguageSubtitle;

  /// No description provided for @appOnboardPage1Title.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get appOnboardPage1Title;

  /// No description provided for @appOnboardPage1Body.
  ///
  /// In en, this message translates to:
  /// **'Sign up as an Employer or Freelancer.'**
  String get appOnboardPage1Body;

  /// No description provided for @appOnboardPage2Title.
  ///
  /// In en, this message translates to:
  /// **'Post or search'**
  String get appOnboardPage2Title;

  /// No description provided for @appOnboardPage2Body.
  ///
  /// In en, this message translates to:
  /// **'Post a job, or browse and apply for a shift.'**
  String get appOnboardPage2Body;

  /// No description provided for @appOnboardPage3Title.
  ///
  /// In en, this message translates to:
  /// **'Chat and align'**
  String get appOnboardPage3Title;

  /// No description provided for @appOnboardPage3Body.
  ///
  /// In en, this message translates to:
  /// **'Message each other in the app and agree on the work.'**
  String get appOnboardPage3Body;

  /// No description provided for @appOnboardPage4Title.
  ///
  /// In en, this message translates to:
  /// **'Stay updated on your shift status'**
  String get appOnboardPage4Title;

  /// No description provided for @appOnboardPage4Body.
  ///
  /// In en, this message translates to:
  /// **'Register your presence on site using your QR code.'**
  String get appOnboardPage4Body;

  /// No description provided for @appOnboardPage5Title.
  ///
  /// In en, this message translates to:
  /// **'Wrap up and review'**
  String get appOnboardPage5Title;

  /// No description provided for @appOnboardPage5Body.
  ///
  /// In en, this message translates to:
  /// **'Finish your shift and leave a review.'**
  String get appOnboardPage5Body;

  /// No description provided for @appOnboardPage6Title.
  ///
  /// In en, this message translates to:
  /// **'Hours & payment'**
  String get appOnboardPage6Title;

  /// No description provided for @appOnboardPage6Body.
  ///
  /// In en, this message translates to:
  /// **'Your hours come from your clock-in and clock-out times. Once the employer approves them, you and the employer arrange payment directly. Payment happens outside the app.'**
  String get appOnboardPage6Body;

  /// No description provided for @appOnboardPage7Title.
  ///
  /// In en, this message translates to:
  /// **'Huppakee — update your admin'**
  String get appOnboardPage7Title;

  /// No description provided for @appOnboardPage7Body.
  ///
  /// In en, this message translates to:
  /// **'Before you rush to the next shift, keep your administration up to date. Rule of thumb: the more often you do this, the less time your tax filing will take!'**
  String get appOnboardPage7Body;

  /// No description provided for @appOnboardPage8Title.
  ///
  /// In en, this message translates to:
  /// **'On to the next shift!'**
  String get appOnboardPage8Title;

  /// No description provided for @appOnboardPage8Body.
  ///
  /// In en, this message translates to:
  /// **'That was it — went fast, right? On to the next one!'**
  String get appOnboardPage8Body;

  /// No description provided for @appOnboardPage9Title.
  ///
  /// In en, this message translates to:
  /// **'Become a shareholder of the platform'**
  String get appOnboardPage9Title;

  /// No description provided for @appOnboardPage9Body.
  ///
  /// In en, this message translates to:
  /// **'Do great work, hire fairly, and take part in charity — your contribution will help rank you and, on our roadmap, grow into ownership in the platform story. Not live equity yet — a vision we are building toward together.'**
  String get appOnboardPage9Body;

  /// No description provided for @platformRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform rules'**
  String get platformRulesTitle;

  /// No description provided for @platformRulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From signup to ownership in 9 steps'**
  String get platformRulesSubtitle;

  /// No description provided for @platformRulesStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {step}'**
  String platformRulesStepLabel(int step);

  /// No description provided for @authWelcomeHowToUse.
  ///
  /// In en, this message translates to:
  /// **'How will you use HupWorks?'**
  String get authWelcomeHowToUse;

  /// No description provided for @authRoleClient.
  ///
  /// In en, this message translates to:
  /// **'Employer'**
  String get authRoleClient;

  /// No description provided for @authRoleClientSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hire talent'**
  String get authRoleClientSubtitle;

  /// No description provided for @authRoleFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Freelancer'**
  String get authRoleFreelancer;

  /// No description provided for @authRoleFreelancerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find work'**
  String get authRoleFreelancerSubtitle;

  /// No description provided for @authContinueAsClient.
  ///
  /// In en, this message translates to:
  /// **'Continue as Employer'**
  String get authContinueAsClient;

  /// No description provided for @authContinueAsFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Continue as Freelancer'**
  String get authContinueAsFreelancer;

  /// No description provided for @authAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get authAlreadyHaveAccount;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBack;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue to HupWorks.'**
  String get authSignInSubtitle;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@email.com'**
  String get authEmailHint;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authPasswordHint;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get authLogIn;

  /// No description provided for @authDontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authDontHaveAccount;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get authSignUp;

  /// No description provided for @authOrContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get authOrContinueWith;

  /// No description provided for @authFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get authFirstName;

  /// No description provided for @authFirstNameHint.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get authFirstNameHint;

  /// No description provided for @authLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get authLastName;

  /// No description provided for @authLastNameHint.
  ///
  /// In en, this message translates to:
  /// **'Last'**
  String get authLastNameHint;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get authCreateAccount;

  /// No description provided for @authJoinAsClient.
  ///
  /// In en, this message translates to:
  /// **'Join as an employer to hire freelancers.'**
  String get authJoinAsClient;

  /// No description provided for @authJoinAsFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Join as a freelancer to find work.'**
  String get authJoinAsFreelancer;

  /// No description provided for @authPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get authPhone;

  /// No description provided for @authPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get authPhoneHint;

  /// No description provided for @authSignUpButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get authSignUpButton;

  /// No description provided for @authOrSignUpWith.
  ///
  /// In en, this message translates to:
  /// **'Or sign up with'**
  String get authOrSignUpWith;

  /// No description provided for @authAlreadyHaveAccountShort.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authAlreadyHaveAccountShort;

  /// No description provided for @authPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get authPasswordMinLength;

  /// No description provided for @authForgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get authForgotPasswordTitle;

  /// No description provided for @authForgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a link to reset your password.'**
  String get authForgotPasswordBody;

  /// No description provided for @authResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get authResetPassword;

  /// No description provided for @authEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get authEnterEmail;

  /// No description provided for @authResetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent. Check your email.'**
  String get authResetLinkSent;

  /// No description provided for @authUpdatePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Set New Password'**
  String get authUpdatePasswordTitle;

  /// No description provided for @authUpdatePasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password for your account.'**
  String get authUpdatePasswordBody;

  /// No description provided for @authNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPassword;

  /// No description provided for @authConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPassword;

  /// No description provided for @authPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get authPasswordsDoNotMatch;

  /// No description provided for @authPasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully.'**
  String get authPasswordUpdated;

  /// No description provided for @authSavePassword.
  ///
  /// In en, this message translates to:
  /// **'Save Password'**
  String get authSavePassword;

  /// No description provided for @authVerification.
  ///
  /// In en, this message translates to:
  /// **'Confirm email'**
  String get authVerification;

  /// No description provided for @authConfirmEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a confirmation link to your email. Open the link to activate your account, then log in.'**
  String get authConfirmEmailBody;

  /// No description provided for @authDidntReceiveEmail.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get the email?'**
  String get authDidntReceiveEmail;

  /// No description provided for @authResendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get authResendEmail;

  /// No description provided for @authConfirmEmailResent.
  ///
  /// In en, this message translates to:
  /// **'Confirmation email sent again. Check your inbox.'**
  String get authConfirmEmailResent;

  /// No description provided for @authBackToLogIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Log In'**
  String get authBackToLogIn;

  /// No description provided for @selectProfileImage.
  ///
  /// In en, this message translates to:
  /// **'Select Profile Image'**
  String get selectProfileImage;

  /// No description provided for @photoGallery.
  ///
  /// In en, this message translates to:
  /// **'Photo Gallery'**
  String get photoGallery;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @uploadYourPhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Your Photo'**
  String get uploadYourPhoto;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'User Name'**
  String get userName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @streetAddress.
  ///
  /// In en, this message translates to:
  /// **'Street Address'**
  String get streetAddress;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @zipCode.
  ///
  /// In en, this message translates to:
  /// **'ZIP Code'**
  String get zipCode;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select Gender'**
  String get selectGender;

  /// No description provided for @addLanguage.
  ///
  /// In en, this message translates to:
  /// **'Add Language'**
  String get addLanguage;

  /// No description provided for @addNew.
  ///
  /// In en, this message translates to:
  /// **'Add New'**
  String get addNew;

  /// No description provided for @noLanguagesYet.
  ///
  /// In en, this message translates to:
  /// **'No languages added yet.'**
  String get noLanguagesYet;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get jobTitle;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'About You'**
  String get aboutYou;

  /// No description provided for @aboutYouHint.
  ///
  /// In en, this message translates to:
  /// **'Tell clients about yourself'**
  String get aboutYouHint;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @browseCategories.
  ///
  /// In en, this message translates to:
  /// **'Browse Categories'**
  String get browseCategories;

  /// No description provided for @yourRecentJobs.
  ///
  /// In en, this message translates to:
  /// **'Your Recent Jobs'**
  String get yourRecentJobs;

  /// No description provided for @postJob.
  ///
  /// In en, this message translates to:
  /// **'Post job'**
  String get postJob;

  /// No description provided for @findTalent.
  ///
  /// In en, this message translates to:
  /// **'Find Talent'**
  String get findTalent;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @hireTopRated.
  ///
  /// In en, this message translates to:
  /// **'Hire top-rated freelancers'**
  String get hireTopRated;

  /// No description provided for @postAJobBanner.
  ///
  /// In en, this message translates to:
  /// **'Post a job and get applications'**
  String get postAJobBanner;

  /// No description provided for @postNow.
  ///
  /// In en, this message translates to:
  /// **'Post Now'**
  String get postNow;

  /// No description provided for @browse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// No description provided for @noCategoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get noCategoriesYet;

  /// No description provided for @noJobsYet.
  ///
  /// In en, this message translates to:
  /// **'No jobs yet'**
  String get noJobsYet;

  /// No description provided for @noFreelancersYet.
  ///
  /// In en, this message translates to:
  /// **'No freelancers yet'**
  String get noFreelancersYet;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @fullTime.
  ///
  /// In en, this message translates to:
  /// **'Full-time'**
  String get fullTime;

  /// No description provided for @partTime.
  ///
  /// In en, this message translates to:
  /// **'Part-time'**
  String get partTime;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @verifiedFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Verified Freelancer'**
  String get verifiedFreelancer;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;

  /// No description provided for @searchCategories.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get searchCategories;

  /// No description provided for @noCategoriesMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching categories'**
  String get noCategoriesMatch;

  /// No description provided for @searchFreelancers.
  ///
  /// In en, this message translates to:
  /// **'Search freelancers...'**
  String get searchFreelancers;

  /// No description provided for @noFreelancersMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching freelancers'**
  String get noFreelancersMatch;

  /// No description provided for @findYourNextJob.
  ///
  /// In en, this message translates to:
  /// **'Find your next job'**
  String get findYourNextJob;

  /// No description provided for @findYourNextJobSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse open roles and apply in minutes.'**
  String get findYourNextJobSubtitle;

  /// No description provided for @myApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get myApplications;

  /// No description provided for @browseJobs.
  ///
  /// In en, this message translates to:
  /// **'Browse jobs'**
  String get browseJobs;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @budgetSuffixHour.
  ///
  /// In en, this message translates to:
  /// **'/hr'**
  String get budgetSuffixHour;

  /// No description provided for @budgetSuffixDay.
  ///
  /// In en, this message translates to:
  /// **'/day'**
  String get budgetSuffixDay;

  /// No description provided for @budgetSuffixMonth.
  ///
  /// In en, this message translates to:
  /// **'/mo'**
  String get budgetSuffixMonth;

  /// No description provided for @budgetSuffixTotal.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get budgetSuffixTotal;

  /// No description provided for @yourWork.
  ///
  /// In en, this message translates to:
  /// **'Your work'**
  String get yourWork;

  /// No description provided for @hoursWorked.
  ///
  /// In en, this message translates to:
  /// **'Hours worked'**
  String get hoursWorked;

  /// No description provided for @agreedContractValue.
  ///
  /// In en, this message translates to:
  /// **'Agreed amount'**
  String get agreedContractValue;

  /// No description provided for @jobsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Jobs completed'**
  String get jobsCompleted;

  /// No description provided for @workOverviewDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Work and amounts are tracked in HupWorks. Payment happens outside the app — mark paid here as your record.'**
  String get workOverviewDisclaimer;

  /// No description provided for @hoursWorkedFormat.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String hoursWorkedFormat(String hours);

  /// No description provided for @paymentReceivedValue.
  ///
  /// In en, this message translates to:
  /// **'Marked paid (outside app)'**
  String get paymentReceivedValue;

  /// No description provided for @outstandingValue.
  ///
  /// In en, this message translates to:
  /// **'Still unpaid'**
  String get outstandingValue;

  /// No description provided for @paymentReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Marked paid outside the app'**
  String get paymentReceivedTitle;

  /// No description provided for @paymentOutstandingTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment not marked yet'**
  String get paymentOutstandingTitle;

  /// No description provided for @paymentReceivedBody.
  ///
  /// In en, this message translates to:
  /// **'This is your shared record that payment was made outside HupWorks (cash, bank, or e-wallet). The app does not move money.'**
  String get paymentReceivedBody;

  /// No description provided for @paymentOutstandingSellerBody.
  ///
  /// In en, this message translates to:
  /// **'After the employer pays you outside the app, mark it here. Hours come from sign-in; this mark is your payment proof for tracking.'**
  String get paymentOutstandingSellerBody;

  /// No description provided for @paymentOutstandingClientBody.
  ///
  /// In en, this message translates to:
  /// **'After you pay the freelancer outside the app, mark it here. Use hours from attendance as work proof and this mark as payment proof.'**
  String get paymentOutstandingClientBody;

  /// No description provided for @markPaymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid outside app'**
  String get markPaymentReceived;

  /// No description provided for @markPaymentPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid outside app'**
  String get markPaymentPaid;

  /// No description provided for @undoPaymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Undo paid mark'**
  String get undoPaymentReceived;

  /// No description provided for @paymentReceivedMarked.
  ///
  /// In en, this message translates to:
  /// **'Marked as paid outside the app.'**
  String get paymentReceivedMarked;

  /// No description provided for @paymentReceivedCleared.
  ///
  /// In en, this message translates to:
  /// **'Paid mark cleared.'**
  String get paymentReceivedCleared;

  /// No description provided for @paymentMarkedOn.
  ///
  /// In en, this message translates to:
  /// **'Marked on {date}'**
  String paymentMarkedOn(String date);

  /// No description provided for @activeContracts.
  ///
  /// In en, this message translates to:
  /// **'Active contracts'**
  String get activeContracts;

  /// No description provided for @needsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get needsAttention;

  /// No description provided for @attentionItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item needs attention} other{{count} items need attention}}'**
  String attentionItems(int count);

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @applications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// No description provided for @attendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendance;

  /// No description provided for @shortcutFindJobs.
  ///
  /// In en, this message translates to:
  /// **'Find Jobs'**
  String get shortcutFindJobs;

  /// No description provided for @shortcutFindJobsSub.
  ///
  /// In en, this message translates to:
  /// **'Browse open roles'**
  String get shortcutFindJobsSub;

  /// No description provided for @shortcutMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get shortcutMessages;

  /// No description provided for @shortcutMessagesSub.
  ///
  /// In en, this message translates to:
  /// **'Chat with clients'**
  String get shortcutMessagesSub;

  /// No description provided for @shortcutContracts.
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get shortcutContracts;

  /// No description provided for @shortcutContractsSub.
  ///
  /// In en, this message translates to:
  /// **'Active work'**
  String get shortcutContractsSub;

  /// No description provided for @shortcutApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get shortcutApplications;

  /// No description provided for @shortcutApplicationsSub.
  ///
  /// In en, this message translates to:
  /// **'Track status'**
  String get shortcutApplicationsSub;

  /// No description provided for @shortcutAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get shortcutAttendance;

  /// No description provided for @shortcutAttendanceSub.
  ///
  /// In en, this message translates to:
  /// **'Clock in & out'**
  String get shortcutAttendanceSub;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @totalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get totalSpent;

  /// No description provided for @earned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get earned;

  /// No description provided for @sayHelloTo.
  ///
  /// In en, this message translates to:
  /// **'Say hello to {name}'**
  String sayHelloTo(String name);

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @blockUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Block this user?'**
  String get blockUserTitle;

  /// No description provided for @blockUserBody.
  ///
  /// In en, this message translates to:
  /// **'You won’t see each other for new work or messages. Existing chat history stays visible.'**
  String get blockUserBody;

  /// No description provided for @blockUserBodyOpenObligation.
  ///
  /// In en, this message translates to:
  /// **'You still have an open or unpaid job together. Blocking won’t cancel payment rights — you can both finish the job, confirm payment, and report a dispute.'**
  String get blockUserBodyOpenObligation;

  /// No description provided for @blockAlsoReportPayment.
  ///
  /// In en, this message translates to:
  /// **'Also report a payment or contract dispute'**
  String get blockAlsoReportPayment;

  /// No description provided for @blockReportFailed.
  ///
  /// In en, this message translates to:
  /// **'The user is blocked, but your report wasn\'t sent. Try again.'**
  String get blockReportFailed;

  /// No description provided for @blockSuccess.
  ///
  /// In en, this message translates to:
  /// **'User blocked'**
  String get blockSuccess;

  /// No description provided for @blockSuccessOpenObligation.
  ///
  /// In en, this message translates to:
  /// **'User blocked. You can still manage your open job and payment.'**
  String get blockSuccessOpenObligation;

  /// No description provided for @contactBlocked.
  ///
  /// In en, this message translates to:
  /// **'Messaging is unavailable while a block is active. Finish or settle any open job first.'**
  String get contactBlocked;

  /// No description provided for @contactBlockedShort.
  ///
  /// In en, this message translates to:
  /// **'Contact blocked'**
  String get contactBlockedShort;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @searchChats.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get searchChats;

  /// No description provided for @typeAMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get typeAMessage;

  /// No description provided for @cancellationRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Request to cancel'**
  String get cancellationRequestTitle;

  /// No description provided for @cancellationRequestBody.
  ///
  /// In en, this message translates to:
  /// **'Your client has 48 hours to approve or keep the contract.'**
  String get cancellationRequestBody;

  /// No description provided for @cancellationReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get cancellationReason;

  /// No description provided for @cancellationExplain.
  ///
  /// In en, this message translates to:
  /// **'Explain briefly'**
  String get cancellationExplain;

  /// No description provided for @cancellationSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get cancellationSubmit;

  /// No description provided for @cancellationMinChars.
  ///
  /// In en, this message translates to:
  /// **'Please write at least {count} characters'**
  String cancellationMinChars(int count);

  /// No description provided for @keepContract.
  ///
  /// In en, this message translates to:
  /// **'Keep contract'**
  String get keepContract;

  /// No description provided for @approveCancellation.
  ///
  /// In en, this message translates to:
  /// **'Approve cancellation'**
  String get approveCancellation;

  /// No description provided for @withdrawCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Withdraw request'**
  String get withdrawCancelRequest;

  /// No description provided for @waitingForClientCancel.
  ///
  /// In en, this message translates to:
  /// **'Waiting for client to review your cancellation request'**
  String get waitingForClientCancel;

  /// No description provided for @cancellationRequested.
  ///
  /// In en, this message translates to:
  /// **'Cancellation requested'**
  String get cancellationRequested;

  /// No description provided for @awaitingYourApproval.
  ///
  /// In en, this message translates to:
  /// **'Awaiting your approval'**
  String get awaitingYourApproval;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgress;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark complete'**
  String get markComplete;

  /// No description provided for @deliverWork.
  ///
  /// In en, this message translates to:
  /// **'Deliver work'**
  String get deliverWork;

  /// No description provided for @clockIn.
  ///
  /// In en, this message translates to:
  /// **'Clock in'**
  String get clockIn;

  /// No description provided for @clockOut.
  ///
  /// In en, this message translates to:
  /// **'Clock out'**
  String get clockOut;

  /// No description provided for @scanAttendanceQr.
  ///
  /// In en, this message translates to:
  /// **'Scan attendance QR'**
  String get scanAttendanceQr;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @profileDetails.
  ///
  /// In en, this message translates to:
  /// **'Profile Details'**
  String get profileDetails;

  /// No description provided for @favourites.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get favourites;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @noFavouritesYet.
  ///
  /// In en, this message translates to:
  /// **'No saved jobs yet'**
  String get noFavouritesYet;

  /// No description provided for @savedTalentList.
  ///
  /// In en, this message translates to:
  /// **'Saved talent'**
  String get savedTalentList;

  /// No description provided for @noSavedTalentYet.
  ///
  /// In en, this message translates to:
  /// **'No saved talent yet'**
  String get noSavedTalentYet;

  /// No description provided for @noSavedTalentYetHint.
  ///
  /// In en, this message translates to:
  /// **'Browse freelancers and tap the bookmark to save them here.'**
  String get noSavedTalentYetHint;

  /// No description provided for @addedToSavedTalent.
  ///
  /// In en, this message translates to:
  /// **'Talent saved'**
  String get addedToSavedTalent;

  /// No description provided for @removedFromSavedTalent.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved talent'**
  String get removedFromSavedTalent;

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviewsYet;

  /// No description provided for @mapPickLocation.
  ///
  /// In en, this message translates to:
  /// **'Pick location'**
  String get mapPickLocation;

  /// No description provided for @mapConfirmLocation.
  ///
  /// In en, this message translates to:
  /// **'Confirm location'**
  String get mapConfirmLocation;

  /// No description provided for @mapSearchPlace.
  ///
  /// In en, this message translates to:
  /// **'Search place'**
  String get mapSearchPlace;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @supportChat.
  ///
  /// In en, this message translates to:
  /// **'Support chat'**
  String get supportChat;

  /// No description provided for @typeSupportMessage.
  ///
  /// In en, this message translates to:
  /// **'Type your message'**
  String get typeSupportMessage;

  /// No description provided for @clientReport.
  ///
  /// In en, this message translates to:
  /// **'Client Report'**
  String get clientReport;

  /// No description provided for @selectReason.
  ///
  /// In en, this message translates to:
  /// **'Select reason'**
  String get selectReason;

  /// No description provided for @describeIssue.
  ///
  /// In en, this message translates to:
  /// **'Describe the issue'**
  String get describeIssue;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get submitReport;

  /// No description provided for @cancellationSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Request to cancel contract'**
  String get cancellationSheetTitle;

  /// No description provided for @cancellationSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Your client will be notified and can approve or decline within 48 hours. The contract stays active until they respond.'**
  String get cancellationSheetBody;

  /// No description provided for @cancellationExplainHint.
  ///
  /// In en, this message translates to:
  /// **'What happened? This helps your client understand your request.'**
  String get cancellationExplainHint;

  /// No description provided for @cancellationCharCount.
  ///
  /// In en, this message translates to:
  /// **'{current} / {min} characters minimum'**
  String cancellationCharCount(int current, int min);

  /// No description provided for @cancellationReasonLine.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String cancellationReasonLine(String reason);

  /// No description provided for @reportWhyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting?'**
  String get reportWhyQuestion;

  /// No description provided for @reportSellerProfileUrl.
  ///
  /// In en, this message translates to:
  /// **'Freelancer profile URL'**
  String get reportSellerProfileUrl;

  /// No description provided for @reportEnterSellerProfileUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter freelancer profile URL'**
  String get reportEnterSellerProfileUrl;

  /// No description provided for @reportOriginalContentUrl.
  ///
  /// In en, this message translates to:
  /// **'URL of original content'**
  String get reportOriginalContentUrl;

  /// No description provided for @reportEnterPostUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter post url'**
  String get reportEnterPostUrl;

  /// No description provided for @reportAdditionalInfo.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get reportAdditionalInfo;

  /// No description provided for @reportEnterInformation.
  ///
  /// In en, this message translates to:
  /// **'Describe the issue…'**
  String get reportEnterInformation;

  /// No description provided for @promoVerifiedTalentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verified talent for every project'**
  String get promoVerifiedTalentSubtitle;

  /// No description provided for @promoProposalsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get applications within minutes'**
  String get promoProposalsSubtitle;

  /// No description provided for @promoNicheServicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find services across every niche'**
  String get promoNicheServicesSubtitle;

  /// No description provided for @jobTypeGig.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get jobTypeGig;

  /// No description provided for @recentJobsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Post a job\" to get started'**
  String get recentJobsEmptyHint;

  /// No description provided for @postJobShort.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get postJobShort;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitled;

  /// No description provided for @untitledJob.
  ///
  /// In en, this message translates to:
  /// **'Untitled job'**
  String get untitledJob;

  /// No description provided for @categoryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get categoryGeneral;

  /// No description provided for @proBadge.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get proBadge;

  /// No description provided for @standingNewcomer.
  ///
  /// In en, this message translates to:
  /// **'Newcomer'**
  String get standingNewcomer;

  /// No description provided for @standingAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get standingAdvanced;

  /// No description provided for @standingPro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get standingPro;

  /// No description provided for @standingExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get standingExpert;

  /// No description provided for @standingGolden.
  ///
  /// In en, this message translates to:
  /// **'Golden'**
  String get standingGolden;

  /// No description provided for @standingWorkhorse.
  ///
  /// In en, this message translates to:
  /// **'Workhorse'**
  String get standingWorkhorse;

  /// No description provided for @standingWorkNinja.
  ///
  /// In en, this message translates to:
  /// **'WorkNinja'**
  String get standingWorkNinja;

  /// No description provided for @standingLegend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get standingLegend;

  /// No description provided for @standingHupper.
  ///
  /// In en, this message translates to:
  /// **'Hupper'**
  String get standingHupper;

  /// No description provided for @standingTitle.
  ///
  /// In en, this message translates to:
  /// **'Standing'**
  String get standingTitle;

  /// No description provided for @filterTalent.
  ///
  /// In en, this message translates to:
  /// **'Filter talent'**
  String get filterTalent;

  /// No description provided for @filterLimitNearby.
  ///
  /// In en, this message translates to:
  /// **'Limit to nearby freelancers'**
  String get filterLimitNearby;

  /// No description provided for @filterMinRating.
  ///
  /// In en, this message translates to:
  /// **'Minimum rating'**
  String get filterMinRating;

  /// No description provided for @ratingAtLeast.
  ///
  /// In en, this message translates to:
  /// **'{rating}+'**
  String ratingAtLeast(String rating);

  /// No description provided for @noApplicationsYet.
  ///
  /// In en, this message translates to:
  /// **'No applications yet'**
  String get noApplicationsYet;

  /// No description provided for @noApplicationsYetHint.
  ///
  /// In en, this message translates to:
  /// **'Browse open jobs and send a clear application to stand out.'**
  String get noApplicationsYetHint;

  /// No description provided for @noClientApplicationsYetHint.
  ///
  /// In en, this message translates to:
  /// **'Applications to your jobs show up here. Post a job to start receiving them.'**
  String get noClientApplicationsYetHint;

  /// No description provided for @pendingApplications.
  ///
  /// In en, this message translates to:
  /// **'Pending applications'**
  String get pendingApplications;

  /// No description provided for @completedThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Completed this month'**
  String get completedThisMonth;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yourRating;

  /// No description provided for @reviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String reviewCount(int count);

  /// No description provided for @openJobsToBrowse.
  ///
  /// In en, this message translates to:
  /// **'{count} open jobs to browse'**
  String openJobsToBrowse(int count);

  /// No description provided for @periodLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get periodLive;

  /// No description provided for @periodThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get periodThisMonth;

  /// No description provided for @shortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get shortcuts;

  /// No description provided for @attentionContractDeliveredOne.
  ///
  /// In en, this message translates to:
  /// **'1 contract delivered — waiting for client approval'**
  String get attentionContractDeliveredOne;

  /// No description provided for @attentionContractDeliveredMany.
  ///
  /// In en, this message translates to:
  /// **'{count} contracts delivered — waiting for client approval'**
  String attentionContractDeliveredMany(int count);

  /// No description provided for @attentionOnsiteOne.
  ///
  /// In en, this message translates to:
  /// **'1 on-site contract — clock in via Attendance'**
  String get attentionOnsiteOne;

  /// No description provided for @attentionOnsiteMany.
  ///
  /// In en, this message translates to:
  /// **'{count} on-site contracts — use Attendance'**
  String attentionOnsiteMany(int count);

  /// No description provided for @attendanceOffForJob.
  ///
  /// In en, this message translates to:
  /// **'Attendance is off for this job.'**
  String get attendanceOffForJob;

  /// No description provided for @checkedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkedIn;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get checkIn;

  /// No description provided for @noPunchesToday.
  ///
  /// In en, this message translates to:
  /// **'No punches yet today.'**
  String get noPunchesToday;

  /// No description provided for @noAttendanceRecordedToday.
  ///
  /// In en, this message translates to:
  /// **'No attendance recorded today.'**
  String get noAttendanceRecordedToday;

  /// No description provided for @confirmAttendance.
  ///
  /// In en, this message translates to:
  /// **'Confirm attendance'**
  String get confirmAttendance;

  /// No description provided for @alreadyCheckedInToday.
  ///
  /// In en, this message translates to:
  /// **'Already checked in today'**
  String get alreadyCheckedInToday;

  /// No description provided for @readyForDailyCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Ready for daily check-in'**
  String get readyForDailyCheckIn;

  /// No description provided for @clockedInAt.
  ///
  /// In en, this message translates to:
  /// **'Clocked in at {time}'**
  String clockedInAt(String time);

  /// No description provided for @notClockedInToday.
  ///
  /// In en, this message translates to:
  /// **'Not clocked in today'**
  String get notClockedInToday;

  /// No description provided for @calendarToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarToday;

  /// No description provided for @recordLabel.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get recordLabel;

  /// No description provided for @alreadyCheckedInTodayMessage.
  ///
  /// In en, this message translates to:
  /// **'You have already checked in today for this job.'**
  String get alreadyCheckedInTodayMessage;

  /// No description provided for @attendanceQrOnceDailyHint.
  ///
  /// In en, this message translates to:
  /// **'This job uses one check-in scan per day (no clock-out scan).'**
  String get attendanceQrOnceDailyHint;

  /// No description provided for @checkInForToday.
  ///
  /// In en, this message translates to:
  /// **'Check in for today'**
  String get checkInForToday;

  /// No description provided for @attendancePunchRecorded.
  ///
  /// In en, this message translates to:
  /// **'{punch} recorded. Today: {minutes} worked.'**
  String attendancePunchRecorded(String punch, String minutes);

  /// No description provided for @useSuggestedPunch.
  ///
  /// In en, this message translates to:
  /// **'Use suggested: {punch}'**
  String useSuggestedPunch(String punch);

  /// No description provided for @attendanceScanCameraHint.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at the attendance QR posted at the job site.'**
  String get attendanceScanCameraHint;

  /// No description provided for @attendanceScanLoadingDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading job details…'**
  String get attendanceScanLoadingDetails;

  /// No description provided for @attendanceScanningForJob.
  ///
  /// In en, this message translates to:
  /// **'Scanning for: {title}'**
  String attendanceScanningForJob(String title);

  /// No description provided for @viewMyOnsiteJobs.
  ///
  /// In en, this message translates to:
  /// **'View my on-site jobs'**
  String get viewMyOnsiteJobs;

  /// No description provided for @attendanceQrScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance QR'**
  String get attendanceQrScreenTitle;

  /// No description provided for @attendancePrintQrAtSite.
  ///
  /// In en, this message translates to:
  /// **'Print this QR and post it where freelancers check in.'**
  String get attendancePrintQrAtSite;

  /// No description provided for @attendancePrintAndPostAtSite.
  ///
  /// In en, this message translates to:
  /// **'Print & post at site'**
  String get attendancePrintAndPostAtSite;

  /// No description provided for @attendanceCouldNotShareQrPoster.
  ///
  /// In en, this message translates to:
  /// **'Could not share QR poster'**
  String get attendanceCouldNotShareQrPoster;

  /// No description provided for @attendanceCouldNotLoadQr.
  ///
  /// In en, this message translates to:
  /// **'Could not load QR'**
  String get attendanceCouldNotLoadQr;

  /// No description provided for @attendanceSharePrintInstructions.
  ///
  /// In en, this message translates to:
  /// **'Share / Print instructions'**
  String get attendanceSharePrintInstructions;

  /// No description provided for @regenerateQr.
  ///
  /// In en, this message translates to:
  /// **'Regenerate QR'**
  String get regenerateQr;

  /// No description provided for @regenerateQrConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Regenerate QR?'**
  String get regenerateQrConfirmTitle;

  /// No description provided for @regenerateQrConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The old printed QR will stop working. Print and post the new code at your site.'**
  String get regenerateQrConfirmBody;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @attendanceNewQrReady.
  ///
  /// In en, this message translates to:
  /// **'New attendance QR ready'**
  String get attendanceNewQrReady;

  /// No description provided for @attendanceHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get attendanceHowItWorks;

  /// No description provided for @attendanceHowItWorksBody.
  ///
  /// In en, this message translates to:
  /// **'1. Pin the workplace on the map, then print and tape this QR there (one code for all hired freelancers).\n2. Hired freelancers open HupWorks and scan it while they are at the site.\n3. Each freelancer confirms clock in or clock out on their phone — once per shift. The punch is accepted only within 200 meters of the pin.\n4. You can view today\'s attendance on the job details screen.\n\nAnti-fraud: sharing sends a poster image only (no copyable deep link).'**
  String get attendanceHowItWorksBody;

  /// No description provided for @noOnsiteJobsYet.
  ///
  /// In en, this message translates to:
  /// **'No on-site jobs yet'**
  String get noOnsiteJobsYet;

  /// No description provided for @noOnsiteJobsBody.
  ///
  /// In en, this message translates to:
  /// **'You need an accepted on-site contract. Your client chooses how attendance works (QR scan or self-report) when they post the job.'**
  String get noOnsiteJobsBody;

  /// No description provided for @findOnsiteJobs.
  ///
  /// In en, this message translates to:
  /// **'Find on-site jobs'**
  String get findOnsiteJobs;

  /// No description provided for @selectedJob.
  ///
  /// In en, this message translates to:
  /// **'Selected job'**
  String get selectedJob;

  /// No description provided for @openContract.
  ///
  /// In en, this message translates to:
  /// **'Open contract'**
  String get openContract;

  /// No description provided for @attendanceTimeIn.
  ///
  /// In en, this message translates to:
  /// **'Time in'**
  String get attendanceTimeIn;

  /// No description provided for @attendanceTimeOut.
  ///
  /// In en, this message translates to:
  /// **'Time out'**
  String get attendanceTimeOut;

  /// No description provided for @attendanceWorkedToday.
  ///
  /// In en, this message translates to:
  /// **'Worked today: {duration}'**
  String attendanceWorkedToday(String duration);

  /// No description provided for @attendancePunchTodaySummary.
  ///
  /// In en, this message translates to:
  /// **'{punch} • {duration} today'**
  String attendancePunchTodaySummary(String punch, String duration);

  /// No description provided for @attendanceLessThanOneMin.
  ///
  /// In en, this message translates to:
  /// **'Less than 1 min'**
  String get attendanceLessThanOneMin;

  /// No description provided for @attendanceMinutesOnly.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String attendanceMinutesOnly(int count);

  /// No description provided for @attendanceHoursOnly.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String attendanceHoursOnly(int count);

  /// No description provided for @attendanceHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String attendanceHoursMinutes(int hours, int minutes);

  /// No description provided for @firstDayInstructions.
  ///
  /// In en, this message translates to:
  /// **'First-day instructions'**
  String get firstDayInstructions;

  /// No description provided for @instructionsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Instructions not available yet.'**
  String get instructionsNotAvailable;

  /// No description provided for @onboardingUseScanQrHint.
  ///
  /// In en, this message translates to:
  /// **'When you arrive on site, use Scan attendance QR on the contract screen.'**
  String get onboardingUseScanQrHint;

  /// No description provided for @noSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'No section details were provided.'**
  String get noSectionDetails;

  /// No description provided for @pleaseWaitEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Please wait…'**
  String get pleaseWaitEllipsis;

  /// No description provided for @onboardingAcknowledgedLabel.
  ///
  /// In en, this message translates to:
  /// **'You acknowledged these instructions'**
  String get onboardingAcknowledgedLabel;

  /// No description provided for @onboardingReadUnderstood.
  ///
  /// In en, this message translates to:
  /// **'I have read and understood'**
  String get onboardingReadUnderstood;

  /// No description provided for @onboardingEditorLead.
  ///
  /// In en, this message translates to:
  /// **'Share site details, access, and contacts so your hire knows what to do on day one.'**
  String get onboardingEditorLead;

  /// No description provided for @onboardingResendNotice.
  ///
  /// In en, this message translates to:
  /// **'Already sent. Saving and publishing again will notify the freelancer.'**
  String get onboardingResendNotice;

  /// No description provided for @addDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Add details…'**
  String get addDetailsHint;

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get draftSaved;

  /// No description provided for @instructionsSentToFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Instructions sent to freelancer'**
  String get instructionsSentToFreelancer;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraft;

  /// No description provided for @publishToFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Publish to freelancer'**
  String get publishToFreelancer;

  /// No description provided for @startConversationFirstMessage.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation by sending your first message'**
  String get startConversationFirstMessage;

  /// No description provided for @chatSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Message failed to send'**
  String get chatSendFailed;

  /// No description provided for @failedTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Failed — Tap to retry'**
  String get failedTapToRetry;

  /// No description provided for @chatAttachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get chatAttachment;

  /// No description provided for @calendarYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get calendarYesterday;

  /// No description provided for @noConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noConversationsYet;

  /// No description provided for @noConversationsHint.
  ///
  /// In en, this message translates to:
  /// **'Start a chat from a freelancer or client profile'**
  String get noConversationsHint;

  /// No description provided for @noChatMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get noChatMatches;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different name or keyword'**
  String get tryDifferentSearch;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @periodDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get periodDay;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get periodMonth;

  /// No description provided for @addDeposit.
  ///
  /// In en, this message translates to:
  /// **'Add Deposit'**
  String get addDeposit;

  /// No description provided for @depositHistory.
  ///
  /// In en, this message translates to:
  /// **'Deposit History'**
  String get depositHistory;

  /// No description provided for @balanceWithAmount.
  ///
  /// In en, this message translates to:
  /// **'Balance: {amount}'**
  String balanceWithAmount(String amount);

  /// No description provided for @editProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your profile details'**
  String get editProfileSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @phoneNo.
  ///
  /// In en, this message translates to:
  /// **'Phone No.'**
  String get phoneNo;

  /// No description provided for @enterPhoneNo.
  ///
  /// In en, this message translates to:
  /// **'Enter Phone No.'**
  String get enterPhoneNo;

  /// No description provided for @aboutYourCompany.
  ///
  /// In en, this message translates to:
  /// **'About your company'**
  String get aboutYourCompany;

  /// No description provided for @aboutCompanyHint.
  ///
  /// In en, this message translates to:
  /// **'Short intro for freelancers viewing your jobs…'**
  String get aboutCompanyHint;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get updating;

  /// No description provided for @updateProfile.
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get updateProfile;

  /// No description provided for @basicInfo.
  ///
  /// In en, this message translates to:
  /// **'Basic info'**
  String get basicInfo;

  /// No description provided for @professional.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get professional;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @enterFullAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your full address'**
  String get enterFullAddress;

  /// No description provided for @tapSetBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Tap to set your birth date'**
  String get tapSetBirthDate;

  /// No description provided for @ageHiddenOnProfile.
  ///
  /// In en, this message translates to:
  /// **'Age {age}'**
  String ageHiddenOnProfile(int age);

  /// No description provided for @birthDateSaved.
  ///
  /// In en, this message translates to:
  /// **'Birth date saved'**
  String get birthDateSaved;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageLabel;

  /// No description provided for @agePrivacyHint.
  ///
  /// In en, this message translates to:
  /// **'Your birth date is never displayed. Your age is only shown on your public profile if you turn the switch below on.'**
  String get agePrivacyHint;

  /// No description provided for @showAgeOnProfile.
  ///
  /// In en, this message translates to:
  /// **'Show my age on my profile'**
  String get showAgeOnProfile;

  /// No description provided for @showAgeOnProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Off by default. When on, employers see only your age in whole years, never your date of birth. It is calculated from your private date of birth below.'**
  String get showAgeOnProfileHint;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version of HupWorks is no longer supported. Please update the app to continue.'**
  String get updateRequiredBody;

  /// No description provided for @updateRequiredButton.
  ///
  /// In en, this message translates to:
  /// **'Update the app'**
  String get updateRequiredButton;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @profileDescription.
  ///
  /// In en, this message translates to:
  /// **'Profile description'**
  String get profileDescription;

  /// No description provided for @profileDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Write a brief description about you…'**
  String get profileDescriptionHint;

  /// No description provided for @yourSkills.
  ///
  /// In en, this message translates to:
  /// **'Your skills'**
  String get yourSkills;

  /// No description provided for @skillsOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — add skills to help clients find you.'**
  String get skillsOptionalHint;

  /// No description provided for @jobTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Factory Worker'**
  String get jobTitleHint;

  /// No description provided for @statPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get statPosted;

  /// No description provided for @myJobPosts.
  ///
  /// In en, this message translates to:
  /// **'My Job Posts'**
  String get myJobPosts;

  /// No description provided for @countTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String countTotal(int count);

  /// No description provided for @noJobsPostedYet.
  ///
  /// In en, this message translates to:
  /// **'No jobs posted yet'**
  String get noJobsPostedYet;

  /// No description provided for @noJobsPostedYetHint.
  ///
  /// In en, this message translates to:
  /// **'Post a job to start receiving applications from freelancers.'**
  String get noJobsPostedYetHint;

  /// No description provided for @postAJob.
  ///
  /// In en, this message translates to:
  /// **'Post a job'**
  String get postAJob;

  /// No description provided for @avgRating.
  ///
  /// In en, this message translates to:
  /// **'Avg rating'**
  String get avgRating;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @ageYearsOld.
  ///
  /// In en, this message translates to:
  /// **'{age} years old'**
  String ageYearsOld(int age);

  /// No description provided for @reviewsFromClientsHint.
  ///
  /// In en, this message translates to:
  /// **'Reviews from clients appear here after completed orders.'**
  String get reviewsFromClientsHint;

  /// No description provided for @clientProfile.
  ///
  /// In en, this message translates to:
  /// **'Client profile'**
  String get clientProfile;

  /// No description provided for @clientNotFound.
  ///
  /// In en, this message translates to:
  /// **'Client not found'**
  String get clientNotFound;

  /// No description provided for @freelancerProfile.
  ///
  /// In en, this message translates to:
  /// **'Freelancer profile'**
  String get freelancerProfile;

  /// No description provided for @freelancerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Freelancer not found'**
  String get freelancerNotFound;

  /// No description provided for @couldNotLoadProfile.
  ///
  /// In en, this message translates to:
  /// **'Could not load profile: {message}'**
  String couldNotLoadProfile(String message);

  /// No description provided for @jobsPosted.
  ///
  /// In en, this message translates to:
  /// **'Jobs posted'**
  String get jobsPosted;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @noneYet.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get noneYet;

  /// No description provided for @noReviewsForClientYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews for this client yet.'**
  String get noReviewsForClientYet;

  /// No description provided for @viewServices.
  ///
  /// In en, this message translates to:
  /// **'View services'**
  String get viewServices;

  /// No description provided for @noActiveServiceListing.
  ///
  /// In en, this message translates to:
  /// **'No active service listing yet.'**
  String get noActiveServiceListing;

  /// No description provided for @favouriteList.
  ///
  /// In en, this message translates to:
  /// **'Saved jobs'**
  String get favouriteList;

  /// No description provided for @removedFromFavourites.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get removedFromFavourites;

  /// No description provided for @addedToFavourites.
  ///
  /// In en, this message translates to:
  /// **'Job saved'**
  String get addedToFavourites;

  /// No description provided for @priceColon.
  ///
  /// In en, this message translates to:
  /// **'Price: '**
  String get priceColon;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @serviceDetails.
  ///
  /// In en, this message translates to:
  /// **'Service Details'**
  String get serviceDetails;

  /// No description provided for @orderNow.
  ///
  /// In en, this message translates to:
  /// **'Order Now'**
  String get orderNow;

  /// No description provided for @errorLoadingService.
  ///
  /// In en, this message translates to:
  /// **'Could not load service: {message}'**
  String errorLoadingService(String message);

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'No description available.'**
  String get noDescriptionAvailable;

  /// No description provided for @deliveryDays.
  ///
  /// In en, this message translates to:
  /// **'Delivery days'**
  String get deliveryDays;

  /// No description provided for @revisions.
  ///
  /// In en, this message translates to:
  /// **'Revisions'**
  String get revisions;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @totalReviewsCount.
  ///
  /// In en, this message translates to:
  /// **'Total {count} Reviews'**
  String totalReviewsCount(int count);

  /// No description provided for @anonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymous;

  /// No description provided for @orderPlacedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order placed successfully!'**
  String get orderPlacedSuccess;

  /// No description provided for @missingOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Contract or freelancer details are missing'**
  String get missingOrderDetails;

  /// No description provided for @errorPlacingOrder.
  ///
  /// In en, this message translates to:
  /// **'Could not place order: {message}'**
  String errorPlacingOrder(String message);

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeReview;

  /// No description provided for @publishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing…'**
  String get publishing;

  /// No description provided for @publishReview.
  ///
  /// In en, this message translates to:
  /// **'Publish review'**
  String get publishReview;

  /// No description provided for @pleaseChooseStarRating.
  ///
  /// In en, this message translates to:
  /// **'Please choose a star rating first.'**
  String get pleaseChooseStarRating;

  /// No description provided for @reviewYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Review your experience'**
  String get reviewYourExperience;

  /// No description provided for @rateOverallExperience.
  ///
  /// In en, this message translates to:
  /// **'How would you rate your overall experience with this freelancer?'**
  String get rateOverallExperience;

  /// No description provided for @freelancerForContract.
  ///
  /// In en, this message translates to:
  /// **'Freelancer for this contract'**
  String get freelancerForContract;

  /// No description provided for @selectRating.
  ///
  /// In en, this message translates to:
  /// **'Select rating'**
  String get selectRating;

  /// No description provided for @yourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Your feedback'**
  String get yourFeedback;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Share what went well or what could improve…'**
  String get feedbackHint;

  /// No description provided for @uploadImageOptional.
  ///
  /// In en, this message translates to:
  /// **'Upload image (optional)'**
  String get uploadImageOptional;

  /// No description provided for @tapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap to add'**
  String get tapToAdd;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @reviewAlreadySubmitted.
  ///
  /// In en, this message translates to:
  /// **'You already submitted a review for this order.'**
  String get reviewAlreadySubmitted;

  /// No description provided for @couldNotPublishReview.
  ///
  /// In en, this message translates to:
  /// **'Could not publish review: {message}'**
  String couldNotPublishReview(String message);

  /// No description provided for @couldNotOpenPicker.
  ///
  /// In en, this message translates to:
  /// **'Could not open picker: {message}'**
  String couldNotOpenPicker(String message);

  /// No description provided for @mapMovePinJob.
  ///
  /// In en, this message translates to:
  /// **'Move the map so the pin marks the job site.'**
  String get mapMovePinJob;

  /// No description provided for @mapMovePinProfile.
  ///
  /// In en, this message translates to:
  /// **'Move the map so the pin marks your spot.'**
  String get mapMovePinProfile;

  /// No description provided for @mapUseThisLocation.
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get mapUseThisLocation;

  /// No description provided for @mapAddressLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Address lookup failed: {message}'**
  String mapAddressLookupFailed(String message);

  /// No description provided for @mapNoAddressForPoint.
  ///
  /// In en, this message translates to:
  /// **'Could not read an address for this point. Try moving the map.'**
  String get mapNoAddressForPoint;

  /// No description provided for @mapNoCityCountryFound.
  ///
  /// In en, this message translates to:
  /// **'No city or country found. Try zooming in closer.'**
  String get mapNoCityCountryFound;

  /// No description provided for @pickLocationOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pick location on map'**
  String get pickLocationOnMap;

  /// No description provided for @mapPinConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Center the pin on your spot, then confirm.'**
  String get mapPinConfirmHint;

  /// No description provided for @mapOrType.
  ///
  /// In en, this message translates to:
  /// **'Map or type'**
  String get mapOrType;

  /// No description provided for @supportCommonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Common Questions'**
  String get supportCommonQuestions;

  /// No description provided for @supportLiveChat.
  ///
  /// In en, this message translates to:
  /// **'Live Chat'**
  String get supportLiveChat;

  /// No description provided for @supportProfileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile for support chat.'**
  String get supportProfileLoadFailed;

  /// No description provided for @supportLiveChatNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Live chat is not configured yet.'**
  String get supportLiveChatNotConfigured;

  /// No description provided for @supportTawkEnvHint.
  ///
  /// In en, this message translates to:
  /// **'Add TAWK_DIRECT_CHAT_LINK (and TAWK_DIRECT_CHAT_LINK_NL for Dutch) to your .env file. Set each widget\'s language in the Tawk dashboard. FAQ answers are still available in the first tab.'**
  String get supportTawkEnvHint;

  /// No description provided for @supportNoQuestionsYet.
  ///
  /// In en, this message translates to:
  /// **'No questions available yet.'**
  String get supportNoQuestionsYet;

  /// No description provided for @supportStillNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Still need help? Chat with us'**
  String get supportStillNeedHelp;

  /// No description provided for @pleaseEnterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get pleaseEnterValidAmount;

  /// No description provided for @depositSubmittedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Deposit submitted successfully!'**
  String get depositSubmittedSuccess;

  /// No description provided for @submitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get submitting;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @noDepositHistory.
  ///
  /// In en, this message translates to:
  /// **'No deposit history'**
  String get noDepositHistory;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get enterAmount;

  /// No description provided for @creditOrDebitCard.
  ///
  /// In en, this message translates to:
  /// **'Credit or Debit Card'**
  String get creditOrDebitCard;

  /// No description provided for @processingOrder.
  ///
  /// In en, this message translates to:
  /// **'We\'re processing\nyour Order'**
  String get processingOrder;

  /// No description provided for @stayTuned.
  ///
  /// In en, this message translates to:
  /// **'Stay tuned...'**
  String get stayTuned;

  /// No description provided for @chooseYourAction.
  ///
  /// In en, this message translates to:
  /// **'Choose your Action'**
  String get chooseYourAction;

  /// No description provided for @openGallery.
  ///
  /// In en, this message translates to:
  /// **'Open Gallery'**
  String get openGallery;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open File'**
  String get openFile;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @profileSetupCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile is successfully completed. You can make more changes after it\'s live.'**
  String get profileSetupCompleteBody;

  /// No description provided for @cancelJobConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Are You Sure Cancel Your\nJob Post!'**
  String get cancelJobConfirmTitle;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @cancelOrderWhy.
  ///
  /// In en, this message translates to:
  /// **'Why are you Cancel Order?'**
  String get cancelOrderWhy;

  /// No description provided for @enterReason.
  ///
  /// In en, this message translates to:
  /// **'Enter Reason'**
  String get enterReason;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @reviewSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get reviewSuccessTitle;

  /// No description provided for @reviewSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you so much you\'ve just publish your review'**
  String get reviewSuccessBody;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// No description provided for @transferTo.
  ///
  /// In en, this message translates to:
  /// **'Transfer To'**
  String get transferTo;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @orderCompleted.
  ///
  /// In en, this message translates to:
  /// **'Order Completed'**
  String get orderCompleted;

  /// No description provided for @detailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsLabel;

  /// No description provided for @profileUpdatedShort.
  ///
  /// In en, this message translates to:
  /// **'Profile updated!'**
  String get profileUpdatedShort;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @refreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshTooltip;

  /// No description provided for @noContractsYet.
  ///
  /// In en, this message translates to:
  /// **'No contracts yet'**
  String get noContractsYet;

  /// No description provided for @noContractsYetClientHint.
  ///
  /// In en, this message translates to:
  /// **'Hire someone on a job to start a contract here.'**
  String get noContractsYetClientHint;

  /// No description provided for @noContractsYetSellerHint.
  ///
  /// In en, this message translates to:
  /// **'Apply to jobs and get hired — contracts will show up here.'**
  String get noContractsYetSellerHint;

  /// No description provided for @noFilteredContractsHint.
  ///
  /// In en, this message translates to:
  /// **'Try another status filter, or clear filters to see all contracts.'**
  String get noFilteredContractsHint;

  /// No description provided for @noFilteredContracts.
  ///
  /// In en, this message translates to:
  /// **'No {status} contracts'**
  String noFilteredContracts(String status);

  /// No description provided for @contractOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get contractOverdue;

  /// No description provided for @deadlineDaysHoursLeft.
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h left'**
  String deadlineDaysHoursLeft(int days, int hours);

  /// No description provided for @deadlineHoursMinutesLeft.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m left'**
  String deadlineHoursMinutesLeft(int hours, int minutes);

  /// No description provided for @deadlineMinutesLeft.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m left'**
  String deadlineMinutesLeft(int minutes);

  /// No description provided for @contractStartedOn.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String contractStartedOn(String date);

  /// No description provided for @amountCaps.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT'**
  String get amountCaps;

  /// No description provided for @orderDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contract details'**
  String get orderDetailsTitle;

  /// No description provided for @orderIdHash.
  ///
  /// In en, this message translates to:
  /// **'Contract ID #{id}'**
  String orderIdHash(String id);

  /// No description provided for @sellerColon.
  ///
  /// In en, this message translates to:
  /// **'Freelancer:'**
  String get sellerColon;

  /// No description provided for @clientColon.
  ///
  /// In en, this message translates to:
  /// **'Client:'**
  String get clientColon;

  /// No description provided for @labelTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get labelTitle;

  /// No description provided for @labelServiceInfo.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get labelServiceInfo;

  /// No description provided for @labelDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get labelDuration;

  /// No description provided for @labelStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get labelStatus;

  /// No description provided for @labelRevisions.
  ///
  /// In en, this message translates to:
  /// **'Revisions'**
  String get labelRevisions;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Contract summary'**
  String get orderSummary;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @labelTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get labelTotal;

  /// No description provided for @deliveryDate.
  ///
  /// In en, this message translates to:
  /// **'Delivery date'**
  String get deliveryDate;

  /// No description provided for @readMoreSuffix.
  ///
  /// In en, this message translates to:
  /// **'..Read more'**
  String get readMoreSuffix;

  /// No description provided for @readLessSuffix.
  ///
  /// In en, this message translates to:
  /// **'..Read less'**
  String get readLessSuffix;

  /// No description provided for @closeAction.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeAction;

  /// No description provided for @contractCancelledSnack.
  ///
  /// In en, this message translates to:
  /// **'Contract cancelled'**
  String get contractCancelledSnack;

  /// No description provided for @contractKeptActive.
  ///
  /// In en, this message translates to:
  /// **'Contract kept active'**
  String get contractKeptActive;

  /// No description provided for @markJobComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark job complete'**
  String get markJobComplete;

  /// No description provided for @completingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Completing…'**
  String get completingEllipsis;

  /// No description provided for @markJobCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark this job complete?'**
  String get markJobCompleteTitle;

  /// No description provided for @markJobCompleteDeliveredBody.
  ///
  /// In en, this message translates to:
  /// **'You are confirming you received the work from {seller} through their delivery submission. The contract will close as completed and you can leave a review next.'**
  String markJobCompleteDeliveredBody(String seller);

  /// No description provided for @markJobCompleteManualBody.
  ///
  /// In en, this message translates to:
  /// **'You are about to close this contract as finished. Use this when you have received the deliverables from {seller} (for example via chat or files), even if they have not pressed \"Submit delivery\" yet.'**
  String markJobCompleteManualBody(String seller);

  /// No description provided for @notYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get notYet;

  /// No description provided for @yesCompleteJob.
  ///
  /// In en, this message translates to:
  /// **'Yes, complete job'**
  String get yesCompleteJob;

  /// No description provided for @jobMarkedCompleteThanks.
  ///
  /// In en, this message translates to:
  /// **'Job marked complete. Thank you!'**
  String get jobMarkedCompleteThanks;

  /// No description provided for @leaveReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave a review?'**
  String get leaveReviewTitle;

  /// No description provided for @leaveReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Reviews help other clients and reward great work.'**
  String get leaveReviewBody;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @couldNotCompleteJob.
  ///
  /// In en, this message translates to:
  /// **'Could not complete job: {message}'**
  String couldNotCompleteJob(String message);

  /// No description provided for @couldNotOpenReviewMissingSeller.
  ///
  /// In en, this message translates to:
  /// **'Could not open review (missing freelancer).'**
  String get couldNotOpenReviewMissingSeller;

  /// No description provided for @sellerSubmittedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Freelancer submitted delivery'**
  String get sellerSubmittedDelivery;

  /// No description provided for @yourDelivery.
  ///
  /// In en, this message translates to:
  /// **'Your delivery'**
  String get yourDelivery;

  /// No description provided for @deliveredCalloutBody.
  ///
  /// In en, this message translates to:
  /// **'Review what they sent. When you are happy with the result, tap Mark job complete below to close the contract. To chat with the freelancer, use the ⋮ menu at the top.'**
  String get deliveredCalloutBody;

  /// No description provided for @openContractCalloutBody.
  ///
  /// In en, this message translates to:
  /// **'Your freelancer must submit delivery before you can complete this contract. Use the Message button below to chat with your freelancer.'**
  String get openContractCalloutBody;

  /// No description provided for @cancellationRequestBannerBody.
  ///
  /// In en, this message translates to:
  /// **'{seller} asked to cancel this contract. You can approve or keep it active. If you do not respond within 48 hours, the contract stays active.'**
  String cancellationRequestBannerBody(String seller);

  /// No description provided for @respondUsingBanner.
  ///
  /// In en, this message translates to:
  /// **'Respond using the banner above.'**
  String get respondUsingBanner;

  /// No description provided for @reviewSubmittedForOrder.
  ///
  /// In en, this message translates to:
  /// **'You submitted a review for this order.'**
  String get reviewSubmittedForOrder;

  /// No description provided for @errorLoadingOrder.
  ///
  /// In en, this message translates to:
  /// **'Error loading order: {message}'**
  String errorLoadingOrder(String message);

  /// No description provided for @errorLoadingOrders.
  ///
  /// In en, this message translates to:
  /// **'Error loading orders: {message}'**
  String errorLoadingOrders(String message);

  /// No description provided for @onboardingNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get onboardingNotSet;

  /// No description provided for @onboardingAcknowledgedShort.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get onboardingAcknowledgedShort;

  /// No description provided for @onboardingAwaitingAck.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation'**
  String get onboardingAwaitingAck;

  /// No description provided for @theSeller.
  ///
  /// In en, this message translates to:
  /// **'the freelancer'**
  String get theSeller;

  /// No description provided for @roleSeller.
  ///
  /// In en, this message translates to:
  /// **'Freelancer'**
  String get roleSeller;

  /// No description provided for @roleClient.
  ///
  /// In en, this message translates to:
  /// **'Employer'**
  String get roleClient;

  /// No description provided for @cancellationRequestSent48h.
  ///
  /// In en, this message translates to:
  /// **'Cancellation request sent. Waiting for client response (48h).'**
  String get cancellationRequestSent48h;

  /// No description provided for @cancellationRequestWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Cancellation request withdrawn'**
  String get cancellationRequestWithdrawn;

  /// No description provided for @orderMarkedComplete.
  ///
  /// In en, this message translates to:
  /// **'Order marked complete'**
  String get orderMarkedComplete;

  /// No description provided for @withdrawingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Withdrawing…'**
  String get withdrawingEllipsis;

  /// No description provided for @requestCancel.
  ///
  /// In en, this message translates to:
  /// **'Request cancel'**
  String get requestCancel;

  /// No description provided for @completeOrder.
  ///
  /// In en, this message translates to:
  /// **'Complete Order'**
  String get completeOrder;

  /// No description provided for @waitingForClientApproval.
  ///
  /// In en, this message translates to:
  /// **'Waiting for client approval'**
  String get waitingForClientApproval;

  /// No description provided for @waitingForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Waiting for delivery'**
  String get waitingForDelivery;

  /// No description provided for @waitingForClientResponse.
  ///
  /// In en, this message translates to:
  /// **'Waiting for client response'**
  String get waitingForClientResponse;

  /// No description provided for @sellerCancellationPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Your cancellation request was sent. The client has up to 48 hours to approve or keep the contract active.'**
  String get sellerCancellationPendingBody;

  /// No description provided for @contractCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Contract cancelled'**
  String get contractCancelledTitle;

  /// No description provided for @viewFirstDayInstructions.
  ///
  /// In en, this message translates to:
  /// **'View first-day instructions'**
  String get viewFirstDayInstructions;

  /// No description provided for @readFirstDayInstructions.
  ///
  /// In en, this message translates to:
  /// **'Read first-day instructions'**
  String get readFirstDayInstructions;

  /// No description provided for @firstDayInstructionsSharedBody.
  ///
  /// In en, this message translates to:
  /// **'Your client shared site details, access, and contacts for this job.'**
  String get firstDayInstructionsSharedBody;

  /// No description provided for @openInstructions.
  ///
  /// In en, this message translates to:
  /// **'Open instructions'**
  String get openInstructions;

  /// No description provided for @errorLoadingApplications.
  ///
  /// In en, this message translates to:
  /// **'Error loading applications: {message}'**
  String errorLoadingApplications(String message);

  /// No description provided for @messageClientTooltip.
  ///
  /// In en, this message translates to:
  /// **'Message client'**
  String get messageClientTooltip;

  /// No description provided for @openAttendance.
  ///
  /// In en, this message translates to:
  /// **'Open attendance'**
  String get openAttendance;

  /// No description provided for @instructionsReadyTap.
  ///
  /// In en, this message translates to:
  /// **'Instructions ready, read here'**
  String get instructionsReadyTap;

  /// No description provided for @rateExperienceWithClient.
  ///
  /// In en, this message translates to:
  /// **'How would you rate your overall experience with this client?'**
  String get rateExperienceWithClient;

  /// No description provided for @postedThisContract.
  ///
  /// In en, this message translates to:
  /// **'Posted this contract'**
  String get postedThisContract;

  /// No description provided for @errorLoadingJobPosts.
  ///
  /// In en, this message translates to:
  /// **'Error loading job posts: {message}'**
  String errorLoadingJobPosts(String message);

  /// No description provided for @jobPostClosed.
  ///
  /// In en, this message translates to:
  /// **'Job post closed'**
  String get jobPostClosed;

  /// No description provided for @addFirstDayInstructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add first-day instructions?'**
  String get addFirstDayInstructionsTitle;

  /// No description provided for @addFirstDayInstructionsBody.
  ///
  /// In en, this message translates to:
  /// **'Share office location, building access, and site rules so your new hire knows what to do before day one.'**
  String get addFirstDayInstructionsBody;

  /// No description provided for @addInstructionsNow.
  ///
  /// In en, this message translates to:
  /// **'Add instructions now'**
  String get addInstructionsNow;

  /// No description provided for @sendLater.
  ///
  /// In en, this message translates to:
  /// **'Send later'**
  String get sendLater;

  /// No description provided for @contractNotFoundForHire.
  ///
  /// In en, this message translates to:
  /// **'Contract not found for this hire.'**
  String get contractNotFoundForHire;

  /// No description provided for @applicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Application rejected'**
  String get applicationRejected;

  /// No description provided for @hireFreelancerTitle.
  ///
  /// In en, this message translates to:
  /// **'Hire freelancer?'**
  String get hireFreelancerTitle;

  /// No description provided for @hireAction.
  ///
  /// In en, this message translates to:
  /// **'Hire'**
  String get hireAction;

  /// No description provided for @rejectApplicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject application?'**
  String get rejectApplicationTitle;

  /// No description provided for @rejectApplicationConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Reject {name}\'s application? This can\'t be undone.'**
  String rejectApplicationConfirmBody(String name);

  /// No description provided for @closeJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Close this job?'**
  String get closeJobTitle;

  /// No description provided for @closeJobConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This job will close to new applicants. Existing applications stay on your list.'**
  String get closeJobConfirmBody;

  /// No description provided for @closeJob.
  ///
  /// In en, this message translates to:
  /// **'Close job'**
  String get closeJob;

  /// No description provided for @attendanceSettingsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Attendance settings updated'**
  String get attendanceSettingsUpdated;

  /// No description provided for @jobPostedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Job posted successfully!'**
  String get jobPostedSuccess;

  /// No description provided for @pleaseEnterJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a job title'**
  String get pleaseEnterJobTitle;

  /// No description provided for @pleaseSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get pleaseSelectCategory;

  /// No description provided for @enterValidCategory.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid category'**
  String get enterValidCategory;

  /// No description provided for @pleaseEnterDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter a description'**
  String get pleaseEnterDescription;

  /// No description provided for @pleaseEnterLocation.
  ///
  /// In en, this message translates to:
  /// **'Please enter a location'**
  String get pleaseEnterLocation;

  /// No description provided for @createJobStepBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get createJobStepBasics;

  /// No description provided for @createJobStepDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get createJobStepDetails;

  /// No description provided for @createJobStepLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get createJobStepLocation;

  /// No description provided for @createJobStepBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get createJobStepBudget;

  /// No description provided for @createJobPostTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Job Post'**
  String get createJobPostTitle;

  /// No description provided for @shortJobTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Short title for the work'**
  String get shortJobTitleHint;

  /// No description provided for @categoryNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get categoryNameLabel;

  /// No description provided for @categoryNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Janitor, Baker, Waiter'**
  String get categoryNameHint;

  /// No description provided for @describeJobLabel.
  ///
  /// In en, this message translates to:
  /// **'Describe the job'**
  String get describeJobLabel;

  /// No description provided for @describeJobHint.
  ///
  /// In en, this message translates to:
  /// **'Scope, timeline, skills needed'**
  String get describeJobHint;

  /// No description provided for @workersNeeded.
  ///
  /// In en, this message translates to:
  /// **'Freelancers needed'**
  String get workersNeeded;

  /// No description provided for @workersNeededCardCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 freelancer needed} other{{count} freelancers needed}}'**
  String workersNeededCardCount(int count);

  /// No description provided for @openHiringNoLimit.
  ///
  /// In en, this message translates to:
  /// **'Open hiring — no set limit'**
  String get openHiringNoLimit;

  /// No description provided for @limitHiresToCount.
  ///
  /// In en, this message translates to:
  /// **'Limit hires to this count'**
  String get limitHiresToCount;

  /// No description provided for @budgetMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get budgetMinLabel;

  /// No description provided for @budgetMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get budgetMaxLabel;

  /// No description provided for @budgetMinHint.
  ///
  /// In en, this message translates to:
  /// **'Min (optional)'**
  String get budgetMinHint;

  /// No description provided for @budgetMaxHint.
  ///
  /// In en, this message translates to:
  /// **'Max (optional)'**
  String get budgetMaxHint;

  /// No description provided for @invalidBudgetAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid budget amount'**
  String get invalidBudgetAmount;

  /// No description provided for @budgetMaxBelowMin.
  ///
  /// In en, this message translates to:
  /// **'Maximum budget must be at least the minimum'**
  String get budgetMaxBelowMin;

  /// No description provided for @rateTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Rate type'**
  String get rateTypeLabel;

  /// No description provided for @budgetBasisFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed — total project'**
  String get budgetBasisFixed;

  /// No description provided for @budgetBasisPerHour.
  ///
  /// In en, this message translates to:
  /// **'Per hour'**
  String get budgetBasisPerHour;

  /// No description provided for @budgetBasisPerDay.
  ///
  /// In en, this message translates to:
  /// **'Per day'**
  String get budgetBasisPerDay;

  /// No description provided for @budgetBasisPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get budgetBasisPerMonth;

  /// No description provided for @postingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Posting…'**
  String get postingEllipsis;

  /// No description provided for @reviewAndPost.
  ///
  /// In en, this message translates to:
  /// **'Review & post'**
  String get reviewAndPost;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStep;

  /// No description provided for @maxJobSkillsSnackbar.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {max} skills.'**
  String maxJobSkillsSnackbar(int max);

  /// No description provided for @shiftTimesBothOrNeither.
  ///
  /// In en, this message translates to:
  /// **'Set both start and end time, or leave both empty.'**
  String get shiftTimesBothOrNeither;

  /// No description provided for @createJobBasicsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Title, category, skills, and job type.'**
  String get createJobBasicsSubtitle;

  /// No description provided for @createJobDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Describe the work and how many people you need.'**
  String get createJobDetailsSubtitle;

  /// No description provided for @createJobLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On-site or remote, and where the work happens.'**
  String get createJobLocationSubtitle;

  /// No description provided for @createJobBudgetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional pay range, then review and post.'**
  String get createJobBudgetSubtitle;

  /// No description provided for @savedAsCategory.
  ///
  /// In en, this message translates to:
  /// **'Saved as: {name}'**
  String savedAsCategory(String name);

  /// No description provided for @jobSkillsTagHint.
  ///
  /// In en, this message translates to:
  /// **'Tag skills freelancers need for this job (optional).'**
  String get jobSkillsTagHint;

  /// No description provided for @shiftSchedule.
  ///
  /// In en, this message translates to:
  /// **'Shift schedule'**
  String get shiftSchedule;

  /// No description provided for @shiftScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'Optional work hours (for example 06:00–15:00). Attendance can be recorded from 1 hour before to 1 hour after. If left empty, the full calendar day (UTC) is used.'**
  String get shiftScheduleHint;

  /// No description provided for @workDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Work date'**
  String get workDateLabel;

  /// No description provided for @optionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalLabel;

  /// No description provided for @shiftStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get shiftStartLabel;

  /// No description provided for @shiftEndLabel.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get shiftEndLabel;

  /// No description provided for @hiringSection.
  ///
  /// In en, this message translates to:
  /// **'Hiring'**
  String get hiringSection;

  /// No description provided for @numberToHire.
  ///
  /// In en, this message translates to:
  /// **'Number to hire'**
  String get numberToHire;

  /// No description provided for @noCapUntilCloseJob.
  ///
  /// In en, this message translates to:
  /// **'No cap until you close the job'**
  String get noCapUntilCloseJob;

  /// No description provided for @budgetAppliesAs.
  ///
  /// In en, this message translates to:
  /// **'Budget applies as'**
  String get budgetAppliesAs;

  /// No description provided for @reviewSection.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewSection;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @shiftLabel.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shiftLabel;

  /// No description provided for @workersLabel.
  ///
  /// In en, this message translates to:
  /// **'Freelancers'**
  String get workersLabel;

  /// No description provided for @noLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get noLimitLabel;

  /// No description provided for @locationOnSite.
  ///
  /// In en, this message translates to:
  /// **'On-site'**
  String get locationOnSite;

  /// No description provided for @locationRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get locationRemote;

  /// No description provided for @thisFreelancer.
  ///
  /// In en, this message translates to:
  /// **'this freelancer'**
  String get thisFreelancer;

  /// No description provided for @hireConfirmUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Accept {name}\'s application ({price})? The job stays open so you can hire more freelancers until you close it.'**
  String hireConfirmUnlimited(String name, String price);

  /// No description provided for @hireConfirmFillsAll.
  ///
  /// In en, this message translates to:
  /// **'Accept {name}\'s application ({price})? This fills your last hire spot ({filled} of {cap}). The job will close to new applicants. Other applications stay on your list as pending — reject them only if you do not want them.'**
  String hireConfirmFillsAll(String name, String price, int filled, int cap);

  /// No description provided for @hireConfirmRemaining.
  ///
  /// In en, this message translates to:
  /// **'Accept {name}\'s application ({price})? After this hire you will have {remaining} more open spots ({filled} of {cap} filled). Other pending applications stay open.'**
  String hireConfirmRemaining(
      String name, String price, int remaining, int filled, int cap);

  /// No description provided for @hiredJobFull.
  ///
  /// In en, this message translates to:
  /// **'Hired! This job is now full and closed to new applicants.'**
  String get hiredJobFull;

  /// No description provided for @hiredContractCreated.
  ///
  /// In en, this message translates to:
  /// **'Hired! Contract created.'**
  String get hiredContractCreated;

  /// No description provided for @jobPostFallback.
  ///
  /// In en, this message translates to:
  /// **'Job Post'**
  String get jobPostFallback;

  /// No description provided for @budgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budgetLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @areaLabel.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get areaLabel;

  /// No description provided for @applicationsCount.
  ///
  /// In en, this message translates to:
  /// **'Applications ({count})'**
  String applicationsCount(int count);

  /// No description provided for @messageFreelancerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Message freelancer'**
  String get messageFreelancerTooltip;

  /// No description provided for @attendanceQrShort.
  ///
  /// In en, this message translates to:
  /// **'Attendance QR'**
  String get attendanceQrShort;

  /// No description provided for @attendanceLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Turn on location so we can confirm you are at the job site.'**
  String get attendanceLocationRequired;

  /// No description provided for @attendanceJobSiteNotSet.
  ///
  /// In en, this message translates to:
  /// **'Job site not set'**
  String get attendanceJobSiteNotSet;

  /// No description provided for @attendanceTooFarFromSite.
  ///
  /// In en, this message translates to:
  /// **'You need to be at the job site to record attendance. Move closer and try again.'**
  String get attendanceTooFarFromSite;

  /// No description provided for @attendanceOutsideShiftWindow.
  ///
  /// In en, this message translates to:
  /// **'Outside shift window'**
  String get attendanceOutsideShiftWindow;

  /// No description provided for @attendanceShiftAlreadyComplete.
  ///
  /// In en, this message translates to:
  /// **'Already completed attendance for this shift'**
  String get attendanceShiftAlreadyComplete;

  /// No description provided for @attendanceShiftAlreadyCompleteMessage.
  ///
  /// In en, this message translates to:
  /// **'You already clocked in and out for this shift.'**
  String get attendanceShiftAlreadyCompleteMessage;

  /// No description provided for @attendanceAlreadyCheckedInThisShift.
  ///
  /// In en, this message translates to:
  /// **'Already checked in for this shift'**
  String get attendanceAlreadyCheckedInThisShift;

  /// No description provided for @attendanceAlreadyCheckedInThisShiftMessage.
  ///
  /// In en, this message translates to:
  /// **'You have already checked in for this shift.'**
  String get attendanceAlreadyCheckedInThisShiftMessage;

  /// No description provided for @attendanceAlreadyClockedOutThisShift.
  ///
  /// In en, this message translates to:
  /// **'Already clocked out for this shift'**
  String get attendanceAlreadyClockedOutThisShift;

  /// No description provided for @alreadyCheckedInThisShift.
  ///
  /// In en, this message translates to:
  /// **'Already checked in for this shift'**
  String get alreadyCheckedInThisShift;

  /// No description provided for @readyForShiftCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Ready for shift check-in'**
  String get readyForShiftCheckIn;

  /// No description provided for @notClockedInThisShift.
  ///
  /// In en, this message translates to:
  /// **'Not clocked in for this shift'**
  String get notClockedInThisShift;

  /// No description provided for @attendanceQrOnceShiftHint.
  ///
  /// In en, this message translates to:
  /// **'This job uses one check-in scan per shift (no clock-out scan).'**
  String get attendanceQrOnceShiftHint;

  /// No description provided for @checkInForThisShift.
  ///
  /// In en, this message translates to:
  /// **'Check in for this shift'**
  String get checkInForThisShift;

  /// No description provided for @jobSitePinRequiredForQr.
  ///
  /// In en, this message translates to:
  /// **'Pin the job site on the map for QR attendance'**
  String get jobSitePinRequiredForQr;

  /// No description provided for @jobSitePinRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Job site pin required'**
  String get jobSitePinRequiredTitle;

  /// No description provided for @jobSitePinRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'QR attendance only works on-site. Set a map pin for this job before showing the QR code.'**
  String get jobSitePinRequiredBody;

  /// No description provided for @setMapPin.
  ///
  /// In en, this message translates to:
  /// **'Set map pin'**
  String get setMapPin;

  /// No description provided for @jobSitePinPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Job site pin'**
  String get jobSitePinPickerTitle;

  /// No description provided for @pinOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pin on map'**
  String get pinOnMap;

  /// No description provided for @changeMapPin.
  ///
  /// In en, this message translates to:
  /// **'Change map pin'**
  String get changeMapPin;

  /// No description provided for @stepProgressWithLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total} · {label}'**
  String stepProgressWithLabel(int current, int total, String label);

  /// No description provided for @totalJobPostCount.
  ///
  /// In en, this message translates to:
  /// **'Total Job Post ({count})'**
  String totalJobPostCount(int count);

  /// No description provided for @applicationsSection.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applicationsSection;

  /// No description provided for @rejectApplication.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectApplication;

  /// No description provided for @freelancerDefault.
  ///
  /// In en, this message translates to:
  /// **'Freelancer'**
  String get freelancerDefault;

  /// No description provided for @submitOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get submitOfferTitle;

  /// No description provided for @applyAtClientRate.
  ///
  /// In en, this message translates to:
  /// **'Apply at client\'s rate'**
  String get applyAtClientRate;

  /// No description provided for @agreeToClientRate.
  ///
  /// In en, this message translates to:
  /// **'Agree to\nclient\'s rate'**
  String get agreeToClientRate;

  /// No description provided for @customBid.
  ///
  /// In en, this message translates to:
  /// **'Custom\nbid'**
  String get customBid;

  /// No description provided for @offerNoPostedRateWarning.
  ///
  /// In en, this message translates to:
  /// **'This job has no posted rate to agree to. Enter a custom amount instead.'**
  String get offerNoPostedRateWarning;

  /// No description provided for @offerSentAtPostedRate.
  ///
  /// In en, this message translates to:
  /// **'Application sent at client\'s posted rate'**
  String get offerSentAtPostedRate;

  /// No description provided for @offerSentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your application has been sent'**
  String get offerSentSuccess;

  /// No description provided for @successTitle.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get successTitle;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @chatLoadTimeout.
  ///
  /// In en, this message translates to:
  /// **'Loading took too long. Check your connection and try again.'**
  String get chatLoadTimeout;

  /// No description provided for @chatLoadFailedHint.
  ///
  /// In en, this message translates to:
  /// **'We could not load your conversations. Check your connection and try again.'**
  String get chatLoadFailedHint;

  /// No description provided for @headsUp.
  ///
  /// In en, this message translates to:
  /// **'Heads up'**
  String get headsUp;

  /// No description provided for @youAreOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Some actions may not work.'**
  String get youAreOffline;

  /// No description provided for @applyWithoutCounterBody.
  ///
  /// In en, this message translates to:
  /// **'You are applying at the client\'s posted rate. They will see your application at that rate.'**
  String get applyWithoutCounterBody;

  /// No description provided for @clientPostedRate.
  ///
  /// In en, this message translates to:
  /// **'Client\'s posted rate'**
  String get clientPostedRate;

  /// No description provided for @yourApplicationAmount.
  ///
  /// In en, this message translates to:
  /// **'Your application: {amount}'**
  String yourApplicationAmount(String amount);

  /// No description provided for @customBidIntroWithBudget.
  ///
  /// In en, this message translates to:
  /// **'Enter your own price if you want to ask for a different amount than the client\'s budget.'**
  String get customBidIntroWithBudget;

  /// No description provided for @customBidIntroNoBudget.
  ///
  /// In en, this message translates to:
  /// **'This job has no posted budget — enter the amount you are asking for.'**
  String get customBidIntroNoBudget;

  /// No description provided for @clientPostedPrefix.
  ///
  /// In en, this message translates to:
  /// **'Client posted: {amount}'**
  String clientPostedPrefix(String amount);

  /// No description provided for @yourOfferAmount.
  ///
  /// In en, this message translates to:
  /// **'Your application amount'**
  String get yourOfferAmount;

  /// No description provided for @enterYourBid.
  ///
  /// In en, this message translates to:
  /// **'Enter your price'**
  String get enterYourBid;

  /// No description provided for @quoteAsLabel.
  ///
  /// In en, this message translates to:
  /// **'Quote as'**
  String get quoteAsLabel;

  /// No description provided for @quoteTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get quoteTotal;

  /// No description provided for @quotePerHour.
  ///
  /// In en, this message translates to:
  /// **'/ hour'**
  String get quotePerHour;

  /// No description provided for @quotePerDay.
  ///
  /// In en, this message translates to:
  /// **'/ day'**
  String get quotePerDay;

  /// No description provided for @quotePerMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get quotePerMonth;

  /// No description provided for @offerMessageOptional.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get offerMessageOptional;

  /// No description provided for @offerMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Optional note for the client…'**
  String get offerMessageHint;

  /// No description provided for @offerMessageMinHint.
  ///
  /// In en, this message translates to:
  /// **'If you include a message, use at least {count} characters'**
  String offerMessageMinHint(int count);

  /// No description provided for @offerMessageMinChars.
  ///
  /// In en, this message translates to:
  /// **'Please write at least {count} characters in your message'**
  String offerMessageMinChars(int count);

  /// No description provided for @offerMessageCharCount.
  ///
  /// In en, this message translates to:
  /// **'{current} / {min} characters minimum'**
  String offerMessageCharCount(int current, int min);

  /// No description provided for @findJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Jobs'**
  String get findJobsTitle;

  /// No description provided for @couldNotLoadSkillsFilter.
  ///
  /// In en, this message translates to:
  /// **'Could not load skills filter. Pull to refresh later.'**
  String get couldNotLoadSkillsFilter;

  /// No description provided for @buyerRequestDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Job details'**
  String get buyerRequestDetailsTitle;

  /// No description provided for @submitOfferAction.
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get submitOfferAction;

  /// No description provided for @cannotSubmitApplication.
  ///
  /// In en, this message translates to:
  /// **'Cannot apply'**
  String get cannotSubmitApplication;

  /// No description provided for @applicationsReceived.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applicationsReceived;

  /// No description provided for @offersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} applications'**
  String offersCount(int count);

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationLabel;

  /// No description provided for @ellipsisBusy.
  ///
  /// In en, this message translates to:
  /// **'…'**
  String get ellipsisBusy;

  /// No description provided for @couldNotOpenChatWithDetail.
  ///
  /// In en, this message translates to:
  /// **'Could not open chat: {message}'**
  String couldNotOpenChatWithDetail(String message);

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @filterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get filterClear;

  /// No description provided for @filterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get filterApply;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @deliverOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Deliver work'**
  String get deliverOrderTitle;

  /// No description provided for @pleaseDescribeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Please describe your delivery'**
  String get pleaseDescribeDelivery;

  /// No description provided for @orderDeliveredSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order delivered successfully!'**
  String get orderDeliveredSuccess;

  /// No description provided for @maxSize1Gb.
  ///
  /// In en, this message translates to:
  /// **'Max size 1 GB'**
  String get maxSize1Gb;

  /// No description provided for @addCustomSkill.
  ///
  /// In en, this message translates to:
  /// **'Add custom skill'**
  String get addCustomSkill;

  /// No description provided for @skillAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'You already added \"{skill}\"'**
  String skillAlreadyAdded(String skill);

  /// No description provided for @bidOfferLabel.
  ///
  /// In en, this message translates to:
  /// **'Application price'**
  String get bidOfferLabel;

  /// No description provided for @counterOfferLabel.
  ///
  /// In en, this message translates to:
  /// **'Counter offer'**
  String get counterOfferLabel;

  /// No description provided for @counterOfferAction.
  ///
  /// In en, this message translates to:
  /// **'Counter offer'**
  String get counterOfferAction;

  /// No description provided for @counterOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Send counter offer'**
  String get counterOfferTitle;

  /// No description provided for @counterOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Propose a different rate. This updates the application amount before you hire.'**
  String get counterOfferBody;

  /// No description provided for @counterOfferAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Proposed amount'**
  String get counterOfferAmountHint;

  /// No description provided for @counterOfferNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Optional note for the freelancer'**
  String get counterOfferNoteHint;

  /// No description provided for @counterOfferSent.
  ///
  /// In en, this message translates to:
  /// **'Counter offer sent'**
  String get counterOfferSent;

  /// No description provided for @threadContextTitle.
  ///
  /// In en, this message translates to:
  /// **'Related work'**
  String get threadContextTitle;

  /// No description provided for @threadContextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active jobs and contracts with this person'**
  String get threadContextSubtitle;

  /// No description provided for @threadContextRelatedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} related items'**
  String threadContextRelatedCount(int count);

  /// No description provided for @threadContextLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading related work…'**
  String get threadContextLoading;

  /// No description provided for @chatFilterApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get chatFilterApplications;

  /// No description provided for @chatFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get chatFilterActive;

  /// No description provided for @chatFilterPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get chatFilterPast;

  /// No description provided for @chatTagApplication.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get chatTagApplication;

  /// No description provided for @chatTagActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get chatTagActive;

  /// No description provided for @chatTagPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get chatTagPast;

  /// No description provided for @noChatsInFilter.
  ///
  /// In en, this message translates to:
  /// **'No chats in this filter'**
  String get noChatsInFilter;

  /// No description provided for @noChatsInFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Try another filter or start a conversation from a profile'**
  String get noChatsInFilterHint;

  /// No description provided for @proposalCaps.
  ///
  /// In en, this message translates to:
  /// **'APPLICATION'**
  String get proposalCaps;

  /// No description provided for @labelColon.
  ///
  /// In en, this message translates to:
  /// **':'**
  String get labelColon;

  /// No description provided for @requiredFieldMark.
  ///
  /// In en, this message translates to:
  /// **'*'**
  String get requiredFieldMark;

  /// No description provided for @writeReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Write review'**
  String get writeReviewAction;

  /// No description provided for @deliveryDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Days'**
  String deliveryDaysCount(int count);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @jobAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Job alerts'**
  String get jobAlertsTitle;

  /// No description provided for @jobAlertNew.
  ///
  /// In en, this message translates to:
  /// **'New alert'**
  String get jobAlertNew;

  /// No description provided for @jobAlertEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit alert'**
  String get jobAlertEdit;

  /// No description provided for @jobAlertsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Save rules for skills and distance. We will notify you when matching jobs are posted.'**
  String get jobAlertsEmpty;

  /// No description provided for @jobAlertUntitled.
  ///
  /// In en, this message translates to:
  /// **'Job alert'**
  String get jobAlertUntitled;

  /// No description provided for @jobAlertDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete alert?'**
  String get jobAlertDeleteTitle;

  /// No description provided for @jobAlertDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'You will no longer get notifications for this rule.'**
  String get jobAlertDeleteMessage;

  /// No description provided for @jobAlertMatchesAllJobs.
  ///
  /// In en, this message translates to:
  /// **'All open jobs'**
  String get jobAlertMatchesAllJobs;

  /// No description provided for @jobAlertAnyDistance.
  ///
  /// In en, this message translates to:
  /// **'Any distance'**
  String get jobAlertAnyDistance;

  /// No description provided for @jobAlertIncludesRemote.
  ///
  /// In en, this message translates to:
  /// **'Includes remote'**
  String get jobAlertIncludesRemote;

  /// No description provided for @jobAlertWithinKm.
  ///
  /// In en, this message translates to:
  /// **'Within {km} km'**
  String jobAlertWithinKm(int km);

  /// No description provided for @jobAlertCategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} categories'**
  String jobAlertCategoriesCount(int count);

  /// No description provided for @jobAlertNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Alert name (optional)'**
  String get jobAlertNameLabel;

  /// No description provided for @jobAlertNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Plumber near me'**
  String get jobAlertNameHint;

  /// No description provided for @jobAlertEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications on'**
  String get jobAlertEnabled;

  /// No description provided for @jobAlertSkillsSection.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get jobAlertSkillsSection;

  /// No description provided for @jobAlertAddSkill.
  ///
  /// In en, this message translates to:
  /// **'Add skill'**
  String get jobAlertAddSkill;

  /// No description provided for @jobAlertCategoriesSection.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get jobAlertCategoriesSection;

  /// No description provided for @jobAlertAnyCategory.
  ///
  /// In en, this message translates to:
  /// **'Any category'**
  String get jobAlertAnyCategory;

  /// No description provided for @jobAlertPickCategories.
  ///
  /// In en, this message translates to:
  /// **'Choose categories'**
  String get jobAlertPickCategories;

  /// No description provided for @jobAlertJobTypeSection.
  ///
  /// In en, this message translates to:
  /// **'Job type'**
  String get jobAlertJobTypeSection;

  /// No description provided for @jobAlertLocationSection.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get jobAlertLocationSection;

  /// No description provided for @jobAlertLocationSet.
  ///
  /// In en, this message translates to:
  /// **'Location saved for distance'**
  String get jobAlertLocationSet;

  /// No description provided for @jobAlertLocationMissing.
  ///
  /// In en, this message translates to:
  /// **'Pick your location on the map to use distance alerts.'**
  String get jobAlertLocationMissing;

  /// No description provided for @jobAlertLimitDistance.
  ///
  /// In en, this message translates to:
  /// **'Limit to nearby jobs'**
  String get jobAlertLimitDistance;

  /// No description provided for @jobAlertIncludeRemote.
  ///
  /// In en, this message translates to:
  /// **'Include remote jobs'**
  String get jobAlertIncludeRemote;

  /// No description provided for @jobAlertNeedProfileLocation.
  ///
  /// In en, this message translates to:
  /// **'Pick your location on the map before using a distance limit.'**
  String get jobAlertNeedProfileLocation;

  /// No description provided for @jobAlertSaveFromFilter.
  ///
  /// In en, this message translates to:
  /// **'Save as job alert'**
  String get jobAlertSaveFromFilter;

  /// No description provided for @jobAlertsAppBarTooltip.
  ///
  /// In en, this message translates to:
  /// **'Job alerts'**
  String get jobAlertsAppBarTooltip;

  /// No description provided for @workTrustSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Verified work'**
  String get workTrustSectionTitle;

  /// No description provided for @workTrustSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Counts come from completed on-site contracts and attendance check-ins on HupWorks—not paid badges.'**
  String get workTrustSectionSubtitle;

  /// No description provided for @workTrustStatCompletedOnsite.
  ///
  /// In en, this message translates to:
  /// **'Completed on-site'**
  String get workTrustStatCompletedOnsite;

  /// No description provided for @workTrustStatVerifiedCheckins.
  ///
  /// In en, this message translates to:
  /// **'Verified check-ins'**
  String get workTrustStatVerifiedCheckins;

  /// No description provided for @workTrustStatVerifiedDays.
  ///
  /// In en, this message translates to:
  /// **'Verified days'**
  String get workTrustStatVerifiedDays;

  /// No description provided for @workTrustHighlightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent on-site work'**
  String get workTrustHighlightsTitle;

  /// No description provided for @workTrustAttendanceVerifiedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Attendance recorded for this job'**
  String get workTrustAttendanceVerifiedTooltip;

  /// No description provided for @workTrustCompletedMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'{month} {year}'**
  String workTrustCompletedMonthLabel(String month, int year);

  /// No description provided for @tapSetBirthDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Tap to set your birth date (required)'**
  String get tapSetBirthDateRequired;

  /// No description provided for @ageBirthDateStaysPrivate.
  ///
  /// In en, this message translates to:
  /// **'Age {age} (birth date stays private)'**
  String ageBirthDateStaysPrivate(int age);

  /// No description provided for @pleaseSetDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Please set your date of birth'**
  String get pleaseSetDateOfBirth;

  /// No description provided for @pleaseUploadClearProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Please upload a clear profile photo'**
  String get pleaseUploadClearProfilePhoto;

  /// No description provided for @pleaseUploadIdSelfie.
  ///
  /// In en, this message translates to:
  /// **'Please upload a selfie holding your ID'**
  String get pleaseUploadIdSelfie;

  /// No description provided for @leaveSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave setup?'**
  String get leaveSetupTitle;

  /// No description provided for @leaveSetupMessage.
  ///
  /// In en, this message translates to:
  /// **'Log in again anytime to continue.'**
  String get leaveSetupMessage;

  /// No description provided for @requiredDetails.
  ///
  /// In en, this message translates to:
  /// **'Required details'**
  String get requiredDetails;

  /// No description provided for @requiredDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Job title and age help clients trust your profile. Your name comes from signup.'**
  String get requiredDetailsHint;

  /// No description provided for @ageDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Age / date of birth'**
  String get ageDateOfBirth;

  /// No description provided for @ageShownBirthPrivate.
  ///
  /// In en, this message translates to:
  /// **'Your age is shown on your profile. Birth date stays private.'**
  String get ageShownBirthPrivate;

  /// No description provided for @optionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Optional details'**
  String get optionalDetails;

  /// No description provided for @optionalDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'You can skip these and fill them later in Edit Profile.'**
  String get optionalDetailsHint;

  /// No description provided for @profilePhotoGuidelineHint.
  ///
  /// In en, this message translates to:
  /// **'A clear front-facing photo helps verification. Prefer a plain white background.'**
  String get profilePhotoGuidelineHint;

  /// No description provided for @photoDoLabel.
  ///
  /// In en, this message translates to:
  /// **'Do: front face, clear bg'**
  String get photoDoLabel;

  /// No description provided for @photoDontLabel.
  ///
  /// In en, this message translates to:
  /// **'Don\'t: side view / shades'**
  String get photoDontLabel;

  /// No description provided for @photoTipFaceCamera.
  ///
  /// In en, this message translates to:
  /// **'Face the camera directly (not a side view)'**
  String get photoTipFaceCamera;

  /// No description provided for @photoTipBackground.
  ///
  /// In en, this message translates to:
  /// **'Plain / white background, even lighting'**
  String get photoTipBackground;

  /// No description provided for @photoTipNoAccessories.
  ///
  /// In en, this message translates to:
  /// **'No sunglasses, hat, or heavy filters'**
  String get photoTipNoAccessories;

  /// No description provided for @photoTipShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders visible; one person only'**
  String get photoTipShoulders;

  /// No description provided for @identityVerification.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get identityVerification;

  /// No description provided for @identityVerificationSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Upload a selfie holding your government ID next to your face. An admin will review your selfie with ID separately from your profile photo — you will see “pending” until each is accepted.'**
  String get identityVerificationSetupHint;

  /// No description provided for @idDoLabel.
  ///
  /// In en, this message translates to:
  /// **'Do: face + ID clear'**
  String get idDoLabel;

  /// No description provided for @idDontLabel.
  ///
  /// In en, this message translates to:
  /// **'Don\'t: cover ID / glare'**
  String get idDontLabel;

  /// No description provided for @idTipHoldNextToFace.
  ///
  /// In en, this message translates to:
  /// **'Hold ID next to your face — both fully visible'**
  String get idTipHoldNextToFace;

  /// No description provided for @idTipGoodLighting.
  ///
  /// In en, this message translates to:
  /// **'Good lighting; avoid glare on the ID'**
  String get idTipGoodLighting;

  /// No description provided for @idTipFourCorners.
  ///
  /// In en, this message translates to:
  /// **'All four corners of the ID visible; fingers on edges only'**
  String get idTipFourCorners;

  /// No description provided for @idTipNoAccessories.
  ///
  /// In en, this message translates to:
  /// **'No hat, sunglasses, or filters'**
  String get idTipNoAccessories;

  /// No description provided for @uploadIdFaceSelfie.
  ///
  /// In en, this message translates to:
  /// **'Upload ID + face selfie'**
  String get uploadIdFaceSelfie;

  /// No description provided for @submittedPendingAdminReview.
  ///
  /// In en, this message translates to:
  /// **'Submitted — pending admin review'**
  String get submittedPendingAdminReview;

  /// No description provided for @updateAndSubmitForReview.
  ///
  /// In en, this message translates to:
  /// **'Update & submit for review'**
  String get updateAndSubmitForReview;

  /// No description provided for @submitForReview.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get submitForReview;

  /// No description provided for @faceIdPendingHint.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID is submitted but not accepted yet (+50 points after accept). Profile photo is reviewed separately.'**
  String get faceIdPendingHint;

  /// No description provided for @faceIdVerifiedHint.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID accepted. Replacing this selfie resets only the selfie with ID review.'**
  String get faceIdVerifiedHint;

  /// No description provided for @selfieWithId.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID'**
  String get selfieWithId;

  /// No description provided for @selfieWithIdHint.
  ///
  /// In en, this message translates to:
  /// **'Hold your government ID next to your face. An admin will review this later.'**
  String get selfieWithIdHint;

  /// No description provided for @yourSubmittedPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your submitted photo'**
  String get yourSubmittedPhoto;

  /// No description provided for @newPhotoSelectedTapToChange.
  ///
  /// In en, this message translates to:
  /// **'New photo selected — tap to change'**
  String get newPhotoSelectedTapToChange;

  /// No description provided for @tapToChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to change photo'**
  String get tapToChangePhoto;

  /// No description provided for @trustScoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{score}/100 trust score'**
  String trustScoreSubtitle(int score);

  /// No description provided for @fullyVerified.
  ///
  /// In en, this message translates to:
  /// **'Fully verified'**
  String get fullyVerified;

  /// No description provided for @awaitingAdminReview.
  ///
  /// In en, this message translates to:
  /// **'Awaiting admin review'**
  String get awaitingAdminReview;

  /// No description provided for @completeVerification.
  ///
  /// In en, this message translates to:
  /// **'Complete verification'**
  String get completeVerification;

  /// No description provided for @verificationScoreHint.
  ///
  /// In en, this message translates to:
  /// **'Profile photo and selfie with ID are reviewed separately (50 points each).'**
  String get verificationScoreHint;

  /// No description provided for @profilePhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profilePhotoLabel;

  /// No description provided for @faceIdSelfieLabel.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID'**
  String get faceIdSelfieLabel;

  /// No description provided for @acceptedByAdmin.
  ///
  /// In en, this message translates to:
  /// **'Accepted by admin'**
  String get acceptedByAdmin;

  /// No description provided for @rejectedPleaseUpdatePhoto.
  ///
  /// In en, this message translates to:
  /// **'Rejected — please update photo'**
  String get rejectedPleaseUpdatePhoto;

  /// No description provided for @rejectedPleaseUpdateSelfie.
  ///
  /// In en, this message translates to:
  /// **'Rejected — please update selfie'**
  String get rejectedPleaseUpdateSelfie;

  /// No description provided for @submittedAwaitingAdmin.
  ///
  /// In en, this message translates to:
  /// **'Submitted — awaiting admin'**
  String get submittedAwaitingAdmin;

  /// No description provided for @notUploadedYet.
  ///
  /// In en, this message translates to:
  /// **'Not uploaded yet'**
  String get notUploadedYet;

  /// No description provided for @statusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get statusVerified;

  /// No description provided for @notVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get notVerified;

  /// No description provided for @uploadFileOrImage.
  ///
  /// In en, this message translates to:
  /// **'Upload File or Image'**
  String get uploadFileOrImage;

  /// No description provided for @tapToAttachFile.
  ///
  /// In en, this message translates to:
  /// **'Tap to attach a file'**
  String get tapToAttachFile;

  /// No description provided for @describeDeliveryDetails.
  ///
  /// In en, this message translates to:
  /// **'Describe your delivery in details'**
  String get describeDeliveryDetails;

  /// No description provided for @enterDeliveryDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your delivery details...'**
  String get enterDeliveryDetailsHint;

  /// No description provided for @filterJobs.
  ///
  /// In en, this message translates to:
  /// **'Filter jobs'**
  String get filterJobs;

  /// No description provided for @matchJobsWithSkills.
  ///
  /// In en, this message translates to:
  /// **'Match jobs tagged with these skills.'**
  String get matchJobsWithSkills;

  /// No description provided for @searchJobTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Search job title...'**
  String get searchJobTitleHint;

  /// No description provided for @onSiteOnly.
  ///
  /// In en, this message translates to:
  /// **'On-site only'**
  String get onSiteOnly;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @jobsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 job} other{{count} jobs}}'**
  String jobsCount(int count);

  /// No description provided for @noOpenJobsRightNow.
  ///
  /// In en, this message translates to:
  /// **'No open jobs right now'**
  String get noOpenJobsRightNow;

  /// No description provided for @noOpenJobsRightNowHint.
  ///
  /// In en, this message translates to:
  /// **'Check back soon, or set a job alert to get notified when matching work is posted.'**
  String get noOpenJobsRightNowHint;

  /// No description provided for @noJobsMatchFilters.
  ///
  /// In en, this message translates to:
  /// **'No jobs match your filters'**
  String get noJobsMatchFilters;

  /// No description provided for @tryAdjustingFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting category, job type, distance, or remote.'**
  String get tryAdjustingFilters;

  /// No description provided for @leaveDeliveryDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave with draft?'**
  String get leaveDeliveryDraftTitle;

  /// No description provided for @leaveDeliveryDraftMessage.
  ///
  /// In en, this message translates to:
  /// **'Your delivery message and attachment won’t be saved if you leave.'**
  String get leaveDeliveryDraftMessage;

  /// No description provided for @leaveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leaveAnyway;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get chooseFile;

  /// No description provided for @attachmentTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File exceeds the 1 GB limit'**
  String get attachmentTooLarge;

  /// No description provided for @searchApplicationsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by job title...'**
  String get searchApplicationsHint;

  /// No description provided for @statusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get statusWithdrawn;

  /// No description provided for @withdrawApplication.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdrawApplication;

  /// No description provided for @withdrawApplicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw application?'**
  String get withdrawApplicationTitle;

  /// No description provided for @withdrawApplicationConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The employer will no longer see this as a pending application. You can apply again later.'**
  String get withdrawApplicationConfirmBody;

  /// No description provided for @applicationWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Application withdrawn'**
  String get applicationWithdrawn;

  /// No description provided for @noFilteredApplications.
  ///
  /// In en, this message translates to:
  /// **'No applications match'**
  String get noFilteredApplications;

  /// No description provided for @noFilteredApplicationsHint.
  ///
  /// In en, this message translates to:
  /// **'Try another status or clear your search.'**
  String get noFilteredApplicationsHint;

  /// No description provided for @trustScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Trust score'**
  String get trustScoreLabel;

  /// No description provided for @genderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderLabel;

  /// No description provided for @notificationMissingLink.
  ///
  /// In en, this message translates to:
  /// **'This notification has no linked item.'**
  String get notificationMissingLink;

  /// No description provided for @notificationUnableToOpen.
  ///
  /// In en, this message translates to:
  /// **'Unable to open this notification.'**
  String get notificationUnableToOpen;

  /// No description provided for @notificationOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open: {detail}'**
  String notificationOpenFailed(String detail);

  /// No description provided for @notificationContractUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Contract no longer available.'**
  String get notificationContractUnavailable;

  /// No description provided for @notificationApplicationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Application no longer available.'**
  String get notificationApplicationUnavailable;

  /// No description provided for @notificationJobNotFound.
  ///
  /// In en, this message translates to:
  /// **'Job post not found.'**
  String get notificationJobNotFound;

  /// No description provided for @noFavouritesYetHint.
  ///
  /// In en, this message translates to:
  /// **'Browse open jobs and tap the bookmark to save them here.'**
  String get noFavouritesYetHint;

  /// No description provided for @noNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'Updates about jobs, contracts, and messages will show up here.'**
  String get noNotificationsHint;

  /// No description provided for @noJobAlertsYet.
  ///
  /// In en, this message translates to:
  /// **'No job alerts yet'**
  String get noJobAlertsYet;

  /// No description provided for @totalOrders.
  ///
  /// In en, this message translates to:
  /// **'Total orders'**
  String get totalOrders;

  /// No description provided for @employerVerification.
  ///
  /// In en, this message translates to:
  /// **'Employer verification'**
  String get employerVerification;

  /// No description provided for @employerVerifyUpgradeHint.
  ///
  /// In en, this message translates to:
  /// **'Employer verification is required to post jobs. Verify with a personal ID or company documents; once an admin approves it you can post jobs and get a Verified employer badge.'**
  String get employerVerifyUpgradeHint;

  /// No description provided for @chooseVerificationPath.
  ///
  /// In en, this message translates to:
  /// **'Choose how to verify'**
  String get chooseVerificationPath;

  /// No description provided for @personalIdPath.
  ///
  /// In en, this message translates to:
  /// **'Personal ID'**
  String get personalIdPath;

  /// No description provided for @companyDocPath.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get companyDocPath;

  /// No description provided for @companyDetails.
  ///
  /// In en, this message translates to:
  /// **'Company details'**
  String get companyDetails;

  /// No description provided for @companyName.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get companyName;

  /// No description provided for @companyNameHint.
  ///
  /// In en, this message translates to:
  /// **'Legal or trading name'**
  String get companyNameHint;

  /// No description provided for @companyRegistrationOptional.
  ///
  /// In en, this message translates to:
  /// **'Registration number (optional)'**
  String get companyRegistrationOptional;

  /// No description provided for @companyRegistrationHint.
  ///
  /// In en, this message translates to:
  /// **'KvK / CR / tax ID'**
  String get companyRegistrationHint;

  /// No description provided for @companyWebsiteOptional.
  ///
  /// In en, this message translates to:
  /// **'Website (optional)'**
  String get companyWebsiteOptional;

  /// No description provided for @companyDocUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Company registration document'**
  String get companyDocUploadTitle;

  /// No description provided for @companyDocUploadHint.
  ///
  /// In en, this message translates to:
  /// **'Upload a clear photo of your business registration certificate.'**
  String get companyDocUploadHint;

  /// No description provided for @uploadCompanyDoc.
  ///
  /// In en, this message translates to:
  /// **'Upload company document'**
  String get uploadCompanyDoc;

  /// No description provided for @pleaseUploadCompanyDoc.
  ///
  /// In en, this message translates to:
  /// **'Please upload a company registration document'**
  String get pleaseUploadCompanyDoc;

  /// No description provided for @pleaseEnterCompanyName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your company name'**
  String get pleaseEnterCompanyName;

  /// No description provided for @completeProfileToPostJob.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile to post a job'**
  String get completeProfileToPostJob;

  /// No description provided for @completeProfileToPostJobHint.
  ///
  /// In en, this message translates to:
  /// **'Add these details so freelancers can trust your listing.'**
  String get completeProfileToPostJobHint;

  /// No description provided for @employerStandingNew.
  ///
  /// In en, this message translates to:
  /// **'New employer'**
  String get employerStandingNew;

  /// No description provided for @employerStandingActive.
  ///
  /// In en, this message translates to:
  /// **'Active hirer'**
  String get employerStandingActive;

  /// No description provided for @employerStandingTrusted.
  ///
  /// In en, this message translates to:
  /// **'Trusted hirer'**
  String get employerStandingTrusted;

  /// No description provided for @employerStandingEstablished.
  ///
  /// In en, this message translates to:
  /// **'Established hirer'**
  String get employerStandingEstablished;

  /// No description provided for @employerStandingHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No completed paid hires yet} =1{1 completed paid hire} other{{count} completed paid hires}}'**
  String employerStandingHint(int count);

  /// No description provided for @verifiedEmployer.
  ///
  /// In en, this message translates to:
  /// **'Verified employer'**
  String get verifiedEmployer;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove your profile and data'**
  String get deleteAccountSubtitle;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Open jobs and contracts involving you will be cancelled. Type DELETE to confirm.'**
  String get deleteAccountConfirmBody;

  /// No description provided for @deleteAccountConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE'**
  String get deleteAccountConfirmHint;

  /// No description provided for @deleteAccountConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteAccountConfirmAction;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get deleteAccountSuccess;

  /// No description provided for @deleteAccountMismatch.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE exactly to confirm.'**
  String get deleteAccountMismatch;

  /// No description provided for @supportEmail.
  ///
  /// In en, this message translates to:
  /// **'Support email'**
  String get supportEmail;

  /// No description provided for @supportEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Email us at {email}'**
  String supportEmailSubtitle(String email);

  /// No description provided for @supportEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Support email copied to clipboard'**
  String get supportEmailCopied;

  /// No description provided for @supportEmailOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open email app. Address copied instead.'**
  String get supportEmailOpenFailed;

  /// No description provided for @settingsProfilePhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Clear front-facing photo — reviewed separately by admin'**
  String get settingsProfilePhotoHint;

  /// No description provided for @settingsPhotoStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending admin review'**
  String get settingsPhotoStatusPending;

  /// No description provided for @settingsPhotoStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected — upload a new photo'**
  String get settingsPhotoStatusRejected;

  /// No description provided for @settingsPhotoStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Photo verified'**
  String get settingsPhotoStatusVerified;

  /// No description provided for @settingsPhotoStatusUnverified.
  ///
  /// In en, this message translates to:
  /// **'Not submitted for review yet'**
  String get settingsPhotoStatusUnverified;

  /// No description provided for @settingsVerificationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload ID documents for your verified badge'**
  String get settingsVerificationSubtitle;

  /// No description provided for @faqDiffMessagesQ.
  ///
  /// In en, this message translates to:
  /// **'What is the difference between Messages and Help & Support?'**
  String get faqDiffMessagesQ;

  /// No description provided for @faqDiffMessagesA.
  ///
  /// In en, this message translates to:
  /// **'Messages is for chatting with employers or freelancers about jobs and orders. Help & Support is for contacting the HupWorks team about account or technical issues.'**
  String get faqDiffMessagesA;

  /// No description provided for @faqResetPasswordQ.
  ///
  /// In en, this message translates to:
  /// **'How do I reset my password?'**
  String get faqResetPasswordQ;

  /// No description provided for @faqResetPasswordA.
  ///
  /// In en, this message translates to:
  /// **'On the login screen, tap Forgot Password and enter your email. Check your inbox for a reset link from HupWorks.'**
  String get faqResetPasswordA;

  /// No description provided for @faqUpdateProfileQ.
  ///
  /// In en, this message translates to:
  /// **'How do I update my profile?'**
  String get faqUpdateProfileQ;

  /// No description provided for @faqUpdateProfileA.
  ///
  /// In en, this message translates to:
  /// **'Open the menu (profile icon) → My Profile. You can update your name, photo, and other details from there.'**
  String get faqUpdateProfileA;

  /// No description provided for @faqPostJobQ.
  ///
  /// In en, this message translates to:
  /// **'How do I post a job?'**
  String get faqPostJobQ;

  /// No description provided for @faqPostJobA.
  ///
  /// In en, this message translates to:
  /// **'From the employer home screen, use Post a Job (or the jobs section). Fill in the title, category, location, budget, and requirements, then publish.'**
  String get faqPostJobA;

  /// No description provided for @faqTrackOrderQ.
  ///
  /// In en, this message translates to:
  /// **'How do I track my order?'**
  String get faqTrackOrderQ;

  /// No description provided for @faqTrackOrderA.
  ///
  /// In en, this message translates to:
  /// **'Go to the Orders tab to see active, pending, and completed work. Tap an order for details, delivery status, and chat with the freelancer.'**
  String get faqTrackOrderA;

  /// No description provided for @faqMessageSellerQ.
  ///
  /// In en, this message translates to:
  /// **'How do I message a freelancer?'**
  String get faqMessageSellerQ;

  /// No description provided for @faqMessageSellerA.
  ///
  /// In en, this message translates to:
  /// **'Open a contract or application and use Message, or go to the Messages tab to see all conversations with freelancers.'**
  String get faqMessageSellerA;

  /// No description provided for @faqReportSellerQ.
  ///
  /// In en, this message translates to:
  /// **'How do I report a freelancer?'**
  String get faqReportSellerQ;

  /// No description provided for @faqReportSellerA.
  ///
  /// In en, this message translates to:
  /// **'Open the chat, contract, or freelancer profile and tap Report. Choose a reason, describe what happened, and submit. For urgent problems, also start a live chat with support.'**
  String get faqReportSellerA;

  /// No description provided for @faqPaymentsClientQ.
  ///
  /// In en, this message translates to:
  /// **'How do payments work?'**
  String get faqPaymentsClientQ;

  /// No description provided for @faqPaymentsClientA.
  ///
  /// In en, this message translates to:
  /// **'Payment happens outside the app (cash, bank transfer, or local e-wallet). Agree on the amount in the job or chat, then pay the freelancer directly after the work is done.'**
  String get faqPaymentsClientA;

  /// No description provided for @faqReportClientQ.
  ///
  /// In en, this message translates to:
  /// **'How do I report an employer or job?'**
  String get faqReportClientQ;

  /// No description provided for @faqReportClientA.
  ///
  /// In en, this message translates to:
  /// **'Open the job, contract, employer profile, or chat and tap the report (flag) icon. Choose a reason, describe what happened, and submit.'**
  String get faqReportClientA;

  /// No description provided for @faqApplyJobQ.
  ///
  /// In en, this message translates to:
  /// **'How do I apply to a job?'**
  String get faqApplyJobQ;

  /// No description provided for @faqApplyJobA.
  ///
  /// In en, this message translates to:
  /// **'Go to Find Jobs, open a listing, and submit your application with price and delivery details. The employer can accept and start an order from there.'**
  String get faqApplyJobA;

  /// No description provided for @faqGetPaidQ.
  ///
  /// In en, this message translates to:
  /// **'How do I get paid?'**
  String get faqGetPaidQ;

  /// No description provided for @faqGetPaidA.
  ///
  /// In en, this message translates to:
  /// **'HupWorks does not hold or transfer money. After you finish the work, collect payment directly from the employer (cash, bank transfer, or local e-wallet) based on the agreed amount.'**
  String get faqGetPaidA;

  /// No description provided for @faqAttendanceQ.
  ///
  /// In en, this message translates to:
  /// **'How does attendance check-in work?'**
  String get faqAttendanceQ;

  /// No description provided for @faqAttendanceA.
  ///
  /// In en, this message translates to:
  /// **'Profile menu → Attendance. At the job site, scan the employer\'s QR (shared by all hired freelancers). Each person may clock in once and out once per shift. You must be within 200 m of the job pin. The QR poster share is image-only so the deep link cannot be copied.'**
  String get faqAttendanceA;

  /// No description provided for @pleasePinJobSite.
  ///
  /// In en, this message translates to:
  /// **'Pin the job site on the map. QR attendance only works at that location.'**
  String get pleasePinJobSite;

  /// No description provided for @setSitePin.
  ///
  /// In en, this message translates to:
  /// **'Set site pin'**
  String get setSitePin;

  /// No description provided for @attendancePinSiteToUseQr.
  ///
  /// In en, this message translates to:
  /// **'Set a map pin before using QR attendance. Freelancers can only clock in within 200 meters of that pin.'**
  String get attendancePinSiteToUseQr;

  /// No description provided for @attendanceLocationCheckHint.
  ///
  /// In en, this message translates to:
  /// **'HupWorks checks that you are at the job site before recording this.'**
  String get attendanceLocationCheckHint;

  /// No description provided for @attendanceLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to clock in at the job site.'**
  String get attendanceLocationDenied;

  /// No description provided for @attendanceLocationDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Enable it in Settings to clock in.'**
  String get attendanceLocationDeniedForever;

  /// No description provided for @attendanceLocationServicesOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services to clock in at the job site.'**
  String get attendanceLocationServicesOff;

  /// No description provided for @attendanceNoSitePin.
  ///
  /// In en, this message translates to:
  /// **'This job has no site pin yet. Ask the client to set the location on the map.'**
  String get attendanceNoSitePin;

  /// No description provided for @attendanceShareQrSubject.
  ///
  /// In en, this message translates to:
  /// **'HupWorks attendance QR'**
  String get attendanceShareQrSubject;

  /// No description provided for @attendanceShareQrCaption.
  ///
  /// In en, this message translates to:
  /// **'Scan in HupWorks at the job site'**
  String get attendanceShareQrCaption;

  /// No description provided for @attendanceShareQrMessage.
  ///
  /// In en, this message translates to:
  /// **'Print this QR and post it at \"{job}\". Hired freelancers scan it in HupWorks while they are at the site.'**
  String attendanceShareQrMessage(String job);

  /// No description provided for @chatPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Who can message you'**
  String get chatPrivacyTitle;

  /// No description provided for @chatPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which profiles can start a new chat. This helps stop spam and unwanted messages.'**
  String get chatPrivacySubtitle;

  /// No description provided for @chatPrivacyAnyone.
  ///
  /// In en, this message translates to:
  /// **'Anyone'**
  String get chatPrivacyAnyone;

  /// No description provided for @chatPrivacyAnyoneHint.
  ///
  /// In en, this message translates to:
  /// **'Any profile can start a new chat with you.'**
  String get chatPrivacyAnyoneHint;

  /// No description provided for @chatPrivacyVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified profiles only'**
  String get chatPrivacyVerified;

  /// No description provided for @chatPrivacyVerifiedHint.
  ///
  /// In en, this message translates to:
  /// **'Only people who completed identity verification can start a new chat.'**
  String get chatPrivacyVerifiedHint;

  /// No description provided for @chatPrivacyConnections.
  ///
  /// In en, this message translates to:
  /// **'People I\'ve worked with'**
  String get chatPrivacyConnections;

  /// No description provided for @chatPrivacyConnectionsHint.
  ///
  /// In en, this message translates to:
  /// **'Only profiles that already share an application or contract with you.'**
  String get chatPrivacyConnectionsHint;

  /// No description provided for @chatPrivacyNobody.
  ///
  /// In en, this message translates to:
  /// **'No new messages'**
  String get chatPrivacyNobody;

  /// No description provided for @chatPrivacyNobodyHint.
  ///
  /// In en, this message translates to:
  /// **'Nobody new can start a chat. Existing conversations and open contracts stay open.'**
  String get chatPrivacyNobodyHint;

  /// No description provided for @chatPrivacySaved.
  ///
  /// In en, this message translates to:
  /// **'Messaging preference saved'**
  String get chatPrivacySaved;

  /// No description provided for @chatPrivacyDeniedNobody.
  ///
  /// In en, this message translates to:
  /// **'This person isn\'t accepting new messages.'**
  String get chatPrivacyDeniedNobody;

  /// No description provided for @chatPrivacyDeniedVerified.
  ///
  /// In en, this message translates to:
  /// **'This person only accepts messages from verified profiles.'**
  String get chatPrivacyDeniedVerified;

  /// No description provided for @chatPrivacyDeniedConnections.
  ///
  /// In en, this message translates to:
  /// **'This person only accepts messages from people they already work with.'**
  String get chatPrivacyDeniedConnections;

  /// No description provided for @platformShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Your share'**
  String get platformShareTitle;

  /// No description provided for @platformShareMenuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See the work that runs through you'**
  String get platformShareMenuSubtitle;

  /// No description provided for @platformShareHeadline.
  ///
  /// In en, this message translates to:
  /// **'See your share of the work that runs the platform.'**
  String get platformShareHeadline;

  /// No description provided for @platformShareSellerNote.
  ///
  /// In en, this message translates to:
  /// **'Counted from shifts you finished.'**
  String get platformShareSellerNote;

  /// No description provided for @platformShareClientNote.
  ///
  /// In en, this message translates to:
  /// **'Counted from shifts you hired and marked complete.'**
  String get platformShareClientNote;

  /// No description provided for @platformShareOfCompletedWork.
  ///
  /// In en, this message translates to:
  /// **'of completed work'**
  String get platformShareOfCompletedWork;

  /// No description provided for @platformShareShifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts completed'**
  String get platformShareShifts;

  /// No description provided for @platformShareHours.
  ///
  /// In en, this message translates to:
  /// **'Hours accepted'**
  String get platformShareHours;

  /// No description provided for @platformShareValue.
  ///
  /// In en, this message translates to:
  /// **'Completed work'**
  String get platformShareValue;

  /// No description provided for @platformShareCountOf.
  ///
  /// In en, this message translates to:
  /// **'{yours} of {total}'**
  String platformShareCountOf(String yours, String total);

  /// No description provided for @platformShareEmpty.
  ///
  /// In en, this message translates to:
  /// **'Complete a shift to see your share of the platform.'**
  String get platformShareEmpty;

  /// No description provided for @platformShareDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is your share of completed shifts. It is not company ownership and it is not a payout.'**
  String get platformShareDisclaimer;

  /// No description provided for @charityCauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Support a cause'**
  String get charityCauseTitle;

  /// No description provided for @charityCauseHeadline.
  ///
  /// In en, this message translates to:
  /// **'Choose a cause to stand with your share.'**
  String get charityCauseHeadline;

  /// No description provided for @charityCauseBody.
  ///
  /// In en, this message translates to:
  /// **'This does not change your percentage. HupWorks does not send money from your shifts. Your choice is saved for a later platform gift.'**
  String get charityCauseBody;

  /// No description provided for @charityCauseShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Cause you support'**
  String get charityCauseShareLabel;

  /// No description provided for @charityCauseShareEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose a cause'**
  String get charityCauseShareEmpty;

  /// No description provided for @charityCauseNone.
  ///
  /// In en, this message translates to:
  /// **'No cause'**
  String get charityCauseNone;

  /// No description provided for @charityCauseNoneHint.
  ///
  /// In en, this message translates to:
  /// **'Your share stays as a record of completed work only.'**
  String get charityCauseNoneHint;

  /// No description provided for @charityCauseFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get charityCauseFood;

  /// No description provided for @charityCauseFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Meals and food support.'**
  String get charityCauseFoodHint;

  /// No description provided for @charityCauseEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get charityCauseEducation;

  /// No description provided for @charityCauseEducationHint.
  ///
  /// In en, this message translates to:
  /// **'Learning and school support.'**
  String get charityCauseEducationHint;

  /// No description provided for @charityCauseHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get charityCauseHealth;

  /// No description provided for @charityCauseHealthHint.
  ///
  /// In en, this message translates to:
  /// **'Care and health support.'**
  String get charityCauseHealthHint;

  /// No description provided for @charityCauseShelter.
  ///
  /// In en, this message translates to:
  /// **'Shelter'**
  String get charityCauseShelter;

  /// No description provided for @charityCauseShelterHint.
  ///
  /// In en, this message translates to:
  /// **'Housing and a safe place to stay.'**
  String get charityCauseShelterHint;

  /// No description provided for @accountBlocked.
  ///
  /// In en, this message translates to:
  /// **'This account has been blocked. Contact support if you think this is a mistake.'**
  String get accountBlocked;

  /// No description provided for @siteSetup.
  ///
  /// In en, this message translates to:
  /// **'Site setup'**
  String get siteSetup;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @openAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openAction;

  /// No description provided for @undoAction.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undoAction;

  /// No description provided for @removeFavourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get removeFavourite;

  /// No description provided for @undoPaymentReceivedBody.
  ///
  /// In en, this message translates to:
  /// **'This only clears the in-app record. It does not move money.'**
  String get undoPaymentReceivedBody;

  /// No description provided for @approveCancellationTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve this cancellation?'**
  String get approveCancellationTitle;

  /// No description provided for @approveCancellationBody.
  ///
  /// In en, this message translates to:
  /// **'Approving closes this contract.'**
  String get approveCancellationBody;

  /// No description provided for @withdrawCancellationTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw cancellation request?'**
  String get withdrawCancellationTitle;

  /// No description provided for @withdrawCancellationConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The contract stays active.'**
  String get withdrawCancellationConfirmBody;

  /// No description provided for @hoursSentForEmployerReview.
  ///
  /// In en, this message translates to:
  /// **'Hours sent for employer review.'**
  String get hoursSentForEmployerReview;

  /// No description provided for @notAnAttendanceCode.
  ///
  /// In en, this message translates to:
  /// **'This is not an attendance code.'**
  String get notAnAttendanceCode;

  /// No description provided for @confirmClockOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Clock out?'**
  String get confirmClockOutTitle;

  /// No description provided for @confirmClockOutBody.
  ///
  /// In en, this message translates to:
  /// **'This records your clock-out and sends today\'s hours for employer review.'**
  String get confirmClockOutBody;

  /// No description provided for @splashGettingReady.
  ///
  /// In en, this message translates to:
  /// **'Getting things ready…'**
  String get splashGettingReady;

  /// No description provided for @splashVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get splashVersionLabel;

  /// No description provided for @jobClosedNoApplications.
  ///
  /// In en, this message translates to:
  /// **'This job is closed and is not accepting applications.'**
  String get jobClosedNoApplications;

  /// No description provided for @cannotApplyToOwnJob.
  ///
  /// In en, this message translates to:
  /// **'You cannot apply to your own job post.'**
  String get cannotApplyToOwnJob;

  /// No description provided for @alreadySubmittedApplication.
  ///
  /// In en, this message translates to:
  /// **'You have already submitted an application for this job.'**
  String get alreadySubmittedApplication;

  /// No description provided for @authResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String authResendIn(int seconds);

  /// No description provided for @openEmailApp.
  ///
  /// In en, this message translates to:
  /// **'Open email app'**
  String get openEmailApp;

  /// No description provided for @addCategoryNotListed.
  ///
  /// In en, this message translates to:
  /// **'Add category (not listed)'**
  String get addCategoryNotListed;

  /// No description provided for @mapTurnOnLocationServices.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services to use GPS'**
  String get mapTurnOnLocationServices;

  /// No description provided for @mapLocationPermissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Location permission is needed to use current GPS'**
  String get mapLocationPermissionNeeded;

  /// No description provided for @mapLocationPermissionBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Enable it in App settings.'**
  String get mapLocationPermissionBlocked;

  /// No description provided for @mapLocationPluginNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Location plugin not loaded. Fully stop the app and run a fresh rebuild (not hot restart).'**
  String get mapLocationPluginNotLoaded;

  /// No description provided for @mapCouldNotGetGps.
  ///
  /// In en, this message translates to:
  /// **'Could not get GPS: {detail}'**
  String mapCouldNotGetGps(String detail);

  /// No description provided for @mediaPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera or photo access is blocked. Enable it in App settings.'**
  String get mediaPermissionDenied;

  /// No description provided for @guideSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip tour'**
  String get guideSkip;

  /// No description provided for @guideNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get guideNext;

  /// No description provided for @guideDone.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get guideDone;

  /// No description provided for @guideReplayThisScreen.
  ///
  /// In en, this message translates to:
  /// **'Show tips for this screen'**
  String get guideReplayThisScreen;

  /// No description provided for @guideShellMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get guideShellMenuTitle;

  /// No description provided for @guideShellMenuDesc.
  ///
  /// In en, this message translates to:
  /// **'Profile, dashboard, saved items, settings and help are here.'**
  String get guideShellMenuDesc;

  /// No description provided for @guideShellTabsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your tabs'**
  String get guideShellTabsTitle;

  /// No description provided for @guideShellTabsDesc.
  ///
  /// In en, this message translates to:
  /// **'Switch between the main areas of the app.'**
  String get guideShellTabsDesc;

  /// No description provided for @guideShellContractsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get guideShellContractsTitle;

  /// No description provided for @guideShellContractsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track accepted work and its status here.'**
  String get guideShellContractsDesc;

  /// No description provided for @guideShellFindJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Jobs'**
  String get guideShellFindJobsTitle;

  /// No description provided for @guideShellFindJobsDesc.
  ///
  /// In en, this message translates to:
  /// **'Search and apply to open jobs.'**
  String get guideShellFindJobsDesc;

  /// No description provided for @guideClientHomeBellTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get guideClientHomeBellTitle;

  /// No description provided for @guideClientHomeBellDesc.
  ///
  /// In en, this message translates to:
  /// **'Applications and messages show up here.'**
  String get guideClientHomeBellDesc;

  /// No description provided for @guideClientHomeSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get guideClientHomeSearchTitle;

  /// No description provided for @guideClientHomeSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Find freelancers by name or skill.'**
  String get guideClientHomeSearchDesc;

  /// No description provided for @guideClientHomeNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get guideClientHomeNudgeTitle;

  /// No description provided for @guideClientHomeNudgeDesc.
  ///
  /// In en, this message translates to:
  /// **'Finish it so freelancers can trust you.'**
  String get guideClientHomeNudgeDesc;

  /// No description provided for @guideClientHomePostJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Post a job'**
  String get guideClientHomePostJobTitle;

  /// No description provided for @guideClientHomePostJobDesc.
  ///
  /// In en, this message translates to:
  /// **'Start here to hire. Takes about 4 steps.'**
  String get guideClientHomePostJobDesc;

  /// No description provided for @guideSellerHomeBellTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get guideSellerHomeBellTitle;

  /// No description provided for @guideSellerHomeBellDesc.
  ///
  /// In en, this message translates to:
  /// **'Job updates appear here.'**
  String get guideSellerHomeBellDesc;

  /// No description provided for @guideSellerHomeBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Jobs'**
  String get guideSellerHomeBannerTitle;

  /// No description provided for @guideSellerHomeBannerDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap to browse open jobs near you.'**
  String get guideSellerHomeBannerDesc;

  /// No description provided for @guideSellerHomeShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get guideSellerHomeShortcutsTitle;

  /// No description provided for @guideSellerHomeShortcutsDesc.
  ///
  /// In en, this message translates to:
  /// **'Quick access to applications and attendance QR.'**
  String get guideSellerHomeShortcutsDesc;

  /// No description provided for @guideSellerHomeWorkTitle.
  ///
  /// In en, this message translates to:
  /// **'Your work'**
  String get guideSellerHomeWorkTitle;

  /// No description provided for @guideSellerHomeWorkDesc.
  ///
  /// In en, this message translates to:
  /// **'See hours, agreed amount and unpaid money.'**
  String get guideSellerHomeWorkDesc;

  /// No description provided for @guideReplayTitle.
  ///
  /// In en, this message translates to:
  /// **'Replay guides'**
  String get guideReplayTitle;

  /// No description provided for @guideReplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the screen tips again'**
  String get guideReplaySubtitle;

  /// No description provided for @guideReplayDone.
  ///
  /// In en, this message translates to:
  /// **'Guides will show again as you visit each screen'**
  String get guideReplayDone;

  /// No description provided for @menuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTooltip;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @jobAlertDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete alert'**
  String get jobAlertDeleteTooltip;

  /// No description provided for @removeSavedTalent.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved talent'**
  String get removeSavedTalent;

  /// No description provided for @skillPickerChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a skill'**
  String get skillPickerChoose;

  /// No description provided for @skillPickerCustomNote.
  ///
  /// In en, this message translates to:
  /// **'This skill is saved on your profile only — not added to the global list.'**
  String get skillPickerCustomNote;

  /// No description provided for @skillPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search e.g. plumber, factory worker'**
  String get skillPickerSearchHint;

  /// No description provided for @skillPickerNoneLoaded.
  ///
  /// In en, this message translates to:
  /// **'No preset skills loaded'**
  String get skillPickerNoneLoaded;

  /// No description provided for @skillPickerNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match for \"{query}\"'**
  String skillPickerNoMatch(String query);

  /// No description provided for @skillPickerAddToProfile.
  ///
  /// In en, this message translates to:
  /// **'Add \"{query}\" to your profile'**
  String skillPickerAddToProfile(String query);

  /// No description provided for @skillPickerCustomSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Custom skill — not added to the global list'**
  String get skillPickerCustomSubtitle;

  /// No description provided for @skillPickerTapToChoose.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose a skill'**
  String get skillPickerTapToChoose;

  /// No description provided for @skillCustomBadge.
  ///
  /// In en, this message translates to:
  /// **'Custom skill'**
  String get skillCustomBadge;

  /// No description provided for @skillAdd.
  ///
  /// In en, this message translates to:
  /// **'Add skill'**
  String get skillAdd;

  /// No description provided for @skillChange.
  ///
  /// In en, this message translates to:
  /// **'Change skill'**
  String get skillChange;

  /// No description provided for @skillAddBest.
  ///
  /// In en, this message translates to:
  /// **'Add a skill you\'re best at'**
  String get skillAddBest;

  /// No description provided for @skillAddGood.
  ///
  /// In en, this message translates to:
  /// **'Add a skill you\'re good at'**
  String get skillAddGood;

  /// No description provided for @skillAddLearning.
  ///
  /// In en, this message translates to:
  /// **'Add a skill you\'re learning'**
  String get skillAddLearning;

  /// No description provided for @skillCatalogUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Preset skill list unavailable — you can still add custom skills.'**
  String get skillCatalogUnavailable;

  /// No description provided for @skillTierBestTitle.
  ///
  /// In en, this message translates to:
  /// **'Best at'**
  String get skillTierBestTitle;

  /// No description provided for @skillTierBestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional — pick from the list or add your own'**
  String get skillTierBestSubtitle;

  /// No description provided for @skillTierGoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Also good at'**
  String get skillTierGoodTitle;

  /// No description provided for @skillTierGoodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional — up to 2 more skills'**
  String get skillTierGoodSubtitle;

  /// No description provided for @skillTierLearningTitle.
  ///
  /// In en, this message translates to:
  /// **'Still learning'**
  String get skillTierLearningTitle;

  /// No description provided for @skillTierLearningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional — up to 3 skills, rate 1–3 stars'**
  String get skillTierLearningSubtitle;

  /// No description provided for @skillErrNameRequired.
  ///
  /// In en, this message translates to:
  /// **'All skills must have a name.'**
  String get skillErrNameRequired;

  /// No description provided for @skillErrDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate skill: {name}'**
  String skillErrDuplicate(String name);

  /// No description provided for @skillErrStarsRange.
  ///
  /// In en, this message translates to:
  /// **'Each skill must be rated between 1 and 5 stars.'**
  String get skillErrStarsRange;

  /// No description provided for @skillErrMaxFive.
  ///
  /// In en, this message translates to:
  /// **'At most {max} skills at 5 stars.'**
  String skillErrMaxFive(int max);

  /// No description provided for @skillErrMaxFour.
  ///
  /// In en, this message translates to:
  /// **'At most {max} skills at 4 stars.'**
  String skillErrMaxFour(int max);

  /// No description provided for @skillErrMaxLow.
  ///
  /// In en, this message translates to:
  /// **'At most {max} skills at 1–3 stars.'**
  String skillErrMaxLow(int max);

  /// No description provided for @acceptAction.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptAction;

  /// No description provided for @declineAction.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineAction;

  /// No description provided for @hourReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hour reports'**
  String get hourReportsTitle;

  /// No description provided for @hourReportsEmployerHint.
  ///
  /// In en, this message translates to:
  /// **'Accept or decline hours after the freelancer clocks out. Pay outside the app.'**
  String get hourReportsEmployerHint;

  /// No description provided for @hourReportsFreelancerHint.
  ///
  /// In en, this message translates to:
  /// **'Submitted automatically when you clock out.'**
  String get hourReportsFreelancerHint;

  /// No description provided for @hoursAcceptedSnack.
  ///
  /// In en, this message translates to:
  /// **'Hours accepted. Pay the freelancer outside the app.'**
  String get hoursAcceptedSnack;

  /// No description provided for @hoursAcceptFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not accept: {error}'**
  String hoursAcceptFailed(String error);

  /// No description provided for @hoursDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline hours'**
  String get hoursDeclineTitle;

  /// No description provided for @hoursDeclineReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Optional reason for the freelancer'**
  String get hoursDeclineReasonHint;

  /// No description provided for @hoursDeclinedSnack.
  ///
  /// In en, this message translates to:
  /// **'Hours declined.'**
  String get hoursDeclinedSnack;

  /// No description provided for @hoursDeclineFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not decline: {error}'**
  String hoursDeclineFailed(String error);

  /// No description provided for @guideChooserTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips for this screen'**
  String get guideChooserTitle;

  /// No description provided for @guideChooserMainTips.
  ///
  /// In en, this message translates to:
  /// **'Main tips'**
  String get guideChooserMainTips;

  /// No description provided for @guideInfoHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the (i) anytime to see these tips again'**
  String get guideInfoHint;

  /// No description provided for @guideShellMyJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Jobs'**
  String get guideShellMyJobsTitle;

  /// No description provided for @guideShellMyJobsDesc.
  ///
  /// In en, this message translates to:
  /// **'Your job posts and their applicants live here.'**
  String get guideShellMyJobsDesc;

  /// No description provided for @guideShellMessagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get guideShellMessagesTitle;

  /// No description provided for @guideShellMessagesDesc.
  ///
  /// In en, this message translates to:
  /// **'Chat with clients about jobs and contracts.'**
  String get guideShellMessagesDesc;

  /// No description provided for @guideShellSellerContractsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track accepted work, delivery and payment marks.'**
  String get guideShellSellerContractsDesc;

  /// No description provided for @guideClientHomeSectionExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get guideClientHomeSectionExplore;

  /// No description provided for @guideClientHomeShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get guideClientHomeShortcutsTitle;

  /// No description provided for @guideClientHomeShortcutsDesc.
  ///
  /// In en, this message translates to:
  /// **'Jump to posting, talent, applications or contracts.'**
  String get guideClientHomeShortcutsDesc;

  /// No description provided for @guideClientHomeHighlightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get guideClientHomeHighlightsTitle;

  /// No description provided for @guideClientHomeHighlightsDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe the banners for quick ways to hire or post.'**
  String get guideClientHomeHighlightsDesc;

  /// No description provided for @guideClientHomeCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get guideClientHomeCategoriesTitle;

  /// No description provided for @guideClientHomeCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a category to see what it covers.'**
  String get guideClientHomeCategoriesDesc;

  /// No description provided for @guideClientHomeRecentJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your recent jobs'**
  String get guideClientHomeRecentJobsTitle;

  /// No description provided for @guideClientHomeRecentJobsDesc.
  ///
  /// In en, this message translates to:
  /// **'Your latest posts and their status. Tap one to review applicants.'**
  String get guideClientHomeRecentJobsDesc;

  /// No description provided for @guideClientHomeTopFreelancersTitle.
  ///
  /// In en, this message translates to:
  /// **'Top freelancers'**
  String get guideClientHomeTopFreelancersTitle;

  /// No description provided for @guideClientHomeTopFreelancersDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe to browse. Tap a card to view a profile.'**
  String get guideClientHomeTopFreelancersDesc;

  /// No description provided for @guideSellerHomeSectionWork.
  ///
  /// In en, this message translates to:
  /// **'Your work numbers'**
  String get guideSellerHomeSectionWork;

  /// No description provided for @guideSellerHomeSectionAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention and Applications'**
  String get guideSellerHomeSectionAttention;

  /// No description provided for @guideSellerHomePaidOutsideTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid outside the app'**
  String get guideSellerHomePaidOutsideTitle;

  /// No description provided for @guideSellerHomePaidOutsideDesc.
  ///
  /// In en, this message translates to:
  /// **'HupWorks tracks work and amounts only. Payment happens outside the app, so mark paid here as your own record.'**
  String get guideSellerHomePaidOutsideDesc;

  /// No description provided for @guideSellerHomeHoursAmountTitle.
  ///
  /// In en, this message translates to:
  /// **'Hours and agreed amount'**
  String get guideSellerHomeHoursAmountTitle;

  /// No description provided for @guideSellerHomeHoursAmountDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap hours to open Attendance, or the amount to open Contracts.'**
  String get guideSellerHomeHoursAmountDesc;

  /// No description provided for @guideSellerHomePaidUnpaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid and unpaid'**
  String get guideSellerHomePaidUnpaidTitle;

  /// No description provided for @guideSellerHomePaidUnpaidDesc.
  ///
  /// In en, this message translates to:
  /// **'Marked paid is what you recorded. Still unpaid is agreed work not yet marked paid.'**
  String get guideSellerHomePaidUnpaidDesc;

  /// No description provided for @guideSellerHomeJobsDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Jobs done and active'**
  String get guideSellerHomeJobsDoneTitle;

  /// No description provided for @guideSellerHomeJobsDoneDesc.
  ///
  /// In en, this message translates to:
  /// **'How many jobs you finished and how many are running now.'**
  String get guideSellerHomeJobsDoneDesc;

  /// No description provided for @guideSellerHomeAttentionTitle.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get guideSellerHomeAttentionTitle;

  /// No description provided for @guideSellerHomeAttentionDesc.
  ///
  /// In en, this message translates to:
  /// **'Delivered work waiting for approval and on-site jobs to clock in. Tap a row to go there.'**
  String get guideSellerHomeAttentionDesc;

  /// No description provided for @guideSellerHomeApplicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your applications'**
  String get guideSellerHomeApplicationsTitle;

  /// No description provided for @guideSellerHomeApplicationsDesc.
  ///
  /// In en, this message translates to:
  /// **'See every job you applied to. View all opens the full list.'**
  String get guideSellerHomeApplicationsDesc;

  /// No description provided for @guideSellerHomeLatestAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest application'**
  String get guideSellerHomeLatestAppTitle;

  /// No description provided for @guideSellerHomeLatestAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Status shows pending, accepted or rejected. Tap to open the list.'**
  String get guideSellerHomeLatestAppDesc;

  /// No description provided for @guideSellerHomeBrowseJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse jobs'**
  String get guideSellerHomeBrowseJobsTitle;

  /// No description provided for @guideSellerHomeBrowseJobsDesc.
  ///
  /// In en, this message translates to:
  /// **'No applications yet. Tap here to find a job to apply to.'**
  String get guideSellerHomeBrowseJobsDesc;

  /// No description provided for @guideCreateJobStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Four short steps'**
  String get guideCreateJobStepsTitle;

  /// No description provided for @guideCreateJobStepsDesc.
  ///
  /// In en, this message translates to:
  /// **'Basics, Details, Location, Budget. You review before posting.'**
  String get guideCreateJobStepsDesc;

  /// No description provided for @guideCreateJobCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a category'**
  String get guideCreateJobCategoryTitle;

  /// No description provided for @guideCreateJobCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose the closest fit, or Other to name your own.'**
  String get guideCreateJobCategoryDesc;

  /// No description provided for @guideCreateJobSkillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add skills'**
  String get guideCreateJobSkillsTitle;

  /// No description provided for @guideCreateJobSkillsDesc.
  ///
  /// In en, this message translates to:
  /// **'Optional. Tag skills so the right freelancers find your job.'**
  String get guideCreateJobSkillsDesc;

  /// No description provided for @guideCreateJobContinueTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get guideCreateJobContinueTitle;

  /// No description provided for @guideCreateJobContinueDesc.
  ///
  /// In en, this message translates to:
  /// **'Moves to the next step. On the last step it posts your job.'**
  String get guideCreateJobContinueDesc;

  /// No description provided for @guideCreateJobSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get guideCreateJobSectionDetails;

  /// No description provided for @guideCreateJobSectionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get guideCreateJobSectionLocation;

  /// No description provided for @guideCreateJobSectionBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget and review'**
  String get guideCreateJobSectionBudget;

  /// No description provided for @guideCreateJobDescTitle.
  ///
  /// In en, this message translates to:
  /// **'Describe the work'**
  String get guideCreateJobDescTitle;

  /// No description provided for @guideCreateJobDescDesc.
  ///
  /// In en, this message translates to:
  /// **'Explain the tasks and any requirements.'**
  String get guideCreateJobDescDesc;

  /// No description provided for @guideCreateJobShiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Shift schedule'**
  String get guideCreateJobShiftTitle;

  /// No description provided for @guideCreateJobShiftDesc.
  ///
  /// In en, this message translates to:
  /// **'Optional day and clock times. Attendance is checked against this window, with one hour of grace.'**
  String get guideCreateJobShiftDesc;

  /// No description provided for @guideCreateJobWorkersTitle.
  ///
  /// In en, this message translates to:
  /// **'Workers needed'**
  String get guideCreateJobWorkersTitle;

  /// No description provided for @guideCreateJobWorkersDesc.
  ///
  /// In en, this message translates to:
  /// **'Set how many to hire. Switch off for no cap, and you close the job yourself.'**
  String get guideCreateJobWorkersDesc;

  /// No description provided for @guideCreateJobWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where it happens'**
  String get guideCreateJobWhereTitle;

  /// No description provided for @guideCreateJobWhereDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose On-site or Remote and add the address.'**
  String get guideCreateJobWhereDesc;

  /// No description provided for @guideCreateJobPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Pin the site'**
  String get guideCreateJobPinTitle;

  /// No description provided for @guideCreateJobPinDesc.
  ///
  /// In en, this message translates to:
  /// **'On-site jobs need a map pin for QR attendance. Workers must be within 200 meters.'**
  String get guideCreateJobPinDesc;

  /// No description provided for @guideCreateJobAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance tracking'**
  String get guideCreateJobAttendanceTitle;

  /// No description provided for @guideCreateJobAttendanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose how workers record time on site. QR options need the map pin.'**
  String get guideCreateJobAttendanceDesc;

  /// No description provided for @guideCreateJobPayTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay range'**
  String get guideCreateJobPayTitle;

  /// No description provided for @guideCreateJobPayDesc.
  ///
  /// In en, this message translates to:
  /// **'Optional. Freelancers see it before they apply.'**
  String get guideCreateJobPayDesc;

  /// No description provided for @guideCreateJobRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate type'**
  String get guideCreateJobRateTitle;

  /// No description provided for @guideCreateJobRateDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose fixed, hourly, daily or monthly pay for this range.'**
  String get guideCreateJobRateDesc;

  /// No description provided for @guideCreateJobReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review and post'**
  String get guideCreateJobReviewTitle;

  /// No description provided for @guideCreateJobReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Check the summary, then tap Post job to publish.'**
  String get guideCreateJobReviewDesc;

  /// No description provided for @guideJobGateMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'What is missing'**
  String get guideJobGateMissingTitle;

  /// No description provided for @guideJobGateMissingDesc.
  ///
  /// In en, this message translates to:
  /// **'Add these details so freelancers can trust your job.'**
  String get guideJobGateMissingDesc;

  /// No description provided for @guideJobGateEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get guideJobGateEditTitle;

  /// No description provided for @guideJobGateEditDesc.
  ///
  /// In en, this message translates to:
  /// **'Fill in the missing items, then come back. The check runs again automatically.'**
  String get guideJobGateEditDesc;

  /// No description provided for @guideJobDetailsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your job post'**
  String get guideJobDetailsCardTitle;

  /// No description provided for @guideJobDetailsCardDesc.
  ///
  /// In en, this message translates to:
  /// **'This is what freelancers see before applying.'**
  String get guideJobDetailsCardDesc;

  /// No description provided for @guideJobDetailsApplicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get guideJobDetailsApplicationsTitle;

  /// No description provided for @guideJobDetailsApplicationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Freelancers who applied appear here. Pull down to refresh.'**
  String get guideJobDetailsApplicationsDesc;

  /// No description provided for @guideJobDetailsHireTitle.
  ///
  /// In en, this message translates to:
  /// **'Hire or reject'**
  String get guideJobDetailsHireTitle;

  /// No description provided for @guideJobDetailsHireDesc.
  ///
  /// In en, this message translates to:
  /// **'Hire starts a contract and notifies the freelancer. You can then add first-day instructions.'**
  String get guideJobDetailsHireDesc;

  /// No description provided for @guideJobDetailsSectionApplicants.
  ///
  /// In en, this message translates to:
  /// **'Applicants'**
  String get guideJobDetailsSectionApplicants;

  /// No description provided for @guideJobDetailsSectionAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get guideJobDetailsSectionAttendance;

  /// No description provided for @guideJobDetailsApplicantTitle.
  ///
  /// In en, this message translates to:
  /// **'Applicant'**
  String get guideJobDetailsApplicantTitle;

  /// No description provided for @guideJobDetailsApplicantDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the name or photo to view their profile.'**
  String get guideJobDetailsApplicantDesc;

  /// No description provided for @guideJobDetailsMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get guideJobDetailsMessageTitle;

  /// No description provided for @guideJobDetailsMessageDesc.
  ///
  /// In en, this message translates to:
  /// **'Chat with this freelancer before you decide.'**
  String get guideJobDetailsMessageDesc;

  /// No description provided for @guideJobDetailsInstructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'First-day instructions'**
  String get guideJobDetailsInstructionsTitle;

  /// No description provided for @guideJobDetailsInstructionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Share site details with your hire. Edit and publish again any time; they are notified.'**
  String get guideJobDetailsInstructionsDesc;

  /// No description provided for @guideJobDetailsAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get guideJobDetailsAttendanceTitle;

  /// No description provided for @guideJobDetailsAttendanceDesc.
  ///
  /// In en, this message translates to:
  /// **'On-site jobs track when workers arrive and leave. Choose the method below.'**
  String get guideJobDetailsAttendanceDesc;

  /// No description provided for @guideJobDetailsMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in method'**
  String get guideJobDetailsMethodTitle;

  /// No description provided for @guideJobDetailsMethodDesc.
  ///
  /// In en, this message translates to:
  /// **'QR, self-report or off. QR needs a map pin so workers can only clock in nearby.'**
  String get guideJobDetailsMethodDesc;

  /// No description provided for @guideJobDetailsQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance QR'**
  String get guideJobDetailsQrTitle;

  /// No description provided for @guideJobDetailsQrDesc.
  ///
  /// In en, this message translates to:
  /// **'Open the QR code to print and post at the site.'**
  String get guideJobDetailsQrDesc;

  /// No description provided for @guideJobDetailsPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Set the site pin'**
  String get guideJobDetailsPinTitle;

  /// No description provided for @guideJobDetailsPinDesc.
  ///
  /// In en, this message translates to:
  /// **'Required for QR. Workers can only clock in within 200 meters.'**
  String get guideJobDetailsPinDesc;

  /// No description provided for @guideJobDetailsTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s attendance'**
  String get guideJobDetailsTodayTitle;

  /// No description provided for @guideJobDetailsTodayDesc.
  ///
  /// In en, this message translates to:
  /// **'See who clocked in or out today.'**
  String get guideJobDetailsTodayDesc;

  /// No description provided for @guideFindJobsAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Job alerts'**
  String get guideFindJobsAlertsTitle;

  /// No description provided for @guideFindJobsAlertsDesc.
  ///
  /// In en, this message translates to:
  /// **'Save a search to hear about new matching jobs. Manage your alerts here.'**
  String get guideFindJobsAlertsDesc;

  /// No description provided for @guideFindJobsSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search jobs'**
  String get guideFindJobsSearchTitle;

  /// No description provided for @guideFindJobsSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Type a job title to narrow the list.'**
  String get guideFindJobsSearchDesc;

  /// No description provided for @guideFindJobsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get guideFindJobsFilterTitle;

  /// No description provided for @guideFindJobsFilterDesc.
  ///
  /// In en, this message translates to:
  /// **'Narrow by distance, skills and categories. A dot shows when filters are on. Save a search as an alert inside.'**
  String get guideFindJobsFilterDesc;

  /// No description provided for @guideFindJobsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a job'**
  String get guideFindJobsCardTitle;

  /// No description provided for @guideFindJobsCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a card to read the details and apply.'**
  String get guideFindJobsCardDesc;

  /// No description provided for @guideFindJobsSectionCard.
  ///
  /// In en, this message translates to:
  /// **'Reading a job card'**
  String get guideFindJobsSectionCard;

  /// No description provided for @guideFindJobsSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get guideFindJobsSaveTitle;

  /// No description provided for @guideFindJobsSaveDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark to keep a job and find it again later.'**
  String get guideFindJobsSaveDesc;

  /// No description provided for @guideFindJobsTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Job tags'**
  String get guideFindJobsTagsTitle;

  /// No description provided for @guideFindJobsTagsDesc.
  ///
  /// In en, this message translates to:
  /// **'The category and the job type, for example shift or part-time.'**
  String get guideFindJobsTagsDesc;

  /// No description provided for @guideFindJobsBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get guideFindJobsBudgetTitle;

  /// No description provided for @guideFindJobsBudgetDesc.
  ///
  /// In en, this message translates to:
  /// **'What the client plans to pay. You can still quote your own price.'**
  String get guideFindJobsBudgetDesc;

  /// No description provided for @guideFindJobsSectionFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters and alerts'**
  String get guideFindJobsSectionFilters;

  /// No description provided for @guideFindJobsChipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Active filters'**
  String get guideFindJobsChipsTitle;

  /// No description provided for @guideFindJobsChipsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a chip to remove it, or tap Clear all.'**
  String get guideFindJobsChipsDesc;

  /// No description provided for @guideFindJobsCountTitle.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get guideFindJobsCountTitle;

  /// No description provided for @guideFindJobsCountDesc.
  ///
  /// In en, this message translates to:
  /// **'How many jobs are listed right now.'**
  String get guideFindJobsCountDesc;

  /// No description provided for @guideSellerJobClientTitle.
  ///
  /// In en, this message translates to:
  /// **'The client'**
  String get guideSellerJobClientTitle;

  /// No description provided for @guideSellerJobClientDesc.
  ///
  /// In en, this message translates to:
  /// **'See who posted the job. Tap to view their profile.'**
  String get guideSellerJobClientDesc;

  /// No description provided for @guideSellerJobSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get guideSellerJobSaveTitle;

  /// No description provided for @guideSellerJobSaveDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark to keep this job and find it again later.'**
  String get guideSellerJobSaveDesc;

  /// No description provided for @guideSellerJobReadTitle.
  ///
  /// In en, this message translates to:
  /// **'Read the job'**
  String get guideSellerJobReadTitle;

  /// No description provided for @guideSellerJobReadDesc.
  ///
  /// In en, this message translates to:
  /// **'The title and description say what the work is. Check the facts below before you apply.'**
  String get guideSellerJobReadDesc;

  /// No description provided for @guideSellerJobApplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get guideSellerJobApplyTitle;

  /// No description provided for @guideSellerJobApplyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap to send your application. You set your price and can add a short message.'**
  String get guideSellerJobApplyDesc;

  /// No description provided for @guideSellerJobSectionFit.
  ///
  /// In en, this message translates to:
  /// **'Is this job for me?'**
  String get guideSellerJobSectionFit;

  /// No description provided for @guideSellerJobWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'On-site or remote'**
  String get guideSellerJobWhereTitle;

  /// No description provided for @guideSellerJobWhereDesc.
  ///
  /// In en, this message translates to:
  /// **'On-site jobs need you at the place. Remote jobs can be done from home.'**
  String get guideSellerJobWhereDesc;

  /// No description provided for @guideSellerJobBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get guideSellerJobBudgetTitle;

  /// No description provided for @guideSellerJobBudgetDesc.
  ///
  /// In en, this message translates to:
  /// **'The range the client set and how it is paid: total, per hour or per day.'**
  String get guideSellerJobBudgetDesc;

  /// No description provided for @guideSellerJobShiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get guideSellerJobShiftTitle;

  /// No description provided for @guideSellerJobShiftDesc.
  ///
  /// In en, this message translates to:
  /// **'When the work happens.'**
  String get guideSellerJobShiftDesc;

  /// No description provided for @guideSellerJobAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Applications so far'**
  String get guideSellerJobAppsTitle;

  /// No description provided for @guideSellerJobAppsDesc.
  ///
  /// In en, this message translates to:
  /// **'How many people already applied.'**
  String get guideSellerJobAppsDesc;

  /// No description provided for @guideApplyRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your rate'**
  String get guideApplyRateTitle;

  /// No description provided for @guideApplyRateDesc.
  ///
  /// In en, this message translates to:
  /// **'Apply at the client\'s rate, or set your own price.'**
  String get guideApplyRateDesc;

  /// No description provided for @guideApplyPostedTitle.
  ///
  /// In en, this message translates to:
  /// **'Client\'s rate'**
  String get guideApplyPostedTitle;

  /// No description provided for @guideApplyPostedDesc.
  ///
  /// In en, this message translates to:
  /// **'This is what the client set. You apply at this rate and can still add a message.'**
  String get guideApplyPostedDesc;

  /// No description provided for @guideApplyPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Your price'**
  String get guideApplyPriceTitle;

  /// No description provided for @guideApplyPriceDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your price and how you quote it, such as total or per hour.'**
  String get guideApplyPriceDesc;

  /// No description provided for @guideApplyMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get guideApplyMessageTitle;

  /// No description provided for @guideApplyMessageDesc.
  ///
  /// In en, this message translates to:
  /// **'Say why you fit. Optional, but if you write one, use at least {count} characters.'**
  String guideApplyMessageDesc(int count);

  /// No description provided for @guideApplySendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send application'**
  String get guideApplySendTitle;

  /// No description provided for @guideApplySendDesc.
  ///
  /// In en, this message translates to:
  /// **'Sends your application to the client. You can withdraw it later in Applications.'**
  String get guideApplySendDesc;

  /// No description provided for @guideSetupReqTitle.
  ///
  /// In en, this message translates to:
  /// **'Required details'**
  String get guideSetupReqTitle;

  /// No description provided for @guideSetupReqDesc.
  ///
  /// In en, this message translates to:
  /// **'Add your job title and phone number. If we still need your birth date, add it here too; it stays private.'**
  String get guideSetupReqDesc;

  /// No description provided for @guideSetupContinueTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get guideSetupContinueTitle;

  /// No description provided for @guideSetupContinueDesc.
  ///
  /// In en, this message translates to:
  /// **'Checks this page, then goes to the next one.'**
  String get guideSetupContinueDesc;

  /// No description provided for @guideSetupLogoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get guideSetupLogoutTitle;

  /// No description provided for @guideSetupLogoutDesc.
  ///
  /// In en, this message translates to:
  /// **'This signs you out. Log in again anytime to continue.'**
  String get guideSetupLogoutDesc;

  /// No description provided for @guideSetupWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where you work'**
  String get guideSetupWhereTitle;

  /// No description provided for @guideSetupWhereDesc.
  ///
  /// In en, this message translates to:
  /// **'Add your city so you can find nearby jobs. A map pin makes distance filters work.'**
  String get guideSetupWhereDesc;

  /// No description provided for @guideSetupSkillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your skills'**
  String get guideSetupSkillsTitle;

  /// No description provided for @guideSetupSkillsDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick what you are best at. Clients and job alerts match on these skills. Optional.'**
  String get guideSetupSkillsDesc;

  /// No description provided for @guideSetupAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get guideSetupAboutTitle;

  /// No description provided for @guideSetupAboutDesc.
  ///
  /// In en, this message translates to:
  /// **'A short intro helps clients choose you.'**
  String get guideSetupAboutDesc;

  /// No description provided for @guideSetupSectionSkills.
  ///
  /// In en, this message translates to:
  /// **'Your skills'**
  String get guideSetupSectionSkills;

  /// No description provided for @guideSetupBestTitle.
  ///
  /// In en, this message translates to:
  /// **'Best at'**
  String get guideSetupBestTitle;

  /// No description provided for @guideSetupBestDesc.
  ///
  /// In en, this message translates to:
  /// **'Your top skills, up to three. Clients see these first.'**
  String get guideSetupBestDesc;

  /// No description provided for @guideSetupLearningTitle.
  ///
  /// In en, this message translates to:
  /// **'Still learning'**
  String get guideSetupLearningTitle;

  /// No description provided for @guideSetupLearningDesc.
  ///
  /// In en, this message translates to:
  /// **'Up to three skills you are building. Rate each from 1 to 3 stars.'**
  String get guideSetupLearningDesc;

  /// No description provided for @guideSetupAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a skill'**
  String get guideSetupAddTitle;

  /// No description provided for @guideSetupAddDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick from the list or type your own.'**
  String get guideSetupAddDesc;

  /// No description provided for @guideSetupPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get guideSetupPhotoTitle;

  /// No description provided for @guideSetupPhotoDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the camera to add a clear front-facing photo. A plain background is best.'**
  String get guideSetupPhotoDesc;

  /// No description provided for @guideSetupPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a photo'**
  String get guideSetupPickTitle;

  /// No description provided for @guideSetupPickDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose one from your gallery or take a new one.'**
  String get guideSetupPickDesc;

  /// No description provided for @guideSetupWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why we ask'**
  String get guideSetupWhyTitle;

  /// No description provided for @guideSetupWhyDesc.
  ///
  /// In en, this message translates to:
  /// **'Clients trust verified freelancers. An admin reviews your selfie before you are verified.'**
  String get guideSetupWhyDesc;

  /// No description provided for @guideSetupSelfieTitle.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID'**
  String get guideSetupSelfieTitle;

  /// No description provided for @guideSetupSelfieDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold your ID next to your face and take one photo.'**
  String get guideSetupSelfieDesc;

  /// No description provided for @guideSetupSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get guideSetupSaveTitle;

  /// No description provided for @guideSetupSaveDesc.
  ///
  /// In en, this message translates to:
  /// **'Finishes setup and opens the app. You need the selfie first.'**
  String get guideSetupSaveDesc;

  /// No description provided for @guideQrDispCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Site QR code'**
  String get guideQrDispCodeTitle;

  /// No description provided for @guideQrDispCodeDesc.
  ///
  /// In en, this message translates to:
  /// **'Freelancers scan this code at the site to clock in or out. It only records attendance.'**
  String get guideQrDispCodeDesc;

  /// No description provided for @guideQrDispShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share or print'**
  String get guideQrDispShareTitle;

  /// No description provided for @guideQrDispShareDesc.
  ///
  /// In en, this message translates to:
  /// **'Sends a poster image to print and put up at the site.'**
  String get guideQrDispShareDesc;

  /// No description provided for @guideQrDispRegenTitle.
  ///
  /// In en, this message translates to:
  /// **'Regenerate QR'**
  String get guideQrDispRegenTitle;

  /// No description provided for @guideQrDispRegenDesc.
  ///
  /// In en, this message translates to:
  /// **'Makes a new code. The old printed code stops working, so print and post the new one.'**
  String get guideQrDispRegenDesc;

  /// No description provided for @guideEmpVerifScoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Trust score'**
  String get guideEmpVerifScoreTitle;

  /// No description provided for @guideEmpVerifScoreDesc.
  ///
  /// In en, this message translates to:
  /// **'Verification is required to post jobs. Once an admin accepts your ID selfie or company docs, you can post and get a Verified badge.'**
  String get guideEmpVerifScoreDesc;

  /// No description provided for @guideEmpVerifHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Hiring history'**
  String get guideEmpVerifHistoryTitle;

  /// No description provided for @guideEmpVerifHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'This grows as you complete hires and mark them as paid.'**
  String get guideEmpVerifHistoryDesc;

  /// No description provided for @guideEmpVerifPathTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a path'**
  String get guideEmpVerifPathTitle;

  /// No description provided for @guideEmpVerifPathDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick Personal ID or Company. Company also asks for business details.'**
  String get guideEmpVerifPathDesc;

  /// No description provided for @guideEmpVerifUploadPersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID'**
  String get guideEmpVerifUploadPersonalTitle;

  /// No description provided for @guideEmpVerifUploadPersonalDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold your ID next to your face and take a clear photo. An admin reviews it later.'**
  String get guideEmpVerifUploadPersonalDesc;

  /// No description provided for @guideEmpVerifUploadCompanyTitle.
  ///
  /// In en, this message translates to:
  /// **'Company document'**
  String get guideEmpVerifUploadCompanyTitle;

  /// No description provided for @guideEmpVerifUploadCompanyDesc.
  ///
  /// In en, this message translates to:
  /// **'Add a clear photo of a company document. An admin reviews it later.'**
  String get guideEmpVerifUploadCompanyDesc;

  /// No description provided for @guideEmpVerifSubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get guideEmpVerifSubmitTitle;

  /// No description provided for @guideEmpVerifSubmitDesc.
  ///
  /// In en, this message translates to:
  /// **'Stays grey until you pick a photo. Updating sends it for review again.'**
  String get guideEmpVerifSubmitDesc;

  /// No description provided for @guideOnbEditBoxesTitle.
  ///
  /// In en, this message translates to:
  /// **'Instruction boxes'**
  String get guideOnbEditBoxesTitle;

  /// No description provided for @guideOnbEditBoxesDesc.
  ///
  /// In en, this message translates to:
  /// **'Fill in where to go, when to arrive and who to contact.'**
  String get guideOnbEditBoxesDesc;

  /// No description provided for @guideOnbEditDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get guideOnbEditDraftTitle;

  /// No description provided for @guideOnbEditDraftDesc.
  ///
  /// In en, this message translates to:
  /// **'Keeps your notes here. The freelancer is not told yet.'**
  String get guideOnbEditDraftDesc;

  /// No description provided for @guideOnbEditPublishTitle.
  ///
  /// In en, this message translates to:
  /// **'Publish to freelancer'**
  String get guideOnbEditPublishTitle;

  /// No description provided for @guideOnbEditPublishDesc.
  ///
  /// In en, this message translates to:
  /// **'Sends these instructions to the freelancer you hired. They confirm they have read them.'**
  String get guideOnbEditPublishDesc;

  /// No description provided for @guideChatRelatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Related work'**
  String get guideChatRelatedTitle;

  /// No description provided for @guideChatRelatedDesc.
  ///
  /// In en, this message translates to:
  /// **'See the jobs and contracts you share with this person.'**
  String get guideChatRelatedDesc;

  /// No description provided for @guideChatMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get guideChatMenuTitle;

  /// No description provided for @guideChatMenuDesc.
  ///
  /// In en, this message translates to:
  /// **'View profile, block or report this person.'**
  String get guideChatMenuDesc;

  /// No description provided for @guideChatWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get guideChatWriteTitle;

  /// No description provided for @guideChatWriteDesc.
  ///
  /// In en, this message translates to:
  /// **'Type here and tap send.'**
  String get guideChatWriteDesc;

  /// No description provided for @guideChatSectionOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get guideChatSectionOffers;

  /// No description provided for @guideChatOfferCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Application price'**
  String get guideChatOfferCardTitle;

  /// No description provided for @guideChatOfferCardClientDesc.
  ///
  /// In en, this message translates to:
  /// **'What the freelancer proposed: price, duration and message.'**
  String get guideChatOfferCardClientDesc;

  /// No description provided for @guideChatOfferCardSellerDesc.
  ///
  /// In en, this message translates to:
  /// **'Your price, duration and message, as the client sees them.'**
  String get guideChatOfferCardSellerDesc;

  /// No description provided for @guideChatOfferActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject, counter or hire'**
  String get guideChatOfferActionsTitle;

  /// No description provided for @guideChatOfferActionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Hire accepts this price. Counter offer proposes a different price. Reject declines it. Only shown while pending.'**
  String get guideChatOfferActionsDesc;

  /// No description provided for @guideChatOfferStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer status'**
  String get guideChatOfferStatusTitle;

  /// No description provided for @guideChatOfferStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Pending, accepted or rejected. The client decides.'**
  String get guideChatOfferStatusDesc;

  /// No description provided for @guideAttHubScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get guideAttHubScanTitle;

  /// No description provided for @guideAttHubScanDesc.
  ///
  /// In en, this message translates to:
  /// **'At the job site, scan the QR the client shows to clock in.'**
  String get guideAttHubScanDesc;

  /// No description provided for @guideAttHubJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Your on-site job'**
  String get guideAttHubJobTitle;

  /// No description provided for @guideAttHubJobDesc.
  ///
  /// In en, this message translates to:
  /// **'Clock in and out here. Hours go to the client for review.'**
  String get guideAttHubJobDesc;

  /// No description provided for @guideAttHubContractTitle.
  ///
  /// In en, this message translates to:
  /// **'Open contract'**
  String get guideAttHubContractTitle;

  /// No description provided for @guideAttHubContractDesc.
  ///
  /// In en, this message translates to:
  /// **'See the full contract, payment and messages.'**
  String get guideAttHubContractDesc;

  /// No description provided for @guideAttHubSectionClocking.
  ///
  /// In en, this message translates to:
  /// **'Clocking in'**
  String get guideAttHubSectionClocking;

  /// No description provided for @guideAttHubModeTitle.
  ///
  /// In en, this message translates to:
  /// **'How this job works'**
  String get guideAttHubModeTitle;

  /// No description provided for @guideAttHubModeDesc.
  ///
  /// In en, this message translates to:
  /// **'The label shows how this job tracks time: QR scan or clock in and out.'**
  String get guideAttHubModeDesc;

  /// No description provided for @guideAttHubActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get guideAttHubActionsTitle;

  /// No description provided for @guideAttHubActionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan or tap here when you start. Clock out when you finish; hours are sent for review.'**
  String get guideAttHubActionsDesc;

  /// No description provided for @guideAttHubTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get guideAttHubTodayTitle;

  /// No description provided for @guideAttHubTodayDesc.
  ///
  /// In en, this message translates to:
  /// **'Your clock-ins and outs for today appear here.'**
  String get guideAttHubTodayDesc;

  /// No description provided for @guideAttScanFrameTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR'**
  String get guideAttScanFrameTitle;

  /// No description provided for @guideAttScanFrameDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold your phone steady so the QR fits on screen. It scans by itself.'**
  String get guideAttScanFrameDesc;

  /// No description provided for @guideAttScanListTitle.
  ///
  /// In en, this message translates to:
  /// **'Need the list?'**
  String get guideAttScanListTitle;

  /// No description provided for @guideAttScanListDesc.
  ///
  /// In en, this message translates to:
  /// **'Not at the right job? Open your on-site jobs from here.'**
  String get guideAttScanListDesc;

  /// No description provided for @guideAttConfirmJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Check the job'**
  String get guideAttConfirmJobTitle;

  /// No description provided for @guideAttConfirmJobDesc.
  ///
  /// In en, this message translates to:
  /// **'Make sure this is the right job and site before you confirm.'**
  String get guideAttConfirmJobDesc;

  /// No description provided for @guideAttConfirmTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'In or out'**
  String get guideAttConfirmTypeTitle;

  /// No description provided for @guideAttConfirmTypeDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick Clock in when you start, Clock out when you finish. We pre-select the likely one.'**
  String get guideAttConfirmTypeDesc;

  /// No description provided for @guideAttConfirmOnceTitle.
  ///
  /// In en, this message translates to:
  /// **'One scan a day'**
  String get guideAttConfirmOnceTitle;

  /// No description provided for @guideAttConfirmOnceDesc.
  ///
  /// In en, this message translates to:
  /// **'This job needs one check-in scan per day. No clock-out scan.'**
  String get guideAttConfirmOnceDesc;

  /// No description provided for @guideAttConfirmLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location check'**
  String get guideAttConfirmLocationTitle;

  /// No description provided for @guideAttConfirmLocationDesc.
  ///
  /// In en, this message translates to:
  /// **'We use your phone location to confirm you are at the site. Allow location when asked.'**
  String get guideAttConfirmLocationDesc;

  /// No description provided for @guideAttConfirmButtonTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get guideAttConfirmButtonTitle;

  /// No description provided for @guideAttConfirmButtonDesc.
  ///
  /// In en, this message translates to:
  /// **'Records your time. Hours go to the client for review.'**
  String get guideAttConfirmButtonDesc;

  /// No description provided for @guideContractsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get guideContractsFilterTitle;

  /// No description provided for @guideContractsFilterDesc.
  ///
  /// In en, this message translates to:
  /// **'Narrow the list to active, delivered or completed contracts.'**
  String get guideContractsFilterDesc;

  /// No description provided for @guideContractsStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get guideContractsStatusTitle;

  /// No description provided for @guideContractsStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'The colour and label show the contract\'s stage.'**
  String get guideContractsStatusDesc;

  /// No description provided for @guideContractsOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a contract'**
  String get guideContractsOpenTitle;

  /// No description provided for @guideContractsOpenDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap to see delivery, hours and payment.'**
  String get guideContractsOpenDesc;

  /// No description provided for @guideMyJobsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter jobs'**
  String get guideMyJobsFilterTitle;

  /// No description provided for @guideMyJobsFilterDesc.
  ///
  /// In en, this message translates to:
  /// **'Show Shift, Full-time or Part-time jobs only.'**
  String get guideMyJobsFilterDesc;

  /// No description provided for @guideMyJobsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your job post'**
  String get guideMyJobsCardTitle;

  /// No description provided for @guideMyJobsCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a job to review applicants and hire.'**
  String get guideMyJobsCardDesc;

  /// No description provided for @guideMyJobsPostTitle.
  ///
  /// In en, this message translates to:
  /// **'Post a job'**
  String get guideMyJobsPostTitle;

  /// No description provided for @guideMyJobsPostDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap + to start a new job post.'**
  String get guideMyJobsPostDesc;

  /// No description provided for @guideApplicationsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter applications'**
  String get guideApplicationsFilterTitle;

  /// No description provided for @guideApplicationsFilterDesc.
  ///
  /// In en, this message translates to:
  /// **'Filter your applications by status: Pending, Accepted, Rejected or All.'**
  String get guideApplicationsFilterDesc;

  /// No description provided for @guideApplicationsApplicantTitle.
  ///
  /// In en, this message translates to:
  /// **'Applicant'**
  String get guideApplicationsApplicantTitle;

  /// No description provided for @guideApplicationsApplicantDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the name for their profile or the chat icon to message them.'**
  String get guideApplicationsApplicantDesc;

  /// No description provided for @guideApplicationsJobTitle.
  ///
  /// In en, this message translates to:
  /// **'The job'**
  String get guideApplicationsJobTitle;

  /// No description provided for @guideApplicationsJobDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap to open the job and all its applicants.'**
  String get guideApplicationsJobDesc;

  /// No description provided for @guideApplicationsHireTitle.
  ///
  /// In en, this message translates to:
  /// **'Hire or reject'**
  String get guideApplicationsHireTitle;

  /// No description provided for @guideApplicationsHireDesc.
  ///
  /// In en, this message translates to:
  /// **'Hire starts a contract right away. Reject declines the application.'**
  String get guideApplicationsHireDesc;

  /// No description provided for @guideContractDetailsMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get guideContractDetailsMoreTitle;

  /// No description provided for @guideContractDetailsMoreDesc.
  ///
  /// In en, this message translates to:
  /// **'Message the freelancer or report a problem.'**
  String get guideContractDetailsMoreDesc;

  /// No description provided for @guideContractDetailsStageTitle.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get guideContractDetailsStageTitle;

  /// No description provided for @guideContractDetailsStageDesc.
  ///
  /// In en, this message translates to:
  /// **'Check this box for what to do next, such as reviewing a delivery.'**
  String get guideContractDetailsStageDesc;

  /// No description provided for @guideContractDetailsSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Contract summary'**
  String get guideContractDetailsSummaryTitle;

  /// No description provided for @guideContractDetailsSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Freelancer, amount, deadline and status in one place.'**
  String get guideContractDetailsSummaryDesc;

  /// No description provided for @guideContractDetailsActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Main action'**
  String get guideContractDetailsActionTitle;

  /// No description provided for @guideContractDetailsActionDesc.
  ///
  /// In en, this message translates to:
  /// **'This button changes with the stage. After delivery, tap Mark job complete to close it.'**
  String get guideContractDetailsActionDesc;

  /// No description provided for @guideContractDetailsSectionMore.
  ///
  /// In en, this message translates to:
  /// **'More on this contract'**
  String get guideContractDetailsSectionMore;

  /// No description provided for @guideContractDetailsCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancellation request'**
  String get guideContractDetailsCancelTitle;

  /// No description provided for @guideContractDetailsCancelDesc.
  ///
  /// In en, this message translates to:
  /// **'The freelancer asked to cancel. Keep the contract or approve the request.'**
  String get guideContractDetailsCancelDesc;

  /// No description provided for @guideContractDetailsPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment record'**
  String get guideContractDetailsPaymentTitle;

  /// No description provided for @guideContractDetailsPaymentDesc.
  ///
  /// In en, this message translates to:
  /// **'Payments happen outside the app. Mark it as paid here as a shared record.'**
  String get guideContractDetailsPaymentDesc;

  /// No description provided for @guideContractDetailsSiteTitle.
  ///
  /// In en, this message translates to:
  /// **'Site setup'**
  String get guideContractDetailsSiteTitle;

  /// No description provided for @guideContractDetailsSiteDesc.
  ///
  /// In en, this message translates to:
  /// **'First-day instructions and the attendance QR for this job.'**
  String get guideContractDetailsSiteDesc;

  /// No description provided for @guideContractDetailsAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance today'**
  String get guideContractDetailsAttendanceTitle;

  /// No description provided for @guideContractDetailsAttendanceDesc.
  ///
  /// In en, this message translates to:
  /// **'See who has clocked in today.'**
  String get guideContractDetailsAttendanceDesc;

  /// No description provided for @guideContractDetailsHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Hour reports'**
  String get guideContractDetailsHoursTitle;

  /// No description provided for @guideContractDetailsHoursDesc.
  ///
  /// In en, this message translates to:
  /// **'Freelancers report hours here. Accept or decline each one.'**
  String get guideContractDetailsHoursDesc;

  /// No description provided for @guideSellerContractSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your contract'**
  String get guideSellerContractSummaryTitle;

  /// No description provided for @guideSellerContractSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'The job, the agreed amount and the current status.'**
  String get guideSellerContractSummaryDesc;

  /// No description provided for @guideSellerContractOnboardTitle.
  ///
  /// In en, this message translates to:
  /// **'First-day instructions'**
  String get guideSellerContractOnboardTitle;

  /// No description provided for @guideSellerContractOnboardDesc.
  ///
  /// In en, this message translates to:
  /// **'The client shared instructions. Read them before day one.'**
  String get guideSellerContractOnboardDesc;

  /// No description provided for @guideSellerContractAttendTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get guideSellerContractAttendTitle;

  /// No description provided for @guideSellerContractAttendDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR or clock in and out here for on-site work.'**
  String get guideSellerContractAttendDesc;

  /// No description provided for @guideSellerContractHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Hour reports'**
  String get guideSellerContractHoursTitle;

  /// No description provided for @guideSellerContractHoursDesc.
  ///
  /// In en, this message translates to:
  /// **'Your hours are sent automatically when you clock out. The client accepts or declines them.'**
  String get guideSellerContractHoursDesc;

  /// No description provided for @guideSellerContractDeliverTitle.
  ///
  /// In en, this message translates to:
  /// **'Deliver work'**
  String get guideSellerContractDeliverTitle;

  /// No description provided for @guideSellerContractDeliverDesc.
  ///
  /// In en, this message translates to:
  /// **'When the job is done, send your work here. Add proof and a short note.'**
  String get guideSellerContractDeliverDesc;

  /// No description provided for @guideSellerContractSectionMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages and changes'**
  String get guideSellerContractSectionMessages;

  /// No description provided for @guideSellerContractMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Message client'**
  String get guideSellerContractMessageTitle;

  /// No description provided for @guideSellerContractMessageDesc.
  ///
  /// In en, this message translates to:
  /// **'Chat with the client about this contract.'**
  String get guideSellerContractMessageDesc;

  /// No description provided for @guideSellerContractReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get guideSellerContractReportTitle;

  /// No description provided for @guideSellerContractReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Report a problem with the client or this contract.'**
  String get guideSellerContractReportDesc;

  /// No description provided for @guideSellerContractCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Request cancel'**
  String get guideSellerContractCancelTitle;

  /// No description provided for @guideSellerContractCancelDesc.
  ///
  /// In en, this message translates to:
  /// **'The client must agree before the contract is cancelled. You can withdraw the request.'**
  String get guideSellerContractCancelDesc;

  /// No description provided for @guideSellerContractSectionDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery and payment'**
  String get guideSellerContractSectionDelivery;

  /// No description provided for @guideSellerContractDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your delivery'**
  String get guideSellerContractDeliveryTitle;

  /// No description provided for @guideSellerContractDeliveryDesc.
  ///
  /// In en, this message translates to:
  /// **'What you sent to the client, with files.'**
  String get guideSellerContractDeliveryDesc;

  /// No description provided for @guideSellerContractPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get guideSellerContractPaidTitle;

  /// No description provided for @guideSellerContractPaidDesc.
  ///
  /// In en, this message translates to:
  /// **'After the client pays you outside the app, mark it here. HupWorks does not move money.'**
  String get guideSellerContractPaidDesc;

  /// No description provided for @guideSellerContractPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancellation request'**
  String get guideSellerContractPendingTitle;

  /// No description provided for @guideSellerContractPendingDesc.
  ///
  /// In en, this message translates to:
  /// **'A cancel request is waiting for an answer. You can withdraw it below.'**
  String get guideSellerContractPendingDesc;

  /// No description provided for @guideSellerContractsPillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get guideSellerContractsPillsTitle;

  /// No description provided for @guideSellerContractsPillsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a pill to see only active, completed or delivered contracts.'**
  String get guideSellerContractsPillsDesc;

  /// No description provided for @guideSellerContractsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'A contract'**
  String get guideSellerContractsCardTitle;

  /// No description provided for @guideSellerContractsCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Each card is one job you were hired for. Tap to open it.'**
  String get guideSellerContractsCardDesc;

  /// No description provided for @guideSellerContractsStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get guideSellerContractsStatusTitle;

  /// No description provided for @guideSellerContractsStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Shows where the work stands, for example active or delivered.'**
  String get guideSellerContractsStatusDesc;

  /// No description provided for @guideSellerContractsTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get guideSellerContractsTimeTitle;

  /// No description provided for @guideSellerContractsTimeDesc.
  ///
  /// In en, this message translates to:
  /// **'How long you have to deliver.'**
  String get guideSellerContractsTimeDesc;

  /// No description provided for @guideSellerAppsSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get guideSellerAppsSearchTitle;

  /// No description provided for @guideSellerAppsSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Find an application by job title.'**
  String get guideSellerAppsSearchDesc;

  /// No description provided for @guideSellerAppsTabsTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get guideSellerAppsTabsTitle;

  /// No description provided for @guideSellerAppsTabsDesc.
  ///
  /// In en, this message translates to:
  /// **'Pending means waiting for the client. Accepted means you were hired.'**
  String get guideSellerAppsTabsDesc;

  /// No description provided for @guideSellerAppsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'An application'**
  String get guideSellerAppsCardTitle;

  /// No description provided for @guideSellerAppsCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Each card is a job you applied to, with your price and status.'**
  String get guideSellerAppsCardDesc;

  /// No description provided for @guideSellerAppsWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get guideSellerAppsWithdrawTitle;

  /// No description provided for @guideSellerAppsWithdrawDesc.
  ///
  /// In en, this message translates to:
  /// **'Changed your mind? Withdraw a pending application before the client decides.'**
  String get guideSellerAppsWithdrawDesc;

  /// No description provided for @guideSellerAppsMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Message client'**
  String get guideSellerAppsMessageTitle;

  /// No description provided for @guideSellerAppsMessageDesc.
  ///
  /// In en, this message translates to:
  /// **'Chat with the client about this job.'**
  String get guideSellerAppsMessageDesc;

  /// No description provided for @guideSellerAppsAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Open attendance'**
  String get guideSellerAppsAttendanceTitle;

  /// No description provided for @guideSellerAppsAttendanceDesc.
  ///
  /// In en, this message translates to:
  /// **'For on-site jobs, open attendance to scan the QR and clock in.'**
  String get guideSellerAppsAttendanceDesc;

  /// No description provided for @guideSellerAppsInstructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'First-day instructions'**
  String get guideSellerAppsInstructionsTitle;

  /// No description provided for @guideSellerAppsInstructionsDesc.
  ///
  /// In en, this message translates to:
  /// **'The client sent instructions. Tap to read them before day one.'**
  String get guideSellerAppsInstructionsDesc;

  /// No description provided for @guideDeliverAttachTitle.
  ///
  /// In en, this message translates to:
  /// **'Add proof'**
  String get guideDeliverAttachTitle;

  /// No description provided for @guideDeliverAttachDesc.
  ///
  /// In en, this message translates to:
  /// **'Attach photos or a file as proof of your work. Optional, up to 1 GB.'**
  String get guideDeliverAttachDesc;

  /// No description provided for @guideDeliverMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Describe your work'**
  String get guideDeliverMessageTitle;

  /// No description provided for @guideDeliverMessageDesc.
  ///
  /// In en, this message translates to:
  /// **'Tell the client what you did. Optional: if you leave it empty, we send “Work finished.”'**
  String get guideDeliverMessageDesc;

  /// No description provided for @guideDeliverSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get guideDeliverSendTitle;

  /// No description provided for @guideDeliverSendDesc.
  ///
  /// In en, this message translates to:
  /// **'Sends your delivery to the client, who then reviews it.'**
  String get guideDeliverSendDesc;

  /// No description provided for @guideJobAlertsRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Your alerts'**
  String get guideJobAlertsRuleTitle;

  /// No description provided for @guideJobAlertsRuleDesc.
  ///
  /// In en, this message translates to:
  /// **'Each alert is a saved search. Tap one to edit it.'**
  String get guideJobAlertsRuleDesc;

  /// No description provided for @guideJobAlertsSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on or off'**
  String get guideJobAlertsSwitchTitle;

  /// No description provided for @guideJobAlertsSwitchDesc.
  ///
  /// In en, this message translates to:
  /// **'Switch an alert off to pause notifications without deleting it.'**
  String get guideJobAlertsSwitchDesc;

  /// No description provided for @guideJobAlertsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New alert'**
  String get guideJobAlertsNewTitle;

  /// No description provided for @guideJobAlertsNewDesc.
  ///
  /// In en, this message translates to:
  /// **'Create another alert for different skills or places.'**
  String get guideJobAlertsNewDesc;

  /// No description provided for @guideHireReaderHintTitle.
  ///
  /// In en, this message translates to:
  /// **'On-site check-in'**
  String get guideHireReaderHintTitle;

  /// No description provided for @guideHireReaderHintDesc.
  ///
  /// In en, this message translates to:
  /// **'When you arrive, use Scan attendance QR on your contract.'**
  String get guideHireReaderHintDesc;

  /// No description provided for @guideHireReaderCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Read the details'**
  String get guideHireReaderCardTitle;

  /// No description provided for @guideHireReaderCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Each card is one topic the client wrote for your first day.'**
  String get guideHireReaderCardDesc;

  /// No description provided for @guideHireReaderReadTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm you read it'**
  String get guideHireReaderReadTitle;

  /// No description provided for @guideHireReaderReadDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap when done. This records that you read the instructions.'**
  String get guideHireReaderReadDesc;

  /// No description provided for @guideIdentityScoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Trust score'**
  String get guideIdentityScoreTitle;

  /// No description provided for @guideIdentityScoreDesc.
  ///
  /// In en, this message translates to:
  /// **'Your profile photo and your ID selfie each add points once an admin accepts them.'**
  String get guideIdentityScoreDesc;

  /// No description provided for @guideIdentityStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Review status'**
  String get guideIdentityStatusTitle;

  /// No description provided for @guideIdentityStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Pending means waiting for an admin. If it was rejected, the reason is shown here.'**
  String get guideIdentityStatusDesc;

  /// No description provided for @guideIdentitySelfieTitle.
  ///
  /// In en, this message translates to:
  /// **'Selfie with ID'**
  String get guideIdentitySelfieTitle;

  /// No description provided for @guideIdentitySelfieDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold your ID next to your face and take a clear photo. Tap to add or change it.'**
  String get guideIdentitySelfieDesc;

  /// No description provided for @guideIdentitySubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get guideIdentitySubmitTitle;

  /// No description provided for @guideIdentitySubmitDesc.
  ///
  /// In en, this message translates to:
  /// **'Turns on after you add a photo. An admin checks it, which can take a while.'**
  String get guideIdentitySubmitDesc;

  /// No description provided for @guideSellerAppsSectionHired.
  ///
  /// In en, this message translates to:
  /// **'After you are hired'**
  String get guideSellerAppsSectionHired;

  /// No description provided for @guideNothingToShow.
  ///
  /// In en, this message translates to:
  /// **'Nothing to explain here yet'**
  String get guideNothingToShow;

  /// No description provided for @clientStatRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get clientStatRating;

  /// No description provided for @onboardingSectionWhere.
  ///
  /// In en, this message translates to:
  /// **'Where to go'**
  String get onboardingSectionWhere;

  /// No description provided for @onboardingSectionWhen.
  ///
  /// In en, this message translates to:
  /// **'When to arrive'**
  String get onboardingSectionWhen;

  /// No description provided for @onboardingSectionWho.
  ///
  /// In en, this message translates to:
  /// **'Who to contact'**
  String get onboardingSectionWho;

  /// No description provided for @onboardingSectionAccess.
  ///
  /// In en, this message translates to:
  /// **'Building access'**
  String get onboardingSectionAccess;

  /// No description provided for @onboardingSectionRules.
  ///
  /// In en, this message translates to:
  /// **'Site rules'**
  String get onboardingSectionRules;

  /// No description provided for @onboardingSectionEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get onboardingSectionEmergency;

  /// No description provided for @onboardingSectionGeneric.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get onboardingSectionGeneric;

  /// No description provided for @clientTapToViewProfile.
  ///
  /// In en, this message translates to:
  /// **'Tap to view full client profile'**
  String get clientTapToViewProfile;

  /// No description provided for @inviteCopyCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Copy invite code'**
  String get inviteCopyCodeLabel;

  /// No description provided for @jobNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get jobNoDescription;

  /// No description provided for @contractAgreedInChat.
  ///
  /// In en, this message translates to:
  /// **'Agreed in chat'**
  String get contractAgreedInChat;

  /// No description provided for @contractPerJobAgreement.
  ///
  /// In en, this message translates to:
  /// **'Per job agreement'**
  String get contractPerJobAgreement;

  /// No description provided for @contractUnlimitedRevisions.
  ///
  /// In en, this message translates to:
  /// **'Unlimited revisions'**
  String get contractUnlimitedRevisions;

  /// No description provided for @contractDurationDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String contractDurationDays(int count);

  /// No description provided for @contractDurationHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour} other{{count} hours}}'**
  String contractDurationHours(int count);

  /// No description provided for @contractRevisionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 revision} other{{count} revisions}}'**
  String contractRevisionsCount(int count);

  /// No description provided for @authErrorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side while creating your account. Please try again in a few minutes.'**
  String get authErrorServer;

  /// No description provided for @authErrorRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many emails were requested. Please wait a few minutes and try again.'**
  String get authErrorRateLimit;

  /// No description provided for @authErrorEmailSend.
  ///
  /// In en, this message translates to:
  /// **'We could not send the confirmation email. Please check the address and try again later.'**
  String get authErrorEmailSend;

  /// No description provided for @authErrorAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Try logging in instead.'**
  String get authErrorAlreadyRegistered;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'This password is too weak. Choose a longer, less common password.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorEmailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your email first. Check your inbox for the link.'**
  String get authErrorEmailNotConfirmed;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorGeneric;

  /// No description provided for @authErrorSamePassword.
  ///
  /// In en, this message translates to:
  /// **'The new password must be different from your current one.'**
  String get authErrorSamePassword;

  /// No description provided for @authErrorLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This link or code has expired. Please request a new one.'**
  String get authErrorLinkExpired;

  /// No description provided for @authErrorSignupDisabled.
  ///
  /// In en, this message translates to:
  /// **'Sign-ups are currently unavailable. Please try again later.'**
  String get authErrorSignupDisabled;

  /// No description provided for @authErrorUserBanned.
  ///
  /// In en, this message translates to:
  /// **'This account has been blocked. Contact support if you think this is a mistake.'**
  String get authErrorUserBanned;

  /// No description provided for @authPasswordStrengthWeak.
  ///
  /// In en, this message translates to:
  /// **'Strength: Weak'**
  String get authPasswordStrengthWeak;

  /// No description provided for @authPasswordStrengthMedium.
  ///
  /// In en, this message translates to:
  /// **'Strength: Medium'**
  String get authPasswordStrengthMedium;

  /// No description provided for @authPasswordStrengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Strength: Strong'**
  String get authPasswordStrengthStrong;

  /// No description provided for @authPasswordStrengthHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: use 8+ characters with a number and a symbol.'**
  String get authPasswordStrengthHint;

  /// No description provided for @recentJobPostedOn.
  ///
  /// In en, this message translates to:
  /// **'Posted {date}'**
  String recentJobPostedOn(String date);

  /// No description provided for @notificationDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get notificationDeleteAction;

  /// No description provided for @notificationDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this notification?'**
  String get notificationDeleteConfirmTitle;

  /// No description provided for @notificationDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get notificationDeleteConfirmBody;

  /// No description provided for @notificationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Notification deleted'**
  String get notificationDeleted;

  /// No description provided for @deleteAllNotifications.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get deleteAllNotifications;

  /// No description provided for @deleteAllNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all notifications?'**
  String get deleteAllNotificationsTitle;

  /// No description provided for @deleteAllNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all notifications? This cannot be undone.'**
  String get deleteAllNotificationsBody;

  /// No description provided for @allNotificationsDeleted.
  ///
  /// In en, this message translates to:
  /// **'All notifications deleted'**
  String get allNotificationsDeleted;

  /// No description provided for @attendanceStatusCheckedInShift.
  ///
  /// In en, this message translates to:
  /// **'Checked in this shift'**
  String get attendanceStatusCheckedInShift;

  /// No description provided for @attendanceStatusNotCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Not checked in yet'**
  String get attendanceStatusNotCheckedIn;

  /// No description provided for @attendanceStatusClockedIn.
  ///
  /// In en, this message translates to:
  /// **'Clocked in'**
  String get attendanceStatusClockedIn;

  /// No description provided for @attendanceStatusClockedOut.
  ///
  /// In en, this message translates to:
  /// **'Clocked out'**
  String get attendanceStatusClockedOut;

  /// No description provided for @attendanceStatusNotClockedIn.
  ///
  /// In en, this message translates to:
  /// **'Not clocked in'**
  String get attendanceStatusNotClockedIn;

  /// No description provided for @drawerRatingReviews.
  ///
  /// In en, this message translates to:
  /// **'{rating} · {count, plural, =1{1 review} other{{count} reviews}}'**
  String drawerRatingReviews(String rating, int count);

  /// No description provided for @notificationNewMessage.
  ///
  /// In en, this message translates to:
  /// **'You have a new message.'**
  String get notificationNewMessage;

  /// No description provided for @notificationNewMessageAbout.
  ///
  /// In en, this message translates to:
  /// **'You have a new message about \"{context}\".'**
  String notificationNewMessageAbout(String context);

  /// No description provided for @notificationSentAttachment.
  ///
  /// In en, this message translates to:
  /// **'Sent an attachment'**
  String get notificationSentAttachment;

  /// No description provided for @budgetLongPerHour.
  ///
  /// In en, this message translates to:
  /// **'per hour'**
  String get budgetLongPerHour;

  /// No description provided for @budgetLongPerDay.
  ///
  /// In en, this message translates to:
  /// **'per day'**
  String get budgetLongPerDay;

  /// No description provided for @budgetLongPerMonth.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get budgetLongPerMonth;

  /// No description provided for @budgetLongFixedProject.
  ///
  /// In en, this message translates to:
  /// **'(fixed project)'**
  String get budgetLongFixedProject;

  /// No description provided for @budgetLongFixedTotal.
  ///
  /// In en, this message translates to:
  /// **'(fixed total)'**
  String get budgetLongFixedTotal;

  /// No description provided for @skillsTierTop.
  ///
  /// In en, this message translates to:
  /// **'Top skills (5★)'**
  String get skillsTierTop;

  /// No description provided for @skillsTierFour.
  ///
  /// In en, this message translates to:
  /// **'4★ skills'**
  String get skillsTierFour;

  /// No description provided for @skillsTierLow.
  ///
  /// In en, this message translates to:
  /// **'1–3★ skills'**
  String get skillsTierLow;

  /// No description provided for @authTermsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the Terms of Service. Please try again later.'**
  String get authTermsOpenFailed;

  /// No description provided for @employerVerifyRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your employer account to post jobs'**
  String get employerVerifyRequiredTitle;

  /// No description provided for @employerVerifyRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Employer verification is required (verplicht). You can post jobs once an admin has approved your personal ID or company documents.'**
  String get employerVerifyRequiredBody;

  /// No description provided for @employerVerifyRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'Your last verification was rejected. Submit it again to post jobs. Employer verification is required (verplicht).'**
  String get employerVerifyRejectedBody;

  /// No description provided for @employerVerifyPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification under review'**
  String get employerVerifyPendingTitle;

  /// No description provided for @employerVerifyPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Your employer verification is under review. You can post jobs as soon as an admin approves it.'**
  String get employerVerifyPendingBody;

  /// No description provided for @employerVerifyStartButton.
  ///
  /// In en, this message translates to:
  /// **'Verify now'**
  String get employerVerifyStartButton;

  /// No description provided for @employerVerifyViewStatusButton.
  ///
  /// In en, this message translates to:
  /// **'View verification status'**
  String get employerVerifyViewStatusButton;

  /// No description provided for @employerVerifyRequiredPostError.
  ///
  /// In en, this message translates to:
  /// **'Posting is blocked until your employer verification is approved.'**
  String get employerVerifyRequiredPostError;

  /// No description provided for @employerVerifyCheckFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check your verification'**
  String get employerVerifyCheckFailedTitle;

  /// No description provided for @employerVerifyCheckFailedBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t check your employer verification. Check your connection and try again.'**
  String get employerVerifyCheckFailedBody;

  /// No description provided for @pdTitle.
  ///
  /// In en, this message translates to:
  /// **'A few details before you start'**
  String get pdTitle;

  /// No description provided for @pdLead.
  ///
  /// In en, this message translates to:
  /// **'We need your date of birth to check that you are 16 or older. It stays private and is never shown to other users.'**
  String get pdLead;

  /// No description provided for @pdDobLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get pdDobLabel;

  /// No description provided for @pdDobDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get pdDobDay;

  /// No description provided for @pdDobMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get pdDobMonth;

  /// No description provided for @pdDobYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get pdDobYear;

  /// No description provided for @pdDobErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your date of birth.'**
  String get pdDobErrorEmpty;

  /// No description provided for @pdDobErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'That date doesn\'t exist. Check the day, month and year.'**
  String get pdDobErrorInvalid;

  /// No description provided for @pdDobErrorFuture.
  ///
  /// In en, this message translates to:
  /// **'Date of birth can\'t be in the future.'**
  String get pdDobErrorFuture;

  /// No description provided for @pdDobErrorUnder16.
  ///
  /// In en, this message translates to:
  /// **'You must be 16 or older to sign up for HupWorks.'**
  String get pdDobErrorUnder16;

  /// No description provided for @pdConsentIntro.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get pdConsentIntro;

  /// No description provided for @pdConsentPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get pdConsentPrivacy;

  /// No description provided for @pdConsentAnd.
  ///
  /// In en, this message translates to:
  /// **' and the '**
  String get pdConsentAnd;

  /// No description provided for @pdConsentTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get pdConsentTerms;

  /// No description provided for @pdConsentOutro.
  ///
  /// In en, this message translates to:
  /// **'. I understand that HupWorks stores my date of birth, name and address privately and only uses them for age checks, contracts and invoices.'**
  String get pdConsentOutro;

  /// No description provided for @pdConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Tick the box to continue.'**
  String get pdConsentRequired;

  /// No description provided for @pdSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Check your connection and try again.'**
  String get pdSaveError;

  /// No description provided for @pdTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pdTryAgain;

  /// No description provided for @pdInvalidValue.
  ///
  /// In en, this message translates to:
  /// **'One of the details isn\'t accepted. Check them and try again.'**
  String get pdInvalidValue;

  /// No description provided for @pdLinkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link. Please try again later.'**
  String get pdLinkOpenFailed;

  /// No description provided for @pdSaved.
  ///
  /// In en, this message translates to:
  /// **'Personal details saved'**
  String get pdSaved;

  /// No description provided for @pdSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal details (private)'**
  String get pdSectionTitle;

  /// No description provided for @pdSectionCallout.
  ///
  /// In en, this message translates to:
  /// **'Only you can see these details. They never appear on your public profile.'**
  String get pdSectionCallout;

  /// No description provided for @pdLegalName.
  ///
  /// In en, this message translates to:
  /// **'Legal name'**
  String get pdLegalName;

  /// No description provided for @pdLegalNameHint.
  ///
  /// In en, this message translates to:
  /// **'As on your ID. This is not your public name.'**
  String get pdLegalNameHint;

  /// No description provided for @pdStreet.
  ///
  /// In en, this message translates to:
  /// **'Street and house number'**
  String get pdStreet;

  /// No description provided for @pdPostal.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get pdPostal;

  /// No description provided for @pdErrLegalName.
  ///
  /// In en, this message translates to:
  /// **'Enter your legal name, or leave the field empty.'**
  String get pdErrLegalName;

  /// No description provided for @pdErrStreet.
  ///
  /// In en, this message translates to:
  /// **'Enter your street and house number, or leave the field empty.'**
  String get pdErrStreet;

  /// No description provided for @pdErrPostal.
  ///
  /// In en, this message translates to:
  /// **'Use the format 1234 AB.'**
  String get pdErrPostal;

  /// No description provided for @pdNotAddedYet.
  ///
  /// In en, this message translates to:
  /// **'Not added yet. Legal name and address are optional. We do ask for your date of birth.'**
  String get pdNotAddedYet;

  /// No description provided for @pdConsentRowTitle.
  ///
  /// In en, this message translates to:
  /// **'Consent'**
  String get pdConsentRowTitle;

  /// No description provided for @pdConsentRowValue.
  ///
  /// In en, this message translates to:
  /// **'Version {version}, accepted on {date}'**
  String pdConsentRowValue(String version, String date);

  /// No description provided for @pdTrustTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get pdTrustTitle;

  /// No description provided for @pdTrustMissing.
  ///
  /// In en, this message translates to:
  /// **'Complete your personal details. They stay private.'**
  String get pdTrustMissing;

  /// No description provided for @pdTrustDone.
  ///
  /// In en, this message translates to:
  /// **'Added. Only you can see them.'**
  String get pdTrustDone;

  /// No description provided for @pdTrustAdd.
  ///
  /// In en, this message translates to:
  /// **'Add personal details'**
  String get pdTrustAdd;

  /// No description provided for @pdConsentVersionCaption.
  ///
  /// In en, this message translates to:
  /// **'Consent text version: {version}'**
  String pdConsentVersionCaption(String version);

  /// No description provided for @pdSignupDobHelper.
  ///
  /// In en, this message translates to:
  /// **'You must be 16 or older. We keep this private.'**
  String get pdSignupDobHelper;

  /// No description provided for @pdLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your details. Check your connection and try again.'**
  String get pdLoadError;

  /// No description provided for @pdPublicSavedPrivateFailed.
  ///
  /// In en, this message translates to:
  /// **'Your profile was saved, but your private details were not. Check them and try again.'**
  String get pdPublicSavedPrivateFailed;

  /// No description provided for @invDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice details'**
  String get invDetailsTitle;

  /// No description provided for @invDetailsSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your name, address, tax and bank details for invoices'**
  String get invDetailsSettingsSubtitle;

  /// No description provided for @invDetailsMissingChip.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get invDetailsMissingChip;

  /// No description provided for @invDetailsCompleteChip.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get invDetailsCompleteChip;

  /// No description provided for @invPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your IBAN is private. It is only shown on invoices you send, to that employer.'**
  String get invPrivacyNote;

  /// No description provided for @invAddressPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your address will appear on your invoices. Use a business address if you prefer.'**
  String get invAddressPrivacyNote;

  /// No description provided for @invAccountantNote.
  ///
  /// In en, this message translates to:
  /// **'Check your tax details with your accountant. HupWorks is a tool, not tax advice.'**
  String get invAccountantNote;

  /// No description provided for @invChangesNewOnly.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to new invoices only.'**
  String get invChangesNewOnly;

  /// No description provided for @invCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get invCountry;

  /// No description provided for @invCountryNl.
  ///
  /// In en, this message translates to:
  /// **'Netherlands'**
  String get invCountryNl;

  /// No description provided for @invCountryOther.
  ///
  /// In en, this message translates to:
  /// **'Other country'**
  String get invCountryOther;

  /// No description provided for @invFieldCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Country code (2 letters, for example BE)'**
  String get invFieldCountryCode;

  /// No description provided for @invFieldLegalName.
  ///
  /// In en, this message translates to:
  /// **'Full name or business name'**
  String get invFieldLegalName;

  /// No description provided for @invFieldStreet.
  ///
  /// In en, this message translates to:
  /// **'Street and number'**
  String get invFieldStreet;

  /// No description provided for @invFieldPostal.
  ///
  /// In en, this message translates to:
  /// **'Postcode'**
  String get invFieldPostal;

  /// No description provided for @invFieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get invFieldCity;

  /// No description provided for @invFieldKvk.
  ///
  /// In en, this message translates to:
  /// **'KvK number'**
  String get invFieldKvk;

  /// No description provided for @invKvkHelper.
  ///
  /// In en, this message translates to:
  /// **'8 digits on your KvK extract'**
  String get invKvkHelper;

  /// No description provided for @invFieldVatId.
  ///
  /// In en, this message translates to:
  /// **'BTW id'**
  String get invFieldVatId;

  /// No description provided for @invVatIdHelper.
  ///
  /// In en, this message translates to:
  /// **'Example NL123456789B01. This is not your BSN.'**
  String get invVatIdHelper;

  /// No description provided for @invFieldIban.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get invFieldIban;

  /// No description provided for @invIbanHelper.
  ///
  /// In en, this message translates to:
  /// **'Employers pay you directly to this account.'**
  String get invIbanHelper;

  /// No description provided for @invFieldBic.
  ///
  /// In en, this message translates to:
  /// **'BIC (optional)'**
  String get invFieldBic;

  /// No description provided for @invVatSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get invVatSectionTitle;

  /// No description provided for @invRegimeStandard.
  ///
  /// In en, this message translates to:
  /// **'Charge VAT (21% or 9%)'**
  String get invRegimeStandard;

  /// No description provided for @invRegimeStandardHelper.
  ///
  /// In en, this message translates to:
  /// **'You pick 21% or 9% on each invoice line.'**
  String get invRegimeStandardHelper;

  /// No description provided for @invRegimeKor.
  ///
  /// In en, this message translates to:
  /// **'No VAT, KOR small business scheme'**
  String get invRegimeKor;

  /// No description provided for @invRegimeKorHelper.
  ///
  /// In en, this message translates to:
  /// **'The invoice will say VAT is not charged under the KOR.'**
  String get invRegimeKorHelper;

  /// No description provided for @invPaymentTerm.
  ///
  /// In en, this message translates to:
  /// **'Payment term'**
  String get invPaymentTerm;

  /// No description provided for @invFieldOtherTaxId.
  ///
  /// In en, this message translates to:
  /// **'Tax ID or company number (optional)'**
  String get invFieldOtherTaxId;

  /// No description provided for @invFieldOtherTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax name (for example VAT or GST)'**
  String get invFieldOtherTaxLabel;

  /// No description provided for @invFieldOtherTaxRate.
  ///
  /// In en, this message translates to:
  /// **'Tax rate in %'**
  String get invFieldOtherTaxRate;

  /// No description provided for @invOtherTaxRateHelper.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 if you do not charge tax.'**
  String get invOtherTaxRateHelper;

  /// No description provided for @invOtherCountryInfo.
  ///
  /// In en, this message translates to:
  /// **'Invoices are in euros for now. Only an IBAN is supported for bank details.'**
  String get invOtherCountryInfo;

  /// No description provided for @invErrRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get invErrRequired;

  /// No description provided for @invErrKvk.
  ///
  /// In en, this message translates to:
  /// **'Enter 8 digits'**
  String get invErrKvk;

  /// No description provided for @invErrVatId.
  ///
  /// In en, this message translates to:
  /// **'Format: NL123456789B01'**
  String get invErrVatId;

  /// No description provided for @invErrIban.
  ///
  /// In en, this message translates to:
  /// **'Check the IBAN'**
  String get invErrIban;

  /// No description provided for @invErrBic.
  ///
  /// In en, this message translates to:
  /// **'Check the BIC'**
  String get invErrBic;

  /// No description provided for @invErrCountry.
  ///
  /// In en, this message translates to:
  /// **'Enter 2 letters, for example BE'**
  String get invErrCountry;

  /// No description provided for @invErrRate.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 0 to 100'**
  String get invErrRate;

  /// No description provided for @invErrLabelLong.
  ///
  /// In en, this message translates to:
  /// **'Use at most 30 characters'**
  String get invErrLabelLong;

  /// No description provided for @invErrTooLong.
  ///
  /// In en, this message translates to:
  /// **'Too long'**
  String get invErrTooLong;

  /// No description provided for @invSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get invSave;

  /// No description provided for @invSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Invoice details saved'**
  String get invSavedSnack;

  /// No description provided for @invFixErrors.
  ///
  /// In en, this message translates to:
  /// **'Check the fields marked in red.'**
  String get invFixErrors;

  /// No description provided for @invDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get invDiscardTitle;

  /// No description provided for @invDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to the invoice details have not been saved.'**
  String get invDiscardBody;

  /// No description provided for @invDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get invDiscard;

  /// No description provided for @invKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get invKeepEditing;

  /// No description provided for @invLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your invoice details. Check your connection and try again.'**
  String get invLoadError;

  /// No description provided for @invTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get invTryAgain;

  /// No description provided for @invPaymentNotice.
  ///
  /// In en, this message translates to:
  /// **'HupWorks does not process payments. The employer pays the freelancer directly, for example to the IBAN on the invoice.'**
  String get invPaymentNotice;

  /// No description provided for @invPaymentNoticeShort.
  ///
  /// In en, this message translates to:
  /// **'Pay the freelancer directly. Not via HupWorks.'**
  String get invPaymentNoticeShort;

  /// No description provided for @invPaymentNoticeEmployer.
  ///
  /// In en, this message translates to:
  /// **'You pay outside the app. HupWorks never takes or holds money.'**
  String get invPaymentNoticeEmployer;

  /// No description provided for @invGateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your invoice details first'**
  String get invGateTitle;

  /// No description provided for @invGateBodyNl.
  ///
  /// In en, this message translates to:
  /// **'We need your name, address, KvK, BTW id and IBAN to put on the invoice.'**
  String get invGateBodyNl;

  /// No description provided for @invGateBodyOther.
  ///
  /// In en, this message translates to:
  /// **'We need your name, address and bank details to put on the invoice.'**
  String get invGateBodyOther;

  /// No description provided for @invGateAdd.
  ///
  /// In en, this message translates to:
  /// **'Add details'**
  String get invGateAdd;

  /// No description provided for @invGateNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get invGateNotNow;

  /// No description provided for @invErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get invErrGeneric;

  /// No description provided for @invErrOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get invErrOffline;

  /// No description provided for @invErrPermission.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to this.'**
  String get invErrPermission;

  /// No description provided for @invErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'This invoice could not be found.'**
  String get invErrNotFound;

  /// No description provided for @invErrOrderNotInvoiceable.
  ///
  /// In en, this message translates to:
  /// **'Invoices can only be made for active or finished contracts.'**
  String get invErrOrderNotInvoiceable;

  /// No description provided for @invErrTooManyDrafts.
  ///
  /// In en, this message translates to:
  /// **'You have too many drafts. Delete some first.'**
  String get invErrTooManyDrafts;

  /// No description provided for @invErrHoursNotInvoiceable.
  ///
  /// In en, this message translates to:
  /// **'Some hours can\'t be invoiced. Only accepted hours can.'**
  String get invErrHoursNotInvoiceable;

  /// No description provided for @invErrHoursAlready.
  ///
  /// In en, this message translates to:
  /// **'Some hours are already on another invoice.'**
  String get invErrHoursAlready;

  /// No description provided for @invErrWrongStatus.
  ///
  /// In en, this message translates to:
  /// **'This invoice can\'t be changed any more. Refresh and try again.'**
  String get invErrWrongStatus;

  /// No description provided for @invErrInvalidContent.
  ///
  /// In en, this message translates to:
  /// **'Check the invoice details and lines.'**
  String get invErrInvalidContent;

  /// No description provided for @invErrTooManyLines.
  ///
  /// In en, this message translates to:
  /// **'An invoice can have at most 50 lines.'**
  String get invErrTooManyLines;

  /// No description provided for @invErrContactBlocked.
  ///
  /// In en, this message translates to:
  /// **'You can\'t send an invoice to this person.'**
  String get invErrContactBlocked;

  /// No description provided for @invErrDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Add your invoice details first.'**
  String get invErrDetailsMissing;

  /// No description provided for @invErrIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some details are missing. Check your invoice details and the customer details.'**
  String get invErrIncomplete;

  /// No description provided for @invErrTotalNotPositive.
  ///
  /// In en, this message translates to:
  /// **'The total must be more than zero.'**
  String get invErrTotalNotPositive;

  /// No description provided for @invErrTotalTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The total is too large.'**
  String get invErrTotalTooLarge;

  /// No description provided for @invErrPaidOnFuture.
  ///
  /// In en, this message translates to:
  /// **'The payment date can\'t be in the future.'**
  String get invErrPaidOnFuture;

  /// No description provided for @invErrPaidOnBeforeIssue.
  ///
  /// In en, this message translates to:
  /// **'The payment date can\'t be before the invoice date.'**
  String get invErrPaidOnBeforeIssue;

  /// No description provided for @invErrNoticeAlready.
  ///
  /// In en, this message translates to:
  /// **'You already told the freelancer that you paid.'**
  String get invErrNoticeAlready;

  /// No description provided for @invErrReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a reason.'**
  String get invErrReasonRequired;

  /// No description provided for @invErrOrderHasInvoices.
  ///
  /// In en, this message translates to:
  /// **'Payment for this contract is tracked on its invoices.'**
  String get invErrOrderHasInvoices;

  /// No description provided for @invErrDetailsRejected.
  ///
  /// In en, this message translates to:
  /// **'One of the details isn\'t accepted. Check them and try again.'**
  String get invErrDetailsRejected;

  /// No description provided for @invErrRegimeCountry.
  ///
  /// In en, this message translates to:
  /// **'The Dutch VAT options need the country Netherlands.'**
  String get invErrRegimeCountry;

  /// No description provided for @invDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String invDaysCount(int count);

  /// No description provided for @invListTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invListTitle;

  /// No description provided for @invListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your drafts and sent invoices'**
  String get invListSubtitle;

  /// No description provided for @invFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get invFilterAll;

  /// No description provided for @invStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get invStatusDraft;

  /// No description provided for @invStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get invStatusSent;

  /// No description provided for @invStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get invStatusPaid;

  /// No description provided for @invStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get invStatusCancelled;

  /// No description provided for @invStatusCreditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get invStatusCreditNote;

  /// No description provided for @invStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get invStatusOverdue;

  /// No description provided for @invSubAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get invSubAwaiting;

  /// No description provided for @invSubCredited.
  ///
  /// In en, this message translates to:
  /// **'Credited'**
  String get invSubCredited;

  /// No description provided for @invEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No invoices yet'**
  String get invEmptyTitle;

  /// No description provided for @invEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create an invoice from a contract with accepted hours.'**
  String get invEmptyBody;

  /// No description provided for @invListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load invoices.'**
  String get invListLoadError;

  /// No description provided for @invRowDue.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String invRowDue(String date);

  /// No description provided for @invNoCustomerName.
  ///
  /// In en, this message translates to:
  /// **'No customer name yet'**
  String get invNoCustomerName;

  /// No description provided for @invSecTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invSecTitle;

  /// No description provided for @invSecHoursSummary.
  ///
  /// In en, this message translates to:
  /// **'{hours} accepted, not yet invoiced'**
  String invSecHoursSummary(String hours);

  /// No description provided for @invSecNoHours.
  ///
  /// In en, this message translates to:
  /// **'No accepted hours to invoice yet. You can still add your own lines.'**
  String get invSecNoHours;

  /// No description provided for @invSecAllInvoiced.
  ///
  /// In en, this message translates to:
  /// **'All accepted hours are on an invoice.'**
  String get invSecAllInvoiced;

  /// No description provided for @invCreateInvoice.
  ///
  /// In en, this message translates to:
  /// **'Create invoice'**
  String get invCreateInvoice;

  /// No description provided for @invCreateOwnLines.
  ///
  /// In en, this message translates to:
  /// **'Create invoice with my own lines'**
  String get invCreateOwnLines;

  /// No description provided for @invSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all invoices'**
  String get invSeeAll;

  /// No description provided for @invHoursAbbrev.
  ///
  /// In en, this message translates to:
  /// **'{qty} h'**
  String invHoursAbbrev(String qty);

  /// No description provided for @invPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose hours'**
  String get invPickerTitle;

  /// No description provided for @invPickerIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick the accepted hours to put on this invoice. Hours that are already on another invoice are not shown.'**
  String get invPickerIntro;

  /// No description provided for @invPickerNone.
  ///
  /// In en, this message translates to:
  /// **'No accepted hours to invoice. You can start with your own lines.'**
  String get invPickerNone;

  /// No description provided for @invPickerSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get invPickerSelectAll;

  /// No description provided for @invPickerClear.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get invPickerClear;

  /// No description provided for @invPickerSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String invPickerSelected(int count);

  /// No description provided for @invPickerPerHour.
  ///
  /// In en, this message translates to:
  /// **'{price} per hour'**
  String invPickerPerHour(String price);

  /// No description provided for @invPickerNoRate.
  ///
  /// In en, this message translates to:
  /// **'No hourly rate, you enter the price'**
  String get invPickerNoRate;

  /// No description provided for @invPickerCreate.
  ///
  /// In en, this message translates to:
  /// **'Create draft'**
  String get invPickerCreate;

  /// No description provided for @invEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice draft'**
  String get invEditorTitle;

  /// No description provided for @invDeleteDraft.
  ///
  /// In en, this message translates to:
  /// **'Delete draft'**
  String get invDeleteDraft;

  /// No description provided for @invDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this draft?'**
  String get invDeleteTitle;

  /// No description provided for @invDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The hours on it can be invoiced again. A draft has no invoice number, so nothing is lost.'**
  String get invDeleteBody;

  /// No description provided for @invDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get invDelete;

  /// No description provided for @invCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get invCancel;

  /// No description provided for @invDraftDeletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Draft deleted'**
  String get invDraftDeletedSnack;

  /// No description provided for @invNumberLater.
  ///
  /// In en, this message translates to:
  /// **'The number is assigned when you send.'**
  String get invNumberLater;

  /// No description provided for @invSecBillTo.
  ///
  /// In en, this message translates to:
  /// **'Bill to'**
  String get invSecBillTo;

  /// No description provided for @invBillToHint.
  ///
  /// In en, this message translates to:
  /// **'You type these details yourself. HupWorks does not share the employer\'s private details with you.'**
  String get invBillToHint;

  /// No description provided for @invBillToName.
  ///
  /// In en, this message translates to:
  /// **'Customer name'**
  String get invBillToName;

  /// No description provided for @invBillToLine2.
  ///
  /// In en, this message translates to:
  /// **'Address line 2'**
  String get invBillToLine2;

  /// No description provided for @invBillToCountry.
  ///
  /// In en, this message translates to:
  /// **'Country (2 letters)'**
  String get invBillToCountry;

  /// No description provided for @invBillToVatId.
  ///
  /// In en, this message translates to:
  /// **'Customer BTW id'**
  String get invBillToVatId;

  /// No description provided for @invSecLines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get invSecLines;

  /// No description provided for @invLinesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No lines yet. Add a line to continue.'**
  String get invLinesEmpty;

  /// No description provided for @invAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add line'**
  String get invAddLine;

  /// No description provided for @invRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove line'**
  String get invRemoveLine;

  /// No description provided for @invLineNumber.
  ///
  /// In en, this message translates to:
  /// **'Line {n}'**
  String invLineNumber(int n);

  /// No description provided for @invLineFromHours.
  ///
  /// In en, this message translates to:
  /// **'From accepted hours'**
  String get invLineFromHours;

  /// No description provided for @invLineHoursQty.
  ///
  /// In en, this message translates to:
  /// **'Hours: {qty}'**
  String invLineHoursQty(String qty);

  /// No description provided for @invLineDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get invLineDescription;

  /// No description provided for @invLineDescriptionOpt.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get invLineDescriptionOpt;

  /// No description provided for @invLineQty.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get invLineQty;

  /// No description provided for @invLineUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get invLineUnit;

  /// No description provided for @invUnitHour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get invUnitHour;

  /// No description provided for @invUnitDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get invUnitDay;

  /// No description provided for @invUnitPiece.
  ///
  /// In en, this message translates to:
  /// **'Piece'**
  String get invUnitPiece;

  /// No description provided for @invUnitFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount'**
  String get invUnitFixed;

  /// No description provided for @invLinePrice.
  ///
  /// In en, this message translates to:
  /// **'Price excl. VAT'**
  String get invLinePrice;

  /// No description provided for @invLineVat.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get invLineVat;

  /// No description provided for @invVat21.
  ///
  /// In en, this message translates to:
  /// **'21% VAT'**
  String get invVat21;

  /// No description provided for @invVat9.
  ///
  /// In en, this message translates to:
  /// **'9% VAT'**
  String get invVat9;

  /// No description provided for @invVat0.
  ///
  /// In en, this message translates to:
  /// **'0% VAT'**
  String get invVat0;

  /// No description provided for @invVatKor.
  ///
  /// In en, this message translates to:
  /// **'No VAT (KOR)'**
  String get invVatKor;

  /// No description provided for @invVatOther.
  ///
  /// In en, this message translates to:
  /// **'Your tax rate'**
  String get invVatOther;

  /// No description provided for @invErrNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get invErrNumber;

  /// No description provided for @invErrQty.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above 0, up to 2 decimals'**
  String get invErrQty;

  /// No description provided for @invErrPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount like 12.50. Don\'t use thousands separators.'**
  String get invErrPrice;

  /// No description provided for @invSecExtra.
  ///
  /// In en, this message translates to:
  /// **'Reference and note'**
  String get invSecExtra;

  /// No description provided for @invReference.
  ///
  /// In en, this message translates to:
  /// **'Your reference'**
  String get invReference;

  /// No description provided for @invNotes.
  ///
  /// In en, this message translates to:
  /// **'Note on the invoice'**
  String get invNotes;

  /// No description provided for @invTotalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Totals (last saved)'**
  String get invTotalsTitle;

  /// No description provided for @invSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal excl. VAT'**
  String get invSubtotal;

  /// No description provided for @invVatRow.
  ///
  /// In en, this message translates to:
  /// **'VAT {rate}%'**
  String invVatRow(String rate);

  /// No description provided for @invTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get invTotal;

  /// No description provided for @invTotalInclVat.
  ///
  /// In en, this message translates to:
  /// **'Total incl. VAT'**
  String get invTotalInclVat;

  /// No description provided for @invKorNoVat.
  ///
  /// In en, this message translates to:
  /// **'No VAT charged (KOR)'**
  String get invKorNoVat;

  /// No description provided for @invTotalsFromServer.
  ///
  /// In en, this message translates to:
  /// **'Calculated by HupWorks when you save.'**
  String get invTotalsFromServer;

  /// No description provided for @invTotalsUnsavedNote.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. These totals are from your last save.'**
  String get invTotalsUnsavedNote;

  /// No description provided for @invTotalsStale.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh the totals. Reopen the draft to see them.'**
  String get invTotalsStale;

  /// No description provided for @invEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate before saving, not final: {amount} excl. VAT'**
  String invEstimate(String amount);

  /// No description provided for @invPayTo.
  ///
  /// In en, this message translates to:
  /// **'Employer pays to: {iban}'**
  String invPayTo(String iban);

  /// No description provided for @invEditDetailsLink.
  ///
  /// In en, this message translates to:
  /// **'Edit invoice details'**
  String get invEditDetailsLink;

  /// No description provided for @invBlockersTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you can send'**
  String get invBlockersTitle;

  /// No description provided for @invBlkNoLines.
  ///
  /// In en, this message translates to:
  /// **'Add at least one line'**
  String get invBlkNoLines;

  /// No description provided for @invBlkName.
  ///
  /// In en, this message translates to:
  /// **'Enter the customer name'**
  String get invBlkName;

  /// No description provided for @invBlkAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter the customer\'s street and number'**
  String get invBlkAddress;

  /// No description provided for @invBlkPostal.
  ///
  /// In en, this message translates to:
  /// **'Enter the customer\'s postcode'**
  String get invBlkPostal;

  /// No description provided for @invBlkCity.
  ///
  /// In en, this message translates to:
  /// **'Enter the customer\'s city'**
  String get invBlkCity;

  /// No description provided for @invBlkCountry.
  ///
  /// In en, this message translates to:
  /// **'Enter the customer\'s country code'**
  String get invBlkCountry;

  /// No description provided for @invBlkLines.
  ///
  /// In en, this message translates to:
  /// **'Fix the lines marked in red'**
  String get invBlkLines;

  /// No description provided for @invBlkDetails.
  ///
  /// In en, this message translates to:
  /// **'Complete your invoice details'**
  String get invBlkDetails;

  /// No description provided for @invSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get invSaveDraft;

  /// No description provided for @invDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get invDraftSaved;

  /// No description provided for @invUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get invUnsaved;

  /// No description provided for @invPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get invPreview;

  /// No description provided for @invEditorDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this draft have not been saved.'**
  String get invEditorDiscardBody;

  /// No description provided for @invDraftLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this invoice. Check your connection and try again.'**
  String get invDraftLoadError;

  /// No description provided for @invPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice preview'**
  String get invPreviewTitle;

  /// No description provided for @invPreviewChip.
  ///
  /// In en, this message translates to:
  /// **'Preview, number assigned on send'**
  String get invPreviewChip;

  /// No description provided for @invPreviewBack.
  ///
  /// In en, this message translates to:
  /// **'Back to edit'**
  String get invPreviewBack;

  /// No description provided for @invNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice number'**
  String get invNumberLabel;

  /// No description provided for @invIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Invoice date'**
  String get invIssueDate;

  /// No description provided for @invDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get invDueDate;

  /// No description provided for @invDueAfterSend.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day after sending} other{{days} days after sending}}'**
  String invDueAfterSend(int days);

  /// No description provided for @invFromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get invFromLabel;

  /// No description provided for @invToLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get invToLabel;

  /// No description provided for @invKvkLine.
  ///
  /// In en, this message translates to:
  /// **'KvK: {value}'**
  String invKvkLine(String value);

  /// No description provided for @invVatIdLine.
  ///
  /// In en, this message translates to:
  /// **'BTW id: {value}'**
  String invVatIdLine(String value);

  /// No description provided for @invIbanLine.
  ///
  /// In en, this message translates to:
  /// **'IBAN: {value}'**
  String invIbanLine(String value);

  /// No description provided for @invLineCalc.
  ///
  /// In en, this message translates to:
  /// **'{qty} {unit} × {price}'**
  String invLineCalc(String qty, String unit, String price);

  /// No description provided for @invReferenceLine.
  ///
  /// In en, this message translates to:
  /// **'Your reference: {value}'**
  String invReferenceLine(String value);

  /// No description provided for @invPreviewNeedsSave.
  ///
  /// In en, this message translates to:
  /// **'Saving your draft first...'**
  String get invPreviewNeedsSave;

  /// No description provided for @invSendInvoiceHook.
  ///
  /// In en, this message translates to:
  /// **'Send invoice'**
  String get invSendInvoiceHook;

  /// No description provided for @invOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get invOptional;

  /// No description provided for @invBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get invBack;

  /// No description provided for @invHourLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Hours {date}'**
  String invHourLineDesc(String date);

  /// No description provided for @invVatSchemeRow.
  ///
  /// In en, this message translates to:
  /// **'VAT scheme: {scheme}'**
  String invVatSchemeRow(String scheme);

  /// No description provided for @invRegimeOtherShort.
  ///
  /// In en, this message translates to:
  /// **'Other country, your own tax rate'**
  String get invRegimeOtherShort;

  /// No description provided for @invVatLocked.
  ///
  /// In en, this message translates to:
  /// **'Set by your VAT scheme'**
  String get invVatLocked;

  /// No description provided for @invNumberWhenSent.
  ///
  /// In en, this message translates to:
  /// **'Number assigned when sent'**
  String get invNumberWhenSent;

  /// No description provided for @invOverdueSince.
  ///
  /// In en, this message translates to:
  /// **'Overdue since {date}'**
  String invOverdueSince(String date);

  /// No description provided for @invDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get invDetailTitle;

  /// No description provided for @invDetailTitleCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get invDetailTitleCredit;

  /// No description provided for @invSharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get invSharePdf;

  /// No description provided for @invPdfFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the PDF. Try again.'**
  String get invPdfFailed;

  /// No description provided for @invMarkPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get invMarkPaid;

  /// No description provided for @invMarkPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid?'**
  String get invMarkPaidTitle;

  /// No description provided for @invMarkPaidBody.
  ///
  /// In en, this message translates to:
  /// **'Only mark this invoice as paid when the money has reached your account outside the app. HupWorks does not process payments. You can undo this.'**
  String get invMarkPaidBody;

  /// No description provided for @invPaidOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String invPaidOnLabel(String date);

  /// No description provided for @invPaidOnChange.
  ///
  /// In en, this message translates to:
  /// **'Change date'**
  String get invPaidOnChange;

  /// No description provided for @invMarkPaidConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get invMarkPaidConfirm;

  /// No description provided for @invMarkedPaidSnack.
  ///
  /// In en, this message translates to:
  /// **'Marked as paid'**
  String get invMarkedPaidSnack;

  /// No description provided for @invUndoPaid.
  ///
  /// In en, this message translates to:
  /// **'Undo paid'**
  String get invUndoPaid;

  /// No description provided for @invUndoPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo paid?'**
  String get invUndoPaidTitle;

  /// No description provided for @invUndoPaidBody.
  ///
  /// In en, this message translates to:
  /// **'The invoice goes back to Sent. The employer is not notified.'**
  String get invUndoPaidBody;

  /// No description provided for @invUndoPaidSnack.
  ///
  /// In en, this message translates to:
  /// **'Back to sent'**
  String get invUndoPaidSnack;

  /// No description provided for @invCancelInvoice.
  ///
  /// In en, this message translates to:
  /// **'Cancel invoice (credit note)'**
  String get invCancelInvoice;

  /// No description provided for @invCancelInvTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this invoice?'**
  String get invCancelInvTitle;

  /// No description provided for @invCancelInvBody.
  ///
  /// In en, this message translates to:
  /// **'A credit note cancels the whole invoice. It gets its own number and is sent to the employer. To change an invoice, credit it and create a new one.'**
  String get invCancelInvBody;

  /// No description provided for @invCancelReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get invCancelReasonLabel;

  /// No description provided for @invCancelReasonHelper.
  ///
  /// In en, this message translates to:
  /// **'Required. Shown on the credit note.'**
  String get invCancelReasonHelper;

  /// No description provided for @invCancelInvConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel invoice'**
  String get invCancelInvConfirm;

  /// No description provided for @invCreditNoteSnack.
  ///
  /// In en, this message translates to:
  /// **'Credit note {number} created'**
  String invCreditNoteSnack(String number);

  /// No description provided for @invRefundOutside.
  ///
  /// In en, this message translates to:
  /// **'Refund is arranged outside the app.'**
  String get invRefundOutside;

  /// No description provided for @invCreditedBy.
  ///
  /// In en, this message translates to:
  /// **'Credited by credit note {number}'**
  String invCreditedBy(String number);

  /// No description provided for @invCreditFor.
  ///
  /// In en, this message translates to:
  /// **'Credit note for invoice {number}'**
  String invCreditFor(String number);

  /// No description provided for @invOpenCreditNote.
  ///
  /// In en, this message translates to:
  /// **'View credit note'**
  String get invOpenCreditNote;

  /// No description provided for @invOpenOriginal.
  ///
  /// In en, this message translates to:
  /// **'View invoice {number}'**
  String invOpenOriginal(String number);

  /// No description provided for @invReasonLine.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String invReasonLine(String reason);

  /// No description provided for @invHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get invHistoryTitle;

  /// No description provided for @invTlSent.
  ///
  /// In en, this message translates to:
  /// **'Sent on {date}'**
  String invTlSent(String date);

  /// No description provided for @invTlNotice.
  ///
  /// In en, this message translates to:
  /// **'Employer says they paid ({date})'**
  String invTlNotice(String date);

  /// No description provided for @invTlCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled on {date}'**
  String invTlCancelled(String date);

  /// No description provided for @invSellerNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'The employer says they paid'**
  String get invSellerNoticeTitle;

  /// No description provided for @invSellerNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Check your bank. Mark the invoice as paid when the money has arrived.'**
  String get invSellerNoticeBody;

  /// No description provided for @invPaymentStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get invPaymentStatusSent;

  /// No description provided for @invDetailLoadMissing.
  ///
  /// In en, this message translates to:
  /// **'This invoice is not available.'**
  String get invDetailLoadMissing;

  /// No description provided for @invPayBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay {name} directly'**
  String invPayBlockTitle(String name);

  /// No description provided for @invPayBlockTitleNoName.
  ///
  /// In en, this message translates to:
  /// **'Pay the freelancer directly'**
  String get invPayBlockTitleNoName;

  /// No description provided for @invAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get invAmountLabel;

  /// No description provided for @invIbanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get invIbanLabel;

  /// No description provided for @invBicLabel.
  ///
  /// In en, this message translates to:
  /// **'BIC'**
  String get invBicLabel;

  /// No description provided for @invAccountHolderLabel.
  ///
  /// In en, this message translates to:
  /// **'In the name of'**
  String get invAccountHolderLabel;

  /// No description provided for @invPayRefLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment reference'**
  String get invPayRefLabel;

  /// No description provided for @invCopyIban.
  ///
  /// In en, this message translates to:
  /// **'Copy IBAN'**
  String get invCopyIban;

  /// No description provided for @invCopyRef.
  ///
  /// In en, this message translates to:
  /// **'Copy reference'**
  String get invCopyRef;

  /// No description provided for @invCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get invCopied;

  /// No description provided for @invIPaid.
  ///
  /// In en, this message translates to:
  /// **'I\'ve paid, tell the freelancer'**
  String get invIPaid;

  /// No description provided for @invIPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell the freelancer you paid?'**
  String get invIPaidTitle;

  /// No description provided for @invIPaidBody.
  ///
  /// In en, this message translates to:
  /// **'Only tap this after you paid the freelancer directly. They get a message and mark the invoice as paid when the money arrives. HupWorks does not process payments.'**
  String get invIPaidBody;

  /// No description provided for @invIPaidConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send notice'**
  String get invIPaidConfirm;

  /// No description provided for @invIPaidSnack.
  ///
  /// In en, this message translates to:
  /// **'The freelancer has been notified'**
  String get invIPaidSnack;

  /// No description provided for @invIPaidDone.
  ///
  /// In en, this message translates to:
  /// **'You told the freelancer you paid on {date}.'**
  String invIPaidDone(String date);

  /// No description provided for @invPaidByFreelancer.
  ///
  /// In en, this message translates to:
  /// **'The freelancer marked this invoice as paid on {date}.'**
  String invPaidByFreelancer(String date);

  /// No description provided for @invCancelledEmployer.
  ///
  /// In en, this message translates to:
  /// **'This invoice was cancelled. You do not have to pay it.'**
  String get invCancelledEmployer;

  /// No description provided for @invCreditNoteEmployer.
  ///
  /// In en, this message translates to:
  /// **'This credit note cancels an invoice. Nothing to pay.'**
  String get invCreditNoteEmployer;

  /// No description provided for @invSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send invoice to {name}?'**
  String invSendTitle(String name);

  /// No description provided for @invSendBody.
  ///
  /// In en, this message translates to:
  /// **'You cannot edit it after sending. Fix mistakes with a credit note. The invoice number is assigned now.'**
  String get invSendBody;

  /// No description provided for @invSendTotalLine.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount}'**
  String invSendTotalLine(String amount);

  /// No description provided for @invSendDueLine.
  ///
  /// In en, this message translates to:
  /// **'Payment term: {term}'**
  String invSendDueLine(String term);

  /// No description provided for @invSendConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get invSendConfirm;

  /// No description provided for @invSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Not sent. Nothing was changed. Try again.'**
  String get invSendFailed;

  /// No description provided for @invSentSnack.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} sent'**
  String invSentSnack(String number);

  /// No description provided for @invSentNoChat.
  ///
  /// In en, this message translates to:
  /// **'Invoice sent. The chat message could not be posted, the employer was notified.'**
  String get invSentNoChat;

  /// No description provided for @invCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number}'**
  String invCardTitle(String number);

  /// No description provided for @invCardCreditTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit note {number}'**
  String invCardCreditTitle(String number);

  /// No description provided for @invCardDue.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String invCardDue(String date);

  /// No description provided for @invCardView.
  ///
  /// In en, this message translates to:
  /// **'View invoice'**
  String get invCardView;

  /// No description provided for @invCardViewCredit.
  ///
  /// In en, this message translates to:
  /// **'View credit note'**
  String get invCardViewCredit;

  /// No description provided for @invCardPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String invCardPaidOn(String date);

  /// No description provided for @invClientEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No invoice yet'**
  String get invClientEmptyTitle;

  /// No description provided for @invClientEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your freelancer can send an invoice here after the work is done.'**
  String get invClientEmptyBody;

  /// No description provided for @invFromSeller.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String invFromSeller(String name);

  /// No description provided for @invNotifTitleInvoice.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get invNotifTitleInvoice;

  /// No description provided for @invNotifBodyInvoice.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you invoice {number} of {amount}.'**
  String invNotifBodyInvoice(String name, String number, String amount);

  /// No description provided for @invNotifTitlePaid.
  ///
  /// In en, this message translates to:
  /// **'Invoice marked as paid'**
  String get invNotifTitlePaid;

  /// No description provided for @invNotifBodyPaid.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} was marked as paid by the freelancer (payment happens outside the app).'**
  String invNotifBodyPaid(String number);

  /// No description provided for @invNotifTitleNotice.
  ///
  /// In en, this message translates to:
  /// **'Employer says they paid'**
  String get invNotifTitleNotice;

  /// No description provided for @invNotifBodyNotice.
  ///
  /// In en, this message translates to:
  /// **'{name} says invoice {number} is paid. Check your bank and mark it as paid.'**
  String invNotifBodyNotice(String name, String number);

  /// No description provided for @invNotifTitleCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get invNotifTitleCredit;

  /// No description provided for @invNotifBodyCredit.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} was cancelled. Credit note {creditNumber} of {amount}.'**
  String invNotifBodyCredit(String number, String creditNumber, String amount);

  /// No description provided for @pdfInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'INVOICE'**
  String get pdfInvoiceTitle;

  /// No description provided for @pdfCreditTitle.
  ///
  /// In en, this message translates to:
  /// **'CREDIT NOTE'**
  String get pdfCreditTitle;

  /// No description provided for @pdfInvoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'Invoice number: {value}'**
  String pdfInvoiceNumber(String value);

  /// No description provided for @pdfCreditNumber.
  ///
  /// In en, this message translates to:
  /// **'Credit note number: {value}'**
  String pdfCreditNumber(String value);

  /// No description provided for @pdfInvoiceDate.
  ///
  /// In en, this message translates to:
  /// **'Invoice date: {value}'**
  String pdfInvoiceDate(String value);

  /// No description provided for @pdfPeriod.
  ///
  /// In en, this message translates to:
  /// **'Delivery date/period: {value}'**
  String pdfPeriod(String value);

  /// No description provided for @pdfDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date: {value}'**
  String pdfDueDate(String value);

  /// No description provided for @pdfBillTo.
  ///
  /// In en, this message translates to:
  /// **'Bill to'**
  String get pdfBillTo;

  /// No description provided for @pdfColDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get pdfColDescription;

  /// No description provided for @pdfColQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pdfColQuantity;

  /// No description provided for @pdfColPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pdfColPrice;

  /// No description provided for @pdfColVat.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get pdfColVat;

  /// No description provided for @pdfColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (excl.)'**
  String get pdfColAmount;

  /// No description provided for @pdfVatLine.
  ///
  /// In en, this message translates to:
  /// **'VAT {rate}% over {net}'**
  String pdfVatLine(String rate, String net);

  /// No description provided for @pdfTaxLine.
  ///
  /// In en, this message translates to:
  /// **'{label} {rate}% over {net}'**
  String pdfTaxLine(String label, String rate, String net);

  /// No description provided for @pdfTaxIdLine.
  ///
  /// In en, this message translates to:
  /// **'Tax ID: {value}'**
  String pdfTaxIdLine(String value);

  /// No description provided for @pdfPaymentHeading.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get pdfPaymentHeading;

  /// No description provided for @pdfPayInstruction.
  ///
  /// In en, this message translates to:
  /// **'Please pay within {days} days to IBAN {iban}, in the name of {name}, quoting invoice number {number}.'**
  String pdfPayInstruction(
      String days, String iban, String name, String number);

  /// No description provided for @pdfBicLine.
  ///
  /// In en, this message translates to:
  /// **'BIC: {value}'**
  String pdfBicLine(String value);

  /// No description provided for @pdfCreditRegards.
  ///
  /// In en, this message translates to:
  /// **'Regarding invoice {number}'**
  String pdfCreditRegards(String number);

  /// No description provided for @pdfMadeWith.
  ///
  /// In en, this message translates to:
  /// **'This document was created with HupWorks. HupWorks does not process payments: pay the freelancer directly.'**
  String get pdfMadeWith;

  /// No description provided for @pdfFileInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice-{number}.pdf'**
  String pdfFileInvoice(String number);

  /// No description provided for @pdfFileCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit-note-{number}.pdf'**
  String pdfFileCredit(String number);

  /// No description provided for @pdfTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get pdfTotal;

  /// No description provided for @pdfReference.
  ///
  /// In en, this message translates to:
  /// **'Reference: {value}'**
  String pdfReference(String value);

  /// No description provided for @invSendUnknown.
  ///
  /// In en, this message translates to:
  /// **'We could not confirm whether the invoice was sent. Check your invoice list before trying again.'**
  String get invSendUnknown;

  /// No description provided for @invLocalNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'You have a new invoice'**
  String get invLocalNewInvoice;

  /// No description provided for @invLocalPaid.
  ///
  /// In en, this message translates to:
  /// **'An invoice was marked as paid'**
  String get invLocalPaid;

  /// No description provided for @invLocalNotice.
  ///
  /// In en, this message translates to:
  /// **'An employer says they paid'**
  String get invLocalNotice;

  /// No description provided for @invLocalCredit.
  ///
  /// In en, this message translates to:
  /// **'You have a new credit note'**
  String get invLocalCredit;

  /// No description provided for @invLocalBody.
  ///
  /// In en, this message translates to:
  /// **'Open HupWorks to view it.'**
  String get invLocalBody;

  /// No description provided for @pdfCreditRegardsDate.
  ///
  /// In en, this message translates to:
  /// **'Regarding invoice {number} of {date}'**
  String pdfCreditRegardsDate(String number, String date);

  /// No description provided for @pdfCreditDate.
  ///
  /// In en, this message translates to:
  /// **'Credit note date: {value}'**
  String pdfCreditDate(String value);

  /// No description provided for @pdfPayAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get pdfPayAmount;

  /// No description provided for @pdfPayIban.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get pdfPayIban;

  /// No description provided for @pdfPayHolder.
  ///
  /// In en, this message translates to:
  /// **'In the name of'**
  String get pdfPayHolder;

  /// No description provided for @pdfPayBic.
  ///
  /// In en, this message translates to:
  /// **'BIC'**
  String get pdfPayBic;

  /// No description provided for @pdfPayRef.
  ///
  /// In en, this message translates to:
  /// **'Payment reference'**
  String get pdfPayRef;

  /// No description provided for @pdfPayDue.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get pdfPayDue;

  /// No description provided for @pdfMadeWithCredit.
  ///
  /// In en, this message translates to:
  /// **'This document was created with HupWorks. HupWorks does not process payments.'**
  String get pdfMadeWithCredit;

  /// No description provided for @invOverdueWord.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get invOverdueWord;

  /// No description provided for @reviewSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get reviewSkip;

  /// No description provided for @reviewPublishedSnack.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your review is published.'**
  String get reviewPublishedSnack;

  /// No description provided for @deliveryNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Delivery note (optional)'**
  String get deliveryNoteOptional;

  /// No description provided for @deliveryNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to send “Work finished.”'**
  String get deliveryNoteHint;

  /// No description provided for @deliveryDefaultMessage.
  ///
  /// In en, this message translates to:
  /// **'Work finished.'**
  String get deliveryDefaultMessage;

  /// No description provided for @chatPreferredContact.
  ///
  /// In en, this message translates to:
  /// **'Prefers messages {label}'**
  String chatPreferredContact(String label);

  /// No description provided for @chatPreferredInWindow.
  ///
  /// In en, this message translates to:
  /// **'You are in a preferred window.'**
  String get chatPreferredInWindow;

  /// No description provided for @chatPreferredOutsideWindow.
  ///
  /// In en, this message translates to:
  /// **'Outside preferred hours. You can still message.'**
  String get chatPreferredOutsideWindow;

  /// No description provided for @contactBlockedByMe.
  ///
  /// In en, this message translates to:
  /// **'You blocked this person. Unblock them to send messages again.'**
  String get contactBlockedByMe;

  /// No description provided for @unblockSuccess.
  ///
  /// In en, this message translates to:
  /// **'User unblocked'**
  String get unblockSuccess;

  /// No description provided for @unblockConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Unblock {name}?'**
  String unblockConfirmTitle(String name);

  /// No description provided for @unblockConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your block will be removed.'**
  String get unblockConfirmBody;

  /// No description provided for @chatPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatPhoto;

  /// No description provided for @chatPhotoOpen.
  ///
  /// In en, this message translates to:
  /// **'Open photo'**
  String get chatPhotoOpen;

  /// No description provided for @chatPhotoLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'This photo could not be loaded.'**
  String get chatPhotoLoadFailed;

  /// No description provided for @attendanceShiftDone.
  ///
  /// In en, this message translates to:
  /// **'You\'re done for this shift.'**
  String get attendanceShiftDone;

  /// No description provided for @attendanceNotClockedIn.
  ///
  /// In en, this message translates to:
  /// **'You are not clocked in yet.'**
  String get attendanceNotClockedIn;

  /// No description provided for @attendanceAlreadyClockedIn.
  ///
  /// In en, this message translates to:
  /// **'You are already clocked in. Clock out first.'**
  String get attendanceAlreadyClockedIn;

  /// No description provided for @guideApplyMessageOptionalDesc.
  ///
  /// In en, this message translates to:
  /// **'Say why you fit. Optional.'**
  String get guideApplyMessageOptionalDesc;

  /// No description provided for @chatPreviewApplication.
  ///
  /// In en, this message translates to:
  /// **'Application for \"{title}\"'**
  String chatPreviewApplication(String title);

  /// No description provided for @chatPreviewBid.
  ///
  /// In en, this message translates to:
  /// **'New bid for \"{title}\"'**
  String chatPreviewBid(String title);

  /// No description provided for @chatPreviewCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter offer for \"{title}\"'**
  String chatPreviewCounter(String title);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
