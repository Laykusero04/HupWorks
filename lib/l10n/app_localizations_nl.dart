// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'HupWorks';

  @override
  String get language => 'Taal';

  @override
  String get languageEnglish => 'Engels';

  @override
  String get languageBengali => 'Bengaals';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get languageChanged => 'Taal bijgewerkt';

  @override
  String get cancel => 'Annuleren';

  @override
  String get save => 'Opslaan';

  @override
  String get send => 'Versturen';

  @override
  String get share => 'Delen';

  @override
  String get retry => 'Opnieuw';

  @override
  String get done => 'Klaar';

  @override
  String get back => 'Terug';

  @override
  String get add => 'Toevoegen';

  @override
  String get seeAll => 'Alles bekijken';

  @override
  String get viewAll => 'Alles bekijken';

  @override
  String get explore => 'Ontdekken';

  @override
  String get other => 'Overig';

  @override
  String get unknown => 'Onbekend';

  @override
  String get notSpecified => 'Niet opgegeven';

  @override
  String get aboutUs => 'Over ons';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get invite => 'Uitnodigen';

  @override
  String get inviteFriends => 'Vrienden uitnodigen';

  @override
  String get inviteBody =>
      'Deel je persoonlijke uitnodigingscode zodat vrienden HupWorks kunnen gebruiken. Referral-beloningen zijn nog niet beschikbaar.';

  @override
  String get inviteCodeCopied => 'Uitnodigingscode gekopieerd';

  @override
  String get inviteSignInRequired =>
      'Log in om je uitnodigingscode te krijgen.';

  @override
  String get shareInvite => 'Uitnodiging delen';

  @override
  String get report => 'Melden';

  @override
  String get reportSubmitted => 'Melding verzonden. Bedankt.';

  @override
  String get searchHint => 'Zoek diensten of freelancers';

  @override
  String get popularServices => 'Populaire diensten';

  @override
  String get topFreelancers => 'Top freelancers';

  @override
  String get services => 'Diensten';

  @override
  String get freelancers => 'Freelancers';

  @override
  String noSearchResults(String query) {
    return 'Geen diensten of freelancers voor \"$query\"';
  }

  @override
  String get noPopularResults => 'Nog geen populaire resultaten';

  @override
  String get couldNotLoadResults => 'Resultaten konden niet worden geladen';

  @override
  String get home => 'Start';

  @override
  String get settings => 'Instellingen';

  @override
  String get helpSupport => 'Help & ondersteuning';

  @override
  String get logOut => 'Uitloggen';

  @override
  String get logOutConfirmTitle => 'Uitloggen?';

  @override
  String get logOutConfirmBody =>
      'Je moet opnieuw inloggen om je account te gebruiken.';

  @override
  String get sellerReport => 'Freelancer melden';

  @override
  String get favorite => 'Opslaan';

  @override
  String get saving => 'Opslaan...';

  @override
  String get sending => 'Versturen...';

  @override
  String get profileUpdated => 'Profiel succesvol bijgewerkt!';

  @override
  String get pleaseEnterName => 'Vul je naam in';

  @override
  String get createProfile => 'Profiel aanmaken';

  @override
  String get completeYourProfileTitle => 'Rond je profiel af';

  @override
  String get completeYourProfileBody =>
      'Voeg een foto en contactgegevens toe zodat freelancers je jobs vertrouwen.';

  @override
  String get completeProfileAction => 'Profiel afronden';

  @override
  String get skipForNow => 'Nu overslaan';

  @override
  String get setupProfile => 'Profiel instellen';

  @override
  String get saveProfile => 'Profiel opslaan';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get errorGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String errorWithDetail(String message) {
    return 'Fout: $message';
  }

  @override
  String get errorLoading => 'Gegevens konden niet worden geladen';

  @override
  String get couldNotOpenChat => 'Chat kon niet worden geopend';

  @override
  String get pleaseFillAllFields => 'Vul alle velden in';

  @override
  String get pushNotifications => 'Pushmeldingen';

  @override
  String get pushNotificationsPermissionDenied =>
      'Meldingstoestemming is geweigerd. Schakel deze in bij de systeeminstellingen om alerts te ontvangen.';

  @override
  String get notifications => 'Meldingen';

  @override
  String get message => 'Bericht';

  @override
  String get contracts => 'Overeenkomsten';

  @override
  String get findJobs => 'Jobs';

  @override
  String get myJobs => 'Diensten';

  @override
  String get talent => 'Freelancers';

  @override
  String get justNow => 'Zojuist';

  @override
  String get readAll => 'Alles gelezen';

  @override
  String get noNotifications => 'Geen meldingen';

  @override
  String minutesAgo(int count) {
    return '${count}m geleden';
  }

  @override
  String hoursAgo(int count) {
    return '${count}u geleden';
  }

  @override
  String daysAgo(int count) {
    return '${count}d geleden';
  }

  @override
  String get orderStatusActive => 'Actief';

  @override
  String get orderStatusPending => 'In afwachting';

  @override
  String get orderStatusCompleted => 'Voltooid';

  @override
  String get orderStatusCancelled => 'Geannuleerd';

  @override
  String get orderStatusDelivered => 'Opgeleverd';

  @override
  String get orderStatusCancellationPending => 'Annulering in behandeling';

  @override
  String get reportReasonNonOriginal => 'Niet-originele inhoud';

  @override
  String get reportReasonTrademark => 'Merkschendingen';

  @override
  String get reportReasonCopyright => 'Auteursrechtsschendingen';

  @override
  String get reportReasonOther => 'Andere redenen';

  @override
  String get reportReasonHarassment => 'Intimidatie of ongepast gedrag';

  @override
  String get reportReasonFakeJob => 'Nep of misleidende job';

  @override
  String get reportReasonNoShow => 'Niet komen opdagen of onvoltooid werk';

  @override
  String get reportReasonPaymentDispute => 'Betalings- of contractgeschil';

  @override
  String get reportReasonSpam => 'Spam of oplichting';

  @override
  String get reportDetailsTooShort =>
      'Beschrijf het probleem (minstens 10 tekens).';

  @override
  String get reportDetailsHelp =>
      'Vermeld wat er gebeurde, wanneer, en berichten of jobdetails die helpen bij de beoordeling.';

  @override
  String get reportOpenFromContextHint =>
      'Tip: open Rapport vanuit een chat, job of overeenkomst om de andere persoon automatisch te koppelen.';

  @override
  String reportReportingUser(String name) {
    return 'Rapportage van: $name';
  }

  @override
  String reportReportingJob(String title) {
    return 'Job: $title';
  }

  @override
  String get reportReportingContract => 'Gekoppeld aan dit overeenkomst';

  @override
  String get cancelReasonScheduleConflict => 'Planningconflict';

  @override
  String get cancelReasonScopeMismatch =>
      'Scope komt niet overeen met afspraak';

  @override
  String get cancelReasonSiteOrSafety => 'Locatie- of veiligheidsprobleem';

  @override
  String get cancelReasonPersonalEmergency => 'Persoonlijke noodsituatie';

  @override
  String get cancelReasonClientIssue => 'Probleem met werkgever / communicatie';

  @override
  String get cancelReasonOther => 'Overig';

  @override
  String get attendanceModeQrInOut => 'QR in- en uitklokken';

  @override
  String get attendanceModeQrOnce => 'QR check-in (een keer per dienst)';

  @override
  String get attendanceModeSelfReport => 'Zelf melden in de app';

  @override
  String get attendanceModeDisabled => 'Aanwezigheid uit';

  @override
  String get attendanceClientHintQrInOut =>
      'Plaats een QR op locatie voor alle ingehuurde freelancers. Iedereen klokt een keer in en uit per dienst (op locatie).';

  @override
  String get attendanceClientHintQrOnce =>
      'Plaats een QR op locatie voor alle ingehuurde freelancers. Iedereen scant een keer per dienst om in te checken (op locatie).';

  @override
  String get attendanceClientHintSelfReport =>
      'Freelancers klokken in en uit in de app — geen QR nodig.';

  @override
  String get attendanceClientHintDisabled =>
      'Aanwezigheidsregistratie staat uit voor deze job.';

  @override
  String get attendanceFreelancerHintQrInOut =>
      'Scan de QR op locatie om in en uit te klokken. Je moet op de werklocatie zijn.';

  @override
  String get attendanceFreelancerHintQrOnce =>
      'Scan de QR een keer bij aankomst. Je moet op de werklocatie zijn.';

  @override
  String get attendanceFreelancerHintSelfReport =>
      'Tik op inklokken bij start en uitklokken bij vertrek.';

  @override
  String get attendanceFreelancerHintDisabled =>
      'Je werkgever heeft aanwezigheid niet ingeschakeld voor deze job.';

  @override
  String get attendanceOnboardingQrInOut =>
      'Open Aanwezigheid in HupWorks en scan de QR-code op de werklocatie om in te klokken bij aankomst en uit te klokken bij vertrek. De app controleert of je binnen 200 meter van de locatiepin bent.';

  @override
  String get attendanceOnboardingQrOnce =>
      'Bij aankomst open je Aanwezigheid in HupWorks en scan je de QR-code op locatie. Je hoeft maar een keer per dag in te checken. De app controleert of je binnen 200 meter van de locatiepin bent.';

  @override
  String get attendanceOnboardingSelfReport =>
      'Open Aanwezigheid in HupWorks op dit overeenkomst en tik op Inklokken bij start en Uitklokken bij vertrek. Geen QR-scan nodig.';

  @override
  String get attendanceOnboardingDisabled =>
      'Aanwezigheid wordt niet bijgehouden in de app voor deze job. Volg de instructies van je supervisor op locatie.';

  @override
  String get attendanceTracking => 'Aanwezigheidsregistratie';

  @override
  String get attendanceTrackingHint =>
      'Hoe freelancers tijd op locatie registreren.';

  @override
  String get genderMale => 'Man';

  @override
  String get genderFemale => 'Vrouw';

  @override
  String get aboutHupWorksTitle => 'Over HupWorks';

  @override
  String get aboutHupWorksBody =>
      'HupWorks is een marktplaats die werkgevers verbindt met freelancers en lokale werknemers voor jobs en diensten. We helpen mensen werk te plaatsen, freelancers in te huren, aanwezigheid op locatie te volgen en orders van begin tot eind te beheren.\n\nOns doel is huren en gehuurd worden eenvoudiger, duidelijker en betrouwbaarder te maken—of je nu geschoolde hulp nodig hebt of je freelancebedrijf wilt laten groeien.';

  @override
  String get aboutOwnershipTitle => 'Word aandeelhouder van het platform';

  @override
  String get aboutOwnershipBody =>
      'We bouwen toe naar een model waarin sterke prestaties en bijdragen aan goede doelen je positie mee bepalen — en op termijn een aandeel in het platformverhaal.\n\nDit is voorlopig een roadmap-visie: nog geen live aandelen of overdraagbaar eigendom. Scoring, charity-acties en dashboards volgen in een latere release.';

  @override
  String get privacySectionCollectTitle => 'Gegevens die we verzamelen';

  @override
  String get privacySectionCollectBody =>
      'We verzamelen accountgegevens die je verstrekt (zoals naam, e-mail, telefoon en profielinformatie), content die je plaatst (jobs, berichten, reviews) en technische gegevens die nodig zijn om de app te laten werken (apparaat- en gebruiksgegevens). Betalingsgegevens worden verwerkt door onze betalingsproviders wanneer die functies zijn ingeschakeld.';

  @override
  String get privacySectionUseTitle => 'Hoe we informatie gebruiken';

  @override
  String get privacySectionUseBody =>
      'We gebruiken je gegevens om je account te beheren, relevante jobs en profielen te tonen, berichten en orderworkflows mogelijk te maken, veiligheid en betrouwbaarheid te verbeteren en belangrijke service-updates te communiceren. We verkopen je persoonlijke gegevens niet.';

  @override
  String get privacySectionShareTitle => 'Delen van informatie';

  @override
  String get privacySectionShareBody =>
      'We delen informatie met andere gebruikers alleen voor zover nodig voor de marktplaats (bijvoorbeeld je openbare profiel en berichten die je stuurt). We kunnen gegevens delen met dienstverleners die HupWorks helpen draaien, of wanneer wettelijk vereist, om rechten en veiligheid te beschermen, of om fraude of misbruik te onderzoeken.';

  @override
  String get privacySectionChoicesTitle => 'Jouw keuzes';

  @override
  String get privacySectionChoicesBody =>
      'Je kunt profielgegevens in de app bijwerken en je account permanent verwijderen via Instellingen. Afhankelijk van je locatie kun je extra rechten hebben om persoonsgegevens in te zien, te corrigeren of te verwijderen.';

  @override
  String get privacySectionContactTitle => 'Contact';

  @override
  String get privacySectionContactBody =>
      'Heb je vragen over dit beleid of je gegevens? Mail naar support@hup-works.nl of gebruik Help & ondersteuning in de app.';

  @override
  String get appOnboardSkip => 'Overslaan';

  @override
  String get appOnboardNext => 'Volgende';

  @override
  String get appOnboardGetStarted => 'Aan de slag';

  @override
  String get appOnboardLanguageTitle => 'Kies je taal';

  @override
  String get appOnboardLanguageSubtitle =>
      'We tonen de app in de taal die je kiest. Je kunt dit later wijzigen in Instellingen.';

  @override
  String get appOnboardPage1Title => 'Maak een account';

  @override
  String get appOnboardPage1Body =>
      'Meld je aan als Opdrachtgever of Freelancer.';

  @override
  String get appOnboardPage2Title => 'Plaats of zoek';

  @override
  String get appOnboardPage2Body =>
      'Plaats een klus, of blader en meld je aan voor een dienst.';

  @override
  String get appOnboardPage3Title => 'Chat en stem af';

  @override
  String get appOnboardPage3Body =>
      'Bericht elkaar in de app en spreek het werk af.';

  @override
  String get appOnboardPage4Title =>
      'Blijf op de hoogte van de status van uw shift';

  @override
  String get appOnboardPage4Body =>
      'Registreer op locatie je aanwezigheid m.b.v. je QR.';

  @override
  String get appOnboardPage5Title => 'Rond af en review';

  @override
  String get appOnboardPage5Body =>
      'Rond je dienst af en laat een review achter.';

  @override
  String get appOnboardPage6Title => 'Uren & betaling';

  @override
  String get appOnboardPage6Body =>
      'Je uren komen uit je in- en uitkloktijden. Zodra de werkgever ze goedkeurt, regel je de betaling rechtstreeks met de werkgever. De betaling gebeurt buiten de app.';

  @override
  String get appOnboardPage7Title => 'Huppakee, administratie bijwerken';

  @override
  String get appOnboardPage7Body =>
      'Voordat je gelijk doorgaat, is het belangrijk om de administratie bij te houden. De vuistregel is: hoe vaker je dit doet, des te minder het je kost aan tijd bij het doen van je aangifte!';

  @override
  String get appOnboardPage8Title => 'En weer door naar de volgende shift!';

  @override
  String get appOnboardPage8Body =>
      'Dat was hem, ging snel he? Op naar de volgende!';

  @override
  String get appOnboardPage9Title => 'Word aandeelhouder van het platform';

  @override
  String get appOnboardPage9Body =>
      'Lever sterk werk, huur eerlijk in en doe mee aan goede doelen — jouw bijdrage helpt je ranking en groeit op onze roadmap toe naar eigenaarschap in het platformverhaal. Nog geen live aandelen — een visie die we samen opbouwen.';

  @override
  String get platformRulesTitle => 'Spelregels van het platform';

  @override
  String get platformRulesSubtitle =>
      'Van aanmelden tot eigenaarschap in 9 stappen';

  @override
  String platformRulesStepLabel(int step) {
    return 'Stap $step';
  }

  @override
  String get authWelcomeHowToUse => 'Hoe wil je HupWorks gebruiken?';

  @override
  String get authRoleClient => 'Werkgever';

  @override
  String get authRoleClientSubtitle => 'Inhuren';

  @override
  String get authRoleFreelancer => 'Freelancer';

  @override
  String get authRoleFreelancerSubtitle => 'Werk vinden';

  @override
  String get authContinueAsClient => 'Doorgaan als werkgever';

  @override
  String get authContinueAsFreelancer => 'Doorgaan als freelancer';

  @override
  String get authAlreadyHaveAccount => 'Ik heb al een account';

  @override
  String get authWelcomeBack => 'Welkom terug';

  @override
  String get authSignInSubtitle => 'Log in om door te gaan naar HupWorks.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authEmailHint => 'jij@email.com';

  @override
  String get authPassword => 'Wachtwoord';

  @override
  String get authPasswordHint => 'Voer je wachtwoord in';

  @override
  String get authForgotPassword => 'Wachtwoord vergeten?';

  @override
  String get authLogIn => 'Inloggen';

  @override
  String get authDontHaveAccount => 'Nog geen account?';

  @override
  String get authSignUp => 'Registreren';

  @override
  String get authOrContinueWith => 'Of ga verder met';

  @override
  String get authFirstName => 'Voornaam';

  @override
  String get authFirstNameHint => 'Voornaam';

  @override
  String get authLastName => 'Achternaam';

  @override
  String get authLastNameHint => 'Achternaam';

  @override
  String get authCreateAccount => 'Maak je account aan';

  @override
  String get authJoinAsClient => 'Word werkgever om freelancers aan te nemen.';

  @override
  String get authJoinAsFreelancer => 'Word freelancer om werk te vinden.';

  @override
  String get authPhone => 'Telefoon';

  @override
  String get authPhoneHint => 'Telefoonnummer';

  @override
  String get authSignUpButton => 'Registreren';

  @override
  String get authOrSignUpWith => 'Of registreer met';

  @override
  String get authAlreadyHaveAccountShort => 'Heb je al een account?';

  @override
  String get authPasswordMinLength => 'Wachtwoord moet minstens 6 tekens zijn';

  @override
  String get authForgotPasswordTitle => 'Wachtwoord vergeten?';

  @override
  String get authForgotPasswordBody =>
      'Vul je e-mail in en we sturen een link om je wachtwoord te resetten.';

  @override
  String get authResetPassword => 'Wachtwoord resetten';

  @override
  String get authEnterEmail => 'Vul je e-mail in';

  @override
  String get authResetLinkSent => 'Resetlink verzonden. Controleer je e-mail.';

  @override
  String get authUpdatePasswordTitle => 'Nieuw wachtwoord instellen';

  @override
  String get authUpdatePasswordBody =>
      'Kies een nieuw wachtwoord voor je account.';

  @override
  String get authNewPassword => 'Nieuw wachtwoord';

  @override
  String get authConfirmPassword => 'Bevestig wachtwoord';

  @override
  String get authPasswordsDoNotMatch => 'Wachtwoorden komen niet overeen';

  @override
  String get authPasswordUpdated => 'Wachtwoord succesvol bijgewerkt.';

  @override
  String get authSavePassword => 'Wachtwoord opslaan';

  @override
  String get authVerification => 'E-mail bevestigen';

  @override
  String get authConfirmEmailBody =>
      'We hebben een bevestigingslink naar je e-mail gestuurd. Open de link om je account te activeren en log daarna in.';

  @override
  String get authDidntReceiveEmail => 'Geen e-mail ontvangen?';

  @override
  String get authResendEmail => 'E-mail opnieuw sturen';

  @override
  String get authConfirmEmailResent =>
      'Bevestigingsmail opnieuw verzonden. Controleer je inbox.';

  @override
  String get authBackToLogIn => 'Terug naar inloggen';

  @override
  String get selectProfileImage => 'Selecteer profielfoto';

  @override
  String get photoGallery => 'Fotogalerij';

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get uploadYourPhoto => 'Upload je foto';

  @override
  String get userName => 'Gebruikersnaam';

  @override
  String get phone => 'Telefoon';

  @override
  String get country => 'Land';

  @override
  String get streetAddress => 'Straatadres';

  @override
  String get city => 'Stad';

  @override
  String get state => 'Provincie';

  @override
  String get zipCode => 'Postcode';

  @override
  String get selectLanguage => 'Selecteer taal';

  @override
  String get selectGender => 'Selecteer geslacht';

  @override
  String get addLanguage => 'Taal toevoegen';

  @override
  String get addNew => 'Nieuw toevoegen';

  @override
  String get noLanguagesYet => 'Nog geen talen toegevoegd.';

  @override
  String get jobTitle => 'Functietitel';

  @override
  String get skills => 'Vaardigheden';

  @override
  String get aboutYou => 'Over jou';

  @override
  String get aboutYouHint => 'Vertel werkgevers over jezelf';

  @override
  String stepOf(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String get browseCategories => 'Blader door categorieën';

  @override
  String get yourRecentJobs => 'Je recente jobs';

  @override
  String get postJob => 'Job plaatsen';

  @override
  String get findTalent => 'Inhuren';

  @override
  String get categories => 'Categorieën';

  @override
  String get hireTopRated => 'Huurtop freelancers in';

  @override
  String get postAJobBanner => 'Plaats een job en ontvang aanmeldingen';

  @override
  String get postNow => 'Nu plaatsen';

  @override
  String get browse => 'Bladeren';

  @override
  String get noCategoriesYet => 'Nog geen categorieën';

  @override
  String get noJobsYet => 'Nog geen jobs';

  @override
  String get noFreelancersYet => 'Nog geen freelancers';

  @override
  String get open => 'Openstaand';

  @override
  String get closed => 'Gesloten';

  @override
  String get fullTime => 'Fulltime';

  @override
  String get partTime => 'Parttime';

  @override
  String get viewProfile => 'Profiel bekijken';

  @override
  String get verifiedFreelancer => 'Geverifieerde freelancer';

  @override
  String get allCategories => 'Alle categorieën';

  @override
  String get searchCategories => 'Zoek categorieën';

  @override
  String get noCategoriesMatch => 'Geen overeenkomende categorieën';

  @override
  String get searchFreelancers => 'Zoek freelancers...';

  @override
  String get noFreelancersMatch => 'Geen overeenkomende freelancers';

  @override
  String get findYourNextJob => 'Vind je volgende shift';

  @override
  String get findYourNextJobSubtitle =>
      'Bekijk openstaande shifts en meld je aan in minuten.';

  @override
  String get myApplications => 'Aanmeldingen';

  @override
  String get browseJobs => 'Jobs bekijken';

  @override
  String get statusAccepted => 'Geaccepteerd';

  @override
  String get statusRejected => 'Afgewezen';

  @override
  String get statusPending => 'In afwachting';

  @override
  String get budgetSuffixHour => '/uur';

  @override
  String get budgetSuffixDay => '/dag';

  @override
  String get budgetSuffixMonth => '/mnd';

  @override
  String get budgetSuffixTotal => 'totaal';

  @override
  String get yourWork => 'Jouw werk';

  @override
  String get hoursWorked => 'Gewerkte uren';

  @override
  String get agreedContractValue => 'Overeengekomen bedrag';

  @override
  String get jobsCompleted => 'Afgeronde jobs';

  @override
  String get workOverviewDisclaimer =>
      'Werk en bedragen worden in HupWorks bijgehouden. Betaling gebeurt buiten de app — markeer hier betaald als jouw administratie.';

  @override
  String hoursWorkedFormat(String hours) {
    return '${hours}u';
  }

  @override
  String get paymentReceivedValue => 'Betaald gemarkeerd (buiten app)';

  @override
  String get outstandingValue => 'Nog niet betaald';

  @override
  String get paymentReceivedTitle => 'Betaald buiten de app gemarkeerd';

  @override
  String get paymentOutstandingTitle => 'Betaling nog niet gemarkeerd';

  @override
  String get paymentReceivedBody =>
      'Dit is jullie gedeelde registratie dat betaling buiten HupWorks is gedaan (contant, bank of e-wallet). De app verplaatst geen geld.';

  @override
  String get paymentOutstandingSellerBody =>
      'Nadat de werkgever je buiten de app betaalt, markeer het hier. Uren komen van inchecken; deze markering is je betalingsbewijs voor de tracker.';

  @override
  String get paymentOutstandingClientBody =>
      'Nadat je de freelancer buiten de app betaalt, markeer het hier. Gebruik aanwezigheidsuren als werkbewijs en deze markering als betalingsbewijs.';

  @override
  String get markPaymentReceived => 'Markeer als betaald buiten de app';

  @override
  String get markPaymentPaid => 'Markeer als betaald buiten de app';

  @override
  String get undoPaymentReceived => 'Betaald-markering ongedaan maken';

  @override
  String get paymentReceivedMarked => 'Gemarkeerd als betaald buiten de app.';

  @override
  String get paymentReceivedCleared => 'Betaald-markering gewist.';

  @override
  String paymentMarkedOn(String date) {
    return 'Gemarkeerd op $date';
  }

  @override
  String get activeContracts => 'Actieve overeenkomsten';

  @override
  String get needsAttention => 'Aandacht nodig';

  @override
  String attentionItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items vragen aandacht',
      one: '1 item vraagt aandacht',
    );
    return '$_temp0';
  }

  @override
  String get messages => 'Berichten';

  @override
  String get applications => 'Aanmeldingen';

  @override
  String get attendance => 'Aanwezigheid';

  @override
  String get shortcutFindJobs => 'Jobs zoeken';

  @override
  String get shortcutFindJobsSub => 'Bekijk openstaande rollen';

  @override
  String get shortcutMessages => 'Berichten';

  @override
  String get shortcutMessagesSub => 'Chat met werkgevers';

  @override
  String get shortcutContracts => 'Overeenkomsten';

  @override
  String get shortcutContractsSub => 'Actief werk';

  @override
  String get shortcutApplications => 'Aanmeldingen';

  @override
  String get shortcutApplicationsSub => 'Volg status';

  @override
  String get shortcutAttendance => 'Aanwezigheid';

  @override
  String get shortcutAttendanceSub => 'In- en uitklokken';

  @override
  String get balance => 'Saldo';

  @override
  String get totalSpent => 'Totaal uitgegeven';

  @override
  String get earned => 'Verdiend';

  @override
  String sayHelloTo(String name) {
    return 'Zeg hallo tegen $name';
  }

  @override
  String get block => 'Blokkeren';

  @override
  String get blockUserTitle => 'Deze gebruiker blokkeren?';

  @override
  String get blockUserBody =>
      'Jullie zien elkaar niet meer voor nieuw werk of berichten. Bestaande chatgeschiedenis blijft zichtbaar.';

  @override
  String get blockUserBodyOpenObligation =>
      'Jullie hebben nog een open of onbetaalde klus samen. Blokkeren annuleert geen betalingsrechten — jullie kunnen de klus afronden, betaling bevestigen en een geschil melden.';

  @override
  String get blockAlsoReportPayment =>
      'Ook een betalings- of contractgeschil melden';

  @override
  String get blockReportFailed =>
      'De gebruiker is geblokkeerd, maar je melding is niet verzonden. Probeer het opnieuw.';

  @override
  String get blockSuccess => 'Gebruiker geblokkeerd';

  @override
  String get blockSuccessOpenObligation =>
      'Gebruiker geblokkeerd. Je kunt je open klus en betaling nog beheren.';

  @override
  String get contactBlocked =>
      'Berichten zijn niet beschikbaar zolang een blokkade actief is. Rond eerst een open klus af.';

  @override
  String get contactBlockedShort => 'Contact geblokkeerd';

  @override
  String get unblock => 'Deblokkeren';

  @override
  String get noMessagesYet => 'Nog geen berichten';

  @override
  String get searchChats => 'Zoek chats';

  @override
  String get typeAMessage => 'Typ een bericht';

  @override
  String get cancellationRequestTitle => 'Annulering aanvragen';

  @override
  String get cancellationRequestBody =>
      'Je werkgever heeft 48 uur om goed te keuren of het overeenkomst te behouden.';

  @override
  String get cancellationReason => 'Reden';

  @override
  String get cancellationExplain => 'Leg kort uit';

  @override
  String get cancellationSubmit => 'Aanvraag indienen';

  @override
  String cancellationMinChars(int count) {
    return 'Schrijf minstens $count tekens';
  }

  @override
  String get keepContract => 'Overeenkomst behouden';

  @override
  String get approveCancellation => 'Annulering goedkeuren';

  @override
  String get withdrawCancelRequest => 'Aanvraag intrekken';

  @override
  String get waitingForClientCancel =>
      'Wachten tot de werkgever je annuleringsverzoek beoordeelt';

  @override
  String get cancellationRequested => 'Annulering aangevraagd';

  @override
  String get awaitingYourApproval => 'Wacht op jouw goedkeuring';

  @override
  String get inProgress => 'Bezig';

  @override
  String get markComplete => 'Markeer als voltooid';

  @override
  String get deliverWork => 'Werk opleveren';

  @override
  String get clockIn => 'Inklokken';

  @override
  String get clockOut => 'Uitklokken';

  @override
  String get scanAttendanceQr => 'Scan aanwezigheids-QR';

  @override
  String get editProfile => 'Profiel bewerken';

  @override
  String get profileDetails => 'Profielgegevens';

  @override
  String get favourites => 'Opgeslagen';

  @override
  String get reviews => 'Beoordelingen';

  @override
  String get noFavouritesYet => 'Nog geen opgeslagen jobs';

  @override
  String get savedTalentList => 'Opgeslagen freelancers';

  @override
  String get noSavedTalentYet => 'Nog geen opgeslagen freelancers';

  @override
  String get noSavedTalentYetHint =>
      'Blader door freelancers en tik op de bladwijzer om ze hier op te slaan.';

  @override
  String get addedToSavedTalent => 'Freelancer opgeslagen';

  @override
  String get removedFromSavedTalent => 'Verwijderd uit opgeslagen freelancers';

  @override
  String get noReviewsYet => 'Nog geen reviews';

  @override
  String get mapPickLocation => 'Kies locatie';

  @override
  String get mapConfirmLocation => 'Bevestig locatie';

  @override
  String get mapSearchPlace => 'Zoek plaats';

  @override
  String get deposit => 'Storten';

  @override
  String get amount => 'Bedrag';

  @override
  String get history => 'Geschiedenis';

  @override
  String get supportChat => 'Supportchat';

  @override
  String get typeSupportMessage => 'Typ je bericht';

  @override
  String get clientReport => 'Werkgever melden';

  @override
  String get selectReason => 'Selecteer reden';

  @override
  String get describeIssue => 'Beschrijf het probleem';

  @override
  String get submitReport => 'Melding indienen';

  @override
  String get cancellationSheetTitle => 'Overeenkomst annuleren aanvragen';

  @override
  String get cancellationSheetBody =>
      'Je werkgever wordt op de hoogte gesteld en kan binnen 48 uur goedkeuren of afwijzen. Het overeenkomst blijft actief tot ze reageren.';

  @override
  String get cancellationExplainHint =>
      'Wat is er gebeurd? Dit helpt je werkgever je verzoek te begrijpen.';

  @override
  String cancellationCharCount(int current, int min) {
    return '$current / $min tekens minimum';
  }

  @override
  String cancellationReasonLine(String reason) {
    return 'Reden: $reason';
  }

  @override
  String get reportWhyQuestion => 'Waarom rapporteer je?';

  @override
  String get reportSellerProfileUrl => 'Freelancerprofiel-URL';

  @override
  String get reportEnterSellerProfileUrl => 'Voer freelancerprofiel-URL in';

  @override
  String get reportOriginalContentUrl => 'URL van originele inhoud';

  @override
  String get reportEnterPostUrl => 'Voer post-url in';

  @override
  String get reportAdditionalInfo => 'Wat is er gebeurd?';

  @override
  String get reportEnterInformation => 'Beschrijf het probleem…';

  @override
  String get promoVerifiedTalentSubtitle =>
      'Geverifieerde freelancers voor elk project';

  @override
  String get promoProposalsSubtitle =>
      'Ontvang binnen enkele minuten aanmeldingen';

  @override
  String get promoNicheServicesSubtitle => 'Vind diensten in elke niche';

  @override
  String get jobTypeGig => 'Shift';

  @override
  String get recentJobsEmptyHint => 'Tik op \"Job plaatsen\" om te beginnen';

  @override
  String get postJobShort => 'Plaatsen';

  @override
  String get untitled => 'Zonder titel';

  @override
  String get untitledJob => 'Job zonder titel';

  @override
  String get categoryGeneral => 'Algemeen';

  @override
  String get proBadge => 'Pro';

  @override
  String get standingNewcomer => 'Nieuwkomer';

  @override
  String get standingAdvanced => 'Gevorderd';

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
  String get standingLegend => 'Legende';

  @override
  String get standingHupper => 'Hupper';

  @override
  String get standingTitle => 'Standing';

  @override
  String get filterTalent => 'Freelancers filteren';

  @override
  String get filterLimitNearby => 'Beperk tot freelancers in de buurt';

  @override
  String get filterMinRating => 'Minimumbeoordeling';

  @override
  String ratingAtLeast(String rating) {
    return '$rating+';
  }

  @override
  String get noApplicationsYet => 'Nog geen aanmeldingen';

  @override
  String get noApplicationsYetHint =>
      'Blader door open jobs en stuur een duidelijke aanmelding.';

  @override
  String get noClientApplicationsYetHint =>
      'Aanmeldingen op jouw jobs verschijnen hier. Plaats een job om er te ontvangen.';

  @override
  String get pendingApplications => 'Openstaande aanmeldingen';

  @override
  String get completedThisMonth => 'Deze maand afgerond';

  @override
  String get yourRating => 'Jouw beoordeling';

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beoordelingen',
      one: '1 beoordeling',
    );
    return '$_temp0';
  }

  @override
  String openJobsToBrowse(int count) {
    return '$count open jobs om te bekijken';
  }

  @override
  String get periodLive => 'Actueel';

  @override
  String get periodThisMonth => 'Deze maand';

  @override
  String get shortcuts => 'Snelkoppelingen';

  @override
  String get attentionContractDeliveredOne =>
      '1 overeenkomst geleverd — wacht op goedkeuring werkgever';

  @override
  String attentionContractDeliveredMany(int count) {
    return '$count overeenkomsten geleverd — wacht op goedkeuring werkgever';
  }

  @override
  String get attentionOnsiteOne =>
      '1 overeenkomst op locatie - inchecken via Aanwezigheid';

  @override
  String attentionOnsiteMany(int count) {
    return '$count overeenkomsten op locatie - gebruik Aanwezigheid';
  }

  @override
  String get attendanceOffForJob => 'Aanwezigheid staat uit voor deze job.';

  @override
  String get checkedIn => 'Ingecheckt';

  @override
  String get checkIn => 'Inchecken';

  @override
  String get noPunchesToday => 'Nog geen stempels vandaag.';

  @override
  String get noAttendanceRecordedToday =>
      'Vandaag geen aanwezigheid geregistreerd.';

  @override
  String get confirmAttendance => 'Aanwezigheid bevestigen';

  @override
  String get alreadyCheckedInToday => 'Vandaag al ingecheckt';

  @override
  String get readyForDailyCheckIn => 'Klaar voor dagelijkse check-in';

  @override
  String clockedInAt(String time) {
    return 'Ingeklokt om $time';
  }

  @override
  String get notClockedInToday => 'Vandaag niet ingeklokt';

  @override
  String get calendarToday => 'Vandaag';

  @override
  String get recordLabel => 'Registreren';

  @override
  String get alreadyCheckedInTodayMessage =>
      'Je hebt vandaag al ingecheckt voor deze job.';

  @override
  String get attendanceQrOnceDailyHint =>
      'Deze job gebruikt één check-in scan per dag (geen uitklok-scan).';

  @override
  String get checkInForToday => 'Vandaag inchecken';

  @override
  String attendancePunchRecorded(String punch, String minutes) {
    return '$punch geregistreerd. Vandaag: $minutes gewerkt.';
  }

  @override
  String useSuggestedPunch(String punch) {
    return 'Gebruik suggestie: $punch';
  }

  @override
  String get attendanceScanCameraHint =>
      'Richt je camera op de aanwezigheids-QR op de werklocatie.';

  @override
  String get attendanceScanLoadingDetails => 'Jobgegevens laden…';

  @override
  String attendanceScanningForJob(String title) {
    return 'Scannen voor: $title';
  }

  @override
  String get viewMyOnsiteJobs => 'Mijn jobs op locatie bekijken';

  @override
  String get attendanceQrScreenTitle => 'Aanwezigheids-QR';

  @override
  String get attendancePrintQrAtSite =>
      'Print deze QR en hang hem op waar freelancers inchecken.';

  @override
  String get attendancePrintAndPostAtSite => 'Print & hang op op locatie';

  @override
  String get attendanceCouldNotShareQrPoster => 'QR-poster delen mislukt';

  @override
  String get attendanceCouldNotLoadQr => 'QR kon niet worden geladen';

  @override
  String get attendanceSharePrintInstructions => 'Delen / printinstructies';

  @override
  String get regenerateQr => 'QR opnieuw genereren';

  @override
  String get regenerateQrConfirmTitle => 'QR opnieuw genereren?';

  @override
  String get regenerateQrConfirmBody =>
      'De oude geprinte QR werkt niet meer. Print en hang de nieuwe code op locatie op.';

  @override
  String get regenerate => 'Opnieuw genereren';

  @override
  String get attendanceNewQrReady => 'Nieuwe aanwezigheids-QR klaar';

  @override
  String get attendanceHowItWorks => 'Hoe het werkt';

  @override
  String get attendanceHowItWorksBody =>
      '1. Print en plak deze QR op de werkplek (een code voor alle ingehuurde freelancers).\n2. Ingehuurde freelancers openen HupWorks en scannen op locatie.\n3. Iedereen bevestigt in- of uitklokken op de telefoon — een keer per dienst.\n4. Bekijk de aanwezigheid van vandaag op het jobdetailscherm.\n\nAnti-fraude: punches vereisen GPS binnen 200 m van je kaartpin. Delen stuurt alleen een posterafbeelding (geen kopieerbare deep link).';

  @override
  String get noOnsiteJobsYet => 'Nog geen jobs op locatie';

  @override
  String get noOnsiteJobsBody =>
      'Je hebt een geaccepteerd overeenkomst op locatie nodig. Je werkgever kiest bij het plaatsen hoe aanwezigheid werkt (QR of zelf melden).';

  @override
  String get findOnsiteJobs => 'Jobs op locatie zoeken';

  @override
  String get selectedJob => 'Geselecteerde job';

  @override
  String get openContract => 'Overeenkomst openen';

  @override
  String get attendanceTimeIn => 'Tijd in';

  @override
  String get attendanceTimeOut => 'Tijd uit';

  @override
  String attendanceWorkedToday(String duration) {
    return 'Vandaag gewerkt: $duration';
  }

  @override
  String attendancePunchTodaySummary(String punch, String duration) {
    return '$punch • $duration vandaag';
  }

  @override
  String get attendanceLessThanOneMin => 'Minder dan 1 min';

  @override
  String attendanceMinutesOnly(int count) {
    return '$count min';
  }

  @override
  String attendanceHoursOnly(int count) {
    return '${count}u';
  }

  @override
  String attendanceHoursMinutes(int hours, int minutes) {
    return '${hours}u ${minutes}m';
  }

  @override
  String get firstDayInstructions => 'Instructies eerste dag';

  @override
  String get instructionsNotAvailable => 'Instructies nog niet beschikbaar.';

  @override
  String get onboardingUseScanQrHint =>
      'Gebruik bij aankomst op locatie Scan aanwezigheids-QR op het contractscherm.';

  @override
  String get noSectionDetails => 'Geen sectiedetails opgegeven.';

  @override
  String get pleaseWaitEllipsis => 'Even geduld…';

  @override
  String get onboardingAcknowledgedLabel =>
      'Je hebt deze instructies bevestigd';

  @override
  String get onboardingReadUnderstood => 'Ik heb gelezen en begrepen';

  @override
  String get onboardingEditorLead =>
      'Deel locatiegegevens, toegang en contacten zodat je hire weet wat te doen op dag één.';

  @override
  String get onboardingResendNotice =>
      'Al verzonden. Opnieuw opslaan en publiceren stuurt een melding naar de freelancer.';

  @override
  String get addDetailsHint => 'Details toevoegen…';

  @override
  String get draftSaved => 'Concept opgeslagen';

  @override
  String get instructionsSentToFreelancer =>
      'Instructies naar freelancer gestuurd';

  @override
  String get saveDraft => 'Concept opslaan';

  @override
  String get publishToFreelancer => 'Publiceren naar freelancer';

  @override
  String get startConversationFirstMessage =>
      'Start een gesprek door je eerste bericht te sturen';

  @override
  String get chatSendFailed => 'Bericht kon niet worden verzonden';

  @override
  String get failedTapToRetry => 'Mislukt — tik om opnieuw te proberen';

  @override
  String get chatAttachment => 'Bijlage';

  @override
  String get calendarYesterday => 'Gisteren';

  @override
  String get noConversationsYet => 'Nog geen gesprekken';

  @override
  String get noConversationsHint =>
      'Start een chat vanaf een freelancer- of werkgeverprofiel';

  @override
  String get noChatMatches => 'Geen resultaten';

  @override
  String get tryDifferentSearch => 'Probeer een andere naam of trefwoord';

  @override
  String get myProfile => 'Mijn profiel';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get periodDay => 'Dag';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodMonth => 'Maand';

  @override
  String get addDeposit => 'Storting toevoegen';

  @override
  String get depositHistory => 'Stortingsgeschiedenis';

  @override
  String balanceWithAmount(String amount) {
    return 'Saldo: $amount';
  }

  @override
  String get editProfileSubtitle => 'Bewerk je profielgegevens';

  @override
  String get fullName => 'Volledige naam';

  @override
  String get enterYourName => 'Voer je naam in';

  @override
  String get phoneNo => 'Telefoonnr.';

  @override
  String get enterPhoneNo => 'Voer telefoonnr. in';

  @override
  String get aboutYourCompany => 'Over je bedrijf';

  @override
  String get aboutCompanyHint =>
      'Korte intro voor freelancers die je jobs bekijken…';

  @override
  String get updating => 'Bijwerken...';

  @override
  String get updateProfile => 'Profiel bijwerken';

  @override
  String get basicInfo => 'Basisinfo';

  @override
  String get professional => 'Professioneel';

  @override
  String get address => 'Adres';

  @override
  String get enterFullAddress => 'Voer je volledige adres in';

  @override
  String get tapSetBirthDate => 'Tik om je geboortedatum in te stellen';

  @override
  String ageHiddenOnProfile(int age) {
    return 'Leeftijd $age';
  }

  @override
  String get birthDateSaved => 'Geboortedatum opgeslagen';

  @override
  String get ageLabel => 'Leeftijd';

  @override
  String get agePrivacyHint =>
      'Je geboortedatum wordt nooit weergegeven. Je leeftijd staat alleen op je openbare profiel als je de schakelaar hieronder aanzet.';

  @override
  String get showAgeOnProfile => 'Toon mijn leeftijd op mijn profiel';

  @override
  String get showAgeOnProfileHint =>
      'Standaard uit. Als dit aan staat, zien werkgevers alleen je leeftijd in hele jaren, nooit je geboortedatum. Die wordt berekend uit je privé geboortedatum hieronder.';

  @override
  String get updateRequiredTitle => 'Update vereist';

  @override
  String get updateRequiredBody =>
      'Deze versie van HupWorks wordt niet meer ondersteund. Werk de app bij om verder te gaan.';

  @override
  String get updateRequiredButton => 'App bijwerken';

  @override
  String get dateOfBirth => 'Geboortedatum';

  @override
  String get profileDescription => 'Profielbeschrijving';

  @override
  String get profileDescriptionHint =>
      'Schrijf een korte beschrijving over jezelf…';

  @override
  String get yourSkills => 'Je vaardigheden';

  @override
  String get skillsOptionalHint =>
      'Optioneel — voeg vaardigheden toe zodat werkgevers je vinden.';

  @override
  String get jobTitleHint => 'bijv. Fabrieksarbeider';

  @override
  String get statPosted => 'Geplaatst';

  @override
  String get myJobPosts => 'Mijn jobs';

  @override
  String countTotal(int count) {
    return '$count totaal';
  }

  @override
  String get noJobsPostedYet => 'Nog geen jobs geplaatst';

  @override
  String get noJobsPostedYetHint =>
      'Plaats een job om aanmeldingen van freelancers te ontvangen.';

  @override
  String get postAJob => 'Job plaatsen';

  @override
  String get avgRating => 'Gem. beoordeling';

  @override
  String get about => 'Over';

  @override
  String get email => 'E-mail';

  @override
  String ageYearsOld(int age) {
    return '$age jaar';
  }

  @override
  String get reviewsFromClientsHint =>
      'Beoordelingen van werkgevers verschijnen hier na voltooide orders.';

  @override
  String get clientProfile => 'Werkgeverprofiel';

  @override
  String get clientNotFound => 'Werkgever niet gevonden';

  @override
  String get freelancerProfile => 'Freelancerprofiel';

  @override
  String get freelancerNotFound => 'Freelancer niet gevonden';

  @override
  String couldNotLoadProfile(String message) {
    return 'Profiel laden mislukt: $message';
  }

  @override
  String get jobsPosted => 'Jobs geplaatst';

  @override
  String get memberSince => 'Lid sinds';

  @override
  String get noneYet => 'Nog geen';

  @override
  String get noReviewsForClientYet =>
      'Nog geen beoordelingen voor deze werkgever.';

  @override
  String get viewServices => 'Diensten bekijken';

  @override
  String get noActiveServiceListing => 'Nog geen actieve dienstvermelding.';

  @override
  String get favouriteList => 'Opgeslagen jobs';

  @override
  String get removedFromFavourites => 'Verwijderd uit opgeslagen';

  @override
  String get addedToFavourites => 'Job opgeslagen';

  @override
  String get priceColon => 'Prijs: ';

  @override
  String get service => 'Dienst';

  @override
  String get serviceDetails => 'Dienstdetails';

  @override
  String get orderNow => 'Nu bestellen';

  @override
  String errorLoadingService(String message) {
    return 'Dienst laden mislukt: $message';
  }

  @override
  String get noDescriptionAvailable => 'Geen beschrijving beschikbaar.';

  @override
  String get deliveryDays => 'Leverdagen';

  @override
  String get revisions => 'Revisies';

  @override
  String get unlimited => 'Onbeperkt';

  @override
  String totalReviewsCount(int count) {
    return 'Totaal $count beoordelingen';
  }

  @override
  String get anonymous => 'Anoniem';

  @override
  String get orderPlacedSuccess => 'Bestelling geplaatst!';

  @override
  String get missingOrderDetails => 'Contract- of freelancergegevens ontbreken';

  @override
  String errorPlacingOrder(String message) {
    return 'Bestelling plaatsen mislukt: $message';
  }

  @override
  String get writeReview => 'Schrijf een review';

  @override
  String get publishing => 'Publiceren…';

  @override
  String get publishReview => 'Review publiceren';

  @override
  String get pleaseChooseStarRating => 'Kies eerst een sterrenbeoordeling.';

  @override
  String get reviewYourExperience => 'Beoordeel je ervaring';

  @override
  String get rateOverallExperience =>
      'Hoe beoordeel je je algehele ervaring met deze freelancer?';

  @override
  String get freelancerForContract => 'Freelancer voor dit overeenkomst';

  @override
  String get selectRating => 'Selecteer beoordeling';

  @override
  String get yourFeedback => 'Je feedback';

  @override
  String get feedbackHint => 'Deel wat goed ging of wat beter kan…';

  @override
  String get uploadImageOptional => 'Afbeelding uploaden (optioneel)';

  @override
  String get tapToAdd => 'Tik om toe te voegen';

  @override
  String get removePhoto => 'Foto verwijderen';

  @override
  String get reviewAlreadySubmitted =>
      'Je hebt al een review ingediend voor deze order.';

  @override
  String couldNotPublishReview(String message) {
    return 'Review publiceren mislukt: $message';
  }

  @override
  String couldNotOpenPicker(String message) {
    return 'Keuzescherm openen mislukt: $message';
  }

  @override
  String get mapMovePinJob =>
      'Verplaats de kaart zodat de pin de werkplek markeert.';

  @override
  String get mapMovePinProfile =>
      'Verplaats de kaart zodat de pin je locatie markeert.';

  @override
  String get mapUseThisLocation => 'Deze locatie gebruiken';

  @override
  String mapAddressLookupFailed(String message) {
    return 'Adres opzoeken mislukt: $message';
  }

  @override
  String get mapNoAddressForPoint =>
      'Geen adres voor dit punt. Probeer de kaart te verplaatsen.';

  @override
  String get mapNoCityCountryFound =>
      'Geen stad of land gevonden. Zoom verder in.';

  @override
  String get pickLocationOnMap => 'Locatie op kaart kiezen';

  @override
  String get mapPinConfirmHint => 'Centreer de pin op je plek en bevestig.';

  @override
  String get mapOrType => 'Kaart of typen';

  @override
  String get supportCommonQuestions => 'Veelgestelde vragen';

  @override
  String get supportLiveChat => 'Live chat';

  @override
  String get supportProfileLoadFailed =>
      'Profiel laden voor supportchat mislukt.';

  @override
  String get supportLiveChatNotConfigured =>
      'Live chat is nog niet geconfigureerd.';

  @override
  String get supportTawkEnvHint =>
      'Voeg TAWK_DIRECT_CHAT_LINK en TAWK_DIRECT_CHAT_LINK_NL toe aan je .env (zie .env.example). Stel de widgettaal in op tawk.to. FAQ blijft in het eerste tabblad.';

  @override
  String get supportNoQuestionsYet => 'Nog geen vragen beschikbaar.';

  @override
  String get supportStillNeedHelp => 'Nog hulp nodig? Chat met ons';

  @override
  String get pleaseEnterValidAmount => 'Voer een geldig bedrag in';

  @override
  String get depositSubmittedSuccess => 'Storting ingediend!';

  @override
  String get submitting => 'Indienen...';

  @override
  String get submit => 'Indienen';

  @override
  String get noDepositHistory => 'Geen stortingsgeschiedenis';

  @override
  String get enterAmount => 'Voer bedrag in';

  @override
  String get creditOrDebitCard => 'Credit- of debetkaart';

  @override
  String get processingOrder => 'We verwerken\nje bestelling';

  @override
  String get stayTuned => 'Even geduld...';

  @override
  String get chooseYourAction => 'Kies je actie';

  @override
  String get openGallery => 'Galerij openen';

  @override
  String get openFile => 'Bestand openen';

  @override
  String get congratulations => 'Gefeliciteerd!';

  @override
  String get profileSetupCompleteBody =>
      'Je profiel is voltooid. Je kunt later nog wijzigingen maken.';

  @override
  String get cancelJobConfirmTitle =>
      'Weet je zeker dat je je\njob wilt annuleren!';

  @override
  String get noLabel => 'Nee';

  @override
  String get yesLabel => 'Ja';

  @override
  String get cancelOrderWhy => 'Waarom annuleer je de order?';

  @override
  String get enterReason => 'Voer reden in';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get reviewSuccessTitle => 'Gelukt';

  @override
  String get reviewSuccessBody => 'Bedankt, je review is gepubliceerd';

  @override
  String get gotIt => 'Begrepen!';

  @override
  String get transferTo => 'Overmaken naar';

  @override
  String get account => 'Account';

  @override
  String get orderCompleted => 'Order voltooid';

  @override
  String get detailsLabel => 'Details';

  @override
  String get profileUpdatedShort => 'Profiel bijgewerkt!';

  @override
  String get filterAll => 'Alles';

  @override
  String get refreshTooltip => 'Vernieuwen';

  @override
  String get noContractsYet => 'Nog geen overeenkomsten';

  @override
  String get noContractsYetClientHint =>
      'Huur iemand in op een job om hier een overeenkomst te starten.';

  @override
  String get noContractsYetSellerHint =>
      'Meld je aan op jobs en word ingehuurd — overeenkomsten verschijnen hier.';

  @override
  String get noFilteredContractsHint =>
      'Probeer een andere statusfilter, of wis filters om alle overeenkomsten te zien.';

  @override
  String noFilteredContracts(String status) {
    return 'Geen $status overeenkomsten';
  }

  @override
  String get contractOverdue => 'Te laat';

  @override
  String deadlineDaysHoursLeft(int days, int hours) {
    return '${days}d ${hours}u resterend';
  }

  @override
  String deadlineHoursMinutesLeft(int hours, int minutes) {
    return '${hours}u ${minutes}m resterend';
  }

  @override
  String deadlineMinutesLeft(int minutes) {
    return '${minutes}m resterend';
  }

  @override
  String contractStartedOn(String date) {
    return 'Gestart $date';
  }

  @override
  String get amountCaps => 'BEDRAG';

  @override
  String get orderDetailsTitle => 'Contractdetails';

  @override
  String orderIdHash(String id) {
    return 'Contract-ID #$id';
  }

  @override
  String get sellerColon => 'Freelancer:';

  @override
  String get clientColon => 'Werkgever:';

  @override
  String get labelTitle => 'Titel';

  @override
  String get labelServiceInfo => 'Details';

  @override
  String get labelDuration => 'Duur';

  @override
  String get labelStatus => 'Status';

  @override
  String get labelRevisions => 'Revisies';

  @override
  String get orderSummary => 'Contractoverzicht';

  @override
  String get subtotal => 'Subtotaal';

  @override
  String get labelTotal => 'Totaal';

  @override
  String get deliveryDate => 'Leverdatum';

  @override
  String get readMoreSuffix => '..Lees meer';

  @override
  String get readLessSuffix => '..Lees minder';

  @override
  String get closeAction => 'Sluiten';

  @override
  String get contractCancelledSnack => 'Overeenkomst geannuleerd';

  @override
  String get contractKeptActive => 'Overeenkomst actief gehouden';

  @override
  String get markJobComplete => 'Job als voltooid markeren';

  @override
  String get completingEllipsis => 'Voltooien…';

  @override
  String get markJobCompleteTitle => 'Deze job als voltooid markeren?';

  @override
  String markJobCompleteDeliveredBody(String seller) {
    return 'Je bevestigt dat je het werk van $seller via hun levering hebt ontvangen. Het overeenkomst sluit als voltooid en je kunt daarna een review achterlaten.';
  }

  @override
  String markJobCompleteManualBody(String seller) {
    return 'Je staat op het punt dit overeenkomst als afgerond te sluiten. Gebruik dit wanneer je de deliverables van $seller hebt ontvangen (via chat of bestanden), ook als ze nog geen levering hebben ingediend.';
  }

  @override
  String get notYet => 'Nog niet';

  @override
  String get yesCompleteJob => 'Ja, job voltooien';

  @override
  String get jobMarkedCompleteThanks => 'Job gemarkeerd als voltooid. Bedankt!';

  @override
  String get leaveReviewTitle => 'Review achterlaten?';

  @override
  String get leaveReviewBody =>
      'Reviews helpen andere werkgevers en belonen goed werk.';

  @override
  String get later => 'Later';

  @override
  String couldNotCompleteJob(String message) {
    return 'Job kon niet worden voltooid: $message';
  }

  @override
  String get couldNotOpenReviewMissingSeller =>
      'Review kon niet worden geopend (freelancer ontbreekt).';

  @override
  String get sellerSubmittedDelivery => 'Freelancer heeft werk opgeleverd';

  @override
  String get yourDelivery => 'Jouw levering';

  @override
  String get deliveredCalloutBody =>
      'Bekijk wat ze hebben gestuurd. Als je tevreden bent, tik hieronder op Job voltooien om het contract te sluiten. Chat met de freelancer via het ⋮-menu bovenaan.';

  @override
  String get openContractCalloutBody =>
      'Je freelancer moet de levering indienen voordat je deze overeenkomst kunt voltooien. Gebruik de knop Bericht hieronder om met de freelancer te chatten.';

  @override
  String cancellationRequestBannerBody(String seller) {
    return '$seller vroeg om dit overeenkomst te annuleren. Je kunt goedkeuren of het actief houden. Reageer je niet binnen 48 uur, dan blijft het overeenkomst actief.';
  }

  @override
  String get respondUsingBanner => 'Reageer via de banner hierboven.';

  @override
  String get reviewSubmittedForOrder =>
      'Je hebt een review ingediend voor deze order.';

  @override
  String errorLoadingOrder(String message) {
    return 'Fout bij laden order: $message';
  }

  @override
  String errorLoadingOrders(String message) {
    return 'Fout bij laden orders: $message';
  }

  @override
  String get onboardingNotSet => 'Niet ingesteld';

  @override
  String get onboardingAcknowledgedShort => 'Bevestigd';

  @override
  String get onboardingAwaitingAck => 'Wacht op bevestiging';

  @override
  String get theSeller => 'de freelancer';

  @override
  String get roleSeller => 'Freelancer';

  @override
  String get roleClient => 'Werkgever';

  @override
  String get cancellationRequestSent48h =>
      'Annuleringsverzoek verzonden. Wacht op reactie werkgever (48u).';

  @override
  String get cancellationRequestWithdrawn => 'Annuleringsverzoek ingetrokken';

  @override
  String get orderMarkedComplete => 'Order gemarkeerd als voltooid';

  @override
  String get withdrawingEllipsis => 'Intrekken…';

  @override
  String get requestCancel => 'Annuleren aanvragen';

  @override
  String get completeOrder => 'Order voltooien';

  @override
  String get waitingForClientApproval =>
      'Wacht op goedkeuring van de werkgever';

  @override
  String get waitingForDelivery => 'Wacht op levering';

  @override
  String get waitingForClientResponse => 'Wacht op reactie werkgever';

  @override
  String get sellerCancellationPendingBody =>
      'Je annuleringsverzoek is verzonden. De werkgever heeft tot 48 uur om goed te keuren of het overeenkomst actief te houden.';

  @override
  String get contractCancelledTitle => 'Overeenkomst geannuleerd';

  @override
  String get viewFirstDayInstructions => 'Instructies eerste dag bekijken';

  @override
  String get readFirstDayInstructions => 'Instructies eerste dag lezen';

  @override
  String get firstDayInstructionsSharedBody =>
      'Je werkgever deelde locatie, toegang en contacten voor deze job.';

  @override
  String get openInstructions => 'Instructies openen';

  @override
  String errorLoadingApplications(String message) {
    return 'Fout bij laden aanmeldingen: $message';
  }

  @override
  String get messageClientTooltip => 'Bericht werkgever';

  @override
  String get openAttendance => 'Aanwezigheid openen';

  @override
  String get instructionsReadyTap => 'Instructies klaar, lees hier';

  @override
  String get rateExperienceWithClient =>
      'Hoe beoordeel je je ervaring met deze werkgever?';

  @override
  String get postedThisContract => 'Plaatste dit overeenkomst';

  @override
  String errorLoadingJobPosts(String message) {
    return 'Fout bij laden jobs: $message';
  }

  @override
  String get jobPostClosed => 'Job gesloten';

  @override
  String get addFirstDayInstructionsTitle =>
      'Instructies eerste dag toevoegen?';

  @override
  String get addFirstDayInstructionsBody =>
      'Deel kantoorlocatie, toegang en regels zodat je nieuwe hire weet wat te doen vóór dag één.';

  @override
  String get addInstructionsNow => 'Nu instructies toevoegen';

  @override
  String get sendLater => 'Later versturen';

  @override
  String get contractNotFoundForHire =>
      'Geen overeenkomst gevonden voor deze hire.';

  @override
  String get applicationRejected => 'Aanmelding afgewezen';

  @override
  String get hireFreelancerTitle => 'Freelancer inhuren?';

  @override
  String get hireAction => 'Inhuren';

  @override
  String get rejectApplicationTitle => 'Aanmelding afwijzen?';

  @override
  String rejectApplicationConfirmBody(String name) {
    return 'Aanmelding van $name afwijzen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get closeJobTitle => 'Deze job sluiten?';

  @override
  String get closeJobConfirmBody =>
      'Deze job wordt gesloten voor nieuwe aanmelders. Bestaande aanmeldingen blijven op je lijst.';

  @override
  String get closeJob => 'Job sluiten';

  @override
  String get attendanceSettingsUpdated =>
      'Aanwezigheidsinstellingen bijgewerkt';

  @override
  String get jobPostedSuccess => 'Job succesvol geplaatst!';

  @override
  String get pleaseEnterJobTitle => 'Voer een jobtitel in';

  @override
  String get pleaseSelectCategory => 'Selecteer een categorie';

  @override
  String get enterValidCategory => 'Voer een geldige categorie in';

  @override
  String get pleaseEnterDescription => 'Voer een beschrijving in';

  @override
  String get pleaseEnterLocation => 'Voer een locatie in';

  @override
  String get createJobStepBasics => 'Basis';

  @override
  String get createJobStepDetails => 'Details';

  @override
  String get createJobStepLocation => 'Locatie';

  @override
  String get createJobStepBudget => 'Budget';

  @override
  String get createJobPostTitle => 'Job plaatsen';

  @override
  String get shortJobTitleHint => 'Korte titel voor het werk';

  @override
  String get categoryNameLabel => 'Categorienaam';

  @override
  String get categoryNameHint => 'bijv. Schoonmaker, Bakker';

  @override
  String get describeJobLabel => 'Beschrijf de job';

  @override
  String get describeJobHint => 'Scope, planning, vaardigheden';

  @override
  String get workersNeeded => 'Benodigde freelancers';

  @override
  String workersNeededCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count freelancers nodig',
      one: '1 freelancer nodig',
    );
    return '$_temp0';
  }

  @override
  String get openHiringNoLimit => 'Open werving — geen vaste limiet';

  @override
  String get limitHiresToCount => 'Beperk hires tot dit aantal';

  @override
  String get budgetMinLabel => 'Min';

  @override
  String get budgetMaxLabel => 'Max';

  @override
  String get budgetMinHint => 'Min (optioneel)';

  @override
  String get budgetMaxHint => 'Max (optioneel)';

  @override
  String get invalidBudgetAmount => 'Voer een geldig budgetbedrag in';

  @override
  String get budgetMaxBelowMin =>
      'Het maximumbudget moet minstens het minimum zijn';

  @override
  String get rateTypeLabel => 'Tarieftype';

  @override
  String get budgetBasisFixed => 'Vast — totaal project';

  @override
  String get budgetBasisPerHour => 'Per uur';

  @override
  String get budgetBasisPerDay => 'Per dag';

  @override
  String get budgetBasisPerMonth => 'Per maand';

  @override
  String get postingEllipsis => 'Plaatsen…';

  @override
  String get reviewAndPost => 'Controleren & plaatsen';

  @override
  String get nextStep => 'Volgende';

  @override
  String maxJobSkillsSnackbar(int max) {
    return 'Je kunt maximaal $max vaardigheden toevoegen.';
  }

  @override
  String get shiftTimesBothOrNeither =>
      'Stel zowel start- als eindtijd in, of laat beide leeg.';

  @override
  String get createJobBasicsSubtitle =>
      'Titel, categorie, vaardigheden en jobtype.';

  @override
  String get createJobDetailsSubtitle =>
      'Beschrijf het werk en hoeveel mensen je nodig hebt.';

  @override
  String get createJobLocationSubtitle =>
      'Op locatie of remote, en waar het werk plaatsvindt.';

  @override
  String get createJobBudgetSubtitle =>
      'Optioneel salarisbereik, daarna controleren en plaatsen.';

  @override
  String savedAsCategory(String name) {
    return 'Opgeslagen als: $name';
  }

  @override
  String get jobSkillsTagHint =>
      'Tag vaardigheden die freelancers nodig hebben (optioneel).';

  @override
  String get shiftSchedule => 'Dienstrooster';

  @override
  String get shiftScheduleHint =>
      'Optionele werktijden (bijv. 06:00–15:00). Aanwezigheid kan worden vastgelegd van 1 uur ervoor tot 1 uur erna. Leeg = de hele kalenderdag (UTC).';

  @override
  String get workDateLabel => 'Werkdatum';

  @override
  String get optionalLabel => 'Optioneel';

  @override
  String get shiftStartLabel => 'Start';

  @override
  String get shiftEndLabel => 'Einde';

  @override
  String get hiringSection => 'Werving';

  @override
  String get numberToHire => 'Aantal te werven';

  @override
  String get noCapUntilCloseJob => 'Geen limiet tot je de job sluit';

  @override
  String get budgetAppliesAs => 'Budget geldt als';

  @override
  String get reviewSection => 'Controleren';

  @override
  String get categoryLabel => 'Categorie';

  @override
  String get shiftLabel => 'Dienst';

  @override
  String get workersLabel => 'Freelancers';

  @override
  String get noLimitLabel => 'Geen limiet';

  @override
  String get locationOnSite => 'Op locatie';

  @override
  String get locationRemote => 'Remote';

  @override
  String get thisFreelancer => 'deze freelancer';

  @override
  String hireConfirmUnlimited(String name, String price) {
    return 'Aanmelding van $name ($price) accepteren? De job blijft open zodat je meer freelancers kunt inhuren tot je hem sluit.';
  }

  @override
  String hireConfirmFillsAll(String name, String price, int filled, int cap) {
    return 'Aanmelding van $name ($price) accepteren? Dit vult je laatste plek ($filled van $cap). De job sluit voor nieuwe aanmelders. Andere aanmeldingen blijven open — wijs ze alleen af als je ze niet wilt.';
  }

  @override
  String hireConfirmRemaining(
      String name, String price, int remaining, int filled, int cap) {
    return 'Aanmelding van $name ($price) accepteren? Na deze hire heb je nog $remaining open plekken ($filled van $cap gevuld). Andere openstaande aanmeldingen blijven open.';
  }

  @override
  String get hiredJobFull =>
      'Ingehuurd! Deze job is vol en gesloten voor nieuwe aanmelders.';

  @override
  String get hiredContractCreated => 'Ingehuurd! Overeenkomst aangemaakt.';

  @override
  String get jobPostFallback => 'Job';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get dateLabel => 'Datum';

  @override
  String get areaLabel => 'Gebied';

  @override
  String applicationsCount(int count) {
    return 'Aanmeldingen ($count)';
  }

  @override
  String get messageFreelancerTooltip => 'Bericht freelancer';

  @override
  String get attendanceQrShort => 'Aanwezigheids-QR';

  @override
  String get attendanceLocationRequired =>
      'Zet locatie aan zodat we kunnen controleren dat je op de werklocatie bent.';

  @override
  String get attendanceJobSiteNotSet => 'Werklocatie niet ingesteld';

  @override
  String get attendanceTooFarFromSite =>
      'Je moet op de werklocatie zijn om aanwezigheid te registreren. Ga dichterbij en probeer opnieuw.';

  @override
  String get attendanceOutsideShiftWindow => 'Buiten het dienstrooster';

  @override
  String get attendanceShiftAlreadyComplete =>
      'Aanwezigheid voor deze dienst al afgerond';

  @override
  String get attendanceShiftAlreadyCompleteMessage =>
      'Je hebt voor deze dienst al in- en uitgeklokt.';

  @override
  String get attendanceAlreadyCheckedInThisShift =>
      'Al ingecheckt voor deze dienst';

  @override
  String get attendanceAlreadyCheckedInThisShiftMessage =>
      'Je hebt al ingecheckt voor deze dienst.';

  @override
  String get attendanceAlreadyClockedOutThisShift =>
      'Al uitgeklokt voor deze dienst';

  @override
  String get alreadyCheckedInThisShift => 'Al ingecheckt voor deze dienst';

  @override
  String get readyForShiftCheckIn => 'Klaar voor dienst-check-in';

  @override
  String get notClockedInThisShift => 'Nog niet ingeklokt voor deze dienst';

  @override
  String get attendanceQrOnceShiftHint =>
      'Deze job gebruikt één check-in-scan per dienst (geen uitklok-scan).';

  @override
  String get checkInForThisShift => 'Check in voor deze dienst';

  @override
  String get jobSitePinRequiredForQr =>
      'Zet een kaartpin op de werklocatie voor QR-aanwezigheid';

  @override
  String get jobSitePinRequiredTitle => 'Werklocatie-pin vereist';

  @override
  String get jobSitePinRequiredBody =>
      'QR-aanwezigheid werkt alleen op locatie. Zet eerst een kaartpin voor deze job voordat je de QR toont.';

  @override
  String get setMapPin => 'Kaartpin zetten';

  @override
  String get jobSitePinPickerTitle => 'Werklocatie-pin';

  @override
  String get pinOnMap => 'Pin op kaart';

  @override
  String get changeMapPin => 'Kaartpin wijzigen';

  @override
  String stepProgressWithLabel(int current, int total, String label) {
    return 'Stap $current van $total · $label';
  }

  @override
  String totalJobPostCount(int count) {
    return 'Totaal jobs ($count)';
  }

  @override
  String get applicationsSection => 'Aanmeldingen';

  @override
  String get rejectApplication => 'Afwijzen';

  @override
  String get freelancerDefault => 'Freelancer';

  @override
  String get submitOfferTitle => 'Aanmelding indienen';

  @override
  String get applyAtClientRate => 'Meld je aan tegen werkgevertarief';

  @override
  String get agreeToClientRate => 'Akkoord met\nwerkgevertarief';

  @override
  String get customBid => 'Eigen\nbod';

  @override
  String get offerNoPostedRateWarning =>
      'Deze job heeft geen gepubliceerd tarief. Voer een eigen bedrag in.';

  @override
  String get offerSentAtPostedRate =>
      'Aanmelding verzonden tegen werkgevertarief';

  @override
  String get offerSentSuccess => 'Je aanmelding is verzonden';

  @override
  String get successTitle => 'Gelukt';

  @override
  String get somethingWentWrong => 'Er ging iets mis';

  @override
  String get chatLoadTimeout =>
      'Laden duurde te lang. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get chatLoadFailedHint =>
      'We konden je gesprekken niet laden. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get headsUp => 'Let op';

  @override
  String get youAreOffline =>
      'Je bent offline. Sommige acties werken mogelijk niet.';

  @override
  String get applyWithoutCounterBody =>
      'Je meldt je aan tegen het tarief van de werkgever. Zij zien je aanmelding tegen dat tarief.';

  @override
  String get clientPostedRate => 'Gepubliceerd tarief werkgever';

  @override
  String yourApplicationAmount(String amount) {
    return 'Je aanmelding: $amount';
  }

  @override
  String get customBidIntroWithBudget =>
      'Voer je eigen prijs in als je een ander bedrag wilt vragen dan het budget van de werkgever.';

  @override
  String get customBidIntroNoBudget =>
      'Deze job heeft geen budget — voer het bedrag in dat je vraagt.';

  @override
  String clientPostedPrefix(String amount) {
    return 'Werkgever plaatste: $amount';
  }

  @override
  String get yourOfferAmount => 'Jouw aanmeldingsbedrag';

  @override
  String get enterYourBid => 'Voer je prijs in';

  @override
  String get quoteAsLabel => 'Offreren als';

  @override
  String get quoteTotal => 'Totaal';

  @override
  String get quotePerHour => '/ uur';

  @override
  String get quotePerDay => '/ dag';

  @override
  String get quotePerMonth => '/ maand';

  @override
  String get offerMessageOptional => 'Bericht (optioneel)';

  @override
  String get offerMessageHint => 'Optionele notitie voor de werkgever…';

  @override
  String offerMessageMinHint(int count) {
    return 'Als je een bericht toevoegt, gebruik dan minstens $count tekens';
  }

  @override
  String offerMessageMinChars(int count) {
    return 'Schrijf minstens $count tekens in je bericht';
  }

  @override
  String offerMessageCharCount(int current, int min) {
    return '$current / $min tekens minimum';
  }

  @override
  String get findJobsTitle => 'Jobs zoeken';

  @override
  String get couldNotLoadSkillsFilter =>
      'Vaardighedenfilter kon niet worden geladen. Trek later om te vernieuwen.';

  @override
  String get buyerRequestDetailsTitle => 'Jobdetails';

  @override
  String get submitOfferAction => 'Aanmelding indienen';

  @override
  String get cannotSubmitApplication => 'Kan niet aanmelden';

  @override
  String get applicationsReceived => 'Aanmeldingen';

  @override
  String offersCount(int count) {
    return '$count aanmeldingen';
  }

  @override
  String get locationLabel => 'Locatie';

  @override
  String get ellipsisBusy => '…';

  @override
  String couldNotOpenChatWithDetail(String message) {
    return 'Kon chat niet openen: $message';
  }

  @override
  String get chooseFromGallery => 'Kies uit galerij';

  @override
  String get filterClear => 'Wis';

  @override
  String get filterApply => 'Toepassen';

  @override
  String get clearFilters => 'Filters wissen';

  @override
  String get deliverOrderTitle => 'Werk opleveren';

  @override
  String get pleaseDescribeDelivery => 'Beschrijf uw levering';

  @override
  String get orderDeliveredSuccess => 'Bestelling succesvol afgeleverd!';

  @override
  String get maxSize1Gb => 'Max. grootte 1 GB';

  @override
  String get addCustomSkill => 'Vaardigheid toevoegen';

  @override
  String skillAlreadyAdded(String skill) {
    return 'U heeft \"$skill\" al toegevoegd';
  }

  @override
  String get bidOfferLabel => 'Prijs van aanmelding';

  @override
  String get counterOfferLabel => 'Tegenbod';

  @override
  String get counterOfferAction => 'Tegenbod';

  @override
  String get counterOfferTitle => 'Tegenbod sturen';

  @override
  String get counterOfferBody =>
      'Stel een ander tarief voor. Dit werkt het aanbiedingsbedrag bij voordat je inhuurt.';

  @override
  String get counterOfferAmountHint => 'Voorgesteld bedrag';

  @override
  String get counterOfferNoteHint => 'Optionele notitie voor de freelancer';

  @override
  String get counterOfferSent => 'Tegenbod verzonden';

  @override
  String get threadContextTitle => 'Gerelateerd werk';

  @override
  String get threadContextSubtitle =>
      'Actieve jobs en overeenkomsten met deze persoon';

  @override
  String threadContextRelatedCount(int count) {
    return '$count gerelateerde items';
  }

  @override
  String get threadContextLoading => 'Gerelateerd werk laden…';

  @override
  String get chatFilterApplications => 'Aanmeldingen';

  @override
  String get chatFilterActive => 'Actief';

  @override
  String get chatFilterPast => 'Verleden';

  @override
  String get chatTagApplication => 'Aanmelding';

  @override
  String get chatTagActive => 'Actief';

  @override
  String get chatTagPast => 'Verleden';

  @override
  String get noChatsInFilter => 'Geen chats in dit filter';

  @override
  String get noChatsInFilterHint =>
      'Probeer een ander filter of start een chat vanaf een profiel';

  @override
  String get proposalCaps => 'AANMELDING';

  @override
  String get labelColon => ':';

  @override
  String get requiredFieldMark => '*';

  @override
  String get writeReviewAction => 'Beoordeling schrijven';

  @override
  String deliveryDaysCount(int count) {
    return '$count Dagen';
  }

  @override
  String get delete => 'Verwijderen';

  @override
  String get jobAlertsTitle => 'Jobmeldingen';

  @override
  String get jobAlertNew => 'Nieuwe melding';

  @override
  String get jobAlertEdit => 'Melding bewerken';

  @override
  String get jobAlertsEmpty =>
      'Sla regels op voor vaardigheden en afstand. We sturen een melding bij passende jobs.';

  @override
  String get jobAlertUntitled => 'Jobmelding';

  @override
  String get jobAlertDeleteTitle => 'Melding verwijderen?';

  @override
  String get jobAlertDeleteMessage =>
      'Je ontvangt geen meldingen meer voor deze regel.';

  @override
  String get jobAlertMatchesAllJobs => 'Alle open jobs';

  @override
  String get jobAlertAnyDistance => 'Elke afstand';

  @override
  String get jobAlertIncludesRemote => 'Inclusief remote';

  @override
  String jobAlertWithinKm(int km) {
    return 'Binnen $km km';
  }

  @override
  String jobAlertCategoriesCount(int count) {
    return '$count categorieën';
  }

  @override
  String get jobAlertNameLabel => 'Naam melding (optioneel)';

  @override
  String get jobAlertNameHint => 'bijv. Loodgieter in de buurt';

  @override
  String get jobAlertEnabled => 'Meldingen aan';

  @override
  String get jobAlertSkillsSection => 'Vaardigheden';

  @override
  String get jobAlertAddSkill => 'Vaardigheid toevoegen';

  @override
  String get jobAlertCategoriesSection => 'Categorieën';

  @override
  String get jobAlertAnyCategory => 'Elke categorie';

  @override
  String get jobAlertPickCategories => 'Kies categorieën';

  @override
  String get jobAlertJobTypeSection => 'Type shift';

  @override
  String get jobAlertLocationSection => 'Jouw locatie';

  @override
  String get jobAlertLocationSet => 'Locatie opgeslagen voor afstand';

  @override
  String get jobAlertLocationMissing =>
      'Kies je locatie op de kaart voor afstandsmeldingen.';

  @override
  String get jobAlertLimitDistance => 'Alleen jobs in de buurt';

  @override
  String get jobAlertIncludeRemote => 'Remote jobs meenemen';

  @override
  String get jobAlertNeedProfileLocation =>
      'Kies eerst je locatie op de kaart voordat je een afstand instelt.';

  @override
  String get jobAlertSaveFromFilter => 'Opslaan als jobmelding';

  @override
  String get jobAlertsAppBarTooltip => 'Jobmeldingen';

  @override
  String get workTrustSectionTitle => 'Geverifieerd werk';

  @override
  String get workTrustSectionSubtitle =>
      'Gebaseerd op voltooide on-site overeenkomsten en aanwezigheidsregistraties op HupWorks—geen betaalde badges.';

  @override
  String get workTrustStatCompletedOnsite => 'On-site voltooid';

  @override
  String get workTrustStatVerifiedCheckins => 'Geverifieerde check-ins';

  @override
  String get workTrustStatVerifiedDays => 'Geverifieerde dagen';

  @override
  String get workTrustHighlightsTitle => 'Recent on-site werk';

  @override
  String get workTrustAttendanceVerifiedTooltip =>
      'Aanwezigheid geregistreerd voor deze job';

  @override
  String workTrustCompletedMonthLabel(String month, int year) {
    return '$month $year';
  }

  @override
  String get tapSetBirthDateRequired =>
      'Tik om je geboortedatum in te stellen (verplicht)';

  @override
  String ageBirthDateStaysPrivate(int age) {
    return 'Leeftijd $age (geboortedatum blijft privé)';
  }

  @override
  String get pleaseSetDateOfBirth => 'Stel je geboortedatum in';

  @override
  String get pleaseUploadClearProfilePhoto =>
      'Upload een duidelijke profielfoto';

  @override
  String get pleaseUploadIdSelfie => 'Upload een selfie met je ID in de hand';

  @override
  String get leaveSetupTitle => 'Setup verlaten?';

  @override
  String get leaveSetupMessage => 'Log later opnieuw in om verder te gaan.';

  @override
  String get requiredDetails => 'Verplichte gegevens';

  @override
  String get requiredDetailsHint =>
      'Functietitel en leeftijd helpen werkgevers je te vertrouwen. Je naam komt van je registratie.';

  @override
  String get ageDateOfBirth => 'Leeftijd / geboortedatum';

  @override
  String get ageShownBirthPrivate =>
      'Je leeftijd wordt op je profiel getoond. Je geboortedatum blijft privé.';

  @override
  String get optionalDetails => 'Optionele gegevens';

  @override
  String get optionalDetailsHint =>
      'Je kunt deze overslaan en later invullen via Profiel bewerken.';

  @override
  String get profilePhotoGuidelineHint =>
      'Een duidelijke foto van voren helpt bij verificatie. Bij voorkeur een effen witte achtergrond.';

  @override
  String get photoDoLabel => 'Wel: gezicht van voren, heldere achtergrond';

  @override
  String get photoDontLabel => 'Niet: zijaanzicht / zonnebril';

  @override
  String get photoTipFaceCamera => 'Kijk recht in de camera (geen zijaanzicht)';

  @override
  String get photoTipBackground =>
      'Effen / witte achtergrond, gelijkmatige belichting';

  @override
  String get photoTipNoAccessories => 'Geen zonnebril, pet of zware filters';

  @override
  String get photoTipShoulders => 'Schouders zichtbaar; slechts één persoon';

  @override
  String get identityVerification => 'Identiteitsverificatie';

  @override
  String get identityVerificationSetupHint =>
      'Upload een selfie met je officiële ID naast je gezicht. Een beheerder beoordeelt je selfie met ID apart van je profielfoto — je ziet “in behandeling” tot elk is goedgekeurd.';

  @override
  String get idDoLabel => 'Wel: gezicht + ID duidelijk';

  @override
  String get idDontLabel => 'Niet: ID bedekken / schittering';

  @override
  String get idTipHoldNextToFace =>
      'Houd ID naast je gezicht — beide volledig zichtbaar';

  @override
  String get idTipGoodLighting =>
      'Goede belichting; vermijd schittering op het ID';

  @override
  String get idTipFourCorners =>
      'Alle vier hoeken van het ID zichtbaar; vingers alleen op de randen';

  @override
  String get idTipNoAccessories => 'Geen pet, zonnebril of filters';

  @override
  String get uploadIdFaceSelfie => 'Upload ID + gezicht-selfie';

  @override
  String get submittedPendingAdminReview => 'Ingediend — wacht op beoordeling';

  @override
  String get updateAndSubmitForReview => 'Bijwerken & indienen ter beoordeling';

  @override
  String get submitForReview => 'Indienen ter beoordeling';

  @override
  String get faceIdPendingHint =>
      'Selfie met ID is ingediend maar nog niet goedgekeurd (+50 punten na acceptatie). Profielfoto wordt apart beoordeeld.';

  @override
  String get faceIdVerifiedHint =>
      'Selfie met ID geaccepteerd. Een nieuwe selfie reset alleen de beoordeling van de selfie met ID.';

  @override
  String get selfieWithId => 'Selfie met ID';

  @override
  String get selfieWithIdHint =>
      'Houd je officiële ID naast je gezicht. Een beheerder beoordeelt dit later.';

  @override
  String get yourSubmittedPhoto => 'Je ingediende foto';

  @override
  String get newPhotoSelectedTapToChange =>
      'Nieuwe foto geselecteerd — tik om te wijzigen';

  @override
  String get tapToChangePhoto => 'Tik om foto te wijzigen';

  @override
  String trustScoreSubtitle(int score) {
    return '$score/100 betrouwbaarheidsscore';
  }

  @override
  String get fullyVerified => 'Volledig geverifieerd';

  @override
  String get awaitingAdminReview => 'Wacht op beoordeling';

  @override
  String get completeVerification => 'Verificatie afronden';

  @override
  String get verificationScoreHint =>
      'Profielfoto en selfie met ID worden apart beoordeeld (elk 50 punten).';

  @override
  String get profilePhotoLabel => 'Profielfoto';

  @override
  String get faceIdSelfieLabel => 'Selfie met ID';

  @override
  String get acceptedByAdmin => 'Geaccepteerd door beheerder';

  @override
  String get rejectedPleaseUpdatePhoto => 'Afgewezen — update je foto';

  @override
  String get rejectedPleaseUpdateSelfie => 'Afgewezen — update je selfie';

  @override
  String get submittedAwaitingAdmin => 'Ingediend — wacht op beheerder';

  @override
  String get notUploadedYet => 'Nog niet geüpload';

  @override
  String get statusVerified => 'Geverifieerd';

  @override
  String get notVerified => 'Niet geverifieerd';

  @override
  String get uploadFileOrImage => 'Bestand of afbeelding uploaden';

  @override
  String get tapToAttachFile => 'Tik om een bestand toe te voegen';

  @override
  String get describeDeliveryDetails => 'Beschrijf je levering in detail';

  @override
  String get enterDeliveryDetailsHint => 'Voer je leveringsdetails in...';

  @override
  String get filterJobs => 'Jobs filteren';

  @override
  String get matchJobsWithSkills => 'Match jobs met deze vaardigheden.';

  @override
  String get searchJobTitleHint => 'Zoek jobtitel...';

  @override
  String get onSiteOnly => 'Alleen on-site';

  @override
  String get clearAll => 'Alles wissen';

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
  String get noOpenJobsRightNow => 'Nu geen open jobs';

  @override
  String get noOpenJobsRightNowHint =>
      'Kom later terug, of stel een jobmelding in zodat je een seintje krijgt bij passend werk.';

  @override
  String get noJobsMatchFilters => 'Geen jobs komen overeen met je filters';

  @override
  String get tryAdjustingFilters =>
      'Pas categorie, type, afstand of remote aan.';

  @override
  String get leaveDeliveryDraftTitle => 'Vertrekken met concept?';

  @override
  String get leaveDeliveryDraftMessage =>
      'Je leveringsbericht en bijlage worden niet opgeslagen als je vertrekt.';

  @override
  String get leaveAnyway => 'Vertrekken';

  @override
  String get keepEditing => 'Blijven bewerken';

  @override
  String get chooseFile => 'Bestand kiezen';

  @override
  String get attachmentTooLarge => 'Bestand is groter dan de limiet van 1 GB';

  @override
  String get searchApplicationsHint => 'Zoek op jobtitel...';

  @override
  String get statusWithdrawn => 'Ingetrokken';

  @override
  String get withdrawApplication => 'Intrekken';

  @override
  String get withdrawApplicationTitle => 'Aanmelding intrekken?';

  @override
  String get withdrawApplicationConfirmBody =>
      'De werkgever ziet dit niet meer als openstaande aanmelding. Je kunt later opnieuw aanmelden.';

  @override
  String get applicationWithdrawn => 'Aanmelding ingetrokken';

  @override
  String get noFilteredApplications => 'Geen aanmeldingen gevonden';

  @override
  String get noFilteredApplicationsHint =>
      'Probeer een andere status of wis je zoekopdracht.';

  @override
  String get trustScoreLabel => 'Betrouwbaarheidsscore';

  @override
  String get genderLabel => 'Geslacht';

  @override
  String get notificationMissingLink =>
      'Deze melding heeft geen gekoppeld item.';

  @override
  String get notificationUnableToOpen =>
      'Deze melding kan niet worden geopend.';

  @override
  String notificationOpenFailed(String detail) {
    return 'Openen mislukt: $detail';
  }

  @override
  String get notificationContractUnavailable =>
      'Overeenkomst is niet meer beschikbaar.';

  @override
  String get notificationApplicationUnavailable =>
      'Aanmelding is niet meer beschikbaar.';

  @override
  String get notificationJobNotFound => 'Job niet gevonden.';

  @override
  String get noFavouritesYetHint =>
      'Bekijk open jobs en tik op het bladwijzerpictogram om ze hier op te slaan.';

  @override
  String get noNotificationsHint =>
      'Updates over jobs, overeenkomsten en berichten verschijnen hier.';

  @override
  String get noJobAlertsYet => 'Nog geen jobmeldingen';

  @override
  String get totalOrders => 'Totaal overeenkomsten';

  @override
  String get employerVerification => 'Werkgeververificatie';

  @override
  String get employerVerifyUpgradeHint =>
      'Werkgeversverificatie is verplicht om jobs te plaatsen. Verifieer met persoonlijke ID of bedrijfsdocumenten; zodra een beheerder goedkeurt, kun je jobs plaatsen en krijg je een geverifieerde badge.';

  @override
  String get chooseVerificationPath => 'Kies verificatiemethode';

  @override
  String get personalIdPath => 'Persoonlijk ID';

  @override
  String get companyDocPath => 'Bedrijf';

  @override
  String get companyDetails => 'Bedrijfsgegevens';

  @override
  String get companyName => 'Bedrijfsnaam';

  @override
  String get companyNameHint => 'Juridische of handelsnaam';

  @override
  String get companyRegistrationOptional => 'Registratienummer (optioneel)';

  @override
  String get companyRegistrationHint => 'KvK / CR / btw-nummer';

  @override
  String get companyWebsiteOptional => 'Website (optioneel)';

  @override
  String get companyDocUploadTitle => 'Bedrijfsregistratiedocument';

  @override
  String get companyDocUploadHint =>
      'Upload een duidelijke foto van je bedrijfsregistratie.';

  @override
  String get uploadCompanyDoc => 'Bedrijfsdocument uploaden';

  @override
  String get pleaseUploadCompanyDoc => 'Upload een bedrijfsregistratiedocument';

  @override
  String get pleaseEnterCompanyName => 'Vul je bedrijfsnaam in';

  @override
  String get completeProfileToPostJob =>
      'Vul je profiel aan om een job te plaatsen';

  @override
  String get completeProfileToPostJobHint =>
      'Voeg deze gegevens toe zodat freelancers je job kunnen vertrouwen.';

  @override
  String get employerStandingNew => 'Nieuwe werkgever';

  @override
  String get employerStandingActive => 'Actieve inlener';

  @override
  String get employerStandingTrusted => 'Betrouwbare inlener';

  @override
  String get employerStandingEstablished => 'Gevestigde inlener';

  @override
  String employerStandingHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voltooide betaalde hires',
      one: '1 voltooide betaalde hire',
      zero: 'Nog geen voltooide betaalde hires',
    );
    return '$_temp0';
  }

  @override
  String get verifiedEmployer => 'Geverifieerde werkgever';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountSubtitle =>
      'Verwijder je profiel en gegevens permanent';

  @override
  String get deleteAccountConfirmTitle => 'Account verwijderen?';

  @override
  String get deleteAccountConfirmBody =>
      'Dit kan niet ongedaan worden gemaakt. Openstaande jobs en overeenkomsten worden geannuleerd. Typ DELETE om te bevestigen.';

  @override
  String get deleteAccountConfirmHint => 'Typ DELETE';

  @override
  String get deleteAccountConfirmAction => 'Voorgoed verwijderen';

  @override
  String get deleteAccountSuccess => 'Je account is verwijderd.';

  @override
  String get deleteAccountMismatch => 'Typ precies DELETE om te bevestigen.';

  @override
  String get supportEmail => 'Support-e-mail';

  @override
  String supportEmailSubtitle(String email) {
    return 'Mail ons op $email';
  }

  @override
  String get supportEmailCopied => 'Support-e-mail gekopieerd naar klembord';

  @override
  String get supportEmailOpenFailed =>
      'E-mailapp kon niet worden geopend. Adres is gekopieerd.';

  @override
  String get settingsProfilePhotoHint =>
      'Duidelijke foto van voren — apart beoordeeld door admin';

  @override
  String get settingsPhotoStatusPending => 'In behandeling bij admin';

  @override
  String get settingsPhotoStatusRejected =>
      'Afgewezen — upload een nieuwe foto';

  @override
  String get settingsPhotoStatusVerified => 'Foto geverifieerd';

  @override
  String get settingsPhotoStatusUnverified =>
      'Nog niet ingediend ter beoordeling';

  @override
  String get settingsVerificationSubtitle =>
      'Upload ID-documenten voor je geverifieerde badge';

  @override
  String get faqDiffMessagesQ =>
      'Wat is het verschil tussen Berichten en Help & ondersteuning?';

  @override
  String get faqDiffMessagesA =>
      'Berichten is om te chatten met werkgevers of freelancers over jobs en overeenkomsten. Help & ondersteuning is om het HupWorks-team te bereiken over account- of technische problemen.';

  @override
  String get faqResetPasswordQ => 'Hoe reset ik mijn wachtwoord?';

  @override
  String get faqResetPasswordA =>
      'Tik op het inlogscherm op Wachtwoord vergeten en vul je e-mail in. Check je inbox voor een resetlink van HupWorks.';

  @override
  String get faqUpdateProfileQ => 'Hoe werk ik mijn profiel bij?';

  @override
  String get faqUpdateProfileA =>
      'Open het menu (profielfoto) → Mijn profiel. Daar kun je je naam, foto en andere gegevens bijwerken.';

  @override
  String get faqPostJobQ => 'Hoe plaats ik een job?';

  @override
  String get faqPostJobA =>
      'Vanaf het werkgever-startscherm kies je Job plaatsen (of de jobs-sectie). Vul titel, categorie, locatie, budget en eisen in en publiceer.';

  @override
  String get faqTrackOrderQ => 'Hoe volg ik mijn order?';

  @override
  String get faqTrackOrderA =>
      'Ga naar het tabblad Orders voor actief, openstaand en afgerond werk. Tik op een order voor details, leverstatus en chat met de freelancer.';

  @override
  String get faqMessageSellerQ => 'Hoe stuur ik een freelancer een bericht?';

  @override
  String get faqMessageSellerA =>
      'Open een contract of aanmelding en kies Bericht, of ga naar het tabblad Berichten voor al je gesprekken met freelancers.';

  @override
  String get faqReportSellerQ => 'Hoe meld ik een freelancer?';

  @override
  String get faqReportSellerA =>
      'Open de chat, overeenkomst of het freelancerprofiel en tik op Melden. Kies een reden, beschrijf wat er gebeurde en verstuur. Bij urgente problemen start je ook een livechat met support.';

  @override
  String get faqPaymentsClientQ => 'Hoe werken betalingen?';

  @override
  String get faqPaymentsClientA =>
      'Betaling gebeurt buiten de app (contant, bankoverschrijving of lokale e-wallet). Spreek het bedrag af in de job of chat en betaal de freelancer direct na het werk.';

  @override
  String get faqReportClientQ => 'Hoe meld ik een werkgever of job?';

  @override
  String get faqReportClientA =>
      'Open de job, overeenkomst, het werkgeverprofiel of de chat en tik op het meldingspictogram (vlag). Kies een reden, beschrijf wat er gebeurde en verstuur.';

  @override
  String get faqApplyJobQ => 'Hoe meld ik me aan voor een job?';

  @override
  String get faqApplyJobA =>
      'Ga naar Jobs, open een listing en stuur je aanmelding met prijs en details. De werkgever kan accepteren en een order starten.';

  @override
  String get faqGetPaidQ => 'Hoe krijg ik betaald?';

  @override
  String get faqGetPaidA =>
      'HupWorks houdt of verplaatst geen geld. Na afronding van het werk ontvang je betaling rechtstreeks van de werkgever (contant, bankoverschrijving of lokale e-wallet) volgens het afgesproken bedrag.';

  @override
  String get faqAttendanceQ => 'Hoe werkt aanwezigheid / inchecken?';

  @override
  String get faqAttendanceA =>
      'Profielmenu → Aanwezigheid. Op locatie scan je de QR van de werkgever (gedeeld door alle ingehuurde freelancers). Iedereen mag een keer in- en uitklokken per dienst. Je moet binnen 200 m van de job-pin zijn. De QR-poster is alleen een afbeelding zodat de deep link niet te kopiëren is.';

  @override
  String get pleasePinJobSite =>
      'Zet de werklocatie op de kaart. QR-aanwezigheid werkt alleen op die plek.';

  @override
  String get setSitePin => 'Locatie vastzetten';

  @override
  String get attendancePinSiteToUseQr =>
      'Zet eerst een pin op de kaart. Freelancers kunnen alleen inklokken binnen 200 meter van die pin.';

  @override
  String get attendanceLocationCheckHint =>
      'HupWorks controleert of je op de werklocatie bent voordat dit wordt opgeslagen.';

  @override
  String get attendanceLocationDenied =>
      'Locatietoestemming is nodig om in te klokken op de werklocatie.';

  @override
  String get attendanceLocationDeniedForever =>
      'Locatietoestemming is geblokkeerd. Zet die aan in Instellingen om in te klokken.';

  @override
  String get attendanceLocationServicesOff =>
      'Zet locatievoorzieningen aan om in te klokken op de werklocatie.';

  @override
  String get attendanceNoSitePin =>
      'Deze job heeft nog geen locatiepin. Vraag de werkgever om de locatie op de kaart te zetten.';

  @override
  String get attendanceShareQrSubject => 'HupWorks aanwezigheids-QR';

  @override
  String get attendanceShareQrCaption => 'Scan in HupWorks op de werklocatie';

  @override
  String attendanceShareQrMessage(String job) {
    return 'Print deze QR en hang hem op bij \"$job\". Ingehuurde freelancers scannen hem in HupWorks terwijl ze op locatie zijn.';
  }

  @override
  String get chatPrivacyTitle => 'Wie kan je berichten';

  @override
  String get chatPrivacySubtitle =>
      'Kies welke profielen een nieuw gesprek mogen starten. Dit helpt spam en ongewenste berichten te voorkomen.';

  @override
  String get chatPrivacyAnyone => 'Iedereen';

  @override
  String get chatPrivacyAnyoneHint =>
      'Elk profiel kan een nieuw gesprek met je starten.';

  @override
  String get chatPrivacyVerified => 'Alleen geverifieerde profielen';

  @override
  String get chatPrivacyVerifiedHint =>
      'Alleen mensen die hun identiteit hebben geverifieerd kunnen een nieuw gesprek starten.';

  @override
  String get chatPrivacyConnections => 'Mensen met wie ik heb gewerkt';

  @override
  String get chatPrivacyConnectionsHint =>
      'Alleen profielen waarmee je al een sollicitatie of contract deelt.';

  @override
  String get chatPrivacyNobody => 'Geen nieuwe berichten';

  @override
  String get chatPrivacyNobodyHint =>
      'Niemand nieuw kan een gesprek starten. Bestaande gesprekken en open contracten blijven open.';

  @override
  String get chatPrivacySaved => 'Berichtvoorkeur opgeslagen';

  @override
  String get chatPrivacyDeniedNobody =>
      'Deze persoon ontvangt geen nieuwe berichten.';

  @override
  String get chatPrivacyDeniedVerified =>
      'Deze persoon ontvangt alleen berichten van geverifieerde profielen.';

  @override
  String get chatPrivacyDeniedConnections =>
      'Deze persoon ontvangt alleen berichten van mensen met wie die al werkt.';

  @override
  String get platformShareTitle => 'Jouw aandelen';

  @override
  String get platformShareMenuSubtitle => 'Zie het werk dat via jou loopt';

  @override
  String get platformShareHeadline =>
      'Zie jouw aandeel in het werk dat het platform draait.';

  @override
  String get platformShareSellerNote =>
      'Geteld op diensten die jij hebt afgerond.';

  @override
  String get platformShareClientNote =>
      'Geteld op diensten die jij hebt ingehuurd en als afgerond hebt gemarkeerd.';

  @override
  String get platformShareOfCompletedWork => 'van afgerond werk';

  @override
  String get platformShareShifts => 'Afgeronde diensten';

  @override
  String get platformShareHours => 'Geaccepteerde uren';

  @override
  String get platformShareValue => 'Afgerond werk';

  @override
  String platformShareCountOf(String yours, String total) {
    return '$yours van $total';
  }

  @override
  String get platformShareEmpty =>
      'Rond een dienst af om jouw aandeel in het platform te zien.';

  @override
  String get platformShareDisclaimer =>
      'Dit is jouw aandeel in afgeronde diensten. Het is geen eigendom van het bedrijf en geen uitbetaling.';

  @override
  String get charityCauseTitle => 'Steun een doel';

  @override
  String get charityCauseHeadline =>
      'Kies een doel dat bij jouw aandeel hoort.';

  @override
  String get charityCauseBody =>
      'Dit verandert je percentage niet. HupWorks stuurt geen geld van je diensten. Je keuze wordt bewaard voor een latere gift van het platform.';

  @override
  String get charityCauseShareLabel => 'Doel dat je steunt';

  @override
  String get charityCauseShareEmpty => 'Kies een doel';

  @override
  String get charityCauseNone => 'Geen doel';

  @override
  String get charityCauseNoneHint =>
      'Je aandeel blijft alleen een overzicht van afgerond werk.';

  @override
  String get charityCauseFood => 'Voedsel';

  @override
  String get charityCauseFoodHint => 'Maaltijden en voedselhulp.';

  @override
  String get charityCauseEducation => 'Onderwijs';

  @override
  String get charityCauseEducationHint => 'Leren en schoolondersteuning.';

  @override
  String get charityCauseHealth => 'Gezondheid';

  @override
  String get charityCauseHealthHint => 'Zorg en gezondheidsondersteuning.';

  @override
  String get charityCauseShelter => 'Opvang';

  @override
  String get charityCauseShelterHint => 'Huisvesting en een veilige plek.';

  @override
  String get accountBlocked =>
      'Dit account is geblokkeerd. Neem contact op met support als je denkt dat dit een vergissing is.';

  @override
  String get siteSetup => 'Locatie-instellingen';

  @override
  String get editAction => 'Bewerken';

  @override
  String get openAction => 'Openen';

  @override
  String get undoAction => 'Ongedaan maken';

  @override
  String get removeFavourite => 'Verwijderen uit opgeslagen';

  @override
  String get undoPaymentReceivedBody =>
      'Dit wist alleen de registratie in de app. Er wordt geen geld verplaatst.';

  @override
  String get approveCancellationTitle => 'Deze annulering goedkeuren?';

  @override
  String get approveCancellationBody => 'Goedkeuren sluit deze overeenkomst.';

  @override
  String get withdrawCancellationTitle => 'Annuleringsverzoek intrekken?';

  @override
  String get withdrawCancellationConfirmBody =>
      'De overeenkomst blijft actief.';

  @override
  String get hoursSentForEmployerReview =>
      'Uren verstuurd ter beoordeling door de werkgever.';

  @override
  String get notAnAttendanceCode => 'Dit is geen aanwezigheidscode.';

  @override
  String get confirmClockOutTitle => 'Uitklokken?';

  @override
  String get confirmClockOutBody =>
      'Dit registreert je uitklok en stuurt de uren van vandaag ter beoordeling.';

  @override
  String get splashGettingReady => 'Even geduld…';

  @override
  String get splashVersionLabel => 'Versie';

  @override
  String get jobClosedNoApplications =>
      'Deze job is gesloten en neemt geen sollicitaties meer aan.';

  @override
  String get cannotApplyToOwnJob =>
      'Je kunt niet solliciteren op je eigen job.';

  @override
  String get alreadySubmittedApplication =>
      'Je hebt al een sollicitatie voor deze job ingediend.';

  @override
  String authResendIn(int seconds) {
    return 'Opnieuw versturen over ${seconds}s';
  }

  @override
  String get openEmailApp => 'Open e-mailapp';

  @override
  String get addCategoryNotListed => 'Categorie toevoegen (niet in de lijst)';

  @override
  String get mapTurnOnLocationServices =>
      'Zet locatievoorzieningen aan om GPS te gebruiken';

  @override
  String get mapLocationPermissionNeeded =>
      'Locatietoestemming is nodig om de huidige GPS te gebruiken';

  @override
  String get mapLocationPermissionBlocked =>
      'Locatietoestemming is geblokkeerd. Schakel die in via de app-instellingen.';

  @override
  String get mapLocationPluginNotLoaded =>
      'De locatieplugin is niet geladen. Stop de app volledig en start een nieuwe build (geen hot restart).';

  @override
  String mapCouldNotGetGps(String detail) {
    return 'GPS ophalen mislukt: $detail';
  }

  @override
  String get mediaPermissionDenied =>
      'Camera- of fototoegang is geblokkeerd. Schakel die in via de app-instellingen.';

  @override
  String get guideSkip => 'Tour overslaan';

  @override
  String get guideNext => 'Volgende';

  @override
  String get guideDone => 'Begrepen';

  @override
  String get guideReplayThisScreen => 'Toon tips voor dit scherm';

  @override
  String get guideShellMenuTitle => 'Menu';

  @override
  String get guideShellMenuDesc =>
      'Profiel, dashboard, opgeslagen items, instellingen en help vind je hier.';

  @override
  String get guideShellTabsTitle => 'Je tabbladen';

  @override
  String get guideShellTabsDesc =>
      'Schakel tussen de hoofdonderdelen van de app.';

  @override
  String get guideShellContractsTitle => 'Overeenkomsten';

  @override
  String get guideShellContractsDesc =>
      'Volg hier geaccepteerd werk en de status ervan.';

  @override
  String get guideShellFindJobsTitle => 'Jobs zoeken';

  @override
  String get guideShellFindJobsDesc => 'Zoek open jobs en solliciteer erop.';

  @override
  String get guideClientHomeBellTitle => 'Meldingen';

  @override
  String get guideClientHomeBellDesc =>
      'Sollicitaties en berichten verschijnen hier.';

  @override
  String get guideClientHomeSearchTitle => 'Zoeken';

  @override
  String get guideClientHomeSearchDesc =>
      'Vind freelancers op naam of vaardigheid.';

  @override
  String get guideClientHomeNudgeTitle => 'Maak je profiel af';

  @override
  String get guideClientHomeNudgeDesc =>
      'Rond het af, zodat freelancers je kunnen vertrouwen.';

  @override
  String get guideClientHomePostJobTitle => 'Plaats een job';

  @override
  String get guideClientHomePostJobDesc =>
      'Begin hier om iemand aan te nemen. Duurt ongeveer 4 stappen.';

  @override
  String get guideSellerHomeBellTitle => 'Meldingen';

  @override
  String get guideSellerHomeBellDesc => 'Updates over jobs verschijnen hier.';

  @override
  String get guideSellerHomeBannerTitle => 'Jobs zoeken';

  @override
  String get guideSellerHomeBannerDesc =>
      'Tik om open jobs bij jou in de buurt te bekijken.';

  @override
  String get guideSellerHomeShortcutsTitle => 'Snelkoppelingen';

  @override
  String get guideSellerHomeShortcutsDesc =>
      'Snel naar sollicitaties en de aanwezigheids-QR.';

  @override
  String get guideSellerHomeWorkTitle => 'Jouw werk';

  @override
  String get guideSellerHomeWorkDesc =>
      'Bekijk uren, afgesproken bedrag en nog niet betaald geld.';

  @override
  String get guideReplayTitle => 'Tips opnieuw bekijken';

  @override
  String get guideReplaySubtitle => 'Toon de tips per scherm opnieuw';

  @override
  String get guideReplayDone =>
      'De tips verschijnen opnieuw wanneer je elk scherm bezoekt';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get clearSearch => 'Zoekopdracht wissen';

  @override
  String get jobAlertDeleteTooltip => 'Melding verwijderen';

  @override
  String get removeSavedTalent => 'Verwijderen uit opgeslagen talent';

  @override
  String get skillPickerChoose => 'Kies een vaardigheid';

  @override
  String get skillPickerCustomNote =>
      'Deze vaardigheid wordt alleen op je profiel opgeslagen — niet aan de algemene lijst toegevoegd.';

  @override
  String get skillPickerSearchHint =>
      'Zoek bijv. loodgieter, fabrieksmedewerker';

  @override
  String get skillPickerNoneLoaded => 'Geen vaste vaardigheden geladen';

  @override
  String skillPickerNoMatch(String query) {
    return 'Geen resultaat voor \"$query\"';
  }

  @override
  String skillPickerAddToProfile(String query) {
    return '\"$query\" aan je profiel toevoegen';
  }

  @override
  String get skillPickerCustomSubtitle =>
      'Eigen vaardigheid — niet aan de algemene lijst toegevoegd';

  @override
  String get skillPickerTapToChoose => 'Tik om een vaardigheid te kiezen';

  @override
  String get skillCustomBadge => 'Eigen vaardigheid';

  @override
  String get skillAdd => 'Vaardigheid toevoegen';

  @override
  String get skillChange => 'Vaardigheid wijzigen';

  @override
  String get skillAddBest =>
      'Voeg een vaardigheid toe waar je het beste in bent';

  @override
  String get skillAddGood => 'Voeg een vaardigheid toe waar je goed in bent';

  @override
  String get skillAddLearning =>
      'Voeg een vaardigheid toe die je aan het leren bent';

  @override
  String get skillCatalogUnavailable =>
      'De vaste vaardighedenlijst is niet beschikbaar — je kunt nog steeds eigen vaardigheden toevoegen.';

  @override
  String get skillTierBestTitle => 'Het beste in';

  @override
  String get skillTierBestSubtitle =>
      'Optioneel — kies uit de lijst of voeg je eigen toe';

  @override
  String get skillTierGoodTitle => 'Ook goed in';

  @override
  String get skillTierGoodSubtitle => 'Optioneel — nog maximaal 2 vaardigheden';

  @override
  String get skillTierLearningTitle => 'Nog aan het leren';

  @override
  String get skillTierLearningSubtitle =>
      'Optioneel — maximaal 3 vaardigheden, geef 1–3 sterren';

  @override
  String get skillErrNameRequired =>
      'Alle vaardigheden moeten een naam hebben.';

  @override
  String skillErrDuplicate(String name) {
    return 'Dubbele vaardigheid: $name';
  }

  @override
  String get skillErrStarsRange =>
      'Elke vaardigheid moet 1 tot 5 sterren hebben.';

  @override
  String skillErrMaxFive(int max) {
    return 'Maximaal $max vaardigheden met 5 sterren.';
  }

  @override
  String skillErrMaxFour(int max) {
    return 'Maximaal $max vaardigheden met 4 sterren.';
  }

  @override
  String skillErrMaxLow(int max) {
    return 'Maximaal $max vaardigheden met 1–3 sterren.';
  }

  @override
  String get acceptAction => 'Accepteren';

  @override
  String get declineAction => 'Afwijzen';

  @override
  String get hourReportsTitle => 'Urenrapporten';

  @override
  String get hourReportsEmployerHint =>
      'Accepteer of wijs uren af nadat de freelancer is uitgeklokt. Betaal buiten de app.';

  @override
  String get hourReportsFreelancerHint =>
      'Wordt automatisch verstuurd wanneer je uitklokt.';

  @override
  String get hoursAcceptedSnack =>
      'Uren geaccepteerd. Betaal de freelancer buiten de app.';

  @override
  String hoursAcceptFailed(String error) {
    return 'Accepteren mislukt: $error';
  }

  @override
  String get hoursDeclineTitle => 'Uren afwijzen';

  @override
  String get hoursDeclineReasonHint => 'Optionele reden voor de freelancer';

  @override
  String get hoursDeclinedSnack => 'Uren afgewezen.';

  @override
  String hoursDeclineFailed(String error) {
    return 'Afwijzen mislukt: $error';
  }

  @override
  String get guideChooserTitle => 'Tips voor dit scherm';

  @override
  String get guideChooserMainTips => 'Belangrijkste tips';

  @override
  String get guideInfoHint =>
      'Tik op de (i) om deze tips altijd opnieuw te bekijken';

  @override
  String get guideShellMyJobsTitle => 'Mijn jobs';

  @override
  String get guideShellMyJobsDesc =>
      'Je jobplaatsingen en de sollicitanten daarvan vind je hier.';

  @override
  String get guideShellMessagesTitle => 'Berichten';

  @override
  String get guideShellMessagesDesc =>
      'Chat met opdrachtgevers over jobs en overeenkomsten.';

  @override
  String get guideShellSellerContractsDesc =>
      'Volg geaccepteerd werk, oplevering en betaalmarkeringen.';

  @override
  String get guideClientHomeSectionExplore => 'Verkennen';

  @override
  String get guideClientHomeShortcutsTitle => 'Snelkoppelingen';

  @override
  String get guideClientHomeShortcutsDesc =>
      'Ga snel naar plaatsen, talent, sollicitaties of overeenkomsten.';

  @override
  String get guideClientHomeHighlightsTitle => 'Uitgelicht';

  @override
  String get guideClientHomeHighlightsDesc =>
      'Veeg door de banners voor snelle manieren om aan te nemen of te plaatsen.';

  @override
  String get guideClientHomeCategoriesTitle => 'Categorieën';

  @override
  String get guideClientHomeCategoriesDesc =>
      'Tik op een categorie om te zien wat erin zit.';

  @override
  String get guideClientHomeRecentJobsTitle => 'Je recente jobs';

  @override
  String get guideClientHomeRecentJobsDesc =>
      'Je laatste plaatsingen en hun status. Tik op een job om sollicitanten te bekijken.';

  @override
  String get guideClientHomeTopFreelancersTitle => 'Top freelancers';

  @override
  String get guideClientHomeTopFreelancersDesc =>
      'Veeg om te bladeren. Tik op een kaart voor een profiel.';

  @override
  String get guideSellerHomeSectionWork => 'Je werkcijfers';

  @override
  String get guideSellerHomeSectionAttention =>
      'Aandacht nodig en sollicitaties';

  @override
  String get guideSellerHomePaidOutsideTitle => 'Buiten de app betaald';

  @override
  String get guideSellerHomePaidOutsideDesc =>
      'HupWorks houdt alleen werk en bedragen bij. Betalen gebeurt buiten de app, dus markeer hier als betaald als eigen administratie.';

  @override
  String get guideSellerHomeHoursAmountTitle => 'Uren en afgesproken bedrag';

  @override
  String get guideSellerHomeHoursAmountDesc =>
      'Tik op uren voor Aanwezigheid, of op het bedrag voor Overeenkomsten.';

  @override
  String get guideSellerHomePaidUnpaidTitle => 'Betaald en onbetaald';

  @override
  String get guideSellerHomePaidUnpaidDesc =>
      'Als betaald gemarkeerd is wat jij hebt vastgelegd. Nog onbetaald is afgesproken werk dat nog niet als betaald is gemarkeerd.';

  @override
  String get guideSellerHomeJobsDoneTitle => 'Klare en lopende jobs';

  @override
  String get guideSellerHomeJobsDoneDesc =>
      'Hoeveel jobs je hebt afgerond en hoeveel er nu lopen.';

  @override
  String get guideSellerHomeAttentionTitle => 'Aandacht nodig';

  @override
  String get guideSellerHomeAttentionDesc =>
      'Opgeleverd werk dat op goedkeuring wacht en jobs op locatie om in te klokken. Tik op een rij om erheen te gaan.';

  @override
  String get guideSellerHomeApplicationsTitle => 'Je sollicitaties';

  @override
  String get guideSellerHomeApplicationsDesc =>
      'Zie elke job waarop je hebt gesolliciteerd. Alles bekijken opent de volledige lijst.';

  @override
  String get guideSellerHomeLatestAppTitle => 'Laatste sollicitatie';

  @override
  String get guideSellerHomeLatestAppDesc =>
      'De status toont in behandeling, geaccepteerd of afgewezen. Tik om de lijst te openen.';

  @override
  String get guideSellerHomeBrowseJobsTitle => 'Jobs bekijken';

  @override
  String get guideSellerHomeBrowseJobsDesc =>
      'Nog geen sollicitaties. Tik hier om een job te vinden.';

  @override
  String get guideCreateJobStepsTitle => 'Vier korte stappen';

  @override
  String get guideCreateJobStepsDesc =>
      'Basis, Details, Locatie, Budget. Je controleert alles voor het plaatsen.';

  @override
  String get guideCreateJobCategoryTitle => 'Kies een categorie';

  @override
  String get guideCreateJobCategoryDesc =>
      'Kies de beste match, of Overig om zelf een naam te geven.';

  @override
  String get guideCreateJobSkillsTitle => 'Vaardigheden toevoegen';

  @override
  String get guideCreateJobSkillsDesc =>
      'Optioneel. Tag vaardigheden zodat de juiste freelancers je klus vinden.';

  @override
  String get guideCreateJobContinueTitle => 'Doorgaan';

  @override
  String get guideCreateJobContinueDesc =>
      'Gaat naar de volgende stap. Bij de laatste stap plaatst het je klus.';

  @override
  String get guideCreateJobSectionDetails => 'Details';

  @override
  String get guideCreateJobSectionLocation => 'Locatie';

  @override
  String get guideCreateJobSectionBudget => 'Budget en controle';

  @override
  String get guideCreateJobDescTitle => 'Beschrijf het werk';

  @override
  String get guideCreateJobDescDesc => 'Leg de taken en eventuele eisen uit.';

  @override
  String get guideCreateJobShiftTitle => 'Diensttijden';

  @override
  String get guideCreateJobShiftDesc =>
      'Optionele dag en tijden. Aanwezigheid wordt gecontroleerd binnen dit venster, met een uur speling.';

  @override
  String get guideCreateJobWorkersTitle => 'Aantal werknemers';

  @override
  String get guideCreateJobWorkersDesc =>
      'Stel in hoeveel mensen je aanneemt. Zet uit voor geen limiet; dan sluit je de klus zelf.';

  @override
  String get guideCreateJobWhereTitle => 'Waar het gebeurt';

  @override
  String get guideCreateJobWhereDesc =>
      'Kies Op locatie of Op afstand en voeg het adres toe.';

  @override
  String get guideCreateJobPinTitle => 'Pin de locatie';

  @override
  String get guideCreateJobPinDesc =>
      'Klussen op locatie hebben een kaartpin nodig voor QR-aanwezigheid. Werknemers moeten binnen 200 meter zijn.';

  @override
  String get guideCreateJobAttendanceTitle => 'Aanwezigheid bijhouden';

  @override
  String get guideCreateJobAttendanceDesc =>
      'Kies hoe werknemers hun tijd op locatie vastleggen. QR-opties hebben de kaartpin nodig.';

  @override
  String get guideCreateJobPayTitle => 'Betaalbereik';

  @override
  String get guideCreateJobPayDesc =>
      'Optioneel. Freelancers zien dit voordat ze reageren.';

  @override
  String get guideCreateJobRateTitle => 'Tariefsoort';

  @override
  String get guideCreateJobRateDesc =>
      'Kies vast, per uur, per dag of per maand voor dit bereik.';

  @override
  String get guideCreateJobReviewTitle => 'Controleren en plaatsen';

  @override
  String get guideCreateJobReviewDesc =>
      'Controleer het overzicht en tik op Klus plaatsen om te publiceren.';

  @override
  String get guideJobGateMissingTitle => 'Wat ontbreekt';

  @override
  String get guideJobGateMissingDesc =>
      'Vul deze gegevens aan zodat freelancers je klus kunnen vertrouwen.';

  @override
  String get guideJobGateEditTitle => 'Profiel bewerken';

  @override
  String get guideJobGateEditDesc =>
      'Vul de ontbrekende gegevens in en kom terug. De controle loopt automatisch opnieuw.';

  @override
  String get guideJobDetailsCardTitle => 'Je klus';

  @override
  String get guideJobDetailsCardDesc =>
      'Dit zien freelancers voordat ze reageren.';

  @override
  String get guideJobDetailsApplicationsTitle => 'Reacties';

  @override
  String get guideJobDetailsApplicationsDesc =>
      'Freelancers die reageerden verschijnen hier. Trek omlaag om te vernieuwen.';

  @override
  String get guideJobDetailsHireTitle => 'Aannemen of afwijzen';

  @override
  String get guideJobDetailsHireDesc =>
      'Aannemen start een contract en informeert de freelancer. Daarna kun je instructies voor de eerste dag toevoegen.';

  @override
  String get guideJobDetailsSectionApplicants => 'Sollicitanten';

  @override
  String get guideJobDetailsSectionAttendance => 'Aanwezigheid';

  @override
  String get guideJobDetailsApplicantTitle => 'Sollicitant';

  @override
  String get guideJobDetailsApplicantDesc =>
      'Tik op de naam of foto om het profiel te bekijken.';

  @override
  String get guideJobDetailsMessageTitle => 'Bericht';

  @override
  String get guideJobDetailsMessageDesc =>
      'Chat met deze freelancer voordat je beslist.';

  @override
  String get guideJobDetailsInstructionsTitle => 'Instructies eerste dag';

  @override
  String get guideJobDetailsInstructionsDesc =>
      'Deel locatiegegevens met je aangenomen persoon. Je kunt altijd bewerken en opnieuw publiceren; die wordt op de hoogte gebracht.';

  @override
  String get guideJobDetailsAttendanceTitle => 'Aanwezigheid';

  @override
  String get guideJobDetailsAttendanceDesc =>
      'Bij klussen op locatie zie je wanneer werknemers aankomen en vertrekken. Kies hieronder de methode.';

  @override
  String get guideJobDetailsMethodTitle => 'Inchecken';

  @override
  String get guideJobDetailsMethodDesc =>
      'QR, zelf melden of uit. QR vraagt een kaartpin zodat werknemers alleen in de buurt kunnen inchecken.';

  @override
  String get guideJobDetailsQrTitle => 'Aanwezigheids-QR';

  @override
  String get guideJobDetailsQrDesc =>
      'Open de QR-code om uit te printen en op locatie op te hangen.';

  @override
  String get guideJobDetailsPinTitle => 'Locatiepin instellen';

  @override
  String get guideJobDetailsPinDesc =>
      'Nodig voor QR. Werknemers kunnen alleen binnen 200 meter inchecken.';

  @override
  String get guideJobDetailsTodayTitle => 'Aanwezigheid vandaag';

  @override
  String get guideJobDetailsTodayDesc =>
      'Bekijk wie vandaag in- of uitgeklokt heeft.';

  @override
  String get guideFindJobsAlertsTitle => 'Jobmeldingen';

  @override
  String get guideFindJobsAlertsDesc =>
      'Bewaar een zoekopdracht en hoor van nieuwe passende jobs. Beheer je meldingen hier.';

  @override
  String get guideFindJobsSearchTitle => 'Jobs zoeken';

  @override
  String get guideFindJobsSearchDesc =>
      'Typ een jobtitel om de lijst te verkleinen.';

  @override
  String get guideFindJobsFilterTitle => 'Filters';

  @override
  String get guideFindJobsFilterDesc =>
      'Verfijn op afstand, vaardigheden en categorieën. Een stip toont dat filters aan staan. Bewaar daar een zoekopdracht als melding.';

  @override
  String get guideFindJobsCardTitle => 'Open een job';

  @override
  String get guideFindJobsCardDesc =>
      'Tik op een kaart om de details te lezen en te solliciteren.';

  @override
  String get guideFindJobsSectionCard => 'Een jobkaart lezen';

  @override
  String get guideFindJobsSaveTitle => 'Bewaar voor later';

  @override
  String get guideFindJobsSaveDesc =>
      'Tik op het bladwijzertje om een job te bewaren en later terug te vinden.';

  @override
  String get guideFindJobsTagsTitle => 'Jobtags';

  @override
  String get guideFindJobsTagsDesc =>
      'De categorie en het soort job, bijvoorbeeld shift of deeltijd.';

  @override
  String get guideFindJobsBudgetTitle => 'Budget';

  @override
  String get guideFindJobsBudgetDesc =>
      'Wat de klant wil betalen. Je kunt nog steeds je eigen prijs noemen.';

  @override
  String get guideFindJobsSectionFilters => 'Filters en meldingen';

  @override
  String get guideFindJobsChipsTitle => 'Actieve filters';

  @override
  String get guideFindJobsChipsDesc =>
      'Tik op een chip om hem te verwijderen, of op Alles wissen.';

  @override
  String get guideFindJobsCountTitle => 'Resultaten';

  @override
  String get guideFindJobsCountDesc => 'Hoeveel jobs er nu in de lijst staan.';

  @override
  String get guideSellerJobClientTitle => 'De klant';

  @override
  String get guideSellerJobClientDesc =>
      'Zie wie de job plaatste. Tik om het profiel te bekijken.';

  @override
  String get guideSellerJobSaveTitle => 'Bewaar voor later';

  @override
  String get guideSellerJobSaveDesc =>
      'Tik op het bladwijzertje om deze job te bewaren en later terug te vinden.';

  @override
  String get guideSellerJobReadTitle => 'Lees de job';

  @override
  String get guideSellerJobReadDesc =>
      'Titel en beschrijving zeggen wat het werk is. Bekijk hieronder de feiten voor je solliciteert.';

  @override
  String get guideSellerJobApplyTitle => 'Solliciteren';

  @override
  String get guideSellerJobApplyDesc =>
      'Tik om je sollicitatie te versturen. Je kiest je prijs en kunt een kort bericht toevoegen.';

  @override
  String get guideSellerJobSectionFit => 'Is deze job iets voor mij?';

  @override
  String get guideSellerJobWhereTitle => 'Op locatie of op afstand';

  @override
  String get guideSellerJobWhereDesc =>
      'Bij jobs op locatie moet je ter plaatse zijn. Jobs op afstand doe je van thuis.';

  @override
  String get guideSellerJobBudgetTitle => 'Budget';

  @override
  String get guideSellerJobBudgetDesc =>
      'Het bereik van de klant en hoe er betaald wordt: totaal, per uur of per dag.';

  @override
  String get guideSellerJobShiftTitle => 'Dienst';

  @override
  String get guideSellerJobShiftDesc => 'Wanneer het werk plaatsvindt.';

  @override
  String get guideSellerJobAppsTitle => 'Sollicitaties tot nu toe';

  @override
  String get guideSellerJobAppsDesc =>
      'Hoeveel mensen al gesolliciteerd hebben.';

  @override
  String get guideApplyRateTitle => 'Kies je tarief';

  @override
  String get guideApplyRateDesc =>
      'Solliciteer tegen het tarief van de klant, of stel je eigen prijs in.';

  @override
  String get guideApplyPostedTitle => 'Tarief van de klant';

  @override
  String get guideApplyPostedDesc =>
      'Dit stelde de klant in. Je solliciteert tegen dit tarief en kunt nog een bericht toevoegen.';

  @override
  String get guideApplyPriceTitle => 'Jouw prijs';

  @override
  String get guideApplyPriceDesc =>
      'Vul je prijs in en hoe je die noemt, zoals totaal of per uur.';

  @override
  String get guideApplyMessageTitle => 'Bericht (optioneel)';

  @override
  String guideApplyMessageDesc(int count) {
    return 'Vertel waarom je past. Optioneel, maar schrijf je er een, gebruik dan minstens $count tekens.';
  }

  @override
  String get guideApplySendTitle => 'Sollicitatie versturen';

  @override
  String get guideApplySendDesc =>
      'Stuurt je sollicitatie naar de klant. Je kunt hem later intrekken bij Sollicitaties.';

  @override
  String get guideSetupReqTitle => 'Verplichte gegevens';

  @override
  String get guideSetupReqDesc =>
      'Vul je functietitel en telefoonnummer in. Hebben we je geboortedatum nog nodig, vul die dan ook hier in; hij blijft privé.';

  @override
  String get guideSetupContinueTitle => 'Doorgaan';

  @override
  String get guideSetupContinueDesc =>
      'Controleert deze pagina en gaat naar de volgende.';

  @override
  String get guideSetupLogoutTitle => 'Uitloggen';

  @override
  String get guideSetupLogoutDesc =>
      'Hiermee log je uit. Log later opnieuw in om verder te gaan.';

  @override
  String get guideSetupWhereTitle => 'Waar je werkt';

  @override
  String get guideSetupWhereDesc =>
      'Vul je stad in om jobs in de buurt te vinden. Een kaartpin laat afstandsfilters werken.';

  @override
  String get guideSetupSkillsTitle => 'Je vaardigheden';

  @override
  String get guideSetupSkillsDesc =>
      'Kies waar je het beste in bent. Klanten en jobmeldingen zoeken hierop. Optioneel.';

  @override
  String get guideSetupAboutTitle => 'Over jou';

  @override
  String get guideSetupAboutDesc =>
      'Een korte intro helpt klanten je te kiezen.';

  @override
  String get guideSetupSectionSkills => 'Je vaardigheden';

  @override
  String get guideSetupBestTitle => 'Beste in';

  @override
  String get guideSetupBestDesc =>
      'Je topvaardigheden, maximaal drie. Klanten zien deze eerst.';

  @override
  String get guideSetupLearningTitle => 'Nog aan het leren';

  @override
  String get guideSetupLearningDesc =>
      'Maximaal drie vaardigheden die je opbouwt. Geef elk 1 tot 3 sterren.';

  @override
  String get guideSetupAddTitle => 'Vaardigheid toevoegen';

  @override
  String get guideSetupAddDesc =>
      'Kies uit de lijst of typ je eigen vaardigheid.';

  @override
  String get guideSetupPhotoTitle => 'Je foto';

  @override
  String get guideSetupPhotoDesc =>
      'Tik op de camera voor een duidelijke foto van voren. Een effen achtergrond is het best.';

  @override
  String get guideSetupPickTitle => 'Kies een foto';

  @override
  String get guideSetupPickDesc =>
      'Kies er een uit je galerij of maak een nieuwe.';

  @override
  String get guideSetupWhyTitle => 'Waarom we dit vragen';

  @override
  String get guideSetupWhyDesc =>
      'Klanten vertrouwen geverifieerde freelancers. Een beheerder bekijkt je selfie voor je geverifieerd bent.';

  @override
  String get guideSetupSelfieTitle => 'Selfie met ID';

  @override
  String get guideSetupSelfieDesc =>
      'Houd je ID naast je gezicht en maak één foto.';

  @override
  String get guideSetupSaveTitle => 'Profiel opslaan';

  @override
  String get guideSetupSaveDesc =>
      'Rondt de set-up af en opent de app. Eerst heb je de selfie nodig.';

  @override
  String get guideQrDispCodeTitle => 'QR-code van de locatie';

  @override
  String get guideQrDispCodeDesc =>
      'Freelancers scannen deze code op locatie om in of uit te klokken. Het registreert alleen aanwezigheid.';

  @override
  String get guideQrDispShareTitle => 'Delen of printen';

  @override
  String get guideQrDispShareDesc =>
      'Stuurt een posterafbeelding om te printen en op te hangen op locatie.';

  @override
  String get guideQrDispRegenTitle => 'QR opnieuw maken';

  @override
  String get guideQrDispRegenDesc =>
      'Maakt een nieuwe code. De oude geprinte code werkt niet meer; print en hang de nieuwe op.';

  @override
  String get guideEmpVerifScoreTitle => 'Vertrouwensscore';

  @override
  String get guideEmpVerifScoreDesc =>
      'Verificatie is verplicht om jobs te plaatsen. Zodra een beheerder je ID-selfie of bedrijfsdocumenten accepteert, kun je plaatsen en krijg je een Geverifieerd-badge.';

  @override
  String get guideEmpVerifHistoryTitle => 'Aannamegeschiedenis';

  @override
  String get guideEmpVerifHistoryDesc =>
      'Dit groeit naarmate je opdrachten afrondt en als betaald markeert.';

  @override
  String get guideEmpVerifPathTitle => 'Kies een route';

  @override
  String get guideEmpVerifPathDesc =>
      'Kies Persoonlijk ID of Bedrijf. Bij Bedrijf vragen we ook bedrijfsgegevens.';

  @override
  String get guideEmpVerifUploadPersonalTitle => 'Selfie met ID';

  @override
  String get guideEmpVerifUploadPersonalDesc =>
      'Houd je ID naast je gezicht en maak een duidelijke foto. Een beheerder bekijkt die later.';

  @override
  String get guideEmpVerifUploadCompanyTitle => 'Bedrijfsdocument';

  @override
  String get guideEmpVerifUploadCompanyDesc =>
      'Voeg een duidelijke foto van een bedrijfsdocument toe. Een beheerder bekijkt die later.';

  @override
  String get guideEmpVerifSubmitTitle => 'Indienen ter controle';

  @override
  String get guideEmpVerifSubmitDesc =>
      'Blijft grijs tot je een foto kiest. Bijwerken stuurt het opnieuw ter controle.';

  @override
  String get guideOnbEditBoxesTitle => 'Instructievakken';

  @override
  String get guideOnbEditBoxesDesc =>
      'Vul in waar je heen moet, wanneer je er moet zijn en wie je contacteert.';

  @override
  String get guideOnbEditDraftTitle => 'Concept opslaan';

  @override
  String get guideOnbEditDraftDesc =>
      'Bewaart je notities hier. De freelancer krijgt nog niets te zien.';

  @override
  String get guideOnbEditPublishTitle => 'Publiceren voor freelancer';

  @override
  String get guideOnbEditPublishDesc =>
      'Stuurt deze instructies naar de freelancer die je hebt ingehuurd. Die bevestigt dat ze zijn gelezen.';

  @override
  String get guideChatRelatedTitle => 'Gerelateerd werk';

  @override
  String get guideChatRelatedDesc =>
      'Bekijk de jobs en contracten die je met deze persoon deelt.';

  @override
  String get guideChatMenuTitle => 'Meer opties';

  @override
  String get guideChatMenuDesc =>
      'Bekijk het profiel, blokkeer of rapporteer deze persoon.';

  @override
  String get guideChatWriteTitle => 'Schrijf een bericht';

  @override
  String get guideChatWriteDesc => 'Typ hier en tik op verzenden.';

  @override
  String get guideChatSectionOffers => 'Aanbiedingen';

  @override
  String get guideChatOfferCardTitle => 'Prijs van sollicitatie';

  @override
  String get guideChatOfferCardClientDesc =>
      'Wat de freelancer voorstelde: prijs, duur en bericht.';

  @override
  String get guideChatOfferCardSellerDesc =>
      'Jouw prijs, duur en bericht, zoals de klant ze ziet.';

  @override
  String get guideChatOfferActionsTitle => 'Afwijzen, tegenbod of inhuren';

  @override
  String get guideChatOfferActionsDesc =>
      'Inhuren accepteert deze prijs. Tegenbod stelt een andere prijs voor. Afwijzen wijst af. Alleen zichtbaar bij in behandeling.';

  @override
  String get guideChatOfferStatusTitle => 'Status van aanbieding';

  @override
  String get guideChatOfferStatusDesc =>
      'In behandeling, geaccepteerd of afgewezen. De klant beslist.';

  @override
  String get guideAttHubScanTitle => 'QR scannen';

  @override
  String get guideAttHubScanDesc =>
      'Scan op de werklocatie de QR die de opdrachtgever toont om in te klokken.';

  @override
  String get guideAttHubJobTitle => 'Je klus op locatie';

  @override
  String get guideAttHubJobDesc =>
      'Klok hier in en uit. De uren gaan ter controle naar de opdrachtgever.';

  @override
  String get guideAttHubContractTitle => 'Contract openen';

  @override
  String get guideAttHubContractDesc =>
      'Bekijk het volledige contract, de betaling en berichten.';

  @override
  String get guideAttHubSectionClocking => 'Inklokken';

  @override
  String get guideAttHubModeTitle => 'Zo werkt deze klus';

  @override
  String get guideAttHubModeDesc =>
      'Het label toont hoe tijd wordt bijgehouden: QR-scan of in- en uitklokken.';

  @override
  String get guideAttHubActionsTitle => 'Inchecken';

  @override
  String get guideAttHubActionsDesc =>
      'Scan of tik hier als je begint. Klok uit als je klaar bent; de uren gaan ter controle weg.';

  @override
  String get guideAttHubTodayTitle => 'Vandaag';

  @override
  String get guideAttHubTodayDesc =>
      'Je in- en uitkloktijden van vandaag verschijnen hier.';

  @override
  String get guideAttScanFrameTitle => 'Scan de QR';

  @override
  String get guideAttScanFrameDesc =>
      'Houd je telefoon stil zodat de QR in beeld past. Hij scant vanzelf.';

  @override
  String get guideAttScanListTitle => 'Lijst nodig?';

  @override
  String get guideAttScanListDesc =>
      'Niet bij de juiste klus? Open hier je klussen op locatie.';

  @override
  String get guideAttConfirmJobTitle => 'Controleer de klus';

  @override
  String get guideAttConfirmJobDesc =>
      'Controleer of dit de juiste klus en locatie is voordat je bevestigt.';

  @override
  String get guideAttConfirmTypeTitle => 'In of uit';

  @override
  String get guideAttConfirmTypeDesc =>
      'Kies Inklokken als je begint, Uitklokken als je klaar bent. We kiezen alvast de meest waarschijnlijke.';

  @override
  String get guideAttConfirmOnceTitle => 'Eén scan per dag';

  @override
  String get guideAttConfirmOnceDesc =>
      'Voor deze klus scan je één keer per dag in. Geen scan om uit te klokken.';

  @override
  String get guideAttConfirmLocationTitle => 'Locatiecontrole';

  @override
  String get guideAttConfirmLocationDesc =>
      'We gebruiken je telefoonlocatie om te bevestigen dat je op locatie bent. Sta locatie toe als erom gevraagd wordt.';

  @override
  String get guideAttConfirmButtonTitle => 'Bevestigen';

  @override
  String get guideAttConfirmButtonDesc =>
      'Legt je tijd vast. De uren gaan ter controle naar de opdrachtgever.';

  @override
  String get guideContractsFilterTitle => 'Filter op status';

  @override
  String get guideContractsFilterDesc =>
      'Beperk de lijst tot actieve, opgeleverde of voltooide overeenkomsten.';

  @override
  String get guideContractsStatusTitle => 'Status';

  @override
  String get guideContractsStatusDesc =>
      'Kleur en label tonen de fase van de overeenkomst.';

  @override
  String get guideContractsOpenTitle => 'Open een overeenkomst';

  @override
  String get guideContractsOpenDesc =>
      'Tik om oplevering, uren en betaling te zien.';

  @override
  String get guideMyJobsFilterTitle => 'Filter jobs';

  @override
  String get guideMyJobsFilterDesc =>
      'Toon alleen shift-, voltijd- of deeltijdjobs.';

  @override
  String get guideMyJobsCardTitle => 'Je jobpost';

  @override
  String get guideMyJobsCardDesc =>
      'Tik op een job om aanmelders te bekijken en in te huren.';

  @override
  String get guideMyJobsPostTitle => 'Job plaatsen';

  @override
  String get guideMyJobsPostDesc =>
      'Tik op + om een nieuwe jobpost te starten.';

  @override
  String get guideApplicationsFilterTitle => 'Filter aanmeldingen';

  @override
  String get guideApplicationsFilterDesc =>
      'Filter je aanmeldingen op status: In afwachting, Geaccepteerd, Afgewezen of Alles.';

  @override
  String get guideApplicationsApplicantTitle => 'Aanmelder';

  @override
  String get guideApplicationsApplicantDesc =>
      'Tik op de naam voor het profiel of op het chatpictogram voor een bericht.';

  @override
  String get guideApplicationsJobTitle => 'De job';

  @override
  String get guideApplicationsJobDesc =>
      'Tik om de job en alle aanmelders te openen.';

  @override
  String get guideApplicationsHireTitle => 'Inhuren of afwijzen';

  @override
  String get guideApplicationsHireDesc =>
      'Inhuren start meteen een overeenkomst. Afwijzen wijst de aanmelding af.';

  @override
  String get guideContractDetailsMoreTitle => 'Meer opties';

  @override
  String get guideContractDetailsMoreDesc =>
      'Stuur de freelancer een bericht of meld een probleem.';

  @override
  String get guideContractDetailsStageTitle => 'Volgende stap';

  @override
  String get guideContractDetailsStageDesc =>
      'Kijk in dit vak wat je nu moet doen, zoals een oplevering beoordelen.';

  @override
  String get guideContractDetailsSummaryTitle => 'Overzicht';

  @override
  String get guideContractDetailsSummaryDesc =>
      'Freelancer, bedrag, deadline en status op een plek.';

  @override
  String get guideContractDetailsActionTitle => 'Hoofdactie';

  @override
  String get guideContractDetailsActionDesc =>
      'Deze knop past zich aan de fase aan. Na oplevering sluit je af met Job als voltooid markeren.';

  @override
  String get guideContractDetailsSectionMore => 'Meer over deze overeenkomst';

  @override
  String get guideContractDetailsCancelTitle => 'Annuleringsverzoek';

  @override
  String get guideContractDetailsCancelDesc =>
      'De freelancer wil annuleren. Behoud de overeenkomst of keur het verzoek goed.';

  @override
  String get guideContractDetailsPaymentTitle => 'Betaalregistratie';

  @override
  String get guideContractDetailsPaymentDesc =>
      'Betalen gebeurt buiten de app. Markeer het hier als betaald als gedeeld overzicht.';

  @override
  String get guideContractDetailsSiteTitle => 'Locatie instellen';

  @override
  String get guideContractDetailsSiteDesc =>
      'Instructies voor de eerste dag en de aanwezigheids-QR voor deze job.';

  @override
  String get guideContractDetailsAttendanceTitle => 'Aanwezigheid vandaag';

  @override
  String get guideContractDetailsAttendanceDesc =>
      'Zie wie vandaag is ingeklokt.';

  @override
  String get guideContractDetailsHoursTitle => 'Uren';

  @override
  String get guideContractDetailsHoursDesc =>
      'Freelancers melden hier uren. Accepteer of wijs elk af.';

  @override
  String get guideSellerContractSummaryTitle => 'Je contract';

  @override
  String get guideSellerContractSummaryDesc =>
      'De klus, het afgesproken bedrag en de huidige status.';

  @override
  String get guideSellerContractOnboardTitle => 'Instructies eerste dag';

  @override
  String get guideSellerContractOnboardDesc =>
      'De opdrachtgever deelde instructies. Lees ze voor je eerste dag.';

  @override
  String get guideSellerContractAttendTitle => 'Aanwezigheid';

  @override
  String get guideSellerContractAttendDesc =>
      'Scan hier de QR of klok in en uit voor werk op locatie.';

  @override
  String get guideSellerContractHoursTitle => 'Urenregistraties';

  @override
  String get guideSellerContractHoursDesc =>
      'Je uren worden automatisch verstuurd als je uitklokt. De opdrachtgever keurt ze goed of af.';

  @override
  String get guideSellerContractDeliverTitle => 'Werk opleveren';

  @override
  String get guideSellerContractDeliverDesc =>
      'Is de klus klaar? Stuur je werk hier op. Voeg bewijs en een korte notitie toe.';

  @override
  String get guideSellerContractSectionMessages => 'Berichten en wijzigingen';

  @override
  String get guideSellerContractMessageTitle => 'Bericht aan opdrachtgever';

  @override
  String get guideSellerContractMessageDesc =>
      'Chat met de opdrachtgever over dit contract.';

  @override
  String get guideSellerContractReportTitle => 'Melden';

  @override
  String get guideSellerContractReportDesc =>
      'Meld een probleem met de opdrachtgever of dit contract.';

  @override
  String get guideSellerContractCancelTitle => 'Annulering aanvragen';

  @override
  String get guideSellerContractCancelDesc =>
      'De opdrachtgever moet akkoord gaan voordat het contract stopt. Je kunt het verzoek intrekken.';

  @override
  String get guideSellerContractSectionDelivery => 'Oplevering en betaling';

  @override
  String get guideSellerContractDeliveryTitle => 'Jouw oplevering';

  @override
  String get guideSellerContractDeliveryDesc =>
      'Wat je naar de opdrachtgever stuurde, met bestanden.';

  @override
  String get guideSellerContractPaidTitle => 'Markeren als betaald';

  @override
  String get guideSellerContractPaidDesc =>
      'Betaalt de opdrachtgever je buiten de app, markeer het dan hier. HupWorks verplaatst geen geld.';

  @override
  String get guideSellerContractPendingTitle => 'Annuleringsverzoek';

  @override
  String get guideSellerContractPendingDesc =>
      'Een annuleringsverzoek wacht op antwoord. Je kunt het hieronder intrekken.';

  @override
  String get guideSellerContractsPillsTitle => 'Filter op status';

  @override
  String get guideSellerContractsPillsDesc =>
      'Tik op een filter om alleen actieve, afgeronde of opgeleverde contracten te zien.';

  @override
  String get guideSellerContractsCardTitle => 'Een contract';

  @override
  String get guideSellerContractsCardDesc =>
      'Elke kaart is één klus waarvoor je bent ingehuurd. Tik om te openen.';

  @override
  String get guideSellerContractsStatusTitle => 'Status';

  @override
  String get guideSellerContractsStatusDesc =>
      'Toont hoe het werk ervoor staat, bijvoorbeeld actief of opgeleverd.';

  @override
  String get guideSellerContractsTimeTitle => 'Resterende tijd';

  @override
  String get guideSellerContractsTimeDesc =>
      'Hoe lang je nog hebt om op te leveren.';

  @override
  String get guideSellerAppsSearchTitle => 'Zoeken';

  @override
  String get guideSellerAppsSearchDesc =>
      'Vind een sollicitatie op de titel van de klus.';

  @override
  String get guideSellerAppsTabsTitle => 'Filter op status';

  @override
  String get guideSellerAppsTabsDesc =>
      'In afwachting betekent dat de opdrachtgever nog beslist. Geaccepteerd betekent dat je bent ingehuurd.';

  @override
  String get guideSellerAppsCardTitle => 'Een sollicitatie';

  @override
  String get guideSellerAppsCardDesc =>
      'Elke kaart is een klus waarop je hebt gesolliciteerd, met je prijs en status.';

  @override
  String get guideSellerAppsWithdrawTitle => 'Intrekken';

  @override
  String get guideSellerAppsWithdrawDesc =>
      'Bedacht je je? Trek een lopende sollicitatie in voordat de opdrachtgever beslist.';

  @override
  String get guideSellerAppsMessageTitle => 'Bericht sturen';

  @override
  String get guideSellerAppsMessageDesc =>
      'Chat met de opdrachtgever over deze klus.';

  @override
  String get guideSellerAppsAttendanceTitle => 'Aanwezigheid openen';

  @override
  String get guideSellerAppsAttendanceDesc =>
      'Open bij klussen op locatie de aanwezigheid om de QR te scannen en in te klokken.';

  @override
  String get guideSellerAppsInstructionsTitle => 'Instructies eerste dag';

  @override
  String get guideSellerAppsInstructionsDesc =>
      'De opdrachtgever stuurde instructies. Tik om ze vóór de eerste dag te lezen.';

  @override
  String get guideDeliverAttachTitle => 'Bewijs toevoegen';

  @override
  String get guideDeliverAttachDesc =>
      'Voeg foto\'s of een bestand toe als bewijs van je werk. Optioneel, tot 1 GB.';

  @override
  String get guideDeliverMessageTitle => 'Beschrijf je werk';

  @override
  String get guideDeliverMessageDesc =>
      'Vertel de opdrachtgever wat je hebt gedaan. Optioneel: laat je dit leeg, dan sturen we “Werk afgerond.”';

  @override
  String get guideDeliverSendTitle => 'Versturen';

  @override
  String get guideDeliverSendDesc =>
      'Stuurt je oplevering naar de opdrachtgever, die deze daarna bekijkt.';

  @override
  String get guideJobAlertsRuleTitle => 'Je meldingen';

  @override
  String get guideJobAlertsRuleDesc =>
      'Elke melding is een opgeslagen zoekopdracht. Tik op een melding om te bewerken.';

  @override
  String get guideJobAlertsSwitchTitle => 'Aan of uit zetten';

  @override
  String get guideJobAlertsSwitchDesc =>
      'Zet een melding uit om meldingen te pauzeren zonder hem te verwijderen.';

  @override
  String get guideJobAlertsNewTitle => 'Nieuwe melding';

  @override
  String get guideJobAlertsNewDesc =>
      'Maak nog een melding voor andere vaardigheden of plaatsen.';

  @override
  String get guideHireReaderHintTitle => 'Inchecken op locatie';

  @override
  String get guideHireReaderHintDesc =>
      'Gebruik bij aankomst Aanwezigheids-QR scannen in je contract.';

  @override
  String get guideHireReaderCardTitle => 'Lees de details';

  @override
  String get guideHireReaderCardDesc =>
      'Elke kaart is een onderwerp dat de opdrachtgever voor je eerste dag schreef.';

  @override
  String get guideHireReaderReadTitle => 'Bevestig dat je het las';

  @override
  String get guideHireReaderReadDesc =>
      'Tik als je klaar bent. Dit legt vast dat je de instructies hebt gelezen.';

  @override
  String get guideIdentityScoreTitle => 'Vertrouwensscore';

  @override
  String get guideIdentityScoreDesc =>
      'Je profielfoto en je selfie met ID geven elk punten zodra een beheerder ze accepteert.';

  @override
  String get guideIdentityStatusTitle => 'Beoordelingsstatus';

  @override
  String get guideIdentityStatusDesc =>
      'In afwachting betekent dat een beheerder nog kijkt. Bij afwijzing staat hier de reden.';

  @override
  String get guideIdentitySelfieTitle => 'Selfie met ID';

  @override
  String get guideIdentitySelfieDesc =>
      'Houd je ID naast je gezicht en maak een duidelijke foto. Tik om toe te voegen of te wijzigen.';

  @override
  String get guideIdentitySubmitTitle => 'Indienen ter controle';

  @override
  String get guideIdentitySubmitDesc =>
      'Wordt actief nadat je een foto toevoegt. Een beheerder controleert die, dat kan even duren.';

  @override
  String get guideSellerAppsSectionHired => 'Nadat je bent ingehuurd';

  @override
  String get guideNothingToShow => 'Hier is nog niets uit te leggen';

  @override
  String get clientStatRating => 'Beoordeling';

  @override
  String get onboardingSectionWhere => 'Waar naartoe';

  @override
  String get onboardingSectionWhen => 'Wanneer aankomen';

  @override
  String get onboardingSectionWho => 'Wie je kunt bereiken';

  @override
  String get onboardingSectionAccess => 'Toegang tot het gebouw';

  @override
  String get onboardingSectionRules => 'Locatieregels';

  @override
  String get onboardingSectionEmergency => 'Noodgeval';

  @override
  String get onboardingSectionGeneric => 'Sectie';

  @override
  String get clientTapToViewProfile =>
      'Tik om het volledige klantprofiel te bekijken';

  @override
  String get inviteCopyCodeLabel => 'Uitnodigingscode kopiëren';

  @override
  String get jobNoDescription => 'Geen beschrijving';

  @override
  String get contractAgreedInChat => 'Afgesproken in de chat';

  @override
  String get contractPerJobAgreement => 'Volgens jobafspraak';

  @override
  String get contractUnlimitedRevisions => 'Onbeperkt aantal revisies';

  @override
  String contractDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String contractDurationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String contractRevisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisies',
      one: '1 revisie',
    );
    return '$_temp0';
  }

  @override
  String get authErrorServer =>
      'Er is aan onze kant iets misgegaan bij het aanmaken van je account. Probeer het over een paar minuten opnieuw.';

  @override
  String get authErrorRateLimit =>
      'Er zijn te veel e-mails aangevraagd. Wacht een paar minuten en probeer het opnieuw.';

  @override
  String get authErrorEmailSend =>
      'We konden de bevestigingsmail niet versturen. Controleer het adres en probeer het later opnieuw.';

  @override
  String get authErrorAlreadyRegistered =>
      'Er bestaat al een account met dit e-mailadres. Probeer in te loggen.';

  @override
  String get authErrorWeakPassword =>
      'Dit wachtwoord is te zwak. Kies een langer, minder gebruikelijk wachtwoord.';

  @override
  String get authErrorInvalidEmail => 'Voer een geldig e-mailadres in.';

  @override
  String get authErrorNetwork =>
      'Geen internetverbinding. Controleer je netwerk en probeer het opnieuw.';

  @override
  String get authErrorInvalidCredentials =>
      'Onjuist e-mailadres of wachtwoord.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Bevestig eerst je e-mailadres. Kijk in je inbox voor de link.';

  @override
  String get authErrorGeneric => 'Er is iets misgegaan. Probeer het opnieuw.';

  @override
  String get authErrorSamePassword =>
      'Het nieuwe wachtwoord moet anders zijn dan je huidige wachtwoord.';

  @override
  String get authErrorLinkExpired =>
      'Deze link of code is verlopen. Vraag een nieuwe aan.';

  @override
  String get authErrorSignupDisabled =>
      'Registreren is momenteel niet mogelijk. Probeer het later opnieuw.';

  @override
  String get authErrorUserBanned =>
      'Dit account is geblokkeerd. Neem contact op met support als je denkt dat dit een vergissing is.';

  @override
  String get authPasswordStrengthWeak => 'Sterkte: zwak';

  @override
  String get authPasswordStrengthMedium => 'Sterkte: gemiddeld';

  @override
  String get authPasswordStrengthStrong => 'Sterkte: sterk';

  @override
  String get authPasswordStrengthHint =>
      'Tip: gebruik 8+ tekens met een cijfer en een symbool.';

  @override
  String recentJobPostedOn(String date) {
    return 'Geplaatst op $date';
  }

  @override
  String get notificationDeleteAction => 'Verwijderen';

  @override
  String get notificationDeleteConfirmTitle => 'Deze melding verwijderen?';

  @override
  String get notificationDeleteConfirmBody =>
      'Dit kan niet ongedaan worden gemaakt.';

  @override
  String get notificationDeleted => 'Melding verwijderd';

  @override
  String get deleteAllNotifications => 'Alles verwijderen';

  @override
  String get deleteAllNotificationsTitle => 'Alle meldingen verwijderen?';

  @override
  String get deleteAllNotificationsBody =>
      'Weet je zeker dat je alle meldingen wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get allNotificationsDeleted => 'Alle meldingen verwijderd';

  @override
  String get attendanceStatusCheckedInShift => 'Ingecheckt voor deze dienst';

  @override
  String get attendanceStatusNotCheckedIn => 'Nog niet ingecheckt';

  @override
  String get attendanceStatusClockedIn => 'Ingeklokt';

  @override
  String get attendanceStatusClockedOut => 'Uitgeklokt';

  @override
  String get attendanceStatusNotClockedIn => 'Niet ingeklokt';

  @override
  String drawerRatingReviews(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beoordelingen',
      one: '1 beoordeling',
    );
    return '$rating · $_temp0';
  }

  @override
  String get notificationNewMessage => 'Je hebt een nieuw bericht.';

  @override
  String notificationNewMessageAbout(String context) {
    return 'Je hebt een nieuw bericht over \"$context\".';
  }

  @override
  String get notificationSentAttachment => 'Bijlage verstuurd';

  @override
  String get budgetLongPerHour => 'per uur';

  @override
  String get budgetLongPerDay => 'per dag';

  @override
  String get budgetLongPerMonth => 'per maand';

  @override
  String get budgetLongFixedProject => '(vast project)';

  @override
  String get budgetLongFixedTotal => '(vast totaal)';

  @override
  String get skillsTierTop => 'Topvaardigheden (5★)';

  @override
  String get skillsTierFour => '4★-vaardigheden';

  @override
  String get skillsTierLow => '1–3★-vaardigheden';

  @override
  String get authTermsOpenFailed =>
      'Kon de Servicevoorwaarden niet openen. Probeer het later opnieuw.';

  @override
  String get employerVerifyRequiredTitle =>
      'Verifieer je werkgeversaccount om jobs te plaatsen';

  @override
  String get employerVerifyRequiredBody =>
      'Werkgeversverificatie is verplicht. Je kunt jobs plaatsen zodra een beheerder je persoonlijke ID of bedrijfsdocumenten heeft goedgekeurd.';

  @override
  String get employerVerifyRejectedBody =>
      'Je laatste verificatie is afgewezen. Dien opnieuw in om jobs te plaatsen. Werkgeversverificatie is verplicht.';

  @override
  String get employerVerifyPendingTitle => 'Verificatie wordt beoordeeld';

  @override
  String get employerVerifyPendingBody =>
      'Je werkgeversverificatie wordt beoordeeld. Je kunt jobs plaatsen zodra een beheerder deze goedkeurt.';

  @override
  String get employerVerifyStartButton => 'Nu verifiëren';

  @override
  String get employerVerifyViewStatusButton => 'Verificatiestatus bekijken';

  @override
  String get employerVerifyRequiredPostError =>
      'Plaatsen is geblokkeerd totdat je werkgeversverificatie is goedgekeurd.';

  @override
  String get employerVerifyCheckFailedTitle =>
      'Je verificatie kon niet worden gecontroleerd';

  @override
  String get employerVerifyCheckFailedBody =>
      'We konden je werkgeversverificatie niet controleren. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get pdTitle => 'Nog een paar gegevens';

  @override
  String get pdLead =>
      'We vragen je geboortedatum om te checken of je 16 of ouder bent. Die blijft privé en wordt nooit aan andere gebruikers getoond.';

  @override
  String get pdDobLabel => 'Geboortedatum';

  @override
  String get pdDobDay => 'Dag';

  @override
  String get pdDobMonth => 'Maand';

  @override
  String get pdDobYear => 'Jaar';

  @override
  String get pdDobErrorEmpty => 'Vul je geboortedatum in.';

  @override
  String get pdDobErrorInvalid =>
      'Deze datum bestaat niet. Controleer dag, maand en jaar.';

  @override
  String get pdDobErrorFuture =>
      'Je geboortedatum kan niet in de toekomst liggen.';

  @override
  String get pdDobErrorUnder16 =>
      'Je moet 16 jaar of ouder zijn om je aan te melden bij HupWorks.';

  @override
  String get pdConsentIntro => 'Ik ga akkoord met het ';

  @override
  String get pdConsentPrivacy => 'Privacybeleid';

  @override
  String get pdConsentAnd => ' en de ';

  @override
  String get pdConsentTerms => 'Algemene voorwaarden';

  @override
  String get pdConsentOutro =>
      '. Ik begrijp dat HupWorks mijn geboortedatum, naam en adres privé opslaat en alleen gebruikt voor leeftijdscontrole, contracten en facturen.';

  @override
  String get pdConsentRequired => 'Vink het vakje aan om door te gaan.';

  @override
  String get pdSaveError =>
      'Opslaan mislukt. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get pdTryAgain => 'Opnieuw proberen';

  @override
  String get pdInvalidValue =>
      'Een van de gegevens wordt niet geaccepteerd. Controleer ze en probeer het opnieuw.';

  @override
  String get pdLinkOpenFailed =>
      'Kan de link niet openen. Probeer het later opnieuw.';

  @override
  String get pdSaved => 'Persoonlijke gegevens opgeslagen';

  @override
  String get pdSectionTitle => 'Persoonlijke gegevens (privé)';

  @override
  String get pdSectionCallout =>
      'Alleen jij ziet deze gegevens. Ze staan nooit op je openbare profiel.';

  @override
  String get pdLegalName => 'Wettelijke naam';

  @override
  String get pdLegalNameHint => 'Zoals op je ID. Dit is niet je openbare naam.';

  @override
  String get pdStreet => 'Straat en huisnummer';

  @override
  String get pdPostal => 'Postcode';

  @override
  String get pdErrLegalName =>
      'Vul je wettelijke naam in, of laat het veld leeg.';

  @override
  String get pdErrStreet =>
      'Vul je straat en huisnummer in, of laat het veld leeg.';

  @override
  String get pdErrPostal => 'Gebruik de notatie 1234 AB.';

  @override
  String get pdNotAddedYet =>
      'Nog niet ingevuld. Wettelijke naam en adres zijn optioneel. Je geboortedatum vragen we wel.';

  @override
  String get pdConsentRowTitle => 'Toestemming';

  @override
  String pdConsentRowValue(String version, String date) {
    return 'Versie $version, akkoord op $date';
  }

  @override
  String get pdTrustTitle => 'Persoonlijke gegevens';

  @override
  String get pdTrustMissing =>
      'Rond je persoonlijke gegevens af. Ze blijven privé.';

  @override
  String get pdTrustDone => 'Toegevoegd. Alleen jij ziet ze.';

  @override
  String get pdTrustAdd => 'Persoonlijke gegevens toevoegen';

  @override
  String pdConsentVersionCaption(String version) {
    return 'Versie toestemmingstekst: $version';
  }

  @override
  String get pdSignupDobHelper =>
      'Je moet 16 of ouder zijn. We houden dit privé.';

  @override
  String get pdLoadError =>
      'Je gegevens konden niet worden geladen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get pdPublicSavedPrivateFailed =>
      'Je profiel is opgeslagen, maar je privégegevens niet. Controleer ze en probeer het opnieuw.';

  @override
  String get invDetailsTitle => 'Factuurgegevens';

  @override
  String get invDetailsSettingsSubtitle =>
      'Je naam, adres, belasting- en bankgegevens voor facturen';

  @override
  String get invDetailsMissingChip => 'Ontbreekt';

  @override
  String get invDetailsCompleteChip => 'Volledig';

  @override
  String get invPrivacyNote =>
      'Je IBAN is privé. Het staat alleen op facturen die je verstuurt, voor die werkgever.';

  @override
  String get invAddressPrivacyNote =>
      'Je adres komt op je facturen te staan. Gebruik eventueel een zakelijk adres.';

  @override
  String get invAccountantNote =>
      'Controleer je belastinggegevens met je boekhouder. HupWorks is een hulpmiddel, geen belastingadvies.';

  @override
  String get invChangesNewOnly =>
      'Wijzigingen gelden alleen voor nieuwe facturen.';

  @override
  String get invCountry => 'Land';

  @override
  String get invCountryNl => 'Nederland';

  @override
  String get invCountryOther => 'Ander land';

  @override
  String get invFieldCountryCode => 'Landcode (2 letters, bijvoorbeeld BE)';

  @override
  String get invFieldLegalName => 'Volledige naam of bedrijfsnaam';

  @override
  String get invFieldStreet => 'Straat en huisnummer';

  @override
  String get invFieldPostal => 'Postcode';

  @override
  String get invFieldCity => 'Plaats';

  @override
  String get invFieldKvk => 'KvK-nummer';

  @override
  String get invKvkHelper => '8 cijfers, staat op je KvK-uittreksel';

  @override
  String get invFieldVatId => 'Btw-id';

  @override
  String get invVatIdHelper =>
      'Bijvoorbeeld NL123456789B01. Dit is niet je BSN.';

  @override
  String get invFieldIban => 'IBAN';

  @override
  String get invIbanHelper =>
      'Werkgevers betalen rechtstreeks naar deze rekening.';

  @override
  String get invFieldBic => 'BIC (optioneel)';

  @override
  String get invVatSectionTitle => 'Btw';

  @override
  String get invRegimeStandard => 'Btw berekenen (21% of 9%)';

  @override
  String get invRegimeStandardHelper => 'Je kiest 21% of 9% per factuurregel.';

  @override
  String get invRegimeKor => 'Geen btw, KOR (kleineondernemersregeling)';

  @override
  String get invRegimeKorHelper =>
      'Op de factuur komt te staan dat geen btw wordt berekend (KOR).';

  @override
  String get invPaymentTerm => 'Betaaltermijn';

  @override
  String get invFieldOtherTaxId => 'Btw-nummer of bedrijfsnummer (optioneel)';

  @override
  String get invFieldOtherTaxLabel =>
      'Naam van de belasting (bijvoorbeeld btw of GST)';

  @override
  String get invFieldOtherTaxRate => 'Belastingtarief in %';

  @override
  String get invOtherTaxRateHelper =>
      'Vul 0 in als je geen belasting berekent.';

  @override
  String get invOtherCountryInfo =>
      'Facturen zijn voorlopig in euro. Voor bankgegevens kan alleen een IBAN worden gebruikt.';

  @override
  String get invErrRequired => 'Verplicht';

  @override
  String get invErrKvk => 'Vul 8 cijfers in';

  @override
  String get invErrVatId => 'Formaat: NL123456789B01';

  @override
  String get invErrIban => 'Controleer het IBAN';

  @override
  String get invErrBic => 'Controleer de BIC';

  @override
  String get invErrCountry => 'Vul 2 letters in, bijvoorbeeld BE';

  @override
  String get invErrRate => 'Vul een getal van 0 tot 100 in';

  @override
  String get invErrLabelLong => 'Gebruik maximaal 30 tekens';

  @override
  String get invErrTooLong => 'Te lang';

  @override
  String get invSave => 'Opslaan';

  @override
  String get invSavedSnack => 'Factuurgegevens opgeslagen';

  @override
  String get invFixErrors => 'Controleer de rood gemarkeerde velden.';

  @override
  String get invDiscardTitle => 'Wijzigingen weggooien?';

  @override
  String get invDiscardBody =>
      'Je wijzigingen in de factuurgegevens zijn niet opgeslagen.';

  @override
  String get invDiscard => 'Weggooien';

  @override
  String get invKeepEditing => 'Verder bewerken';

  @override
  String get invLoadError =>
      'Kon je factuurgegevens niet laden. Controleer je verbinding en probeer opnieuw.';

  @override
  String get invTryAgain => 'Opnieuw proberen';

  @override
  String get invPaymentNotice =>
      'HupWorks verwerkt geen betalingen. De werkgever betaalt de freelancer rechtstreeks, bijvoorbeeld naar het IBAN op de factuur.';

  @override
  String get invPaymentNoticeShort =>
      'Betaal rechtstreeks aan de freelancer. Niet via HupWorks.';

  @override
  String get invPaymentNoticeEmployer =>
      'Je betaalt buiten de app. HupWorks ontvangt of beheert nooit geld.';

  @override
  String get invGateTitle => 'Vul eerst je factuurgegevens in';

  @override
  String get invGateBodyNl =>
      'We hebben je naam, adres, KvK, btw-id en IBAN nodig voor op de factuur.';

  @override
  String get invGateBodyOther =>
      'We hebben je naam, adres en bankgegevens nodig voor op de factuur.';

  @override
  String get invGateAdd => 'Gegevens invullen';

  @override
  String get invGateNotNow => 'Nu niet';

  @override
  String get invErrGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get invErrOffline =>
      'Geen verbinding. Controleer je internet en probeer opnieuw.';

  @override
  String get invErrPermission => 'Je hebt hier geen toegang toe.';

  @override
  String get invErrNotFound => 'Deze factuur is niet gevonden.';

  @override
  String get invErrOrderNotInvoiceable =>
      'Facturen kun je alleen maken voor lopende of afgeronde contracten.';

  @override
  String get invErrTooManyDrafts =>
      'Je hebt te veel concepten. Verwijder er eerst een paar.';

  @override
  String get invErrHoursNotInvoiceable =>
      'Sommige uren kunnen niet worden gefactureerd. Alleen goedgekeurde uren kunnen dat.';

  @override
  String get invErrHoursAlready =>
      'Sommige uren staan al op een andere factuur.';

  @override
  String get invErrWrongStatus =>
      'Deze factuur kan niet meer worden gewijzigd. Ververs en probeer opnieuw.';

  @override
  String get invErrInvalidContent => 'Controleer de factuurgegevens en regels.';

  @override
  String get invErrTooManyLines => 'Een factuur kan maximaal 50 regels hebben.';

  @override
  String get invErrContactBlocked =>
      'Je kunt aan deze persoon geen factuur sturen.';

  @override
  String get invErrDetailsMissing => 'Vul eerst je factuurgegevens in.';

  @override
  String get invErrIncomplete =>
      'Er ontbreken gegevens. Controleer je factuurgegevens en de gegevens van de klant.';

  @override
  String get invErrTotalNotPositive => 'Het totaal moet meer dan nul zijn.';

  @override
  String get invErrTotalTooLarge => 'Het totaal is te groot.';

  @override
  String get invErrPaidOnFuture =>
      'De betaaldatum mag niet in de toekomst liggen.';

  @override
  String get invErrPaidOnBeforeIssue =>
      'De betaaldatum mag niet voor de factuurdatum liggen.';

  @override
  String get invErrNoticeAlready =>
      'Je hebt de freelancer al laten weten dat je hebt betaald.';

  @override
  String get invErrReasonRequired => 'Vul een reden in.';

  @override
  String get invErrOrderHasInvoices =>
      'De betaling voor dit contract volg je via de facturen.';

  @override
  String get invErrDetailsRejected =>
      'Een van de gegevens wordt niet geaccepteerd. Controleer ze en probeer opnieuw.';

  @override
  String get invErrRegimeCountry =>
      'De Nederlandse btw-opties vragen om het land Nederland.';

  @override
  String invDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get invListTitle => 'Facturen';

  @override
  String get invListSubtitle => 'Je concepten en verstuurde facturen';

  @override
  String get invFilterAll => 'Alle';

  @override
  String get invStatusDraft => 'Concept';

  @override
  String get invStatusSent => 'Verstuurd';

  @override
  String get invStatusPaid => 'Betaald';

  @override
  String get invStatusCancelled => 'Geannuleerd';

  @override
  String get invStatusCreditNote => 'Creditnota';

  @override
  String get invStatusOverdue => 'Te laat';

  @override
  String get invSubAwaiting => 'Wacht op betaling';

  @override
  String get invSubCredited => 'Gecrediteerd';

  @override
  String get invEmptyTitle => 'Nog geen facturen';

  @override
  String get invEmptyBody =>
      'Maak een factuur vanuit een contract met goedgekeurde uren.';

  @override
  String get invListLoadError => 'Kon facturen niet laden.';

  @override
  String invRowDue(String date) {
    return 'Te betalen vóór $date';
  }

  @override
  String get invNoCustomerName => 'Nog geen klantnaam';

  @override
  String get invSecTitle => 'Facturen';

  @override
  String invSecHoursSummary(String hours) {
    return '$hours goedgekeurd, nog niet gefactureerd';
  }

  @override
  String get invSecNoHours =>
      'Nog geen goedgekeurde uren. Je kunt ook zelf regels toevoegen.';

  @override
  String get invSecAllInvoiced =>
      'Alle goedgekeurde uren staan op een factuur.';

  @override
  String get invCreateInvoice => 'Factuur maken';

  @override
  String get invCreateOwnLines => 'Factuur maken met eigen regels';

  @override
  String get invSeeAll => 'Alle facturen bekijken';

  @override
  String invHoursAbbrev(String qty) {
    return '$qty u';
  }

  @override
  String get invPickerTitle => 'Uren kiezen';

  @override
  String get invPickerIntro =>
      'Kies de goedgekeurde uren voor deze factuur. Uren die al op een andere factuur staan, zie je hier niet.';

  @override
  String get invPickerNone =>
      'Geen goedgekeurde uren om te factureren. Je kunt beginnen met eigen regels.';

  @override
  String get invPickerSelectAll => 'Alles selecteren';

  @override
  String get invPickerClear => 'Selectie wissen';

  @override
  String invPickerSelected(int count) {
    return '$count geselecteerd';
  }

  @override
  String invPickerPerHour(String price) {
    return '$price per uur';
  }

  @override
  String get invPickerNoRate => 'Geen uurtarief, je vult de prijs zelf in';

  @override
  String get invPickerCreate => 'Concept maken';

  @override
  String get invEditorTitle => 'Factuurconcept';

  @override
  String get invDeleteDraft => 'Concept verwijderen';

  @override
  String get invDeleteTitle => 'Dit concept verwijderen?';

  @override
  String get invDeleteBody =>
      'De uren kunnen opnieuw gefactureerd worden. Een concept heeft nog geen factuurnummer, dus er gaat niets verloren.';

  @override
  String get invDelete => 'Verwijderen';

  @override
  String get invCancel => 'Annuleren';

  @override
  String get invDraftDeletedSnack => 'Concept verwijderd';

  @override
  String get invNumberLater => 'Het nummer wordt toegekend bij het versturen.';

  @override
  String get invSecBillTo => 'Aan';

  @override
  String get invBillToHint =>
      'Je vult deze gegevens zelf in. HupWorks deelt de privégegevens van de werkgever niet met jou.';

  @override
  String get invBillToName => 'Naam klant';

  @override
  String get invBillToLine2 => 'Adresregel 2';

  @override
  String get invBillToCountry => 'Land (2 letters)';

  @override
  String get invBillToVatId => 'Btw-id klant';

  @override
  String get invSecLines => 'Regels';

  @override
  String get invLinesEmpty =>
      'Nog geen regels. Voeg een regel toe om door te gaan.';

  @override
  String get invAddLine => 'Regel toevoegen';

  @override
  String get invRemoveLine => 'Regel verwijderen';

  @override
  String invLineNumber(int n) {
    return 'Regel $n';
  }

  @override
  String get invLineFromHours => 'Uit goedgekeurde uren';

  @override
  String invLineHoursQty(String qty) {
    return 'Uren: $qty';
  }

  @override
  String get invLineDescription => 'Omschrijving';

  @override
  String get invLineDescriptionOpt => 'Omschrijving (optioneel)';

  @override
  String get invLineQty => 'Aantal';

  @override
  String get invLineUnit => 'Eenheid';

  @override
  String get invUnitHour => 'Uur';

  @override
  String get invUnitDay => 'Dag';

  @override
  String get invUnitPiece => 'Stuk';

  @override
  String get invUnitFixed => 'Vast bedrag';

  @override
  String get invLinePrice => 'Prijs excl. btw';

  @override
  String get invLineVat => 'Btw';

  @override
  String get invVat21 => '21% btw';

  @override
  String get invVat9 => '9% btw';

  @override
  String get invVat0 => '0% btw';

  @override
  String get invVatKor => 'Geen btw (KOR)';

  @override
  String get invVatOther => 'Je belastingtarief';

  @override
  String get invErrNumber => 'Vul een geldig getal in';

  @override
  String get invErrQty => 'Vul een aantal boven 0 in, maximaal 2 decimalen';

  @override
  String get invErrPrice =>
      'Vul een bedrag in zoals 12,50. Gebruik geen duizendtalscheiding.';

  @override
  String get invSecExtra => 'Kenmerk en opmerking';

  @override
  String get invReference => 'Jouw kenmerk';

  @override
  String get invNotes => 'Opmerking op de factuur';

  @override
  String get invTotalsTitle => 'Totalen (laatst opgeslagen)';

  @override
  String get invSubtotal => 'Subtotaal excl. btw';

  @override
  String invVatRow(String rate) {
    return 'Btw $rate%';
  }

  @override
  String get invTotal => 'Totaal';

  @override
  String get invTotalInclVat => 'Totaal incl. btw';

  @override
  String get invKorNoVat => 'Geen btw berekend (KOR)';

  @override
  String get invTotalsFromServer => 'Berekend door HupWorks bij het opslaan.';

  @override
  String get invTotalsUnsavedNote =>
      'Je hebt niet-opgeslagen wijzigingen. Deze totalen komen van je laatste keer opslaan.';

  @override
  String get invTotalsStale =>
      'De totalen konden niet worden vernieuwd. Open het concept opnieuw.';

  @override
  String invEstimate(String amount) {
    return 'Schatting vóór opslaan, niet definitief: $amount excl. btw';
  }

  @override
  String invPayTo(String iban) {
    return 'Werkgever betaalt aan: $iban';
  }

  @override
  String get invEditDetailsLink => 'Factuurgegevens wijzigen';

  @override
  String get invBlockersTitle => 'Voordat je kunt versturen';

  @override
  String get invBlkNoLines => 'Voeg minstens één regel toe';

  @override
  String get invBlkName => 'Vul de naam van de klant in';

  @override
  String get invBlkAddress => 'Vul straat en huisnummer van de klant in';

  @override
  String get invBlkPostal => 'Vul de postcode van de klant in';

  @override
  String get invBlkCity => 'Vul de plaats van de klant in';

  @override
  String get invBlkCountry => 'Vul de landcode van de klant in';

  @override
  String get invBlkLines => 'Corrigeer de rood gemarkeerde regels';

  @override
  String get invBlkDetails => 'Vul je factuurgegevens aan';

  @override
  String get invSaveDraft => 'Concept opslaan';

  @override
  String get invDraftSaved => 'Concept opgeslagen';

  @override
  String get invUnsaved => 'Niet-opgeslagen wijzigingen';

  @override
  String get invPreview => 'Voorbeeld';

  @override
  String get invEditorDiscardBody =>
      'Je wijzigingen aan dit concept zijn niet opgeslagen.';

  @override
  String get invDraftLoadError =>
      'Kon deze factuur niet laden. Controleer je verbinding en probeer opnieuw.';

  @override
  String get invPreviewTitle => 'Factuurvoorbeeld';

  @override
  String get invPreviewChip => 'Voorbeeld, nummer volgt bij versturen';

  @override
  String get invPreviewBack => 'Terug naar bewerken';

  @override
  String get invNumberLabel => 'Factuurnummer';

  @override
  String get invIssueDate => 'Factuurdatum';

  @override
  String get invDueDate => 'Vervaldatum';

  @override
  String invDueAfterSend(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen na versturen',
      one: '1 dag na versturen',
    );
    return '$_temp0';
  }

  @override
  String get invFromLabel => 'Van';

  @override
  String get invToLabel => 'Aan';

  @override
  String invKvkLine(String value) {
    return 'KvK: $value';
  }

  @override
  String invVatIdLine(String value) {
    return 'Btw-id: $value';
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
    return 'Jouw kenmerk: $value';
  }

  @override
  String get invPreviewNeedsSave => 'Eerst je concept opslaan...';

  @override
  String get invSendInvoiceHook => 'Factuur versturen';

  @override
  String get invOptional => 'Optioneel';

  @override
  String get invBack => 'Terug';

  @override
  String invHourLineDesc(String date) {
    return 'Uren $date';
  }

  @override
  String invVatSchemeRow(String scheme) {
    return 'Btw-regeling: $scheme';
  }

  @override
  String get invRegimeOtherShort => 'Ander land, eigen belastingtarief';

  @override
  String get invVatLocked => 'Vast door je regeling';

  @override
  String get invNumberWhenSent => 'Nummer volgt bij versturen';

  @override
  String invOverdueSince(String date) {
    return 'Te laat sinds $date';
  }

  @override
  String get invDetailTitle => 'Factuur';

  @override
  String get invDetailTitleCredit => 'Creditnota';

  @override
  String get invSharePdf => 'PDF delen';

  @override
  String get invPdfFailed => 'PDF maken is mislukt. Probeer opnieuw.';

  @override
  String get invMarkPaid => 'Markeer als betaald';

  @override
  String get invMarkPaidTitle => 'Markeren als betaald?';

  @override
  String get invMarkPaidBody =>
      'Markeer deze factuur pas als betaald als het geld buiten de app op je rekening staat. HupWorks verwerkt geen betalingen. Je kunt dit ongedaan maken.';

  @override
  String invPaidOnLabel(String date) {
    return 'Betaald op $date';
  }

  @override
  String get invPaidOnChange => 'Datum wijzigen';

  @override
  String get invMarkPaidConfirm => 'Markeer als betaald';

  @override
  String get invMarkedPaidSnack => 'Gemarkeerd als betaald';

  @override
  String get invUndoPaid => 'Betaald ongedaan maken';

  @override
  String get invUndoPaidTitle => 'Betaald ongedaan maken?';

  @override
  String get invUndoPaidBody =>
      'De factuur gaat terug naar Verstuurd. De werkgever krijgt hier geen melding van.';

  @override
  String get invUndoPaidSnack => 'Terug naar verstuurd';

  @override
  String get invCancelInvoice => 'Factuur annuleren (creditnota)';

  @override
  String get invCancelInvTitle => 'Deze factuur annuleren?';

  @override
  String get invCancelInvBody =>
      'Een creditnota heft de hele factuur op. Hij krijgt een eigen nummer en gaat naar de werkgever. Wil je iets wijzigen, crediteer dan en maak een nieuwe factuur.';

  @override
  String get invCancelReasonLabel => 'Reden';

  @override
  String get invCancelReasonHelper => 'Verplicht. Staat op de creditnota.';

  @override
  String get invCancelInvConfirm => 'Factuur annuleren';

  @override
  String invCreditNoteSnack(String number) {
    return 'Creditnota $number gemaakt';
  }

  @override
  String get invRefundOutside => 'Terugbetaling regel je buiten de app.';

  @override
  String invCreditedBy(String number) {
    return 'Gecrediteerd met creditnota $number';
  }

  @override
  String invCreditFor(String number) {
    return 'Creditnota voor factuur $number';
  }

  @override
  String get invOpenCreditNote => 'Creditnota bekijken';

  @override
  String invOpenOriginal(String number) {
    return 'Factuur $number bekijken';
  }

  @override
  String invReasonLine(String reason) {
    return 'Reden: $reason';
  }

  @override
  String get invHistoryTitle => 'Verloop';

  @override
  String invTlSent(String date) {
    return 'Verstuurd op $date';
  }

  @override
  String invTlNotice(String date) {
    return 'Werkgever zegt te hebben betaald ($date)';
  }

  @override
  String invTlCancelled(String date) {
    return 'Geannuleerd op $date';
  }

  @override
  String get invSellerNoticeTitle => 'De werkgever zegt te hebben betaald';

  @override
  String get invSellerNoticeBody =>
      'Controleer je bank. Markeer de factuur als betaald zodra het geld binnen is.';

  @override
  String get invPaymentStatusSent => 'Wacht op betaling';

  @override
  String get invDetailLoadMissing => 'Deze factuur is niet beschikbaar.';

  @override
  String invPayBlockTitle(String name) {
    return 'Betaal $name rechtstreeks';
  }

  @override
  String get invPayBlockTitleNoName => 'Betaal de freelancer rechtstreeks';

  @override
  String get invAmountLabel => 'Bedrag';

  @override
  String get invIbanLabel => 'IBAN';

  @override
  String get invBicLabel => 'BIC';

  @override
  String get invAccountHolderLabel => 'Ten name van';

  @override
  String get invPayRefLabel => 'Betalingskenmerk';

  @override
  String get invCopyIban => 'IBAN kopiëren';

  @override
  String get invCopyRef => 'Kenmerk kopiëren';

  @override
  String get invCopied => 'Gekopieerd';

  @override
  String get invIPaid => 'Ik heb betaald, laat het weten';

  @override
  String get invIPaidTitle => 'Melden dat je hebt betaald?';

  @override
  String get invIPaidBody =>
      'Tik hier pas nadat je de freelancer rechtstreeks hebt betaald. Hij of zij krijgt een melding en markeert de factuur als betaald zodra het geld binnen is. HupWorks verwerkt geen betalingen.';

  @override
  String get invIPaidConfirm => 'Melding sturen';

  @override
  String get invIPaidSnack => 'De freelancer is op de hoogte gebracht';

  @override
  String invIPaidDone(String date) {
    return 'Je hebt de freelancer op $date laten weten dat je hebt betaald.';
  }

  @override
  String invPaidByFreelancer(String date) {
    return 'De freelancer heeft deze factuur op $date als betaald gemarkeerd.';
  }

  @override
  String get invCancelledEmployer =>
      'Deze factuur is geannuleerd. Je hoeft hem niet te betalen.';

  @override
  String get invCreditNoteEmployer =>
      'Deze creditnota heft een factuur op. Er is niets te betalen.';

  @override
  String invSendTitle(String name) {
    return 'Factuur versturen aan $name?';
  }

  @override
  String get invSendBody =>
      'Na het versturen kun je niets meer wijzigen. Fouten herstel je met een creditnota. Het factuurnummer wordt nu toegekend.';

  @override
  String invSendTotalLine(String amount) {
    return 'Totaal: $amount';
  }

  @override
  String invSendDueLine(String term) {
    return 'Betalingstermijn: $term';
  }

  @override
  String get invSendConfirm => 'Versturen';

  @override
  String get invSendFailed =>
      'Niet verstuurd. Er is niets gewijzigd. Probeer opnieuw.';

  @override
  String invSentSnack(String number) {
    return 'Factuur $number verstuurd';
  }

  @override
  String get invSentNoChat =>
      'Factuur verstuurd. Het chatbericht kon niet worden geplaatst, de werkgever heeft wel een melding gekregen.';

  @override
  String invCardTitle(String number) {
    return 'Factuur $number';
  }

  @override
  String invCardCreditTitle(String number) {
    return 'Creditnota $number';
  }

  @override
  String invCardDue(String date) {
    return 'Te betalen vóór $date';
  }

  @override
  String get invCardView => 'Factuur bekijken';

  @override
  String get invCardViewCredit => 'Creditnota bekijken';

  @override
  String invCardPaidOn(String date) {
    return 'Betaald op $date';
  }

  @override
  String get invClientEmptyTitle => 'Nog geen factuur';

  @override
  String get invClientEmptyBody =>
      'Je freelancer kan hier een factuur sturen als het werk klaar is.';

  @override
  String invFromSeller(String name) {
    return 'Van $name';
  }

  @override
  String get invNotifTitleInvoice => 'Nieuwe factuur';

  @override
  String invNotifBodyInvoice(String name, String number, String amount) {
    return '$name heeft je factuur $number van $amount gestuurd.';
  }

  @override
  String get invNotifTitlePaid => 'Factuur als betaald gemarkeerd';

  @override
  String invNotifBodyPaid(String number) {
    return 'Factuur $number is door de freelancer als betaald gemarkeerd (de betaling gebeurt buiten de app).';
  }

  @override
  String get invNotifTitleNotice => 'Werkgever zegt te hebben betaald';

  @override
  String invNotifBodyNotice(String name, String number) {
    return '$name zegt dat factuur $number is betaald. Controleer je bank en markeer hem als betaald.';
  }

  @override
  String get invNotifTitleCredit => 'Creditnota';

  @override
  String invNotifBodyCredit(String number, String creditNumber, String amount) {
    return 'Factuur $number is geannuleerd. Creditnota $creditNumber van $amount.';
  }

  @override
  String get pdfInvoiceTitle => 'FACTUUR';

  @override
  String get pdfCreditTitle => 'CREDITNOTA';

  @override
  String pdfInvoiceNumber(String value) {
    return 'Factuurnummer: $value';
  }

  @override
  String pdfCreditNumber(String value) {
    return 'Creditnotanummer: $value';
  }

  @override
  String pdfInvoiceDate(String value) {
    return 'Factuurdatum: $value';
  }

  @override
  String pdfPeriod(String value) {
    return 'Leveringsdatum/periode: $value';
  }

  @override
  String pdfDueDate(String value) {
    return 'Vervaldatum: $value';
  }

  @override
  String get pdfBillTo => 'Aan';

  @override
  String get pdfColDescription => 'Omschrijving';

  @override
  String get pdfColQuantity => 'Aantal';

  @override
  String get pdfColPrice => 'Prijs';

  @override
  String get pdfColVat => 'Btw';

  @override
  String get pdfColAmount => 'Bedrag (excl.)';

  @override
  String pdfVatLine(String rate, String net) {
    return 'Btw $rate% over $net';
  }

  @override
  String pdfTaxLine(String label, String rate, String net) {
    return '$label $rate% over $net';
  }

  @override
  String pdfTaxIdLine(String value) {
    return 'Belasting-id: $value';
  }

  @override
  String get pdfPaymentHeading => 'Betaling';

  @override
  String pdfPayInstruction(
      String days, String iban, String name, String number) {
    return 'Betaal binnen $days dagen naar IBAN $iban t.n.v. $name onder vermelding van factuurnummer $number.';
  }

  @override
  String pdfBicLine(String value) {
    return 'BIC: $value';
  }

  @override
  String pdfCreditRegards(String number) {
    return 'Betreft factuur $number';
  }

  @override
  String get pdfMadeWith =>
      'Dit document is opgesteld met HupWorks. HupWorks verwerkt geen betalingen: betaal rechtstreeks aan de freelancer.';

  @override
  String pdfFileInvoice(String number) {
    return 'Factuur-$number.pdf';
  }

  @override
  String pdfFileCredit(String number) {
    return 'Creditnota-$number.pdf';
  }

  @override
  String get pdfTotal => 'Totaal';

  @override
  String pdfReference(String value) {
    return 'Kenmerk: $value';
  }

  @override
  String get invSendUnknown =>
      'We konden niet bevestigen of de factuur is verstuurd. Controleer je facturenlijst voordat je opnieuw probeert.';

  @override
  String get invLocalNewInvoice => 'Je hebt een nieuwe factuur';

  @override
  String get invLocalPaid => 'Een factuur is als betaald gemarkeerd';

  @override
  String get invLocalNotice => 'Een werkgever zegt te hebben betaald';

  @override
  String get invLocalCredit => 'Je hebt een nieuwe creditnota';

  @override
  String get invLocalBody => 'Open HupWorks om te bekijken.';

  @override
  String pdfCreditRegardsDate(String number, String date) {
    return 'Betreft factuur $number van $date';
  }

  @override
  String pdfCreditDate(String value) {
    return 'Datum creditnota: $value';
  }

  @override
  String get pdfPayAmount => 'Bedrag';

  @override
  String get pdfPayIban => 'IBAN';

  @override
  String get pdfPayHolder => 'T.n.v.';

  @override
  String get pdfPayBic => 'BIC';

  @override
  String get pdfPayRef => 'Betalingskenmerk';

  @override
  String get pdfPayDue => 'Vervaldatum';

  @override
  String get pdfMadeWithCredit =>
      'Dit document is opgesteld met HupWorks. HupWorks verwerkt geen betalingen.';

  @override
  String get invOverdueWord => 'Te laat';

  @override
  String get reviewSkip => 'Overslaan';

  @override
  String get reviewPublishedSnack => 'Bedankt! Je review is gepubliceerd.';

  @override
  String get deliveryNoteOptional => 'Opmerking bij de levering (optioneel)';

  @override
  String get deliveryNoteHint => 'Laat leeg om “Werk afgerond.” te sturen';

  @override
  String get deliveryDefaultMessage => 'Werk afgerond.';

  @override
  String chatPreferredContact(String label) {
    return 'Voorkeur voor berichten: $label';
  }

  @override
  String get chatPreferredInWindow => 'Je zit in een voorkeursperiode.';

  @override
  String get chatPreferredOutsideWindow =>
      'Buiten de voorkeurstijden. Je kunt nog steeds berichten sturen.';

  @override
  String get contactBlockedByMe =>
      'Je hebt deze persoon geblokkeerd. Deblokkeer om weer berichten te sturen.';

  @override
  String get unblockSuccess => 'Gebruiker gedeblokkeerd';

  @override
  String unblockConfirmTitle(String name) {
    return '$name deblokkeren?';
  }

  @override
  String get unblockConfirmBody => 'Je blokkade wordt opgeheven.';

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatPhotoOpen => 'Foto openen';

  @override
  String get chatPhotoLoadFailed => 'Deze foto kan niet worden geladen.';

  @override
  String get attendanceShiftDone => 'Je dienst zit erop.';

  @override
  String get attendanceNotClockedIn => 'Je bent nog niet ingeklokt.';

  @override
  String get attendanceAlreadyClockedIn =>
      'Je bent al ingeklokt. Klok eerst uit.';

  @override
  String get guideApplyMessageOptionalDesc =>
      'Vertel waarom je past. Optioneel.';

  @override
  String chatPreviewApplication(String title) {
    return 'Sollicitatie voor \"$title\"';
  }

  @override
  String chatPreviewBid(String title) {
    return 'Nieuw bod voor \"$title\"';
  }

  @override
  String chatPreviewCounter(String title) {
    return 'Tegenbod voor \"$title\"';
  }
}
