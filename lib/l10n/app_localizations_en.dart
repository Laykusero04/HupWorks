// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'HupWorks';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageBengali => 'Bengali';

  @override
  String get languageDutch => 'Dutch';

  @override
  String get languageChanged => 'Language updated';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get send => 'Send';

  @override
  String get share => 'Share';

  @override
  String get retry => 'Retry';

  @override
  String get done => 'Done';

  @override
  String get back => 'Back';

  @override
  String get add => 'Add';

  @override
  String get seeAll => 'See all';

  @override
  String get viewAll => 'View all';

  @override
  String get explore => 'Explore';

  @override
  String get other => 'Other';

  @override
  String get unknown => 'Unknown';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get aboutUs => 'About Us';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get invite => 'Invite';

  @override
  String get inviteFriends => 'Invite friends';

  @override
  String get inviteBody =>
      'Share your personal invite code so friends can join HupWorks. Referral rewards are not available yet.';

  @override
  String get inviteCodeCopied => 'Invite code copied';

  @override
  String get inviteSignInRequired => 'Sign in to get your invite code.';

  @override
  String get shareInvite => 'Share invite';

  @override
  String get report => 'Report';

  @override
  String get reportSubmitted => 'Report submitted. Thank you.';

  @override
  String get searchHint => 'Search services or freelancers';

  @override
  String get popularServices => 'Popular services';

  @override
  String get topFreelancers => 'Top freelancers';

  @override
  String get services => 'Services';

  @override
  String get freelancers => 'Freelancers';

  @override
  String noSearchResults(String query) {
    return 'No services or freelancers match \"$query\"';
  }

  @override
  String get noPopularResults => 'No popular results yet';

  @override
  String get couldNotLoadResults => 'Could not load results';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get logOut => 'Log Out';

  @override
  String get logOutConfirmTitle => 'Log out?';

  @override
  String get logOutConfirmBody =>
      'You\'ll need to sign in again to use your account.';

  @override
  String get sellerReport => 'Freelancer report';

  @override
  String get favorite => 'Save';

  @override
  String get saving => 'Saving...';

  @override
  String get sending => 'Sending...';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get pleaseEnterName => 'Please enter your name';

  @override
  String get createProfile => 'Create Profile';

  @override
  String get completeYourProfileTitle => 'Complete your profile';

  @override
  String get completeYourProfileBody =>
      'Add a photo and contact details so freelancers trust your jobs.';

  @override
  String get completeProfileAction => 'Complete profile';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get setupProfile => 'Setup Profile';

  @override
  String get saveProfile => 'Save Profile';

  @override
  String get continueLabel => 'Continue';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String errorWithDetail(String message) {
    return 'Error: $message';
  }

  @override
  String get errorLoading => 'Could not load data';

  @override
  String get couldNotOpenChat => 'Could not open chat';

  @override
  String get pleaseFillAllFields => 'Please fill in all fields';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get pushNotificationsPermissionDenied =>
      'Notification permission was denied. Enable it in system settings to receive alerts.';

  @override
  String get notifications => 'Notifications';

  @override
  String get message => 'Message';

  @override
  String get contracts => 'Contracts';

  @override
  String get findJobs => 'Find Jobs';

  @override
  String get myJobs => 'My Jobs';

  @override
  String get talent => 'Talent';

  @override
  String get justNow => 'Just now';

  @override
  String get readAll => 'Read All';

  @override
  String get noNotifications => 'No notifications';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get orderStatusActive => 'Active';

  @override
  String get orderStatusPending => 'Pending';

  @override
  String get orderStatusCompleted => 'Completed';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get orderStatusDelivered => 'Delivered';

  @override
  String get orderStatusCancellationPending => 'Cancellation pending';

  @override
  String get reportReasonNonOriginal => 'Non original content';

  @override
  String get reportReasonTrademark => 'Trademark Violations';

  @override
  String get reportReasonCopyright => 'Copyright Violations';

  @override
  String get reportReasonOther => 'Other reasons';

  @override
  String get reportReasonHarassment => 'Harassment or inappropriate behavior';

  @override
  String get reportReasonFakeJob => 'Fake or misleading job';

  @override
  String get reportReasonNoShow => 'No-show or incomplete work';

  @override
  String get reportReasonPaymentDispute => 'Payment or contract dispute';

  @override
  String get reportReasonSpam => 'Spam or scam';

  @override
  String get reportDetailsTooShort =>
      'Please describe the issue (at least 10 characters).';

  @override
  String get reportDetailsHelp =>
      'Include what happened, when, and any messages or job details that help us review.';

  @override
  String get reportOpenFromContextHint =>
      'Tip: open Report from a chat, job, or contract to link the other person automatically.';

  @override
  String reportReportingUser(String name) {
    return 'Reporting: $name';
  }

  @override
  String reportReportingJob(String title) {
    return 'Job: $title';
  }

  @override
  String get reportReportingContract => 'Linked to this contract';

  @override
  String get cancelReasonScheduleConflict => 'Schedule conflict';

  @override
  String get cancelReasonScopeMismatch => 'Scope does not match agreement';

  @override
  String get cancelReasonSiteOrSafety => 'Site or safety concern';

  @override
  String get cancelReasonPersonalEmergency => 'Personal emergency';

  @override
  String get cancelReasonClientIssue => 'Issue with client / communication';

  @override
  String get cancelReasonOther => 'Other';

  @override
  String get attendanceModeQrInOut => 'QR clock in & out';

  @override
  String get attendanceModeQrOnce => 'QR check-in (once per shift)';

  @override
  String get attendanceModeSelfReport => 'Self-report in app';

  @override
  String get attendanceModeDisabled => 'Attendance off';

  @override
  String get attendanceClientHintQrInOut =>
      'Post one QR at the pinned site for all hired freelancers. Each freelancer clocks in once and out once per shift within 200 meters of that pin.';

  @override
  String get attendanceClientHintQrOnce =>
      'Post one QR at the pinned site for all hired freelancers. Each freelancer scans once per shift to check in within 200 meters of that pin.';

  @override
  String get attendanceClientHintSelfReport =>
      'Freelancers clock in and out in the app — no QR needed.';

  @override
  String get attendanceClientHintDisabled =>
      'Attendance tracking is turned off for this job.';

  @override
  String get attendanceFreelancerHintQrInOut =>
      'Scan the site QR to clock in and clock out once per shift. You must be within 200 meters of the job site.';

  @override
  String get attendanceFreelancerHintQrOnce =>
      'Scan the site QR once per shift when you arrive. You must be within 200 meters of the job site.';

  @override
  String get attendanceFreelancerHintSelfReport =>
      'Tap clock in when you start and clock out when you leave.';

  @override
  String get attendanceFreelancerHintDisabled =>
      'Your client has not enabled attendance for this job.';

  @override
  String get attendanceOnboardingQrInOut =>
      'Open Attendance in HupWorks and scan the QR code at the job site to clock in when you arrive and clock out when you leave. The app checks that you are within 200 meters of the site pin.';

  @override
  String get attendanceOnboardingQrOnce =>
      'When you arrive, open Attendance in HupWorks and scan the QR code posted on site. You only need to check in once per shift. The app checks that you are within 200 meters of the site pin.';

  @override
  String get attendanceOnboardingSelfReport =>
      'Open Attendance in HupWorks on this contract and tap Clock in when you start and Clock out when you leave. No QR scan is required.';

  @override
  String get attendanceOnboardingDisabled =>
      'Attendance is not tracked in the app for this job. Follow your supervisor\'s instructions on site.';

  @override
  String get attendanceTracking => 'Attendance tracking';

  @override
  String get attendanceTrackingHint => 'How freelancers record time on site.';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get aboutHupWorksTitle => 'About HupWorks';

  @override
  String get aboutHupWorksBody =>
      'HupWorks is a marketplace that connects clients with freelancers and local workers for jobs and services. We help people post work, hire talent, track attendance on-site, and manage orders from start to finish.\n\nOur goal is to make hiring and getting hired simpler, clearer, and more reliable—whether you need skilled help for a project or want to grow your freelance business.';

  @override
  String get aboutOwnershipTitle => 'Become a shareholder of the platform';

  @override
  String get aboutOwnershipBody =>
      'We are building toward a model where strong performance and charity contributions help shape your standing — and, over time, a share in the platform story.\n\nThis is a roadmap vision for now: no live equity or transferable shares yet. Details on scoring, charity actions, and dashboards will follow in a later release.';

  @override
  String get privacySectionCollectTitle => 'Information We Collect';

  @override
  String get privacySectionCollectBody =>
      'We collect account details you provide (such as name, email, phone, and profile information), content you post (jobs, messages, reviews), and technical data needed to operate the app (device and usage information). Payment-related data is processed by our payment providers when those features are enabled.';

  @override
  String get privacySectionUseTitle => 'How We Use Information';

  @override
  String get privacySectionUseBody =>
      'We use your information to create and manage your account, show relevant jobs and profiles, enable messaging and order workflows, improve safety and reliability, and communicate important service updates. We do not sell your personal information.';

  @override
  String get privacySectionShareTitle => 'Sharing of Information';

  @override
  String get privacySectionShareBody =>
      'We share information with other users only as needed for the marketplace (for example, your public profile and messages you send). We may share data with service providers who help us run HupWorks, or when required by law, to protect rights and safety, or to investigate fraud or abuse.';

  @override
  String get privacySectionChoicesTitle => 'Your Choices';

  @override
  String get privacySectionChoicesBody =>
      'You can update profile details in the app and permanently delete your account from Settings. Depending on your location, you may have additional rights to access, correct, or delete personal data.';

  @override
  String get privacySectionContactTitle => 'Contact';

  @override
  String get privacySectionContactBody =>
      'If you have questions about this policy or your data, email us at support@hup-works.nl or use Help & Support in the app.';

  @override
  String get appOnboardSkip => 'Skip';

  @override
  String get appOnboardNext => 'Next';

  @override
  String get appOnboardGetStarted => 'Get started';

  @override
  String get appOnboardLanguageTitle => 'Choose your language';

  @override
  String get appOnboardLanguageSubtitle =>
      'We\'ll show the app in the language you pick. You can change it later in Settings.';

  @override
  String get appOnboardPage1Title => 'Create an account';

  @override
  String get appOnboardPage1Body => 'Sign up as an Employer or Freelancer.';

  @override
  String get appOnboardPage2Title => 'Post or search';

  @override
  String get appOnboardPage2Body =>
      'Post a job, or browse and apply for a shift.';

  @override
  String get appOnboardPage3Title => 'Chat and align';

  @override
  String get appOnboardPage3Body =>
      'Message each other in the app and agree on the work.';

  @override
  String get appOnboardPage4Title => 'Stay updated on your shift status';

  @override
  String get appOnboardPage4Body =>
      'Register your presence on site using your QR code.';

  @override
  String get appOnboardPage5Title => 'Wrap up and review';

  @override
  String get appOnboardPage5Body => 'Finish your shift and leave a review.';

  @override
  String get appOnboardPage6Title => 'Hours & payment';

  @override
  String get appOnboardPage6Body =>
      'Your hours come from your clock-in and clock-out times. Once the employer approves them, you and the employer arrange payment directly. Payment happens outside the app.';

  @override
  String get appOnboardPage7Title => 'Huppakee — update your admin';

  @override
  String get appOnboardPage7Body =>
      'Before you rush to the next shift, keep your administration up to date. Rule of thumb: the more often you do this, the less time your tax filing will take!';

  @override
  String get appOnboardPage8Title => 'On to the next shift!';

  @override
  String get appOnboardPage8Body =>
      'That was it — went fast, right? On to the next one!';

  @override
  String get appOnboardPage9Title => 'Become a shareholder of the platform';

  @override
  String get appOnboardPage9Body =>
      'Do great work, hire fairly, and take part in charity — your contribution will help rank you and, on our roadmap, grow into ownership in the platform story. Not live equity yet — a vision we are building toward together.';

  @override
  String get platformRulesTitle => 'Platform rules';

  @override
  String get platformRulesSubtitle => 'From signup to ownership in 9 steps';

  @override
  String platformRulesStepLabel(int step) {
    return 'Step $step';
  }

  @override
  String get authWelcomeHowToUse => 'How will you use HupWorks?';

  @override
  String get authRoleClient => 'Employer';

  @override
  String get authRoleClientSubtitle => 'Hire talent';

  @override
  String get authRoleFreelancer => 'Freelancer';

  @override
  String get authRoleFreelancerSubtitle => 'Find work';

  @override
  String get authContinueAsClient => 'Continue as Employer';

  @override
  String get authContinueAsFreelancer => 'Continue as Freelancer';

  @override
  String get authAlreadyHaveAccount => 'I already have an account';

  @override
  String get authWelcomeBack => 'Welcome back';

  @override
  String get authSignInSubtitle => 'Sign in to continue to HupWorks.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailHint => 'you@email.com';

  @override
  String get authPassword => 'Password';

  @override
  String get authPasswordHint => 'Enter your password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authLogIn => 'Log In';

  @override
  String get authDontHaveAccount => 'Don\'t have an account?';

  @override
  String get authSignUp => 'Sign up';

  @override
  String get authOrContinueWith => 'Or continue with';

  @override
  String get authFirstName => 'First name';

  @override
  String get authFirstNameHint => 'First';

  @override
  String get authLastName => 'Last name';

  @override
  String get authLastNameHint => 'Last';

  @override
  String get authCreateAccount => 'Create your account';

  @override
  String get authJoinAsClient => 'Join as an employer to hire freelancers.';

  @override
  String get authJoinAsFreelancer => 'Join as a freelancer to find work.';

  @override
  String get authPhone => 'Phone';

  @override
  String get authPhoneHint => 'Phone number';

  @override
  String get authSignUpButton => 'Sign Up';

  @override
  String get authOrSignUpWith => 'Or sign up with';

  @override
  String get authAlreadyHaveAccountShort => 'Already have an account?';

  @override
  String get authPasswordMinLength => 'Password must be at least 6 characters';

  @override
  String get authForgotPasswordTitle => 'Forgot Password?';

  @override
  String get authForgotPasswordBody =>
      'Enter your email and we\'ll send you a link to reset your password.';

  @override
  String get authResetPassword => 'Reset Password';

  @override
  String get authEnterEmail => 'Please enter your email';

  @override
  String get authResetLinkSent => 'Password reset link sent. Check your email.';

  @override
  String get authUpdatePasswordTitle => 'Set New Password';

  @override
  String get authUpdatePasswordBody =>
      'Choose a new password for your account.';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authConfirmPassword => 'Confirm password';

  @override
  String get authPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get authPasswordUpdated => 'Password updated successfully.';

  @override
  String get authSavePassword => 'Save Password';

  @override
  String get authVerification => 'Confirm email';

  @override
  String get authConfirmEmailBody =>
      'We\'ve sent a confirmation link to your email. Open the link to activate your account, then log in.';

  @override
  String get authDidntReceiveEmail => 'Didn\'t get the email?';

  @override
  String get authResendEmail => 'Resend email';

  @override
  String get authConfirmEmailResent =>
      'Confirmation email sent again. Check your inbox.';

  @override
  String get authBackToLogIn => 'Back to Log In';

  @override
  String get selectProfileImage => 'Select Profile Image';

  @override
  String get photoGallery => 'Photo Gallery';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get uploadYourPhoto => 'Upload Your Photo';

  @override
  String get userName => 'User Name';

  @override
  String get phone => 'Phone';

  @override
  String get country => 'Country';

  @override
  String get streetAddress => 'Street Address';

  @override
  String get city => 'City';

  @override
  String get state => 'State';

  @override
  String get zipCode => 'ZIP Code';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get selectGender => 'Select Gender';

  @override
  String get addLanguage => 'Add Language';

  @override
  String get addNew => 'Add New';

  @override
  String get noLanguagesYet => 'No languages added yet.';

  @override
  String get jobTitle => 'Job Title';

  @override
  String get skills => 'Skills';

  @override
  String get aboutYou => 'About You';

  @override
  String get aboutYouHint => 'Tell clients about yourself';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get browseCategories => 'Browse Categories';

  @override
  String get yourRecentJobs => 'Your Recent Jobs';

  @override
  String get postJob => 'Post job';

  @override
  String get findTalent => 'Find Talent';

  @override
  String get categories => 'Categories';

  @override
  String get hireTopRated => 'Hire top-rated freelancers';

  @override
  String get postAJobBanner => 'Post a job and get applications';

  @override
  String get postNow => 'Post Now';

  @override
  String get browse => 'Browse';

  @override
  String get noCategoriesYet => 'No categories yet';

  @override
  String get noJobsYet => 'No jobs yet';

  @override
  String get noFreelancersYet => 'No freelancers yet';

  @override
  String get open => 'Open';

  @override
  String get closed => 'Closed';

  @override
  String get fullTime => 'Full-time';

  @override
  String get partTime => 'Part-time';

  @override
  String get viewProfile => 'View Profile';

  @override
  String get verifiedFreelancer => 'Verified Freelancer';

  @override
  String get allCategories => 'All Categories';

  @override
  String get searchCategories => 'Search categories';

  @override
  String get noCategoriesMatch => 'No matching categories';

  @override
  String get searchFreelancers => 'Search freelancers...';

  @override
  String get noFreelancersMatch => 'No matching freelancers';

  @override
  String get findYourNextJob => 'Find your next job';

  @override
  String get findYourNextJobSubtitle =>
      'Browse open roles and apply in minutes.';

  @override
  String get myApplications => 'Applications';

  @override
  String get browseJobs => 'Browse jobs';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusPending => 'Pending';

  @override
  String get budgetSuffixHour => '/hr';

  @override
  String get budgetSuffixDay => '/day';

  @override
  String get budgetSuffixMonth => '/mo';

  @override
  String get budgetSuffixTotal => 'total';

  @override
  String get yourWork => 'Your work';

  @override
  String get hoursWorked => 'Hours worked';

  @override
  String get agreedContractValue => 'Agreed amount';

  @override
  String get jobsCompleted => 'Jobs completed';

  @override
  String get workOverviewDisclaimer =>
      'Work and amounts are tracked in HupWorks. Payment happens outside the app — mark paid here as your record.';

  @override
  String hoursWorkedFormat(String hours) {
    return '${hours}h';
  }

  @override
  String get paymentReceivedValue => 'Marked paid (outside app)';

  @override
  String get outstandingValue => 'Still unpaid';

  @override
  String get paymentReceivedTitle => 'Marked paid outside the app';

  @override
  String get paymentOutstandingTitle => 'Payment not marked yet';

  @override
  String get paymentReceivedBody =>
      'This is your shared record that payment was made outside HupWorks (cash, bank, or e-wallet). The app does not move money.';

  @override
  String get paymentOutstandingSellerBody =>
      'After the employer pays you outside the app, mark it here. Hours come from sign-in; this mark is your payment proof for tracking.';

  @override
  String get paymentOutstandingClientBody =>
      'After you pay the freelancer outside the app, mark it here. Use hours from attendance as work proof and this mark as payment proof.';

  @override
  String get markPaymentReceived => 'Mark as paid outside app';

  @override
  String get markPaymentPaid => 'Mark as paid outside app';

  @override
  String get undoPaymentReceived => 'Undo paid mark';

  @override
  String get paymentReceivedMarked => 'Marked as paid outside the app.';

  @override
  String get paymentReceivedCleared => 'Paid mark cleared.';

  @override
  String paymentMarkedOn(String date) {
    return 'Marked on $date';
  }

  @override
  String get activeContracts => 'Active contracts';

  @override
  String get needsAttention => 'Needs attention';

  @override
  String attentionItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items need attention',
      one: '1 item needs attention',
    );
    return '$_temp0';
  }

  @override
  String get messages => 'Messages';

  @override
  String get applications => 'Applications';

  @override
  String get attendance => 'Attendance';

  @override
  String get shortcutFindJobs => 'Find Jobs';

  @override
  String get shortcutFindJobsSub => 'Browse open roles';

  @override
  String get shortcutMessages => 'Messages';

  @override
  String get shortcutMessagesSub => 'Chat with clients';

  @override
  String get shortcutContracts => 'Contracts';

  @override
  String get shortcutContractsSub => 'Active work';

  @override
  String get shortcutApplications => 'Applications';

  @override
  String get shortcutApplicationsSub => 'Track status';

  @override
  String get shortcutAttendance => 'Attendance';

  @override
  String get shortcutAttendanceSub => 'Clock in & out';

  @override
  String get balance => 'Balance';

  @override
  String get totalSpent => 'Total spent';

  @override
  String get earned => 'Earned';

  @override
  String sayHelloTo(String name) {
    return 'Say hello to $name';
  }

  @override
  String get block => 'Block';

  @override
  String get blockUserTitle => 'Block this user?';

  @override
  String get blockUserBody =>
      'You won’t see each other for new work or messages. Existing chat history stays visible.';

  @override
  String get blockUserBodyOpenObligation =>
      'You still have an open or unpaid job together. Blocking won’t cancel payment rights — you can both finish the job, confirm payment, and report a dispute.';

  @override
  String get blockAlsoReportPayment =>
      'Also report a payment or contract dispute';

  @override
  String get blockReportFailed =>
      'The user is blocked, but your report wasn\'t sent. Try again.';

  @override
  String get blockSuccess => 'User blocked';

  @override
  String get blockSuccessOpenObligation =>
      'User blocked. You can still manage your open job and payment.';

  @override
  String get contactBlocked =>
      'Messaging is unavailable while a block is active. Finish or settle any open job first.';

  @override
  String get contactBlockedShort => 'Contact blocked';

  @override
  String get unblock => 'Unblock';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get searchChats => 'Search chats';

  @override
  String get typeAMessage => 'Type a message';

  @override
  String get cancellationRequestTitle => 'Request to cancel';

  @override
  String get cancellationRequestBody =>
      'Your client has 48 hours to approve or keep the contract.';

  @override
  String get cancellationReason => 'Reason';

  @override
  String get cancellationExplain => 'Explain briefly';

  @override
  String get cancellationSubmit => 'Submit request';

  @override
  String cancellationMinChars(int count) {
    return 'Please write at least $count characters';
  }

  @override
  String get keepContract => 'Keep contract';

  @override
  String get approveCancellation => 'Approve cancellation';

  @override
  String get withdrawCancelRequest => 'Withdraw request';

  @override
  String get waitingForClientCancel =>
      'Waiting for client to review your cancellation request';

  @override
  String get cancellationRequested => 'Cancellation requested';

  @override
  String get awaitingYourApproval => 'Awaiting your approval';

  @override
  String get inProgress => 'In progress';

  @override
  String get markComplete => 'Mark complete';

  @override
  String get deliverWork => 'Deliver work';

  @override
  String get clockIn => 'Clock in';

  @override
  String get clockOut => 'Clock out';

  @override
  String get scanAttendanceQr => 'Scan attendance QR';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get profileDetails => 'Profile Details';

  @override
  String get favourites => 'Saved';

  @override
  String get reviews => 'Reviews';

  @override
  String get noFavouritesYet => 'No saved jobs yet';

  @override
  String get savedTalentList => 'Saved talent';

  @override
  String get noSavedTalentYet => 'No saved talent yet';

  @override
  String get noSavedTalentYetHint =>
      'Browse freelancers and tap the bookmark to save them here.';

  @override
  String get addedToSavedTalent => 'Talent saved';

  @override
  String get removedFromSavedTalent => 'Removed from saved talent';

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get mapPickLocation => 'Pick location';

  @override
  String get mapConfirmLocation => 'Confirm location';

  @override
  String get mapSearchPlace => 'Search place';

  @override
  String get deposit => 'Deposit';

  @override
  String get amount => 'Amount';

  @override
  String get history => 'History';

  @override
  String get supportChat => 'Support chat';

  @override
  String get typeSupportMessage => 'Type your message';

  @override
  String get clientReport => 'Client Report';

  @override
  String get selectReason => 'Select reason';

  @override
  String get describeIssue => 'Describe the issue';

  @override
  String get submitReport => 'Submit report';

  @override
  String get cancellationSheetTitle => 'Request to cancel contract';

  @override
  String get cancellationSheetBody =>
      'Your client will be notified and can approve or decline within 48 hours. The contract stays active until they respond.';

  @override
  String get cancellationExplainHint =>
      'What happened? This helps your client understand your request.';

  @override
  String cancellationCharCount(int current, int min) {
    return '$current / $min characters minimum';
  }

  @override
  String cancellationReasonLine(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get reportWhyQuestion => 'Why are you reporting?';

  @override
  String get reportSellerProfileUrl => 'Freelancer profile URL';

  @override
  String get reportEnterSellerProfileUrl => 'Enter freelancer profile URL';

  @override
  String get reportOriginalContentUrl => 'URL of original content';

  @override
  String get reportEnterPostUrl => 'Enter post url';

  @override
  String get reportAdditionalInfo => 'What happened?';

  @override
  String get reportEnterInformation => 'Describe the issue…';

  @override
  String get promoVerifiedTalentSubtitle => 'Verified talent for every project';

  @override
  String get promoProposalsSubtitle => 'Get applications within minutes';

  @override
  String get promoNicheServicesSubtitle => 'Find services across every niche';

  @override
  String get jobTypeGig => 'Shift';

  @override
  String get recentJobsEmptyHint => 'Tap \"Post a job\" to get started';

  @override
  String get postJobShort => 'Post';

  @override
  String get untitled => 'Untitled';

  @override
  String get untitledJob => 'Untitled job';

  @override
  String get categoryGeneral => 'General';

  @override
  String get proBadge => 'Pro';

  @override
  String get standingNewcomer => 'Newcomer';

  @override
  String get standingAdvanced => 'Advanced';

  @override
  String get standingPro => 'Pro';

  @override
  String get standingExpert => 'Expert';

  @override
  String get standingGolden => 'Golden';

  @override
  String get standingWorkhorse => 'Workhorse';

  @override
  String get standingWorkNinja => 'WorkNinja';

  @override
  String get standingLegend => 'Legend';

  @override
  String get standingHupper => 'Hupper';

  @override
  String get standingTitle => 'Standing';

  @override
  String get filterTalent => 'Filter talent';

  @override
  String get filterLimitNearby => 'Limit to nearby freelancers';

  @override
  String get filterMinRating => 'Minimum rating';

  @override
  String ratingAtLeast(String rating) {
    return '$rating+';
  }

  @override
  String get noApplicationsYet => 'No applications yet';

  @override
  String get noApplicationsYetHint =>
      'Browse open jobs and send a clear application to stand out.';

  @override
  String get noClientApplicationsYetHint =>
      'Applications to your jobs show up here. Post a job to start receiving them.';

  @override
  String get pendingApplications => 'Pending applications';

  @override
  String get completedThisMonth => 'Completed this month';

  @override
  String get yourRating => 'Your rating';

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String openJobsToBrowse(int count) {
    return '$count open jobs to browse';
  }

  @override
  String get periodLive => 'Live';

  @override
  String get periodThisMonth => 'This month';

  @override
  String get shortcuts => 'Shortcuts';

  @override
  String get attentionContractDeliveredOne =>
      '1 contract delivered — waiting for client approval';

  @override
  String attentionContractDeliveredMany(int count) {
    return '$count contracts delivered — waiting for client approval';
  }

  @override
  String get attentionOnsiteOne =>
      '1 on-site contract — clock in via Attendance';

  @override
  String attentionOnsiteMany(int count) {
    return '$count on-site contracts — use Attendance';
  }

  @override
  String get attendanceOffForJob => 'Attendance is off for this job.';

  @override
  String get checkedIn => 'Checked in';

  @override
  String get checkIn => 'Check in';

  @override
  String get noPunchesToday => 'No punches yet today.';

  @override
  String get noAttendanceRecordedToday => 'No attendance recorded today.';

  @override
  String get confirmAttendance => 'Confirm attendance';

  @override
  String get alreadyCheckedInToday => 'Already checked in today';

  @override
  String get readyForDailyCheckIn => 'Ready for daily check-in';

  @override
  String clockedInAt(String time) {
    return 'Clocked in at $time';
  }

  @override
  String get notClockedInToday => 'Not clocked in today';

  @override
  String get calendarToday => 'Today';

  @override
  String get recordLabel => 'Record';

  @override
  String get alreadyCheckedInTodayMessage =>
      'You have already checked in today for this job.';

  @override
  String get attendanceQrOnceDailyHint =>
      'This job uses one check-in scan per day (no clock-out scan).';

  @override
  String get checkInForToday => 'Check in for today';

  @override
  String attendancePunchRecorded(String punch, String minutes) {
    return '$punch recorded. Today: $minutes worked.';
  }

  @override
  String useSuggestedPunch(String punch) {
    return 'Use suggested: $punch';
  }

  @override
  String get attendanceScanCameraHint =>
      'Point your camera at the attendance QR posted at the job site.';

  @override
  String get attendanceScanLoadingDetails => 'Loading job details…';

  @override
  String attendanceScanningForJob(String title) {
    return 'Scanning for: $title';
  }

  @override
  String get viewMyOnsiteJobs => 'View my on-site jobs';

  @override
  String get attendanceQrScreenTitle => 'Attendance QR';

  @override
  String get attendancePrintQrAtSite =>
      'Print this QR and post it where freelancers check in.';

  @override
  String get attendancePrintAndPostAtSite => 'Print & post at site';

  @override
  String get attendanceCouldNotShareQrPoster => 'Could not share QR poster';

  @override
  String get attendanceCouldNotLoadQr => 'Could not load QR';

  @override
  String get attendanceSharePrintInstructions => 'Share / Print instructions';

  @override
  String get regenerateQr => 'Regenerate QR';

  @override
  String get regenerateQrConfirmTitle => 'Regenerate QR?';

  @override
  String get regenerateQrConfirmBody =>
      'The old printed QR will stop working. Print and post the new code at your site.';

  @override
  String get regenerate => 'Regenerate';

  @override
  String get attendanceNewQrReady => 'New attendance QR ready';

  @override
  String get attendanceHowItWorks => 'How it works';

  @override
  String get attendanceHowItWorksBody =>
      '1. Pin the workplace on the map, then print and tape this QR there (one code for all hired freelancers).\n2. Hired freelancers open HupWorks and scan it while they are at the site.\n3. Each freelancer confirms clock in or clock out on their phone — once per shift. The punch is accepted only within 200 meters of the pin.\n4. You can view today\'s attendance on the job details screen.\n\nAnti-fraud: sharing sends a poster image only (no copyable deep link).';

  @override
  String get noOnsiteJobsYet => 'No on-site jobs yet';

  @override
  String get noOnsiteJobsBody =>
      'You need an accepted on-site contract. Your client chooses how attendance works (QR scan or self-report) when they post the job.';

  @override
  String get findOnsiteJobs => 'Find on-site jobs';

  @override
  String get selectedJob => 'Selected job';

  @override
  String get openContract => 'Open contract';

  @override
  String get attendanceTimeIn => 'Time in';

  @override
  String get attendanceTimeOut => 'Time out';

  @override
  String attendanceWorkedToday(String duration) {
    return 'Worked today: $duration';
  }

  @override
  String attendancePunchTodaySummary(String punch, String duration) {
    return '$punch • $duration today';
  }

  @override
  String get attendanceLessThanOneMin => 'Less than 1 min';

  @override
  String attendanceMinutesOnly(int count) {
    return '$count min';
  }

  @override
  String attendanceHoursOnly(int count) {
    return '${count}h';
  }

  @override
  String attendanceHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get firstDayInstructions => 'First-day instructions';

  @override
  String get instructionsNotAvailable => 'Instructions not available yet.';

  @override
  String get onboardingUseScanQrHint =>
      'When you arrive on site, use Scan attendance QR on the contract screen.';

  @override
  String get noSectionDetails => 'No section details were provided.';

  @override
  String get pleaseWaitEllipsis => 'Please wait…';

  @override
  String get onboardingAcknowledgedLabel =>
      'You acknowledged these instructions';

  @override
  String get onboardingReadUnderstood => 'I have read and understood';

  @override
  String get onboardingEditorLead =>
      'Share site details, access, and contacts so your hire knows what to do on day one.';

  @override
  String get onboardingResendNotice =>
      'Already sent. Saving and publishing again will notify the freelancer.';

  @override
  String get addDetailsHint => 'Add details…';

  @override
  String get draftSaved => 'Draft saved';

  @override
  String get instructionsSentToFreelancer => 'Instructions sent to freelancer';

  @override
  String get saveDraft => 'Save draft';

  @override
  String get publishToFreelancer => 'Publish to freelancer';

  @override
  String get startConversationFirstMessage =>
      'Start a conversation by sending your first message';

  @override
  String get chatSendFailed => 'Message failed to send';

  @override
  String get failedTapToRetry => 'Failed — Tap to retry';

  @override
  String get chatAttachment => 'Attachment';

  @override
  String get calendarYesterday => 'Yesterday';

  @override
  String get noConversationsYet => 'No conversations yet';

  @override
  String get noConversationsHint =>
      'Start a chat from a freelancer or client profile';

  @override
  String get noChatMatches => 'No matches found';

  @override
  String get tryDifferentSearch => 'Try a different name or keyword';

  @override
  String get myProfile => 'My Profile';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get periodDay => 'Day';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodMonth => 'Month';

  @override
  String get addDeposit => 'Add Deposit';

  @override
  String get depositHistory => 'Deposit History';

  @override
  String balanceWithAmount(String amount) {
    return 'Balance: $amount';
  }

  @override
  String get editProfileSubtitle => 'Edit your profile details';

  @override
  String get fullName => 'Full Name';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get phoneNo => 'Phone No.';

  @override
  String get enterPhoneNo => 'Enter Phone No.';

  @override
  String get aboutYourCompany => 'About your company';

  @override
  String get aboutCompanyHint =>
      'Short intro for freelancers viewing your jobs…';

  @override
  String get updating => 'Updating...';

  @override
  String get updateProfile => 'Update Profile';

  @override
  String get basicInfo => 'Basic info';

  @override
  String get professional => 'Professional';

  @override
  String get address => 'Address';

  @override
  String get enterFullAddress => 'Enter your full address';

  @override
  String get tapSetBirthDate => 'Tap to set your birth date';

  @override
  String ageHiddenOnProfile(int age) {
    return 'Age $age';
  }

  @override
  String get birthDateSaved => 'Birth date saved';

  @override
  String get ageLabel => 'Age';

  @override
  String get agePrivacyHint =>
      'Your birth date is never displayed. Your age is only shown on your public profile if you turn the switch below on.';

  @override
  String get showAgeOnProfile => 'Show my age on my profile';

  @override
  String get showAgeOnProfileHint =>
      'Off by default. When on, employers see only your age in whole years, never your date of birth. It is calculated from your private date of birth below.';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'This version of HupWorks is no longer supported. Please update the app to continue.';

  @override
  String get updateRequiredButton => 'Update the app';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get profileDescription => 'Profile description';

  @override
  String get profileDescriptionHint => 'Write a brief description about you…';

  @override
  String get yourSkills => 'Your skills';

  @override
  String get skillsOptionalHint =>
      'Optional — add skills to help clients find you.';

  @override
  String get jobTitleHint => 'e.g. Factory Worker';

  @override
  String get statPosted => 'Posted';

  @override
  String get myJobPosts => 'My Job Posts';

  @override
  String countTotal(int count) {
    return '$count total';
  }

  @override
  String get noJobsPostedYet => 'No jobs posted yet';

  @override
  String get noJobsPostedYetHint =>
      'Post a job to start receiving applications from freelancers.';

  @override
  String get postAJob => 'Post a job';

  @override
  String get avgRating => 'Avg rating';

  @override
  String get about => 'About';

  @override
  String get email => 'Email';

  @override
  String ageYearsOld(int age) {
    return '$age years old';
  }

  @override
  String get reviewsFromClientsHint =>
      'Reviews from clients appear here after completed orders.';

  @override
  String get clientProfile => 'Client profile';

  @override
  String get clientNotFound => 'Client not found';

  @override
  String get freelancerProfile => 'Freelancer profile';

  @override
  String get freelancerNotFound => 'Freelancer not found';

  @override
  String couldNotLoadProfile(String message) {
    return 'Could not load profile: $message';
  }

  @override
  String get jobsPosted => 'Jobs posted';

  @override
  String get memberSince => 'Member since';

  @override
  String get noneYet => 'None yet';

  @override
  String get noReviewsForClientYet => 'No reviews for this client yet.';

  @override
  String get viewServices => 'View services';

  @override
  String get noActiveServiceListing => 'No active service listing yet.';

  @override
  String get favouriteList => 'Saved jobs';

  @override
  String get removedFromFavourites => 'Removed from saved';

  @override
  String get addedToFavourites => 'Job saved';

  @override
  String get priceColon => 'Price: ';

  @override
  String get service => 'Service';

  @override
  String get serviceDetails => 'Service Details';

  @override
  String get orderNow => 'Order Now';

  @override
  String errorLoadingService(String message) {
    return 'Could not load service: $message';
  }

  @override
  String get noDescriptionAvailable => 'No description available.';

  @override
  String get deliveryDays => 'Delivery days';

  @override
  String get revisions => 'Revisions';

  @override
  String get unlimited => 'Unlimited';

  @override
  String totalReviewsCount(int count) {
    return 'Total $count Reviews';
  }

  @override
  String get anonymous => 'Anonymous';

  @override
  String get orderPlacedSuccess => 'Order placed successfully!';

  @override
  String get missingOrderDetails =>
      'Contract or freelancer details are missing';

  @override
  String errorPlacingOrder(String message) {
    return 'Could not place order: $message';
  }

  @override
  String get writeReview => 'Write a review';

  @override
  String get publishing => 'Publishing…';

  @override
  String get publishReview => 'Publish review';

  @override
  String get pleaseChooseStarRating => 'Please choose a star rating first.';

  @override
  String get reviewYourExperience => 'Review your experience';

  @override
  String get rateOverallExperience =>
      'How would you rate your overall experience with this freelancer?';

  @override
  String get freelancerForContract => 'Freelancer for this contract';

  @override
  String get selectRating => 'Select rating';

  @override
  String get yourFeedback => 'Your feedback';

  @override
  String get feedbackHint => 'Share what went well or what could improve…';

  @override
  String get uploadImageOptional => 'Upload image (optional)';

  @override
  String get tapToAdd => 'Tap to add';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get reviewAlreadySubmitted =>
      'You already submitted a review for this order.';

  @override
  String couldNotPublishReview(String message) {
    return 'Could not publish review: $message';
  }

  @override
  String couldNotOpenPicker(String message) {
    return 'Could not open picker: $message';
  }

  @override
  String get mapMovePinJob => 'Move the map so the pin marks the job site.';

  @override
  String get mapMovePinProfile => 'Move the map so the pin marks your spot.';

  @override
  String get mapUseThisLocation => 'Use this location';

  @override
  String mapAddressLookupFailed(String message) {
    return 'Address lookup failed: $message';
  }

  @override
  String get mapNoAddressForPoint =>
      'Could not read an address for this point. Try moving the map.';

  @override
  String get mapNoCityCountryFound =>
      'No city or country found. Try zooming in closer.';

  @override
  String get pickLocationOnMap => 'Pick location on map';

  @override
  String get mapPinConfirmHint => 'Center the pin on your spot, then confirm.';

  @override
  String get mapOrType => 'Map or type';

  @override
  String get supportCommonQuestions => 'Common Questions';

  @override
  String get supportLiveChat => 'Live Chat';

  @override
  String get supportProfileLoadFailed =>
      'Could not load your profile for support chat.';

  @override
  String get supportLiveChatNotConfigured => 'Live chat is not configured yet.';

  @override
  String get supportTawkEnvHint =>
      'Add TAWK_DIRECT_CHAT_LINK (and TAWK_DIRECT_CHAT_LINK_NL for Dutch) to your .env file. Set each widget\'s language in the Tawk dashboard. FAQ answers are still available in the first tab.';

  @override
  String get supportNoQuestionsYet => 'No questions available yet.';

  @override
  String get supportStillNeedHelp => 'Still need help? Chat with us';

  @override
  String get pleaseEnterValidAmount => 'Please enter a valid amount';

  @override
  String get depositSubmittedSuccess => 'Deposit submitted successfully!';

  @override
  String get submitting => 'Submitting...';

  @override
  String get submit => 'Submit';

  @override
  String get noDepositHistory => 'No deposit history';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String get creditOrDebitCard => 'Credit or Debit Card';

  @override
  String get processingOrder => 'We\'re processing\nyour Order';

  @override
  String get stayTuned => 'Stay tuned...';

  @override
  String get chooseYourAction => 'Choose your Action';

  @override
  String get openGallery => 'Open Gallery';

  @override
  String get openFile => 'Open File';

  @override
  String get congratulations => 'Congratulations!';

  @override
  String get profileSetupCompleteBody =>
      'Your profile is successfully completed. You can make more changes after it\'s live.';

  @override
  String get cancelJobConfirmTitle => 'Are You Sure Cancel Your\nJob Post!';

  @override
  String get noLabel => 'No';

  @override
  String get yesLabel => 'Yes';

  @override
  String get cancelOrderWhy => 'Why are you Cancel Order?';

  @override
  String get enterReason => 'Enter Reason';

  @override
  String get confirm => 'Confirm';

  @override
  String get reviewSuccessTitle => 'Successfully';

  @override
  String get reviewSuccessBody =>
      'Thank you so much you\'ve just publish your review';

  @override
  String get gotIt => 'Got it!';

  @override
  String get transferTo => 'Transfer To';

  @override
  String get account => 'Account';

  @override
  String get orderCompleted => 'Order Completed';

  @override
  String get detailsLabel => 'Details';

  @override
  String get profileUpdatedShort => 'Profile updated!';

  @override
  String get filterAll => 'All';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String get noContractsYet => 'No contracts yet';

  @override
  String get noContractsYetClientHint =>
      'Hire someone on a job to start a contract here.';

  @override
  String get noContractsYetSellerHint =>
      'Apply to jobs and get hired — contracts will show up here.';

  @override
  String get noFilteredContractsHint =>
      'Try another status filter, or clear filters to see all contracts.';

  @override
  String noFilteredContracts(String status) {
    return 'No $status contracts';
  }

  @override
  String get contractOverdue => 'Overdue';

  @override
  String deadlineDaysHoursLeft(int days, int hours) {
    return '${days}d ${hours}h left';
  }

  @override
  String deadlineHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m left';
  }

  @override
  String deadlineMinutesLeft(int minutes) {
    return '${minutes}m left';
  }

  @override
  String contractStartedOn(String date) {
    return 'Started $date';
  }

  @override
  String get amountCaps => 'AMOUNT';

  @override
  String get orderDetailsTitle => 'Contract details';

  @override
  String orderIdHash(String id) {
    return 'Contract ID #$id';
  }

  @override
  String get sellerColon => 'Freelancer:';

  @override
  String get clientColon => 'Client:';

  @override
  String get labelTitle => 'Title';

  @override
  String get labelServiceInfo => 'Details';

  @override
  String get labelDuration => 'Duration';

  @override
  String get labelStatus => 'Status';

  @override
  String get labelRevisions => 'Revisions';

  @override
  String get orderSummary => 'Contract summary';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get labelTotal => 'Total';

  @override
  String get deliveryDate => 'Delivery date';

  @override
  String get readMoreSuffix => '..Read more';

  @override
  String get readLessSuffix => '..Read less';

  @override
  String get closeAction => 'Close';

  @override
  String get contractCancelledSnack => 'Contract cancelled';

  @override
  String get contractKeptActive => 'Contract kept active';

  @override
  String get markJobComplete => 'Mark job complete';

  @override
  String get completingEllipsis => 'Completing…';

  @override
  String get markJobCompleteTitle => 'Mark this job complete?';

  @override
  String markJobCompleteDeliveredBody(String seller) {
    return 'You are confirming you received the work from $seller through their delivery submission. The contract will close as completed and you can leave a review next.';
  }

  @override
  String markJobCompleteManualBody(String seller) {
    return 'You are about to close this contract as finished. Use this when you have received the deliverables from $seller (for example via chat or files), even if they have not pressed \"Submit delivery\" yet.';
  }

  @override
  String get notYet => 'Not yet';

  @override
  String get yesCompleteJob => 'Yes, complete job';

  @override
  String get jobMarkedCompleteThanks => 'Job marked complete. Thank you!';

  @override
  String get leaveReviewTitle => 'Leave a review?';

  @override
  String get leaveReviewBody =>
      'Reviews help other clients and reward great work.';

  @override
  String get later => 'Later';

  @override
  String couldNotCompleteJob(String message) {
    return 'Could not complete job: $message';
  }

  @override
  String get couldNotOpenReviewMissingSeller =>
      'Could not open review (missing freelancer).';

  @override
  String get sellerSubmittedDelivery => 'Freelancer submitted delivery';

  @override
  String get yourDelivery => 'Your delivery';

  @override
  String get deliveredCalloutBody =>
      'Review what they sent. When you are happy with the result, tap Mark job complete below to close the contract. To chat with the freelancer, use the ⋮ menu at the top.';

  @override
  String get openContractCalloutBody =>
      'Your freelancer must submit delivery before you can complete this contract. Use the Message button below to chat with your freelancer.';

  @override
  String cancellationRequestBannerBody(String seller) {
    return '$seller asked to cancel this contract. You can approve or keep it active. If you do not respond within 48 hours, the contract stays active.';
  }

  @override
  String get respondUsingBanner => 'Respond using the banner above.';

  @override
  String get reviewSubmittedForOrder =>
      'You submitted a review for this order.';

  @override
  String errorLoadingOrder(String message) {
    return 'Error loading order: $message';
  }

  @override
  String errorLoadingOrders(String message) {
    return 'Error loading orders: $message';
  }

  @override
  String get onboardingNotSet => 'Not set';

  @override
  String get onboardingAcknowledgedShort => 'Acknowledged';

  @override
  String get onboardingAwaitingAck => 'Waiting for confirmation';

  @override
  String get theSeller => 'the freelancer';

  @override
  String get roleSeller => 'Freelancer';

  @override
  String get roleClient => 'Employer';

  @override
  String get cancellationRequestSent48h =>
      'Cancellation request sent. Waiting for client response (48h).';

  @override
  String get cancellationRequestWithdrawn => 'Cancellation request withdrawn';

  @override
  String get orderMarkedComplete => 'Order marked complete';

  @override
  String get withdrawingEllipsis => 'Withdrawing…';

  @override
  String get requestCancel => 'Request cancel';

  @override
  String get completeOrder => 'Complete Order';

  @override
  String get waitingForClientApproval => 'Waiting for client approval';

  @override
  String get waitingForDelivery => 'Waiting for delivery';

  @override
  String get waitingForClientResponse => 'Waiting for client response';

  @override
  String get sellerCancellationPendingBody =>
      'Your cancellation request was sent. The client has up to 48 hours to approve or keep the contract active.';

  @override
  String get contractCancelledTitle => 'Contract cancelled';

  @override
  String get viewFirstDayInstructions => 'View first-day instructions';

  @override
  String get readFirstDayInstructions => 'Read first-day instructions';

  @override
  String get firstDayInstructionsSharedBody =>
      'Your client shared site details, access, and contacts for this job.';

  @override
  String get openInstructions => 'Open instructions';

  @override
  String errorLoadingApplications(String message) {
    return 'Error loading applications: $message';
  }

  @override
  String get messageClientTooltip => 'Message client';

  @override
  String get openAttendance => 'Open attendance';

  @override
  String get instructionsReadyTap => 'Instructions ready, read here';

  @override
  String get rateExperienceWithClient =>
      'How would you rate your overall experience with this client?';

  @override
  String get postedThisContract => 'Posted this contract';

  @override
  String errorLoadingJobPosts(String message) {
    return 'Error loading job posts: $message';
  }

  @override
  String get jobPostClosed => 'Job post closed';

  @override
  String get addFirstDayInstructionsTitle => 'Add first-day instructions?';

  @override
  String get addFirstDayInstructionsBody =>
      'Share office location, building access, and site rules so your new hire knows what to do before day one.';

  @override
  String get addInstructionsNow => 'Add instructions now';

  @override
  String get sendLater => 'Send later';

  @override
  String get contractNotFoundForHire => 'Contract not found for this hire.';

  @override
  String get applicationRejected => 'Application rejected';

  @override
  String get hireFreelancerTitle => 'Hire freelancer?';

  @override
  String get hireAction => 'Hire';

  @override
  String get rejectApplicationTitle => 'Reject application?';

  @override
  String rejectApplicationConfirmBody(String name) {
    return 'Reject $name\'s application? This can\'t be undone.';
  }

  @override
  String get closeJobTitle => 'Close this job?';

  @override
  String get closeJobConfirmBody =>
      'This job will close to new applicants. Existing applications stay on your list.';

  @override
  String get closeJob => 'Close job';

  @override
  String get attendanceSettingsUpdated => 'Attendance settings updated';

  @override
  String get jobPostedSuccess => 'Job posted successfully!';

  @override
  String get pleaseEnterJobTitle => 'Please enter a job title';

  @override
  String get pleaseSelectCategory => 'Please select a category';

  @override
  String get enterValidCategory => 'Enter a valid category';

  @override
  String get pleaseEnterDescription => 'Please enter a description';

  @override
  String get pleaseEnterLocation => 'Please enter a location';

  @override
  String get createJobStepBasics => 'Basics';

  @override
  String get createJobStepDetails => 'Details';

  @override
  String get createJobStepLocation => 'Location';

  @override
  String get createJobStepBudget => 'Budget';

  @override
  String get createJobPostTitle => 'Create Job Post';

  @override
  String get shortJobTitleHint => 'Short title for the work';

  @override
  String get categoryNameLabel => 'Category name';

  @override
  String get categoryNameHint => 'e.g. Janitor, Baker, Waiter';

  @override
  String get describeJobLabel => 'Describe the job';

  @override
  String get describeJobHint => 'Scope, timeline, skills needed';

  @override
  String get workersNeeded => 'Freelancers needed';

  @override
  String workersNeededCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count freelancers needed',
      one: '1 freelancer needed',
    );
    return '$_temp0';
  }

  @override
  String get openHiringNoLimit => 'Open hiring — no set limit';

  @override
  String get limitHiresToCount => 'Limit hires to this count';

  @override
  String get budgetMinLabel => 'Min';

  @override
  String get budgetMaxLabel => 'Max';

  @override
  String get budgetMinHint => 'Min (optional)';

  @override
  String get budgetMaxHint => 'Max (optional)';

  @override
  String get invalidBudgetAmount => 'Enter a valid budget amount';

  @override
  String get budgetMaxBelowMin => 'Maximum budget must be at least the minimum';

  @override
  String get rateTypeLabel => 'Rate type';

  @override
  String get budgetBasisFixed => 'Fixed — total project';

  @override
  String get budgetBasisPerHour => 'Per hour';

  @override
  String get budgetBasisPerDay => 'Per day';

  @override
  String get budgetBasisPerMonth => 'Per month';

  @override
  String get postingEllipsis => 'Posting…';

  @override
  String get reviewAndPost => 'Review & post';

  @override
  String get nextStep => 'Next';

  @override
  String maxJobSkillsSnackbar(int max) {
    return 'You can add up to $max skills.';
  }

  @override
  String get shiftTimesBothOrNeither =>
      'Set both start and end time, or leave both empty.';

  @override
  String get createJobBasicsSubtitle =>
      'Title, category, skills, and job type.';

  @override
  String get createJobDetailsSubtitle =>
      'Describe the work and how many people you need.';

  @override
  String get createJobLocationSubtitle =>
      'On-site or remote, and where the work happens.';

  @override
  String get createJobBudgetSubtitle =>
      'Optional pay range, then review and post.';

  @override
  String savedAsCategory(String name) {
    return 'Saved as: $name';
  }

  @override
  String get jobSkillsTagHint =>
      'Tag skills freelancers need for this job (optional).';

  @override
  String get shiftSchedule => 'Shift schedule';

  @override
  String get shiftScheduleHint =>
      'Optional work hours (for example 06:00–15:00). Attendance can be recorded from 1 hour before to 1 hour after. If left empty, the full calendar day (UTC) is used.';

  @override
  String get workDateLabel => 'Work date';

  @override
  String get optionalLabel => 'Optional';

  @override
  String get shiftStartLabel => 'Start';

  @override
  String get shiftEndLabel => 'End';

  @override
  String get hiringSection => 'Hiring';

  @override
  String get numberToHire => 'Number to hire';

  @override
  String get noCapUntilCloseJob => 'No cap until you close the job';

  @override
  String get budgetAppliesAs => 'Budget applies as';

  @override
  String get reviewSection => 'Review';

  @override
  String get categoryLabel => 'Category';

  @override
  String get shiftLabel => 'Shift';

  @override
  String get workersLabel => 'Freelancers';

  @override
  String get noLimitLabel => 'No limit';

  @override
  String get locationOnSite => 'On-site';

  @override
  String get locationRemote => 'Remote';

  @override
  String get thisFreelancer => 'this freelancer';

  @override
  String hireConfirmUnlimited(String name, String price) {
    return 'Accept $name\'s application ($price)? The job stays open so you can hire more freelancers until you close it.';
  }

  @override
  String hireConfirmFillsAll(String name, String price, int filled, int cap) {
    return 'Accept $name\'s application ($price)? This fills your last hire spot ($filled of $cap). The job will close to new applicants. Other applications stay on your list as pending — reject them only if you do not want them.';
  }

  @override
  String hireConfirmRemaining(
      String name, String price, int remaining, int filled, int cap) {
    return 'Accept $name\'s application ($price)? After this hire you will have $remaining more open spots ($filled of $cap filled). Other pending applications stay open.';
  }

  @override
  String get hiredJobFull =>
      'Hired! This job is now full and closed to new applicants.';

  @override
  String get hiredContractCreated => 'Hired! Contract created.';

  @override
  String get jobPostFallback => 'Job Post';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get dateLabel => 'Date';

  @override
  String get areaLabel => 'Area';

  @override
  String applicationsCount(int count) {
    return 'Applications ($count)';
  }

  @override
  String get messageFreelancerTooltip => 'Message freelancer';

  @override
  String get attendanceQrShort => 'Attendance QR';

  @override
  String get attendanceLocationRequired =>
      'Turn on location so we can confirm you are at the job site.';

  @override
  String get attendanceJobSiteNotSet => 'Job site not set';

  @override
  String get attendanceTooFarFromSite =>
      'You need to be at the job site to record attendance. Move closer and try again.';

  @override
  String get attendanceOutsideShiftWindow => 'Outside shift window';

  @override
  String get attendanceShiftAlreadyComplete =>
      'Already completed attendance for this shift';

  @override
  String get attendanceShiftAlreadyCompleteMessage =>
      'You already clocked in and out for this shift.';

  @override
  String get attendanceAlreadyCheckedInThisShift =>
      'Already checked in for this shift';

  @override
  String get attendanceAlreadyCheckedInThisShiftMessage =>
      'You have already checked in for this shift.';

  @override
  String get attendanceAlreadyClockedOutThisShift =>
      'Already clocked out for this shift';

  @override
  String get alreadyCheckedInThisShift => 'Already checked in for this shift';

  @override
  String get readyForShiftCheckIn => 'Ready for shift check-in';

  @override
  String get notClockedInThisShift => 'Not clocked in for this shift';

  @override
  String get attendanceQrOnceShiftHint =>
      'This job uses one check-in scan per shift (no clock-out scan).';

  @override
  String get checkInForThisShift => 'Check in for this shift';

  @override
  String get jobSitePinRequiredForQr =>
      'Pin the job site on the map for QR attendance';

  @override
  String get jobSitePinRequiredTitle => 'Job site pin required';

  @override
  String get jobSitePinRequiredBody =>
      'QR attendance only works on-site. Set a map pin for this job before showing the QR code.';

  @override
  String get setMapPin => 'Set map pin';

  @override
  String get jobSitePinPickerTitle => 'Job site pin';

  @override
  String get pinOnMap => 'Pin on map';

  @override
  String get changeMapPin => 'Change map pin';

  @override
  String stepProgressWithLabel(int current, int total, String label) {
    return 'Step $current of $total · $label';
  }

  @override
  String totalJobPostCount(int count) {
    return 'Total Job Post ($count)';
  }

  @override
  String get applicationsSection => 'Applications';

  @override
  String get rejectApplication => 'Reject';

  @override
  String get freelancerDefault => 'Freelancer';

  @override
  String get submitOfferTitle => 'Submit application';

  @override
  String get applyAtClientRate => 'Apply at client\'s rate';

  @override
  String get agreeToClientRate => 'Agree to\nclient\'s rate';

  @override
  String get customBid => 'Custom\nbid';

  @override
  String get offerNoPostedRateWarning =>
      'This job has no posted rate to agree to. Enter a custom amount instead.';

  @override
  String get offerSentAtPostedRate =>
      'Application sent at client\'s posted rate';

  @override
  String get offerSentSuccess => 'Your application has been sent';

  @override
  String get successTitle => 'Success';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get chatLoadTimeout =>
      'Loading took too long. Check your connection and try again.';

  @override
  String get chatLoadFailedHint =>
      'We could not load your conversations. Check your connection and try again.';

  @override
  String get headsUp => 'Heads up';

  @override
  String get youAreOffline => 'You\'re offline. Some actions may not work.';

  @override
  String get applyWithoutCounterBody =>
      'You are applying at the client\'s posted rate. They will see your application at that rate.';

  @override
  String get clientPostedRate => 'Client\'s posted rate';

  @override
  String yourApplicationAmount(String amount) {
    return 'Your application: $amount';
  }

  @override
  String get customBidIntroWithBudget =>
      'Enter your own price if you want to ask for a different amount than the client\'s budget.';

  @override
  String get customBidIntroNoBudget =>
      'This job has no posted budget — enter the amount you are asking for.';

  @override
  String clientPostedPrefix(String amount) {
    return 'Client posted: $amount';
  }

  @override
  String get yourOfferAmount => 'Your application amount';

  @override
  String get enterYourBid => 'Enter your price';

  @override
  String get quoteAsLabel => 'Quote as';

  @override
  String get quoteTotal => 'Total';

  @override
  String get quotePerHour => '/ hour';

  @override
  String get quotePerDay => '/ day';

  @override
  String get quotePerMonth => '/ month';

  @override
  String get offerMessageOptional => 'Message (optional)';

  @override
  String get offerMessageHint => 'Optional note for the client…';

  @override
  String offerMessageMinHint(int count) {
    return 'If you include a message, use at least $count characters';
  }

  @override
  String offerMessageMinChars(int count) {
    return 'Please write at least $count characters in your message';
  }

  @override
  String offerMessageCharCount(int current, int min) {
    return '$current / $min characters minimum';
  }

  @override
  String get findJobsTitle => 'Find Jobs';

  @override
  String get couldNotLoadSkillsFilter =>
      'Could not load skills filter. Pull to refresh later.';

  @override
  String get buyerRequestDetailsTitle => 'Job details';

  @override
  String get submitOfferAction => 'Submit application';

  @override
  String get cannotSubmitApplication => 'Cannot apply';

  @override
  String get applicationsReceived => 'Applications';

  @override
  String offersCount(int count) {
    return '$count applications';
  }

  @override
  String get locationLabel => 'Location';

  @override
  String get ellipsisBusy => '…';

  @override
  String couldNotOpenChatWithDetail(String message) {
    return 'Could not open chat: $message';
  }

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get filterClear => 'Clear';

  @override
  String get filterApply => 'Apply';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get deliverOrderTitle => 'Deliver work';

  @override
  String get pleaseDescribeDelivery => 'Please describe your delivery';

  @override
  String get orderDeliveredSuccess => 'Order delivered successfully!';

  @override
  String get maxSize1Gb => 'Max size 1 GB';

  @override
  String get addCustomSkill => 'Add custom skill';

  @override
  String skillAlreadyAdded(String skill) {
    return 'You already added \"$skill\"';
  }

  @override
  String get bidOfferLabel => 'Application price';

  @override
  String get counterOfferLabel => 'Counter offer';

  @override
  String get counterOfferAction => 'Counter offer';

  @override
  String get counterOfferTitle => 'Send counter offer';

  @override
  String get counterOfferBody =>
      'Propose a different rate. This updates the application amount before you hire.';

  @override
  String get counterOfferAmountHint => 'Proposed amount';

  @override
  String get counterOfferNoteHint => 'Optional note for the freelancer';

  @override
  String get counterOfferSent => 'Counter offer sent';

  @override
  String get threadContextTitle => 'Related work';

  @override
  String get threadContextSubtitle =>
      'Active jobs and contracts with this person';

  @override
  String threadContextRelatedCount(int count) {
    return '$count related items';
  }

  @override
  String get threadContextLoading => 'Loading related work…';

  @override
  String get chatFilterApplications => 'Applications';

  @override
  String get chatFilterActive => 'Active';

  @override
  String get chatFilterPast => 'Past';

  @override
  String get chatTagApplication => 'Application';

  @override
  String get chatTagActive => 'Active';

  @override
  String get chatTagPast => 'Past';

  @override
  String get noChatsInFilter => 'No chats in this filter';

  @override
  String get noChatsInFilterHint =>
      'Try another filter or start a conversation from a profile';

  @override
  String get proposalCaps => 'APPLICATION';

  @override
  String get labelColon => ':';

  @override
  String get requiredFieldMark => '*';

  @override
  String get writeReviewAction => 'Write review';

  @override
  String deliveryDaysCount(int count) {
    return '$count Days';
  }

  @override
  String get delete => 'Delete';

  @override
  String get jobAlertsTitle => 'Job alerts';

  @override
  String get jobAlertNew => 'New alert';

  @override
  String get jobAlertEdit => 'Edit alert';

  @override
  String get jobAlertsEmpty =>
      'Save rules for skills and distance. We will notify you when matching jobs are posted.';

  @override
  String get jobAlertUntitled => 'Job alert';

  @override
  String get jobAlertDeleteTitle => 'Delete alert?';

  @override
  String get jobAlertDeleteMessage =>
      'You will no longer get notifications for this rule.';

  @override
  String get jobAlertMatchesAllJobs => 'All open jobs';

  @override
  String get jobAlertAnyDistance => 'Any distance';

  @override
  String get jobAlertIncludesRemote => 'Includes remote';

  @override
  String jobAlertWithinKm(int km) {
    return 'Within $km km';
  }

  @override
  String jobAlertCategoriesCount(int count) {
    return '$count categories';
  }

  @override
  String get jobAlertNameLabel => 'Alert name (optional)';

  @override
  String get jobAlertNameHint => 'e.g. Plumber near me';

  @override
  String get jobAlertEnabled => 'Notifications on';

  @override
  String get jobAlertSkillsSection => 'Skills';

  @override
  String get jobAlertAddSkill => 'Add skill';

  @override
  String get jobAlertCategoriesSection => 'Categories';

  @override
  String get jobAlertAnyCategory => 'Any category';

  @override
  String get jobAlertPickCategories => 'Choose categories';

  @override
  String get jobAlertJobTypeSection => 'Job type';

  @override
  String get jobAlertLocationSection => 'Your location';

  @override
  String get jobAlertLocationSet => 'Location saved for distance';

  @override
  String get jobAlertLocationMissing =>
      'Pick your location on the map to use distance alerts.';

  @override
  String get jobAlertLimitDistance => 'Limit to nearby jobs';

  @override
  String get jobAlertIncludeRemote => 'Include remote jobs';

  @override
  String get jobAlertNeedProfileLocation =>
      'Pick your location on the map before using a distance limit.';

  @override
  String get jobAlertSaveFromFilter => 'Save as job alert';

  @override
  String get jobAlertsAppBarTooltip => 'Job alerts';

  @override
  String get workTrustSectionTitle => 'Verified work';

  @override
  String get workTrustSectionSubtitle =>
      'Counts come from completed on-site contracts and attendance check-ins on HupWorks—not paid badges.';

  @override
  String get workTrustStatCompletedOnsite => 'Completed on-site';

  @override
  String get workTrustStatVerifiedCheckins => 'Verified check-ins';

  @override
  String get workTrustStatVerifiedDays => 'Verified days';

  @override
  String get workTrustHighlightsTitle => 'Recent on-site work';

  @override
  String get workTrustAttendanceVerifiedTooltip =>
      'Attendance recorded for this job';

  @override
  String workTrustCompletedMonthLabel(String month, int year) {
    return '$month $year';
  }

  @override
  String get tapSetBirthDateRequired => 'Tap to set your birth date (required)';

  @override
  String ageBirthDateStaysPrivate(int age) {
    return 'Age $age (birth date stays private)';
  }

  @override
  String get pleaseSetDateOfBirth => 'Please set your date of birth';

  @override
  String get pleaseUploadClearProfilePhoto =>
      'Please upload a clear profile photo';

  @override
  String get pleaseUploadIdSelfie => 'Please upload a selfie holding your ID';

  @override
  String get leaveSetupTitle => 'Leave setup?';

  @override
  String get leaveSetupMessage => 'Log in again anytime to continue.';

  @override
  String get requiredDetails => 'Required details';

  @override
  String get requiredDetailsHint =>
      'Job title and age help clients trust your profile. Your name comes from signup.';

  @override
  String get ageDateOfBirth => 'Age / date of birth';

  @override
  String get ageShownBirthPrivate =>
      'Your age is shown on your profile. Birth date stays private.';

  @override
  String get optionalDetails => 'Optional details';

  @override
  String get optionalDetailsHint =>
      'You can skip these and fill them later in Edit Profile.';

  @override
  String get profilePhotoGuidelineHint =>
      'A clear front-facing photo helps verification. Prefer a plain white background.';

  @override
  String get photoDoLabel => 'Do: front face, clear bg';

  @override
  String get photoDontLabel => 'Don\'t: side view / shades';

  @override
  String get photoTipFaceCamera => 'Face the camera directly (not a side view)';

  @override
  String get photoTipBackground => 'Plain / white background, even lighting';

  @override
  String get photoTipNoAccessories => 'No sunglasses, hat, or heavy filters';

  @override
  String get photoTipShoulders => 'Shoulders visible; one person only';

  @override
  String get identityVerification => 'Identity verification';

  @override
  String get identityVerificationSetupHint =>
      'Upload a selfie holding your government ID next to your face. An admin will review your selfie with ID separately from your profile photo — you will see “pending” until each is accepted.';

  @override
  String get idDoLabel => 'Do: face + ID clear';

  @override
  String get idDontLabel => 'Don\'t: cover ID / glare';

  @override
  String get idTipHoldNextToFace =>
      'Hold ID next to your face — both fully visible';

  @override
  String get idTipGoodLighting => 'Good lighting; avoid glare on the ID';

  @override
  String get idTipFourCorners =>
      'All four corners of the ID visible; fingers on edges only';

  @override
  String get idTipNoAccessories => 'No hat, sunglasses, or filters';

  @override
  String get uploadIdFaceSelfie => 'Upload ID + face selfie';

  @override
  String get submittedPendingAdminReview => 'Submitted — pending admin review';

  @override
  String get updateAndSubmitForReview => 'Update & submit for review';

  @override
  String get submitForReview => 'Submit for review';

  @override
  String get faceIdPendingHint =>
      'Selfie with ID is submitted but not accepted yet (+50 points after accept). Profile photo is reviewed separately.';

  @override
  String get faceIdVerifiedHint =>
      'Selfie with ID accepted. Replacing this selfie resets only the selfie with ID review.';

  @override
  String get selfieWithId => 'Selfie with ID';

  @override
  String get selfieWithIdHint =>
      'Hold your government ID next to your face. An admin will review this later.';

  @override
  String get yourSubmittedPhoto => 'Your submitted photo';

  @override
  String get newPhotoSelectedTapToChange =>
      'New photo selected — tap to change';

  @override
  String get tapToChangePhoto => 'Tap to change photo';

  @override
  String trustScoreSubtitle(int score) {
    return '$score/100 trust score';
  }

  @override
  String get fullyVerified => 'Fully verified';

  @override
  String get awaitingAdminReview => 'Awaiting admin review';

  @override
  String get completeVerification => 'Complete verification';

  @override
  String get verificationScoreHint =>
      'Profile photo and selfie with ID are reviewed separately (50 points each).';

  @override
  String get profilePhotoLabel => 'Profile photo';

  @override
  String get faceIdSelfieLabel => 'Selfie with ID';

  @override
  String get acceptedByAdmin => 'Accepted by admin';

  @override
  String get rejectedPleaseUpdatePhoto => 'Rejected — please update photo';

  @override
  String get rejectedPleaseUpdateSelfie => 'Rejected — please update selfie';

  @override
  String get submittedAwaitingAdmin => 'Submitted — awaiting admin';

  @override
  String get notUploadedYet => 'Not uploaded yet';

  @override
  String get statusVerified => 'Verified';

  @override
  String get notVerified => 'Not verified';

  @override
  String get uploadFileOrImage => 'Upload File or Image';

  @override
  String get tapToAttachFile => 'Tap to attach a file';

  @override
  String get describeDeliveryDetails => 'Describe your delivery in details';

  @override
  String get enterDeliveryDetailsHint => 'Enter your delivery details...';

  @override
  String get filterJobs => 'Filter jobs';

  @override
  String get matchJobsWithSkills => 'Match jobs tagged with these skills.';

  @override
  String get searchJobTitleHint => 'Search job title...';

  @override
  String get onSiteOnly => 'On-site only';

  @override
  String get clearAll => 'Clear all';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs',
      one: '1 job',
    );
    return '$_temp0';
  }

  @override
  String get noOpenJobsRightNow => 'No open jobs right now';

  @override
  String get noOpenJobsRightNowHint =>
      'Check back soon, or set a job alert to get notified when matching work is posted.';

  @override
  String get noJobsMatchFilters => 'No jobs match your filters';

  @override
  String get tryAdjustingFilters =>
      'Try adjusting category, job type, distance, or remote.';

  @override
  String get leaveDeliveryDraftTitle => 'Leave with draft?';

  @override
  String get leaveDeliveryDraftMessage =>
      'Your delivery message and attachment won’t be saved if you leave.';

  @override
  String get leaveAnyway => 'Leave';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get chooseFile => 'Choose file';

  @override
  String get attachmentTooLarge => 'File exceeds the 1 GB limit';

  @override
  String get searchApplicationsHint => 'Search by job title...';

  @override
  String get statusWithdrawn => 'Withdrawn';

  @override
  String get withdrawApplication => 'Withdraw';

  @override
  String get withdrawApplicationTitle => 'Withdraw application?';

  @override
  String get withdrawApplicationConfirmBody =>
      'The employer will no longer see this as a pending application. You can apply again later.';

  @override
  String get applicationWithdrawn => 'Application withdrawn';

  @override
  String get noFilteredApplications => 'No applications match';

  @override
  String get noFilteredApplicationsHint =>
      'Try another status or clear your search.';

  @override
  String get trustScoreLabel => 'Trust score';

  @override
  String get genderLabel => 'Gender';

  @override
  String get notificationMissingLink => 'This notification has no linked item.';

  @override
  String get notificationUnableToOpen => 'Unable to open this notification.';

  @override
  String notificationOpenFailed(String detail) {
    return 'Could not open: $detail';
  }

  @override
  String get notificationContractUnavailable => 'Contract no longer available.';

  @override
  String get notificationApplicationUnavailable =>
      'Application no longer available.';

  @override
  String get notificationJobNotFound => 'Job post not found.';

  @override
  String get noFavouritesYetHint =>
      'Browse open jobs and tap the bookmark to save them here.';

  @override
  String get noNotificationsHint =>
      'Updates about jobs, contracts, and messages will show up here.';

  @override
  String get noJobAlertsYet => 'No job alerts yet';

  @override
  String get totalOrders => 'Total orders';

  @override
  String get employerVerification => 'Employer verification';

  @override
  String get employerVerifyUpgradeHint =>
      'Employer verification is required to post jobs. Verify with a personal ID or company documents; once an admin approves it you can post jobs and get a Verified employer badge.';

  @override
  String get chooseVerificationPath => 'Choose how to verify';

  @override
  String get personalIdPath => 'Personal ID';

  @override
  String get companyDocPath => 'Company';

  @override
  String get companyDetails => 'Company details';

  @override
  String get companyName => 'Company name';

  @override
  String get companyNameHint => 'Legal or trading name';

  @override
  String get companyRegistrationOptional => 'Registration number (optional)';

  @override
  String get companyRegistrationHint => 'KvK / CR / tax ID';

  @override
  String get companyWebsiteOptional => 'Website (optional)';

  @override
  String get companyDocUploadTitle => 'Company registration document';

  @override
  String get companyDocUploadHint =>
      'Upload a clear photo of your business registration certificate.';

  @override
  String get uploadCompanyDoc => 'Upload company document';

  @override
  String get pleaseUploadCompanyDoc =>
      'Please upload a company registration document';

  @override
  String get pleaseEnterCompanyName => 'Please enter your company name';

  @override
  String get completeProfileToPostJob => 'Complete your profile to post a job';

  @override
  String get completeProfileToPostJobHint =>
      'Add these details so freelancers can trust your listing.';

  @override
  String get employerStandingNew => 'New employer';

  @override
  String get employerStandingActive => 'Active hirer';

  @override
  String get employerStandingTrusted => 'Trusted hirer';

  @override
  String get employerStandingEstablished => 'Established hirer';

  @override
  String employerStandingHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completed paid hires',
      one: '1 completed paid hire',
      zero: 'No completed paid hires yet',
    );
    return '$_temp0';
  }

  @override
  String get verifiedEmployer => 'Verified employer';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountSubtitle =>
      'Permanently remove your profile and data';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get deleteAccountConfirmBody =>
      'This cannot be undone. Open jobs and contracts involving you will be cancelled. Type DELETE to confirm.';

  @override
  String get deleteAccountConfirmHint => 'Type DELETE';

  @override
  String get deleteAccountConfirmAction => 'Delete forever';

  @override
  String get deleteAccountSuccess => 'Your account has been deleted.';

  @override
  String get deleteAccountMismatch => 'Type DELETE exactly to confirm.';

  @override
  String get supportEmail => 'Support email';

  @override
  String supportEmailSubtitle(String email) {
    return 'Email us at $email';
  }

  @override
  String get supportEmailCopied => 'Support email copied to clipboard';

  @override
  String get supportEmailOpenFailed =>
      'Could not open email app. Address copied instead.';

  @override
  String get settingsProfilePhotoHint =>
      'Clear front-facing photo — reviewed separately by admin';

  @override
  String get settingsPhotoStatusPending => 'Pending admin review';

  @override
  String get settingsPhotoStatusRejected => 'Rejected — upload a new photo';

  @override
  String get settingsPhotoStatusVerified => 'Photo verified';

  @override
  String get settingsPhotoStatusUnverified => 'Not submitted for review yet';

  @override
  String get settingsVerificationSubtitle =>
      'Upload ID documents for your verified badge';

  @override
  String get faqDiffMessagesQ =>
      'What is the difference between Messages and Help & Support?';

  @override
  String get faqDiffMessagesA =>
      'Messages is for chatting with employers or freelancers about jobs and orders. Help & Support is for contacting the HupWorks team about account or technical issues.';

  @override
  String get faqResetPasswordQ => 'How do I reset my password?';

  @override
  String get faqResetPasswordA =>
      'On the login screen, tap Forgot Password and enter your email. Check your inbox for a reset link from HupWorks.';

  @override
  String get faqUpdateProfileQ => 'How do I update my profile?';

  @override
  String get faqUpdateProfileA =>
      'Open the menu (profile icon) → My Profile. You can update your name, photo, and other details from there.';

  @override
  String get faqPostJobQ => 'How do I post a job?';

  @override
  String get faqPostJobA =>
      'From the employer home screen, use Post a Job (or the jobs section). Fill in the title, category, location, budget, and requirements, then publish.';

  @override
  String get faqTrackOrderQ => 'How do I track my order?';

  @override
  String get faqTrackOrderA =>
      'Go to the Orders tab to see active, pending, and completed work. Tap an order for details, delivery status, and chat with the freelancer.';

  @override
  String get faqMessageSellerQ => 'How do I message a freelancer?';

  @override
  String get faqMessageSellerA =>
      'Open a contract or application and use Message, or go to the Messages tab to see all conversations with freelancers.';

  @override
  String get faqReportSellerQ => 'How do I report a freelancer?';

  @override
  String get faqReportSellerA =>
      'Open the chat, contract, or freelancer profile and tap Report. Choose a reason, describe what happened, and submit. For urgent problems, also start a live chat with support.';

  @override
  String get faqPaymentsClientQ => 'How do payments work?';

  @override
  String get faqPaymentsClientA =>
      'Payment happens outside the app (cash, bank transfer, or local e-wallet). Agree on the amount in the job or chat, then pay the freelancer directly after the work is done.';

  @override
  String get faqReportClientQ => 'How do I report an employer or job?';

  @override
  String get faqReportClientA =>
      'Open the job, contract, employer profile, or chat and tap the report (flag) icon. Choose a reason, describe what happened, and submit.';

  @override
  String get faqApplyJobQ => 'How do I apply to a job?';

  @override
  String get faqApplyJobA =>
      'Go to Find Jobs, open a listing, and submit your application with price and delivery details. The employer can accept and start an order from there.';

  @override
  String get faqGetPaidQ => 'How do I get paid?';

  @override
  String get faqGetPaidA =>
      'HupWorks does not hold or transfer money. After you finish the work, collect payment directly from the employer (cash, bank transfer, or local e-wallet) based on the agreed amount.';

  @override
  String get faqAttendanceQ => 'How does attendance check-in work?';

  @override
  String get faqAttendanceA =>
      'Profile menu → Attendance. At the job site, scan the employer\'s QR (shared by all hired freelancers). Each person may clock in once and out once per shift. You must be within 200 m of the job pin. The QR poster share is image-only so the deep link cannot be copied.';

  @override
  String get pleasePinJobSite =>
      'Pin the job site on the map. QR attendance only works at that location.';

  @override
  String get setSitePin => 'Set site pin';

  @override
  String get attendancePinSiteToUseQr =>
      'Set a map pin before using QR attendance. Freelancers can only clock in within 200 meters of that pin.';

  @override
  String get attendanceLocationCheckHint =>
      'HupWorks checks that you are at the job site before recording this.';

  @override
  String get attendanceLocationDenied =>
      'Location permission is required to clock in at the job site.';

  @override
  String get attendanceLocationDeniedForever =>
      'Location permission is blocked. Enable it in Settings to clock in.';

  @override
  String get attendanceLocationServicesOff =>
      'Turn on location services to clock in at the job site.';

  @override
  String get attendanceNoSitePin =>
      'This job has no site pin yet. Ask the client to set the location on the map.';

  @override
  String get attendanceShareQrSubject => 'HupWorks attendance QR';

  @override
  String get attendanceShareQrCaption => 'Scan in HupWorks at the job site';

  @override
  String attendanceShareQrMessage(String job) {
    return 'Print this QR and post it at \"$job\". Hired freelancers scan it in HupWorks while they are at the site.';
  }

  @override
  String get chatPrivacyTitle => 'Who can message you';

  @override
  String get chatPrivacySubtitle =>
      'Choose which profiles can start a new chat. This helps stop spam and unwanted messages.';

  @override
  String get chatPrivacyAnyone => 'Anyone';

  @override
  String get chatPrivacyAnyoneHint =>
      'Any profile can start a new chat with you.';

  @override
  String get chatPrivacyVerified => 'Verified profiles only';

  @override
  String get chatPrivacyVerifiedHint =>
      'Only people who completed identity verification can start a new chat.';

  @override
  String get chatPrivacyConnections => 'People I\'ve worked with';

  @override
  String get chatPrivacyConnectionsHint =>
      'Only profiles that already share an application or contract with you.';

  @override
  String get chatPrivacyNobody => 'No new messages';

  @override
  String get chatPrivacyNobodyHint =>
      'Nobody new can start a chat. Existing conversations and open contracts stay open.';

  @override
  String get chatPrivacySaved => 'Messaging preference saved';

  @override
  String get chatPrivacyDeniedNobody =>
      'This person isn\'t accepting new messages.';

  @override
  String get chatPrivacyDeniedVerified =>
      'This person only accepts messages from verified profiles.';

  @override
  String get chatPrivacyDeniedConnections =>
      'This person only accepts messages from people they already work with.';

  @override
  String get platformShareTitle => 'Your share';

  @override
  String get platformShareMenuSubtitle => 'See the work that runs through you';

  @override
  String get platformShareHeadline =>
      'See your share of the work that runs the platform.';

  @override
  String get platformShareSellerNote => 'Counted from shifts you finished.';

  @override
  String get platformShareClientNote =>
      'Counted from shifts you hired and marked complete.';

  @override
  String get platformShareOfCompletedWork => 'of completed work';

  @override
  String get platformShareShifts => 'Shifts completed';

  @override
  String get platformShareHours => 'Hours accepted';

  @override
  String get platformShareValue => 'Completed work';

  @override
  String platformShareCountOf(String yours, String total) {
    return '$yours of $total';
  }

  @override
  String get platformShareEmpty =>
      'Complete a shift to see your share of the platform.';

  @override
  String get platformShareDisclaimer =>
      'This is your share of completed shifts. It is not company ownership and it is not a payout.';

  @override
  String get charityCauseTitle => 'Support a cause';

  @override
  String get charityCauseHeadline => 'Choose a cause to stand with your share.';

  @override
  String get charityCauseBody =>
      'This does not change your percentage. HupWorks does not send money from your shifts. Your choice is saved for a later platform gift.';

  @override
  String get charityCauseShareLabel => 'Cause you support';

  @override
  String get charityCauseShareEmpty => 'Choose a cause';

  @override
  String get charityCauseNone => 'No cause';

  @override
  String get charityCauseNoneHint =>
      'Your share stays as a record of completed work only.';

  @override
  String get charityCauseFood => 'Food';

  @override
  String get charityCauseFoodHint => 'Meals and food support.';

  @override
  String get charityCauseEducation => 'Education';

  @override
  String get charityCauseEducationHint => 'Learning and school support.';

  @override
  String get charityCauseHealth => 'Health';

  @override
  String get charityCauseHealthHint => 'Care and health support.';

  @override
  String get charityCauseShelter => 'Shelter';

  @override
  String get charityCauseShelterHint => 'Housing and a safe place to stay.';

  @override
  String get accountBlocked =>
      'This account has been blocked. Contact support if you think this is a mistake.';

  @override
  String get siteSetup => 'Site setup';

  @override
  String get editAction => 'Edit';

  @override
  String get openAction => 'Open';

  @override
  String get undoAction => 'Undo';

  @override
  String get removeFavourite => 'Remove from saved';

  @override
  String get undoPaymentReceivedBody =>
      'This only clears the in-app record. It does not move money.';

  @override
  String get approveCancellationTitle => 'Approve this cancellation?';

  @override
  String get approveCancellationBody => 'Approving closes this contract.';

  @override
  String get withdrawCancellationTitle => 'Withdraw cancellation request?';

  @override
  String get withdrawCancellationConfirmBody => 'The contract stays active.';

  @override
  String get hoursSentForEmployerReview => 'Hours sent for employer review.';

  @override
  String get notAnAttendanceCode => 'This is not an attendance code.';

  @override
  String get confirmClockOutTitle => 'Clock out?';

  @override
  String get confirmClockOutBody =>
      'This records your clock-out and sends today\'s hours for employer review.';

  @override
  String get splashGettingReady => 'Getting things ready…';

  @override
  String get splashVersionLabel => 'Version';

  @override
  String get jobClosedNoApplications =>
      'This job is closed and is not accepting applications.';

  @override
  String get cannotApplyToOwnJob => 'You cannot apply to your own job post.';

  @override
  String get alreadySubmittedApplication =>
      'You have already submitted an application for this job.';

  @override
  String authResendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get openEmailApp => 'Open email app';

  @override
  String get addCategoryNotListed => 'Add category (not listed)';

  @override
  String get mapTurnOnLocationServices =>
      'Turn on location services to use GPS';

  @override
  String get mapLocationPermissionNeeded =>
      'Location permission is needed to use current GPS';

  @override
  String get mapLocationPermissionBlocked =>
      'Location permission is blocked. Enable it in App settings.';

  @override
  String get mapLocationPluginNotLoaded =>
      'Location plugin not loaded. Fully stop the app and run a fresh rebuild (not hot restart).';

  @override
  String mapCouldNotGetGps(String detail) {
    return 'Could not get GPS: $detail';
  }

  @override
  String get mediaPermissionDenied =>
      'Camera or photo access is blocked. Enable it in App settings.';

  @override
  String get guideSkip => 'Skip tour';

  @override
  String get guideNext => 'Next';

  @override
  String get guideDone => 'Got it';

  @override
  String get guideReplayThisScreen => 'Show tips for this screen';

  @override
  String get guideShellMenuTitle => 'Menu';

  @override
  String get guideShellMenuDesc =>
      'Profile, dashboard, saved items, settings and help are here.';

  @override
  String get guideShellTabsTitle => 'Your tabs';

  @override
  String get guideShellTabsDesc => 'Switch between the main areas of the app.';

  @override
  String get guideShellContractsTitle => 'Contracts';

  @override
  String get guideShellContractsDesc =>
      'Track accepted work and its status here.';

  @override
  String get guideShellFindJobsTitle => 'Find Jobs';

  @override
  String get guideShellFindJobsDesc => 'Search and apply to open jobs.';

  @override
  String get guideClientHomeBellTitle => 'Notifications';

  @override
  String get guideClientHomeBellDesc =>
      'Applications and messages show up here.';

  @override
  String get guideClientHomeSearchTitle => 'Search';

  @override
  String get guideClientHomeSearchDesc => 'Find freelancers by name or skill.';

  @override
  String get guideClientHomeNudgeTitle => 'Complete your profile';

  @override
  String get guideClientHomeNudgeDesc =>
      'Finish it so freelancers can trust you.';

  @override
  String get guideClientHomePostJobTitle => 'Post a job';

  @override
  String get guideClientHomePostJobDesc =>
      'Start here to hire. Takes about 4 steps.';

  @override
  String get guideSellerHomeBellTitle => 'Notifications';

  @override
  String get guideSellerHomeBellDesc => 'Job updates appear here.';

  @override
  String get guideSellerHomeBannerTitle => 'Find Jobs';

  @override
  String get guideSellerHomeBannerDesc => 'Tap to browse open jobs near you.';

  @override
  String get guideSellerHomeShortcutsTitle => 'Shortcuts';

  @override
  String get guideSellerHomeShortcutsDesc =>
      'Quick access to applications and attendance QR.';

  @override
  String get guideSellerHomeWorkTitle => 'Your work';

  @override
  String get guideSellerHomeWorkDesc =>
      'See hours, agreed amount and unpaid money.';

  @override
  String get guideReplayTitle => 'Replay guides';

  @override
  String get guideReplaySubtitle => 'Show the screen tips again';

  @override
  String get guideReplayDone =>
      'Guides will show again as you visit each screen';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get jobAlertDeleteTooltip => 'Delete alert';

  @override
  String get removeSavedTalent => 'Remove from saved talent';

  @override
  String get skillPickerChoose => 'Choose a skill';

  @override
  String get skillPickerCustomNote =>
      'This skill is saved on your profile only — not added to the global list.';

  @override
  String get skillPickerSearchHint => 'Search e.g. plumber, factory worker';

  @override
  String get skillPickerNoneLoaded => 'No preset skills loaded';

  @override
  String skillPickerNoMatch(String query) {
    return 'No match for \"$query\"';
  }

  @override
  String skillPickerAddToProfile(String query) {
    return 'Add \"$query\" to your profile';
  }

  @override
  String get skillPickerCustomSubtitle =>
      'Custom skill — not added to the global list';

  @override
  String get skillPickerTapToChoose => 'Tap to choose a skill';

  @override
  String get skillCustomBadge => 'Custom skill';

  @override
  String get skillAdd => 'Add skill';

  @override
  String get skillChange => 'Change skill';

  @override
  String get skillAddBest => 'Add a skill you\'re best at';

  @override
  String get skillAddGood => 'Add a skill you\'re good at';

  @override
  String get skillAddLearning => 'Add a skill you\'re learning';

  @override
  String get skillCatalogUnavailable =>
      'Preset skill list unavailable — you can still add custom skills.';

  @override
  String get skillTierBestTitle => 'Best at';

  @override
  String get skillTierBestSubtitle =>
      'Optional — pick from the list or add your own';

  @override
  String get skillTierGoodTitle => 'Also good at';

  @override
  String get skillTierGoodSubtitle => 'Optional — up to 2 more skills';

  @override
  String get skillTierLearningTitle => 'Still learning';

  @override
  String get skillTierLearningSubtitle =>
      'Optional — up to 3 skills, rate 1–3 stars';

  @override
  String get skillErrNameRequired => 'All skills must have a name.';

  @override
  String skillErrDuplicate(String name) {
    return 'Duplicate skill: $name';
  }

  @override
  String get skillErrStarsRange =>
      'Each skill must be rated between 1 and 5 stars.';

  @override
  String skillErrMaxFive(int max) {
    return 'At most $max skills at 5 stars.';
  }

  @override
  String skillErrMaxFour(int max) {
    return 'At most $max skills at 4 stars.';
  }

  @override
  String skillErrMaxLow(int max) {
    return 'At most $max skills at 1–3 stars.';
  }

  @override
  String get acceptAction => 'Accept';

  @override
  String get declineAction => 'Decline';

  @override
  String get hourReportsTitle => 'Hour reports';

  @override
  String get hourReportsEmployerHint =>
      'Accept or decline hours after the freelancer clocks out. Pay outside the app.';

  @override
  String get hourReportsFreelancerHint =>
      'Submitted automatically when you clock out.';

  @override
  String get hoursAcceptedSnack =>
      'Hours accepted. Pay the freelancer outside the app.';

  @override
  String hoursAcceptFailed(String error) {
    return 'Could not accept: $error';
  }

  @override
  String get hoursDeclineTitle => 'Decline hours';

  @override
  String get hoursDeclineReasonHint => 'Optional reason for the freelancer';

  @override
  String get hoursDeclinedSnack => 'Hours declined.';

  @override
  String hoursDeclineFailed(String error) {
    return 'Could not decline: $error';
  }

  @override
  String get guideChooserTitle => 'Tips for this screen';

  @override
  String get guideChooserMainTips => 'Main tips';

  @override
  String get guideInfoHint => 'Tap the (i) anytime to see these tips again';

  @override
  String get guideShellMyJobsTitle => 'My Jobs';

  @override
  String get guideShellMyJobsDesc =>
      'Your job posts and their applicants live here.';

  @override
  String get guideShellMessagesTitle => 'Messages';

  @override
  String get guideShellMessagesDesc =>
      'Chat with clients about jobs and contracts.';

  @override
  String get guideShellSellerContractsDesc =>
      'Track accepted work, delivery and payment marks.';

  @override
  String get guideClientHomeSectionExplore => 'Explore';

  @override
  String get guideClientHomeShortcutsTitle => 'Shortcuts';

  @override
  String get guideClientHomeShortcutsDesc =>
      'Jump to posting, talent, applications or contracts.';

  @override
  String get guideClientHomeHighlightsTitle => 'Highlights';

  @override
  String get guideClientHomeHighlightsDesc =>
      'Swipe the banners for quick ways to hire or post.';

  @override
  String get guideClientHomeCategoriesTitle => 'Categories';

  @override
  String get guideClientHomeCategoriesDesc =>
      'Tap a category to see what it covers.';

  @override
  String get guideClientHomeRecentJobsTitle => 'Your recent jobs';

  @override
  String get guideClientHomeRecentJobsDesc =>
      'Your latest posts and their status. Tap one to review applicants.';

  @override
  String get guideClientHomeTopFreelancersTitle => 'Top freelancers';

  @override
  String get guideClientHomeTopFreelancersDesc =>
      'Swipe to browse. Tap a card to view a profile.';

  @override
  String get guideSellerHomeSectionWork => 'Your work numbers';

  @override
  String get guideSellerHomeSectionAttention =>
      'Needs attention and Applications';

  @override
  String get guideSellerHomePaidOutsideTitle => 'Paid outside the app';

  @override
  String get guideSellerHomePaidOutsideDesc =>
      'HupWorks tracks work and amounts only. Payment happens outside the app, so mark paid here as your own record.';

  @override
  String get guideSellerHomeHoursAmountTitle => 'Hours and agreed amount';

  @override
  String get guideSellerHomeHoursAmountDesc =>
      'Tap hours to open Attendance, or the amount to open Contracts.';

  @override
  String get guideSellerHomePaidUnpaidTitle => 'Paid and unpaid';

  @override
  String get guideSellerHomePaidUnpaidDesc =>
      'Marked paid is what you recorded. Still unpaid is agreed work not yet marked paid.';

  @override
  String get guideSellerHomeJobsDoneTitle => 'Jobs done and active';

  @override
  String get guideSellerHomeJobsDoneDesc =>
      'How many jobs you finished and how many are running now.';

  @override
  String get guideSellerHomeAttentionTitle => 'Needs attention';

  @override
  String get guideSellerHomeAttentionDesc =>
      'Delivered work waiting for approval and on-site jobs to clock in. Tap a row to go there.';

  @override
  String get guideSellerHomeApplicationsTitle => 'Your applications';

  @override
  String get guideSellerHomeApplicationsDesc =>
      'See every job you applied to. View all opens the full list.';

  @override
  String get guideSellerHomeLatestAppTitle => 'Latest application';

  @override
  String get guideSellerHomeLatestAppDesc =>
      'Status shows pending, accepted or rejected. Tap to open the list.';

  @override
  String get guideSellerHomeBrowseJobsTitle => 'Browse jobs';

  @override
  String get guideSellerHomeBrowseJobsDesc =>
      'No applications yet. Tap here to find a job to apply to.';

  @override
  String get guideCreateJobStepsTitle => 'Four short steps';

  @override
  String get guideCreateJobStepsDesc =>
      'Basics, Details, Location, Budget. You review before posting.';

  @override
  String get guideCreateJobCategoryTitle => 'Pick a category';

  @override
  String get guideCreateJobCategoryDesc =>
      'Choose the closest fit, or Other to name your own.';

  @override
  String get guideCreateJobSkillsTitle => 'Add skills';

  @override
  String get guideCreateJobSkillsDesc =>
      'Optional. Tag skills so the right freelancers find your job.';

  @override
  String get guideCreateJobContinueTitle => 'Continue';

  @override
  String get guideCreateJobContinueDesc =>
      'Moves to the next step. On the last step it posts your job.';

  @override
  String get guideCreateJobSectionDetails => 'Details';

  @override
  String get guideCreateJobSectionLocation => 'Location';

  @override
  String get guideCreateJobSectionBudget => 'Budget and review';

  @override
  String get guideCreateJobDescTitle => 'Describe the work';

  @override
  String get guideCreateJobDescDesc =>
      'Explain the tasks and any requirements.';

  @override
  String get guideCreateJobShiftTitle => 'Shift schedule';

  @override
  String get guideCreateJobShiftDesc =>
      'Optional day and clock times. Attendance is checked against this window, with one hour of grace.';

  @override
  String get guideCreateJobWorkersTitle => 'Workers needed';

  @override
  String get guideCreateJobWorkersDesc =>
      'Set how many to hire. Switch off for no cap, and you close the job yourself.';

  @override
  String get guideCreateJobWhereTitle => 'Where it happens';

  @override
  String get guideCreateJobWhereDesc =>
      'Choose On-site or Remote and add the address.';

  @override
  String get guideCreateJobPinTitle => 'Pin the site';

  @override
  String get guideCreateJobPinDesc =>
      'On-site jobs need a map pin for QR attendance. Workers must be within 200 meters.';

  @override
  String get guideCreateJobAttendanceTitle => 'Attendance tracking';

  @override
  String get guideCreateJobAttendanceDesc =>
      'Choose how workers record time on site. QR options need the map pin.';

  @override
  String get guideCreateJobPayTitle => 'Pay range';

  @override
  String get guideCreateJobPayDesc =>
      'Optional. Freelancers see it before they apply.';

  @override
  String get guideCreateJobRateTitle => 'Rate type';

  @override
  String get guideCreateJobRateDesc =>
      'Choose fixed, hourly, daily or monthly pay for this range.';

  @override
  String get guideCreateJobReviewTitle => 'Review and post';

  @override
  String get guideCreateJobReviewDesc =>
      'Check the summary, then tap Post job to publish.';

  @override
  String get guideJobGateMissingTitle => 'What is missing';

  @override
  String get guideJobGateMissingDesc =>
      'Add these details so freelancers can trust your job.';

  @override
  String get guideJobGateEditTitle => 'Edit profile';

  @override
  String get guideJobGateEditDesc =>
      'Fill in the missing items, then come back. The check runs again automatically.';

  @override
  String get guideJobDetailsCardTitle => 'Your job post';

  @override
  String get guideJobDetailsCardDesc =>
      'This is what freelancers see before applying.';

  @override
  String get guideJobDetailsApplicationsTitle => 'Applications';

  @override
  String get guideJobDetailsApplicationsDesc =>
      'Freelancers who applied appear here. Pull down to refresh.';

  @override
  String get guideJobDetailsHireTitle => 'Hire or reject';

  @override
  String get guideJobDetailsHireDesc =>
      'Hire starts a contract and notifies the freelancer. You can then add first-day instructions.';

  @override
  String get guideJobDetailsSectionApplicants => 'Applicants';

  @override
  String get guideJobDetailsSectionAttendance => 'Attendance';

  @override
  String get guideJobDetailsApplicantTitle => 'Applicant';

  @override
  String get guideJobDetailsApplicantDesc =>
      'Tap the name or photo to view their profile.';

  @override
  String get guideJobDetailsMessageTitle => 'Message';

  @override
  String get guideJobDetailsMessageDesc =>
      'Chat with this freelancer before you decide.';

  @override
  String get guideJobDetailsInstructionsTitle => 'First-day instructions';

  @override
  String get guideJobDetailsInstructionsDesc =>
      'Share site details with your hire. Edit and publish again any time; they are notified.';

  @override
  String get guideJobDetailsAttendanceTitle => 'Attendance';

  @override
  String get guideJobDetailsAttendanceDesc =>
      'On-site jobs track when workers arrive and leave. Choose the method below.';

  @override
  String get guideJobDetailsMethodTitle => 'Check-in method';

  @override
  String get guideJobDetailsMethodDesc =>
      'QR, self-report or off. QR needs a map pin so workers can only clock in nearby.';

  @override
  String get guideJobDetailsQrTitle => 'Attendance QR';

  @override
  String get guideJobDetailsQrDesc =>
      'Open the QR code to print and post at the site.';

  @override
  String get guideJobDetailsPinTitle => 'Set the site pin';

  @override
  String get guideJobDetailsPinDesc =>
      'Required for QR. Workers can only clock in within 200 meters.';

  @override
  String get guideJobDetailsTodayTitle => 'Today\'s attendance';

  @override
  String get guideJobDetailsTodayDesc => 'See who clocked in or out today.';

  @override
  String get guideFindJobsAlertsTitle => 'Job alerts';

  @override
  String get guideFindJobsAlertsDesc =>
      'Save a search to hear about new matching jobs. Manage your alerts here.';

  @override
  String get guideFindJobsSearchTitle => 'Search jobs';

  @override
  String get guideFindJobsSearchDesc => 'Type a job title to narrow the list.';

  @override
  String get guideFindJobsFilterTitle => 'Filters';

  @override
  String get guideFindJobsFilterDesc =>
      'Narrow by distance, skills and categories. A dot shows when filters are on. Save a search as an alert inside.';

  @override
  String get guideFindJobsCardTitle => 'Open a job';

  @override
  String get guideFindJobsCardDesc =>
      'Tap a card to read the details and apply.';

  @override
  String get guideFindJobsSectionCard => 'Reading a job card';

  @override
  String get guideFindJobsSaveTitle => 'Save for later';

  @override
  String get guideFindJobsSaveDesc =>
      'Tap the bookmark to keep a job and find it again later.';

  @override
  String get guideFindJobsTagsTitle => 'Job tags';

  @override
  String get guideFindJobsTagsDesc =>
      'The category and the job type, for example shift or part-time.';

  @override
  String get guideFindJobsBudgetTitle => 'Budget';

  @override
  String get guideFindJobsBudgetDesc =>
      'What the client plans to pay. You can still quote your own price.';

  @override
  String get guideFindJobsSectionFilters => 'Filters and alerts';

  @override
  String get guideFindJobsChipsTitle => 'Active filters';

  @override
  String get guideFindJobsChipsDesc =>
      'Tap a chip to remove it, or tap Clear all.';

  @override
  String get guideFindJobsCountTitle => 'Results';

  @override
  String get guideFindJobsCountDesc => 'How many jobs are listed right now.';

  @override
  String get guideSellerJobClientTitle => 'The client';

  @override
  String get guideSellerJobClientDesc =>
      'See who posted the job. Tap to view their profile.';

  @override
  String get guideSellerJobSaveTitle => 'Save for later';

  @override
  String get guideSellerJobSaveDesc =>
      'Tap the bookmark to keep this job and find it again later.';

  @override
  String get guideSellerJobReadTitle => 'Read the job';

  @override
  String get guideSellerJobReadDesc =>
      'The title and description say what the work is. Check the facts below before you apply.';

  @override
  String get guideSellerJobApplyTitle => 'Apply';

  @override
  String get guideSellerJobApplyDesc =>
      'Tap to send your application. You set your price and can add a short message.';

  @override
  String get guideSellerJobSectionFit => 'Is this job for me?';

  @override
  String get guideSellerJobWhereTitle => 'On-site or remote';

  @override
  String get guideSellerJobWhereDesc =>
      'On-site jobs need you at the place. Remote jobs can be done from home.';

  @override
  String get guideSellerJobBudgetTitle => 'Budget';

  @override
  String get guideSellerJobBudgetDesc =>
      'The range the client set and how it is paid: total, per hour or per day.';

  @override
  String get guideSellerJobShiftTitle => 'Shift';

  @override
  String get guideSellerJobShiftDesc => 'When the work happens.';

  @override
  String get guideSellerJobAppsTitle => 'Applications so far';

  @override
  String get guideSellerJobAppsDesc => 'How many people already applied.';

  @override
  String get guideApplyRateTitle => 'Choose your rate';

  @override
  String get guideApplyRateDesc =>
      'Apply at the client\'s rate, or set your own price.';

  @override
  String get guideApplyPostedTitle => 'Client\'s rate';

  @override
  String get guideApplyPostedDesc =>
      'This is what the client set. You apply at this rate and can still add a message.';

  @override
  String get guideApplyPriceTitle => 'Your price';

  @override
  String get guideApplyPriceDesc =>
      'Enter your price and how you quote it, such as total or per hour.';

  @override
  String get guideApplyMessageTitle => 'Message (optional)';

  @override
  String guideApplyMessageDesc(int count) {
    return 'Say why you fit. Optional, but if you write one, use at least $count characters.';
  }

  @override
  String get guideApplySendTitle => 'Send application';

  @override
  String get guideApplySendDesc =>
      'Sends your application to the client. You can withdraw it later in Applications.';

  @override
  String get guideSetupReqTitle => 'Required details';

  @override
  String get guideSetupReqDesc =>
      'Add your job title and phone number. If we still need your birth date, add it here too; it stays private.';

  @override
  String get guideSetupContinueTitle => 'Continue';

  @override
  String get guideSetupContinueDesc =>
      'Checks this page, then goes to the next one.';

  @override
  String get guideSetupLogoutTitle => 'Log out';

  @override
  String get guideSetupLogoutDesc =>
      'This signs you out. Log in again anytime to continue.';

  @override
  String get guideSetupWhereTitle => 'Where you work';

  @override
  String get guideSetupWhereDesc =>
      'Add your city so you can find nearby jobs. A map pin makes distance filters work.';

  @override
  String get guideSetupSkillsTitle => 'Your skills';

  @override
  String get guideSetupSkillsDesc =>
      'Pick what you are best at. Clients and job alerts match on these skills. Optional.';

  @override
  String get guideSetupAboutTitle => 'About you';

  @override
  String get guideSetupAboutDesc => 'A short intro helps clients choose you.';

  @override
  String get guideSetupSectionSkills => 'Your skills';

  @override
  String get guideSetupBestTitle => 'Best at';

  @override
  String get guideSetupBestDesc =>
      'Your top skills, up to three. Clients see these first.';

  @override
  String get guideSetupLearningTitle => 'Still learning';

  @override
  String get guideSetupLearningDesc =>
      'Up to three skills you are building. Rate each from 1 to 3 stars.';

  @override
  String get guideSetupAddTitle => 'Add a skill';

  @override
  String get guideSetupAddDesc => 'Pick from the list or type your own.';

  @override
  String get guideSetupPhotoTitle => 'Your photo';

  @override
  String get guideSetupPhotoDesc =>
      'Tap the camera to add a clear front-facing photo. A plain background is best.';

  @override
  String get guideSetupPickTitle => 'Pick a photo';

  @override
  String get guideSetupPickDesc =>
      'Choose one from your gallery or take a new one.';

  @override
  String get guideSetupWhyTitle => 'Why we ask';

  @override
  String get guideSetupWhyDesc =>
      'Clients trust verified freelancers. An admin reviews your selfie before you are verified.';

  @override
  String get guideSetupSelfieTitle => 'Selfie with ID';

  @override
  String get guideSetupSelfieDesc =>
      'Hold your ID next to your face and take one photo.';

  @override
  String get guideSetupSaveTitle => 'Save profile';

  @override
  String get guideSetupSaveDesc =>
      'Finishes setup and opens the app. You need the selfie first.';

  @override
  String get guideQrDispCodeTitle => 'Site QR code';

  @override
  String get guideQrDispCodeDesc =>
      'Freelancers scan this code at the site to clock in or out. It only records attendance.';

  @override
  String get guideQrDispShareTitle => 'Share or print';

  @override
  String get guideQrDispShareDesc =>
      'Sends a poster image to print and put up at the site.';

  @override
  String get guideQrDispRegenTitle => 'Regenerate QR';

  @override
  String get guideQrDispRegenDesc =>
      'Makes a new code. The old printed code stops working, so print and post the new one.';

  @override
  String get guideEmpVerifScoreTitle => 'Trust score';

  @override
  String get guideEmpVerifScoreDesc =>
      'Verification is required to post jobs. Once an admin accepts your ID selfie or company docs, you can post and get a Verified badge.';

  @override
  String get guideEmpVerifHistoryTitle => 'Hiring history';

  @override
  String get guideEmpVerifHistoryDesc =>
      'This grows as you complete hires and mark them as paid.';

  @override
  String get guideEmpVerifPathTitle => 'Choose a path';

  @override
  String get guideEmpVerifPathDesc =>
      'Pick Personal ID or Company. Company also asks for business details.';

  @override
  String get guideEmpVerifUploadPersonalTitle => 'Selfie with ID';

  @override
  String get guideEmpVerifUploadPersonalDesc =>
      'Hold your ID next to your face and take a clear photo. An admin reviews it later.';

  @override
  String get guideEmpVerifUploadCompanyTitle => 'Company document';

  @override
  String get guideEmpVerifUploadCompanyDesc =>
      'Add a clear photo of a company document. An admin reviews it later.';

  @override
  String get guideEmpVerifSubmitTitle => 'Submit for review';

  @override
  String get guideEmpVerifSubmitDesc =>
      'Stays grey until you pick a photo. Updating sends it for review again.';

  @override
  String get guideOnbEditBoxesTitle => 'Instruction boxes';

  @override
  String get guideOnbEditBoxesDesc =>
      'Fill in where to go, when to arrive and who to contact.';

  @override
  String get guideOnbEditDraftTitle => 'Save draft';

  @override
  String get guideOnbEditDraftDesc =>
      'Keeps your notes here. The freelancer is not told yet.';

  @override
  String get guideOnbEditPublishTitle => 'Publish to freelancer';

  @override
  String get guideOnbEditPublishDesc =>
      'Sends these instructions to the freelancer you hired. They confirm they have read them.';

  @override
  String get guideChatRelatedTitle => 'Related work';

  @override
  String get guideChatRelatedDesc =>
      'See the jobs and contracts you share with this person.';

  @override
  String get guideChatMenuTitle => 'More options';

  @override
  String get guideChatMenuDesc => 'View profile, block or report this person.';

  @override
  String get guideChatWriteTitle => 'Write a message';

  @override
  String get guideChatWriteDesc => 'Type here and tap send.';

  @override
  String get guideChatSectionOffers => 'Offers';

  @override
  String get guideChatOfferCardTitle => 'Application price';

  @override
  String get guideChatOfferCardClientDesc =>
      'What the freelancer proposed: price, duration and message.';

  @override
  String get guideChatOfferCardSellerDesc =>
      'Your price, duration and message, as the client sees them.';

  @override
  String get guideChatOfferActionsTitle => 'Reject, counter or hire';

  @override
  String get guideChatOfferActionsDesc =>
      'Hire accepts this price. Counter offer proposes a different price. Reject declines it. Only shown while pending.';

  @override
  String get guideChatOfferStatusTitle => 'Offer status';

  @override
  String get guideChatOfferStatusDesc =>
      'Pending, accepted or rejected. The client decides.';

  @override
  String get guideAttHubScanTitle => 'Scan QR';

  @override
  String get guideAttHubScanDesc =>
      'At the job site, scan the QR the client shows to clock in.';

  @override
  String get guideAttHubJobTitle => 'Your on-site job';

  @override
  String get guideAttHubJobDesc =>
      'Clock in and out here. Hours go to the client for review.';

  @override
  String get guideAttHubContractTitle => 'Open contract';

  @override
  String get guideAttHubContractDesc =>
      'See the full contract, payment and messages.';

  @override
  String get guideAttHubSectionClocking => 'Clocking in';

  @override
  String get guideAttHubModeTitle => 'How this job works';

  @override
  String get guideAttHubModeDesc =>
      'The label shows how this job tracks time: QR scan or clock in and out.';

  @override
  String get guideAttHubActionsTitle => 'Check in';

  @override
  String get guideAttHubActionsDesc =>
      'Scan or tap here when you start. Clock out when you finish; hours are sent for review.';

  @override
  String get guideAttHubTodayTitle => 'Today';

  @override
  String get guideAttHubTodayDesc =>
      'Your clock-ins and outs for today appear here.';

  @override
  String get guideAttScanFrameTitle => 'Scan the QR';

  @override
  String get guideAttScanFrameDesc =>
      'Hold your phone steady so the QR fits on screen. It scans by itself.';

  @override
  String get guideAttScanListTitle => 'Need the list?';

  @override
  String get guideAttScanListDesc =>
      'Not at the right job? Open your on-site jobs from here.';

  @override
  String get guideAttConfirmJobTitle => 'Check the job';

  @override
  String get guideAttConfirmJobDesc =>
      'Make sure this is the right job and site before you confirm.';

  @override
  String get guideAttConfirmTypeTitle => 'In or out';

  @override
  String get guideAttConfirmTypeDesc =>
      'Pick Clock in when you start, Clock out when you finish. We pre-select the likely one.';

  @override
  String get guideAttConfirmOnceTitle => 'One scan a day';

  @override
  String get guideAttConfirmOnceDesc =>
      'This job needs one check-in scan per day. No clock-out scan.';

  @override
  String get guideAttConfirmLocationTitle => 'Location check';

  @override
  String get guideAttConfirmLocationDesc =>
      'We use your phone location to confirm you are at the site. Allow location when asked.';

  @override
  String get guideAttConfirmButtonTitle => 'Confirm';

  @override
  String get guideAttConfirmButtonDesc =>
      'Records your time. Hours go to the client for review.';

  @override
  String get guideContractsFilterTitle => 'Filter by status';

  @override
  String get guideContractsFilterDesc =>
      'Narrow the list to active, delivered or completed contracts.';

  @override
  String get guideContractsStatusTitle => 'Status';

  @override
  String get guideContractsStatusDesc =>
      'The colour and label show the contract\'s stage.';

  @override
  String get guideContractsOpenTitle => 'Open a contract';

  @override
  String get guideContractsOpenDesc =>
      'Tap to see delivery, hours and payment.';

  @override
  String get guideMyJobsFilterTitle => 'Filter jobs';

  @override
  String get guideMyJobsFilterDesc =>
      'Show Shift, Full-time or Part-time jobs only.';

  @override
  String get guideMyJobsCardTitle => 'Your job post';

  @override
  String get guideMyJobsCardDesc => 'Tap a job to review applicants and hire.';

  @override
  String get guideMyJobsPostTitle => 'Post a job';

  @override
  String get guideMyJobsPostDesc => 'Tap + to start a new job post.';

  @override
  String get guideApplicationsFilterTitle => 'Filter applications';

  @override
  String get guideApplicationsFilterDesc =>
      'Filter your applications by status: Pending, Accepted, Rejected or All.';

  @override
  String get guideApplicationsApplicantTitle => 'Applicant';

  @override
  String get guideApplicationsApplicantDesc =>
      'Tap the name for their profile or the chat icon to message them.';

  @override
  String get guideApplicationsJobTitle => 'The job';

  @override
  String get guideApplicationsJobDesc =>
      'Tap to open the job and all its applicants.';

  @override
  String get guideApplicationsHireTitle => 'Hire or reject';

  @override
  String get guideApplicationsHireDesc =>
      'Hire starts a contract right away. Reject declines the application.';

  @override
  String get guideContractDetailsMoreTitle => 'More options';

  @override
  String get guideContractDetailsMoreDesc =>
      'Message the freelancer or report a problem.';

  @override
  String get guideContractDetailsStageTitle => 'Next step';

  @override
  String get guideContractDetailsStageDesc =>
      'Check this box for what to do next, such as reviewing a delivery.';

  @override
  String get guideContractDetailsSummaryTitle => 'Contract summary';

  @override
  String get guideContractDetailsSummaryDesc =>
      'Freelancer, amount, deadline and status in one place.';

  @override
  String get guideContractDetailsActionTitle => 'Main action';

  @override
  String get guideContractDetailsActionDesc =>
      'This button changes with the stage. After delivery, tap Mark job complete to close it.';

  @override
  String get guideContractDetailsSectionMore => 'More on this contract';

  @override
  String get guideContractDetailsCancelTitle => 'Cancellation request';

  @override
  String get guideContractDetailsCancelDesc =>
      'The freelancer asked to cancel. Keep the contract or approve the request.';

  @override
  String get guideContractDetailsPaymentTitle => 'Payment record';

  @override
  String get guideContractDetailsPaymentDesc =>
      'Payments happen outside the app. Mark it as paid here as a shared record.';

  @override
  String get guideContractDetailsSiteTitle => 'Site setup';

  @override
  String get guideContractDetailsSiteDesc =>
      'First-day instructions and the attendance QR for this job.';

  @override
  String get guideContractDetailsAttendanceTitle => 'Attendance today';

  @override
  String get guideContractDetailsAttendanceDesc =>
      'See who has clocked in today.';

  @override
  String get guideContractDetailsHoursTitle => 'Hour reports';

  @override
  String get guideContractDetailsHoursDesc =>
      'Freelancers report hours here. Accept or decline each one.';

  @override
  String get guideSellerContractSummaryTitle => 'Your contract';

  @override
  String get guideSellerContractSummaryDesc =>
      'The job, the agreed amount and the current status.';

  @override
  String get guideSellerContractOnboardTitle => 'First-day instructions';

  @override
  String get guideSellerContractOnboardDesc =>
      'The client shared instructions. Read them before day one.';

  @override
  String get guideSellerContractAttendTitle => 'Attendance';

  @override
  String get guideSellerContractAttendDesc =>
      'Scan the QR or clock in and out here for on-site work.';

  @override
  String get guideSellerContractHoursTitle => 'Hour reports';

  @override
  String get guideSellerContractHoursDesc =>
      'Your hours are sent automatically when you clock out. The client accepts or declines them.';

  @override
  String get guideSellerContractDeliverTitle => 'Deliver work';

  @override
  String get guideSellerContractDeliverDesc =>
      'When the job is done, send your work here. Add proof and a short note.';

  @override
  String get guideSellerContractSectionMessages => 'Messages and changes';

  @override
  String get guideSellerContractMessageTitle => 'Message client';

  @override
  String get guideSellerContractMessageDesc =>
      'Chat with the client about this contract.';

  @override
  String get guideSellerContractReportTitle => 'Report';

  @override
  String get guideSellerContractReportDesc =>
      'Report a problem with the client or this contract.';

  @override
  String get guideSellerContractCancelTitle => 'Request cancel';

  @override
  String get guideSellerContractCancelDesc =>
      'The client must agree before the contract is cancelled. You can withdraw the request.';

  @override
  String get guideSellerContractSectionDelivery => 'Delivery and payment';

  @override
  String get guideSellerContractDeliveryTitle => 'Your delivery';

  @override
  String get guideSellerContractDeliveryDesc =>
      'What you sent to the client, with files.';

  @override
  String get guideSellerContractPaidTitle => 'Mark as paid';

  @override
  String get guideSellerContractPaidDesc =>
      'After the client pays you outside the app, mark it here. HupWorks does not move money.';

  @override
  String get guideSellerContractPendingTitle => 'Cancellation request';

  @override
  String get guideSellerContractPendingDesc =>
      'A cancel request is waiting for an answer. You can withdraw it below.';

  @override
  String get guideSellerContractsPillsTitle => 'Filter by status';

  @override
  String get guideSellerContractsPillsDesc =>
      'Tap a pill to see only active, completed or delivered contracts.';

  @override
  String get guideSellerContractsCardTitle => 'A contract';

  @override
  String get guideSellerContractsCardDesc =>
      'Each card is one job you were hired for. Tap to open it.';

  @override
  String get guideSellerContractsStatusTitle => 'Status';

  @override
  String get guideSellerContractsStatusDesc =>
      'Shows where the work stands, for example active or delivered.';

  @override
  String get guideSellerContractsTimeTitle => 'Time left';

  @override
  String get guideSellerContractsTimeDesc => 'How long you have to deliver.';

  @override
  String get guideSellerAppsSearchTitle => 'Search';

  @override
  String get guideSellerAppsSearchDesc => 'Find an application by job title.';

  @override
  String get guideSellerAppsTabsTitle => 'Filter by status';

  @override
  String get guideSellerAppsTabsDesc =>
      'Pending means waiting for the client. Accepted means you were hired.';

  @override
  String get guideSellerAppsCardTitle => 'An application';

  @override
  String get guideSellerAppsCardDesc =>
      'Each card is a job you applied to, with your price and status.';

  @override
  String get guideSellerAppsWithdrawTitle => 'Withdraw';

  @override
  String get guideSellerAppsWithdrawDesc =>
      'Changed your mind? Withdraw a pending application before the client decides.';

  @override
  String get guideSellerAppsMessageTitle => 'Message client';

  @override
  String get guideSellerAppsMessageDesc =>
      'Chat with the client about this job.';

  @override
  String get guideSellerAppsAttendanceTitle => 'Open attendance';

  @override
  String get guideSellerAppsAttendanceDesc =>
      'For on-site jobs, open attendance to scan the QR and clock in.';

  @override
  String get guideSellerAppsInstructionsTitle => 'First-day instructions';

  @override
  String get guideSellerAppsInstructionsDesc =>
      'The client sent instructions. Tap to read them before day one.';

  @override
  String get guideDeliverAttachTitle => 'Add proof';

  @override
  String get guideDeliverAttachDesc =>
      'Attach photos or a file as proof of your work. Optional, up to 1 GB.';

  @override
  String get guideDeliverMessageTitle => 'Describe your work';

  @override
  String get guideDeliverMessageDesc =>
      'Tell the client what you did. Optional: if you leave it empty, we send “Work finished.”';

  @override
  String get guideDeliverSendTitle => 'Send';

  @override
  String get guideDeliverSendDesc =>
      'Sends your delivery to the client, who then reviews it.';

  @override
  String get guideJobAlertsRuleTitle => 'Your alerts';

  @override
  String get guideJobAlertsRuleDesc =>
      'Each alert is a saved search. Tap one to edit it.';

  @override
  String get guideJobAlertsSwitchTitle => 'Turn on or off';

  @override
  String get guideJobAlertsSwitchDesc =>
      'Switch an alert off to pause notifications without deleting it.';

  @override
  String get guideJobAlertsNewTitle => 'New alert';

  @override
  String get guideJobAlertsNewDesc =>
      'Create another alert for different skills or places.';

  @override
  String get guideHireReaderHintTitle => 'On-site check-in';

  @override
  String get guideHireReaderHintDesc =>
      'When you arrive, use Scan attendance QR on your contract.';

  @override
  String get guideHireReaderCardTitle => 'Read the details';

  @override
  String get guideHireReaderCardDesc =>
      'Each card is one topic the client wrote for your first day.';

  @override
  String get guideHireReaderReadTitle => 'Confirm you read it';

  @override
  String get guideHireReaderReadDesc =>
      'Tap when done. This records that you read the instructions.';

  @override
  String get guideIdentityScoreTitle => 'Trust score';

  @override
  String get guideIdentityScoreDesc =>
      'Your profile photo and your ID selfie each add points once an admin accepts them.';

  @override
  String get guideIdentityStatusTitle => 'Review status';

  @override
  String get guideIdentityStatusDesc =>
      'Pending means waiting for an admin. If it was rejected, the reason is shown here.';

  @override
  String get guideIdentitySelfieTitle => 'Selfie with ID';

  @override
  String get guideIdentitySelfieDesc =>
      'Hold your ID next to your face and take a clear photo. Tap to add or change it.';

  @override
  String get guideIdentitySubmitTitle => 'Submit for review';

  @override
  String get guideIdentitySubmitDesc =>
      'Turns on after you add a photo. An admin checks it, which can take a while.';

  @override
  String get guideSellerAppsSectionHired => 'After you are hired';

  @override
  String get guideNothingToShow => 'Nothing to explain here yet';

  @override
  String get clientStatRating => 'Rating';

  @override
  String get onboardingSectionWhere => 'Where to go';

  @override
  String get onboardingSectionWhen => 'When to arrive';

  @override
  String get onboardingSectionWho => 'Who to contact';

  @override
  String get onboardingSectionAccess => 'Building access';

  @override
  String get onboardingSectionRules => 'Site rules';

  @override
  String get onboardingSectionEmergency => 'Emergency';

  @override
  String get onboardingSectionGeneric => 'Section';

  @override
  String get clientTapToViewProfile => 'Tap to view full client profile';

  @override
  String get inviteCopyCodeLabel => 'Copy invite code';

  @override
  String get jobNoDescription => 'No description';

  @override
  String get contractAgreedInChat => 'Agreed in chat';

  @override
  String get contractPerJobAgreement => 'Per job agreement';

  @override
  String get contractUnlimitedRevisions => 'Unlimited revisions';

  @override
  String contractDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String contractDurationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String contractRevisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisions',
      one: '1 revision',
    );
    return '$_temp0';
  }

  @override
  String get authErrorServer =>
      'Something went wrong on our side while creating your account. Please try again in a few minutes.';

  @override
  String get authErrorRateLimit =>
      'Too many emails were requested. Please wait a few minutes and try again.';

  @override
  String get authErrorEmailSend =>
      'We could not send the confirmation email. Please check the address and try again later.';

  @override
  String get authErrorAlreadyRegistered =>
      'An account with this email already exists. Try logging in instead.';

  @override
  String get authErrorWeakPassword =>
      'This password is too weak. Choose a longer, less common password.';

  @override
  String get authErrorInvalidEmail => 'Please enter a valid email address.';

  @override
  String get authErrorNetwork =>
      'No internet connection. Check your network and try again.';

  @override
  String get authErrorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Please confirm your email first. Check your inbox for the link.';

  @override
  String get authErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get authErrorSamePassword =>
      'The new password must be different from your current one.';

  @override
  String get authErrorLinkExpired =>
      'This link or code has expired. Please request a new one.';

  @override
  String get authErrorSignupDisabled =>
      'Sign-ups are currently unavailable. Please try again later.';

  @override
  String get authErrorUserBanned =>
      'This account has been blocked. Contact support if you think this is a mistake.';

  @override
  String get authPasswordStrengthWeak => 'Strength: Weak';

  @override
  String get authPasswordStrengthMedium => 'Strength: Medium';

  @override
  String get authPasswordStrengthStrong => 'Strength: Strong';

  @override
  String get authPasswordStrengthHint =>
      'Tip: use 8+ characters with a number and a symbol.';

  @override
  String recentJobPostedOn(String date) {
    return 'Posted $date';
  }

  @override
  String get notificationDeleteAction => 'Delete';

  @override
  String get notificationDeleteConfirmTitle => 'Delete this notification?';

  @override
  String get notificationDeleteConfirmBody => 'This cannot be undone.';

  @override
  String get notificationDeleted => 'Notification deleted';

  @override
  String get deleteAllNotifications => 'Delete all';

  @override
  String get deleteAllNotificationsTitle => 'Delete all notifications?';

  @override
  String get deleteAllNotificationsBody =>
      'Are you sure you want to delete all notifications? This cannot be undone.';

  @override
  String get allNotificationsDeleted => 'All notifications deleted';

  @override
  String get attendanceStatusCheckedInShift => 'Checked in this shift';

  @override
  String get attendanceStatusNotCheckedIn => 'Not checked in yet';

  @override
  String get attendanceStatusClockedIn => 'Clocked in';

  @override
  String get attendanceStatusClockedOut => 'Clocked out';

  @override
  String get attendanceStatusNotClockedIn => 'Not clocked in';

  @override
  String drawerRatingReviews(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$rating · $_temp0';
  }

  @override
  String get notificationNewMessage => 'You have a new message.';

  @override
  String notificationNewMessageAbout(String context) {
    return 'You have a new message about \"$context\".';
  }

  @override
  String get notificationSentAttachment => 'Sent an attachment';

  @override
  String get budgetLongPerHour => 'per hour';

  @override
  String get budgetLongPerDay => 'per day';

  @override
  String get budgetLongPerMonth => 'per month';

  @override
  String get budgetLongFixedProject => '(fixed project)';

  @override
  String get budgetLongFixedTotal => '(fixed total)';

  @override
  String get skillsTierTop => 'Top skills (5★)';

  @override
  String get skillsTierFour => '4★ skills';

  @override
  String get skillsTierLow => '1–3★ skills';

  @override
  String get authTermsOpenFailed =>
      'Could not open the Terms of Service. Please try again later.';

  @override
  String get employerVerifyRequiredTitle =>
      'Verify your employer account to post jobs';

  @override
  String get employerVerifyRequiredBody =>
      'Employer verification is required (verplicht). You can post jobs once an admin has approved your personal ID or company documents.';

  @override
  String get employerVerifyRejectedBody =>
      'Your last verification was rejected. Submit it again to post jobs. Employer verification is required (verplicht).';

  @override
  String get employerVerifyPendingTitle => 'Verification under review';

  @override
  String get employerVerifyPendingBody =>
      'Your employer verification is under review. You can post jobs as soon as an admin approves it.';

  @override
  String get employerVerifyStartButton => 'Verify now';

  @override
  String get employerVerifyViewStatusButton => 'View verification status';

  @override
  String get employerVerifyRequiredPostError =>
      'Posting is blocked until your employer verification is approved.';

  @override
  String get employerVerifyCheckFailedTitle =>
      'Couldn\'t check your verification';

  @override
  String get employerVerifyCheckFailedBody =>
      'We couldn\'t check your employer verification. Check your connection and try again.';

  @override
  String get pdTitle => 'A few details before you start';

  @override
  String get pdLead =>
      'We need your date of birth to check that you are 16 or older. It stays private and is never shown to other users.';

  @override
  String get pdDobLabel => 'Date of birth';

  @override
  String get pdDobDay => 'Day';

  @override
  String get pdDobMonth => 'Month';

  @override
  String get pdDobYear => 'Year';

  @override
  String get pdDobErrorEmpty => 'Enter your date of birth.';

  @override
  String get pdDobErrorInvalid =>
      'That date doesn\'t exist. Check the day, month and year.';

  @override
  String get pdDobErrorFuture => 'Date of birth can\'t be in the future.';

  @override
  String get pdDobErrorUnder16 =>
      'You must be 16 or older to sign up for HupWorks.';

  @override
  String get pdConsentIntro => 'I agree to the ';

  @override
  String get pdConsentPrivacy => 'Privacy Policy';

  @override
  String get pdConsentAnd => ' and the ';

  @override
  String get pdConsentTerms => 'Terms';

  @override
  String get pdConsentOutro =>
      '. I understand that HupWorks stores my date of birth, name and address privately and only uses them for age checks, contracts and invoices.';

  @override
  String get pdConsentRequired => 'Tick the box to continue.';

  @override
  String get pdSaveError =>
      'Couldn\'t save. Check your connection and try again.';

  @override
  String get pdTryAgain => 'Try again';

  @override
  String get pdInvalidValue =>
      'One of the details isn\'t accepted. Check them and try again.';

  @override
  String get pdLinkOpenFailed =>
      'Could not open the link. Please try again later.';

  @override
  String get pdSaved => 'Personal details saved';

  @override
  String get pdSectionTitle => 'Personal details (private)';

  @override
  String get pdSectionCallout =>
      'Only you can see these details. They never appear on your public profile.';

  @override
  String get pdLegalName => 'Legal name';

  @override
  String get pdLegalNameHint => 'As on your ID. This is not your public name.';

  @override
  String get pdStreet => 'Street and house number';

  @override
  String get pdPostal => 'Postal code';

  @override
  String get pdErrLegalName =>
      'Enter your legal name, or leave the field empty.';

  @override
  String get pdErrStreet =>
      'Enter your street and house number, or leave the field empty.';

  @override
  String get pdErrPostal => 'Use the format 1234 AB.';

  @override
  String get pdNotAddedYet =>
      'Not added yet. Legal name and address are optional. We do ask for your date of birth.';

  @override
  String get pdConsentRowTitle => 'Consent';

  @override
  String pdConsentRowValue(String version, String date) {
    return 'Version $version, accepted on $date';
  }

  @override
  String get pdTrustTitle => 'Personal details';

  @override
  String get pdTrustMissing =>
      'Complete your personal details. They stay private.';

  @override
  String get pdTrustDone => 'Added. Only you can see them.';

  @override
  String get pdTrustAdd => 'Add personal details';

  @override
  String pdConsentVersionCaption(String version) {
    return 'Consent text version: $version';
  }

  @override
  String get pdSignupDobHelper =>
      'You must be 16 or older. We keep this private.';

  @override
  String get pdLoadError =>
      'Couldn\'t load your details. Check your connection and try again.';

  @override
  String get pdPublicSavedPrivateFailed =>
      'Your profile was saved, but your private details were not. Check them and try again.';

  @override
  String get invDetailsTitle => 'Invoice details';

  @override
  String get invDetailsSettingsSubtitle =>
      'Your name, address, tax and bank details for invoices';

  @override
  String get invDetailsMissingChip => 'Missing';

  @override
  String get invDetailsCompleteChip => 'Complete';

  @override
  String get invPrivacyNote =>
      'Your IBAN is private. It is only shown on invoices you send, to that employer.';

  @override
  String get invAddressPrivacyNote =>
      'Your address will appear on your invoices. Use a business address if you prefer.';

  @override
  String get invAccountantNote =>
      'Check your tax details with your accountant. HupWorks is a tool, not tax advice.';

  @override
  String get invChangesNewOnly => 'Changes apply to new invoices only.';

  @override
  String get invCountry => 'Country';

  @override
  String get invCountryNl => 'Netherlands';

  @override
  String get invCountryOther => 'Other country';

  @override
  String get invFieldCountryCode => 'Country code (2 letters, for example BE)';

  @override
  String get invFieldLegalName => 'Full name or business name';

  @override
  String get invFieldStreet => 'Street and number';

  @override
  String get invFieldPostal => 'Postcode';

  @override
  String get invFieldCity => 'City';

  @override
  String get invFieldKvk => 'KvK number';

  @override
  String get invKvkHelper => '8 digits on your KvK extract';

  @override
  String get invFieldVatId => 'BTW id';

  @override
  String get invVatIdHelper => 'Example NL123456789B01. This is not your BSN.';

  @override
  String get invFieldIban => 'IBAN';

  @override
  String get invIbanHelper => 'Employers pay you directly to this account.';

  @override
  String get invFieldBic => 'BIC (optional)';

  @override
  String get invVatSectionTitle => 'VAT';

  @override
  String get invRegimeStandard => 'Charge VAT (21% or 9%)';

  @override
  String get invRegimeStandardHelper =>
      'You pick 21% or 9% on each invoice line.';

  @override
  String get invRegimeKor => 'No VAT, KOR small business scheme';

  @override
  String get invRegimeKorHelper =>
      'The invoice will say VAT is not charged under the KOR.';

  @override
  String get invPaymentTerm => 'Payment term';

  @override
  String get invFieldOtherTaxId => 'Tax ID or company number (optional)';

  @override
  String get invFieldOtherTaxLabel => 'Tax name (for example VAT or GST)';

  @override
  String get invFieldOtherTaxRate => 'Tax rate in %';

  @override
  String get invOtherTaxRateHelper => 'Enter 0 if you do not charge tax.';

  @override
  String get invOtherCountryInfo =>
      'Invoices are in euros for now. Only an IBAN is supported for bank details.';

  @override
  String get invErrRequired => 'Required';

  @override
  String get invErrKvk => 'Enter 8 digits';

  @override
  String get invErrVatId => 'Format: NL123456789B01';

  @override
  String get invErrIban => 'Check the IBAN';

  @override
  String get invErrBic => 'Check the BIC';

  @override
  String get invErrCountry => 'Enter 2 letters, for example BE';

  @override
  String get invErrRate => 'Enter a number from 0 to 100';

  @override
  String get invErrLabelLong => 'Use at most 30 characters';

  @override
  String get invErrTooLong => 'Too long';

  @override
  String get invSave => 'Save';

  @override
  String get invSavedSnack => 'Invoice details saved';

  @override
  String get invFixErrors => 'Check the fields marked in red.';

  @override
  String get invDiscardTitle => 'Discard changes?';

  @override
  String get invDiscardBody =>
      'Your changes to the invoice details have not been saved.';

  @override
  String get invDiscard => 'Discard';

  @override
  String get invKeepEditing => 'Keep editing';

  @override
  String get invLoadError =>
      'Couldn\'t load your invoice details. Check your connection and try again.';

  @override
  String get invTryAgain => 'Try again';

  @override
  String get invPaymentNotice =>
      'HupWorks does not process payments. The employer pays the freelancer directly, for example to the IBAN on the invoice.';

  @override
  String get invPaymentNoticeShort =>
      'Pay the freelancer directly. Not via HupWorks.';

  @override
  String get invPaymentNoticeEmployer =>
      'You pay outside the app. HupWorks never takes or holds money.';

  @override
  String get invGateTitle => 'Add your invoice details first';

  @override
  String get invGateBodyNl =>
      'We need your name, address, KvK, BTW id and IBAN to put on the invoice.';

  @override
  String get invGateBodyOther =>
      'We need your name, address and bank details to put on the invoice.';

  @override
  String get invGateAdd => 'Add details';

  @override
  String get invGateNotNow => 'Not now';

  @override
  String get invErrGeneric => 'Something went wrong. Please try again.';

  @override
  String get invErrOffline =>
      'No connection. Check your internet and try again.';

  @override
  String get invErrPermission => 'You don\'t have access to this.';

  @override
  String get invErrNotFound => 'This invoice could not be found.';

  @override
  String get invErrOrderNotInvoiceable =>
      'Invoices can only be made for active or finished contracts.';

  @override
  String get invErrTooManyDrafts =>
      'You have too many drafts. Delete some first.';

  @override
  String get invErrHoursNotInvoiceable =>
      'Some hours can\'t be invoiced. Only accepted hours can.';

  @override
  String get invErrHoursAlready => 'Some hours are already on another invoice.';

  @override
  String get invErrWrongStatus =>
      'This invoice can\'t be changed any more. Refresh and try again.';

  @override
  String get invErrInvalidContent => 'Check the invoice details and lines.';

  @override
  String get invErrTooManyLines => 'An invoice can have at most 50 lines.';

  @override
  String get invErrContactBlocked =>
      'You can\'t send an invoice to this person.';

  @override
  String get invErrDetailsMissing => 'Add your invoice details first.';

  @override
  String get invErrIncomplete =>
      'Some details are missing. Check your invoice details and the customer details.';

  @override
  String get invErrTotalNotPositive => 'The total must be more than zero.';

  @override
  String get invErrTotalTooLarge => 'The total is too large.';

  @override
  String get invErrPaidOnFuture => 'The payment date can\'t be in the future.';

  @override
  String get invErrPaidOnBeforeIssue =>
      'The payment date can\'t be before the invoice date.';

  @override
  String get invErrNoticeAlready =>
      'You already told the freelancer that you paid.';

  @override
  String get invErrReasonRequired => 'Enter a reason.';

  @override
  String get invErrOrderHasInvoices =>
      'Payment for this contract is tracked on its invoices.';

  @override
  String get invErrDetailsRejected =>
      'One of the details isn\'t accepted. Check them and try again.';

  @override
  String get invErrRegimeCountry =>
      'The Dutch VAT options need the country Netherlands.';

  @override
  String invDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get invListTitle => 'Invoices';

  @override
  String get invListSubtitle => 'Your drafts and sent invoices';

  @override
  String get invFilterAll => 'All';

  @override
  String get invStatusDraft => 'Draft';

  @override
  String get invStatusSent => 'Sent';

  @override
  String get invStatusPaid => 'Paid';

  @override
  String get invStatusCancelled => 'Cancelled';

  @override
  String get invStatusCreditNote => 'Credit note';

  @override
  String get invStatusOverdue => 'Overdue';

  @override
  String get invSubAwaiting => 'Awaiting payment';

  @override
  String get invSubCredited => 'Credited';

  @override
  String get invEmptyTitle => 'No invoices yet';

  @override
  String get invEmptyBody =>
      'Create an invoice from a contract with accepted hours.';

  @override
  String get invListLoadError => 'Could not load invoices.';

  @override
  String invRowDue(String date) {
    return 'Due $date';
  }

  @override
  String get invNoCustomerName => 'No customer name yet';

  @override
  String get invSecTitle => 'Invoices';

  @override
  String invSecHoursSummary(String hours) {
    return '$hours accepted, not yet invoiced';
  }

  @override
  String get invSecNoHours =>
      'No accepted hours to invoice yet. You can still add your own lines.';

  @override
  String get invSecAllInvoiced => 'All accepted hours are on an invoice.';

  @override
  String get invCreateInvoice => 'Create invoice';

  @override
  String get invCreateOwnLines => 'Create invoice with my own lines';

  @override
  String get invSeeAll => 'See all invoices';

  @override
  String invHoursAbbrev(String qty) {
    return '$qty h';
  }

  @override
  String get invPickerTitle => 'Choose hours';

  @override
  String get invPickerIntro =>
      'Pick the accepted hours to put on this invoice. Hours that are already on another invoice are not shown.';

  @override
  String get invPickerNone =>
      'No accepted hours to invoice. You can start with your own lines.';

  @override
  String get invPickerSelectAll => 'Select all';

  @override
  String get invPickerClear => 'Clear selection';

  @override
  String invPickerSelected(int count) {
    return '$count selected';
  }

  @override
  String invPickerPerHour(String price) {
    return '$price per hour';
  }

  @override
  String get invPickerNoRate => 'No hourly rate, you enter the price';

  @override
  String get invPickerCreate => 'Create draft';

  @override
  String get invEditorTitle => 'Invoice draft';

  @override
  String get invDeleteDraft => 'Delete draft';

  @override
  String get invDeleteTitle => 'Delete this draft?';

  @override
  String get invDeleteBody =>
      'The hours on it can be invoiced again. A draft has no invoice number, so nothing is lost.';

  @override
  String get invDelete => 'Delete';

  @override
  String get invCancel => 'Cancel';

  @override
  String get invDraftDeletedSnack => 'Draft deleted';

  @override
  String get invNumberLater => 'The number is assigned when you send.';

  @override
  String get invSecBillTo => 'Bill to';

  @override
  String get invBillToHint =>
      'You type these details yourself. HupWorks does not share the employer\'s private details with you.';

  @override
  String get invBillToName => 'Customer name';

  @override
  String get invBillToLine2 => 'Address line 2';

  @override
  String get invBillToCountry => 'Country (2 letters)';

  @override
  String get invBillToVatId => 'Customer BTW id';

  @override
  String get invSecLines => 'Lines';

  @override
  String get invLinesEmpty => 'No lines yet. Add a line to continue.';

  @override
  String get invAddLine => 'Add line';

  @override
  String get invRemoveLine => 'Remove line';

  @override
  String invLineNumber(int n) {
    return 'Line $n';
  }

  @override
  String get invLineFromHours => 'From accepted hours';

  @override
  String invLineHoursQty(String qty) {
    return 'Hours: $qty';
  }

  @override
  String get invLineDescription => 'Description';

  @override
  String get invLineDescriptionOpt => 'Description (optional)';

  @override
  String get invLineQty => 'Quantity';

  @override
  String get invLineUnit => 'Unit';

  @override
  String get invUnitHour => 'Hour';

  @override
  String get invUnitDay => 'Day';

  @override
  String get invUnitPiece => 'Piece';

  @override
  String get invUnitFixed => 'Fixed amount';

  @override
  String get invLinePrice => 'Price excl. VAT';

  @override
  String get invLineVat => 'VAT';

  @override
  String get invVat21 => '21% VAT';

  @override
  String get invVat9 => '9% VAT';

  @override
  String get invVat0 => '0% VAT';

  @override
  String get invVatKor => 'No VAT (KOR)';

  @override
  String get invVatOther => 'Your tax rate';

  @override
  String get invErrNumber => 'Enter a valid number';

  @override
  String get invErrQty => 'Enter an amount above 0, up to 2 decimals';

  @override
  String get invErrPrice =>
      'Enter an amount like 12.50. Don\'t use thousands separators.';

  @override
  String get invSecExtra => 'Reference and note';

  @override
  String get invReference => 'Your reference';

  @override
  String get invNotes => 'Note on the invoice';

  @override
  String get invTotalsTitle => 'Totals (last saved)';

  @override
  String get invSubtotal => 'Subtotal excl. VAT';

  @override
  String invVatRow(String rate) {
    return 'VAT $rate%';
  }

  @override
  String get invTotal => 'Total';

  @override
  String get invTotalInclVat => 'Total incl. VAT';

  @override
  String get invKorNoVat => 'No VAT charged (KOR)';

  @override
  String get invTotalsFromServer => 'Calculated by HupWorks when you save.';

  @override
  String get invTotalsUnsavedNote =>
      'You have unsaved changes. These totals are from your last save.';

  @override
  String get invTotalsStale =>
      'Could not refresh the totals. Reopen the draft to see them.';

  @override
  String invEstimate(String amount) {
    return 'Estimate before saving, not final: $amount excl. VAT';
  }

  @override
  String invPayTo(String iban) {
    return 'Employer pays to: $iban';
  }

  @override
  String get invEditDetailsLink => 'Edit invoice details';

  @override
  String get invBlockersTitle => 'Before you can send';

  @override
  String get invBlkNoLines => 'Add at least one line';

  @override
  String get invBlkName => 'Enter the customer name';

  @override
  String get invBlkAddress => 'Enter the customer\'s street and number';

  @override
  String get invBlkPostal => 'Enter the customer\'s postcode';

  @override
  String get invBlkCity => 'Enter the customer\'s city';

  @override
  String get invBlkCountry => 'Enter the customer\'s country code';

  @override
  String get invBlkLines => 'Fix the lines marked in red';

  @override
  String get invBlkDetails => 'Complete your invoice details';

  @override
  String get invSaveDraft => 'Save draft';

  @override
  String get invDraftSaved => 'Draft saved';

  @override
  String get invUnsaved => 'Unsaved changes';

  @override
  String get invPreview => 'Preview';

  @override
  String get invEditorDiscardBody =>
      'Your changes to this draft have not been saved.';

  @override
  String get invDraftLoadError =>
      'Couldn\'t load this invoice. Check your connection and try again.';

  @override
  String get invPreviewTitle => 'Invoice preview';

  @override
  String get invPreviewChip => 'Preview, number assigned on send';

  @override
  String get invPreviewBack => 'Back to edit';

  @override
  String get invNumberLabel => 'Invoice number';

  @override
  String get invIssueDate => 'Invoice date';

  @override
  String get invDueDate => 'Due date';

  @override
  String invDueAfterSend(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days after sending',
      one: '1 day after sending',
    );
    return '$_temp0';
  }

  @override
  String get invFromLabel => 'From';

  @override
  String get invToLabel => 'To';

  @override
  String invKvkLine(String value) {
    return 'KvK: $value';
  }

  @override
  String invVatIdLine(String value) {
    return 'BTW id: $value';
  }

  @override
  String invIbanLine(String value) {
    return 'IBAN: $value';
  }

  @override
  String invLineCalc(String qty, String unit, String price) {
    return '$qty $unit × $price';
  }

  @override
  String invReferenceLine(String value) {
    return 'Your reference: $value';
  }

  @override
  String get invPreviewNeedsSave => 'Saving your draft first...';

  @override
  String get invSendInvoiceHook => 'Send invoice';

  @override
  String get invOptional => 'Optional';

  @override
  String get invBack => 'Back';

  @override
  String invHourLineDesc(String date) {
    return 'Hours $date';
  }

  @override
  String invVatSchemeRow(String scheme) {
    return 'VAT scheme: $scheme';
  }

  @override
  String get invRegimeOtherShort => 'Other country, your own tax rate';

  @override
  String get invVatLocked => 'Set by your VAT scheme';

  @override
  String get invNumberWhenSent => 'Number assigned when sent';

  @override
  String invOverdueSince(String date) {
    return 'Overdue since $date';
  }

  @override
  String get invDetailTitle => 'Invoice';

  @override
  String get invDetailTitleCredit => 'Credit note';

  @override
  String get invSharePdf => 'Share PDF';

  @override
  String get invPdfFailed => 'Could not create the PDF. Try again.';

  @override
  String get invMarkPaid => 'Mark as paid';

  @override
  String get invMarkPaidTitle => 'Mark as paid?';

  @override
  String get invMarkPaidBody =>
      'Only mark this invoice as paid when the money has reached your account outside the app. HupWorks does not process payments. You can undo this.';

  @override
  String invPaidOnLabel(String date) {
    return 'Paid on $date';
  }

  @override
  String get invPaidOnChange => 'Change date';

  @override
  String get invMarkPaidConfirm => 'Mark as paid';

  @override
  String get invMarkedPaidSnack => 'Marked as paid';

  @override
  String get invUndoPaid => 'Undo paid';

  @override
  String get invUndoPaidTitle => 'Undo paid?';

  @override
  String get invUndoPaidBody =>
      'The invoice goes back to Sent. The employer is not notified.';

  @override
  String get invUndoPaidSnack => 'Back to sent';

  @override
  String get invCancelInvoice => 'Cancel invoice (credit note)';

  @override
  String get invCancelInvTitle => 'Cancel this invoice?';

  @override
  String get invCancelInvBody =>
      'A credit note cancels the whole invoice. It gets its own number and is sent to the employer. To change an invoice, credit it and create a new one.';

  @override
  String get invCancelReasonLabel => 'Reason';

  @override
  String get invCancelReasonHelper => 'Required. Shown on the credit note.';

  @override
  String get invCancelInvConfirm => 'Cancel invoice';

  @override
  String invCreditNoteSnack(String number) {
    return 'Credit note $number created';
  }

  @override
  String get invRefundOutside => 'Refund is arranged outside the app.';

  @override
  String invCreditedBy(String number) {
    return 'Credited by credit note $number';
  }

  @override
  String invCreditFor(String number) {
    return 'Credit note for invoice $number';
  }

  @override
  String get invOpenCreditNote => 'View credit note';

  @override
  String invOpenOriginal(String number) {
    return 'View invoice $number';
  }

  @override
  String invReasonLine(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get invHistoryTitle => 'History';

  @override
  String invTlSent(String date) {
    return 'Sent on $date';
  }

  @override
  String invTlNotice(String date) {
    return 'Employer says they paid ($date)';
  }

  @override
  String invTlCancelled(String date) {
    return 'Cancelled on $date';
  }

  @override
  String get invSellerNoticeTitle => 'The employer says they paid';

  @override
  String get invSellerNoticeBody =>
      'Check your bank. Mark the invoice as paid when the money has arrived.';

  @override
  String get invPaymentStatusSent => 'Awaiting payment';

  @override
  String get invDetailLoadMissing => 'This invoice is not available.';

  @override
  String invPayBlockTitle(String name) {
    return 'Pay $name directly';
  }

  @override
  String get invPayBlockTitleNoName => 'Pay the freelancer directly';

  @override
  String get invAmountLabel => 'Amount';

  @override
  String get invIbanLabel => 'IBAN';

  @override
  String get invBicLabel => 'BIC';

  @override
  String get invAccountHolderLabel => 'In the name of';

  @override
  String get invPayRefLabel => 'Payment reference';

  @override
  String get invCopyIban => 'Copy IBAN';

  @override
  String get invCopyRef => 'Copy reference';

  @override
  String get invCopied => 'Copied';

  @override
  String get invIPaid => 'I\'ve paid, tell the freelancer';

  @override
  String get invIPaidTitle => 'Tell the freelancer you paid?';

  @override
  String get invIPaidBody =>
      'Only tap this after you paid the freelancer directly. They get a message and mark the invoice as paid when the money arrives. HupWorks does not process payments.';

  @override
  String get invIPaidConfirm => 'Send notice';

  @override
  String get invIPaidSnack => 'The freelancer has been notified';

  @override
  String invIPaidDone(String date) {
    return 'You told the freelancer you paid on $date.';
  }

  @override
  String invPaidByFreelancer(String date) {
    return 'The freelancer marked this invoice as paid on $date.';
  }

  @override
  String get invCancelledEmployer =>
      'This invoice was cancelled. You do not have to pay it.';

  @override
  String get invCreditNoteEmployer =>
      'This credit note cancels an invoice. Nothing to pay.';

  @override
  String invSendTitle(String name) {
    return 'Send invoice to $name?';
  }

  @override
  String get invSendBody =>
      'You cannot edit it after sending. Fix mistakes with a credit note. The invoice number is assigned now.';

  @override
  String invSendTotalLine(String amount) {
    return 'Total: $amount';
  }

  @override
  String invSendDueLine(String term) {
    return 'Payment term: $term';
  }

  @override
  String get invSendConfirm => 'Send';

  @override
  String get invSendFailed => 'Not sent. Nothing was changed. Try again.';

  @override
  String invSentSnack(String number) {
    return 'Invoice $number sent';
  }

  @override
  String get invSentNoChat =>
      'Invoice sent. The chat message could not be posted, the employer was notified.';

  @override
  String invCardTitle(String number) {
    return 'Invoice $number';
  }

  @override
  String invCardCreditTitle(String number) {
    return 'Credit note $number';
  }

  @override
  String invCardDue(String date) {
    return 'Due $date';
  }

  @override
  String get invCardView => 'View invoice';

  @override
  String get invCardViewCredit => 'View credit note';

  @override
  String invCardPaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get invClientEmptyTitle => 'No invoice yet';

  @override
  String get invClientEmptyBody =>
      'Your freelancer can send an invoice here after the work is done.';

  @override
  String invFromSeller(String name) {
    return 'From $name';
  }

  @override
  String get invNotifTitleInvoice => 'New invoice';

  @override
  String invNotifBodyInvoice(String name, String number, String amount) {
    return '$name sent you invoice $number of $amount.';
  }

  @override
  String get invNotifTitlePaid => 'Invoice marked as paid';

  @override
  String invNotifBodyPaid(String number) {
    return 'Invoice $number was marked as paid by the freelancer (payment happens outside the app).';
  }

  @override
  String get invNotifTitleNotice => 'Employer says they paid';

  @override
  String invNotifBodyNotice(String name, String number) {
    return '$name says invoice $number is paid. Check your bank and mark it as paid.';
  }

  @override
  String get invNotifTitleCredit => 'Credit note';

  @override
  String invNotifBodyCredit(String number, String creditNumber, String amount) {
    return 'Invoice $number was cancelled. Credit note $creditNumber of $amount.';
  }

  @override
  String get pdfInvoiceTitle => 'INVOICE';

  @override
  String get pdfCreditTitle => 'CREDIT NOTE';

  @override
  String pdfInvoiceNumber(String value) {
    return 'Invoice number: $value';
  }

  @override
  String pdfCreditNumber(String value) {
    return 'Credit note number: $value';
  }

  @override
  String pdfInvoiceDate(String value) {
    return 'Invoice date: $value';
  }

  @override
  String pdfPeriod(String value) {
    return 'Delivery date/period: $value';
  }

  @override
  String pdfDueDate(String value) {
    return 'Due date: $value';
  }

  @override
  String get pdfBillTo => 'Bill to';

  @override
  String get pdfColDescription => 'Description';

  @override
  String get pdfColQuantity => 'Quantity';

  @override
  String get pdfColPrice => 'Price';

  @override
  String get pdfColVat => 'VAT';

  @override
  String get pdfColAmount => 'Amount (excl.)';

  @override
  String pdfVatLine(String rate, String net) {
    return 'VAT $rate% over $net';
  }

  @override
  String pdfTaxLine(String label, String rate, String net) {
    return '$label $rate% over $net';
  }

  @override
  String pdfTaxIdLine(String value) {
    return 'Tax ID: $value';
  }

  @override
  String get pdfPaymentHeading => 'Payment';

  @override
  String pdfPayInstruction(
      String days, String iban, String name, String number) {
    return 'Please pay within $days days to IBAN $iban, in the name of $name, quoting invoice number $number.';
  }

  @override
  String pdfBicLine(String value) {
    return 'BIC: $value';
  }

  @override
  String pdfCreditRegards(String number) {
    return 'Regarding invoice $number';
  }

  @override
  String get pdfMadeWith =>
      'This document was created with HupWorks. HupWorks does not process payments: pay the freelancer directly.';

  @override
  String pdfFileInvoice(String number) {
    return 'Invoice-$number.pdf';
  }

  @override
  String pdfFileCredit(String number) {
    return 'Credit-note-$number.pdf';
  }

  @override
  String get pdfTotal => 'Total';

  @override
  String pdfReference(String value) {
    return 'Reference: $value';
  }

  @override
  String get invSendUnknown =>
      'We could not confirm whether the invoice was sent. Check your invoice list before trying again.';

  @override
  String get invLocalNewInvoice => 'You have a new invoice';

  @override
  String get invLocalPaid => 'An invoice was marked as paid';

  @override
  String get invLocalNotice => 'An employer says they paid';

  @override
  String get invLocalCredit => 'You have a new credit note';

  @override
  String get invLocalBody => 'Open HupWorks to view it.';

  @override
  String pdfCreditRegardsDate(String number, String date) {
    return 'Regarding invoice $number of $date';
  }

  @override
  String pdfCreditDate(String value) {
    return 'Credit note date: $value';
  }

  @override
  String get pdfPayAmount => 'Amount';

  @override
  String get pdfPayIban => 'IBAN';

  @override
  String get pdfPayHolder => 'In the name of';

  @override
  String get pdfPayBic => 'BIC';

  @override
  String get pdfPayRef => 'Payment reference';

  @override
  String get pdfPayDue => 'Due date';

  @override
  String get pdfMadeWithCredit =>
      'This document was created with HupWorks. HupWorks does not process payments.';

  @override
  String get invOverdueWord => 'Overdue';

  @override
  String get reviewSkip => 'Skip';

  @override
  String get reviewPublishedSnack => 'Thanks! Your review is published.';

  @override
  String get deliveryNoteOptional => 'Delivery note (optional)';

  @override
  String get deliveryNoteHint => 'Leave empty to send “Work finished.”';

  @override
  String get deliveryDefaultMessage => 'Work finished.';

  @override
  String chatPreferredContact(String label) {
    return 'Prefers messages $label';
  }

  @override
  String get chatPreferredInWindow => 'You are in a preferred window.';

  @override
  String get chatPreferredOutsideWindow =>
      'Outside preferred hours. You can still message.';

  @override
  String get contactBlockedByMe =>
      'You blocked this person. Unblock them to send messages again.';

  @override
  String get unblockSuccess => 'User unblocked';

  @override
  String unblockConfirmTitle(String name) {
    return 'Unblock $name?';
  }

  @override
  String get unblockConfirmBody => 'Your block will be removed.';

  @override
  String get chatPhoto => 'Photo';

  @override
  String get chatPhotoOpen => 'Open photo';

  @override
  String get chatPhotoLoadFailed => 'This photo could not be loaded.';

  @override
  String get attendanceShiftDone => 'You\'re done for this shift.';

  @override
  String get attendanceNotClockedIn => 'You are not clocked in yet.';

  @override
  String get attendanceAlreadyClockedIn =>
      'You are already clocked in. Clock out first.';

  @override
  String get guideApplyMessageOptionalDesc => 'Say why you fit. Optional.';

  @override
  String chatPreviewApplication(String title) {
    return 'Application for \"$title\"';
  }

  @override
  String chatPreviewBid(String title) {
    return 'New bid for \"$title\"';
  }

  @override
  String chatPreviewCounter(String title) {
    return 'Counter offer for \"$title\"';
  }
}
