// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'HupWorks';

  @override
  String get language => 'ভাষা';

  @override
  String get languageEnglish => 'ইংরেজি';

  @override
  String get languageBengali => 'বাংলা';

  @override
  String get languageDutch => 'ডাচ';

  @override
  String get languageChanged => 'ভাষা আপডেট হয়েছে';

  @override
  String get cancel => 'বাতিল';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get send => 'পাঠান';

  @override
  String get share => 'শেয়ার';

  @override
  String get retry => 'আবার চেষ্টা';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get back => 'পিছনে';

  @override
  String get add => 'যোগ করুন';

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get viewAll => 'সব দেখুন';

  @override
  String get explore => 'এক্সপ্লোর';

  @override
  String get other => 'অন্যান্য';

  @override
  String get unknown => 'অজানা';

  @override
  String get notSpecified => 'নির্দিষ্ট নয়';

  @override
  String get aboutUs => 'আমাদের সম্পর্কে';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get invite => 'আমন্ত্রণ';

  @override
  String get inviteFriends => 'বন্ধুদের আমন্ত্রণ জানান';

  @override
  String get inviteBody =>
      'আপনার ব্যক্তিগত আমন্ত্রণ কোড শেয়ার করুন যাতে বন্ধুরা HupWorks-এ যোগ দিতে পারে। রেফারেল পুরস্কার এখনও উপলব্ধ নয়।';

  @override
  String get inviteCodeCopied => 'আমন্ত্রণ কোড কপি হয়েছে';

  @override
  String get inviteSignInRequired => 'আমন্ত্রণ কোড পেতে সাইন ইন করুন।';

  @override
  String get shareInvite => 'আমন্ত্রণ শেয়ার করুন';

  @override
  String get report => 'রিপোর্ট';

  @override
  String get reportSubmitted => 'রিপোর্ট জমা হয়েছে। ধন্যবাদ।';

  @override
  String get searchHint => 'সার্ভিস বা ফ্রিল্যান্সার খুঁজুন';

  @override
  String get popularServices => 'জনপ্রিয় সার্ভিস';

  @override
  String get topFreelancers => 'শীর্ষ ফ্রিল্যান্সার';

  @override
  String get services => 'সার্ভিস';

  @override
  String get freelancers => 'ফ্রিল্যান্সার';

  @override
  String noSearchResults(String query) {
    return '\"$query\" এর সাথে মিলে এমন সার্ভিস বা ফ্রিল্যান্সার নেই';
  }

  @override
  String get noPopularResults => 'এখনও কোনো জনপ্রিয় ফলাফল নেই';

  @override
  String get couldNotLoadResults => 'ফলাফল লোড করা যায়নি';

  @override
  String get home => 'হোম';

  @override
  String get settings => 'সেটিংস';

  @override
  String get helpSupport => 'সাহায্য ও সহায়তা';

  @override
  String get logOut => 'লগ আউট';

  @override
  String get logOutConfirmTitle => 'Log out?';

  @override
  String get logOutConfirmBody =>
      'You\'ll need to sign in again to use your account.';

  @override
  String get sellerReport => 'বিক্রেতা রিপোর্ট';

  @override
  String get favorite => 'সংরক্ষণ';

  @override
  String get saving => 'সংরক্ষণ হচ্ছে...';

  @override
  String get sending => 'পাঠানো হচ্ছে...';

  @override
  String get profileUpdated => 'প্রোফাইল সফলভাবে আপডেট হয়েছে!';

  @override
  String get pleaseEnterName => 'অনুগ্রহ করে আপনার নাম লিখুন';

  @override
  String get createProfile => 'প্রোফাইল তৈরি করুন';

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
  String get setupProfile => 'প্রোফাইল সেটআপ';

  @override
  String get saveProfile => 'প্রোফাইল সংরক্ষণ';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get errorGeneric => 'কিছু ভুল হয়েছে। আবার চেষ্টা করুন।';

  @override
  String errorWithDetail(String message) {
    return 'ত্রুটি: $message';
  }

  @override
  String get errorLoading => 'ডেটা লোড করা যায়নি';

  @override
  String get couldNotOpenChat => 'চ্যাট খোলা যায়নি';

  @override
  String get pleaseFillAllFields => 'সব ঘর পূরণ করুন';

  @override
  String get pushNotifications => 'পুশ নোটিফিকেশন';

  @override
  String get pushNotificationsPermissionDenied =>
      'বিজ্ঞপ্তির অনুমতি প্রত্যাখ্যান করা হয়েছে। সতর্কতা পেতে সিস্টেম সেটিংসে এটি চালু করুন।';

  @override
  String get notifications => 'নোটিফিকেশন';

  @override
  String get message => 'বার্তা';

  @override
  String get contracts => 'চুক্তি';

  @override
  String get findJobs => 'কাজ খুঁজুন';

  @override
  String get myJobs => 'আমার কাজ';

  @override
  String get talent => 'ট্যালেন্ট';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String get readAll => 'সব পড়া হয়েছে';

  @override
  String get noNotifications => 'কোনো নোটিফিকেশন নেই';

  @override
  String minutesAgo(int count) {
    return '$countমি আগে';
  }

  @override
  String hoursAgo(int count) {
    return '$countঘ আগে';
  }

  @override
  String daysAgo(int count) {
    return '$countদি আগে';
  }

  @override
  String get orderStatusActive => 'সক্রিয়';

  @override
  String get orderStatusPending => 'অপেক্ষমাণ';

  @override
  String get orderStatusCompleted => 'সম্পন্ন';

  @override
  String get orderStatusCancelled => 'বাতিল';

  @override
  String get orderStatusDelivered => 'ডেলিভার করা হয়েছে';

  @override
  String get orderStatusCancellationPending => 'বাতিলকরণ অপেক্ষমাণ';

  @override
  String get reportReasonNonOriginal => 'অরিজিনাল নয় এমন কনটেন্ট';

  @override
  String get reportReasonTrademark => 'ট্রেডমার্ক লঙ্ঘন';

  @override
  String get reportReasonCopyright => 'কপিরাইট লঙ্ঘন';

  @override
  String get reportReasonOther => 'অন্যান্য কারণ';

  @override
  String get reportReasonHarassment => 'হয়রানি বা অনুপযুক্ত আচরণ';

  @override
  String get reportReasonFakeJob => 'নকল বা বিভ্রান্তিকর কাজ';

  @override
  String get reportReasonNoShow => 'উপস্থিত না হওয়া বা অসম্পূর্ণ কাজ';

  @override
  String get reportReasonPaymentDispute => 'পেমেন্ট বা চুক্তি নিয়ে বিরোধ';

  @override
  String get reportReasonSpam => 'স্প্যাম বা প্রতারণা';

  @override
  String get reportDetailsTooShort =>
      'সমস্যাটি বর্ণনা করুন (কমপক্ষে ১০ অক্ষর)।';

  @override
  String get reportDetailsHelp =>
      'কী ঘটেছে, কখন, এবং পর্যালোচনায় সাহায্য করে এমন বার্তা বা কাজের বিবরণ লিখুন।';

  @override
  String get reportOpenFromContextHint =>
      'টিপ: নির্দিষ্ট ব্যক্তিকে লিঙ্ক করতে চ্যাট, কাজ বা চুক্তি থেকে রিপোর্ট খুলুন।';

  @override
  String reportReportingUser(String name) {
    return 'রিপোর্ট করা হচ্ছে: $name';
  }

  @override
  String reportReportingJob(String title) {
    return 'কাজ: $title';
  }

  @override
  String get reportReportingContract => 'এই চুক্তির সাথে লিঙ্ক করা';

  @override
  String get cancelReasonScheduleConflict => 'সময়সূচির দ্বন্দ্ব';

  @override
  String get cancelReasonScopeMismatch => 'সুযোগ চুক্তির সাথে মিলে না';

  @override
  String get cancelReasonSiteOrSafety => 'সাইট বা নিরাপত্তা উদ্বেগ';

  @override
  String get cancelReasonPersonalEmergency => 'ব্যক্তিগত জরুরি অবস্থা';

  @override
  String get cancelReasonClientIssue => 'ক্লায়েন্ট / যোগাযোগ সমস্যা';

  @override
  String get cancelReasonOther => 'অন্যান্য';

  @override
  String get attendanceModeQrInOut => 'QR ইন ও আউট';

  @override
  String get attendanceModeQrOnce => 'QR চেক-ইন (শিফট প্রতি একবার)';

  @override
  String get attendanceModeSelfReport => 'অ্যাপে স্ব-রিপোর্ট';

  @override
  String get attendanceModeDisabled => 'উপস্থিতি বন্ধ';

  @override
  String get attendanceClientHintQrInOut =>
      'সব নিয়োগপ্রাপ্ত কর্মীর জন্য সাইটে একটি QR পোস্ট করুন। প্রত্যেকে শিফট প্রতি একবার ইন ও আউট ক্লক করবে (সাইটে থাকতে হবে)।';

  @override
  String get attendanceClientHintQrOnce =>
      'সব নিয়োগপ্রাপ্ত কর্মীর জন্য সাইটে একটি QR পোস্ট করুন। প্রত্যেকে শিফট প্রতি একবার চেক-ইন স্ক্যান করবে (সাইটে থাকতে হবে)।';

  @override
  String get attendanceClientHintSelfReport =>
      'কর্মীরা অ্যাপে ইন ও আউট ক্লক করবে — QR লাগবে না।';

  @override
  String get attendanceClientHintDisabled =>
      'এই কাজের জন্য উপস্থিতি ট্র্যাকিং বন্ধ আছে।';

  @override
  String get attendanceFreelancerHintQrInOut =>
      'ইন ও আউট ক্লক করতে সাইটের QR স্ক্যান করুন। আপনাকে কাজের স্থানে থাকতে হবে।';

  @override
  String get attendanceFreelancerHintQrOnce =>
      'পৌঁছালে সাইটের QR একবার স্ক্যান করুন। আপনাকে কাজের স্থানে থাকতে হবে।';

  @override
  String get attendanceFreelancerHintSelfReport =>
      'শুরুতে ক্লক ইন এবং চলে যাওয়ার সময় ক্লক আউট ট্যাপ করুন।';

  @override
  String get attendanceFreelancerHintDisabled =>
      'আপনার ক্লায়েন্ট এই কাজের জন্য উপস্থিতি চালু করেনি।';

  @override
  String get attendanceOnboardingQrInOut =>
      'HupWorks-এ উপস্থিতি খুলে জব সাইটের QR স্ক্যান করে আগমনে ক্লক ইন এবং প্রস্থানে ক্লক আউট করুন। অ্যাপ যাচাই করে যে আপনি সাইট পিনের ২০০ মিটারের মধ্যে আছেন।';

  @override
  String get attendanceOnboardingQrOnce =>
      'পৌঁছালে HupWorks-এ উপস্থিতি খুলে সাইটে পোস্ট করা QR স্ক্যান করুন। দিনে একবার চেক-ইনই যথেষ্ট। অ্যাপ যাচাই করে যে আপনি সাইট পিনের ২০০ মিটারের মধ্যে আছেন।';

  @override
  String get attendanceOnboardingSelfReport =>
      'এই চুক্তিতে HupWorks উপস্থিতি খুলে শুরুতে ক্লক ইন এবং চলে যাওয়ার সময় ক্লক আউট ট্যাপ করুন। QR স্ক্যান লাগবে না।';

  @override
  String get attendanceOnboardingDisabled =>
      'এই কাজের জন্য অ্যাপে উপস্থিতি ট্র্যাক হয় না। সাইটে সুপারভাইজারের নির্দেশ অনুসরণ করুন।';

  @override
  String get attendanceTracking => 'উপস্থিতি ট্র্যাকিং';

  @override
  String get attendanceTrackingHint => 'কর্মীরা সাইটে সময় কীভাবে রেকর্ড করে।';

  @override
  String get genderMale => 'পুরুষ';

  @override
  String get genderFemale => 'মহিলা';

  @override
  String get aboutHupWorksTitle => 'HupWorks সম্পর্কে';

  @override
  String get aboutHupWorksBody =>
      'HupWorks একটি মার্কেটপ্লেস যা ক্লায়েন্টদের ফ্রিল্যান্সার ও স্থানীয় কর্মীদের সাথে কাজ ও সার্ভিসের জন্য সংযুক্ত করে। আমরা কাজ পোস্ট, ট্যালেন্ট নিয়োগ, সাইটে উপস্থিতি ট্র্যাক এবং অর্ডার শুরু থেকে শেষ পর্যন্ত পরিচালনায় সাহায্য করি।\n\nআমাদের লক্ষ্য নিয়োগ ও নিযুক্ত হওয়াকে সহজ, স্পষ্ট ও নির্ভরযোগ্য করা—প্রজেক্টে দক্ষ সাহায্য হোক বা আপনার ফ্রিল্যান্স ব্যবসা বাড়ান।';

  @override
  String get aboutOwnershipTitle => 'প্ল্যাটফর্মের শেয়ারহোল্ডার হোন';

  @override
  String get aboutOwnershipBody =>
      'আমরা এমন একটি মডেলের দিকে এগোচ্ছি যেখানে ভালো পারফরম্যান্স ও দাতব্য অবদান আপনার অবস্থান গঠনে সাহায্য করবে — এবং সময়ের সাথে প্ল্যাটফর্মের গল্পে শেয়ার।\n\nএখন এটি রোডম্যাপ ভিশন: এখনও কোনো লাইভ ইকুইটি বা হস্তান্তরযোগ্য শেয়ার নেই। স্কোরিং, দাতব্য অ্যাকশন ও ড্যাশবোর্ড পরের রিলিজে আসবে।';

  @override
  String get privacySectionCollectTitle => 'আমরা যে তথ্য সংগ্রহ করি';

  @override
  String get privacySectionCollectBody =>
      'আমরা আপনার দেওয়া অ্যাকাউন্ট বিবরণ (নাম, ইমেইল, ফোন, প্রোফাইল), আপনার পোস্ট করা কনটেন্ট (কাজ, বার্তা, রিভিউ) এবং অ্যাপ চালানোর জন্য প্রয়োজনীয় প্রযুক্তিগত ডেটা সংগ্রহ করি। পেমেন্ট-সম্পর্কিত ডেটা সক্রিয় থাকলে আমাদের পেমেন্ট প্রদানকারীরা প্রক্রিয়া করে।';

  @override
  String get privacySectionUseTitle => 'তথ্য কীভাবে ব্যবহার করি';

  @override
  String get privacySectionUseBody =>
      'আমরা আপনার তথ্য অ্যাকাউন্ট তৈরি ও পরিচালনা, প্রাসঙ্গিক কাজ ও প্রোফাইল দেখানো, মেসেজিং ও অর্ডার ওয়ার্কফ্লো, নিরাপত্তা উন্নয়ন এবং গুরুত্বপূর্ণ আপডেট জানাতে ব্যবহার করি। আমরা আপনার ব্যক্তিগত তথ্য বিক্রি করি না।';

  @override
  String get privacySectionShareTitle => 'তথ্য শেয়ারিং';

  @override
  String get privacySectionShareBody =>
      'মার্কেটপ্লেসের প্রয়োজনেই অন্য ব্যবহারকারীদের সাথে তথ্য শেয়ার করি (যেমন পাবলিক প্রোফাইল ও আপনার পাঠানো বার্তা)। HupWorks চালাতে সহায়তাকারী সার্ভিস প্রদানকারীদের সাথে শেয়ার করতে পারি, বা আইন অনুযায়ী, অধিকার ও নিরাপত্তা রক্ষা বা প্রতারণা তদন্তে।';

  @override
  String get privacySectionChoicesTitle => 'আপনার পছন্দ';

  @override
  String get privacySectionChoicesBody =>
      'আপনি অ্যাপে প্রোফাইল আপডেট করতে পারেন এবং সেটিংস থেকে অ্যাকাউন্ট স্থায়ীভাবে মুছে ফেলতে পারেন। অবস্থান অনুযায়ী ব্যক্তিগত ডেটা অ্যাক্সেস, সংশোধন বা মুছে ফেলার অতিরিক্ত অধিকার থাকতে পারে।';

  @override
  String get privacySectionContactTitle => 'যোগাযোগ';

  @override
  String get privacySectionContactBody =>
      'এই নীতি বা আপনার ডেটা নিয়ে প্রশ্ন থাকলে support@hup-works.nl-এ ইমেইল করুন অথবা অ্যাপের সাহায্য ও সহায়তা ব্যবহার করুন।';

  @override
  String get appOnboardSkip => 'এড়িয়ে যান';

  @override
  String get appOnboardNext => 'পরবর্তী';

  @override
  String get appOnboardGetStarted => 'শুরু করুন';

  @override
  String get appOnboardLanguageTitle => 'আপনার ভাষা বেছে নিন';

  @override
  String get appOnboardLanguageSubtitle =>
      'আপনি যে ভাষা বেছে নেবেন, অ্যাপ সেই ভাষায় দেখাবে। পরে সেটিংস থেকে পরিবর্তন করতে পারবেন।';

  @override
  String get appOnboardPage1Title => 'একটি অ্যাকাউন্ট তৈরি করুন';

  @override
  String get appOnboardPage1Body =>
      'নিয়োগকর্তা বা ফ্রিল্যান্সার হিসেবে সাইন আপ করুন।';

  @override
  String get appOnboardPage2Title => 'পোস্ট করুন বা খুঁজুন';

  @override
  String get appOnboardPage2Body =>
      'একটি কাজ পোস্ট করুন, অথবা ব্রাউজ করে একটি শিফটের জন্য আবেদন করুন।';

  @override
  String get appOnboardPage3Title => 'চ্যাট করুন এবং সমন্বয় করুন';

  @override
  String get appOnboardPage3Body =>
      'অ্যাপে একে অপরকে মেসেজ করুন এবং কাজটি সম্মত হন।';

  @override
  String get appOnboardPage4Title => 'আপনার শিফটের স্ট্যাটাস জানুন';

  @override
  String get appOnboardPage4Body =>
      'লোকেশনে আপনার QR দিয়ে উপস্থিতি নিবন্ধন করুন।';

  @override
  String get appOnboardPage5Title => 'শেষ করুন এবং রিভিউ দিন';

  @override
  String get appOnboardPage5Body => 'আপনার শিফট শেষ করুন এবং একটি রিভিউ দিন।';

  @override
  String get appOnboardPage6Title => 'পেমেন্ট নিন';

  @override
  String get appOnboardPage6Body =>
      'আপনার ঘণ্টা লিখুন এবং নিয়োগকর্তাকে ইনভয়েস পাঠান। ইন ও আউট ক্লক টাইম অনুযায়ী অনুমোদনের পর আপনার পছন্দ অনুযায়ী পেমেন্ট পাবেন!';

  @override
  String get appOnboardPage7Title => 'Huppakee — প্রশাসন আপডেট করুন';

  @override
  String get appOnboardPage7Body =>
      'পরবর্তী শিফটে যাওয়ার আগে প্রশাসন আপ টু ডেট রাখুন। নিয়ম: যতবার করবেন, ট্যাক্স ফাইলিংয়ে তত কম সময় লাগবে!';

  @override
  String get appOnboardPage8Title => 'আবার পরবর্তী শিফটে!';

  @override
  String get appOnboardPage8Body =>
      'হয়ে গেল — দ্রুত হয়ে গেছে তো? চলুন পরেরটিতে!';

  @override
  String get appOnboardPage9Title => 'প্ল্যাটফর্মের শেয়ারহোল্ডার হোন';

  @override
  String get appOnboardPage9Body =>
      'ভালো কাজ করুন, ন্যায্য নিয়োগ করুন এবং দাতব্যে অংশ নিন — আপনার অবদান র‌্যাঙ্কিংয়ে সাহায্য করবে এবং আমাদের রোডম্যাপে প্ল্যাটফর্মের মালিকানার দিকে বাড়বে। এখনও লাইভ ইকুইটি নয় — একসাথে গড়ে তোলা একটি ভিশন।';

  @override
  String get platformRulesTitle => 'প্ল্যাটফর্মের নিয়ম';

  @override
  String get platformRulesSubtitle => 'সাইন আপ থেকে মালিকানা — ৯টি ধাপ';

  @override
  String platformRulesStepLabel(int step) {
    return 'ধাপ $step';
  }

  @override
  String get authWelcomeHowToUse => 'আপনি HupWorks কীভাবে ব্যবহার করবেন?';

  @override
  String get authRoleClient => 'ক্লায়েন্ট';

  @override
  String get authRoleClientSubtitle => 'ট্যালেন্ট নিয়োগ';

  @override
  String get authRoleFreelancer => 'ফ্রিল্যান্সার';

  @override
  String get authRoleFreelancerSubtitle => 'কাজ খুঁজুন';

  @override
  String get authContinueAsClient => 'ক্লায়েন্ট হিসেবে চালিয়ে যান';

  @override
  String get authContinueAsFreelancer => 'ফ্রিল্যান্সার হিসেবে চালিয়ে যান';

  @override
  String get authAlreadyHaveAccount => 'আমার ইতিমধ্যে অ্যাকাউন্ট আছে';

  @override
  String get authWelcomeBack => 'আবার স্বাগতম';

  @override
  String get authSignInSubtitle => 'HupWorks চালিয়ে যেতে সাইন ইন করুন।';

  @override
  String get authEmail => 'ইমেইল';

  @override
  String get authEmailHint => 'you@email.com';

  @override
  String get authPassword => 'পাসওয়ার্ড';

  @override
  String get authPasswordHint => 'আপনার পাসওয়ার্ড লিখুন';

  @override
  String get authForgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get authLogIn => 'লগ ইন';

  @override
  String get authDontHaveAccount => 'অ্যাকাউন্ট নেই?';

  @override
  String get authSignUp => 'সাইন আপ';

  @override
  String get authOrContinueWith => 'অথবা চালিয়ে যান';

  @override
  String get authFirstName => 'নামের প্রথম অংশ';

  @override
  String get authFirstNameHint => 'প্রথম';

  @override
  String get authLastName => 'নামের শেষ অংশ';

  @override
  String get authLastNameHint => 'শেষ';

  @override
  String get authCreateAccount => 'আপনার অ্যাকাউন্ট তৈরি করুন';

  @override
  String get authJoinAsClient =>
      'ফ্রিল্যান্সার নিয়োগের জন্য ক্লায়েন্ট হিসেবে যোগ দিন।';

  @override
  String get authJoinAsFreelancer => 'কাজ খুঁজতে ফ্রিল্যান্সার হিসেবে যোগ দিন।';

  @override
  String get authPhone => 'ফোন';

  @override
  String get authPhoneHint => 'ফোন নম্বর';

  @override
  String get authSignUpButton => 'সাইন আপ';

  @override
  String get authOrSignUpWith => 'অথবা সাইন আপ করুন';

  @override
  String get authAlreadyHaveAccountShort => 'ইতিমধ্যে অ্যাকাউন্ট আছে?';

  @override
  String get authPasswordMinLength => 'পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে';

  @override
  String get authForgotPasswordTitle => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get authForgotPasswordBody =>
      'আপনার ইমেইল লিখুন, আমরা পাসওয়ার্ড রিসেট লিঙ্ক পাঠাব।';

  @override
  String get authResetPassword => 'পাসওয়ার্ড রিসেট';

  @override
  String get authEnterEmail => 'অনুগ্রহ করে আপনার ইমেইল লিখুন';

  @override
  String get authResetLinkSent => 'রিসেট লিঙ্ক পাঠানো হয়েছে। ইমেইল চেক করুন।';

  @override
  String get authUpdatePasswordTitle => 'নতুন পাসওয়ার্ড সেট করুন';

  @override
  String get authUpdatePasswordBody =>
      'আপনার অ্যাকাউন্টের জন্য একটি নতুন পাসওয়ার্ড বেছে নিন।';

  @override
  String get authNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get authConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get authPasswordsDoNotMatch => 'পাসওয়ার্ড মিলছে না';

  @override
  String get authPasswordUpdated => 'পাসওয়ার্ড সফলভাবে আপডেট হয়েছে।';

  @override
  String get authSavePassword => 'পাসওয়ার্ড সংরক্ষণ';

  @override
  String get authVerification => 'ইমেইল নিশ্চিত করুন';

  @override
  String get authConfirmEmailBody =>
      'আমরা আপনার ইমেইলে একটি নিশ্চিতকরণ লিঙ্ক পাঠিয়েছি। অ্যাকাউন্ট সক্রিয় করতে লিঙ্কটি খুলুন, তারপর লগ ইন করুন।';

  @override
  String get authDidntReceiveEmail => 'ইমেইল পাননি?';

  @override
  String get authResendEmail => 'ইমেইল আবার পাঠান';

  @override
  String get authConfirmEmailResent =>
      'নিশ্চিতকরণ ইমেইল আবার পাঠানো হয়েছে। আপনার ইনবক্স চেক করুন।';

  @override
  String get authBackToLogIn => 'লগ ইনে ফিরে যান';

  @override
  String get selectProfileImage => 'প্রোফাইল ছবি নির্বাচন';

  @override
  String get photoGallery => 'ফটো গ্যালারি';

  @override
  String get takePhoto => 'ছবি তুলুন';

  @override
  String get uploadYourPhoto => 'আপনার ছবি আপলোড করুন';

  @override
  String get userName => 'ব্যবহারকারীর নাম';

  @override
  String get phone => 'ফোন';

  @override
  String get country => 'দেশ';

  @override
  String get streetAddress => 'রাস্তার ঠিকানা';

  @override
  String get city => 'শহর';

  @override
  String get state => 'রাজ্য';

  @override
  String get zipCode => 'জিপ কোড';

  @override
  String get selectLanguage => 'ভাষা নির্বাচন';

  @override
  String get selectGender => 'লিঙ্গ নির্বাচন';

  @override
  String get addLanguage => 'ভাষা যোগ করুন';

  @override
  String get addNew => 'নতুন যোগ';

  @override
  String get noLanguagesYet => 'এখনও কোনো ভাষা যোগ হয়নি।';

  @override
  String get jobTitle => 'পদের নাম';

  @override
  String get skills => 'দক্ষতা';

  @override
  String get aboutYou => 'আপনার সম্পর্কে';

  @override
  String get aboutYouHint => 'ক্লায়েন্টদের আপনার সম্পর্কে বলুন';

  @override
  String stepOf(int current, int total) {
    return 'ধাপ $current / $total';
  }

  @override
  String get browseCategories => 'ক্যাটাগরি ব্রাউজ';

  @override
  String get yourRecentJobs => 'আপনার সাম্প্রতিক কাজ';

  @override
  String get postJob => 'কাজ পোস্ট';

  @override
  String get findTalent => 'ট্যালেন্ট খুঁজুন';

  @override
  String get categories => 'ক্যাটাগরি';

  @override
  String get hireTopRated => 'শীর্ষ রেটেড ফ্রিল্যান্সার নিয়োগ';

  @override
  String get postAJobBanner => 'কাজ পোস্ট করুন এবং অফার পান';

  @override
  String get postNow => 'এখন পোস্ট';

  @override
  String get browse => 'ব্রাউজ';

  @override
  String get noCategoriesYet => 'এখনও কোনো ক্যাটাগরি নেই';

  @override
  String get noJobsYet => 'এখনও কোনো কাজ নেই';

  @override
  String get noFreelancersYet => 'এখনও কোনো ফ্রিল্যান্সার নেই';

  @override
  String get open => 'খোলা';

  @override
  String get closed => 'বন্ধ';

  @override
  String get fullTime => 'পূর্ণকালীন';

  @override
  String get partTime => 'খণ্ডকালীন';

  @override
  String get viewProfile => 'প্রোফাইল দেখুন';

  @override
  String get verifiedFreelancer => 'যাচাইকৃত ফ্রিল্যান্সার';

  @override
  String get allCategories => 'সব ক্যাটাগরি';

  @override
  String get searchCategories => 'ক্যাটাগরি খুঁজুন';

  @override
  String get noCategoriesMatch => 'মিলে এমন ক্যাটাগরি নেই';

  @override
  String get searchFreelancers => 'ফ্রিল্যান্সার খুঁজুন...';

  @override
  String get noFreelancersMatch => 'মিলে এমন ফ্রিল্যান্সার নেই';

  @override
  String get findYourNextJob => 'আপনার পরবর্তী কাজ খুঁজুন';

  @override
  String get findYourNextJobSubtitle =>
      'খোলা পদ দেখুন এবং কয়েক মিনিটে আবেদন করুন।';

  @override
  String get myApplications => 'আমার আবেদন';

  @override
  String get browseJobs => 'কাজ ব্রাউজ';

  @override
  String get statusAccepted => 'গৃহীত';

  @override
  String get statusRejected => 'প্রত্যাখ্যাত';

  @override
  String get statusPending => 'অপেক্ষমাণ';

  @override
  String get budgetSuffixHour => '/hr';

  @override
  String get budgetSuffixDay => '/day';

  @override
  String get budgetSuffixMonth => '/mo';

  @override
  String get budgetSuffixTotal => 'total';

  @override
  String get yourWork => 'কাজের ট্র্যাকার';

  @override
  String get hoursWorked => 'কাজের ঘণ্টা';

  @override
  String get agreedContractValue => 'সম্মত পরিমাণ';

  @override
  String get jobsCompleted => 'সম্পন্ন কাজ';

  @override
  String get workOverviewDisclaimer =>
      'কাজ ও পরিমাণ HupWorks-এ ট্র্যাক হয়। পেমেন্ট অ্যাপের বাইরে — রেকর্ড হিসেবে এখানে পরিশোধিত চিহ্নিত করুন।';

  @override
  String hoursWorkedFormat(String hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String get paymentReceivedValue => 'পরিশোধিত চিহ্নিত (অ্যাপের বাইরে)';

  @override
  String get outstandingValue => 'এখনও অপরিশোধিত';

  @override
  String get paymentReceivedTitle => 'অ্যাপের বাইরে পরিশোধিত চিহ্নিত';

  @override
  String get paymentOutstandingTitle => 'পেমেন্ট এখনও চিহ্নিত নয়';

  @override
  String get paymentReceivedBody =>
      'এটি আপনাদের শেয়ারড রেকর্ড যে পেমেন্ট HupWorks-এর বাইরে হয়েছে (নগদ, ব্যাংক বা ই-ওয়ালেট)। অ্যাপ টাকা সরায় না।';

  @override
  String get paymentOutstandingSellerBody =>
      'নিয়োগকর্তা অ্যাপের বাইরে পেমেন্ট করলে এখানে চিহ্নিত করুন। ঘণ্টা সাইন-ইন থেকে; এই চিহ্ন ট্র্যাকিংয়ের পেমেন্ট প্রমাণ।';

  @override
  String get paymentOutstandingClientBody =>
      'ফ্রিল্যান্সারকে অ্যাপের বাইরে পেমেন্ট করলে এখানে চিহ্নিত করুন। উপস্থিতির ঘণ্টা কাজের প্রমাণ, এই চিহ্ন পেমেন্ট প্রমাণ।';

  @override
  String get markPaymentReceived => 'অ্যাপের বাইরে পরিশোধিত চিহ্নিত করুন';

  @override
  String get markPaymentPaid => 'অ্যাপের বাইরে পরিশোধিত চিহ্নিত করুন';

  @override
  String get undoPaymentReceived => 'পরিশোধিত চিহ্ন বাতিল';

  @override
  String get paymentReceivedMarked => 'অ্যাপের বাইরে পরিশোধিত হিসেবে চিহ্নিত।';

  @override
  String get paymentReceivedCleared => 'পরিশোধিত চিহ্ন মুছে ফেলা হয়েছে।';

  @override
  String paymentMarkedOn(String date) {
    return 'চিহ্নিত হয়েছে $date';
  }

  @override
  String get activeContracts => 'সক্রিয় চুক্তি';

  @override
  String get needsAttention => 'মনোযোগ প্রয়োজন';

  @override
  String attentionItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেমে মনোযোগ প্রয়োজন',
    );
    return '$_temp0';
  }

  @override
  String get messages => 'বার্তা';

  @override
  String get applications => 'আবেদন';

  @override
  String get attendance => 'উপস্থিতি';

  @override
  String get shortcutFindJobs => 'কাজ খুঁজুন';

  @override
  String get shortcutFindJobsSub => 'খোলা পদ দেখুন';

  @override
  String get shortcutMessages => 'বার্তা';

  @override
  String get shortcutMessagesSub => 'ক্লায়েন্টদের সাথে চ্যাট';

  @override
  String get shortcutContracts => 'চুক্তি';

  @override
  String get shortcutContractsSub => 'সক্রিয় কাজ';

  @override
  String get shortcutApplications => 'আবেদন';

  @override
  String get shortcutApplicationsSub => 'স্ট্যাটাস ট্র্যাক';

  @override
  String get shortcutAttendance => 'উপস্থিতি';

  @override
  String get shortcutAttendanceSub => 'ক্লক ইন ও আউট';

  @override
  String get balance => 'ব্যালেন্স';

  @override
  String get totalSpent => 'মোট খরচ';

  @override
  String get earned => 'আয়';

  @override
  String sayHelloTo(String name) {
    return '$name-কে হ্যালো বলুন';
  }

  @override
  String get block => 'ব্লক';

  @override
  String get blockUserTitle => 'এই ব্যবহারকারীকে ব্লক করবেন?';

  @override
  String get blockUserBody =>
      'নতুন কাজ বা বার্তার জন্য আপনারা একে অপরকে দেখতে পাবেন না। পুরনো চ্যাট ইতিহাস থাকবে।';

  @override
  String get blockUserBodyOpenObligation =>
      'আপনাদের এখনও একটি খোলা বা অপরিশোধিত কাজ আছে। ব্লক করলে পেমেন্টের অধিকার বাতিল হয় না — আপনারা কাজ শেষ করতে, পেমেন্ট নিশ্চিত করতে এবং বিরোধ রিপোর্ট করতে পারবেন।';

  @override
  String get blockAlsoReportPayment =>
      'পেমেন্ট বা চুক্তি সংক্রান্ত বিরোধও রিপোর্ট করুন';

  @override
  String get blockReportFailed =>
      'ব্যবহারকারী ব্লক হয়েছে, কিন্তু আপনার রিপোর্ট পাঠানো যায়নি। আবার চেষ্টা করুন।';

  @override
  String get blockSuccess => 'ব্যবহারকারী ব্লক হয়েছে';

  @override
  String get blockSuccessOpenObligation =>
      'ব্যবহারকারী ব্লক হয়েছে। আপনি এখনও খোলা কাজ ও পেমেন্ট পরিচালনা করতে পারবেন।';

  @override
  String get contactBlocked =>
      'ব্লক থাকা অবস্থায় মেসেজ পাঠানো যায় না। আগে খোলা কাজ শেষ করুন বা আনব্লক করুন।';

  @override
  String get contactBlockedShort => 'যোগাযোগ ব্লক';

  @override
  String get unblock => 'আনব্লক';

  @override
  String get noMessagesYet => 'এখনও কোনো বার্তা নেই';

  @override
  String get searchChats => 'চ্যাট খুঁজুন';

  @override
  String get typeAMessage => 'একটি বার্তা লিখুন';

  @override
  String get cancellationRequestTitle => 'বাতিলের অনুরোধ';

  @override
  String get cancellationRequestBody =>
      'আপনার ক্লায়েন্টের অনুমোদন বা চুক্তি রাখার জন্য ৪৮ ঘণ্টা আছে।';

  @override
  String get cancellationReason => 'কারণ';

  @override
  String get cancellationExplain => 'সংক্ষেপে ব্যাখ্যা করুন';

  @override
  String get cancellationSubmit => 'অনুরোধ জমা দিন';

  @override
  String cancellationMinChars(int count) {
    return 'কমপক্ষে $count অক্ষর লিখুন';
  }

  @override
  String get keepContract => 'চুক্তি রাখুন';

  @override
  String get approveCancellation => 'বাতিল অনুমোদন';

  @override
  String get withdrawCancelRequest => 'অনুরোধ প্রত্যাহার';

  @override
  String get waitingForClientCancel =>
      'ক্লায়েন্ট আপনার বাতিল অনুরোধ পর্যালোচনার অপেক্ষা';

  @override
  String get cancellationRequested => 'বাতিল অনুরোধ করা হয়েছে';

  @override
  String get awaitingYourApproval => 'আপনার অনুমোদনের অপেক্ষা';

  @override
  String get inProgress => 'চলমান';

  @override
  String get markComplete => 'সম্পন্ন চিহ্নিত করুন';

  @override
  String get deliverWork => 'কাজ ডেলিভার';

  @override
  String get clockIn => 'ক্লক ইন';

  @override
  String get clockOut => 'ক্লক আউট';

  @override
  String get scanAttendanceQr => 'উপস্থিতি QR স্ক্যান';

  @override
  String get editProfile => 'প্রোফাইল সম্পাদনা';

  @override
  String get profileDetails => 'প্রোফাইল বিবরণ';

  @override
  String get favourites => 'সংরক্ষিত';

  @override
  String get reviews => 'রিভিউ';

  @override
  String get noFavouritesYet => 'এখনও কোনো সংরক্ষিত কাজ নেই';

  @override
  String get savedTalentList => 'সংরক্ষিত ট্যালেন্ট';

  @override
  String get noSavedTalentYet => 'এখনও কোনো সংরক্ষিত ট্যালেন্ট নেই';

  @override
  String get noSavedTalentYetHint =>
      'ফ্রিল্যান্সার দেখুন এবং বুকমার্ক ট্যাপ করে এখানে সংরক্ষণ করুন।';

  @override
  String get addedToSavedTalent => 'ট্যালেন্ট সংরক্ষিত হয়েছে';

  @override
  String get removedFromSavedTalent => 'সংরক্ষিত ট্যালেন্ট থেকে সরানো হয়েছে';

  @override
  String get noReviewsYet => 'এখনও কোনো রিভিউ নেই';

  @override
  String get mapPickLocation => 'অবস্থান বেছে নিন';

  @override
  String get mapConfirmLocation => 'অবস্থান নিশ্চিত করুন';

  @override
  String get mapSearchPlace => 'স্থান খুঁজুন';

  @override
  String get deposit => 'জমা';

  @override
  String get amount => 'পরিমাণ';

  @override
  String get history => 'ইতিহাস';

  @override
  String get supportChat => 'সাপোর্ট চ্যাট';

  @override
  String get typeSupportMessage => 'আপনার বার্তা লিখুন';

  @override
  String get clientReport => 'ক্লায়েন্ট রিপোর্ট';

  @override
  String get selectReason => 'কারণ নির্বাচন';

  @override
  String get describeIssue => 'সমস্যা বর্ণনা করুন';

  @override
  String get submitReport => 'রিপোর্ট জমা দিন';

  @override
  String get cancellationSheetTitle => 'চুক্তি বাতিলের অনুরোধ';

  @override
  String get cancellationSheetBody =>
      'আপনার ক্লায়েন্টকে জানানো হবে এবং ৪৮ ঘণ্টার মধ্যে অনুমোদন বা প্রত্যাখ্যান করতে পারবে। তারা উত্তর না দেওয়া পর্যন্ত চুক্তি সক্রিয় থাকবে।';

  @override
  String get cancellationExplainHint =>
      'কী ঘটেছে? এটি আপনার ক্লায়েন্টকে অনুরোধ বুঝতে সাহায্য করে।';

  @override
  String cancellationCharCount(int current, int min) {
    return 'ন্যূনতম $min অক্ষরের মধ্যে $current';
  }

  @override
  String cancellationReasonLine(String reason) {
    return 'কারণ: $reason';
  }

  @override
  String get reportWhyQuestion => 'আপনি কেন রিপোর্ট করছেন?';

  @override
  String get reportSellerProfileUrl => 'বিক্রেতার প্রোফাইল URL';

  @override
  String get reportEnterSellerProfileUrl => 'বিক্রেতার প্রোফাইল url লিখুন';

  @override
  String get reportOriginalContentUrl => 'অরিজিনাল কনটেন্টের URL';

  @override
  String get reportEnterPostUrl => 'পোস্ট url লিখুন';

  @override
  String get reportAdditionalInfo => 'কী ঘটেছে?';

  @override
  String get reportEnterInformation => 'সমস্যাটি বর্ণনা করুন…';

  @override
  String get promoVerifiedTalentSubtitle =>
      'প্রতিটি প্রকল্পের জন্য যাচাইকৃত ট্যালেন্ট';

  @override
  String get promoProposalsSubtitle => 'কয়েক মিনিটের মধ্যে প্রস্তাব পান';

  @override
  String get promoNicheServicesSubtitle => 'সব ক্ষেত্রে সেবা খুঁজুন';

  @override
  String get jobTypeGig => 'গিগ';

  @override
  String get recentJobsEmptyHint => 'শুরু করতে \"জব পোস্ট\"-এ ট্যাপ করুন';

  @override
  String get postJobShort => 'পোস্ট';

  @override
  String get untitled => 'শিরোনামহীন';

  @override
  String get untitledJob => 'শিরোনামহীন জব';

  @override
  String get categoryGeneral => 'সাধারণ';

  @override
  String get proBadge => 'প্রো';

  @override
  String get standingNewcomer => 'নিউকামার';

  @override
  String get standingAdvanced => 'অ্যাডভান্সড';

  @override
  String get standingPro => 'প্রো';

  @override
  String get standingExpert => 'এক্সপার্ট';

  @override
  String get standingGolden => 'গোল্ডেন';

  @override
  String get standingWorkhorse => 'ওয়ার্কহর্স';

  @override
  String get standingWorkNinja => 'ওয়ার্কনিনজা';

  @override
  String get standingLegend => 'লিজেন্ড';

  @override
  String get standingHupper => 'হাপার';

  @override
  String get standingTitle => 'স্ট্যান্ডিং';

  @override
  String get filterTalent => 'ট্যালেন্ট ফিল্টার';

  @override
  String get filterLimitNearby =>
      'কাছাকাছি ফ্রিল্যান্সারদের মধ্যে সীমাবদ্ধ করুন';

  @override
  String get filterMinRating => 'ন্যূনতম রেটিং';

  @override
  String ratingAtLeast(String rating) {
    return '$rating+';
  }

  @override
  String get noApplicationsYet => 'এখনও কোনো আবেদন নেই';

  @override
  String get noApplicationsYetHint =>
      'খোলা জব ব্রাউজ করুন এবং স্পষ্ট অফার পাঠান।';

  @override
  String get noClientApplicationsYetHint =>
      'আপনার জবে আবেদন এখানে দেখা যাবে। আবেদন পেতে একটি জব পোস্ট করুন।';

  @override
  String get pendingApplications => 'মুলতুবি আবেদন';

  @override
  String get completedThisMonth => 'এই মাসে সম্পন্ন';

  @override
  String get yourRating => 'আপনার রেটিং';

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিউ',
      one: '১টি রিভিউ',
    );
    return '$_temp0';
  }

  @override
  String openJobsToBrowse(int count) {
    return 'ব্রাউজ করতে $countটি খোলা জব';
  }

  @override
  String get periodLive => 'লাইভ';

  @override
  String get periodThisMonth => 'এই মাস';

  @override
  String get shortcuts => 'শর্টকাট';

  @override
  String get attentionContractDeliveredOne =>
      '১টি চুক্তি ডেলিভার — ক্লায়েন্টের অনুমোদনের অপেক্ষায়';

  @override
  String attentionContractDeliveredMany(int count) {
    return '$countটি চুক্তি ডেলিভার — ক্লায়েন্টের অনুমোদনের অপেক্ষায়';
  }

  @override
  String get attentionOnsiteOne =>
      '১টি অন-সাইট চুক্তি — উপস্থিতিতে ক্লক ইন করুন';

  @override
  String attentionOnsiteMany(int count) {
    return '$countটি অন-সাইট চুক্তি — উপস্থিতি ব্যবহার করুন';
  }

  @override
  String get attendanceOffForJob => 'এই কাজের জন্য উপস্থিতি বন্ধ।';

  @override
  String get checkedIn => 'চেক ইন হয়েছে';

  @override
  String get checkIn => 'চেক ইন';

  @override
  String get noPunchesToday => 'আজ এখনও কোনো পাঞ্চ নেই।';

  @override
  String get noAttendanceRecordedToday => 'আজ কোনো উপস্থিতি রেকর্ড হয়নি।';

  @override
  String get confirmAttendance => 'উপস্থিতি নিশ্চিত করুন';

  @override
  String get alreadyCheckedInToday => 'আজ ইতিমধ্যে চেক ইন করা হয়েছে';

  @override
  String get readyForDailyCheckIn => 'দৈনিক চেক-ইনের জন্য প্রস্তুত';

  @override
  String clockedInAt(String time) {
    return '$time-এ ক্লক ইন';
  }

  @override
  String get notClockedInToday => 'আজ ক্লক ইন করা হয়নি';

  @override
  String get calendarToday => 'আজ';

  @override
  String get recordLabel => 'রেকর্ড';

  @override
  String get alreadyCheckedInTodayMessage =>
      'আপনি আজ এই কাজের জন্য ইতিমধ্যে চেক ইন করেছেন।';

  @override
  String get attendanceQrOnceDailyHint =>
      'এই কাজে দিনে একবার চেক-ইন স্ক্যান (ক্লক-আউট স্ক্যান নেই)।';

  @override
  String get checkInForToday => 'আজকের জন্য চেক ইন';

  @override
  String attendancePunchRecorded(String punch, String minutes) {
    return '$punch রেকর্ড হয়েছে। আজ: $minutes কাজ করেছেন।';
  }

  @override
  String useSuggestedPunch(String punch) {
    return 'প্রস্তাবিত ব্যবহার: $punch';
  }

  @override
  String get attendanceScanCameraHint =>
      'জব সাইটে পোস্ট করা উপস্থিতি QR-এ ক্যামেরা ধরুন।';

  @override
  String get attendanceScanLoadingDetails => 'জবের বিবরণ লোড হচ্ছে…';

  @override
  String attendanceScanningForJob(String title) {
    return 'স্ক্যান করা হচ্ছে: $title';
  }

  @override
  String get viewMyOnsiteJobs => 'আমার অন-সাইট জব দেখুন';

  @override
  String get attendanceQrScreenTitle => 'উপস্থিতি QR';

  @override
  String get attendancePrintQrAtSite =>
      'এই QR প্রিন্ট করে কর্মীরা চেক ইন করে এমন জায়গায় পোস্ট করুন।';

  @override
  String get attendancePrintAndPostAtSite => 'প্রিন্ট করে সাইটে পোস্ট করুন';

  @override
  String get attendanceCouldNotShareQrPoster => 'QR পোস্টার শেয়ার করা যায়নি';

  @override
  String get attendanceCouldNotLoadQr => 'QR লোড করা যায়নি';

  @override
  String get attendanceSharePrintInstructions => 'শেয়ার / প্রিন্ট নির্দেশ';

  @override
  String get regenerateQr => 'QR পুনরায় তৈরি';

  @override
  String get regenerateQrConfirmTitle => 'QR পুনরায় তৈরি করবেন?';

  @override
  String get regenerateQrConfirmBody =>
      'পুরানো প্রিন্ট করা QR কাজ করা বন্ধ করবে। সাইটে নতুন কোড প্রিন্ট ও পোস্ট করুন।';

  @override
  String get regenerate => 'পুনরায় তৈরি';

  @override
  String get attendanceNewQrReady => 'নতুন উপস্থিতি QR প্রস্তুত';

  @override
  String get attendanceHowItWorks => 'কীভাবে কাজ করে';

  @override
  String get attendanceHowItWorksBody =>
      '1. কর্মস্থলে এই QR প্রিন্ট ও টেপ করুন (সব নিয়োগপ্রাপ্ত কর্মীর জন্য একই কোড)।\n2. নিয়োগপ্রাপ্ত ফ্রিল্যান্সাররা সাইটে HupWorks খুলে স্ক্যান করে।\n3. প্রত্যেকে ফোনে শিফট প্রতি একবার ক্লক ইন বা আউট নিশ্চিত করে।\n4. জব বিবরণ স্ক্রিনে আজকের উপস্থিতি দেখতে পারবেন।\n\nঅ্যান্টি-ফ্রড: পাঞ্চে ম্যাপ পিন থেকে ২০০ মিটারের মধ্যে GPS লাগে। শেয়ার শুধু পোস্টার ইমেজ (কপি করা যায় এমন ডিপ লিংক নয়)।';

  @override
  String get noOnsiteJobsYet => 'এখনও কোনো অন-সাইট জব নেই';

  @override
  String get noOnsiteJobsBody =>
      'একটি গৃহীত অন-সাইট চুক্তি দরকার। ক্লায়েন্ট জব পোস্ট করার সময় উপস্থিতি কীভাবে কাজ করবে (QR বা স্ব-রিপোর্ট) বেছে নেয়।';

  @override
  String get findOnsiteJobs => 'অন-সাইট জব খুঁজুন';

  @override
  String get selectedJob => 'নির্বাচিত জব';

  @override
  String get openContract => 'চুক্তি খুলুন';

  @override
  String get attendanceTimeIn => 'ইন';

  @override
  String get attendanceTimeOut => 'আউট';

  @override
  String attendanceWorkedToday(String duration) {
    return 'আজ কাজ: $duration';
  }

  @override
  String attendancePunchTodaySummary(String punch, String duration) {
    return '$punch • আজ $duration';
  }

  @override
  String get attendanceLessThanOneMin => '১ মিনিটের কম';

  @override
  String attendanceMinutesOnly(int count) {
    return '$count মিনিট';
  }

  @override
  String attendanceHoursOnly(int count) {
    return '$countঘ';
  }

  @override
  String attendanceHoursMinutes(int hours, int minutes) {
    return '$hoursঘ $minutesমি';
  }

  @override
  String get firstDayInstructions => 'প্রথম দিনের নির্দেশ';

  @override
  String get instructionsNotAvailable => 'নির্দেশ এখনও উপলব্ধ নয়।';

  @override
  String get onboardingUseScanQrHint =>
      'সাইটে পৌঁছালে চুক্তি স্ক্রিনে Scan attendance QR ব্যবহার করুন।';

  @override
  String get noSectionDetails => 'কোনো বিভাগের বিবরণ দেওয়া হয়নি।';

  @override
  String get pleaseWaitEllipsis => 'অপেক্ষা করুন…';

  @override
  String get onboardingAcknowledgedLabel => 'আপনি এই নির্দেশ স্বীকার করেছেন';

  @override
  String get onboardingReadUnderstood => 'আমি পড়েছি এবং বুঝেছি';

  @override
  String get onboardingEditorLead =>
      'সাইটের বিবরণ, প্রবেশাধিকার ও যোগাযোগ শেয়ার করুন যাতে নিয়োগ প্রথম দিন কী করতে হবে জানে।';

  @override
  String get onboardingResendNotice =>
      'ইতিমধ্যে পাঠানো হয়েছে। আবার সংরক্ষণ ও প্রকাশ করলে ফ্রিল্যান্সারকে জানানো হবে।';

  @override
  String get addDetailsHint => 'বিবরণ যোগ…';

  @override
  String get draftSaved => 'খসড়া সংরক্ষিত';

  @override
  String get instructionsSentToFreelancer =>
      'ফ্রিল্যান্সারকে নির্দেশ পাঠানো হয়েছে';

  @override
  String get saveDraft => 'খসড়া সংরক্ষণ';

  @override
  String get publishToFreelancer => 'ফ্রিল্যান্সারকে প্রকাশ';

  @override
  String get startConversationFirstMessage =>
      'প্রথম বার্তা পাঠিয়ে কথোপকথন শুরু করুন';

  @override
  String get chatSendFailed => 'বার্তা পাঠাতে ব্যর্থ হয়েছে';

  @override
  String get failedTapToRetry => 'ব্যর্থ — পুনরায় চেষ্টা করতে ট্যাপ করুন';

  @override
  String get chatAttachment => 'সংযুক্তি';

  @override
  String get calendarYesterday => 'গতকাল';

  @override
  String get noConversationsYet => 'এখনও কোনো কথোপকথন নেই';

  @override
  String get noConversationsHint =>
      'ফ্রিল্যান্সার বা ক্লায়েন্ট প্রোফাইল থেকে চ্যাট শুরু করুন';

  @override
  String get noChatMatches => 'কোনো মিল নেই';

  @override
  String get tryDifferentSearch => 'অন্য নাম বা কীওয়ার্ড চেষ্টা করুন';

  @override
  String get myProfile => 'আমার প্রোফাইল';

  @override
  String get dashboard => 'ড্যাশবোর্ড';

  @override
  String get periodDay => 'দিন';

  @override
  String get periodWeek => 'সপ্তাহ';

  @override
  String get periodMonth => 'মাস';

  @override
  String get addDeposit => 'জমা যোগ';

  @override
  String get depositHistory => 'জমার ইতিহাস';

  @override
  String balanceWithAmount(String amount) {
    return 'ব্যালেন্স: $amount';
  }

  @override
  String get editProfileSubtitle => 'প্রোফাইল বিবরণ সম্পাদনা করুন';

  @override
  String get fullName => 'পূর্ণ নাম';

  @override
  String get enterYourName => 'আপনার নাম লিখুন';

  @override
  String get phoneNo => 'ফোন নম্বর';

  @override
  String get enterPhoneNo => 'ফোন নম্বর লিখুন';

  @override
  String get aboutYourCompany => 'আপনার কোম্পানি সম্পর্কে';

  @override
  String get aboutCompanyHint => 'ফ্রিল্যান্সারদের জন্য সংক্ষিপ্ত পরিচয়…';

  @override
  String get updating => 'আপডেট হচ্ছে...';

  @override
  String get updateProfile => 'প্রোফাইল আপডেট';

  @override
  String get basicInfo => 'মৌলিক তথ্য';

  @override
  String get professional => 'পেশাগত';

  @override
  String get address => 'ঠিকানা';

  @override
  String get enterFullAddress => 'আপনার পূর্ণ ঠিকানা লিখুন';

  @override
  String get tapSetBirthDate => 'জন্ম তারিখ সেট করতে ট্যাপ করুন';

  @override
  String ageHiddenOnProfile(int age) {
    return 'বয়স $age';
  }

  @override
  String get birthDateSaved => 'জন্ম তারিখ সংরক্ষিত';

  @override
  String get ageLabel => 'বয়স';

  @override
  String get agePrivacyHint =>
      'আপনার জন্ম তারিখ কখনো দেখানো হয় না। নিচের সুইচটি চালু করলেই কেবল আপনার বয়স পাবলিক প্রোফাইলে দেখানো হবে।';

  @override
  String get showAgeOnProfile => 'আমার প্রোফাইলে আমার বয়স দেখান';

  @override
  String get showAgeOnProfileHint =>
      'ডিফল্টভাবে বন্ধ। চালু থাকলে নিয়োগকর্তারা শুধু আপনার বয়স (পূর্ণ বছরে) দেখেন, জন্মতারিখ কখনোই নয়। এটি নিচের আপনার ব্যক্তিগত জন্মতারিখ থেকে হিসাব করা হয়।';

  @override
  String get updateRequiredTitle => 'আপডেট প্রয়োজন';

  @override
  String get updateRequiredBody =>
      'HupWorks-এর এই সংস্করণ আর সমর্থিত নয়। চালিয়ে যেতে অ্যাপটি আপডেট করুন।';

  @override
  String get updateRequiredButton => 'অ্যাপ আপডেট করুন';

  @override
  String get dateOfBirth => 'জন্ম তারিখ';

  @override
  String get profileDescription => 'প্রোফাইল বিবরণ';

  @override
  String get profileDescriptionHint => 'নিজের সম্পর্কে সংক্ষিপ্ত বিবরণ লিখুন…';

  @override
  String get yourSkills => 'আপনার দক্ষতা';

  @override
  String get skillsOptionalHint =>
      'ঐচ্ছিক — ক্লায়েন্টদের খুঁজে পেতে দক্ষতা যোগ করুন.';

  @override
  String get jobTitleHint => 'যেমন, ফ্যাক্টরি কর্মী';

  @override
  String get statPosted => 'পোস্ট করা';

  @override
  String get myJobPosts => 'আমার জব পোস্ট';

  @override
  String countTotal(int count) {
    return 'মোট $count';
  }

  @override
  String get noJobsPostedYet => 'এখনও কোনো জব পোস্ট নেই';

  @override
  String get noJobsPostedYetHint =>
      'ফ্রিল্যান্সারদের আবেদন পেতে একটি জব পোস্ট করুন।';

  @override
  String get postAJob => 'জব পোস্ট করুন';

  @override
  String get avgRating => 'গড় রেটিং';

  @override
  String get about => 'সম্পর্কে';

  @override
  String get email => 'ইমেইল';

  @override
  String ageYearsOld(int age) {
    return '$age বছর বয়সী';
  }

  @override
  String get reviewsFromClientsHint =>
      'সম্পন্ন অর্ডারের পর ক্লায়েন্টের রিভিউ এখানে দেখা যাবে।';

  @override
  String get clientProfile => 'ক্লায়েন্ট প্রোফাইল';

  @override
  String get clientNotFound => 'ক্লায়েন্ট পাওয়া যায়নি';

  @override
  String get freelancerProfile => 'ফ্রিল্যান্সার প্রোফাইল';

  @override
  String get freelancerNotFound => 'ফ্রিল্যান্সার পাওয়া যায়নি';

  @override
  String couldNotLoadProfile(String message) {
    return 'প্রোফাইল লোড করা যায়নি: $message';
  }

  @override
  String get jobsPosted => 'পোস্ট করা জব';

  @override
  String get memberSince => 'সদস্য হওয়ার তারিখ';

  @override
  String get noneYet => 'এখনও নেই';

  @override
  String get noReviewsForClientYet => 'এই ক্লায়েন্টের জন্য এখনও রিভিউ নেই।';

  @override
  String get viewServices => 'সেবা দেখুন';

  @override
  String get noActiveServiceListing => 'এখনও সক্রিয় সেবা তালিকা নেই।';

  @override
  String get favouriteList => 'সংরক্ষিত কাজ';

  @override
  String get removedFromFavourites => 'সংরক্ষণ থেকে সরানো হয়েছে';

  @override
  String get addedToFavourites => 'কাজ সংরক্ষিত হয়েছে';

  @override
  String get priceColon => 'মূল্য: ';

  @override
  String get service => 'সেবা';

  @override
  String get serviceDetails => 'সেবার বিবরণ';

  @override
  String get orderNow => 'এখনই অর্ডার';

  @override
  String errorLoadingService(String message) {
    return 'সেবা লোড করা যায়নি: $message';
  }

  @override
  String get noDescriptionAvailable => 'কোনো বিবরণ নেই।';

  @override
  String get deliveryDays => 'ডেলিভারি দিন';

  @override
  String get revisions => 'রিভিশন';

  @override
  String get unlimited => 'অসীম';

  @override
  String totalReviewsCount(int count) {
    return 'মোট $countটি রিভিউ';
  }

  @override
  String get anonymous => 'অজ্ঞাত';

  @override
  String get orderPlacedSuccess => 'অর্ডার সফলভাবে দেওয়া হয়েছে!';

  @override
  String get missingOrderDetails => 'সার্ভিস বা ফ্রিল্যান্সারের তথ্য নেই';

  @override
  String errorPlacingOrder(String message) {
    return 'অর্ডার দেওয়া যায়নি: $message';
  }

  @override
  String get writeReview => 'রিভিউ লিখুন';

  @override
  String get publishing => 'প্রকাশ হচ্ছে…';

  @override
  String get publishReview => 'রিভিউ প্রকাশ';

  @override
  String get pleaseChooseStarRating =>
      'অনুগ্রহ করে প্রথমে স্টার রেটিং বেছে নিন।';

  @override
  String get reviewYourExperience => 'আপনার অভিজ্ঞতা রিভিউ করুন';

  @override
  String get rateOverallExperience =>
      'এই বিক্রেতার সাথে আপনার সামগ্রিক অভিজ্ঞতা কেমন?';

  @override
  String get freelancerForContract => 'এই চুক্তির ফ্রিল্যান্সার';

  @override
  String get selectRating => 'রেটিং নির্বাচন';

  @override
  String get yourFeedback => 'আপনার মতামত';

  @override
  String get feedbackHint => 'কী ভালো হয়েছে বা কী উন্নতি দরকার…';

  @override
  String get uploadImageOptional => 'ছবি আপলোড (ঐচ্ছিক)';

  @override
  String get tapToAdd => 'যোগ করতে ট্যাপ';

  @override
  String get removePhoto => 'ছবি সরান';

  @override
  String get reviewAlreadySubmitted =>
      'আপনি ইতিমধ্যে এই অর্ডারের রিভিউ জমা দিয়েছেন।';

  @override
  String couldNotPublishReview(String message) {
    return 'রিভিউ প্রকাশ করা যায়নি: $message';
  }

  @override
  String couldNotOpenPicker(String message) {
    return 'পিকার খোলা যায়নি: $message';
  }

  @override
  String get mapMovePinJob => 'কাজের স্থান চিহ্নিত করতে মানচিত্র সরান।';

  @override
  String get mapMovePinProfile => 'আপনার স্থান চিহ্নিত করতে মানচিত্র সরান।';

  @override
  String get mapUseThisLocation => 'এই অবস্থান ব্যবহার করুন';

  @override
  String mapAddressLookupFailed(String message) {
    return 'ঠিকানা খোঁজা ব্যর্থ: $message';
  }

  @override
  String get mapNoAddressForPoint =>
      'এই বিন্দুর ঠিকানা পড়া যায়নি। মানচিত্র সরিয়ে দেখুন।';

  @override
  String get mapNoCityCountryFound =>
      'শহর বা দেশ পাওয়া যায়নি। আরও জুম ইন করুন।';

  @override
  String get pickLocationOnMap => 'মানচিত্রে অবস্থান বেছে নিন';

  @override
  String get mapPinConfirmHint => 'পিন আপনার স্থানে রাখুন, তারপর নিশ্চিত করুন।';

  @override
  String get mapOrType => 'মানচিত্র বা টাইপ';

  @override
  String get supportCommonQuestions => 'সাধারণ প্রশ্ন';

  @override
  String get supportLiveChat => 'লাইভ চ্যাট';

  @override
  String get supportProfileLoadFailed =>
      'সাপোর্ট চ্যাটের জন্য প্রোফাইল লোড করা যায়নি।';

  @override
  String get supportLiveChatNotConfigured =>
      'লাইভ চ্যাট এখনও কনফিগার করা হয়নি।';

  @override
  String get supportTawkEnvHint =>
      '.env-এ TAWK_DIRECT_CHAT_LINK (এবং প্রয়োজনে TAWK_DIRECT_CHAT_LINK_BN) যোগ করুন। Tawk ড্যাশবোর্ডে প্রতিটি উইজেটের ভাষা সেট করুন। প্রথম ট্যাবে FAQ উপলব্ধ।';

  @override
  String get supportNoQuestionsYet => 'এখনও কোনো প্রশ্ন নেই।';

  @override
  String get supportStillNeedHelp =>
      'আরও সাহায্য দরকার? আমাদের সাথে চ্যাট করুন';

  @override
  String get pleaseEnterValidAmount => 'সঠিক পরিমাণ লিখুন';

  @override
  String get depositSubmittedSuccess => 'জমা সফলভাবে জমা দেওয়া হয়েছে!';

  @override
  String get submitting => 'জমা দেওয়া হচ্ছে...';

  @override
  String get submit => 'জমা দিন';

  @override
  String get noDepositHistory => 'কোনো জমার ইতিহাস নেই';

  @override
  String get enterAmount => 'পরিমাণ লিখুন';

  @override
  String get creditOrDebitCard => 'ক্রেডিট বা ডেবিট কার্ড';

  @override
  String get processingOrder => 'আমরা আপনার\nঅর্ডার প্রক্রিয়া করছি';

  @override
  String get stayTuned => 'অপেক্ষা করুন...';

  @override
  String get chooseYourAction => 'আপনার কাজ বেছে নিন';

  @override
  String get openGallery => 'গ্যালারি খুলুন';

  @override
  String get openFile => 'ফাইল খুলুন';

  @override
  String get congratulations => 'অভিনন্দন!';

  @override
  String get profileSetupCompleteBody =>
      'আপনার প্রোফাইল সফলভাবে সম্পন্ন। লাইভ হওয়ার পর আরও পরিবর্তন করতে পারবেন।';

  @override
  String get cancelJobConfirmTitle => 'আপনি কি নিশ্চিত\nজব পোস্ট বাতিল করবেন!';

  @override
  String get noLabel => 'না';

  @override
  String get yesLabel => 'হ্যাঁ';

  @override
  String get cancelOrderWhy => 'আপনি অর্ডার কেন বাতিল করছেন?';

  @override
  String get enterReason => 'কারণ লিখুন';

  @override
  String get confirm => 'নিশ্চিত';

  @override
  String get reviewSuccessTitle => 'সফল';

  @override
  String get reviewSuccessBody => 'ধন্যবাদ, আপনার রিভিউ প্রকাশিত হয়েছে';

  @override
  String get gotIt => 'বুঝেছি!';

  @override
  String get transferTo => 'স্থানান্তর';

  @override
  String get account => 'অ্যাকাউন্ট';

  @override
  String get orderCompleted => 'অর্ডার সম্পন্ন';

  @override
  String get detailsLabel => 'বিবরণ';

  @override
  String get profileUpdatedShort => 'প্রোফাইল আপডেট!';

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
  String get orderDetailsTitle => 'Order Details';

  @override
  String orderIdHash(String id) {
    return 'Order ID #$id';
  }

  @override
  String get sellerColon => 'Seller:';

  @override
  String get clientColon => 'Client:';

  @override
  String get labelTitle => 'Title';

  @override
  String get labelServiceInfo => 'Service Info';

  @override
  String get labelDuration => 'Duration';

  @override
  String get labelStatus => 'Status';

  @override
  String get labelRevisions => 'Revisions';

  @override
  String get orderSummary => 'Order Summary';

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
      'Could not open review (missing seller).';

  @override
  String get sellerSubmittedDelivery => 'Seller submitted delivery';

  @override
  String get yourDelivery => 'Your delivery';

  @override
  String get deliveredCalloutBody =>
      'Review what they sent. When you are happy with the result, tap Mark job complete below to close the order. To chat with the seller, use the ⋮ menu at the top.';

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
  String get onboardingAwaitingAck => 'Awaiting ack';

  @override
  String get theSeller => 'the seller';

  @override
  String get roleSeller => 'Seller';

  @override
  String get roleClient => 'Client';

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
  String get instructionsReadyTap => 'Instructions ready — tap to read';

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
  String get closeJob => 'Close Job';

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
  String get workersNeeded => 'Workers needed';

  @override
  String workersNeededCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন ফ্রিল্যান্সার প্রয়োজন',
    );
    return '$_temp0';
  }

  @override
  String get openHiringNoLimit => 'উন্মুক্ত নিয়োগ — কোনো নির্দিষ্ট সীমা নেই';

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
  String get invalidBudgetAmount => 'একটি সঠিক বাজেট পরিমাণ লিখুন';

  @override
  String get budgetMaxBelowMin =>
      'সর্বোচ্চ বাজেট সর্বনিম্নের সমান বা তার বেশি হতে হবে';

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
      'ঐচ্ছিক কাজের দিন ও সময় (যেমন ০৬:০০–১৫:০০)। উপস্থিতির শিফট উইন্ডো (±১ ঘণ্টা গ্রেস)। খালি থাকলে UTC ক্যালেন্ডার দিন ব্যবহার হয়।';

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
  String get workersLabel => 'Workers';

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
    return 'Accept $name\'s offer ($price)? The job stays open so you can hire more freelancers until you close it.';
  }

  @override
  String hireConfirmFillsAll(String name, String price, int filled, int cap) {
    return 'Accept $name\'s offer ($price)? This fills your last hire spot ($filled of $cap). The job will close to new applicants. Other applications stay on your list as pending — reject them only if you do not want them.';
  }

  @override
  String hireConfirmRemaining(
      String name, String price, int remaining, int filled, int cap) {
    return 'Accept $name\'s offer ($price)? After this hire you will have $remaining more open spots ($filled of $cap filled). Other pending applications stay open.';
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
  String get attendanceQrShort => 'QR';

  @override
  String get attendanceLocationRequired =>
      'আপনি কাজের স্থানে আছেন কিনা যাচাই করতে লোকেশন চালু করুন।';

  @override
  String get attendanceJobSiteNotSet => 'কাজের স্থান সেট করা নেই';

  @override
  String get attendanceTooFarFromSite =>
      'উপস্থিতি নথি করতে আপনাকে কাজের স্থানে থাকতে হবে। কাছে গিয়ে আবার চেষ্টা করুন।';

  @override
  String get attendanceOutsideShiftWindow => 'শিফট উইন্ডোর বাইরে';

  @override
  String get attendanceShiftAlreadyComplete =>
      'এই শিফটের উপস্থিতি ইতিমধ্যে সম্পন্ন';

  @override
  String get attendanceShiftAlreadyCompleteMessage =>
      'আপনি এই শিফটে ইতিমধ্যে ইন ও আউট ক্লক করেছেন।';

  @override
  String get attendanceAlreadyCheckedInThisShift =>
      'এই শিফটে ইতিমধ্যে চেক ইন করা হয়েছে';

  @override
  String get attendanceAlreadyCheckedInThisShiftMessage =>
      'আপনি এই শিফটে ইতিমধ্যে চেক ইন করেছেন।';

  @override
  String get attendanceAlreadyClockedOutThisShift =>
      'এই শিফটে ইতিমধ্যে ক্লক আউট করা হয়েছে';

  @override
  String get alreadyCheckedInThisShift => 'এই শিফটে ইতিমধ্যে চেক ইন করা হয়েছে';

  @override
  String get readyForShiftCheckIn => 'শিফট চেক-ইনের জন্য প্রস্তুত';

  @override
  String get notClockedInThisShift => 'এই শিফটে এখনও ক্লক ইন করেননি';

  @override
  String get attendanceQrOnceShiftHint =>
      'এই কাজে শিফট প্রতি একবার চেক-ইন স্ক্যান লাগে (ক্লক-আউট নেই)।';

  @override
  String get checkInForThisShift => 'এই শিফটের জন্য চেক ইন';

  @override
  String get jobSitePinRequiredForQr =>
      'QR উপস্থিতির জন্য মানচিত্রে কাজের স্থান পিন করুন';

  @override
  String get jobSitePinRequiredTitle => 'কাজের স্থানের পিন প্রয়োজন';

  @override
  String get jobSitePinRequiredBody =>
      'QR উপস্থিতি শুধু সাইটে কাজ করে। QR দেখানোর আগে এই কাজের জন্য মানচিত্রে একটি পিন সেট করুন।';

  @override
  String get setMapPin => 'ম্যাপ পিন সেট করুন';

  @override
  String get jobSitePinPickerTitle => 'কাজের স্থানের পিন';

  @override
  String get pinOnMap => 'মানচিত্রে পিন করুন';

  @override
  String get changeMapPin => 'ম্যাপ পিন পরিবর্তন';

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
      'লোড হতে বেশি সময় লাগছে। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get chatLoadFailedHint =>
      'আপনার কথোপকথন লোড করা যায়নি। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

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
      'Enter your own amount if you want to bid differently from the client\'s budget.';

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
  String get enterYourBid => 'Enter your bid';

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
  String get deliverOrderTitle => 'Deliver Order';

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
  String get bidOfferLabel => 'Bid Offer';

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
  String get proposalCaps => 'PROPOSAL';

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
      'স্কিল ও দূরত্বের নিয়ম সংরক্ষণ করুন। মিল থাকা কাজ পোস্ট হলে আমরা জানাব।';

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
  String get tapSetBirthDateRequired =>
      'জন্ম তারিখ সেট করতে ট্যাপ করুন (আবশ্যক)';

  @override
  String ageBirthDateStaysPrivate(int age) {
    return 'বয়স $age (জন্ম তারিখ গোপন থাকে)';
  }

  @override
  String get pleaseSetDateOfBirth => 'অনুগ্রহ করে আপনার জন্ম তারিখ সেট করুন';

  @override
  String get pleaseUploadClearProfilePhoto =>
      'অনুগ্রহ করে একটি স্পষ্ট প্রোফাইল ছবি আপলোড করুন';

  @override
  String get pleaseUploadIdSelfie =>
      'অনুগ্রহ করে আইডি ধরে একটি সেলফি আপলোড করুন';

  @override
  String get leaveSetupTitle => 'সেটআপ ছেড়ে যাবেন?';

  @override
  String get leaveSetupMessage => 'পরে আবার লগ ইন করে চালিয়ে যেতে পারবেন।';

  @override
  String get requiredDetails => 'আবশ্যক তথ্য';

  @override
  String get requiredDetailsHint =>
      'চাকরির শিরোনাম ও বয়স ক্লায়েন্টদের আপনার প্রোফাইলে আস্থা দিতে সাহায্য করে। আপনার নাম সাইনআপ থেকে আসে।';

  @override
  String get ageDateOfBirth => 'বয়স / জন্ম তারিখ';

  @override
  String get ageShownBirthPrivate =>
      'আপনার বয়স প্রোফাইলে দেখানো হয়। জন্ম তারিখ গোপন থাকে।';

  @override
  String get optionalDetails => 'ঐচ্ছিক তথ্য';

  @override
  String get optionalDetailsHint =>
      'এগুলো এড়িয়ে যেতে পারেন এবং পরে প্রোফাইল সম্পাদনায় পূরণ করতে পারেন।';

  @override
  String get profilePhotoGuidelineHint =>
      'সামনের দিক থেকে স্পষ্ট ছবি যাচাইকরণে সাহায্য করে। সাদা পটভূমি পছন্দনীয়।';

  @override
  String get photoDoLabel => 'করুন: সামনের মুখ, পরিষ্কার পটভূমি';

  @override
  String get photoDontLabel => 'করবেন না: পাশের দৃশ্য / চশমা';

  @override
  String get photoTipFaceCamera =>
      'সরাসরি ক্যামেরার দিকে তাকান (পাশের দৃশ্য নয়)';

  @override
  String get photoTipBackground => 'সাদা/সাধারণ পটভূমি, সমান আলো';

  @override
  String get photoTipNoAccessories => 'সানগ্লাস, টুপি বা ভারী ফিল্টার নয়';

  @override
  String get photoTipShoulders => 'কাঁধ দৃশ্যমান; শুধু একজন ব্যক্তি';

  @override
  String get identityVerification => 'পরিচয় যাচাইকরণ';

  @override
  String get identityVerificationSetupHint =>
      'মুখের পাশে সরকারি আইডি ধরে একটি সেলফি আপলোড করুন। অ্যাডমিন প্রোফাইল ছবি থেকে আলাদাভাবে মুখ+আইডি পর্যালোচনা করবে — প্রতিটি গৃহীত না হওয়া পর্যন্ত “মুলতবি” দেখাবে।';

  @override
  String get idDoLabel => 'করুন: মুখ + আইডি স্পষ্ট';

  @override
  String get idDontLabel => 'করবেন না: আইডি ঢাকা / ঝলক';

  @override
  String get idTipHoldNextToFace =>
      'মুখের পাশে আইডি ধরুন — দুটোই সম্পূর্ণ দৃশ্যমান';

  @override
  String get idTipGoodLighting => 'ভালো আলো; আইডিতে ঝলক এড়ান';

  @override
  String get idTipFourCorners => 'আইডির চারটি কোণ দৃশ্যমান; আঙুল শুধু কিনারায়';

  @override
  String get idTipNoAccessories => 'টুপি, সানগ্লাস বা ফিল্টার নয়';

  @override
  String get uploadIdFaceSelfie => 'আইডি + মুখের সেলফি আপলোড';

  @override
  String get submittedPendingAdminReview =>
      'জমা দেওয়া হয়েছে — অ্যাডমিন পর্যালোচনা মুলতবি';

  @override
  String get updateAndSubmitForReview => 'আপডেট ও পর্যালোচনার জন্য জমা দিন';

  @override
  String get submitForReview => 'পর্যালোচনার জন্য জমা দিন';

  @override
  String get faceIdPendingHint =>
      'মুখ+আইডি জমা হয়েছে কিন্তু এখনও গৃহীত হয়নি (গৃহীত হলে +৫০ পয়েন্ট)। প্রোফাইল ছবি আলাদাভাবে পর্যালোচনা হয়।';

  @override
  String get faceIdVerifiedHint =>
      'মুখ+আইডি গৃহীত। এই সেলফি বদলালে শুধু মুখ+আইডি পর্যালোচনা রিসেট হয়।';

  @override
  String get selfieWithId => 'আইডিসহ সেলফি';

  @override
  String get selfieWithIdHint =>
      'মুখের পাশে সরকারি আইডি ধরুন। অ্যাডমিন পরে পর্যালোচনা করবে।';

  @override
  String get yourSubmittedPhoto => 'আপনার জমা দেওয়া ছবি';

  @override
  String get newPhotoSelectedTapToChange =>
      'নতুন ছবি নির্বাচিত — বদলাতে ট্যাপ করুন';

  @override
  String get tapToChangePhoto => 'ছবি বদলাতে ট্যাপ করুন';

  @override
  String trustScoreSubtitle(int score) {
    return '$score/১০০ ট্রাস্ট স্কোর';
  }

  @override
  String get fullyVerified => 'সম্পূর্ণ যাচাইকৃত';

  @override
  String get awaitingAdminReview => 'অ্যাডমিন পর্যালোচনা মুলতবি';

  @override
  String get completeVerification => 'যাচাইকরণ সম্পূর্ণ করুন';

  @override
  String get verificationScoreHint =>
      'প্রোফাইল ছবি ও মুখ+আইডি আলাদাভাবে পর্যালোচনা হয় (প্রতিটিতে ৫০ পয়েন্ট)।';

  @override
  String get profilePhotoLabel => 'প্রোফাইল ছবি';

  @override
  String get faceIdSelfieLabel => 'মুখ + আইডি সেলফি';

  @override
  String get acceptedByAdmin => 'অ্যাডমিন কর্তৃক গৃহীত';

  @override
  String get rejectedPleaseUpdatePhoto => 'প্রত্যাখ্যাত — ছবি আপডেট করুন';

  @override
  String get rejectedPleaseUpdateSelfie => 'প্রত্যাখ্যাত — সেলফি আপডেট করুন';

  @override
  String get submittedAwaitingAdmin => 'জমা দেওয়া হয়েছে — অ্যাডমিন অপেক্ষমাণ';

  @override
  String get notUploadedYet => 'এখনও আপলোড হয়নি';

  @override
  String get statusVerified => 'যাচাইকৃত';

  @override
  String get notVerified => 'যাচাইকৃত নয়';

  @override
  String get uploadFileOrImage => 'ফাইল বা ছবি আপলোড করুন';

  @override
  String get tapToAttachFile => 'ফাইল সংযুক্ত করতে ট্যাপ করুন';

  @override
  String get describeDeliveryDetails => 'আপনার ডেলিভারি বিস্তারিত বর্ণনা করুন';

  @override
  String get enterDeliveryDetailsHint => 'ডেলিভারির বিবরণ লিখুন...';

  @override
  String get filterJobs => 'কাজ ফিল্টার করুন';

  @override
  String get matchJobsWithSkills => 'এই স্কিল দিয়ে ট্যাগ করা কাজ মিলান।';

  @override
  String get searchJobTitleHint => 'কাজের শিরোনাম খুঁজুন...';

  @override
  String get onSiteOnly => 'শুধু অন-সাইট';

  @override
  String get clearAll => 'সব মুছুন';

  @override
  String jobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি কাজ',
      one: '১টি কাজ',
    );
    return '$_temp0';
  }

  @override
  String get noOpenJobsRightNow => 'এখন কোনো খোলা কাজ নেই';

  @override
  String get noOpenJobsRightNowHint =>
      'আবার চেক করুন, অথবা মিল থাকা কাজ পোস্ট হলে জানতে একটি জব অ্যালার্ট সেট করুন।';

  @override
  String get noJobsMatchFilters => 'আপনার ফিল্টারের সাথে কোনো কাজ মিলছে না';

  @override
  String get tryAdjustingFilters =>
      'ক্যাটাগরি, কাজের ধরন, দূরত্ব বা রিমোট সমন্বয় করে দেখুন।';

  @override
  String get leaveDeliveryDraftTitle => 'ড্রাফট রেখে চলে যাবেন?';

  @override
  String get leaveDeliveryDraftMessage =>
      'চলে গেলে আপনার ডেলিভারি বার্তা ও সংযুক্তি সংরক্ষিত হবে না।';

  @override
  String get leaveAnyway => 'চলে যান';

  @override
  String get keepEditing => 'সম্পাদনা চালিয়ে যান';

  @override
  String get chooseFile => 'ফাইল বেছে নিন';

  @override
  String get attachmentTooLarge => 'ফাইল ১ জিবি সীমা ছাড়িয়ে গেছে';

  @override
  String get searchApplicationsHint => 'কাজের শিরোনাম দিয়ে খুঁজুন...';

  @override
  String get statusWithdrawn => 'প্রত্যাহার';

  @override
  String get withdrawApplication => 'প্রত্যাহার';

  @override
  String get withdrawApplicationTitle => 'আবেদন প্রত্যাহার করবেন?';

  @override
  String get withdrawApplicationConfirmBody =>
      'নিয়োগকর্তা আর এটি মুলতবি অফার হিসেবে দেখবেন না। পরে আবার আবেদন করতে পারবেন।';

  @override
  String get applicationWithdrawn => 'আবেদন প্রত্যাহার করা হয়েছে';

  @override
  String get noFilteredApplications => 'কোনো আবেদন মিলছে না';

  @override
  String get noFilteredApplicationsHint =>
      'অন্য স্ট্যাটাস চেষ্টা করুন বা অনুসন্ধান মুছুন।';

  @override
  String get trustScoreLabel => 'ট্রাস্ট';

  @override
  String get genderLabel => 'লিঙ্গ';

  @override
  String get notificationMissingLink => 'এই নোটিফিকেশনে কোনো লিংকড আইটেম নেই।';

  @override
  String get notificationUnableToOpen => 'এই নোটিফিকেশন খোলা যায়নি।';

  @override
  String notificationOpenFailed(String detail) {
    return 'খোলা যায়নি: $detail';
  }

  @override
  String get notificationContractUnavailable => 'কন্ট্রাক্ট আর উপলব্ধ নেই।';

  @override
  String get notificationApplicationUnavailable => 'আবেদন আর উপলব্ধ নেই।';

  @override
  String get notificationJobNotFound => 'জব পোস্ট পাওয়া যায়নি।';

  @override
  String get noFavouritesYetHint =>
      'খোলা কাজ ব্রাউজ করুন এবং বুকমার্ক ট্যাপ করে এখানে সংরক্ষণ করুন।';

  @override
  String get noNotificationsHint =>
      'কাজ, কন্ট্রাক্ট ও বার্তার আপডেট এখানে দেখাবে।';

  @override
  String get noJobAlertsYet => 'এখনও কোনো জব অ্যালার্ট নেই';

  @override
  String get totalOrders => 'মোট অর্ডার';

  @override
  String get employerVerification => 'নিয়োগকর্তা যাচাইকরণ';

  @override
  String get employerVerifyUpgradeHint =>
      'চাকরি পোস্ট করতে নিয়োগকর্তা যাচাই বাধ্যতামূলক। ব্যক্তিগত আইডি বা কোম্পানি নথি দিয়ে যাচাই করুন; অ্যাডমিন অনুমোদন করলে আপনি চাকরি পোস্ট করতে পারবেন এবং যাচাইকৃত ব্যাজ পাবেন।';

  @override
  String get chooseVerificationPath => 'যাচাইয়ের পথ বেছে নিন';

  @override
  String get personalIdPath => 'ব্যক্তিগত আইডি';

  @override
  String get companyDocPath => 'কোম্পানি';

  @override
  String get companyDetails => 'কোম্পানির বিবরণ';

  @override
  String get companyName => 'কোম্পানির নাম';

  @override
  String get companyNameHint => 'আইনি বা বাণিজ্যিক নাম';

  @override
  String get companyRegistrationOptional => 'নিবন্ধন নম্বর (ঐচ্ছিক)';

  @override
  String get companyRegistrationHint => 'KvK / CR / ট্যাক্স আইডি';

  @override
  String get companyWebsiteOptional => 'ওয়েবসাইট (ঐচ্ছিক)';

  @override
  String get companyDocUploadTitle => 'কোম্পানি নিবন্ধন নথি';

  @override
  String get companyDocUploadHint =>
      'ব্যবসায়িক নিবন্ধন সার্টিফিকেটের স্পষ্ট ছবি আপলোড করুন।';

  @override
  String get uploadCompanyDoc => 'কোম্পানি নথি আপলোড';

  @override
  String get pleaseUploadCompanyDoc => 'কোম্পানি নিবন্ধন নথি আপলোড করুন';

  @override
  String get pleaseEnterCompanyName => 'কোম্পানির নাম লিখুন';

  @override
  String get completeProfileToPostJob =>
      'চাকরি পোস্ট করতে প্রোফাইল সম্পূর্ণ করুন';

  @override
  String get completeProfileToPostJobHint =>
      'ফ্রিল্যান্সাররা যেন আপনার তালিকা বিশ্বাস করতে পারে সেজন্য এগুলো যোগ করুন।';

  @override
  String get employerStandingNew => 'নতুন নিয়োগকর্তা';

  @override
  String get employerStandingActive => 'সক্রিয় নিয়োগকর্তা';

  @override
  String get employerStandingTrusted => 'বিশ্বস্ত নিয়োগকর্তা';

  @override
  String get employerStandingEstablished => 'প্রতিষ্ঠিত নিয়োগকর্তা';

  @override
  String employerStandingHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সম্পন্ন পেইড হায়ার',
      one: '১টি সম্পন্ন পেইড হায়ার',
      zero: 'এখনও কোনো সম্পন্ন পেইড হায়ার নেই',
    );
    return '$_temp0';
  }

  @override
  String get verifiedEmployer => 'যাচাইকৃত নিয়োগকর্তা';

  @override
  String get deleteAccount => 'অ্যাকাউন্ট মুছুন';

  @override
  String get deleteAccountSubtitle => 'প্রোফাইল ও ডেটা স্থায়ীভাবে সরান';

  @override
  String get deleteAccountConfirmTitle => 'অ্যাকাউন্ট মুছবেন?';

  @override
  String get deleteAccountConfirmBody =>
      'এটি পূর্বাবস্থায় ফেরানো যাবে না। আপনার খোলা কাজ ও চুক্তি বাতিল হবে। নিশ্চিত করতে DELETE টাইপ করুন।';

  @override
  String get deleteAccountConfirmHint => 'DELETE টাইপ করুন';

  @override
  String get deleteAccountConfirmAction => 'চিরতরে মুছুন';

  @override
  String get deleteAccountSuccess => 'আপনার অ্যাকাউন্ট মুছে ফেলা হয়েছে।';

  @override
  String get deleteAccountMismatch => 'নিশ্চিত করতে ঠিক DELETE টাইপ করুন।';

  @override
  String get supportEmail => 'সাপোর্ট ইমেইল';

  @override
  String supportEmailSubtitle(String email) {
    return '$email-এ ইমেইল করুন';
  }

  @override
  String get supportEmailCopied => 'সাপোর্ট ইমেইল ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String get supportEmailOpenFailed =>
      'ইমেইল অ্যাপ খোলা যায়নি। ঠিকানা কপি করা হয়েছে।';

  @override
  String get settingsProfilePhotoHint =>
      'স্পষ্ট সামনের ছবি — অ্যাডমিন আলাদাভাবে পর্যালোচনা করে';

  @override
  String get settingsPhotoStatusPending => 'অ্যাডমিন পর্যালোচনায় অপেক্ষমাণ';

  @override
  String get settingsPhotoStatusRejected =>
      'প্রত্যাখ্যাত — নতুন ছবি আপলোড করুন';

  @override
  String get settingsPhotoStatusVerified => 'ছবি যাচাইকৃত';

  @override
  String get settingsPhotoStatusUnverified => 'এখনও পর্যালোচনার জন্য জমা হয়নি';

  @override
  String get settingsVerificationSubtitle =>
      'যাচাইকৃত ব্যাজের জন্য আইডি নথি আপলোড করুন';

  @override
  String get faqDiffMessagesQ => 'Messages এবং Help & Support-এর পার্থক্য কী?';

  @override
  String get faqDiffMessagesA =>
      'Messages দিয়ে নিয়োগকর্তা বা ফ্রিল্যান্সারদের সাথে কাজ নিয়ে চ্যাট করেন। Help & Support দিয়ে অ্যাকাউন্ট বা প্রযুক্তিগত সমস্যার জন্য HupWorks টিমের সাথে যোগাযোগ করেন।';

  @override
  String get faqResetPasswordQ => 'পাসওয়ার্ড কীভাবে রিসেট করব?';

  @override
  String get faqResetPasswordA =>
      'লগইন স্ক্রিনে Forgot Password ট্যাপ করে ইমেইল দিন। HupWorks থেকে রিসেট লিঙ্কের জন্য ইনবক্স চেক করুন।';

  @override
  String get faqUpdateProfileQ => 'প্রোফাইল কীভাবে আপডেট করব?';

  @override
  String get faqUpdateProfileA =>
      'মেনু (প্রোফাইল আইকন) → My Profile খুলুন। সেখান থেকে নাম, ছবি ও অন্যান্য তথ্য আপডেট করতে পারবেন।';

  @override
  String get faqPostJobQ => 'কীভাবে একটি কাজ পোস্ট করব?';

  @override
  String get faqPostJobA =>
      'নিয়োগকর্তা হোম স্ক্রিন থেকে Post a Job ব্যবহার করুন। শিরোনাম, ক্যাটাগরি, লোকেশন, বাজেট ও প্রয়োজনীয়তা পূরণ করে পাবলিশ করুন।';

  @override
  String get faqTrackOrderQ => 'অর্ডার কীভাবে ট্র্যাক করব?';

  @override
  String get faqTrackOrderA =>
      'Orders ট্যাবে সক্রিয়, অপেক্ষমাণ ও সম্পন্ন কাজ দেখুন। বিস্তারিত, ডেলিভারি স্ট্যাটাস ও চ্যাটের জন্য একটি অর্ডারে ট্যাপ করুন।';

  @override
  String get faqMessageSellerQ => 'ফ্রিল্যান্সারকে কীভাবে মেসেজ করব?';

  @override
  String get faqMessageSellerA =>
      'অর্ডার বা জব অফার খুলে Message ব্যবহার করুন, অথবা Messages ট্যাবে সব কথোপকথন দেখুন।';

  @override
  String get faqReportSellerQ => 'ফ্রিল্যান্সারকে কীভাবে রিপোর্ট করব?';

  @override
  String get faqReportSellerA =>
      'চ্যাট, চুক্তি বা ফ্রিল্যান্সার প্রোফাইল খুলে Report ট্যাপ করুন। কারণ বেছে নিন, বিবরণ দিন এবং জমা দিন। জরুরি সমস্যায় সাপোর্ট লাইভ চ্যাটও শুরু করুন।';

  @override
  String get faqPaymentsClientQ => 'পেমেন্ট কীভাবে কাজ করে?';

  @override
  String get faqPaymentsClientA =>
      'পেমেন্ট অ্যাপের বাইরে হয় (নগদ, ব্যাংক বা স্থানীয় ই-ওয়ালেট)। কাজ বা চ্যাটে পরিমাণে সম্মত হোন, কাজ শেষে সরাসরি ফ্রিল্যান্সারকে পরিশোধ করুন।';

  @override
  String get faqReportClientQ => 'নিয়োগকর্তা বা কাজ কীভাবে রিপোর্ট করব?';

  @override
  String get faqReportClientA =>
      'কাজ, চুক্তি, নিয়োগকর্তা প্রোফাইল বা চ্যাট খুলে রিপোর্ট (ফ্ল্যাগ) আইকনে ট্যাপ করুন। কারণ বেছে নিন, বিবরণ দিন এবং জমা দিন।';

  @override
  String get faqApplyJobQ => 'কাজে কীভাবে আবেদন করব?';

  @override
  String get faqApplyJobA =>
      'Find Jobs-এ যান, একটি তালিকা খুলুন এবং মূল্য ও বিবরণসহ অফার পাঠান। নিয়োগকর্তা গ্রহণ করে অর্ডার শুরু করতে পারেন।';

  @override
  String get faqGetPaidQ => 'কীভাবে পেমেন্ট পাব?';

  @override
  String get faqGetPaidA =>
      'HupWorks টাকা ধরে রাখে বা স্থানান্তর করে না। কাজ শেষে সম্মত পরিমাণ অনুযায়ী সরাসরি নিয়োগকর্তার কাছ থেকে পেমেন্ট নিন।';

  @override
  String get faqAttendanceQ => 'উপস্থিতি চেক-ইন কীভাবে কাজ করে?';

  @override
  String get faqAttendanceA =>
      'প্রোফাইল মেনু → Attendance। জব সাইটে নিয়োগকর্তার QR স্ক্যান করুন (সব নিয়োগপ্রাপ্ত কর্মী একই কোড ব্যবহার করে)। প্রত্যেকে শিফট প্রতি একবার ইন ও আউট করতে পারে। জব পিন থেকে ২০০ মিটারের মধ্যে থাকতে হবে। QR পোস্টার শেয়ার শুধু ইমেজ — ডিপ লিংক কপি করা যায় না।';

  @override
  String get pleasePinJobSite =>
      'মানচিত্রে কাজের স্থান পিন করুন। QR উপস্থিতি শুধু সেই স্থানে কাজ করে।';

  @override
  String get setSitePin => 'সাইট পিন সেট করুন';

  @override
  String get attendancePinSiteToUseQr =>
      'QR উপস্থিতি ব্যবহারের আগে মানচিত্রে পিন সেট করুন। কর্মীরা শুধু সেই পিনের ২০০ মিটারের মধ্যে ক্লক ইন করতে পারবে।';

  @override
  String get attendanceLocationCheckHint =>
      'রেকর্ড করার আগে HupWorks যাচাই করে যে আপনি কাজের স্থানে আছেন।';

  @override
  String get attendanceLocationDenied =>
      'কাজের স্থানে ক্লক ইন করতে লোকেশন অনুমতি দরকার।';

  @override
  String get attendanceLocationDeniedForever =>
      'লোকেশন অনুমতি বন্ধ আছে। ক্লক ইন করতে সেটিংসে চালু করুন।';

  @override
  String get attendanceLocationServicesOff =>
      'কাজের স্থানে ক্লক ইন করতে লোকেশন সার্ভিস চালু করুন।';

  @override
  String get attendanceNoSitePin =>
      'এই কাজের এখনো কোনো সাইট পিন নেই। ক্লায়েন্টকে মানচিত্রে স্থান সেট করতে বলুন।';

  @override
  String get attendanceShareQrSubject => 'HupWorks উপস্থিতি QR';

  @override
  String get attendanceShareQrCaption => 'কাজের স্থানে HupWorks-এ স্ক্যান করুন';

  @override
  String attendanceShareQrMessage(String job) {
    return 'এই QR প্রিন্ট করে \"$job\" এ পোস্ট করুন। নিয়োগপ্রাপ্ত কর্মীরা সাইটে থেকে HupWorks-এ স্ক্যান করবে।';
  }

  @override
  String get chatPrivacyTitle => 'কে আপনাকে বার্তা পাঠাতে পারবে';

  @override
  String get chatPrivacySubtitle =>
      'কোন প্রোফাইল নতুন চ্যাট শুরু করতে পারবে তা বেছে নিন। এতে স্প্যাম ও অবাঞ্ছিত বার্তা কমে।';

  @override
  String get chatPrivacyAnyone => 'যে কেউ';

  @override
  String get chatPrivacyAnyoneHint =>
      'যেকোনো প্রোফাইল আপনার সাথে নতুন চ্যাট শুরু করতে পারবে।';

  @override
  String get chatPrivacyVerified => 'শুধু যাচাইকৃত প্রোফাইল';

  @override
  String get chatPrivacyVerifiedHint =>
      'শুধু যাদের পরিচয় যাচাই হয়েছে তারা নতুন চ্যাট শুরু করতে পারবে।';

  @override
  String get chatPrivacyConnections => 'যাদের সাথে কাজ করেছি';

  @override
  String get chatPrivacyConnectionsHint =>
      'শুধু যাদের সাথে ইতিমধ্যে আবেদন বা চুক্তি আছে।';

  @override
  String get chatPrivacyNobody => 'নতুন বার্তা নয়';

  @override
  String get chatPrivacyNobodyHint =>
      'নতুন কেউ চ্যাট শুরু করতে পারবে না। আগের কথোপকথন ও চালু চুক্তি খোলা থাকবে।';

  @override
  String get chatPrivacySaved => 'বার্তার পছন্দ সংরক্ষিত হয়েছে';

  @override
  String get chatPrivacyDeniedNobody => 'এই ব্যক্তি নতুন বার্তা নিচ্ছেন না।';

  @override
  String get chatPrivacyDeniedVerified =>
      'এই ব্যক্তি শুধু যাচাইকৃত প্রোফাইল থেকে বার্তা নেন।';

  @override
  String get chatPrivacyDeniedConnections =>
      'এই ব্যক্তি শুধু যাদের সাথে আগে কাজ করেছেন তাদের বার্তা নেন।';

  @override
  String get platformShareTitle => 'আপনার অংশ';

  @override
  String get platformShareMenuSubtitle => 'আপনার মধ্য দিয়ে চলা কাজ দেখুন';

  @override
  String get platformShareHeadline =>
      'প্ল্যাটফর্ম যে কাজ নিয়ে চলে, তার মধ্যে আপনার অংশ দেখুন।';

  @override
  String get platformShareSellerNote =>
      'আপনি যে শিফট শেষ করেছেন সেগুলো থেকে গণনা করা।';

  @override
  String get platformShareClientNote =>
      'আপনি যে শিফট নিয়োগ করেছেন এবং সম্পন্ন হিসেবে চিহ্নিত করেছেন সেগুলো থেকে গণনা করা।';

  @override
  String get platformShareOfCompletedWork => 'সম্পন্ন কাজের';

  @override
  String get platformShareShifts => 'সম্পন্ন শিফট';

  @override
  String get platformShareHours => 'গৃহীত ঘণ্টা';

  @override
  String get platformShareValue => 'সম্পন্ন কাজ';

  @override
  String platformShareCountOf(String yours, String total) {
    return '$total-এর মধ্যে $yours';
  }

  @override
  String get platformShareEmpty =>
      'প্ল্যাটফর্মে আপনার অংশ দেখতে একটি শিফট সম্পন্ন করুন।';

  @override
  String get platformShareDisclaimer =>
      'এটি সম্পন্ন শিফটের আপনার অংশ। এটি কোম্পানির মালিকানা নয় এবং কোনো পেআউট নয়।';

  @override
  String get charityCauseTitle => 'একটি উদ্দেশ্য সমর্থন করুন';

  @override
  String get charityCauseHeadline => 'আপনার অংশের সাথে একটি উদ্দেশ্য বেছে নিন।';

  @override
  String get charityCauseBody =>
      'এতে আপনার শতাংশ বদলায় না। HupWorks শিফটের টাকা পাঠায় না। আপনার পছন্দ রাখা হয়, যাতে পরে প্ল্যাটফর্মের উপহার সেদিকে যায়।';

  @override
  String get charityCauseShareLabel => 'আপনি যে উদ্দেশ্য সমর্থন করেন';

  @override
  String get charityCauseShareEmpty => 'একটি উদ্দেশ্য বেছে নিন';

  @override
  String get charityCauseNone => 'কোনো উদ্দেশ্য নয়';

  @override
  String get charityCauseNoneHint =>
      'আপনার অংশ শুধু সম্পন্ন কাজের হিসাব হিসেবে থাকে।';

  @override
  String get charityCauseFood => 'খাদ্য';

  @override
  String get charityCauseFoodHint => 'খাবার ও খাদ্য সহায়তা।';

  @override
  String get charityCauseEducation => 'শিক্ষা';

  @override
  String get charityCauseEducationHint => 'শেখা ও স্কুল সহায়তা।';

  @override
  String get charityCauseHealth => 'স্বাস্থ্য';

  @override
  String get charityCauseHealthHint => 'চিকিৎসা ও স্বাস্থ্য সহায়তা।';

  @override
  String get charityCauseShelter => 'আশ্রয়';

  @override
  String get charityCauseShelterHint => 'বাসস্থান ও নিরাপদ থাকার জায়গা।';

  @override
  String get accountBlocked =>
      'এই অ্যাকাউন্ট ব্লক করা হয়েছে। ভুল মনে হলে সাপোর্টে যোগাযোগ করুন।';

  @override
  String get siteSetup => 'সাইট সেটআপ';

  @override
  String get editAction => 'সম্পাদনা';

  @override
  String get openAction => 'খুলুন';

  @override
  String get undoAction => 'পূর্বাবস্থায় আনুন';

  @override
  String get removeFavourite => 'সংরক্ষণ থেকে সরান';

  @override
  String get undoPaymentReceivedBody =>
      'এটি শুধু অ্যাপের রেকর্ড মুছে। টাকা স্থানান্তর হয় না।';

  @override
  String get approveCancellationTitle => 'এই বাতিলকরণ অনুমোদন করবেন?';

  @override
  String get approveCancellationBody =>
      'অনুমোদন করলে এই চুক্তি বন্ধ হয়ে যাবে।';

  @override
  String get withdrawCancellationTitle => 'বাতিলের অনুরোধ প্রত্যাহার করবেন?';

  @override
  String get withdrawCancellationConfirmBody => 'চুক্তি সক্রিয় থাকবে।';

  @override
  String get hoursSentForEmployerReview =>
      'ঘণ্টা নিয়োগকর্তার পর্যালোচনার জন্য পাঠানো হয়েছে।';

  @override
  String get notAnAttendanceCode => 'এটি কোনো উপস্থিতি কোড নয়।';

  @override
  String get confirmClockOutTitle => 'ক্লক আউট করবেন?';

  @override
  String get confirmClockOutBody =>
      'এতে আপনার ক্লক-আউট রেকর্ড হবে এবং আজকের ঘণ্টা নিয়োগকর্তার পর্যালোচনার জন্য যাবে।';

  @override
  String get splashGettingReady => 'প্রস্তুত করা হচ্ছে…';

  @override
  String get splashVersionLabel => 'সংস্করণ';

  @override
  String get jobClosedNoApplications => 'এই কাজ বন্ধ এবং আর আবেদন নিচ্ছে না।';

  @override
  String get cannotApplyToOwnJob => 'আপনি নিজের কাজে আবেদন করতে পারবেন না।';

  @override
  String get alreadySubmittedApplication =>
      'আপনি এই কাজের জন্য ইতিমধ্যে আবেদন করেছেন।';

  @override
  String authResendIn(int seconds) {
    return '$secondsসেকেন্ডে আবার পাঠান';
  }

  @override
  String get openEmailApp => 'ইমেইল অ্যাপ খুলুন';

  @override
  String get addCategoryNotListed => 'ক্যাটাগরি যোগ করুন (তালিকায় নেই)';

  @override
  String get mapTurnOnLocationServices =>
      'GPS ব্যবহার করতে লোকেশন সার্ভিস চালু করুন';

  @override
  String get mapLocationPermissionNeeded =>
      'বর্তমান GPS ব্যবহার করতে লোকেশন অনুমতি দরকার';

  @override
  String get mapLocationPermissionBlocked =>
      'লোকেশন অনুমতি বন্ধ আছে। অ্যাপ সেটিংস থেকে চালু করুন।';

  @override
  String get mapLocationPluginNotLoaded =>
      'লোকেশন প্লাগইন লোড হয়নি। অ্যাপ পুরোপুরি বন্ধ করে নতুন বিল্ড চালান (হট রিস্টার্ট নয়)।';

  @override
  String mapCouldNotGetGps(String detail) {
    return 'GPS পাওয়া যায়নি: $detail';
  }

  @override
  String get mediaPermissionDenied =>
      'ক্যামেরা বা ছবির অনুমতি বন্ধ আছে। অ্যাপ সেটিংস থেকে চালু করুন।';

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
      'চাকরি পোস্ট করতে যাচাই বাধ্যতামূলক। অ্যাডমিন আপনার আইডি সেলফি বা কোম্পানি নথি গ্রহণ করলে আপনি পোস্ট করতে পারবেন এবং যাচাইকৃত ব্যাজ পাবেন।';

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
  String get inviteCopyCodeLabel => 'আমন্ত্রণ কোড কপি করুন';

  @override
  String get jobNoDescription => 'কোনো বিবরণ নেই';

  @override
  String get contractAgreedInChat => 'চ্যাটে সম্মত';

  @override
  String get contractPerJobAgreement => 'কাজের চুক্তি অনুযায়ী';

  @override
  String get contractUnlimitedRevisions => 'সীমাহীন রিভিশন';

  @override
  String contractDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
      one: '১ দিন',
    );
    return '$_temp0';
  }

  @override
  String contractDurationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ঘণ্টা',
      one: '১ ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String contractRevisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিশন',
      one: '১টি রিভিশন',
    );
    return '$_temp0';
  }

  @override
  String get authErrorServer =>
      'আপনার অ্যাকাউন্ট তৈরি করার সময় আমাদের দিকে একটি সমস্যা হয়েছে। কয়েক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get authErrorRateLimit =>
      'অনেকগুলো ইমেইল অনুরোধ করা হয়েছে। কয়েক মিনিট অপেক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get authErrorEmailSend =>
      'নিশ্চিতকরণ ইমেইল পাঠানো যায়নি। ঠিকানাটি যাচাই করুন এবং পরে আবার চেষ্টা করুন।';

  @override
  String get authErrorAlreadyRegistered =>
      'এই ইমেইল দিয়ে আগে থেকেই একটি অ্যাকাউন্ট আছে। লগ ইন করার চেষ্টা করুন।';

  @override
  String get authErrorWeakPassword =>
      'এই পাসওয়ার্ডটি খুব দুর্বল। আরও লম্বা ও কম প্রচলিত পাসওয়ার্ড বেছে নিন।';

  @override
  String get authErrorInvalidEmail => 'একটি সঠিক ইমেইল ঠিকানা লিখুন।';

  @override
  String get authErrorNetwork =>
      'ইন্টারনেট সংযোগ নেই। নেটওয়ার্ক পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get authErrorInvalidCredentials => 'ইমেইল বা পাসওয়ার্ড ভুল।';

  @override
  String get authErrorEmailNotConfirmed =>
      'আগে আপনার ইমেইল নিশ্চিত করুন। লিংকের জন্য ইনবক্স দেখুন।';

  @override
  String get authErrorGeneric => 'কিছু ভুল হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get authErrorSamePassword =>
      'নতুন পাসওয়ার্ড আপনার বর্তমান পাসওয়ার্ড থেকে আলাদা হতে হবে।';

  @override
  String get authErrorLinkExpired =>
      'এই লিংক বা কোডের মেয়াদ শেষ হয়েছে। নতুন একটি অনুরোধ করুন।';

  @override
  String get authErrorSignupDisabled =>
      'সাইন-আপ এখন বন্ধ আছে। পরে আবার চেষ্টা করুন।';

  @override
  String get authErrorUserBanned =>
      'এই অ্যাকাউন্টটি ব্লক করা হয়েছে। ভুল মনে হলে সাপোর্টের সাথে যোগাযোগ করুন।';

  @override
  String get authPasswordStrengthWeak => 'শক্তি: দুর্বল';

  @override
  String get authPasswordStrengthMedium => 'শক্তি: মাঝারি';

  @override
  String get authPasswordStrengthStrong => 'শক্তি: শক্তিশালী';

  @override
  String get authPasswordStrengthHint =>
      'পরামর্শ: ৮+ অক্ষর, একটি সংখ্যা ও একটি চিহ্ন ব্যবহার করুন।';

  @override
  String recentJobPostedOn(String date) {
    return 'পোস্ট করা হয়েছে $date';
  }

  @override
  String get notificationDeleteAction => 'মুছুন';

  @override
  String get notificationDeleteConfirmTitle => 'এই বিজ্ঞপ্তিটি মুছবেন?';

  @override
  String get notificationDeleteConfirmBody =>
      'এটি পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get notificationDeleted => 'বিজ্ঞপ্তি মুছে ফেলা হয়েছে';

  @override
  String get deleteAllNotifications => 'সব মুছুন';

  @override
  String get deleteAllNotificationsTitle => 'সব বিজ্ঞপ্তি মুছবেন?';

  @override
  String get deleteAllNotificationsBody =>
      'আপনি কি নিশ্চিত যে সব বিজ্ঞপ্তি মুছে ফেলতে চান? এটি পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get allNotificationsDeleted => 'সব বিজ্ঞপ্তি মুছে ফেলা হয়েছে';

  @override
  String get attendanceStatusCheckedInShift => 'এই শিফটে চেক ইন করা হয়েছে';

  @override
  String get attendanceStatusNotCheckedIn => 'এখনও চেক ইন করা হয়নি';

  @override
  String get attendanceStatusClockedIn => 'ক্লক ইন করা হয়েছে';

  @override
  String get attendanceStatusClockedOut => 'ক্লক আউট করা হয়েছে';

  @override
  String get attendanceStatusNotClockedIn => 'ক্লক ইন করা হয়নি';

  @override
  String drawerRatingReviews(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিউ',
      one: '১টি রিভিউ',
    );
    return '$rating · $_temp0';
  }

  @override
  String get notificationNewMessage => 'আপনার একটি নতুন বার্তা এসেছে।';

  @override
  String notificationNewMessageAbout(String context) {
    return '\"$context\" সম্পর্কে আপনার একটি নতুন বার্তা এসেছে।';
  }

  @override
  String get notificationSentAttachment => 'একটি সংযুক্তি পাঠানো হয়েছে';

  @override
  String get budgetLongPerHour => 'প্রতি ঘণ্টা';

  @override
  String get budgetLongPerDay => 'প্রতি দিন';

  @override
  String get budgetLongPerMonth => 'প্রতি মাস';

  @override
  String get budgetLongFixedProject => '(নির্দিষ্ট প্রজেক্ট)';

  @override
  String get budgetLongFixedTotal => '(নির্দিষ্ট মোট)';

  @override
  String get skillsTierTop => 'শীর্ষ দক্ষতা (5★)';

  @override
  String get skillsTierFour => '4★ দক্ষতা';

  @override
  String get skillsTierLow => '1–3★ দক্ষতা';

  @override
  String get authTermsOpenFailed =>
      'সেবার শর্তাবলী খোলা যায়নি। পরে আবার চেষ্টা করুন।';

  @override
  String get employerVerifyRequiredTitle =>
      'চাকরি পোস্ট করতে আপনার নিয়োগকর্তা অ্যাকাউন্ট যাচাই করুন';

  @override
  String get employerVerifyRequiredBody =>
      'নিয়োগকর্তা যাচাই বাধ্যতামূলক (verplicht)। অ্যাডমিন আপনার ব্যক্তিগত আইডি বা কোম্পানি নথি অনুমোদন করলে আপনি চাকরি পোস্ট করতে পারবেন।';

  @override
  String get employerVerifyRejectedBody =>
      'আপনার শেষ যাচাই প্রত্যাখ্যান করা হয়েছে। চাকরি পোস্ট করতে আবার জমা দিন। নিয়োগকর্তা যাচাই বাধ্যতামূলক।';

  @override
  String get employerVerifyPendingTitle => 'যাচাই পর্যালোচনাধীন';

  @override
  String get employerVerifyPendingBody =>
      'আপনার নিয়োগকর্তা যাচাই পর্যালোচনাধীন। অ্যাডমিন অনুমোদন করলেই আপনি চাকরি পোস্ট করতে পারবেন।';

  @override
  String get employerVerifyStartButton => 'এখনই যাচাই করুন';

  @override
  String get employerVerifyViewStatusButton => 'যাচাইয়ের অবস্থা দেখুন';

  @override
  String get employerVerifyRequiredPostError =>
      'আপনার নিয়োগকর্তা যাচাই অনুমোদিত না হওয়া পর্যন্ত পোস্ট করা বন্ধ।';

  @override
  String get employerVerifyCheckFailedTitle => 'আপনার যাচাই পরীক্ষা করা যায়নি';

  @override
  String get employerVerifyCheckFailedBody =>
      'আপনার নিয়োগকর্তা যাচাই পরীক্ষা করা যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get pdTitle => 'শুরুর আগে কিছু তথ্য';

  @override
  String get pdLead =>
      'আপনার বয়স ১৬ বা তার বেশি কি না যাচাই করতে আমাদের আপনার জন্মতারিখ দরকার। এটি গোপন থাকে এবং অন্য কোনো ব্যবহারকারীকে কখনও দেখানো হয় না।';

  @override
  String get pdDobLabel => 'জন্মতারিখ';

  @override
  String get pdDobDay => 'দিন';

  @override
  String get pdDobMonth => 'মাস';

  @override
  String get pdDobYear => 'বছর';

  @override
  String get pdDobErrorEmpty => 'আপনার জন্মতারিখ লিখুন।';

  @override
  String get pdDobErrorInvalid =>
      'এই তারিখটি সঠিক নয়। দিন, মাস ও বছর দেখে নিন।';

  @override
  String get pdDobErrorFuture => 'জন্মতারিখ ভবিষ্যতের হতে পারে না।';

  @override
  String get pdDobErrorUnder16 =>
      'HupWorks-এ সাইন আপ করতে আপনার বয়স ১৬ বা তার বেশি হতে হবে।';

  @override
  String get pdConsentIntro => 'আমি সম্মত আছি: ';

  @override
  String get pdConsentPrivacy => 'গোপনীয়তা নীতি';

  @override
  String get pdConsentAnd => ' এবং ';

  @override
  String get pdConsentTerms => 'শর্তাবলী';

  @override
  String get pdConsentOutro =>
      '। আমি বুঝি যে HupWorks আমার জন্মতারিখ, নাম ও ঠিকানা গোপনে সংরক্ষণ করে এবং শুধু বয়স যাচাই, চুক্তি ও ইনভয়েসের জন্য ব্যবহার করে।';

  @override
  String get pdConsentRequired => 'এগিয়ে যেতে বক্সে টিক দিন।';

  @override
  String get pdSaveError =>
      'সংরক্ষণ করা যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get pdTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get pdInvalidValue =>
      'একটি তথ্য গ্রহণযোগ্য নয়। দেখে নিয়ে আবার চেষ্টা করুন।';

  @override
  String get pdLinkOpenFailed => 'লিংকটি খোলা যায়নি। পরে আবার চেষ্টা করুন।';

  @override
  String get pdSaved => 'ব্যক্তিগত তথ্য সংরক্ষিত হয়েছে';

  @override
  String get pdSectionTitle => 'ব্যক্তিগত তথ্য (গোপন)';

  @override
  String get pdSectionCallout =>
      'শুধু আপনিই এই তথ্য দেখতে পারেন। এগুলো কখনও আপনার পাবলিক প্রোফাইলে দেখানো হয় না।';

  @override
  String get pdLegalName => 'আইনগত নাম';

  @override
  String get pdLegalNameHint =>
      'আপনার আইডি অনুযায়ী। এটি আপনার পাবলিক নাম নয়।';

  @override
  String get pdStreet => 'রাস্তা ও বাড়ির নম্বর';

  @override
  String get pdPostal => 'পোস্টাল কোড';

  @override
  String get pdErrLegalName => 'আপনার আইনগত নাম লিখুন, অথবা ঘরটি খালি রাখুন।';

  @override
  String get pdErrStreet =>
      'রাস্তা ও বাড়ির নম্বর লিখুন, অথবা ঘরটি খালি রাখুন।';

  @override
  String get pdErrPostal => '1234 AB ফরম্যাট ব্যবহার করুন।';

  @override
  String get pdNotAddedYet =>
      'এখনও যোগ করা হয়নি। আইনগত নাম ও ঠিকানা ঐচ্ছিক। তবে জন্মতারিখ আমরা চাই।';

  @override
  String get pdConsentRowTitle => 'সম্মতি';

  @override
  String pdConsentRowValue(String version, String date) {
    return 'সংস্করণ $version, $date তারিখে সম্মত';
  }

  @override
  String get pdTrustTitle => 'ব্যক্তিগত তথ্য';

  @override
  String get pdTrustMissing =>
      'আপনার ব্যক্তিগত তথ্য সম্পূর্ণ করুন। এগুলো গোপন থাকে।';

  @override
  String get pdTrustDone => 'যোগ করা হয়েছে। শুধু আপনিই দেখতে পারেন।';

  @override
  String get pdTrustAdd => 'ব্যক্তিগত তথ্য যোগ করুন';

  @override
  String pdConsentVersionCaption(String version) {
    return 'সম্মতির লেখার সংস্করণ: $version';
  }

  @override
  String get pdSignupDobHelper =>
      'আপনার বয়স ১৬ বা তার বেশি হতে হবে। এটি আমাদের কাছে গোপন থাকে।';

  @override
  String get pdLoadError =>
      'আপনার তথ্য লোড করা যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get pdPublicSavedPrivateFailed =>
      'আপনার প্রোফাইল সংরক্ষিত হয়েছে, কিন্তু ব্যক্তিগত তথ্য হয়নি। দেখে নিয়ে আবার চেষ্টা করুন।';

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
