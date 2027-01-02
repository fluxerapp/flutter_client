// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class FluxerLocalizationsNl extends FluxerLocalizations {
  FluxerLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get chatJumpToPresent => 'Ga naar meest recente';

  @override
  String get chatViewingOlderMessages => 'Je bekijkt oudere berichten';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Ga naar het eerste ongelezen bericht';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Markeren als gelezen';

  @override
  String get chatNewMessagesBarMarkRead => 'Als gelezen markeren';

  @override
  String chatNewMessagesBarNewMessagesSinceEstimated(
    int unreadCount,
    String compactTime,
  ) {
    final intl.NumberFormat unreadCountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unreadCountString = unreadCountNumberFormat.format(
      unreadCount,
    );

    return '$unreadCountString+ nieuwe berichten sinds $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nieuwe berichten',
      one: '$unreadCount nieuw bericht',
    );
    return '$_temp0 sinds $compactTime';
  }

  @override
  String chatNewMessagesBarNewSinceEstimated(
    int unreadCount,
    String shortTime,
  ) {
    final intl.NumberFormat unreadCountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unreadCountString = unreadCountNumberFormat.format(
      unreadCount,
    );

    return '$unreadCountString+ nieuw sinds $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nieuw',
      one: '$unreadCount nieuw',
    );
    return '$_temp0 sinds $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Er is iets mis met de instantie.\nHet zou zo opgelost moeten zijn!';

  @override
  String instanceUnavailableTitle(String domain) {
    return 'Can\'t reach $domain';
  }

  @override
  String get instanceUnavailableBody =>
      'Fluxer keeps trying to reconnect. In the meantime, you can switch to an account on another instance.';

  @override
  String get instanceMaintenanceTitle => 'Down for maintenance';

  @override
  String instanceMaintenanceBody(String domain) {
    return '$domain is undergoing maintenance. Fluxer reconnects on its own once it\'s back.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return 'Expected back around $time.';
  }

  @override
  String get instanceMaintenanceDetails => 'View maintenance details';

  @override
  String get gatewayReconnectingToast => 'Opnieuw verbinden…';

  @override
  String get gatewayReconnectTryAgain => 'Opnieuw proberen';

  @override
  String get gatewayConnectedToast => 'Verbonden';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Je bent offline. Fluxer maakt opnieuw verbinding zodra je weer online bent.';

  @override
  String get sessionExpiredToast =>
      'Je sessie is verlopen. Meld je opnieuw aan.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Je account wordt op $date verwijderd. Als je je voor die datum aanmeldt, wordt de verwijdering geannuleerd.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Je account staat gepland voor verwijdering. Als je je voor de verwijderingsdatum aanmeldt, wordt de verwijdering geannuleerd.';

  @override
  String get accountDeletionImmediateNotice =>
      'We verwijderen je account nu. Als je account een e-mailadres heeft, sturen we je een e-mail zodra het klaar is.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'We verwijderen je account nu.';

  @override
  String get accountDisabledNotice =>
      'Je account is uitgeschakeld. Meld je opnieuw aan wanneer je het weer wilt gebruiken.';

  @override
  String splashStartupFailed(String error) {
    return 'Kon niet starten: $error';
  }

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get splashConnectionLost => 'Verbinding verbroken';

  @override
  String get splashViewOnStatusPage => 'Bekijk op statuspagina';

  @override
  String get splashConnectionIssuesPrompt => 'Verbindingsproblemen?';

  @override
  String get splashStatusPageLink => 'Statuspagina';

  @override
  String get splashReadIncident => 'Incident lezen';

  @override
  String get splashIncidentHistory => 'Geschiedenis van incidenten';

  @override
  String get nagbarLearnMore => 'Meer informatie';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Onderhoud gepland voor $localizedTime. Verwachte duur: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Er wordt onderhoud uitgevoerd. Verwachte duur: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Onderhoud is voltooid.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hé $displayName, voltooi de registratie van je account om te voorkomen dat je de toegang verliest.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hé $displayName, verifieer je e-mailadres.';
  }

  @override
  String get verificationResendEmail => 'E-mail opnieuw verzenden';

  @override
  String get verificationEmailSent =>
      'Verificatie-e-mail verzonden. Controleer je inbox.';

  @override
  String get verificationEmailRateLimited =>
      'Je hebt te veel verificatie-e-mails aangevraagd. Wacht even en probeer het opnieuw.';

  @override
  String get nagbarOpenSettings => 'Instellingen openen';

  @override
  String get systemPermissionSettingsTitle => 'Schakel toestemming in';

  @override
  String get systemPermissionSettingsOpenSettings => 'Instellingen openen';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName heeft geen toegang tot je microfoon. Je kunt dit inschakelen in de privacyinstellingen van je apparaat.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName heeft geen toegang tot je camera. Je kunt dit inschakelen in de privacyinstellingen van je apparaat.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName heeft geen toegang tot je fotoalbum. Je kunt dit inschakelen in de privacyinstellingen van je apparaat.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName heeft geen toestemming om meldingen te sturen. Je kunt dit inschakelen in je apparaatinstellingen.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Je abonnement kon niet worden verlengd, maar je hebt nog steeds toegang tot de voordelen van $productName tot $graceDate. Neem nu actie, anders verlies je alle voordelen.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Je $productName-abonnement kon niet worden verlengd. Je behoudt je $productName-voordelen tot $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Uw $productName-abonnement is verlopen. Vernieuw nu om uw voordelen te behouden.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Je $productName-abonnement is verlopen.';
  }

  @override
  String get nagbarManageSubscription => 'Abonnement beheren';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Welkom bij $productFullName. Ontdek je $productName-voordelen en beheer je abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Bekijk de functies van $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Je hebt een nieuwe cadeaubon die klaar ligt in je cadeaulijst.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Je hebt $count nieuwe cadeaucodes die wachten in je cadeaulijst.';
  }

  @override
  String get nagbarViewGiftInventory => 'Cadeau-inventaris bekijken';

  @override
  String get nagbarVisionaryMfa =>
      'Schakel tweefactorauthenticatie in om uw Visionary-account te beschermen.';

  @override
  String get nagbarEnableMfa => 'Schakel 2FA in';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Schakel meldingen in, zodat je geen berichten en vermeldingen mist.';

  @override
  String get nagbarEnableNotifications => 'Meldingen inschakelen';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Voer een geldig e-mailadres in.';

  @override
  String get password => 'Wachtwoord';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get logIn => 'Inloggen';

  @override
  String get logInWithPasskey => 'Log in met een wachtleutel';

  @override
  String get signInWithBrowser => 'Sign in with your browser';

  @override
  String get signInWithBrowserPasskeyHint =>
      'To use a passkey on this instance, sign in with your browser.';

  @override
  String get browserSignInFailed =>
      'Couldn\'t sign in with your browser. Try again.';

  @override
  String get signInFinishInBrowser =>
      'Finish signing in in your browser. This window closes when you\'re done.';

  @override
  String get signInBrowserOpenFailed =>
      'Couldn\'t open your browser. Set a default browser and try again.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Door in te loggen ga je akkoord met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>.',
      'terms':
          'Door in te loggen ga je akkoord met de <terms>Servicevoorwaarden</terms>.',
      'other':
          'Door in te loggen ga je akkoord met het <privacy>Privacybeleid</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String get signInOrCreateHeading => 'Sign in or create an account';

  @override
  String get signInCreateAccountHeading => 'Create your account';

  @override
  String get signInPasswordHeading => 'Enter your password';

  @override
  String signInCodeSentTo(String email) {
    return 'Enter the code we sent to $email.';
  }

  @override
  String get signInCodeHint => '6-digit code';

  @override
  String signInCodeResendIn(int seconds) {
    return 'Send a new code in ${seconds}s';
  }

  @override
  String get signInCodeResent => 'We sent a new code.';

  @override
  String get signInUseDifferentEmail => 'Use a different email';

  @override
  String get signInRegistrationClosed =>
      'No account uses this email, and this instance isn\'t taking new accounts right now.';

  @override
  String get signUpProfileHeading => 'Welcome! Let\'s set up your profile';

  @override
  String get signUpProfileDescription =>
      'This is how other people will see you.';

  @override
  String signUpUsernameTagHint(String example) {
    return 'A number is added after your username, like $example. You can change both later.';
  }

  @override
  String get signUpUsernameUniqueHint =>
      'Pick a username nobody else has. You can change it later.';

  @override
  String get signUpUsernameSample => 'name';

  @override
  String signUpCodeNote(String email) {
    return 'You sign in with a code we email to $email. You can set a password later in Settings, under Account.';
  }

  @override
  String get signUpNameNotAllowed => 'Try a different name.';

  @override
  String signUpLegalNotice(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'By creating an account, you agree to the <terms>terms of service</terms>. The <privacy>privacy policy</privacy> explains how we handle your data.',
      'terms':
          'By creating an account, you agree to the <terms>terms of service</terms>.',
      'other':
          'The <privacy>privacy policy</privacy> explains how we handle your data.',
    });
    return '$_temp0';
  }

  @override
  String get signUpBuiltInRulesNotice =>
      'By creating an account, you agree that this instance has no tolerance for objectionable content or abusive users, and that its administrators can remove content and accounts that break these rules.';

  @override
  String get signInWithoutEmail => 'Continue without email';

  @override
  String get signInUseEmailInstead => 'Use email instead';

  @override
  String get signUpNameHeading => 'What should we call you?';

  @override
  String get signUpNameDescription =>
      'You can add an email later to sign in on other devices.';

  @override
  String ageBlockedHeading(String productName) {
    return 'You can\'t use $productName yet';
  }

  @override
  String get ageBlockedDescription =>
      'You need to be a little older to have an account.';

  @override
  String get ageBlockedAccountDeletedDescription =>
      'You need to be a little older to have an account. We\'ve signed you out, and this account and the date you entered will be deleted.';

  @override
  String get ageBlockedSignInExisting => 'Sign in to an existing account';

  @override
  String missingFieldsTooltip(String fields) {
    return 'Fill out the following fields: $fields';
  }

  @override
  String listConjunctionPair(String first, String second) {
    return '$first and $second';
  }

  @override
  String listConjunctionMiddle(String items, String next) {
    return '$items, $next';
  }

  @override
  String listConjunctionLast(String items, String last) {
    return '$items, and $last';
  }

  @override
  String continueWithSso(String provider) {
    return 'Doorgaan met $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Log in via de aanbieder van eenmalige aanmelding van je organisatie.';

  @override
  String get failedToStartSso => 'Kan SSO niet starten';

  @override
  String get ssoCancelled => 'SSO-login is geannuleerd';

  @override
  String preferSso(String provider) {
    return 'Liever inloggen met SSO? Ga verder met $provider.';
  }

  @override
  String get needAccountPrompt => 'Account nodig? ';

  @override
  String get register => 'Registreren';

  @override
  String loginHeading(String productName) {
    return 'Sign in to $productName';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'New to $productName? ';
  }

  @override
  String get loginCreateAccountLink => 'Create an account';

  @override
  String get orDivider => 'OF';

  @override
  String get cancel => 'Annuleren';

  @override
  String get ipAuthCheckEmail => 'Controleer je e-mail';

  @override
  String ipAuthDescription(String email) {
    return 'We hebben een link gestuurd om deze login te autoriseren. Open je inbox voor $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Verbinding verbroken';

  @override
  String get ipAuthConnectionLostDescription =>
      'We hebben de verbinding verloren tijdens het wachten op autorisatie. Probeer het opnieuw.';

  @override
  String get ipAuthLinkExpired => 'Inloglink verlopen';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Deze autorisatielink is verlopen. Meld u opnieuw aan.';

  @override
  String get ipAuthResendEmail => 'E-mail opnieuw verzenden';

  @override
  String get ipAuthResent => 'Opnieuw verzonden';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Terug';

  @override
  String get next => 'Volgende';

  @override
  String get create => 'Maken';

  @override
  String get mfaTitle => 'Tweefactorauthenticatie';

  @override
  String get mfaChooseMethod => 'Kies een verificatiemethode';

  @override
  String get mfaMethodTotp => 'Authenticatie-app';

  @override
  String get mfaMethodWebauthn => 'Beveiligingssleutel / passkey';

  @override
  String get mfaTotpDescription =>
      'Voer de 6-cijferige code in van je authenticatie-app of een van je back-upcodes.';

  @override
  String get mfaCodeLabel => 'Code';

  @override
  String get mfaTryAnotherMethod => 'Probeer een andere methode';

  @override
  String get mfaPasskeyUnavailable =>
      'Passkeys van deze instantie werken niet in deze app en je account heeft geen andere verificatiemethode. Meld je in plaats daarvan aan op het web.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Beveiligingssleutel/passkey gebruiken';

  @override
  String get mfaUseBackupCode => 'Back-upcode gebruiken';

  @override
  String get mfaUseAuthenticatorCode => 'Code uit authenticatie-app gebruiken';

  @override
  String get accountSelectorTitle => 'Kies een account';

  @override
  String get accountSelectorDescription =>
      'Selecteer een account om door te gaan, of voeg een ander account toe.';

  @override
  String get accountAdd => 'Account toevoegen';

  @override
  String get accountRemoveDescription =>
      'Hiermee wordt de opgeslagen sessie voor dit account verwijderd.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Afmelden bij $identifier?';
  }

  @override
  String get accountExpired => 'Verlopen';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Je sessie voor $name is verlopen. Log opnieuw in.';
  }

  @override
  String get accountManageTitle => 'Accounts beheren';

  @override
  String get accountSwitchFailed =>
      'Kon niet van account wisselen. Probeer het opnieuw.';

  @override
  String get profileTabMenuSwitchAccounts => 'Van account wisselen';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Status instellen';

  @override
  String get statusOnlineStatusSection => 'Onlinestatus';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inactief';

  @override
  String get statusDnd => 'Niet storen';

  @override
  String get statusInvisible => 'Onzichtbaar';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Tot ik het wijzig';

  @override
  String get statusDontClear => 'Niet wissen';

  @override
  String get statusFor10Seconds => 'Voor 10 seconden';

  @override
  String get statusClearAfter10Seconds => '10 seconden';

  @override
  String get statusClearAfter15Minutes => '15 minuten';

  @override
  String get statusClearAfter30Minutes => '30 minuten';

  @override
  String get statusClearAfter1Hour => '1 uur';

  @override
  String get statusClearAfter3Hours => '3 uur';

  @override
  String get statusClearAfter4Hours => '4 uur';

  @override
  String get statusClearAfter8Hours => '8 uur';

  @override
  String get statusClearAfter24Hours => '24 uur';

  @override
  String get statusClearAfter3Days => '3 dagen';

  @override
  String get statusDndDescription =>
      'Je ontvangt geen meldingen op je computer';

  @override
  String get statusInvisibleDescription => 'Je verschijnt als offline';

  @override
  String get customStatusSetTitle => 'Aangepaste status instellen';

  @override
  String get customStatusCurrentHint => 'Aangepaste status';

  @override
  String get customStatusClear => 'Aangepaste status wissen';

  @override
  String get customStatusPlaceholder => 'Wat is er aan de hand?';

  @override
  String get customStatusChooseEmoji => 'Kies een emoji';

  @override
  String get customStatusClearAfter => 'Wissen na';

  @override
  String get customStatusSave => 'Opslaan';

  @override
  String get accountActive => 'Actief account';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get suspendedTemporaryTitle => 'Account tijdelijk geschorst';

  @override
  String get suspendedBannedTitle => 'Account verbannen';

  @override
  String get suspendedClosedTitle => 'Account gesloten';

  @override
  String get suspendedWhatHappened => 'Wat er is gebeurd';

  @override
  String get suspendedWhy => 'Waarom';

  @override
  String get suspendedHowWeDecided => 'Zo hebben we besloten';

  @override
  String get suspendedHowToAppeal => 'Zo maak je bezwaar';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Opmerking van ons team: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Beslissings-ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regel: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Denk je dat we een fout hebben gemaakt? Stuur een e-mail naar $email en vermeld je gebruikersnaam.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Denk je dat we een fout hebben gemaakt? Stuur uiterlijk $deadline een e-mail naar $email. Vermeld de beslissings-ID en je gebruikersnaam. Bezwaar maken is gratis en elk bezwaar wordt door een mens beoordeeld.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Denk je dat we een fout hebben gemaakt? Stuur uiterlijk $deadline een e-mail naar $email. Mail indien mogelijk vanaf het e-mailadres van je account en vermeld de beslissings-ID. Bezwaar maken is gratis en elk bezwaar wordt door een mens beoordeeld.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Wil je dat we je account en gegevens verwijderen? Stuur dan een e-mail naar $email vanaf het adres van je account.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Wil je dat we je account en gegevens verwijderen? Stuur dan een e-mail naar $email en vermeld je gebruikersnaam.';
  }

  @override
  String get suspendedBackToLogin => 'Terug naar login';

  @override
  String get forgotPasswordTitle => 'Wachtwoord vergeten?';

  @override
  String get forgotPasswordDescription =>
      'Voer je e-mailadres in en we sturen je een link om je wachtwoord opnieuw in te stellen.';

  @override
  String get forgotPasswordSubmit => 'Herstelkoppeling verzenden';

  @override
  String get forgotPasswordSentTitle => 'Controleer je e-mail';

  @override
  String get forgotPasswordSentDescription =>
      'We hebben instructies voor het opnieuw instellen van je wachtwoord naar je e-mailadres gestuurd. Controleer je inbox en volg de link om je wachtwoord opnieuw in te stellen.';

  @override
  String get forgotPasswordBackToLogin => 'Terug naar login';

  @override
  String get resetPasswordTitle => 'Nieuw wachtwoord instellen';

  @override
  String get resetPasswordDescription =>
      'Voer hieronder je nieuwe wachtwoord in om het resetproces te voltooien.';

  @override
  String get resetPasswordNewPassword => 'Nieuw wachtwoord';

  @override
  String get resetPasswordConfirm => 'Bevestig nieuw wachtwoord';

  @override
  String get resetPasswordSubmit => 'Wachtwoord opnieuw instellen';

  @override
  String get resetPasswordMismatch => 'Wachtwoorden komen niet overeen.';

  @override
  String get recoverAccountTitle => 'Herstel je account';

  @override
  String get recoverAccountDescription =>
      'Voer uw gebruikersnaam en de herstelsleutel uit uw herstelkit in, kies dan een nieuw wachtwoord.';

  @override
  String get recoverAccountNoKit =>
      'Geen herstelkit? Vraag een beheerder van dit exemplaar om een link om je wachtwoord opnieuw in te stellen.';

  @override
  String get recoveryKitTitle => 'Je herstelkit';

  @override
  String get recoveryKitCreatedDescription =>
      'Als je je wachtwoord vergeet, is deze kit de enige manier om weer toegang te krijgen tot je account. Bewaar hem ergens veilig, zoals in een wachtwoordmanager of een afgedrukte kopie.';

  @override
  String get recoveryKitReplacedDescription =>
      'Je oude herstelkit werkt niet meer. Bewaar deze nieuwe ergens veilig.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Je wachtwoord is gereset. Je oude herstelkit werkt niet meer. Bewaar deze nieuwe ergens veilig.';

  @override
  String get recoveryKitWarning =>
      'Iedereen met deze sleutel kan je wachtwoord opnieuw instellen. Deel deze nooit.';

  @override
  String get recoveryKitKeyLabel => 'Herstelcode';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName herstelkit';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Bewaar deze pagina ergens veilig. Als je je wachtwoord vergeet, kun je het gebruiken om weer toegang te krijgen tot je account. Iedereen met deze herstelsleutel kan je wachtwoord opnieuw instellen, dus deel hem nooit.';

  @override
  String get recoveryKitInstanceLabel => 'Instantie';

  @override
  String get recoveryKitCreatedAtLabel => 'Aangemaakt';

  @override
  String get recoveryKitQrCaption =>
      'Scan om de herstelpagina te openen met uw gegevens ingevuld.';

  @override
  String get recoveryKitStepsTitle => 'Hoe u uw account herstelt';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Ga naar $recoverUrl of scan de QR-code.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Voer je gebruikersnaam en deze herstelsleutel in.';

  @override
  String get recoveryKitStepPassword =>
      'Kies een nieuw wachtwoord. Je krijgt een nieuwe herstelkit en deze werkt dan niet meer.';

  @override
  String get recoveryKitBackupCodesTitle => 'Back-upcodes voor twee stappen';

  @override
  String get recoveryKitBackupCodesNote =>
      'Elke code werkt één keer in plaats van je authenticatie-app.';

  @override
  String get recoveryKitBackupCodesFailed => 'Kon uw back-upcodes niet laden.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Mijn back-upcodes voor tweestapsverificatie opnemen in de opgeslagen afbeelding';

  @override
  String get recoveryKitCopy => 'Kopiëren';

  @override
  String get recoveryKitCopied => 'Herstelsleutel gekopieerd';

  @override
  String get recoveryKitSaveImage => 'Afbeelding opslaan';

  @override
  String get recoveryKitSaved => 'Herstelkit opgeslagen';

  @override
  String get recoveryKitSavedToPhotos => 'Herstelkit opgeslagen in Foto\'s';

  @override
  String get recoveryKitSaveFailed =>
      'Kan de herstelkit niet opslaan. Probeer het opnieuw of kopieer de sleutel.';

  @override
  String get recoveryKitAcknowledge =>
      'Ik heb mijn herstelkit ergens veilig opgeslagen';

  @override
  String get recoveryKitCreateFailed =>
      'Kon uw herstelkit niet aanmaken. U kunt er later een aanmaken in uw accountinstellingen.';

  @override
  String get recoveryKitSectionTitle => 'Herstelkit';

  @override
  String get recoveryKitSectionDescription =>
      'Hiermee kun je je wachtwoord opnieuw instellen als je het vergeet.';

  @override
  String get recoveryKitNone => 'Je hebt nog geen herstelkit';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Gemaakt $time';
  }

  @override
  String get recoveryKitCreate => 'Maak herstelkit';

  @override
  String get recoveryKitCreateNew => 'Maak een nieuwe kit';

  @override
  String get recoveryKitReplaceTitle => 'Nieuwe herstelkit aanmaken?';

  @override
  String get recoveryKitReplaceDescription =>
      'Je huidige kit werkt niet meer zodra de nieuwe is aangemaakt.';

  @override
  String get recoveryKitReminderTitle => 'Bewaar een herstelkit';

  @override
  String get recoveryKitReminderBody =>
      'Uw account heeft geen e-mailadres. Als u uw wachtwoord vergeet, is een herstelkit de enige manier om weer toegang te krijgen. Het duurt maar een minuut.';

  @override
  String get registerUsernameSignInHint =>
      'Je meldt je aan met deze gebruikersnaam. Kies er een die je onthoudt.';

  @override
  String get registerUsernameTaken => 'Deze gebruikersnaam is al in gebruik';

  @override
  String get registerUsernameAvailable => 'Deze gebruikersnaam is beschikbaar';

  @override
  String get claimAccountUsernameDescription =>
      'Claim je account door een gebruikersnaam en wachtwoord te kiezen. Je meldt je hiermee aan, dus kies er een die je kunt onthouden.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Je account is nog niet geclaimd. Zonder gebruikersnaam en wachtwoord kun je niet inloggen vanaf andere apparaten en kun je de toegang tot je account verliezen. Claim je account nu om het te beveiligen.';

  @override
  String get registerTitle => 'Account aanmaken';

  @override
  String get registerDisplayName => 'Weergavenaam (optioneel)';

  @override
  String get registerDisplayNameHint => 'Hoe moeten mensen je noemen?';

  @override
  String get registerUsername => 'Gebruikersnaam (optioneel)';

  @override
  String get registerUsernameHint =>
      'Laat leeg voor een willekeurige gebruikersnaam';

  @override
  String get registerUsernameTagHint =>
      'Er wordt automatisch een 4-cijferige tag toegevoegd om uniciteit te garanderen';

  @override
  String get registerDateOfBirth => 'Geboortedatum';

  @override
  String get registerDateOfBirthDone => 'Klaar';

  @override
  String get registerDateOfBirthNotSet => 'Niet ingesteld';

  @override
  String get registerMonth => 'Maand';

  @override
  String get registerDay => 'Dag';

  @override
  String get registerYear => 'Jaar';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ik ga akkoord met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>',
      'terms': 'Ik ga akkoord met de <terms>Servicevoorwaarden</terms>',
      'other': 'Ik ga akkoord met het <privacy>Privacybeleid</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Ik ga ermee akkoord dat deze instantie geen enkele tolerantie heeft voor aanstootgevende inhoud of gebruikers die zich misdragen, en dat de beheerders inhoud en accounts kunnen verwijderen die deze regels overtreden.';

  @override
  String get registerConfirmPassword => 'Wachtwoord bevestigen';

  @override
  String get registerSubmit => 'Account aanmaken';

  @override
  String get registerHaveAccount => 'Heb je al een account? ';

  @override
  String get registerPendingApproval =>
      'Je accountaanvraag wacht op goedkeuring. Je kunt inloggen nadat een beheerder deze heeft goedgekeurd.';

  @override
  String get registerClosed =>
      'Registratie is momenteel gesloten. Gebruik een registratielink van een beheerder om een account aan te maken.';

  @override
  String get passkeyNoCredentials =>
      'Geen toegangssleutels gevonden voor deze app. Log in in plaats daarvan met e-mail en wachtwoord.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Dit apparaat heeft geen passkey voor dit account. Gebruik het apparaat of de wachtwoordmanager waarin je hem hebt opgeslagen.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys worden niet ondersteund op dit apparaat.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys zijn niet geconfigureerd voor deze app. Log in met e-mail en wachtwoord in plaats daarvan.';

  @override
  String get passkeyTimeout =>
      'Authenticatie met de passkey is verlopen. Probeer het opnieuw.';

  @override
  String get passkeyFailed =>
      'Authenticatie met de passkey is mislukt. Probeer het opnieuw.';

  @override
  String get errorUnableToCreateAccount =>
      'Kon account niet aanmaken. Probeer het opnieuw.';

  @override
  String get errorUnableToSignIn =>
      'Kan nu niet aanmelden. Probeer het opnieuw.';

  @override
  String get errorServiceUnavailable =>
      'Dit exemplaar is tijdelijk niet beschikbaar. Probeer het over een moment opnieuw.';

  @override
  String get errorInvalidEmailOrPassword => 'Ongeldige e-mail of wachtwoord.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Ongeldige gebruikersnaam of wachtwoord.';

  @override
  String get errorUnableToSendResetLink =>
      'Kon het reset-e-mailadres niet verzenden. Probeer het opnieuw.';

  @override
  String get errorUnableToResetPassword =>
      'Kan wachtwoord niet opnieuw instellen. Probeer het opnieuw.';

  @override
  String get embedInviteJoin => 'Word lid van community';

  @override
  String get embedInviteGoTo => 'Ga naar community';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount leden',
      one: '$formattedCount lid',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Onbekende uitnodiging';

  @override
  String get embedInviteUnknownSubtitle =>
      'Probeer een nieuwe uitnodiging aan te vragen.';

  @override
  String get embedInviteUnavailable => 'Uitnodiging niet beschikbaar';

  @override
  String get embedInviteJoinGroup => 'Word lid van groep';

  @override
  String get embedInviteAlreadyJoined => 'Al lid';

  @override
  String get embedInviteDisabled => 'Uitnodigingen uitgeschakeld';

  @override
  String get embedInvitePaused =>
      'Uitnodigingen zijn gepauzeerd voor deze community.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName heeft een mogelijke raid gedetecteerd, dus nieuwe gebruikers kunnen nu niet deelnemen.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Deze community heeft uitnodigingen gepauzeerd. Je kunt het later opnieuw proberen.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName heeft een mogelijke raid gedetecteerd in deze community. Uitnodigingen zijn gepauzeerd, dus nieuwe gebruikers kunnen nu niet deelnemen.';
  }

  @override
  String get inviteAcceptTitle => 'Je bent uitgenodigd om deel te nemen';

  @override
  String get inviteAcceptJoinButton => 'Word lid van community';

  @override
  String get inviteAcceptGoToButton => 'Ga naar community';

  @override
  String get inviteAcceptInvitesPaused => 'Uitnodigingen gepauzeerd';

  @override
  String get inviteAcceptNotFoundTitle => 'Uitnodiging ongeldig';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Deze uitnodiging is mogelijk verlopen of ongeldig.';

  @override
  String get invalidDeepLinkTitle => 'Link kon niet worden geopend';

  @override
  String get invalidDeepLinkDescription =>
      'Deze link is mogelijk ongeldig, alleen beschikbaar op het web, of je hebt er geen toegang toe. Controleer de link en probeer het opnieuw.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ga naar startpagina';

  @override
  String get inviteAcceptJoinGroupButton => 'Word lid van groep';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Je bent uitgenodigd voor een groeps-DM door $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'iemand';

  @override
  String get mentionUnknownChannel => 'onbekend-kanaal';

  @override
  String get channelAccessDeniedTitle => 'Toegang tot kanaal geweigerd';

  @override
  String get channelAccessDeniedDescription =>
      'Je hebt geen toegang tot het kanaal waar dit bericht is verzonden.';

  @override
  String get messageJumpLinkNoAccess => 'Geen toegang';

  @override
  String get okay => 'Oké';

  @override
  String get embedThemeTitle => 'Gedeeld thema';

  @override
  String get embedThemeWebOnly =>
      'Je kunt thema\'s alleen op het web of de desktop importeren.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionair (lifetime $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen $productName',
      one: '1 dag $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken $productName',
      one: '1 week $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden $productName',
      one: '1 maand $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar $productName',
      one: '1 jaar $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Van $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Klik om je cadeau in te wisselen!';

  @override
  String get embedGiftAlreadyRedeemed => 'Al ingewisseld';

  @override
  String get embedGiftClaimAccountHelp =>
      'Voltooi de registratie van je account om dit cadeau in te wisselen.';

  @override
  String get embedGiftClaim => 'Cadeau inwisselen';

  @override
  String get embedGiftClaimAccount => 'Registratie voltooien om in te wisselen';

  @override
  String get embedGiftUnknownTitle => 'Onbekend cadeau';

  @override
  String get embedGiftUnknownSubtitle =>
      'Deze cadeaucode is ongeldig of al ingewisseld.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Claim je cadeau om je $productName-abonnement te activeren!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Dit cadeau is al ingewisseld.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Dit cadeau kan niet worden ingewisseld in de iOS-app. Je kunt het inwisselen in de desktop-app.';

  @override
  String get giftAcceptMaybeLater => 'Misschien later';

  @override
  String get giftRedeemedToast => 'Cadeau ingewisseld!';

  @override
  String get giftRedeemInvalidTitle => 'Ongeldige cadeaucode';

  @override
  String get giftRedeemInvalidMessage =>
      'Deze code is ongeldig of al gebruikt.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Cadeau al ingewisseld';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Deze code is al ingewisseld.';

  @override
  String get giftRedeemNotFoundTitle => 'Cadeau niet gevonden';

  @override
  String get giftRedeemNotFoundMessage => 'Deze code bestaat niet.';

  @override
  String get giftRedeemFailedTitle => 'Inwisselen van cadeau mislukt';

  @override
  String get giftRedeemFailedMessage =>
      'Dit cadeau kon niet worden ingewisseld. Probeer het opnieuw.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Dit cadeau kan niet worden ingewisseld';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary-accounts kunnen geen Plutonium-cadeaus inwisselen. Kopieer de link om deze in plaats daarvan met een vriend te delen.';

  @override
  String get giftCopyLink => 'Cadeaulink kopiëren';

  @override
  String get privacySettings => 'Privacyinstellingen';

  @override
  String get privacyDirectMessages => 'Directe berichten';

  @override
  String get privacyDirectMessagesDescription =>
      'Directe berichten van andere leden in deze community toestaan';

  @override
  String get privacyBotDirectMessages => 'Directe berichten van bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Sta bots uit deze community toe om je directe berichten te sturen';

  @override
  String get privacyMutualDmsDisabled =>
      'De communitybeheerders hebben het ontvangen van directe berichten uitsluitend van wederzijdse leden in deze community uitgeschakeld.';

  @override
  String get communityDebug => 'Community debuggen';

  @override
  String get copiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get notificationSettings => 'Meldingsinstellingen';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName dempen';
  }

  @override
  String get notificationMuteDescription =>
      'Door een community te dempen, voorkom je dat er ongelezen-indicatoren en meldingen verschijnen, tenzij je wordt vermeld';

  @override
  String get notificationCommunitySettings => 'Meldingsinstellingen community';

  @override
  String get notificationAllMessages => 'Alle berichten';

  @override
  String get notificationOnlyMentions => 'Alleen @vermeldingen';

  @override
  String get notificationNothing => 'Niets';

  @override
  String get notificationSuppressEveryone => 'Onderdruk @everyone en @here';

  @override
  String get notificationSuppressRoles => 'Alle rolvermeldingen onderdrukken';

  @override
  String get notificationMobilePush => 'Mobiele pushmeldingen';

  @override
  String get notificationOverrides => 'Afwijkende meldingsinstellingen';

  @override
  String get notificationSelectChannel => 'Kies een kanaal of categorie';

  @override
  String get notificationOnlyAtMentions => 'Alleen @vermeldingen';

  @override
  String get notificationMuteChannel => 'Kanaal dempen';

  @override
  String get notificationUnmuteChannel => 'Dempen van kanaal opheffen';

  @override
  String get notificationUseCategoryDefault =>
      'Standaardinstelling categorie gebruiken';

  @override
  String get notificationUseCommunityDefault =>
      'Gebruik standaard van community';

  @override
  String get notificationNoCategory => 'Geen categorie';

  @override
  String get dmMarkAsRead => 'Markeren als gelezen';

  @override
  String get dmMuteConversation => 'DM dempen';

  @override
  String get dmUnmuteConversation => 'Dempen van DM opheffen';

  @override
  String get dmPinDm => 'DM vastzetten';

  @override
  String get dmUnpinDm => 'DM losmaken';

  @override
  String get dmAlwaysShowInSidebar => 'Altijd weergeven in zijbalk';

  @override
  String get dmRemoveFromAlwaysShown => 'Verwijderen uit Altijd weergeven';

  @override
  String get dmCloseDm => 'DM sluiten';

  @override
  String get dmCloseDmConfirmTitle => 'DM sluiten';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Weet je zeker dat je je DM met $username wilt sluiten? Je kunt deze altijd later weer openen.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Je berichten in dit gesprek verwijderen?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Hiermee worden alle berichten die je ooit in dit gesprek hebt verzonden permanent verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get dmCopyChannelId => 'Kanaal-ID kopiëren';

  @override
  String get dmChannelIdCopied => 'Kanaal-ID gekopieerd';

  @override
  String get dmCopyUserId => 'Gebruikers-ID kopiëren';

  @override
  String get dmUserIdCopied => 'Gebruikers-ID gekopieerd';

  @override
  String get dmViewProfile => 'Profiel bekijken';

  @override
  String get dmVoiceCall => 'Start spraakoproep';

  @override
  String get incomingVoiceCallTitle => 'Inkomende spraakoproep';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Accepteren';

  @override
  String get incomingVoiceCallDecline => 'Weigeren';

  @override
  String get incomingVoiceCallLabel => 'Inkomende oproep';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Negeren';

  @override
  String get directVoiceCallNotEligible =>
      'Dit gesprek kan nu niet gestart worden. Probeer het zo meteen opnieuw.';

  @override
  String get voiceJoinCallFailed =>
      'Kon geen verbinding maken met dit gesprek. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Kon deze oproep niet joinen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Kon de server niet informeren over dit gesprek. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get dmAddNote => 'Notitie toevoegen';

  @override
  String get dmEditGroup => 'Groep bewerken';

  @override
  String get dmInviteToCommunity => 'Uitnodigen voor community';

  @override
  String get dmBlock => 'Blokkeren';

  @override
  String get dmLeaveGroup => 'Groep verlaten';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Uitnodiging voor $communityName verzonden';
  }

  @override
  String get dmInviteSendFailed =>
      'Kon uitnodiging niet versturen. Probeer opnieuw.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '$count lid',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Voor 15 minuten';

  @override
  String get dmMuteFor30Min => 'Voor 30 minuten';

  @override
  String get dmMuteFor1Hour => 'Voor 1 uur';

  @override
  String get dmMuteFor3Hours => 'Voor 3 uur';

  @override
  String get dmMuteFor4Hours => 'Voor 4 uur';

  @override
  String get dmMuteFor8Hours => 'Voor 8 uur';

  @override
  String get dmMuteFor24Hours => 'Voor 24 uur';

  @override
  String get dmMuteFor3Days => 'Voor 3 dagen';

  @override
  String get dmMuteForever => 'Tot ik het weer aanzet';

  @override
  String get dmPinGroupDm => 'Groeps-DM vastzetten';

  @override
  String get dmUnpinGroupDm => 'Groeps-DM losmaken';

  @override
  String get dmUnnamedGroup => 'Naamloze groep';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Groep van $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Bijnaam van vriend wijzigen';

  @override
  String get dmRemoveFriend => 'Vriend verwijderen';

  @override
  String get dmAddFriend => 'Vriend toevoegen';

  @override
  String get dmAcceptFriendRequest => 'Vriendschapsverzoek accepteren';

  @override
  String get dmIgnoreFriendRequest => 'Vriendschapsverzoek negeren';

  @override
  String get dmFriendRequestSent => 'Vriendschapsverzoek verzonden';

  @override
  String get dmUnblock => 'Deblokkeren';

  @override
  String get dmDebugUser => 'Gebruiker debuggen';

  @override
  String get dmDebugChannel => 'Kanaal debuggen';

  @override
  String get dmDebugCategory => 'Debug categorie';

  @override
  String get dmPinned => 'Vastgezet DM-gesprek';

  @override
  String get dmUnpinned => 'DM losgemaakt';

  @override
  String get dmMuted => 'Gedempte DM';

  @override
  String get dmUnmuted => 'DM gedempt';

  @override
  String get dmRemoveFriendConfirmTitle => 'Vriend verwijderen';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Weet je zeker dat je $username als vriend wilt verwijderen?';
  }

  @override
  String get dmBlockConfirmTitle => 'Gebruiker blokkeren';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt blokkeren? Diegene kan je geen berichten meer sturen of vriendschapsverzoeken doen.';
  }

  @override
  String get dmFriendRequestSentToast => 'Vriendschapsverzoek verzonden';

  @override
  String get dmAddFriends => 'Vrienden toevoegen';

  @override
  String get addFriendSheetTitle => 'Vriend toevoegen';

  @override
  String get addFriendUsernameLabel => 'Gebruikersnaam van vriend';

  @override
  String get addFriendSendRequest => 'Verzoek verzenden';

  @override
  String get addFriendNoUserFound =>
      'Geen gebruiker gevonden met die gebruikersnaam.';

  @override
  String get addFriendInvalidUsername =>
      'Voer een geldige gebruikersnaam in (Gebruikersnaam#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Vriendschapsverzoek verzonden';

  @override
  String get addFriendClaimTitle => 'Voltooi de registratie van je account';

  @override
  String get addFriendClaimDescription =>
      'Voltooi de registratie van je account om vriendschapsverzoeken te versturen.';

  @override
  String get addFriendVerifyTitle => 'Verifieer je e-mailadres';

  @override
  String get addFriendVerifyDescription =>
      'Je moet je e-mailadres verifiëren voordat je vriendschapsverzoeken kunt versturen.';

  @override
  String get addFriendVerifyEmail => 'E-mailadres verifiëren';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Binnenkomende vriendschapsverzoeken ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Uitgaande vriendschapsverzoeken ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Inkomend vriendschapsverzoek';

  @override
  String get addFriendOutgoingStatus => 'Vriendschapsverzoek verzonden';

  @override
  String get addFriendViewProfile => 'Profiel bekijken';

  @override
  String get addFriendAccept => 'Accepteren';

  @override
  String get addFriendIgnore => 'Negeren';

  @override
  String get addFriendAcceptTitle => 'Vriendschapsverzoek accepteren';

  @override
  String get addFriendIgnoreTitle => 'Vriendschapsverzoek negeren';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Vriendschapsverzoek van $userName accepteren?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Vriendschapsverzoek van $displayName negeren?';
  }

  @override
  String get addFriendCancelRequest => 'Verzoek annuleren';

  @override
  String get addFriendCancelRequestFailed =>
      'Vriendschapsverzoek kon niet worden geannuleerd. Probeer het opnieuw.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Deze gebruiker accepteert momenteel geen vriendschapsverzoeken.';

  @override
  String get addFriendUnblockFirst =>
      'Deblokkeer diegene eerst om een vriendschapsverzoek te sturen.';

  @override
  String get addFriendCannotSendToSelf =>
      'Je kunt jezelf geen vriendschapsverzoek sturen.';

  @override
  String get addFriendAlreadyFriends =>
      'Je bent al vrienden met deze gebruiker.';

  @override
  String get addFriendClaimToSend =>
      'Voltooi je registratie om vriendschapsverzoeken te versturen.';

  @override
  String get addFriendVerifyToSend =>
      'Verifieer je e-mailadres voordat je vriendschapsverzoeken verstuurt.';

  @override
  String get addFriendFriendsListFull =>
      'Je vriendenlijst is vol, of die van de ander. Verwijder iemand en probeer het opnieuw.';

  @override
  String get addFriendSendFailedTitle =>
      'Vriendschapsverzoek kon niet worden verzonden';

  @override
  String get addFriendSendFailedMessage =>
      'Vriendschapsverzoek kon niet worden verzonden. Probeer het opnieuw.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Systeem';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Vind de emoji van je dromen';

  @override
  String get emojiSearchEmpty =>
      'Geen emoji\'s komen overeen met je zoekopdracht';

  @override
  String get emojiAutocompleteDefaultLabel => 'Standaardemoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Dit is een standaardemoji op $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Deze emoji komt uit deze community. Je kunt hem overal gebruiken.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Dit is een aangepaste emoji uit een community.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Dit is een aangepaste emoji uit een community. Vraag de auteur om een uitnodiging om deze emoji te gebruiken.';

  @override
  String get emojiInfoFromHeader => 'Deze emoji is van';

  @override
  String get emojiInfoDiscoverableCommunity => 'Staat in Ontdekken';

  @override
  String get emojiInfoPrivateCommunity => 'Privécommunity';

  @override
  String get emojiInfoVerifiedCommunity => 'Geverifieerde community';

  @override
  String get emojiFrequentlyUsed => 'Veelgebruikt';

  @override
  String get emojiTabGifs => 'GIF\'s';

  @override
  String get emojiTabStickers => 'Stickers';

  @override
  String get emojiTabEmojis => 'Emoji\'s';

  @override
  String get gifPickerSearch => 'Zoek GIF\'s';

  @override
  String get gifPickerSearchKlipy => 'Zoek Klipy';

  @override
  String get gifPickerSearchTenor => 'Zoek op Tenor';

  @override
  String get gifPickerFavorites => 'Favorieten';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Nog geen favoriete GIF\'s';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Trending GIF\'s';

  @override
  String get gifPickerNoResultsTitle => 'Geen zoekresultaten';

  @override
  String get gifPickerNoResultsDescription => 'Probeer een andere zoekterm';

  @override
  String get gifPickerLoadFailedTitle => 'GIF\'s konden niet worden geladen';

  @override
  String get gifPickerLoadFailedBody =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get emojiCategoryPeople => 'Mensen';

  @override
  String get emojiCategoryNature => 'Natuur';

  @override
  String get emojiCategoryFood => 'Eten en drinken';

  @override
  String get emojiCategoryActivity => 'Activiteiten';

  @override
  String get emojiCategoryTravel => 'Reizen en plaatsen';

  @override
  String get emojiCategoryObjects => 'Objecten';

  @override
  String get emojiCategorySymbols => 'Symbolen';

  @override
  String get emojiCategoryFlags => 'Vlaggen';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Ontgrendel $emojiCount uit $communityCount met Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Niet meer tonen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aangepaste emoji\'s',
      one: '1 aangepaste emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communities',
      one: '1 community',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Vind de perfecte sticker';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Geen stickers beschikbaar';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Word lid van een community met stickers om ze hier te gebruiken.';

  @override
  String get stickerPickerEmptyHereTitle => 'Geen stickers beschikbaar';

  @override
  String get stickerPickerEmptyHereBody =>
      'Er zijn geen stickers beschikbaar in dit gesprek.';

  @override
  String get stickerPickerNoResultsTitle => 'Geen stickers gevonden';

  @override
  String get stickerPickerNoResultsBody => 'Probeer een andere zoekterm.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Ontgrendel $stickerCount uit $communityCount met Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers',
      one: '1 sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Waarschuwing externe link';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Je staat op het punt om $productName te verlaten';
  }

  @override
  String get externalLinkWarningDescription =>
      'Externe links kunnen gevaarlijk zijn. Wees voorzichtig.';

  @override
  String get externalLinkWarningDestinationUrl => 'Bestemmings-URL:';

  @override
  String get externalLinksSectionTitle => 'Externe links';

  @override
  String get externalLinksSectionDescription =>
      'Configureer hoe waarschuwingen voor externe links worden afgehandeld.';

  @override
  String get externalLinkWarningTrustPrefix => 'Vertrouw altijd ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — sla deze waarschuwing de volgende keer over';

  @override
  String get externalLinkVisitSite => 'Site bezoeken';

  @override
  String get externalLinkTrustAllLabel => 'Alle externe links vertrouwen';

  @override
  String get externalLinkStripTrackingLabel =>
      'Trackingparameters uit URL\'s verwijderen';

  @override
  String get externalLinkStripTrackingDescription =>
      'Verwijder automatisch trackingparameters (zoals utm_source, fbclid, gclid) uit URL\'s in berichten die je verzendt. De link wordt opgeschoond voordat deze iemand anders bereikt.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Alle externe links vertrouwen?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Hiermee worden alle externe links vertrouwd en wordt de waarschuwing voor elk domein overgeslagen. Je bestaande vertrouwde domeinen worden vervangen. Dit is minder veilig.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Alles vertrouwen';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Alle links niet meer vertrouwen?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Waarschuwingen voor externe links worden opnieuw weergegeven. Je moet vertrouwde domeinen afzonderlijk toevoegen.';

  @override
  String get externalLinkStopTrustingAllAction =>
      '\"Alles vertrouwen\" uitschakelen';

  @override
  String get externalLinkTrustedAllDescription =>
      'Alle externe links worden vertrouwd. Er worden geen waarschuwingen getoond.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Je hebt $count vertrouwde domein(en). Voeg meer toe door het vakje aan te vinken wanneer je externe links bezoekt.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Wanneer ingeschakeld, worden er geen waarschuwingen voor externe links getoond. Dit is minder veilig.';

  @override
  String get imageFileTooLarge =>
      'Bestand te groot. Kies een bestand van minder dan 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Geanimeerde avatars vereisen Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Geanimeerde banners vereisen Plutonium';

  @override
  String get animatedAvifNotSupported => 'Geanimeerde AVIF niet ondersteund';

  @override
  String get animatedAvifNotSupportedBody =>
      'Het bijsnijden en roteren van geanimeerde AVIF-bestanden wordt nog niet ondersteund. Als je doorgaat, wordt het bestand in de originele vorm geüpload.';

  @override
  String get uploadAsIs => 'Uploaden zoals het is';

  @override
  String get croppingAnimatedNotSupported =>
      'Het bijsnijden van geanimeerde afbeeldingen wordt nog niet ondersteund. De originele upload wordt gebruikt.';

  @override
  String get cropAvatar => 'Avatar bijsnijden';

  @override
  String get cropBanner => 'Banner bijsnijden';

  @override
  String get skip => 'Overslaan';

  @override
  String get crop => 'Bijsnijden';

  @override
  String get cropTouchHint => 'Knijp om te zoomen, sleep om te verplaatsen';

  @override
  String get cropMouseHint =>
      'Sleep de hoeken om te vergroten of te verkleinen, sleep binnen het kader om te verplaatsen';

  @override
  String get changeYourFluxerTag => 'Gebruikersnaam wijzigen';

  @override
  String get fluxerTagDescriptionBase =>
      'Gebruikersnamen mogen alleen letters (a-z, A-Z), cijfers (0-9) en underscores bevatten. Gebruikersnamen zijn niet hoofdlettergevoelig.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Gebruikersnamen mogen alleen letters (a-z, A-Z), cijfers (0-9) en underscores bevatten. Gebruikersnamen zijn hoofdletterongevoelig. Je kunt elke beschikbare 4-cijferige tag kiezen van #0000 tot #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Gebruikersnamen mogen alleen letters (a-z, A-Z), cijfers (0-9) en underscores bevatten. Gebruikersnamen zijn hoofdletterongevoelig. Je kunt elke beschikbare 4-cijferige tag kiezen van #0001 tot #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Tussen $min en $max tekens';
  }

  @override
  String get validationAllowedChars =>
      'Alleen letters (a-z, A-Z), cijfers (0-9) en underscores (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Gebruikersnaam is al in gebruik';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'De gebruikersnaam $username#$discriminator is al in gebruik. Als je doorgaat, wordt je discriminator automatisch opnieuw gegenereerd.';
  }

  @override
  String get customTagIsTemporary => 'Aangepaste tag is tijdelijk';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Je aangepaste 4-cijferige tag is alleen beschikbaar zolang je Plutonium-abonnement actief is. Wanneer je abonnement afloopt op $date, wordt je tag na een respijtperiode van 3 dagen teruggezet naar een willekeurig toegewezen nummer.';
  }

  @override
  String get customTagTemporaryBody =>
      'Je aangepaste 4-cijferige tag is alleen beschikbaar zolang je Plutonium-abonnement actief is. Wanneer je abonnement verloopt, wordt je tag na een respijtperiode van 3 dagen teruggezet naar een willekeurig toegewezen nummer.';

  @override
  String get iUnderstandContinue => 'Ik begrijp het, ga door';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Als je deze gebruikersnaam opslaat, wordt je aangepaste 4-cijferige tag een willekeurig nummer wanneer je Plutonium-abonnement eindigt. Als je abonnement niet wordt verlengd, heb je een respijtperiode van 3 dagen voordat de tag verandert.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Je aangepaste 4-cijferige tag (#$discriminator) is actief zolang je Plutonium-abonnement actief is. Als je abonnement eindigt of na een respijtperiode van 3 dagen niet wordt verlengd, wordt je tag teruggezet naar een willekeurig nummer.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Pas je 4-cijferige tag aan of behoud deze bij het wijzigen van je gebruikersnaam';

  @override
  String get fluxerTagUpdated => 'Gebruikersnaam bijgewerkt';

  @override
  String get fluxerTagUpdateFailed =>
      'Kon gebruikersnaam niet bijwerken. Probeer het opnieuw.';

  @override
  String get continueAction => 'Doorgaan';

  @override
  String get profileCustomizationTitle => 'Profiel aanpassen';

  @override
  String get profileCustomizationDescription =>
      'Bewerk je profielweergave en zie een live voorbeeld';

  @override
  String get usernameLabel => 'Gebruikersnaam';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Voltooi de registratie van je account om je gebruikersnaam te wijzigen';

  @override
  String get changeFluxerTag => 'Gebruikersnaam wijzigen';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Pas je 4-cijferige tag (#$discriminator) naar wens aan met Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Wijzig je gebruikersnaam en 4-cijferige tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Je aangepaste tag (#$discriminator) is gekoppeld aan je Plutonium-abonnement en wordt een willekeurige tag als deze verloopt.';
  }

  @override
  String get displayNameLabel => 'Weergavenaam';

  @override
  String get pronounsLabel => 'Voornaamwoorden';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Avatar wijzigen';

  @override
  String get removeAvatar => 'Avatar verwijderen';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Aanbevolen: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Banner wijzigen';

  @override
  String get removeBanner => 'Banner verwijderen';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Minimaal: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Accentkleur';

  @override
  String get accentColorDescription =>
      'Hiermee pas je de kleur van de rand en de banner op je profiel aan';

  @override
  String get aboutMeLabel => 'Over mij';

  @override
  String get aboutMeHelperText => 'Je kunt links, emoji en Markdown gebruiken.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Badges';

  @override
  String get profileBadgesSettingsDescription =>
      'Kies welke badges anderen op je profiel zien.';

  @override
  String get profileBadgesSettingsEmpty => 'Je hebt nog geen badges.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Je badges konden niet worden geladen.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '$badgeLabel op je profiel tonen';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Alle badges tonen';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog +$count badges, alles tonen',
      one: 'nog +$count badge, alles tonen',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Alleen zichtbaar als je Visionary-badge zichtbaar is en niet als abonnement wordt weergegeven.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium-badgeprivacy';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Bepaal hoe je Plutonium-badge wordt weergegeven aan anderen';

  @override
  String get hidePlutoniumBadgeLabel => 'Verberg Plutonium-badge volledig';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Verberg je Plutonium-badge volledig voor andere gebruikers';

  @override
  String get hidePlutoniumPurchaseDate => 'Verberg Plutonium-aankoopdatum';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Verberg Plutonium-aankoopdatum ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Verwijder wanneer je Plutonium voor het eerst hebt gekocht uit je badge';

  @override
  String get maskVisionaryAsSubscription =>
      'Visionary weergeven als abonnement';

  @override
  String get maskVisionaryDescription =>
      'Toon je Visionary als een normaal abonnement';

  @override
  String get hideVisionaryIdBadge => 'Visionary ID-badge verbergen';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Verberg Visionary ID-badge (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Verwijder je Visionary ID-badge';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass sinds $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Badge op mijn profiel tonen';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Verberg sinds wanneer je je $operatorPassName hebt';
  }

  @override
  String get operatorPassHideCount => 'Verberg hoeveel Operator Passes je hebt';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max. 10 MB. Aanbevolen: 512×512px. Geanimeerde avatars (GIF) vereisen Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Pas je profiel aan met een statische of geanimeerde banner om het te laten opvallen.';

  @override
  String get getPlutonium => 'Plutonium ophalen';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium kan niet worden gekocht in deze versie van de app.';

  @override
  String get profilePreviewLabel => 'Voorbeeld';

  @override
  String get profilePreviewMessage => 'Bericht';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Lid van $productName sinds';
  }

  @override
  String get unclaimedAccountTitle => 'Account met onvoltooide registratie';

  @override
  String get unclaimedAccountDescription =>
      'Uw account is nog niet geclaimd. Zonder e-mailadres en wachtwoord kunt u de toegang verliezen. Claim uw account nu om het te beveiligen.';

  @override
  String get claimAccount => 'Registratie voltooien';

  @override
  String get profileTypeLabel => 'Profieltype';

  @override
  String get profileTypeGlobal => 'Algemeen profiel';

  @override
  String get profileTypeGuildDescription =>
      'Je bewerkt je profiel voor deze community. Dit profiel is alleen zichtbaar in deze community en overschrijft je algemene profiel.';

  @override
  String get communityNicknameLabel => 'Communitybijnaam';

  @override
  String get perGuildPremiumUpsellText =>
      'Je banner, accentkleur en bio aanpassen voor afzonderlijke communities vereist Plutonium. Communitybijnamen, avatars en voornaamwoorden zijn gratis voor iedereen. Geanimeerde avatars vereisen Plutonium.';

  @override
  String get avatarModeInherit => 'Algemeen profiel gebruiken';

  @override
  String get avatarModeCustom => 'Aangepaste afbeelding gebruiken';

  @override
  String get avatarModeUnset => 'Niet tonen';

  @override
  String get profileSavedToast => 'Profiel bijgewerkt';

  @override
  String get sudoTitle => 'Verifieer je identiteit';

  @override
  String get sudoDescription =>
      'Deze actie vereist verificatie om door te gaan.';

  @override
  String get sudoAuthenticatorCode => 'Code uit authenticator-app';

  @override
  String get sudoMethodPassword => 'Wachtwoord';

  @override
  String get sudoMethodTotp => 'Authenticatie-app';

  @override
  String get sudoVerificationFailed =>
      'Verificatie mislukt. Probeer het opnieuw.';

  @override
  String get sudoWrongPassword =>
      'Dit wachtwoord klopt niet. Probeer het opnieuw.';

  @override
  String get sudoEmailCodeSend => 'Code per e-mail sturen';

  @override
  String get sudoEmailCodeSent =>
      'We hebben een 6-cijferige code naar je e-mailadres gestuurd.';

  @override
  String get sudoEmailCodeLabel => 'Code uit de e-mail';

  @override
  String get sudoEmailCodeResend => 'Nieuwe code sturen';

  @override
  String get sudoSsoReauthHint =>
      'Meld je opnieuw aan om te bevestigen dat jij het bent.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Opnieuw aanmelden';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Aanmelden met $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Je hebt je aangemeld bij een ander account. Meld je aan met het account dat je hier gebruikt.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passkeys van deze instantie werken niet in deze app. Gebruik je authenticatie-app of een back-upcode, of bevestig op het web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Account';

  @override
  String get securityAccountDescription =>
      'Beheer je e-mailadres, wachtwoord en accountinstellingen';

  @override
  String get securitySectionTitle => 'Beveiliging';

  @override
  String get securitySectionDescription =>
      'Beveilig je account met tweefactorauthenticatie en passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Beveilig je account met tweefactorauthenticatie';

  @override
  String get securityLoginEmailSectionTitle => 'E-mailinstellingen';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Beheer het e-mailadres waarmee je inlogt op $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-mailadres';

  @override
  String get securityLoginNoEmailSet => 'Geen e-mailadres ingesteld';

  @override
  String get securityLoginChangeEmail => 'E-mailadres wijzigen';

  @override
  String get securityLoginAddEmail => 'E-mailadres toevoegen';

  @override
  String get securityLoginReveal => 'Tonen';

  @override
  String get securityLoginHide => 'Verbergen';

  @override
  String get securityLoginPasswordSectionTitle => 'Wachtwoord';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Wijzig je wachtwoord om je account veilig te houden';

  @override
  String get securityLoginCurrentPasswordLabel => 'Huidig wachtwoord';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Laatst gewijzigd: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Laatst gewijzigd: Nooit';

  @override
  String get securityLoginNoPasswordSet => 'Geen wachtwoord ingesteld';

  @override
  String get securityLoginChangePassword => 'Wachtwoord wijzigen';

  @override
  String get securityLoginSetPassword => 'Wachtwoord instellen';

  @override
  String get passwordChangeTitle => 'Wachtwoord wijzigen';

  @override
  String get passwordChangeIntroDescription =>
      'We sturen een verificatiecode naar je e-mailadres om je identiteit te bevestigen voordat je je wachtwoord wijzigt.';

  @override
  String get passwordChangeStart => 'Starten';

  @override
  String get passwordChangeVerifyTitle => 'Verifieer je e-mailadres';

  @override
  String get passwordChangeVerifyDescription =>
      'Voer de verificatiecode in die naar je e-mailadres is verzonden.';

  @override
  String get passwordChangeVerificationCode => 'Verificatiecode';

  @override
  String get passwordChangeVerify => 'Verifiëren';

  @override
  String get passwordChangeNewPasswordTitle => 'Nieuw wachtwoord instellen';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Voer hieronder je nieuwe wachtwoord in.';

  @override
  String get passwordChangeNewPassword => 'Nieuw wachtwoord';

  @override
  String get passwordChangeConfirmPassword => 'Bevestig nieuw wachtwoord';

  @override
  String get passwordChangeSubmit => 'Wachtwoord wijzigen';

  @override
  String get passwordChangeSuccess => 'Wachtwoord gewijzigd';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Wachtwoorden komen niet overeen';

  @override
  String get passwordChangeInvalidCode => 'Ongeldige of verlopen code';

  @override
  String get emailChangeTitle => 'E-mailadres wijzigen';

  @override
  String get emailChangeIntroDescription =>
      'We sturen verificatiecodes om je identiteit te verifiëren voordat we je e-mailadres wijzigen.';

  @override
  String get emailChangeStart => 'Starten';

  @override
  String get emailChangeVerifyOriginalTitle => 'Verifieer huidige e-mailadres';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Voer de verificatiecode in die naar uw huidige e-mailadres is verzonden.';

  @override
  String get emailChangeNewEmailTitle => 'Nieuw e-mailadres invoeren';

  @override
  String get emailChangeNewEmailDescription =>
      'Voer het nieuwe e-mailadres in dat je wilt gebruiken.';

  @override
  String get emailChangeNewEmailLabel => 'Nieuw e-mailadres';

  @override
  String get emailChangeNewEmailSubmit => 'Verificatiecode verzenden';

  @override
  String get emailChangeVerifyNewTitle => 'Verifieer nieuw e-mailadres';

  @override
  String get emailChangeVerifyNewDescription =>
      'Voer de verificatiecode in die naar je nieuwe e-mailadres is verzonden.';

  @override
  String get emailChangeSuccess => 'E-mailadres gewijzigd';

  @override
  String get emailChangeInvalidCode => 'Ongeldige of verlopen code';

  @override
  String get resend => 'Opnieuw verzenden';

  @override
  String resendCountdown(int seconds) {
    return 'Opnieuw verzenden (${seconds}s)';
  }

  @override
  String get verificationCode => 'Verificatiecode';

  @override
  String get verify => 'Verifiëren';

  @override
  String get enable => 'Inschakelen';

  @override
  String get disable => 'Uitschakelen';

  @override
  String get delete => 'Verwijderen';

  @override
  String get save => 'Opslaan';

  @override
  String get securityTfaSectionTitle => 'Tweefactorauthenticatie';

  @override
  String get securityTfaSectionDescription =>
      'Voeg een extra beveiligingslaag toe aan je account';

  @override
  String get securityTfaAuthenticatorApp => 'Authenticatie-app';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Tweefactorauthenticatie is ingeschakeld';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Gebruik een authenticator-app om codes te genereren voor tweefactorauthenticatie';

  @override
  String get securityTfaBackupCodes => 'Back-upcodes';

  @override
  String get securityTfaBackupCodesDescription =>
      'Bekijk en beheer je back-upcodes voor accountherstel';

  @override
  String get securityTfaViewCodes => 'Codes bekijken';

  @override
  String get securityPasskeysSectionTitle => 'Passkeys';

  @override
  String get securityPasskeysSectionDescription =>
      'Gebruik passkeys voor wachtwoordloos inloggen en twee-factor-authenticatie';

  @override
  String get securityPasskeysRegistered => 'Geregistreerde passkeys';

  @override
  String get securityPasskeysNone => 'Geen passkeys geregistreerd';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wachtwoordcodes',
      one: 'wachtwoordcode',
    );
    return '$count $_temp0 geregistreerd (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Passkey toevoegen';

  @override
  String securityPasskeysAdded(String date) {
    return 'Toegevoegd: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Laatst gebruikt: $date';
  }

  @override
  String get securityPasskeysRename => 'Naam wijzigen';

  @override
  String get securityPasskeysDeleteTitle => 'Passkey verwijderen';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Weet je zeker dat je de beveiligingssleutel \"$name\" wilt verwijderen?';
  }

  @override
  String get securityPasskeyNameTitle => 'Passkey een naam geven';

  @override
  String get securityPasskeyNameLabel => 'Naam van passkey';

  @override
  String get securityPasskeyNameHint => 'bijv. YubiKey, iPhone, werkcomputer';

  @override
  String get securityClaimTitle => 'Beveiligingsfuncties';

  @override
  String get securityClaimDescription =>
      'Voltooi de registratie van je account om toegang te krijgen tot beveiligingsfuncties zoals tweestapsverificatie en passkeys.';

  @override
  String get securityVerifyEmailRequired =>
      'Je moet je e-mailadres verifiëren voordat je tweefactorauthenticatie of wachtwoorden kunt instellen.';

  @override
  String get totpEnableTitle => 'Authenticator-app instellen';

  @override
  String get totpEnableDescription =>
      'Scan de QR-code met je authenticatie-app om codes te genereren voor tweefactorauthenticatie.';

  @override
  String get totpEnableCodeLabel => 'Code';

  @override
  String get totpEnableCodeHint =>
      'Voer de 6-cijferige code uit je verificatie-app in';

  @override
  String get totpEnableSuccess => 'Twee-factorauthenticatie is ingeschakeld';

  @override
  String get totpDisableTitle => 'Authenticator-app verwijderen';

  @override
  String get totpDisableDescription =>
      'Voer de 6-cijferige code van je authenticatie-app in om tweefactorauthenticatie uit te schakelen.';

  @override
  String get totpDisableSuccess => 'Tweefactorauthenticatie uitgeschakeld';

  @override
  String get backupCodesTitle => 'Back-upcodes';

  @override
  String get backupCodesWarning =>
      'Als je de toegang tot je authenticatie-app verliest en deze codes niet hebt, wordt je account permanent vergrendeld. Download of kopieer ze nu en bewaar ze ergens veilig.';

  @override
  String get backupCodesCopy => 'Kopiëren';

  @override
  String get backupCodesCopied => 'Back-upcodes gekopieerd naar klembord';

  @override
  String get backupCodesAcknowledge =>
      'Ik heb mijn back-upcodes gedownload of gekopieerd en op een veilige plek bewaard.';

  @override
  String get backupCodesDone => 'Klaar';

  @override
  String get dangerZoneSectionTitle => 'Gevarenzone';

  @override
  String get dangerZoneSectionDescription =>
      'Onomkeerbare en destructieve acties';

  @override
  String get dangerZoneDisableTitle => 'Account uitschakelen';

  @override
  String get dangerZoneDisableDescription =>
      'Je account tijdelijk uitschakelen. Je kunt het later opnieuw activeren door weer in te loggen.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Verwijder je account en persoonsgegevens. Je kunt ook je berichten verwijderen.';

  @override
  String get dangerZoneDeleteIntro =>
      'Je account, profiel en persoonsgegevens worden verwijderd. Berichten die je niet verwijdert, blijven staan waar je ze hebt verstuurd, zonder je naam of profiel.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Ook mijn berichten verwijderen';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Verwijdert samen met je account alle berichten die je hebt verstuurd in DM\'s, groeps-DM\'s en communities.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Wil je een kopie van je gegevens bewaren? Vraag dan eerst een export aan in het $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Over 14 dagen verwijderen';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Je kunt dit annuleren door je binnen die 14 dagen aan te melden.';

  @override
  String get dangerZoneDeleteSchedule => 'Verwijdering plannen';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Je account wordt verwijderd na de wachttijd van deze instantie. Als je je daarvoor aanmeldt, wordt de verwijdering geannuleerd.';

  @override
  String get dangerZoneDeleteNow => 'Nu verwijderen';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Je account nu verwijderen?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Je account wordt direct verwijderd en kan niet worden hersteld.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Je Plutonium-abonnement wordt gefactureerd door Apple. Als je je account verwijdert, wordt het abonnement niet opgezegd. Zeg het dus eerst op in de App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Je Plutonium-abonnement wordt gefactureerd door Google Play. Als je je account verwijdert, wordt het abonnement niet opgezegd. Zeg het dus eerst op in Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Uw account uitschakelen logt u uit bij alle sessies. U kunt uw account op elk moment opnieuw inschakelen door opnieuw in te loggen.';

  @override
  String get dangerZoneDeleteTitle => 'Account verwijderen';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Account kan niet worden verwijderd';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Je bent eigenaar van deze communities. Verwijder ze allemaal of draag ze over aan een ander lid voordat je je account verwijdert.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Tik op een community om de instellingen te openen. \"Community verwijderen\" staat onderaan. Om een community over te dragen, open je \"Leden\", tik je op een lid, tik je op de drie puntjes in het profiel en kies je \"Eigendom overdragen\".';

  @override
  String get claimAccountTitle => 'Voltooi de registratie van je account';

  @override
  String get claimAccountDescription =>
      'Voltooi de registratie van je account door een e-mailadres en wachtwoord toe te voegen. We sturen een verificatiecode om je e-mailadres te bevestigen voordat de registratie wordt afgerond.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Wachtwoord';

  @override
  String get claimAccountSendCode => 'Code verzenden';

  @override
  String get claimAccountVerifyDescription =>
      'Voer de code in die we naar je e-mailadres hebben gestuurd om het te verifiëren. Je wachtwoord wordt ingesteld zodra de code is bevestigd.';

  @override
  String get claimAccountSuccess => 'Registratie van account voltooid';

  @override
  String get genericError => 'Er is een fout opgetreden';

  @override
  String get networkErrorMessage => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get invalidCode => 'Ongeldige code';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar geleden',
      one: '1 jaar geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden geleden',
      one: '1 maand geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: '1 dag geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '1 uur geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten geleden',
      one: '1 minuut geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken geleden',
      one: '1 week geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count minuten',
      one: 'over 1 minuut',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count uur',
      one: 'over een uur',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count dagen',
      one: 'over 1 dag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count weken',
      one: 'over 1 week',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count maanden',
      one: 'over 1 maand',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count jaar',
      one: 'over 1 jaar',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'net nu';

  @override
  String get authorizedAppsTitle => 'Geautoriseerde apps';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Deze applicaties hebben toegang gekregen tot je $productName-account.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Geen geautoriseerde apps';

  @override
  String get authorizedAppsEmptyDescription =>
      'Je hebt nog geen apps gemachtigd om toegang te krijgen tot je account.';

  @override
  String get authorizedAppsLoadError => 'Laden van geautoriseerde apps mislukt';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Geautoriseerd op $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Verleende machtigingen';

  @override
  String get authorizedAppsRevoke => 'Intrekken';

  @override
  String get authorizedAppsRevokeTitle => 'Toegang tot app intrekken';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Weet je zeker dat je de toegang voor $appName wilt intrekken? Deze applicatie heeft dan geen toegang meer tot je account.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Toegang tot je basisprofielinformatie (gebruikersnaam, avatar, etc.)';

  @override
  String get authorizedAppsScopeEmail => 'Je e-mailadres bekijken';

  @override
  String get authorizedAppsScopeGuilds =>
      'Bekijk de communities waarvan je lid bent';

  @override
  String get authorizedAppsScopeConnections => 'Bekijk je gekoppelde accounts';

  @override
  String get authorizedAppsScopeBot =>
      'Voeg een bot toe aan een community met de gevraagde machtigingen';

  @override
  String get authorizedAppsScopeAdmin =>
      'Toegang tot administratieve eindpunten';

  @override
  String get applicationsTitle => 'Applicaties';

  @override
  String get applicationsCreate => 'Applicatie aanmaken';

  @override
  String get applicationsCreateSubmit => 'Maken';

  @override
  String get applicationsCreateClaimTooltip =>
      'Voltooi de registratie van je account om applicaties aan te maken.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Lees de documentatie ($domain)';
  }

  @override
  String get applicationsLoadError => 'Kan apps niet laden';

  @override
  String get applicationsLoadErrorDescription =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get applicationsEmptyTitle => 'Nog geen apps';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Maak je eerste applicatie aan om aan de slag te gaan met de $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Gemaakt op $date';
  }

  @override
  String get applicationsName => 'Naam van de applicatie';

  @override
  String get applicationsNameHint => 'Mijn app';

  @override
  String get applicationsNameRequired => 'Applicatienaam is vereist';

  @override
  String get applicationsBackToList => 'Terug naar lijst';

  @override
  String get applicationsDetailLoadError =>
      'Deze applicatie kon niet worden geladen';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Probeer het opnieuw of ga terug naar de lijst met apps.';

  @override
  String get applicationsId => 'Applicatie-ID';

  @override
  String get applicationsCopyId => 'ID kopiëren';

  @override
  String get applicationsSecretsTitle => 'Geheimen en tokens';

  @override
  String get applicationsSecretsDescription =>
      'Bewaar deze goed. Als je ze opnieuw genereert, werken bestaande integraties niet meer.';

  @override
  String get applicationsClientSecret => 'Clientgeheim';

  @override
  String get applicationsBotToken => 'Bottoken';

  @override
  String get applicationsRegenerate => 'Opnieuw genereren';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Clientgeheim opnieuw genereren?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Bottoken opnieuw genereren?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Als je een nieuw clientgeheim genereert, wordt het huidige ongeldig. Werk alle code bij die de oude waarde gebruikt.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Als je dit opnieuw genereert, wordt de huidige token ongeldig. Werk alle code bij die de oude waarde gebruikt.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Clientgeheim opnieuw gegenereerd. Werk alle code bij die het oude geheim gebruikt.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bottoken opnieuw gegenereerd. Werk alle code bij die het oude token gebruikt.';

  @override
  String get applicationsRegenerateFailed =>
      'Geheim kon niet opnieuw worden gegenereerd';

  @override
  String get applicationsInfoTitle => 'Appinformatie';

  @override
  String get applicationsInfoDescription =>
      'Basisinstellingen en toegestane omleidings-URI\'s.';

  @override
  String get applicationsPublicBot => 'Openbare bot';

  @override
  String get applicationsPublicBotDescription =>
      'Sta iedereen toe om deze bot voor eigen communities uit te nodigen.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2-codetoekenning vereisen';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Vereist een omleidings-URI en een autorisatiecode bij het uitnodigen van deze bot.';

  @override
  String get applicationsRedirectUris => 'Omleidings-URI\'s';

  @override
  String get applicationsAddRedirect => 'Omleiding toevoegen';

  @override
  String get applicationsDeleteRedirect => 'Omleidings-URI verwijderen';

  @override
  String get applicationsBotProfileTitle => 'Botprofiel';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag en uitgebreide profielgegevens voor je bot.';

  @override
  String get applicationsBotAvatar => 'Botavatar';

  @override
  String get applicationsUsernameRequired => 'Gebruikersnaam is vereist';

  @override
  String get applicationsUsernameTooLong =>
      'Gebruikersnaam mag maximaal 32 tekens lang zijn';

  @override
  String get applicationsUsernameInvalid =>
      'Gebruikersnaam mag alleen letters, cijfers en underscores bevatten';

  @override
  String get applicationsBotUsername => 'Botgebruikersnaam';

  @override
  String get applicationsDiscriminator => 'Discriminator';

  @override
  String get applicationsBotBio => 'Botbio';

  @override
  String get applicationsBotBioHint =>
      'Een behulpzame bot die geweldige dingen doet!';

  @override
  String get applicationsNoBotBanner => 'Geen botbanner';

  @override
  String get applicationsFriendlyBot => 'Vriendelijke bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Gebruikers toestaan om vriendschapsverzoeken naar deze bot te sturen voor handmatige goedkeuring.';

  @override
  String get applicationsManualFriendApproval =>
      'Handmatige goedkeuring van vriendschapsverzoeken vereisen';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Vriendschapsverzoeken aan deze bot moeten handmatig worden goedgekeurd.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2-URL-bouwer';

  @override
  String get applicationsOauthBuilderDescription =>
      'Stel een autorisatie-URL samen met scopes en machtigingen.';

  @override
  String get applicationsScopes => 'Machtigingsbereiken';

  @override
  String get applicationsRedirectUri => 'Omleidings-URI';

  @override
  String get applicationsSelectRedirectUri => 'Selecteer een omleidings-URI';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Om deze bot te gebruiken, is een omleidings-URI vereist voor de OAuth2-codetoekenning.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Een omleidings-URI is vereist als je niet uitsluitend het machtigingsbereik bot gebruikt.';

  @override
  String get applicationsBotPermissions => 'Botmachtigingen';

  @override
  String get applicationsAuthorizeUrl => 'Autorisatie-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Selecteer machtigingsbereiken (en een omleidings-URI indien vereist)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Autorisatie-URL kopiëren';

  @override
  String get applicationsCopiedUrl => 'URL gekopieerd naar klembord';

  @override
  String get applicationsDangerTitle => 'Gevarenzone';

  @override
  String get applicationsDangerSubtitle =>
      'Dit kan niet ongedaan worden gemaakt. Als je de app verwijdert, wordt ook de bijbehorende bot verwijderd.';

  @override
  String get applicationsDangerHelper =>
      'Na verwijdering zijn de app en de bijbehorende toegangsgegevens definitief gewist.';

  @override
  String get applicationsDelete => 'App verwijderen';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Weet je zeker dat je $name wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt. Alle bijbehorende gegevens, inclusief de botgebruiker, worden permanent verwijderd.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Applicatie kon niet worden verwijderd';

  @override
  String get applicationsUpdated => 'App bijgewerkt';

  @override
  String get applicationsNoChanges => 'Geen wijzigingen om op te slaan';

  @override
  String get applicationsSearchBots => 'Apps en bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Applicaties en bots voor je account maken en beheren';

  @override
  String get applicationsSearchInfoDescription =>
      'Basisinstellingen en omleidings-URI\'s van de app bewerken';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Bewerk de avatar, tag, bio en banner van de bot en hoe deze met vriendschapsverzoeken omgaat';

  @override
  String get applicationsSearchOauthDescription =>
      'Maak een autorisatie-URL met machtigingsbereiken, omleidingen en botmachtigingen';

  @override
  String get applicationsSearchSecretsDescription =>
      'Clientgeheimen en bottokens bekijken en opnieuw genereren';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Documentatie';

  @override
  String get blockedUsersTitle => 'Geblokkeerde gebruikers';

  @override
  String get blockedUsersDescription =>
      'Geblokkeerde gebruikers kunnen je geen vriendschapsverzoeken sturen of je direct berichten sturen.';

  @override
  String get blockedUsersEmptyTitle => 'Geen geblokkeerde gebruikers';

  @override
  String get blockedUsersEmptyDescription => 'Je hebt nog niemand geblokkeerd.';

  @override
  String get blockedUsersLoadError =>
      'Blokkeeracties konden niet worden geladen';

  @override
  String get blockedUsersUnblock => 'Deblokkeren';

  @override
  String get blockedUsersUnblockTitle => 'Deblokkeer gebruiker';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Weet je zeker dat je $username wilt deblokkeren?';
  }

  @override
  String get blockedUsersCopyTag => 'Gebruikersnaam kopiëren';

  @override
  String get blockedUsersCopyId => 'Gebruikers-ID kopiëren';

  @override
  String get userProfileLoadError => 'Profiel kon niet worden geladen';

  @override
  String get userProfileLoading => 'Profiel laden';

  @override
  String get userProfileRetry => 'Opnieuw proberen';

  @override
  String get userProfileMessage => 'Bericht';

  @override
  String get userProfileVoiceCall => 'Spraakoproep';

  @override
  String get userProfileVideoCall => 'Videogesprek';

  @override
  String get userProfileEditProfile => 'Profiel bewerken';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-medewerker';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Communityteam van $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName-bugjager';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName-abonnee sinds $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName Visionary';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Visionair sinds $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionair-ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Gedeelde vrienden ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Gedeelde communities ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Gedeelde vrienden';

  @override
  String get userProfileMutualCommunitiesTitle => 'Gedeelde communities';

  @override
  String get userProfileNoMutualFriends => 'Geen gedeelde vrienden gevonden.';

  @override
  String get userProfileNoMutualCommunities =>
      'Geen gedeelde communities gevonden.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Bijnaam: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM openen';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Je hebt $username geblokkeerd. Je kunt geen berichten sturen, tenzij je ze deblokkeert.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Deblokkeren';

  @override
  String get userProfileOpenDm => 'DM openen';

  @override
  String get userProfileNoteTitle => 'Notitie';

  @override
  String get userProfileNoteVisibility => '(alleen voor jou zichtbaar)';

  @override
  String get userProfileNoteSave => 'Opslaan';

  @override
  String get userProfileNoteDelete => 'Verwijderen';

  @override
  String get userProfileMemberSince => 'Lid sinds';

  @override
  String get userProfileAboutMe => 'Over mij';

  @override
  String get userProfileRoles => 'Rollen';

  @override
  String get memberRoleAdd => 'Rol toevoegen';

  @override
  String memberRoleRemove(String roleName) {
    return 'Rol $roleName verwijderen';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Deze gebruiker heeft geen rollen in deze community.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Nog geen rollen. Voeg rollen toe via $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Geen rollen beschikbaar';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Er zijn op dit moment geen rollen om toe te wijzen in deze community, maar je kunt een nieuwe rol aanmaken in $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Community-instellingen';

  @override
  String get guildSettingsRolesTab => 'Rollen';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Lokale tijd';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokale tijd in profiel';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Stel je tijdzone één keer in zodat $productName je tijdsverschil met UTC kan bijwerken bij het ingaan of eindigen van de zomertijd. Anderen kunnen alleen je tijdsverschil met UTC zien, niet de exacte identificatiecode van je tijdzone.';
  }

  @override
  String get profileLocalTimeEditButton => 'Lokale tijd profiel bewerken';

  @override
  String get profileLocalTimeTimezoneLabel => 'Tijdzone';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Kies de tijdzone die $productName gebruikt om je UTC-offset te berekenen voor de lokale tijd in je profiel.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Tijdzones zoeken';

  @override
  String get profileLocalTimeNotSet => 'Niet ingesteld';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Anderen kunnen alleen je huidige tijdsverschil met UTC zien als je ervoor kiest je lokale tijd op je profiel te delen. Ze zien niet de exacte identificatiecode van je tijdzone, zoals $timezoneIdentifierExample. $productName slaat die code alleen op om het tijdsverschil automatisch te kunnen bijwerken bij het ingaan of eindigen van de zomertijd.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Iedereen';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Sta iedereen die je volledige profiel kan bekijken toe om je lokale tijd te zien';

  @override
  String get profileLocalTimePrivacyFriends => 'Vrienden';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Sta je vrienden toe om je lokale tijd te zien';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Communityleden';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Sta leden van communities waar je lid van bent toe om je lokale tijd te zien';

  @override
  String get userProfileSameTimeAsYou => 'Zelfde lokale tijd als jij';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Loopt $duration op je voor';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Loopt $duration op je achter';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '1 uur',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Gebruikersnaam kopiëren';

  @override
  String get userProfileCopyUserId => 'Gebruikers-ID kopiëren';

  @override
  String get userProfileViewMainProfile => 'Hoofdprofiel bekijken';

  @override
  String get userProfileViewCommunityProfile => 'Communityprofiel bekijken';

  @override
  String get userProfileBlockUser => 'Gebruiker blokkeren';

  @override
  String get userProfileUnblockUser => 'Deblokkeer gebruiker';

  @override
  String get userProfileRemoveFriend => 'Vriend verwijderen';

  @override
  String get userProfileBlockConfirmTitle => 'Gebruiker blokkeren';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt blokkeren?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Deblokkeer gebruiker';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt deblokkeren?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Vriend verwijderen';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Weet je zeker dat je $username als vriend wilt verwijderen?';
  }

  @override
  String get userProfileFailedSaveNote => 'Notitie opslaan mislukt';

  @override
  String get userProfileChangeNickname => 'Bijnaam wijzigen';

  @override
  String get userProfileKick => 'Uit community verwijderen';

  @override
  String get userProfileBan => 'Verbannen';

  @override
  String get userProfileTimeout => 'Time-out';

  @override
  String get userProfileRemoveTimeout => 'Time-out opheffen';

  @override
  String get userProfileTransferOwnership => 'Eigendom overdragen';

  @override
  String get userProfileReportMessage => 'Bericht melden';

  @override
  String get userProfileReportUserProfile => 'Profiel melden';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Lid $username verwijderen?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt verwijderen? Diegene kan opnieuw deelnemen met een nieuwe uitnodiging.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Tijdslimiet verwijderen?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Het verwijderen van de time-out staat $username weer toe om berichten te sturen, te reageren en spraakkanalen te betreden.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Eigendom overdragen?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Eigendom van deze community overdragen aan $username? Dit is onomkeerbaar en je verliest alle beheerdersrechten.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username verbannen';
  }

  @override
  String get userProfileBanDurationLabel => 'Duur van verbanning';

  @override
  String get userProfileBanCustomSecondsLabel => 'Aangepaste duur (seconden)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Elke waarde van $min tot $max seconden';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Berichtgeschiedenis verwijderen';

  @override
  String get userProfileBanDeleteNone => 'Geen berichten verwijderen';

  @override
  String get userProfileBanDelete24h => 'Afgelopen 24 uur';

  @override
  String get userProfileBanDelete7d => 'Afgelopen 7 dagen';

  @override
  String get userProfileBanReasonLabel => 'Reden (optioneel)';

  @override
  String get userProfileBanReasonHint => 'Geef een reden op voor de verbanning';

  @override
  String get userProfileBanSubmit => 'Lid verbannen';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Tijdelijk blokkeren $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Duur van time-out';

  @override
  String get userProfileTimeoutSubmit => 'Lid uitsluiten';

  @override
  String get userProfileNicknameLabel => 'Bijnaam';

  @override
  String get userProfileNicknameHint => 'Voer een bijnaam in';

  @override
  String get userProfileNicknameSave => 'Opslaan';

  @override
  String userProfileKickSuccess(String username) {
    return '$username is verwijderd';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username is verbannen';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Gebruiker $username is verwijderd.';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Tijdelijke blokkering van $username verwijderd';
  }

  @override
  String get userProfileNicknameSuccess => 'Bijnaam bijgewerkt';

  @override
  String get userProfileTransferSuccess => 'Eigendom overgedragen';

  @override
  String get durationPermanent => 'Permanent';

  @override
  String get duration60Seconds => '60 seconden';

  @override
  String get duration5Minutes => '5 minuten';

  @override
  String get duration10Minutes => '10 minuten';

  @override
  String get duration1Hour => '1 uur';

  @override
  String get duration12Hours => '12 uur';

  @override
  String get duration1Day => '1 dag';

  @override
  String get duration3Days => '3 dagen';

  @override
  String get duration5Days => '5 dagen';

  @override
  String get duration1Week => '1 week';

  @override
  String get duration2Weeks => '2 weken';

  @override
  String get duration1Month => '1 maand';

  @override
  String get durationCustom => 'Aangepast…';

  @override
  String typingIndicatorOne(String name) {
    return '$name typt...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 en $name2 typen...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 en $name3 typen...';
  }

  @override
  String get typingIndicatorMultiple => 'Verschillende mensen typen...';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people are typing...',
      one: '$count person is typing...',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful =>
      'Een paar toetsenbordridders zijn zich aan het verzamelen...';

  @override
  String get typingIndicatorSymphony => 'Iemand is aan het typen...';

  @override
  String get typingIndicatorFiesta => 'Er wordt hier volop getypt';

  @override
  String get typingIndicatorApocalypse => 'Wow, wat een typfestijn';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Fijn dat je er bent, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Welkom, $username! Maak het je gemakkelijk.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hallo, $username! Leuk dat je er bent.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hallo, $username! Je kunt meedoen wanneer je wilt.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hoi $username, leuk je hier te zien!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hoi $username! Veel plezier hier.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hoi, $username, welkom!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Fijn dat je er bent, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Welkom, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Welkom, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Welkom, $username! Fijn dat je er bent.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Welkom, $username! We hopen dat je het hier naar je zin hebt.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Welkom, $username! Je volgende gesprek begint hier.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Welkom, $username. Fijn dat je er bent.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Leuk je te zien, $username! Welkom.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Je bent er, $username! Fijn dat je erbij bent.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Je bent er, $username! Laten we beginnen.';
  }

  @override
  String get relativeTimeShortNow => 'nu';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}u',
      one: '1u',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnd',
      one: '1 mnd',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}j',
      one: '1j',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Mijn apparaten';

  @override
  String get linkedDevicesDescription =>
      'Bekijk alle apparaten die momenteel zijn ingelogd op je account. Verbreek alle sessies die je niet herkent.';

  @override
  String get linkedDevicesCurrentDevice => 'Huidig apparaat';

  @override
  String get linkedDevicesOtherDevices => 'Andere apparaten';

  @override
  String get linkedDevicesEnterSelection => 'Selectiemodus starten';

  @override
  String get linkedDevicesExitSelection => 'Verlaat selectiemodus';

  @override
  String get linkedDevicesSelectAll => 'Alles selecteren';

  @override
  String get linkedDevicesClearSelection => 'Selectie wissen';

  @override
  String get linkedDevicesRevokeTooltip => 'Toegang van apparaat intrekken';

  @override
  String get linkedDevicesSignOutAll => 'Afmelden op alle andere apparaten';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meld $count apparaten af',
      one: 'Meld 1 apparaat af',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meld $count apparaten af',
      one: 'Meld 1 apparaat af',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Afmelden op alle andere apparaten';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dit logt de geselecteerde apparaten uit je account. Je moet op die apparaten opnieuw inloggen.',
      one:
          'Dit logt het geselecteerde apparaat uit je account. Je moet op dat apparaat opnieuw inloggen.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Hiermee meld je de geselecteerde apparaten af van je account. Je moet op die apparaten opnieuw inloggen.';

  @override
  String get linkedDevicesSignOutConfirm => 'Doorgaan';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Je moet op alle uitgelogde apparaten opnieuw inloggen';

  @override
  String get linkedDevicesLoadErrorTitle => 'Netwerkfout';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Het spijt ons, we hebben moeite om verbinding te maken met het ruimte-tijd-continuüm. Controleer je verbinding en probeer het opnieuw.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apparaten ingetrokken',
      one: 'Apparaat ingetrokken',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Kon niet afmelden. Probeer het opnieuw.';

  @override
  String get linkedDevicesUnknownOs => 'Onbekend besturingssysteem';

  @override
  String get linkedDevicesUnknownPlatform => 'Onbekend platform';

  @override
  String get linkedDevicesViewDetails => 'Details bekijken';

  @override
  String get linkedDevicesDetailsTitle => 'Apparaatgegevens';

  @override
  String get linkedDevicesDetailsDevice => 'Apparaat';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Locatie';

  @override
  String get linkedDevicesDetailsIp => 'IP-adres';

  @override
  String get linkedDevicesDetailsLastUsed => 'Laatst gebruikt';

  @override
  String get linkedDevicesCurrentSession => 'Huidige sessie';

  @override
  String get linkedDevicesUnknown => 'Onbekend';

  @override
  String get slowmodeStatusEnabled => 'Slowmodus is ingeschakeld';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Slowmodus is actief ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Slowmodus is ingesteld op $durationLabel, maar je bent vrijgesteld.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Slowmodus is ingesteld op $durationLabel. Wacht voordat je nog een bericht verzendt.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Slowmodus is ingesteld op $durationLabel voor dit kanaal.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count sec';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count min';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count hr';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Je kunt geen berichten verzenden in dit kanaal.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systeemaankondigingen van $productName-medewerkers. Je kunt hier niet antwoorden.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Het versturen van berichten is tijdelijk gepauzeerd in deze community.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Je hebt een time-out. Berichten, reacties en spraak zijn gepauzeerd totdat de time-out verloopt.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Je moet de registratie van je account voltooien om berichten in deze community te kunnen versturen.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Je moet je e-mailadres verifiëren om berichten te kunnen versturen in deze community.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Je account is te nieuw om berichten te versturen in deze community.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Je bent nog niet lang genoeg lid van deze community om berichten te kunnen versturen.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-mailadres verifiëren';

  @override
  String get accountLimitedNotice =>
      'Berichten sturen is gepauzeerd voor je account. Kijk in je e-mail voor één snelle stap om verder te gaan.';

  @override
  String get messagingPausedTextDidNotGoThrough =>
      'Mijn sms is niet aangekomen';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Mail $supportEmail en iemand van ons team bekijkt je account. Je kunt ook reageren op de e-mail die we je hebben gestuurd.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Land waar je bent';

  @override
  String get messagingPausedHelpCopyDetails => 'Gegevens kopiëren';

  @override
  String get messagingPausedHelpEmailSupport => 'Support mailen';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Account-ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Gebruikersnaam: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Account aangemaakt: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Land: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Die bestanden zijn te groot om samen te versturen';

  @override
  String get chatAttachmentDropToUpload => 'Zet bestanden neer om te uploaden';

  @override
  String get chatAttachmentDropToSend =>
      'Laat bestanden vallen om nu te verzenden';

  @override
  String get voiceMessageTitle => 'Spraakbericht';

  @override
  String get voiceMessageHoldHint =>
      'Houd ingedrukt om op te nemen. Sleep naar de prullenbak om te verwijderen, schuif omhoog om te vergrendelen of laat los om te verzenden.';

  @override
  String get voiceMessageDiscard => 'Spraakbericht weggooien';

  @override
  String get voiceMessageSend => 'Spraakbericht verzenden';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kan opname niet starten. Geef microfoontoegang.';

  @override
  String get voiceMessageMicInUse =>
      'Verlaat het videogesprek om een spraakbericht op te nemen.';

  @override
  String get voiceMessageRecordingFailed =>
      'Opname mislukt. Probeer het opnieuw.';

  @override
  String get voiceMessageSendFailed =>
      'Spraakbericht kan niet worden verzonden. Probeer het opnieuw.';

  @override
  String get voiceMessagePlay => 'Afspelen';

  @override
  String get voiceMessagePause => 'Pauzeren';

  @override
  String get voiceMessageSeekForward => 'Spoel vooruit';

  @override
  String get voiceMessageSeekBackward => 'Terugspoelen';

  @override
  String get chatAttachmentEditTitle => 'Bijlage bewerken';

  @override
  String get chatAttachmentFilenameLabel => 'Bestandsnaam';

  @override
  String get chatAttachmentDescriptionLabel => 'Beschrijving';

  @override
  String get chatAttachmentDescriptionHint => 'Optionele alternatieve tekst';

  @override
  String get chatAttachmentSpoilerLabel => 'Markeren als spoiler';

  @override
  String get chatAttachmentRemove => 'Bijlage verwijderen';

  @override
  String get chatAttachmentDownload => 'Downloaden';

  @override
  String get chatAttachmentDownloadedToast => 'Opgeslagen in foto\'s';

  @override
  String get chatAttachmentDownloadFailedToast => 'Kon bijlage niet downloaden';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName heeft toegang tot je fotoalbum nodig om deze bijlage op te slaan.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Bijlage verlopen';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uitvouwen ($count regels)',
      one: 'Uitvouwen ($count regel)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels verbergen',
      one: '$count regel verbergen',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uitvouwen ($count rijen)',
      one: 'Uitvouwen ($count rij)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alles inklappen ($count rijen)',
      one: 'Alles inklappen ($count rij)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count regels over)',
      one: '... ($count regel over)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count rijen over)',
      one: '... ($count rij over)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Bekijk hele bestand';

  @override
  String get chatTextualPreviewChangeLanguage => 'Taal wijzigen';

  @override
  String get chatTextualPreviewSearchLanguage => 'Taal zoeken…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaxiskleuring';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Geen resultaten gevonden';

  @override
  String get chatTextualPreviewMoreOptions => 'Meer opties';

  @override
  String get chatTextualPreviewWrapText => 'Tekstterugloop';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Bestand is te groot voor inline voorbeeld (limiet $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Kan voorbeeld niet laden.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Platte tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiëren';

  @override
  String get chatAttachmentSourceGallery => 'Galerij';

  @override
  String get chatAttachmentSourceCamera => 'Camera';

  @override
  String get chatAttachmentSourceBrowse => 'Bestanden doorzoeken';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler weergeven';

  @override
  String get matureMediaRevealButton => 'Tonen';

  @override
  String get matureMediaRevealLabel => 'Gevoelige media tonen';

  @override
  String get matureMediaAppLockedLabel =>
      'Gevoelige media zijn verborgen op iPhone en iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Gevoelige media zijn verborgen voor je account.';

  @override
  String get matureContentTitle => 'Inhoud voor volwassenen';

  @override
  String get matureCommunityTitle => 'Community voor volwassenen';

  @override
  String get matureCategoryTitle => 'Categorie voor volwassenen';

  @override
  String get matureChannelTitle => 'Kanaal voor volwassenen';

  @override
  String get communityContentWarningTitle =>
      'Waarschuwing over community-inhoud';

  @override
  String get categoryContentWarningTitle =>
      'Waarschuwing over categorie-inhoud';

  @override
  String get channelContentWarningTitle => 'Waarschuwing over kanaalinhoud';

  @override
  String get defaultContentWarningBody => 'Dit bevat gevoelige inhoud.';

  @override
  String get matureCommunityBody =>
      'Deze community is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureCategoryBody =>
      'Deze categorie is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureChannelBody =>
      'Dit kanaal is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureVoiceChannelBody =>
      'Dit spraakkanaal is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureLinkChannelBody =>
      'Dit linkkanaal is gemarkeerd voor inhoud voor volwassenen en kan materiaal openen dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureCommunityUnavailableBody =>
      'Deze community voor volwassenen is niet beschikbaar voor je account.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Deze categorie voor volwassenen is niet beschikbaar voor je account.';

  @override
  String get matureChannelUnavailableBody =>
      'Dit kanaal voor volwassenen is niet beschikbaar voor je account.';

  @override
  String get matureContentAppLockedBody =>
      '18+-inhoud staat uit op iPhone en iPad. Om communities en kanalen die als 18+ zijn gemarkeerd hier te bekijken, open je Fluxer op het web of in de desktop-app, ga je in je instellingen naar \"Privacy\" en schakel je \"18+-inhoud toestaan op iPhone en iPad\" in.';

  @override
  String get matureMessageHiddenPreview => 'Bericht in een 18+-kanaal';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer is niet beschikbaar voor dit account';

  @override
  String get ageRangeUnderMinimumBody =>
      'De leeftijdscategorie die je Apple Account deelt, is jonger dan 13. Fluxer is alleen voor mensen van 13 jaar en ouder.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'The age range shared by your Google Account is under 13. Fluxer is only for people aged 13 and over.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Mature content stays off because the age range on your Apple Account is under 18. The age range stays on this device and isn\'t sent to Fluxer.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Mature content stays off because the age range on your Google Account is under 18. The age range stays on this device and isn\'t sent to Fluxer.';

  @override
  String get matureMediaBlurSkipTitle =>
      'Show images and videos in 18+ channels without the blur';

  @override
  String get matureMediaBlurSkipBody =>
      'In some countries, images and videos in 18+ channels start blurred and you tap each one to show it. To skip the tapping, you can share the age range on your Apple Account. Fluxer only gets the age range if it\'s 18 or over. An age range under 18 stays on this device.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      'In some countries, images and videos in 18+ channels start blurred and you tap each one to show it. To skip the tapping, you can share the age range on your Google Account. Fluxer only gets the age range if it\'s 18 or over. An age range under 18 stays on this device.';

  @override
  String get matureMediaBlurSkipHelpLink => 'Learn more about 18+ content';

  @override
  String get matureMediaBlurSkipButton => 'Share age range';

  @override
  String get matureMediaBlurSkipFailed =>
      'Fluxer couldn\'t use your age range. Please try again later.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google hasn\'t verified the age on your Google Account, so Fluxer can\'t use it to skip the blur. You can still tap each image or video to show it.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Sharing the age range on your Google Account needs the copy of Fluxer from Google Play.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      'Google Play needs one more step before it can share an age range. Open the Play Store to finish it, then come back and press \"Share age range\" again.';

  @override
  String get communityAdultsOnlyMessage => 'This community is for adults only.';

  @override
  String get ageRangeUnlockDeclined =>
      'No age range was shared, so images and videos in 18+ channels still start blurred. You can still tap each one to show it.';

  @override
  String get ageRangeUnlockUnavailableGoogle =>
      'Google Play couldn\'t share an age range on this device. Check that the Play Store and Google Play services are up to date, then try again.';

  @override
  String get ageRangeUnlockNotNeeded =>
      'Images and videos in 18+ channels don\'t start blurred where you are, so you don\'t need to share an age range.';

  @override
  String get ageRangeUnlockDeviceNotTrusted =>
      'Google Play couldn\'t confirm this device, so Fluxer can\'t use an age range from it. This can happen on devices that aren\'t Play Protect certified.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Your account needs a date of birth before Fluxer can use your age range.';

  @override
  String get matureContentProceedButton => 'Doorgaan';

  @override
  String get matureContentUnderstandButton => 'Ik begrijp het';

  @override
  String get matureContentOpenLinkButton => 'Link openen';

  @override
  String get sensitiveContentFriendDmLabel => 'Directe berichten van vrienden';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Directe berichten van anderen';

  @override
  String get sensitiveContentGuildLabel => 'Berichten in communitykanalen';

  @override
  String get sensitiveContentFilterShow => 'Tonen';

  @override
  String get sensitiveContentFilterBlur => 'Vervagen';

  @override
  String get sensitiveContentFilterBlock => 'Blokkeren';

  @override
  String get sensitiveContentResetButton => 'Opnieuw instellen';

  @override
  String get sensitiveContentSaveButton => 'Opslaan';

  @override
  String get sensitiveContentAppLockedHint =>
      'Om hier \"Tonen\" te kiezen, open je Fluxer op het web of in de desktop-app, ga je in je instellingen naar \"Privacy\" en schakel je \"18+-inhoud toestaan op iPhone en iPad\" in.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return 'Uploaden $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Verloopt op $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Vervalt tussen $start en $end';
  }

  @override
  String get connectionsTitle => 'Verbindingen';

  @override
  String connectionsDescription(String productName) {
    return 'Koppel externe accounts en domeinen aan je $productName-profiel. Geverifieerde koppelingen worden op je profiel weergegeven zodat anderen ze kunnen zien.';
  }

  @override
  String get connectionsEmptyTitle => 'Nog geen verbindingen';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Koppel je Bluesky-account of verifieer domeineigendom om ze op je profiel weer te geven.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifieer domeineigendom om het op je profiel weer te geven.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domein';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky-verbinding toevoegen';

  @override
  String get connectionsAddDomainAriaLabel => 'Domeinverbinding toevoegen';

  @override
  String get connectionEdit => 'Bewerken';

  @override
  String get connectionRemove => 'Verwijderen';

  @override
  String get connectionVerifiedLabel => 'Deze verbinding is geverifieerd.';

  @override
  String get connectionUnverifiedLabel =>
      'Deze verbinding is niet geverifieerd.';

  @override
  String get connectionAddTitle => 'Verbinding toevoegen';

  @override
  String get connectionTypeLabel => 'Verbindingstype';

  @override
  String get connectionHandleLabel => 'Gebruikersnaam';

  @override
  String get connectionDomainLabel => 'Domein';

  @override
  String get connectionHandlePlaceholder => 'gebruikersnaam.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'voorbeeld.nl';

  @override
  String get connectionAlreadyExists => 'Je hebt deze verbinding al.';

  @override
  String get connectionConnectBluesky => 'Verbind met Bluesky';

  @override
  String get connectionContinue => 'Doorgaan';

  @override
  String get connectionVerifyTitle => 'Verbinding verifiëren';

  @override
  String get connectionVerifyInstructions =>
      'Gebruik het onderstaande record om eigendom van het domein te bewijzen.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT-record';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Waarde';

  @override
  String get connectionCopyHost => 'Host kopiëren';

  @override
  String get connectionCopyValue => 'Waarde kopiëren';

  @override
  String get connectionCopied => 'Gekopieerd!';

  @override
  String get connectionTokenFileTitle => 'Tokenbestand aanbieden';

  @override
  String get connectionTokenFileDescription =>
      'Download **fluxer-verification** en plaats dit in je **.well-known** map zodat we het domein kunnen valideren.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification downloaden';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Het bestand bevat de verificatietoken die we ophalen van **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Fluxer-verificatie opslaan';

  @override
  String get connectionVerifyButton => 'Verifiëren';

  @override
  String get connectionBack => 'Terug';

  @override
  String get connectionEditTitle => 'Verbinding bewerken';

  @override
  String get connectionEditDescription =>
      'Kies wie deze verbinding op je profiel kan zien.';

  @override
  String get connectionVisibilityEveryone => 'Iedereen';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Sta iedereen toe deze verbinding op je profiel te zien';

  @override
  String get connectionVisibilityFriends => 'Vrienden';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Sta je vrienden toe deze verbinding te zien';

  @override
  String get connectionVisibilityCommunityMembers => 'Communityleden';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Sta leden van communities waar je lid van bent toe om deze verbinding te zien';

  @override
  String get connectionRemoveTitle => 'Verbinding verwijderen';

  @override
  String get connectionRemoveDescription =>
      'Weet je zeker dat je deze verbinding wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get connectionRemoveConfirm => 'Verwijderen';

  @override
  String get connectionsLoadError => 'Verbindingen konden niet worden geladen';

  @override
  String get connectionsReorderError => 'Volgorde bijwerken mislukt';

  @override
  String get connectionInitiateFailed =>
      'Kon de verificatie niet starten. Probeer het opnieuw.';

  @override
  String get connectionVerifyFailed =>
      'Kon niet verifiëren. Controleer uw DNS-record en probeer het opnieuw.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Kon de Bluesky-autorisatie niet starten.';

  @override
  String get connectionUpdateFailed => 'Kon de verbinding niet bijwerken';

  @override
  String get connectionRemoveFailed => 'Verbinding kon niet worden verwijderd';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verificatie opgeslagen';

  @override
  String get connectionTokenSaveFailedToast => 'Kon het bestand niet opslaan';

  @override
  String get connectionEnterHandle => 'Voer een Bluesky-handle in.';

  @override
  String get connectionEnterDomain => 'Voer een domein in.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Link your accounts or verify domain ownership to display them on your profile.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return 'Add $providerName connection';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Connect with $providerName';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName opens in your browser. Sign in there to connect your account.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Couldn\'t start $providerName authorization.';
  }

  @override
  String get connectionUnavailable => 'No longer available';

  @override
  String get lookAndFeelThemeSectionTitle => 'Thema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Kies het systeemuiterlijk of een donker, steenkool of licht uiterlijk.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Hoog dynamisch bereik';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Bepaal hoe HDR-afbeeldingen worden weergegeven op HDR-compatibele schermen.';

  @override
  String get lookAndFeelHdrFullName => 'Volledig dynamisch bereik';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Toon HDR-afbeeldingen met volledige helderheid en kleurbereik.';

  @override
  String get lookAndFeelHdrStandardName => 'Standaardbereik';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR-afbeeldingen omzetten naar standaardbereik, waardoor de piekhelderheid wordt verminderd.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Weergavemodus met hoog dynamisch bereik';

  @override
  String get lookAndFeelThemeDark => 'Donker thema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Donker thema (oud)';

  @override
  String get lookAndFeelThemeCoal => 'Kolenzwart thema';

  @override
  String get lookAndFeelThemeLight => 'Licht thema';

  @override
  String get lookAndFeelThemeSystem => 'Systeemthema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Thema synchroniseren op al je apparaten';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Wanneer ingeschakeld, worden themawijzigingen gesynchroniseerd met al je apparaten. Wanneer uitgeschakeld, gebruikt dit apparaat zijn eigen thema-instelling.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Systeemthema schakelt synchronisatie automatisch uit om de voorkeur van uw systeem op dit apparaat te volgen.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Kon de thema-instellingen niet synchroniseren met je account. Probeer het opnieuw.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Themakleuren';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Pas afzonderlijke themakleuren aan voor dit apparaat.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode bewerken';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronisatie met Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Kleuren uit Theme Studio gebruiken';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Wanneer ingeschakeld, worden kleurwijzigingen uit Theme Studio op desktop toegepast op dit apparaat. Wanneer uitgeschakeld, houdt dit apparaat zijn eigen kleuren.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Kleurwijzigingen naar Theme Studio sturen';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Wanneer ingeschakeld, worden kleuren die je hier wijzigt gesynchroniseerd met Theme Studio op je andere apparaten. Wanneer uitgeschakeld, houdt Theme Studio op desktop zijn eigen kleuren.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Kleurwijzigingen uit Theme Studio op desktop worden niet toegepast op dit apparaat.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Belangrijkste kleuren';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Als je een chatachtergrond hebt ingesteld, zie je deze kleur niet.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Alle kleuren voor $mode herstellen';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Themakleuren herstellen?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Hiermee verwijder je je aangepaste kleuren voor $mode op dit apparaat.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Merk en knoppen';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat en berichten';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Zijbalken en navigatie';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Kopteksten';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Embeds en vermeldingen';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Accenten en waarschuwingen';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Vlakken en bedieningselementen';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Lettergrootte chats';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Pas de lettergrootte aan in het chatvenster.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Lettergrootte chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Zoomniveau van app';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Pas het zoomniveau van de app aan.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Chatachtergrond';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Kies een achtergrond voor je chat. Deze blijft op dit apparaat.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Deze instelling blijft op dit apparaat';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Chatachtergrond wordt alleen op dit apparaat opgeslagen en synchroniseert niet met andere apparaten.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Standaard';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Aangepaste afbeelding';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Sterrenveld';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Kleur $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Verloop $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Achtergrond dimmen';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Kon deze afbeelding niet als achtergrond instellen.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Berichten';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Kies hoe berichten worden weergegeven in chatkanalen.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Ruimte tussen berichtengroepen';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Weergavemodus berichten';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Comfortabel';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Ruime lay-out met duidelijke visuele scheiding tussen berichten.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Compact';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Toont zo veel mogelijk berichten met minimale tussenruimte.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Gebruikersavatars verbergen';

  @override
  String get lookAndFeelInterfaceTitle => 'Interface';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Pas interface-elementen en -gedrag aan.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Typindicatoren in de kanalenlijst';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Kies hoe type-indicatoren worden weergegeven in de kanaallijst wanneer iemand in een kanaal typt.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Typindicator + avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Typindicator met gebruikersavatars tonen in de kanaallijst';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Alleen typindicator';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Toon alleen de typindicator zonder avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Verborgen';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Typindicatoren niet tonen in de kanalenlijst';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Typen in geselecteerd kanaal tonen';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Wanneer uitgeschakeld (standaard), verschijnen typindicatoren niet in het kanaal dat je momenteel bekijkt.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'algemeen';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Toetsenbordtips';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Bepaal of sneltoetstips in de pop-ups worden weergegeven.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Verberg toetsenbordhints in tooltips';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Wanneer ingeschakeld, worden snelkoppelingbadges verborgen in tooltip-pop-ups.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Zijbalk van de community';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Configure hoe de zijbalk van de community directe berichten weergeeft.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count communities zijn tijdelijk niet beschikbaar vanwege een flux-condensatorstoring.',
      one:
          '1 community is tijdelijk niet beschikbaar vanwege een flux-condensatorstoring.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Community tijdelijk niet beschikbaar';

  @override
  String get guildUnavailableDescription =>
      'Er is iets misgegaan. We werken eraan.';

  @override
  String get guildNotFoundTitle => 'Dit is niet de community die je zoekt.';

  @override
  String get guildNotFoundDescription =>
      'De community die je zoekt is mogelijk verwijderd of je hebt er geen toegang toe.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName is momenteel alleen toegankelijk voor medewerkers van $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'tijdelijk niet beschikbaar';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DMs samenvouwen in map';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Wanneer ingeschakeld, worden ongelezen DM\'s in de zijbalk van de community samengeklapt in een map op de $productName-knop. Klik op de $productName-knop terwijl je op de DM-pagina bent om de map uit te vouwen of in te klappen.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Communities openen in je laatste kanaal';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Als je op een community tikt, ga je direct naar het laatste kanaal dat je daar hebt bekeken. Veeg naar rechts om de kanaallijst te zien.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalenlijst';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Bepaal hoe ongelezen berichten in gedempte kanalen worden aangegeven in kanalenlijsten.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Ongelezenindicator tonen op gedempte kanalen';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Wanneer ingeschakeld, tonen gedempte kanalen een vervaagde indicator voor ongelezen berichten aan de linkerkant. Vermeldingen verschijnen nog steeds, ongeacht deze instelling.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Nu actief';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Bepaal hoe \'Nu actief\' in de app wordt weergegeven.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Nu actief op het startscherm tonen';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Toon Nu actief op het startscherm om vrienden te zien die actief zijn in spraakkanalen. Je ziet een voorbeeld, het kanaal, wie er al is en een snelle manier om deel te nemen.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Beheer de zichtbaarheid van favorieten in de hele app.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Wanneer ingeschakeld, kun je kanalen favoriet maken en verschijnen ze in de sectie Favorieten. Wanneer uitgeschakeld, worden alle favorietgerelateerde UI-elementen (knoppen, menu-items) verborgen. Je bestaande favorieten blijven behouden.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Sterkanalen vanuit de chatkop om ze hier te bewaren.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Jouw persoonlijke plek voor snelle toegang tot kanalen, DM\'s en groepen die je belangrijk vindt. Tik op de ster bij een kanaal om het hier toe te voegen.';

  @override
  String get favoritesWelcomeTip =>
      'Niet voor jou? Je kunt het altijd uitschakelen.';

  @override
  String get favoritesDisableButton => 'Hide Favorite channels';

  @override
  String get favoritesAddedToast => 'Added to Favorite channels';

  @override
  String get favoritesRemovedToast => 'Removed from Favorite channels';

  @override
  String get favoritesHiddenToast => 'Favorite channels hidden';

  @override
  String get favoritesMute => 'Mute Favorite channels';

  @override
  String get favoritesUnmute => 'Unmute Favorite channels';

  @override
  String get favoritesHeaderMenu => 'Open Favorite channels menu';

  @override
  String get favoritesCreateCategory => 'Categorie aanmaken';

  @override
  String get favoritesCategoryNameLabel => 'Categorienaam';

  @override
  String get favoritesHideMutedChannels => 'Gedempte kanalen verbergen';

  @override
  String get favoritesShowMutedChannels => 'Gedempte kanalen tonen';

  @override
  String get favoritesSetNickname => 'Nickname instellen';

  @override
  String get favoritesNicknameLabel => 'Bijnaam';

  @override
  String get favoritesSaveNickname => 'Nickname opslaan';

  @override
  String get favoritesMoveToCategory => 'Verplaatsen naar categorie';

  @override
  String get favoritesUncategorized => 'Ongecategoriseerd';

  @override
  String get favoritesOtherCategory => 'Overig';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Dit verbergt alle favorieten-gerelateerde UI-elementen, inclusief knoppen en menu-items. Je bestaande favorieten blijven behouden en kunnen op elk moment opnieuw worden ingeschakeld via Instellingen > Geavanceerd > Uiterlijk.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direct bericht';

  @override
  String get messagesMediaDisplayGroupTitle => 'Weergave';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Bepaal hoe berichten, media en andere inhoud worden weergegeven.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Pas mediagroottevoorkeuren en knoppen aan.';

  @override
  String get messagesMediaInputGroupTitle => 'Invoer';

  @override
  String get messagesMediaInputGroupDescription =>
      'Pas de instellingen voor het invoeren van berichten aan.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Zijbalk';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Configureer hoe de community-zijbalk wordt weergegeven.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Gedempte kanalen standaard verbergen';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Verberg gedempte kanalen automatisch in de zijbalk wanneer je nieuwe communities toevoegt';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Gedempte kanalen standaard verbergen?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'In nieuwe communities waar je lid van wordt, worden gedempte kanalen automatisch verborgen. Wil je deze instelling ook toepassen op al je bestaande communities?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Gedempte kanalen niet meer standaard verbergen?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'In nieuwe communities waar je lid van wordt, worden gedempte kanalen niet meer automatisch verborgen. Wil je gedempte kanalen ook weergeven in al je bestaande communities?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Toepassen op alle communities';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'In alle communities weergeven';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Alleen nieuwe communities';

  @override
  String get messagesMediaDisplaySectionTitle => 'Mediaweergave';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Bepaal hoe afbeeldingen, video\'s en andere media worden weergegeven. Alle media worden verkleind en geconverteerd. Extreem grote bestanden die niet tot een voorbeeld kunnen worden gecomprimeerd, worden ongeacht deze instellingen niet ingesloten.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Wanneer als links in chats geplaatst';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Wanneer rechtstreeks geüpload naar $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Linkvoorbeelden';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Bepaal hoe websitekoppelingen worden voorvertonen in chats';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Ingesloten inhoud en voorbeelden van weblinks tonen';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reacties';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Emoji-reacties op berichten instellen';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Toon emojireacties op berichten';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoilerinhoud';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Bepaal hoe spoilerinhoud wordt weergegeven';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Toon spoilerinhoud';

  @override
  String get messagesMediaSpoilersOnClickName => 'Bij klikken';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Toon spoilerinhoud na klikken';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'In kanalen die ik modereer';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Altijd spoilerinhoud tonen in kanalen waar je de machtiging \"Berichten beheren\" hebt';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Altijd';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoilerinhoud altijd tonen';

  @override
  String get messagesMediaSizeSectionTitle => 'Voorkeuren voor mediagrootte';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Pas de maximale weergavegrootte aan voor ingesloten en bijgevoegde media. Kleinere formaten nemen minder schermruimte in beslag, terwijl grotere formaten meer details tonen.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media van links (embeds)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Geüploade bijlagen';

  @override
  String get messagesMediaSizeCompactName => 'Compact (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Kleinere mediagrootte';

  @override
  String get messagesMediaSizeComfortableName => 'Comfortabel (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Grotere mediagrootte met meer details';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-gedrag';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Bepaal hoe GIF\'s in de chat worden ingevoegd';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'GIF\'s automatisch verzenden zodra je ze selecteert';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Camera-uploads';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Kies of foto\'s en video\'s die met de camera in de app zijn gemaakt, op je apparaat worden bewaard';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Opslaan op apparaat';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Automatisch aanvullen van expressies (dubbele punt-aanvulling)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Bepaal wat er wordt weergegeven in de expressie-autocomplete wanneer je een dubbele punt typt. Pas de suggesties aan om aan je voorkeuren te voldoen.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Standaardemoji\'s tonen in suggesties voor expressies';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Aangepaste emoji\'s tonen in suggesties voor expressies';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Toon stickers in suggesties voor expressies';

  @override
  String get accessibilitySaturationTitle => 'Verzadiging';

  @override
  String get accessibilityVisualGroupTitle => 'Weergave';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Links altijd onderstrepen';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Alternatieve tekst op afbeeldingen weergeven';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Toon alternatieve tekst onder afbeeldingen wanneer deze beschikbaar is.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Doorgestreepte tekst dimmen';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Voorbeelden van DM-berichten';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Voorbeeldmodus DM-berichten';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Alle berichten';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Toon berichtvoorbeelden voor alle DM-gesprekken';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Alleen ongelezen DM\'s';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Toon alleen berichtvoorbeelden voor DM\'s met ongelezen berichten';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Geen';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Geen berichtvoorbeelden tonen in de DM-lijst';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Schermlezer';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Configureer hoe $productName werkt met schermlezers.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Nieuwe berichten aankondigen';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Laat schermlezers nieuwe berichten aankondigen zodra ze binnenkomen in het open kanaal. Meldingsgeluiden worden niet beïnvloed.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekst naar spraak';

  @override
  String get accessibilityTtsGroupDescription =>
      'Kies een snelheid voor gesproken tekst.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Afspeelsnelheid spraak';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Voorbeeld afspelen';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Voorbeeld stoppen';

  @override
  String get accessibilityPreviewButtonLabel => 'Voorbeeldknop';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Dit is hoe links worden weergegeven: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Voorbeeldgebruiker';

  @override
  String get accessibilityKeyboardGroupTitle => 'Toetsenbord';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Focusring tonen op chattekstgebied';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Esc-toets sluit toetsenbordmodus af';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Sneltoetsen voor contextmenu weergeven';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Bevestigen voor het starten van oproepen';

  @override
  String get accessibilityAnimationGroupTitle => 'Animatie';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Verminderde beweging is ingeschakeld, dus animaties van content zijn standaard gepauzeerd. Je kunt ze nog steeds inschakelen om ze af te spelen.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Geanimeerde emoji\'s afspelen';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'GIF\'s automatisch afspelen';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'GIF\'s automatisch afspelen wanneer het venster van $productName actief is';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Wordt afgespeeld ondanks verminderde beweging.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Gepauzeerd door verminderde beweging. Schakel in om geanimeerde emoji\'s af te blijven spelen.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Gepauzeerd door verminderde beweging. Schakel in om GIF\'s af te spelen.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Stickeranimaties';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Voorkeur voor stickeranimatie';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Altijd animeren';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Stickers worden altijd geanimeerd';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animatie bij interactie';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Stickers animeren als je erop tikt';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Stickers animeren wanneer je ze aanwijst of ermee interacteert';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nooit animeren';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Stickers worden nooit geanimeerd';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Altijd animeren ondanks verminderde beweging.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Beperkte beweging zorgt ervoor dat stickers alleen bij interactie animeren. Kies \'altijd animeren\' om dit te overschrijven.';

  @override
  String get accessibilityMotionGroupTitle => 'Beweging';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Instelling voor minder beweging synchroniseren met het systeem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Gebruik de voorkeur voor verminderde beweging van dit apparaat, of pas deze hieronder aan.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Beweging verminderen';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Schakel animaties en overgangen uit. Dit wordt momenteel beheerd via je systeeminstellingen.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Schakel animaties en overgangen in de hele app uit.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Op het tabblad Animatie bepaal je zelf hoe geanimeerde emoji\'s, GIF\'s en stickers worden afgespeeld.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Gesprek starten?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Weet je zeker dat je dit gesprek wilt starten?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Oproep starten';

  @override
  String get accessibilityTtsSampleDescription =>
      'Hoor de voorbeeldzin uitgesproken met de gekozen snelheid.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, ik kom uit de toekomst. Ik ben hierheen gekomen met een tijdmachine die jij hebt uitgevonden. Nu heb ik je hulp nodig om terug te gaan naar het jaar 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Spraaksynthese is niet beschikbaar op dit apparaat.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Spraakweergave mislukt. Probeer het opnieuw of controleer of de audio-uitvoer werkt.';

  @override
  String get ttsSubstitutionUnknownUser => 'onbekende gebruiker';

  @override
  String get ttsSubstitutionUnknownRole => 'onbekende rol';

  @override
  String get ttsSubstitutionUnknownChannel => 'onbekend kanaal';

  @override
  String get ttsSubstitutionCodeBlock => 'codeblok';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'slash $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName zei: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Antwoord op $replyAuthorName: $authorName zei: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'stuurde een sticker';

  @override
  String get ttsSentAttachment => 'heeft een bijlage verzonden';

  @override
  String ttsSentAttachments(int count) {
    return '$count bijlagen verzonden';
  }

  @override
  String get ttsSentEmbed => 'heeft een embed verstuurd';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author heeft $summary verzonden';
  }

  @override
  String get dmListSentAnAttachment => 'Heeft een bijlage verstuurd';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username heeft een bericht vastgezet in dit kanaal.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username heeft $userName toegevoegd aan de groep.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username heeft iemand aan de groep toegevoegd.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username heeft de groep verlaten.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username heeft $userName uit de groep verwijderd.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username heeft iemand uit de groep verwijderd.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username heeft de kanaalnaam gewijzigd naar $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username heeft de kanaalnaam gewijzigd.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username heeft het kanaalpictogram gewijzigd.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username is een gesprek gestart.';
  }

  @override
  String get systemCallJoinTheCall => 'Deelnemen aan gesprek';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username is een gesprek gestart dat $duration duurde.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Je hebt een oproep van $username gemist die $duration duurde.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Je hebt een oproep gemist van $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'een paar seconden';

  @override
  String get systemCallDurationMinute => 'een minuut';

  @override
  String get systemCallDurationOneYear => '1 jaar';

  @override
  String get systemCallDurationOneMonth => '1 maand';

  @override
  String get systemCallDurationOneWeek => '1 week';

  @override
  String get systemCallDurationOneDay => '1 dag';

  @override
  String get systemCallDurationOneHour => '1 uur';

  @override
  String systemCallDurationYears(int count) {
    return '$count jaar';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count maanden';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count weken';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dagen';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count uur';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minuten';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Update $productName om dit bericht te bekijken.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Bevestiging spraakverbinding';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Je bent al verbonden met dit spraakkanaal vanaf $count andere apparaten. Wat wil je doen?',
      one:
          'Je bent al verbonden met dit spraakkanaal vanaf 1 ander apparaat. Wat wil je doen?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'You\'re already using all $limit allowed connections for this voice channel. Switch to this device or cancel.',
      one:
          'You\'re already using the one allowed connection for this voice channel. Switch to this device or cancel.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Overschakelen naar dit apparaat';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Deelnemen (andere verbindingen behouden)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Niks doen, ik wil niet deelnemen';

  @override
  String get voiceJoinFailedTitle => 'Kon geen spraakverbinding maken';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Kon uw andere apparaten niet verbreken. Probeer het later opnieuw.';

  @override
  String get voiceChannelJoin => 'Deelnemen aan spraakkanaal';

  @override
  String get voiceCallJoin => 'Deelnemen aan gesprek';

  @override
  String get voiceChannelJoinConnect => 'Verbinden met spraakchat';

  @override
  String get voiceChannelNoConnectPermission =>
      'Je hebt geen toestemming om deel te nemen aan dit spraakkanaal';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Audio van je microfoon, camerabeelden en gedeelde scherminhoud zijn van begin tot eind versleuteld.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Audio van je microfoon, camerabeelden en gedeelde scherminhoud zijn van begin tot eind versleuteld.';

  @override
  String get voiceChannelE2eeBroken =>
      'End-to-end-versleuteling is niet beschikbaar omdat een deelnemer in dit spraakkanaal deze niet ondersteunt.';

  @override
  String get voiceCallE2eeBroken =>
      'End-to-end-versleuteling is niet beschikbaar omdat een deelnemer in dit gesprek deze niet ondersteunt.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Deze client moet worden bijgewerkt voordat u deelneemt aan dit versleutelde gesprek.';

  @override
  String get voiceEngineUnsupportedError =>
      'This call uses Fluxer\'s new voice system, which isn\'t available in this app yet.';

  @override
  String get voiceEngineUnavailableError =>
      'The new voice system is unavailable right now. Try again shortly.';

  @override
  String get voiceUdpBlockedError =>
      'Your network blocks the connection voice needs (UDP).';

  @override
  String get voiceOverLimitError =>
      'You left the call because your camera or screen share kept using more than its limit.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Je microfoon kon niet worden gestart. Je bent nog steeds in het gesprek.';

  @override
  String get voiceChannelStatusConnecting => 'Verbinden…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobiel apparaat';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Desktopapparaat';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Door community gedempt';

  @override
  String get voiceParticipantTooltipMuted => 'Gedempt';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Door de community gedempt';

  @override
  String get voiceParticipantTooltipDeafened => 'Geluid uitgeschakeld';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Verbinding: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deelnemers',
      one: '1 deelnemer',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Verlaten';

  @override
  String get voiceControlMute => 'Dempen';

  @override
  String get voiceControlUnmute => 'Dempen opheffen';

  @override
  String get voiceControlDeafen => 'Geluid uitschakelen';

  @override
  String get voiceControlUndeafen => 'Geluid inschakelen';

  @override
  String get voiceControlVideo => 'Video';

  @override
  String get voiceControlMoreOptions => 'More options';

  @override
  String get voiceControlInputSettings => 'Input settings';

  @override
  String get voiceControlOutputSettings => 'Output settings';

  @override
  String get voiceControlCameraSettings => 'Camera settings';

  @override
  String get voiceControlScreenShareSettings => 'Screen share settings';

  @override
  String get voiceControlStartScreenShare => 'Share your screen';

  @override
  String get voiceControlStopScreenShare => 'Stop sharing';

  @override
  String get voiceControlFlipCamera => 'Camera omdraaien';

  @override
  String get voiceControlScreenShare => 'Scherm delen';

  @override
  String get voiceScreenShareNotificationText => 'Uw scherm wordt gedeeld.';

  @override
  String get voiceControlDisconnect => 'Verbinding verbreken';

  @override
  String get voiceInChat => 'In spraakchat';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Verbinding mislukt';

  @override
  String get voiceConnectionRetry => 'Opnieuw proberen';

  @override
  String get voiceConnectionDismiss => 'Sluiten';

  @override
  String get voiceCallControlsSheetLabel => 'Bediening spraakoproep';

  @override
  String get voiceCallBarOpenCallHint => 'Opens the call';

  @override
  String get voiceParticipantSpeaking => 'Speaking';

  @override
  String get voiceParticipantOptionsAction => 'Participant options';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count more devices',
      one: 'Show 1 more device',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return 'Participant options for $name';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Collapse devices';

  @override
  String get voiceFocusShowMembers => 'Show members';

  @override
  String get voiceFocusHideMembers => 'Hide members';

  @override
  String get voiceFocusResizeMembersRow => 'Resize members row';

  @override
  String get voicePipReturnToCallLabel => 'Return to call';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name joined';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name left';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people joined',
      one: '1 person joined',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people left',
      one: '1 person left',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Someone';

  @override
  String get voiceAnnounceConnected => 'Connected to voice';

  @override
  String get voiceAnnounceReconnecting => 'Reconnecting to voice';

  @override
  String get voiceAnnounceReconnected => 'Reconnected to voice';

  @override
  String get voiceAnnounceDisconnected => 'Disconnected from voice';

  @override
  String get voiceAnnounceMoved => 'Now in a different voice channel';

  @override
  String get voiceAnnounceServerMuted => 'A moderator muted you';

  @override
  String get voiceAnnounceServerUnmuted => 'A moderator unmuted you';

  @override
  String get voiceAnnounceServerDeafened => 'A moderator deafened you';

  @override
  String get voiceAnnounceServerUndeafened => 'A moderator undeafened you';

  @override
  String get voiceAnnounceMicMuted => 'Microphone muted';

  @override
  String get voiceAnnounceMicUnmuted => 'Microphone unmuted';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Announce call joins and leaves';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Let screen readers say who joins or leaves the voice call you\'re in. Connection changes and moderator actions are always announced.';

  @override
  String get voiceConnectionDisconnected => 'Verbinding verbroken';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Latentie meten...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Ga naar $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Formaat van zijbalk wijzigen';

  @override
  String get voiceConnectionTitle => 'Spraakverbinding';

  @override
  String get voiceConnectionAdvancedStats => 'Geavanceerd';

  @override
  String get voiceShowCallAvatars => 'Avatars in gesprekken tonen';

  @override
  String get voiceShowConnectionId => 'Verbindings-ID tonen';

  @override
  String get voiceAudioProcessing => 'Audioverwerking';

  @override
  String get voiceConnectionSessionSection => 'Sessie';

  @override
  String get voiceConnectionDurationLabel => 'Duur';

  @override
  String get voiceConnectionParticipantsLabel => 'Deelnemers';

  @override
  String get voiceConnectionNetworkSection => 'Netwerk';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Verzenden';

  @override
  String get voiceConnectionReceiveLabel => 'Ontvangen';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency ms';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter ms';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'Microfoon dempen';

  @override
  String get userAreaUnmuteMicrophone => 'Microfoon inschakelen';

  @override
  String get userAreaUserSettings => 'Gebruikersinstellingen';

  @override
  String get voiceParticipantMenuViewProfile => 'Profiel bekijken';

  @override
  String get voiceParticipantMenuReport => 'Melden';

  @override
  String get voiceParticipantMenuFocus => 'Focus op deze persoon';

  @override
  String get voiceParticipantMenuUnfocus => 'Focus opheffen';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Microfoon dempen in community';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Geluid uitschakelen in community';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume van gebruiker';

  @override
  String get voiceParticipantMenuUserBalance => 'User balance';

  @override
  String get voiceBalanceCenter => 'Center';

  @override
  String voiceBalanceLeft(String percent) {
    return 'Left $percent';
  }

  @override
  String voiceBalanceRight(String percent) {
    return 'Right $percent';
  }

  @override
  String get voiceParticipantMenuConnectionVolume => 'Connection volume';

  @override
  String get voiceParticipantMenuStreamVolume => 'Streamvolume';

  @override
  String get voiceParticipantMenuStopStreaming => 'Stoppen met streamen';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Bekijken';

  @override
  String get voiceCallViewModeGrid => 'Raster';

  @override
  String get voiceCallViewModeFocus => 'Focus';

  @override
  String get voicePanelSettingsSectionTitle => 'Spraakinstellingen';

  @override
  String get voicePanelUseEarpieceLabel => 'Gebruik oortelefoon';

  @override
  String get voiceOutputRouteSpeaker => 'Luidspreker';

  @override
  String get voiceOutputRouteEarpiece => 'Oortelefoon';

  @override
  String get voiceOutputRouteHeadset => 'Koptelefoon';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Audio-uitvoer wijzigen';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Alleen video\'s tonen';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Toon alleen deelnemers die hun camera aan hebben staan.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Mijn camera tonen';

  @override
  String get voicePrioritizeSpeakersLabel => 'Sprekers voorrang geven';

  @override
  String get voiceTextChatShow => 'Chat weergeven';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen berichten',
      one: '$count ongelezen bericht',
    );
    return 'Toon chat met $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Cameratoestemming is vereist voor video.';

  @override
  String get voiceMicPermissionRequired =>
      'Geef toegang tot je microfoon om het dempen in dit gesprek op te heffen.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Kon het delen van het scherm niet starten. Probeer het opnieuw.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Scherm delen is geweigerd.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Scherm delen is niet beschikbaar op dit apparaat.';

  @override
  String get voiceWatchStream => 'Stream bekijken';

  @override
  String get voiceStopWatching => 'Stoppen met kijken';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Stop met het bekijken van de huidige stream';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Volledig scherm';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Volledig scherm sluiten';

  @override
  String get voiceScreenSharePickerTitle => 'Choose something to share';

  @override
  String get voiceScreenSharePickerChangeTitle => 'Change stream source';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Applications';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Entire screen';

  @override
  String get voiceScreenSharePickerShareAction => 'Share screen';

  @override
  String get voiceScreenSharePickerWindowFallback => 'App window';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Display';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'No application windows found';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Open an application window, then try again.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'No displays found';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Connect a display, then try again.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Failed to load shareable sources.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Stream settings';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Smoother video';

  @override
  String get voiceScreenSharePickerClearerText => 'Clearer text';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Entire system';

  @override
  String get voiceScreenShareAudioNone => 'No audio';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Checking screen recording permission...';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Screen recording permission required';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Open System Settings → Privacy & Security → Screen Recording, then allow $productName.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Still waiting for screen recording access';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Allow $productName under Screen Recording in System Settings. If it is already allowed, relaunch $productName so macOS applies it.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail => 'Hide preview thumbnail';

  @override
  String get voiceScreenShareChangeStream => 'Change stream';

  @override
  String get voiceScreenShareStreamQuality => 'Stream quality';

  @override
  String get voiceScreenShareResolution => 'Resolution';

  @override
  String get voiceScreenShareEndTooltip => 'End screen share';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Configure or end screen share';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Zoom $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Je zendt uit';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Je stream is live voor deelnemers.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video van iemand die je hebt geblokkeerd';

  @override
  String get voiceLiveBadge => 'Live';

  @override
  String get dmVoiceViewCall => 'Oproep bekijken';

  @override
  String get dmVoiceCallFullScreen => 'Volledig scherm';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Volledig scherm';

  @override
  String get dmVoiceStripStatusConnecting => 'Verbinden…';

  @override
  String get dmVoiceStripStatusInCall => 'In gesprek';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Spraakoproep';

  @override
  String get dmVoiceCallBarConnecting => 'Verbinden…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direct gesprek';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Groepsgesprek';

  @override
  String get dmVoiceCallBarIssueFallback => 'Probleem met spraak';

  @override
  String get dmVoiceFullscreenTitle => 'Spraak';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Stem verbonden';

  @override
  String get notificationsPageTitle => 'Meldingen';

  @override
  String get notificationsFilterUnreads => 'Ongelezen';

  @override
  String get notificationsFilterMentions => 'Vermeldingen';

  @override
  String get notificationsBookmarksTooltip => 'Opgeslagen berichten';

  @override
  String get notificationsMentionFilterTooltip => 'Vermeldingen filteren';

  @override
  String get notificationsMentionFiltersTitle => 'Vermeldingsfilters';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@everyone- en @here-vermeldingen opnemen';

  @override
  String get notificationsMentionIncludeRoles => 'Neem rolvermeldingen op';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Alle vermeldingen van de community opnemen';

  @override
  String get notificationsNoUnreadTitle => 'Geen ongelezen berichten';

  @override
  String get notificationsNoUnreadBody => 'Je bent helemaal bij.';

  @override
  String get notificationsNoMentionsTitle => 'Geen recente vermeldingen';

  @override
  String get notificationsNoMentionsBody =>
      'Al je @vermeldingen verschijnen hier 7 dagen lang.';

  @override
  String get notificationsMentionsEndTitle => 'Je hebt het einde bereikt';

  @override
  String get notificationsMentionsEndBody =>
      'Je hebt al je recente vermeldingen gezien. Geen zorgen, er komen er snel meer bij.';

  @override
  String get notificationsJump => 'Ga naar';

  @override
  String get notificationsRemoveMentionTooltip => 'Vermelding verwijderen';

  @override
  String get notificationsViewAllUnread => 'Alle ongelezen bekijken';

  @override
  String get notificationsMarkAsRead => 'Markeren als gelezen';

  @override
  String get notificationsExpand => 'Uitvouwen';

  @override
  String get notificationsCollapse => 'Inklappen';

  @override
  String get notificationsMessageUnavailable =>
      'Dit bericht kon niet worden geladen.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author heeft je vermeld in $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author heeft je geantwoord in $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author heeft je vermeld:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author heeft je geantwoord:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Antwoord sturen';

  @override
  String get notificationsRecentActivity => 'Recente activiteit';

  @override
  String get notificationsRemoveNotification => 'Melding verwijderen';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Nog $remaining tekens over';
  }

  @override
  String get characterCounterTooLong => 'Bericht is te lang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Berichten mogen maximaal $maxLengthString tekens lang zijn. Maak dit bericht korter om het te versturen.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return 'Nog $remaining tekens over. Krijg $productName om tot $premiumMaxLength tekens te schrijven.';
  }

  @override
  String get chatMessageFailedToSend => 'Bericht kon niet worden verzonden';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Bericht kon niet worden verzonden. Tik voor opties.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Je bericht kon niet worden bezorgd. Dit komt meestal doordat je geen community deelt met de ontvanger of omdat de ontvanger alleen directe berichten van vrienden accepteert. Mogelijk moet je ook je eigen privacy-instellingen voor directe berichten aanpassen in $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Je bericht kon niet worden bezorgd. Je moet de registratie van je account voltooien om privéberichten te kunnen versturen.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Je bericht kon niet worden bezorgd. Je moet de registratie van je account voltooien om berichten te kunnen versturen.';

  @override
  String get chatSendFailureContentBlocked =>
      'Je bericht kon niet worden bezorgd omdat het is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de ondersteuning.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Je bericht kon niet worden bezorgd omdat het is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de beheerders van deze instantie.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Je bericht kon niet worden bezorgd omdat het volwassen emoji of stickers bevat die in deze context niet zijn toegestaan.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Alleen jij kunt dit bericht zien.';

  @override
  String get chatClientSystemDismiss => 'Sluiten';

  @override
  String get privacyDashboardCommunicationSection => 'Communicatie';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profielprivacy';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Vrienden en directe berichten';

  @override
  String get privacyDashboardActivitySharingSection => 'Activiteit delen';

  @override
  String get privacyDashboardSensitiveContentSection => 'Gevoelige inhoud';

  @override
  String get privacyDashboardDataExportSection => 'Gegevensexport';

  @override
  String get privacyDashboardDataDeletionSection => 'Gegevens verwijderen';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Wie je volledige profiel kan zien';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Vrienden en alle communities';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Je volledige profiel is zichtbaar voor vrienden en iedereen in je communities';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Alleen vrienden en kleine communities';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Je volledige profiel is zichtbaar voor vrienden en leden van je communities met 200 of minder leden';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Alleen vrienden';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Je volledige profiel is alleen zichtbaar voor je vrienden';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Vriendschapsverzoeken';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Iedereen';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Vrienden van vrienden';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'Communityleden';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Directe berichten';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Directe berichten van communityleden toestaan';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Directe berichten van communitybots toestaan';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Inkomende oproepen';

  @override
  String get privacyDashboardAllowedCallers => 'Toegestane bellers';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokkeer alle inkomende oproepen';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Sta alleen toe dat vrienden je bellen (aanbevolen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Sta vrienden toe plus extra groepen die je kiest';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Sta iedereen toe om je te bellen, zelfs onbekenden';

  @override
  String get privacyDashboardAdditionalGroups => 'Extra groepen';

  @override
  String get privacyDashboardRingBehavior => 'Belgedrag';

  @override
  String get privacyDashboardSilentCalls => 'Stille oproepen van iedereen';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Wie jou kan toevoegen aan groepschats';

  @override
  String get privacyDashboardAllowedInvites => 'Toegestane uitnodigingen';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Niemand mag je zonder toestemming toevoegen aan groepschats';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Sta alleen vrienden toe om je toe te voegen zonder te vragen (aanbevolen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Sta vrienden plus extra groepen toe om je toe te voegen';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Iedereen toestaan je toe te voegen aan groepschats zonder toestemming';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Spraakactiviteit in Nu actief';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Deel je spraakactiviteit met vrienden';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Spraakactiviteit delen met alle vrienden?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Spraakactiviteit niet meer delen met alle vrienden?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Je staat op het punt je spraakactiviteit te delen met al je vrienden, inclusief toekomstige vrienden. Dit verstuurt een update naar hen allemaal. Je kunt dit pas over 24 uur weer wijzigen.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Je staat op het punt je spraakactiviteit niet meer te delen met al je vrienden, inclusief toekomstige vrienden. Dit verstuurt een update naar hen allemaal. Je kunt dit pas over 24 uur weer wijzigen.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ja, delen met alle vrienden';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ja, stoppen met delen';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Weer beschikbaar over $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Delen van spraakactiviteit bijgewerkt';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Het delen van spraakchatactiviteit kon nu niet worden bijgewerkt';

  @override
  String get privacyDashboardDataExportDesc =>
      'Maak een downloadbaar archief van je accountgegevens, inclusief berichten en URL\'s van bijlagen. De meeste mensen willen alles, maar je kunt hieronder kiezen welke gegevens je wilt opnemen.';

  @override
  String get privacyDashboardExportMyData => 'Mijn gegevens exporteren';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Verwijder permanent de berichten die je hebt verzonden in DM\'s, groeps-DM\'s en communities. Dit proces wordt op de achtergrond uitgevoerd en je ontvangt een DM wanneer het is voltooid.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Mijn berichten verwijderen';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Directe berichten van communityleden toestaan?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Directe berichten van communityleden blokkeren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Bots toestaan om je directe berichten te sturen?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Voorkomen dat bots je directe berichten sturen?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Wil je ook directe berichten toestaan van leden van je bestaande communities?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Wil je ook directe berichten van leden van je bestaande communities blokkeren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Wil je ook toestaan dat bots uit je bestaande communities je directe berichten sturen?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Wil je ook bots uit je bestaande community\'s blokkeren?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Je kunt deze instelling ook per community wijzigen door de communitynaam lang ingedrukt te houden en \'Privacy-instellingen\' te selecteren.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Toestaan voor alle communities';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blokkeren voor alle communities';

  @override
  String get privacyDashboardDmConfirmSkip => 'Deze stap overslaan';

  @override
  String get privacyDashboardDataRequestGoBack => 'Terug';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Mijn gegevens exporteren';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Mijn berichten verwijderen';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'We verwerken dit zo snel mogelijk. Je ontvangt een e-mail wanneer je archief klaar is.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'We verwerken dit zo snel mogelijk. Je ontvangt een DM van ons wanneer het klaar is.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Wat opnemen';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Alles';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exporteer elk bericht dat je ooit hebt verzonden, plus al je accountinstellingen, lidmaatschappen en metadata.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Aangepaste selectie';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Kies welke soorten gesprekken, communities en tijdsperiode je wilt opnemen in het archief.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Kies wat je wilt opnemen';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Kies welke soorten gesprekken je wilt opschonen.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Alleen plaatsen waar ik geen toegang meer toe heb';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Verwijder alleen berichten uit communities en groeps-DM\'s die je hebt verlaten of waaruit je bent verwijderd.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Welke gesprekken';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Schakel de soorten gesprekken in die je wilt opnemen.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Geopende DM\'s';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Gesloten DM\'s';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Groeps-DM\'s';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Communities';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Welke communities';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Communityfilter';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Alles behalve geselecteerde opnemen';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Alleen de geselecteerde';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Je zit momenteel in geen enkele community.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Periode';

  @override
  String get privacyDashboardDataRequestDateMode => 'Periode';

  @override
  String get privacyDashboardDataRequestAllTime => 'Gehele periode';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Aangepast bereik';

  @override
  String get privacyDashboardDataRequestStartDate => 'Startdatum';

  @override
  String get privacyDashboardDataRequestEndDate => 'Einddatum';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Laat een veld leeg om geen begin- of eindgrens aan de periode te stellen.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Kies ten minste één type gesprek om op te nemen.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Startdatum moet vóór einddatum liggen.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Controleren en bevestigen';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'We maken een downloadbaar archief van elk bericht dat je ooit hebt verzonden en sturen je een e-mail wanneer het klaar is. De downloadlink in die e-mail verloopt na 7 dagen.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'We maken een downloadbaar archief aan dat overeenkomt met de onderstaande filters en sturen je een e-mail wanneer het klaar is. De downloadlink in die e-mail verloopt na 7 dagen.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Verwijder permanent de berichten die overeenkomen met de onderstaande filters. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Er is geen herstel mogelijk als dit eenmaal is gestart. We sturen je een DM wanneer het klaar is.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Export aanvragen';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Berichten verwijderen';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Bereik';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Gesprekken';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Communities';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Periode';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Geen';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Vanaf $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Tot $end';
  }

  @override
  String privacyDashboardDataRequestSummaryBetween(String start, String end) {
    return '$start – $end';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildExclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communities',
      one: '$count community',
    );
    return 'Allemaal behalve $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communities',
      one: '$count community',
    );
    return 'Alleen $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Geopende directe berichten';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Gesloten DM-gesprekken';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'DM-gesprekken (open en gesloten)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Groeps-DM\'s';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Communities';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0 en $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '$seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Privacyinstellingen konden niet worden geladen';

  @override
  String get privacyDashboardRetry => 'Opnieuw proberen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Instellingen voor gevoelige inhoud konden niet worden opgeslagen.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Kon de aanvraag niet voltooien.';

  @override
  String get chatMessageDeleteFailed => 'Verwijder mislukt bericht';

  @override
  String get chatMessageAddReaction => 'Reactie toevoegen';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dubbeltik op een bericht om';

  @override
  String get doubleTapEditHint =>
      'Dubbeltik op je eigen bericht om het te bewerken';

  @override
  String get doubleTapReactionEdit => 'Bewerken';

  @override
  String get doubleTapReactionEditTitle => 'Standaard bewerken';

  @override
  String get doubleTapReactionEditSubtitle => 'Kies dubbeltik-emoji';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gebaren';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Stel dubbeltikken en vegen op berichten in.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reactie-emoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Wordt gebruikt als dubbeltikken een reactie toevoegt.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Actie bij dubbeltikken';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Reactie toevoegen';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Voegt je standaard dubbeltik-emoji toe als reactie.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Bericht bewerken';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Opent de editor bij berichten die je hebt verstuurd. Andere berichten blijven ongewijzigd.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Niets';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dubbeltikken is uitgeschakeld.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Van rechts naar links vegen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Vegen om te antwoorden';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Veeg over een bericht om te antwoorden en houd ingedrukt om je eigen berichten te bewerken.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanaaldetails tonen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Veeg over een bericht of tik op de kanaalkop om kanaaldetails in een zijpaneel te openen.';

  @override
  String get chatMessageEdit => 'Bericht bewerken';

  @override
  String get chatMessageReply => 'Antwoorden';

  @override
  String get notificationReplyPlaceholder => 'Bericht';

  @override
  String get notificationReplyFailed => 'Antwoord kon niet worden verzonden';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Berichten';

  @override
  String get notificationChannelDirectMessages => 'Directe berichten';

  @override
  String get notificationChannelForumPosts => 'Nieuwe forumberichten';

  @override
  String get notificationChannelMessagesSilent => 'Berichten zonder geluid';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Directe berichten zonder geluid';

  @override
  String get notificationChannelDescription => 'Berichten en meldingen';

  @override
  String get notificationNewMessageFallback => 'Nieuw bericht';

  @override
  String get notificationLocalUserName => 'Ik';

  @override
  String get notificationGroupDmTitle => 'Groeps-DM';

  @override
  String get notificationUnknownSender => 'Onbekend';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get notificationOpenAction => 'Open';

  @override
  String get chatMessageForward => 'Doorsturen';

  @override
  String get forwardMessageTitle => 'Bericht doorsturen';

  @override
  String get forwardSearchHint => 'Zoek kanalen of privéberichten';

  @override
  String get forwardDirectMessagesSection => 'Directe berichten';

  @override
  String get forwardCommentHint => 'Opmerking toevoegen (optioneel)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Verzenden ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Geen kanalen gevonden';

  @override
  String get forwardSuccessToast => 'Bericht doorgestuurd';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Opmerkingen zijn niet beschikbaar omdat een geselecteerd kanaal slowmode heeft ingeschakeld.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Wachten tot de slowmodus in een of meer geselecteerde kanalen is verlopen.';

  @override
  String get slowmodeRateLimitedTitle => 'Slowmodus actief';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Slowmodus is ingeschakeld — wacht $duration voordat je nog een bericht verzendt.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Direct upload is uitgeschakeld tijdens slowmode.';

  @override
  String get shareMediaTitle => 'Delen met';

  @override
  String get shareMediaMessageHint => 'Voeg een optioneel bericht toe…';

  @override
  String get shareMediaSendButton => 'Verzenden';

  @override
  String get shareMediaSuccessToast => 'Media gedeeld';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Gedeeld met $count bestemmingen';
  }

  @override
  String get shareMediaFailedToast => 'Media delen mislukt';

  @override
  String get forwardDestinationNoSendPermission =>
      'Je kunt hier geen berichten sturen';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Je kunt hier geen links insluiten';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Je kunt hier geen bestanden bijvoegen';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Berichten versturen is uitgeschakeld in deze community';

  @override
  String get forwardDestinationTimedOut =>
      'Je hebt een timeout in deze community';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Slowmode - wacht $remaining';
  }

  @override
  String get chatMessageCopyText => 'Bericht kopiëren';

  @override
  String get chatMessageCopyEmbedText => 'Kopieer ingesloten tekst';

  @override
  String get chatMessageTranslate => 'Vertalen';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Vertaald vanuit $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Bekijk origineel';

  @override
  String get chatMessageSeeTranslation => 'Zie vertaling';

  @override
  String get chatMessageTranslating => 'Vertalen…';

  @override
  String get chatMessageTranslateFailed => 'Kon dit bericht niet vertalen.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Vertalen is niet beschikbaar op dit apparaat.';

  @override
  String get chatMessageSpeak => 'Bericht voorlezen';

  @override
  String get chatMessageStopSpeaking => 'Voorlezen stoppen';

  @override
  String get chatMessagePin => 'Bericht vastzetten';

  @override
  String get chatMessageUnpin => 'Bericht losmaken';

  @override
  String get chatMessageUnpinIt => 'Losmaken';

  @override
  String get chatMessageBookmark => 'Bericht opslaan';

  @override
  String get chatMessageRemoveBookmark =>
      'Verwijderen uit opgeslagen berichten';

  @override
  String get chatMessageMarkAsUnread => 'Markeren als ongelezen';

  @override
  String get chatMessageCopyMessageLink => 'Link van bericht kopiëren';

  @override
  String get chatMessageOpenLink => 'Link openen';

  @override
  String get chatMessageCopyLink => 'Link kopiëren';

  @override
  String get chatMessageCopyMessageId => 'Bericht-ID kopiëren';

  @override
  String get chatMessageViewReactions => 'Reacties bekijken';

  @override
  String get chatMessageRemoveAllReactions => 'Alle reacties verwijderen';

  @override
  String get chatMessageDebug => 'Bericht debuggen';

  @override
  String get messageAlertNote => 'Notitie';

  @override
  String get messageAlertTip => 'Tip';

  @override
  String get messageAlertImportant => 'Belangrijk';

  @override
  String get messageAlertWarning => 'Waarschuwing';

  @override
  String get messageAlertCaution => 'Let op';

  @override
  String get chatMessageDebugSheetTitle => 'Bericht debuggen';

  @override
  String get chatMessageDebugCopyJson => 'Kopieer JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Bericht-JSON gekopieerd naar klembord';

  @override
  String get chatReactionsSheetTitle => 'Reacties';

  @override
  String get chatReactionsSheetEmpty => 'Nog niemand heeft hiermee gereageerd.';

  @override
  String get chatReactionAddFailed => 'Reactie toevoegen mislukt';

  @override
  String get chatReactionRemoveFailed => 'Reactie verwijderen mislukt';

  @override
  String get chatMessageReport => 'Bericht melden';

  @override
  String get reportFlowTitleMessage => 'Bericht melden';

  @override
  String get reportFlowTitleUserProfile => 'Profiel melden';

  @override
  String get reportFlowTitleCommunity => 'Community melden';

  @override
  String get reportFlowSummaryTitle => 'Controleer je melding';

  @override
  String get reportFlowSummarySubtitle =>
      'Controleer of dit klopt voordat je het verstuurt.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Meld alleen iets waarvan je oprecht denkt dat het de regels overtreedt. Misbruik van meldingen gaat in tegen onze $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'communityrichtlijnen';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Meld alleen iets waarvan je oprecht denkt dat het de regels overtreedt, en stuur niet twee keer dezelfde melding.';

  @override
  String get reportFlowSelectedMessage => 'Bericht dat je meldt';

  @override
  String get reportFlowSelectedPerson => 'Persoon die je meldt';

  @override
  String get reportFlowSelectedCommunity => 'Community die je meldt';

  @override
  String get reportFlowReportCategory => 'Je antwoorden';

  @override
  String get reportFlowSubmit => 'Melding verzenden';

  @override
  String get reportFlowBack => 'Terug';

  @override
  String get reportFlowNext => 'Volgende';

  @override
  String get reportFlowDone => 'Klaar';

  @override
  String get reportFlowThankYouTitle => 'Melding verzonden';

  @override
  String get reportFlowThankYouNoReportTitle => 'Bedankt dat je dit aankaart';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Het veiligheidsteam van $productName bekijkt je melding. We maken niet bekend dat de melding van jou komt.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'De beheerders van deze instantie bekijken je melding. We maken niet bekend dat de melding van jou komt.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Bedankt dat je het ons laat weten. Dit is op zichzelf geen overtreding van onze regels, dus we hebben geen melding verstuurd. Als het op iemand gericht is of scheldwoorden bevat, meld het dan opnieuw en kies “Beledigende of schadelijke inhoud”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Bedankt dat je het ons laat weten. Dit is op zichzelf geen overtreding van onze regels, dus we hebben geen melding verstuurd.';

  @override
  String get reportFlowMoreYouCanDo => 'Je opties';

  @override
  String reportFlowBlockName(String name) {
    return '$name blokkeren';
  }

  @override
  String get reportFlowBlockDescription =>
      'Verbergt de berichten van deze persoon en voorkomt dat diegene je berichten stuurt';

  @override
  String get reportFlowBlockButton => 'Blokkeren';

  @override
  String get reportFlowBlockedButton => 'Geblokkeerd';

  @override
  String get reportFlowUrgentBanner =>
      'Als iemand in direct gevaar is, neem dan eerst contact op met de lokale hulpdiensten.';

  @override
  String get reportFlowLoadFailed => 'Kon het meldingsformulier niet laden.';

  @override
  String get reportFlowTryAgain => 'Opnieuw proberen';

  @override
  String get reportFlowOutdated =>
      'Het meldingsformulier is gewijzigd. Begin opnieuw.';

  @override
  String get reportFlowAlreadyReported => 'Je hebt dit bericht al gemeld.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Je hebt dit profiel vandaag al gemeld.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Je hebt deze community al gemeld.';

  @override
  String get reportFlowRateLimited =>
      'Je stuurt te snel meldingen. Probeer het later opnieuw.';

  @override
  String get reportFlowSubmitFailed =>
      'Je melding is niet verzonden. Probeer het opnieuw.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Voltooi de registratie van je account en verifieer je e-mailadres om meldingen te versturen.';

  @override
  String get chatMessageSuppressEmbeds => 'Ingesloten inhoud verbergen';

  @override
  String get chatMessageUnsuppressEmbeds => 'Ingesloten inhoud weergeven';

  @override
  String get chatMessageDelete => 'Bericht verwijderen';

  @override
  String get chatMessageDeleteConfirmTitle => 'Bericht verwijderen';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Weet je zeker dat je dit bericht wilt verwijderen?';

  @override
  String get chatMessageDeleteAttachment => 'Bijlage verwijderen';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Weet je zeker dat je deze bijlage wilt verwijderen?';

  @override
  String get chatMessageEditAttachmentAltText => 'Alternatieve tekst bewerken';

  @override
  String get chatMessageMore => 'Meer';

  @override
  String get chatEditingMessage => 'Bericht bewerken';

  @override
  String get chatReplyOriginalDeleted => 'Oorspronkelijk bericht is verwijderd';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Oorspronkelijk bericht kon niet worden geladen';

  @override
  String get chatReplyAttachedMedia => 'Bericht bevat bijgevoegde media';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geblokkeerde berichten',
      one: '1 geblokkeerd bericht',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potentiële spammer-berichten',
      one: '1 potentiële spammer-bericht',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Antwoord verborgen omdat de oorspronkelijke auteur is geblokkeerd.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Antwoord verborgen omdat de oorspronkelijke auteur is gemarkeerd als spammer.';

  @override
  String get devMarkAsSpamLocally => 'Lokaal als spam markeren';

  @override
  String get devIgnoreSpamFlag => 'Spammarkering negeren';

  @override
  String get chatMessagesLoadError => 'Berichten konden niet worden geladen.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Berichten konden niet worden geladen';

  @override
  String get chatReplyMentionOverrideTitle => 'Vermeldingsvoorkeur aanpassen?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname wil graag een @vermelding ontvangen bij antwoorden. Toch verzenden zonder vermelding?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname geeft de voorkeur aan antwoorden zonder @vermelding. Toch verzenden met vermelding?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Voorkeur negeren';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klik om het pingen van de gebruiker op wie je reageert uit te schakelen.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klik om het pingen van de gebruiker op wie je reageert in te schakelen.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname wants to be @mentioned on replies.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname doesn\'t want to be @mentioned on replies.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname prefers to be @mentioned on replies but is fine if you turn it off.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname prefers replies without an @mention but is fine if you turn it on.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip =>
      'You\'ll be asked to confirm before turning it off.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip =>
      'You\'ll be asked to confirm before turning it on.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Genoemde gebruiker heeft gereageerd';

  @override
  String get chatReplyMentionOn => 'AAN';

  @override
  String get chatReplyMentionOff => 'UIT';

  @override
  String chatReplyingTo(String authorName) {
    return 'Antwoord op $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Doorgestuurd vanuit $source';
  }

  @override
  String get chatForwardedLabel => 'Doorgestuurd';

  @override
  String get chatForwardedFromLabel => 'Doorgestuurd vanuit';

  @override
  String get chatReplyCancel => 'Antwoord annuleren';

  @override
  String get chatEditMessageHint => 'Bericht bewerken';

  @override
  String get chatEditNoChanges => 'Geen wijzigingen om op te slaan';

  @override
  String get chatEditFailed => 'Je bericht is niet bijgewerkt';

  @override
  String get chatEditFailedEditAgain => 'Opnieuw bewerken';

  @override
  String get chatChannelNotReady =>
      'Dit kanaal is nog niet gereed. Probeer het later opnieuw.';

  @override
  String get chatMessageEdited => '(bewerkt)';

  @override
  String get chatMessageSilent => 'Dit was een @silent-bericht.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Vandaag om $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Gisteren om $time';
  }

  @override
  String get mediaViewerImagePreview => 'Afbeeldingsvoorbeeld';

  @override
  String get mediaViewerClose => 'Mediaviewer sluiten';

  @override
  String get mediaViewerOpenInBrowser => 'Openen in browser';

  @override
  String get mediaViewerOptions => 'Mediaopties';

  @override
  String get mediaViewerCopyLink => 'Link kopiëren';

  @override
  String get mediaViewerForward => 'Doorsturen';

  @override
  String get mediaViewerZoomIn => 'Inzoomen';

  @override
  String get mediaViewerZoomOut => 'Uitzoomen';

  @override
  String get mediaViewerPreviousAttachment => 'Vorige bijlage';

  @override
  String get mediaViewerNextAttachment => 'Volgende bijlage';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Bijlage $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Sluiten';

  @override
  String get videoPlayerPlay => 'Afspelen';

  @override
  String get videoPlayerPause => 'Pauzeren';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Afspeelsnelheid ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Volledig scherm';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Videobedieningselementen in-/uitschakelen';

  @override
  String get chatAttachmentVideoMute => 'Video dempen';

  @override
  String get chatAttachmentVideoUnmute => 'Video dempen opheffen';

  @override
  String get chatAttachmentVideoPlay => 'Video afspelen';

  @override
  String get chatAttachmentVideoPause => 'Video pauzeren';

  @override
  String get chatAttachmentVideoProgress => 'Videovoortgang';

  @override
  String get chatVideoPlaybackFailed =>
      'Deze video kon niet worden afgespeeld.';

  @override
  String get chatImageCouldNotLoad =>
      'Deze afbeelding kon niet worden geladen.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Breng gebruikers met deze rol die toestemming hebben om dit kanaal te bekijken op de hoogte.';

  @override
  String get composerAutocompleteSuggestions => 'Suggesties';

  @override
  String get composerAutocompleteCommandsHeading => 'Opdrachten';

  @override
  String get composerAutocompleteChoicesHeading => 'Keuzes';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Optionele argumenten';

  @override
  String get composerAutocompleteStickersHeading => 'Stickers';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji\'s';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'s';

  @override
  String get composerAutocompleteNoGifs => 'Geen GIF\'s gevonden';

  @override
  String get composerCommandShrugDescription =>
      'Voegt ¯\\_(ツ)_/¯ toe aan je bericht.';

  @override
  String get composerCommandTableflipDescription =>
      'Voegt (╯°□°)╯︵ ┻━┻ toe aan je bericht.';

  @override
  String get composerCommandUnflipDescription =>
      'Voegt ┬─┬ ノ( ゜-゜ノ) toe aan je bericht.';

  @override
  String get composerCommandMeDescription =>
      'Stuur een actiebericht (wordt cursief weergegeven).';

  @override
  String get composerCommandSpoilerDescription =>
      'Verstuur een spoilerbericht (plaatst de tekst tussen spoilertags).';

  @override
  String get composerCommandTtsDescription =>
      'Stuur een tekst-naar-spraakbericht.';

  @override
  String get composerCommandNickDescription =>
      'Wijzig je bijnaam in deze community.';

  @override
  String get composerCommandKickDescription =>
      'Verwijder een lid uit deze community.';

  @override
  String get composerCommandBanDescription =>
      'Verban een lid uit deze community.';

  @override
  String get composerCommandMsgDescription =>
      'Stuur een direct bericht naar een gebruiker.';

  @override
  String get composerCommandSavedDescription =>
      'Stuur een opgeslagen media-item.';

  @override
  String get composerCommandStickerDescription => 'Sticker verzenden.';

  @override
  String get composerCommandGifDescription => 'Zoek en verstuur een GIF.';

  @override
  String get composerCommandMemberOption =>
      'Het lid waarop de actie wordt uitgevoerd.';

  @override
  String get composerCommandReasonOption => 'Reden (optioneel).';

  @override
  String get composerCommandMessageOption => 'Het bericht om te verzenden.';

  @override
  String get composerCommandQueryOption => 'Waar je naar wilt zoeken.';

  @override
  String get composerCommandNicknameOption =>
      'Je nieuwe bijnaam, of laat leeg om deze te resetten.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Hoeveel van de recente berichtgeschiedenis van het lid moet worden verwijderd.';

  @override
  String get composerCommandDeleteMessagesNone => 'Geen berichten verwijderen';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Vorige $count dagen';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Afgelopen 24 uur';

  @override
  String get composerCommandOptionRequired =>
      'Deze optie is vereist. Geef een waarde op.';

  @override
  String get composerCommandClear => 'Opdracht wissen';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Je hebt je bijnaam in deze community gewijzigd van **$previousNickname** naar **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Onbekende gebruiker';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Bericht naar **$username** kon niet worden verzonden. Mogelijk hebben ze DM\'s uitgeschakeld of ben je geblokkeerd.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count meer';
  }

  @override
  String get addGuildModalTitle => 'Community toevoegen';

  @override
  String get addGuildModalLandingDescription =>
      'Maak een nieuwe community of word lid van een bestaande.';

  @override
  String get addGuildCreateCommunity => 'Community aanmaken';

  @override
  String get addGuildJoinCommunity => 'Word lid van community';

  @override
  String get addGuildImportDiscordTemplate => 'Discord-sjabloon importeren';

  @override
  String get addGuildJoinTitle => 'Word lid van een community';

  @override
  String get addGuildJoinDescription =>
      'Voer de uitnodigingslink in om deel te nemen aan een community.';

  @override
  String get addGuildInviteLinkLabel => 'Uitnodigingslink';

  @override
  String get addGuildJoinSubmit => 'Word lid van community';

  @override
  String get addGuildInviteInvalid =>
      'Deze uitnodiging is ongeldig of verlopen.';

  @override
  String get addGuildCreateTitle => 'Community aanmaken';

  @override
  String get addGuildCreateDescription =>
      'Maak een community om met je vrienden te chatten.';

  @override
  String get addGuildCreateNameLabel => 'Naam community';

  @override
  String get addGuildCreateSubmit => 'Community aanmaken';

  @override
  String get addGuildCreateFailed =>
      'Community kon niet worden aangemaakt. Probeer het opnieuw.';

  @override
  String get addGuildCreateClaimTitle =>
      'Voltooi de registratie van je account';

  @override
  String get addGuildCreateClaimDescription =>
      'Je moet de registratie van je account voltooien voordat je een community kunt aanmaken.';

  @override
  String get addGuildCreateVerifyTitle => 'Verifieer je e-mailadres';

  @override
  String get addGuildCreateVerifyDescription =>
      'Je moet je e-mailadres verifiëren voordat je een community kunt aanmaken.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Geanimeerde pictogrammen worden niet ondersteund bij het maken van een nieuwe community. Gebruik een statische afbeelding.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Door een community aan te maken, ga je akkoord met het volgen en naleven van de ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Communityrichtlijnen van $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Dit exemplaar is een enkele community, dus er kunnen geen extra communities worden aangemaakt.';

  @override
  String get addGuildCreateChangeIcon => 'Pictogram wijzigen';

  @override
  String get addGuildCreateIconLabel => 'Communitypictogram';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max. 10 MB. Aanbevolen: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Plak een Discord-sjablon URL om de structuur ervan te importeren in een nieuwe community.';

  @override
  String get addGuildImportUrlLabel => 'Sjabloon-URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Voer een geldige Discord-sjablon URL of code in.';

  @override
  String get addGuildImportFetchFailed =>
      'Kon de communitysjabloon niet ophalen. Het sjabloon bestaat mogelijk niet of de externe service is onbereikbaar.';

  @override
  String get addGuildImportInvalidResponse =>
      'Dit lijkt geen geldige sjabloonreactie te zijn.';

  @override
  String get addGuildImportTemplateLabel => 'Sjabloon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekst, $voiceChannelCount spraak, $categoryCount categorieën, $roleCount rollen';
  }

  @override
  String get addGuildImportRemoveIcon => 'Pictogram verwijderen';

  @override
  String get addGuildImportTemplateInvalid =>
      'De community-sjabloongegevens zijn ongeldig of onjuist geformatteerd.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Alle reacties verwijderen';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Weet je zeker dat je alle reacties van dit bericht wilt verwijderen?';

  @override
  String get chatMessagePinConfirm => 'Vastzetten';

  @override
  String get chatMessagePinConfirmDescription =>
      'Zet dit bericht vast in het kanaal zodat iedereen het kan zien.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Bericht losmaken';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Deze pin terug in de tijd sturen?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username heeft $messageLink vastgepind in dit kanaal. Bekijk $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'een bericht';

  @override
  String get systemPinMessageAllPinsLink => 'al je vastgezette berichten';

  @override
  String get channelPinsEmptyTitle => 'Geen vastgezette berichten';

  @override
  String get channelPinsEmptyDescription =>
      'Vastgezette berichten verschijnen hier.';

  @override
  String get channelDetailsFallbackTitle => 'Details';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Groeps-DM · $count leden';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Gesprek met $name sluiten?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Groep verlaten $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanaalinstellingen';

  @override
  String get channelDetailsGroupSettingsTitle => 'Groepsinstellingen';

  @override
  String get channelDetailsDmSettingsTitle => 'DM-instellingen';

  @override
  String get channelDetailsInvitePeople => 'Mensen uitnodigen';

  @override
  String get channelDetailsCopyLink => 'Link kopiëren';

  @override
  String get channelMenuCopyChannelLink => 'Kanaallink kopiëren';

  @override
  String get channelMenuCopyRedirectLink => 'Kopieer doorstuurlink';

  @override
  String get channelDetailsAddFriendsToGroup => 'Vrienden toevoegen aan groep';

  @override
  String get channelDetailsGroupInvites => 'Groepsuitnodigingen';

  @override
  String get channelDetailsEditChannel => 'Kanaal bewerken';

  @override
  String get channelDetailsDeleteChannel => 'Kanaal verwijderen';

  @override
  String get channelSettingsEditCategory => 'Categorie bewerken';

  @override
  String get channelSettingsTabOverview => 'Overzicht';

  @override
  String get channelSettingsTabPermissions => 'Machtigingen';

  @override
  String get channelSettingsTabInvites => 'Uitnodigingen';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Kanaal verwijderen';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Weet je zeker dat je $channelName wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Weet je zeker dat je $categoryName wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Categorie verwijderen';

  @override
  String get channelSettingsChannelUpdated => 'Kanaal bijgewerkt';

  @override
  String get channelSettingsChannelName => 'Kanaalnaam';

  @override
  String get channelSettingsCategoryName => 'Categorienaam';

  @override
  String get channelSettingsMyCategory => 'Mijn categorie';

  @override
  String get categoryExpandCategory => 'Categorie uitvouwen';

  @override
  String get categoryCollapseCategory => 'Categorie inklappen';

  @override
  String get categoryExpandAllCategories => 'Alle categorieën uitvouwen';

  @override
  String get categoryCollapseAllCategories => 'Alle categorieën inklappen';

  @override
  String get categoryMuteCategory => 'Categorie dempen';

  @override
  String get categoryUnmuteCategory => 'Dempen van categorie opheffen';

  @override
  String get categoryCopyCategoryId => 'Categorie-ID kopiëren';

  @override
  String get categoryIdCopied => 'Categorie-ID gekopieerd';

  @override
  String get channelSettingsChannelNamePlaceholder => 'algemeen';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://voorbeeld.nl';

  @override
  String get channelSettingsTopic => 'Onderwerp';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Voeg een onderwerp toe aan dit kanaal';

  @override
  String get channelSettingsInsertEmoji => 'Emoji invoegen';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanaalonderwerp is te lang.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Kort het onderwerp in en probeer het opnieuw.';

  @override
  String get channelSettingsSlowmode => 'Slowmodus';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Wachttijd tussen berichten. \"$bypassSlowmodePermissionLabel\" kan dit omzeilen.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Uit';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds seconden';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours uur';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuut';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour uur';
  }

  @override
  String get channelSettingsVoiceQuality => 'Spraakkwaliteit';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Hogere bitrate = betere kwaliteit en hoger bandbreedtegebruik.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Deelnemerslimiet';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maximum leden dat tegelijk kan deelnemen. 0 betekent onbeperkt.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deelnemers',
      one: '1 deelnemer',
      zero: '∞ Geen limiet',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Verbindingslimiet';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maximum aantal actieve verbindingen dat een lid in dit kanaal kan hebben.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verbindingen',
      one: '1 verbinding',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Spraakregio';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Selecteer een spraakregio voor dit kanaal. Automatisch gebruikt de dichtstbijzijnde regio.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatisch';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Spraakregio\'s konden niet worden geladen';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Overschrijf de instelling van het $scopeLevel-niveau voor dit kanaal. Inhoud voor volwassenen wordt achter een poort getoond voordat je toegang krijgt.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Overnemen';

  @override
  String get channelSettingsMatureContentOn => 'Aan';

  @override
  String get channelSettingsMatureContentOff => 'Uit';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Markeer dit kanaal voor volwassen content.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Laat dit kanaal onbeperkt toe voor volwassen content.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Overgenomen van $inheritedSourceLabel: aan';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Overgenomen van $inheritedSourceLabel: uit';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Categorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Community';

  @override
  String get channelSettingsContentWarningToggle =>
      'Toon een inhoudswaarschuwing in dit kanaal';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Toont een toestemmingsprompt voordat deze kanaal wordt betreden.';

  @override
  String get channelSettingsContentWarningText =>
      'Aangepaste waarschuwingstekst';

  @override
  String get channelSettingsContentWarningDefault =>
      'Dit bevat gevoelige inhoud.';

  @override
  String get channelSettingsUnknownRole => 'Onbekende rol';

  @override
  String get channelSettingsUnknownUser => 'Onbekende gebruiker';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Aangepaste toegangsrechten';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Toegang bewerken voor $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Terug naar aangepaste toegangsrechten';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Basisrechten voor dit kanaal configureren';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Aangepaste toegangsrechten voor deze rol configureren';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Aangepaste toegangsrechten voor dit lid configureren';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Machtigingen zoeken…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanaaltoegang bijgewerkt';

  @override
  String get channelSettingsPermissionsTitle => 'Toegangscontrole';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Dit kanaal is gesynchroniseerd met de bovenliggende categorie ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Dit kanaal is niet gesynchroniseerd met de bovenliggende categorie ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchroniseren met categorie';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanaal gesynchroniseerd met bovenliggende categorie';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Aangepaste toegangsrechten toevoegen';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Zoek rollen of leden…';

  @override
  String get channelSettingsDeleteInvite => 'Uitnodiging verwijderen';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Deze uitnodiging verwijderen? Kan niet ongedaan worden gemaakt.';

  @override
  String get channelSettingsCopyInviteCode => 'Uitnodigingscode kopiëren';

  @override
  String get channelSettingsCopyInviteUrl => 'Uitnodigings-URL kopiëren';

  @override
  String get channelSettingsWebhookCreated => 'Webhook aangemaakt';

  @override
  String get channelSettingsWebhookCreateFailed => 'Webhook maken mislukt';

  @override
  String get channelSettingsCreateWebhook => 'Webhook maken';

  @override
  String get channelSettingsInvitesDescription =>
      'Beheer uitnodigingslinks voor dit kanaal.';

  @override
  String get channelSettingsInvitesCreate => 'Uitnodiging maken';

  @override
  String get channelSettingsInvitesEmpty => 'Geen uitnodigingslinks';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Dit kanaal heeft nog geen uitnodigingslinks. Maak er een aan om mensen uit te nodigen voor dit kanaal.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de uitnodigingslinks voor dit kanaal. Probeer het opnieuw.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Beheer inkomende webhooks die berichten in dit kanaal kunnen plaatsen.';

  @override
  String get channelSettingsWebhooksEmpty => 'Geen webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Er zijn geen webhooks ingesteld voor dit kanaal. Maak een webhook aan om externe apps berichten te laten plaatsen.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Dit kanaal ondersteunt geen webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Je hebt de \"$permission\"-permissie nodig om webhooks voor dit kanaal te bekijken en te bewerken.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'Webhooks laden mislukt';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de webhooks voor dit kanaal. Probeer het opnieuw.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Gemaakt door $creator op $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Afbeelding uploaden';

  @override
  String get channelSettingsWebhooksRemove => 'Verwijderen';

  @override
  String get channelSettingsWebhooksName => 'Naam';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Naam webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Kanaal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook-URL kopiëren';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook verwijderen';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Webhook kon niet worden verwijderd';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Webhook verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String get channelMenuOpenChat => 'Chat openen';

  @override
  String get channelMenuDuplicateChannel => 'Kanaal dupliceren';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Het nieuwe kanaal krijgt dezelfde machtigingen als $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Het nieuwe spraakkanaal krijgt dezelfde machtigingen, gebruikerslimiet en bitrate als $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Verplaatsen naar categorie';

  @override
  String get channelMenuNoCategory => 'Geen categorie';

  @override
  String get channelMoveCategoryFullTitle => 'Categorie vol';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Deze categorie bevat al het maximum aantal van $maxChannelsPerCategory kanalen.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Status van akkoord voor inhoud voor volwassenen resetten';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Je berichten in dit kanaal verwijderen?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Hiermee worden alle berichten die je ooit in dit kanaal hebt verzonden, permanent verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Mijn berichten verwijderen';

  @override
  String get channelMenuDeletedYourMessages => 'Je berichten zijn verwijderd';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Je berichten konden niet worden verwijderd';

  @override
  String get channelDetailsSystemMessage => 'Systeembericht';

  @override
  String get channelDetailsTextChannel => 'Tekstkanaal';

  @override
  String get channelDetailsVoiceChannel => 'Spraakkanaal';

  @override
  String get channelDetailsCategory => 'Categorie';

  @override
  String get channelDetailsLinkChannel => 'Kanaal koppelen';

  @override
  String get channelDetailsGenericChannel => 'Kanaal';

  @override
  String get channelDetailsMutedConversation => 'Gesprek gedempt';

  @override
  String get channelDetailsUnmutedConversation => 'Gesprek gedempt';

  @override
  String get channelDetailsMutedChannel => 'Kanaal gedempt';

  @override
  String get channelDetailsUnmutedChannel => 'Kanaal gedempt';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Meldingsinstellingen bijgewerkt';

  @override
  String get channelDetailsTabMembers => 'Leden';

  @override
  String get channelDetailsTabPins => 'Vastgezet';

  @override
  String get channelDetailsActionMute => 'Dempen';

  @override
  String get channelDetailsActionUnmute => 'Dempen opheffen';

  @override
  String get channelDetailsActionSearch => 'Zoeken';

  @override
  String get channelDetailsActionMore => 'Meer';

  @override
  String get channelDetailsMembersEmptyTitle => 'Geen leden om te tonen';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Leden verschijnen hier zodra de communitygegevens zijn geladen.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Je kunt de leden niet bekijken';

  @override
  String get memberListPermissionDeniedBody =>
      'Je kunt de leden van dit kanaal in deze community niet bekijken';

  @override
  String get memberListUnavailableTitle => 'Ledenlijst niet beschikbaar';

  @override
  String get memberListUnavailableBody =>
      'Ledenlijsten zijn tijdelijk niet beschikbaar in deze community';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Pins konden niet worden geladen';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Leden met de machtiging \"Berichten vastmaken\" kunnen berichten vastmaken zodat iedereen ze kan zien.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Je kunt berichten in dit gesprek vastmaken zodat iedereen ze kan zien.';

  @override
  String get channelDetailsPinsEndReached => 'Je hebt het einde bereikt';

  @override
  String get channelHeaderPinnedMessages => 'Vastgezette berichten';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Vastgezette berichten, ongelezen';

  @override
  String get channelHeaderMemberList => 'Ledenlijst';

  @override
  String get channelHeaderInbox => 'Inbox';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Meldingsinstellingen, gedempt';

  @override
  String get channelHeaderOpenDetails => 'Kanaaldetails openen';

  @override
  String get channelDetailsSearchTitle => 'Zoeken';

  @override
  String get channelDetailsSearchHint => 'Berichten zoeken';

  @override
  String get channelDetailsSearchFilterFrom => 'Van';

  @override
  String get channelDetailsSearchFilterHas => 'Heeft';

  @override
  String get channelDetailsSearchFilterIn => 'In';

  @override
  String get channelDetailsSearchFilterMentions => 'Vermeldingen';

  @override
  String get channelDetailsSearchFilterMore => 'Meer';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Actief';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanalen';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count gebruikers';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Gebruiker';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filteren op kanaal';

  @override
  String get channelDetailsSearchChannelsHint => 'Kanalen zoeken';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Geen kanalen gevonden';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Vastgezet';

  @override
  String get channelDetailsSearchPinnedTrue => 'Alleen vastgepind';

  @override
  String get channelDetailsSearchPinnedFalse => 'Exclusief vastgepind';

  @override
  String get channelDetailsSearchClearFilter => 'Wissen';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Auteurstype';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Datum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Datummodus';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Kies een datum';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Link hostnaam';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Bestandsnaam bevat';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Bestandsextensie';

  @override
  String get channelDetailsSearchContentPoll => 'Peiling';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Berichten met een peiling';

  @override
  String get channelDetailsSearchContentForward => 'Doorsturen';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Doorgestuurde berichten';

  @override
  String get channelDetailsSearchFilterSort => 'Sorteren';

  @override
  String get channelHeaderSearchFiltersTitle => 'Zoekfilters';

  @override
  String get channelHeaderSearchRecentTitle => 'Recente zoekopdrachten';

  @override
  String get channelHeaderSearchUsersTitle => 'Gebruikers';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanalen';

  @override
  String get channelHeaderSearchValuesTitle => 'Waarden';

  @override
  String get channelHeaderSearchDatesTitle => 'Datums';

  @override
  String get channelHeaderSearchDefaultBadge => 'Standaard';

  @override
  String get channelHeaderSearchClearHistory => 'Wissen';

  @override
  String get channelSearchRemoveRecent =>
      'Verwijderen uit recente zoekopdrachten';

  @override
  String get channelSearchFiltersButton => 'Filters';

  @override
  String get channelSearchFilterMenuTitle => 'Resultaten filteren';

  @override
  String get channelSearchFilterFromLabel => 'Van een bepaalde persoon';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Vermeldt een bepaalde persoon';

  @override
  String get channelSearchFilterHasLabel => 'Bevat een link, bestand of embed';

  @override
  String get channelSearchFilterInLabel => 'In een bepaald kanaal';

  @override
  String get channelSearchFilterDuringLabel => 'Verstuurd op een datum';

  @override
  String get channelSearchFilterBeforeLabel => 'Verstuurd vóór een datum';

  @override
  String get channelSearchFilterAfterLabel => 'Verstuurd na een datum';

  @override
  String get channelSearchFilterPinnedLabel => 'Vastgezet of niet vastgezet';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Op type auteur';

  @override
  String get channelSearchDateToday => 'Vandaag';

  @override
  String get channelSearchDateYesterday => 'Gisteren';

  @override
  String get channelSearchTabMessages => 'Berichten';

  @override
  String get channelSearchTabImages => 'Afbeeldingen';

  @override
  String get channelSearchTabPins => 'Vastgezet';

  @override
  String get channelSearchTabLinks => 'Links';

  @override
  String get channelSearchTabFiles => 'Bestanden';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle => 'Couldn\'t open search result';

  @override
  String get channelSearchOpenFailedBody =>
      'That message is gone, or you lost access to the conversation.';

  @override
  String get channelSearchErrorTitle => 'Error';

  @override
  String get channelSearchErrorFallback => 'An error occurred while searching.';

  @override
  String get channelSearchLoadMoreFailed => 'Couldn\'t load more results.';

  @override
  String get channelSearchTryAgain => 'Try again';

  @override
  String get channelSearchNothingToSearchTitle => 'Nothing to search for';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return 'No part of $query could be applied. Fix the underlined value or add something to search for.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return 'Only the first $maxPagesString pages of results can be shown. Try a more specific search.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return 'Go to page $page';
  }

  @override
  String get uiPaginationJumpToPage => 'Jump to page';

  @override
  String get uiPaginationPageInputLabel => 'Go to page';

  @override
  String channelSearchScopeStatus(String label) {
    return 'Search scope: $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return 'Sort mode: $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'een gebruiker';

  @override
  String get channelHeaderSearchFilterDescMentions => 'een gebruiker';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, embed, afbeelding, video, geluid, bestand, sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescOn => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescDuring => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescAfter => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescIn => 'een kanaal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'waar of niet waar';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'gebruiker, bot of webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'een hostnaam, bijv. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'onderdeel van een bestandsnaam van een bijlage';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'een bestandsextensie, bijv. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'tijdstempel of relevantie';

  @override
  String get channelHeaderSearchFilterDescOrder => 'oplopend of aflopend';

  @override
  String get channelHeaderSearchFilterDescExcludeUser => 'exclude a user';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return 'exclude $values';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn => 'exclude a channel';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      'exclude a hostname, e.g. example.com';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName =>
      'exclude part of an attachment filename';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      'exclude a file extension, e.g. png';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return 'Search scope: $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => 'Search suggestions';

  @override
  String get channelHeaderSearchShortcutsHint =>
      'Arrow keys review suggestions. Enter selects, Escape clears, Tab moves on.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suggestions available',
      one: '1 suggestion available',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return 'Suggestion $position of $total';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => 'Unnamed';

  @override
  String get channelSearchDateNow => 'Now';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString resultaten',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filteren op gebruiker';

  @override
  String get channelDetailsSearchFilterByContent => 'Filteren op inhoud';

  @override
  String get channelDetailsSearchSortBy => 'Resultaten sorteren op';

  @override
  String get channelDetailsSearchIn => 'Zoeken in';

  @override
  String get channelDetailsSearchEmptyTitle => 'Zoek in dit gesprek';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Voer tekst, een auteur of een filter in om berichten te zoeken.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Berichten worden geïndexeerd';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Probeer het later opnieuw zodra de zoekfunctie klaar is met het indexeren van dit bereik.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Geen resultaten';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Probeer andere zoektermen of filters.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Jij';

  @override
  String get channelDetailsSearchUsersHint => 'Gebruikers zoeken';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'Typ om leden te zoeken';

  @override
  String get channelDetailsSearchUsersEmpty => 'Geen gebruikers gevonden';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Geen gebruikers beschikbaar';

  @override
  String get channelDetailsDone => 'Klaar';

  @override
  String get channelDetailsHasFilterPrompt => 'Toon berichten die bevatten:';

  @override
  String get channelDetailsRetry => 'Opnieuw proberen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Vastgezet bericht';

  @override
  String get channelDetailsSearchResultTitle => 'Zoekresultaat';

  @override
  String get channelDetailsJumpToMessage => 'Ga naar bericht';

  @override
  String get channelDetailsUnpinMessage => 'Bericht losmaken';

  @override
  String get channelDetailsCopyMessageLink => 'Link van bericht kopiëren';

  @override
  String get channelDetailsCopyMessageId => 'Bericht-ID kopiëren';

  @override
  String get channelDetailsMessageUnpinned => 'Bericht niet meer vastgezet';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Huidige community';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Huidige DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Alle communities';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Alleen alle DM\'s';

  @override
  String get channelDetailsSearchScopeAllDms => 'Alle DM\'s';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Alleen geopende DM\'s';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Geopende DM\'s';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Alle DM\'s + communities';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Geopende DM\'s + communities';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Alleen zoeken in deze community';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Alleen zoeken in dit gesprek';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'In alle communities waar je lid van bent';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Alleen in alle DM\'s waar je ooit in hebt gezeten';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'In alle DM\'s waar je ooit in hebt gezeten';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'In al je openstaande privéberichten';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'In al je openstaande persoonlijke chats';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'In al je privéchats en alle communities waar je nu lid van bent';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'In al je openstaande privéberichten + alle communities waar je lid van bent';

  @override
  String get channelDetailsSearchSortNewest => 'Nieuwste eerst';

  @override
  String get channelDetailsSearchSortOldest => 'Oudste eerst';

  @override
  String get channelDetailsSearchSortRelevance => 'Meest relevant';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Toon nieuwste berichten eerst';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Toon oudste berichten eerst';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Toon meest relevante berichten eerst';

  @override
  String get channelDetailsSearchContentImage => 'Afbeelding uploaden';

  @override
  String get channelDetailsSearchContentVideo => 'Video uploaden';

  @override
  String get channelDetailsSearchContentAudio => 'Audio uploaden';

  @override
  String get channelDetailsSearchContentFile => 'Bestand uploaden';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Linkvoorbeeld of ingesloten inhoud';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Alleen geüploade afbeeldingsbestanden';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Alleen geüploade videobestanden';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Alleen geüploade audiobestanden';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Elke geüploade bijlage';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Getypte URL in het bericht';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Opgehaalde voorbeelden en ingesloten inhoud, geen uploads';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker aan het bericht toegevoegd';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typen';
  }

  @override
  String get personalNotesTitle => 'Persoonlijke notities';

  @override
  String get personalNotesSubtitle =>
      'Jouw privéruimte voor gedachten en herinneringen';

  @override
  String groupDmWelcome(String displayName) {
    return 'Welkom bij $displayName. Voeg vrienden toe om de groep op gang te brengen.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Groep bewerken';

  @override
  String get groupDmWelcomeAddFriends => 'Vrienden toevoegen aan groep';

  @override
  String get dmGroupInvites => 'Uitnodigingen';

  @override
  String get groupDmEditTitle => 'Groep bewerken';

  @override
  String get groupDmGroupName => 'Groepsnaam';

  @override
  String get groupDmMyGroup => 'Mijn groep';

  @override
  String get groupDmGroupNameMaxLength =>
      'Groepsnaam mag niet langer zijn dan 100 tekens';

  @override
  String get groupDmGroupIcon => 'Groepspictogram';

  @override
  String get groupDmUploadIcon => 'Pictogram uploaden';

  @override
  String get groupDmChangeIcon => 'Pictogram wijzigen';

  @override
  String get groupDmRemoveIcon => 'Pictogram verwijderen';

  @override
  String get groupDmUpdated => 'Groep bijgewerkt';

  @override
  String get groupDmUpdateFailed =>
      'Kon de groep niet bijwerken. Probeer het opnieuw.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Geanimeerde pictogrammen worden niet ondersteund. Gebruik een statische afbeelding.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Geanimeerde pictogrammen worden niet ondersteund';

  @override
  String get groupDmIconFileTooLargeTitle => 'Pictogrambestand is te groot';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Het pictogrambestand is te groot. Kies een bestand dat kleiner is dan $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Niet-ondersteund pictogramformaat';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Niet-ondersteund bestandstype.';

  @override
  String get groupDmInvalidImage => 'Ongeldige afbeelding';

  @override
  String get groupDmInvalidImageBody =>
      'Deze afbeelding is ongeldig. Probeer een andere.';

  @override
  String get groupDmAddFriends => 'Toevoegen';

  @override
  String get groupDmOrSendInvite => 'of stuur een uitnodiging naar een vriend:';

  @override
  String get groupDmGenerateInviteLink => 'Uitnodigingslink genereren';

  @override
  String get groupDmCreateInvite => 'Maken';

  @override
  String get groupDmInviteExpires24Hours =>
      'Je uitnodiging verloopt over 24 uur';

  @override
  String get groupDmAddFriendFailed =>
      'Deze vriend kon niet aan de groep worden toegevoegd. Probeer het opnieuw.';

  @override
  String get groupDmGroupFull =>
      'Deze groep is vol. Verwijder iemand voordat je meer mensen toevoegt.';

  @override
  String get groupDmRateLimited =>
      'Je gaat te snel. Wacht even en probeer het opnieuw.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Kon geen uitnodigingslink genereren. Probeer het opnieuw.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Kon geen uitnodigingslink maken. Probeer het opnieuw.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Je hebt geen toestemming om een uitnodiging aan te maken in dit kanaal.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Deze community heeft de maximale hoeveelheid uitnodigingen bereikt.';

  @override
  String get groupDmCopyInviteFailed => 'Uitnodigingslink kopiëren mislukt';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Alleen de groepseigenaar kan uitnodigingen beheren.';

  @override
  String get groupDmNoInvitesCreated => 'Nog geen uitnodigingen aangemaakt';

  @override
  String get groupDmLoadingInvites => 'Uitnodigingen laden...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Uitnodigingen laden mislukt. Probeer het opnieuw.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Deze uitnodiging intrekken? Kan niet ongedaan worden gemaakt.';

  @override
  String get groupDmInviteRevoked => 'Uitnodiging ingetrokken';

  @override
  String get groupDmRemoveFromGroup => 'Uit groep verwijderen';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName uit de groep verwijderen?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Verwijderen';

  @override
  String get groupDmRemovedFromGroup => 'Uit groep verwijderd';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName zit nog in de groep. Probeer het zo opnieuw.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Gemaakt door $name. Vervalt over $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Dit is het begin van $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Stuur jezelf een bericht';

  @override
  String channelComposerHint(String channelName) {
    return 'Bericht naar #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Bericht aan @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Bericht naar $groupName';
  }

  @override
  String get groupDmComposerHint => 'Berichtengroep';

  @override
  String get composerHint => 'Bericht';

  @override
  String get composerOpenExpressionPicker => 'Open expressiekiezer';

  @override
  String get composerShowKeyboard => 'Toetsenbord tonen';

  @override
  String get composerCloseAttachmentPanel => 'Sluit bijlagekiezer';

  @override
  String get composerSendMessage => 'Bericht verzenden';

  @override
  String get chatAttachmentPanelPhotos => 'Foto\'s';

  @override
  String get chatAttachmentPanelFiles => 'Bestanden';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Toegang tot fotobibliotheek nodig';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Sta toegang tot de fotobibliotheek toe om recente foto\'s en video\'s te bekijken en bij te voegen.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Instellingen openen';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Hier zie je alleen de foto\'s en video\'s die je hebt gekozen om te delen.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Beheren';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', verzenden';

  @override
  String get messageAccessibilityFailedSuffix => ', kon niet worden verzonden';

  @override
  String get messageAccessibilityAttachmentSummary => 'een bijlage';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count bijlagen';
  }

  @override
  String get messageAccessibilityImageSummary => 'een afbeelding';

  @override
  String get messageAccessibilityVideoSummary => 'een video';

  @override
  String get messageAccessibilityAudioSummary => 'een audiobestand';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'sticker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'bestand $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'een spoilerbijlage';

  @override
  String get messageAccessibilityEmbedSummary => 'een embed';

  @override
  String get messageAccessibilityEmptySummary => 'een bericht';

  @override
  String get personalNotesPrivateSpace => 'Jouw privéruimte';

  @override
  String get purgePersonalNotes => 'Persoonlijke notities opschonen';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Dit verwijdert permanent alle berichten en bijlagen in je persoonlijke notities. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get purgePersonalNotesConfirmButton => 'Leegmaken';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count berichten uit persoonlijke notities verwijderd';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Persoonlijke notities waren al leeg';

  @override
  String get purgePersonalNotesFailed =>
      'Persoonlijke notities konden niet worden gewist';

  @override
  String get userSettingsGroupYourAccount => 'Je account';

  @override
  String get userSettingsGroupBilling => 'Facturering';

  @override
  String get userSettingsGroupApplication => 'App';

  @override
  String get userSettingsGroupDeveloper => 'Ontwikkelaar';

  @override
  String get userSettingsGroupStaffOnly => 'Alleen voor medewerkers';

  @override
  String get userSettingsSearchPlaceholder => 'Instellingen doorzoeken...';

  @override
  String get userSettingsSearchClear => 'Zoekopdracht wissen';

  @override
  String get userSettingsSearchNoResults => 'Geen instellingen gevonden';

  @override
  String get userSettingsCopyLinkToSection => 'Link naar onderdeel kopiëren';

  @override
  String get userSettingsCopyLinkToPage => 'Link naar pagina kopiëren';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Pagina van $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profiel';

  @override
  String get userSettingsNavSecurityLogin => 'Beveiliging en aanmelding';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Cadeaus';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Voltooi de registratie van je account';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Claim je account om Plutonium-cadeaucodes in te wisselen of te beheren.';

  @override
  String get giftSettingsRedeemTitle => 'Cadeau inwisselen';

  @override
  String get giftSettingsRedeemDescription =>
      'Voer een cadeauboncode in om Plutonium voor je account te verzilveren.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Cadeaucode invoeren…';

  @override
  String get giftSettingsRedeemButton => 'Inwisselen';

  @override
  String get giftSettingsRedeemSuccess =>
      'Cadeau succesvol ingewisseld. Veel plezier met je Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Gekochte cadeaus';

  @override
  String get giftSettingsPurchasedDescription =>
      'Beheer je gekochte Plutonium-cadeaucodes. Deel de cadeaulink met iemand speciaal of wissel hem zelf in!';

  @override
  String get giftSettingsEmptyTitle => 'Nog geen cadeaus';

  @override
  String get giftSettingsEmptyDescription =>
      'Koop een Plutonium-cadeau vanuit het tabblad Plutonium om te delen met vrienden.';

  @override
  String get giftSettingsGoToPlutonium => 'Ga naar Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Laden van cadeau-inventaris mislukt';

  @override
  String get giftSettingsLoadFailedDescription => 'Probeer het later opnieuw.';

  @override
  String get giftSettingsTryAgain => 'Opnieuw proberen';

  @override
  String get giftSettingsGiftUrl => 'Cadeau-URL';

  @override
  String get giftSettingsCopy => 'Kopiëren';

  @override
  String get giftSettingsCopied => 'Gekopieerd';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Gekocht op $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Ingelost $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Inwisseld door $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Dit cadeau is al ingewisseld';

  @override
  String get giftSettingsRedeemForYourself => 'Voor jezelf inwisselen';

  @override
  String get giftSettingsShareWithFriend => 'Delen met een vriend';

  @override
  String get giftLinkExpiredMessage => 'This gift link has expired.';

  @override
  String get giftForSomeoneElse => 'This gift is for someone else.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Only members of $communityName can claim this gift.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Only members of the community this gift is for can claim it.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return 'This gift is for people who don\'t have $productName yet.';
  }

  @override
  String giftForUser(String name) {
    return 'For $name';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return 'For members of $communityName';
  }

  @override
  String get giftForAnyone => 'Anyone with the link';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return 'Only people without $productName';
  }

  @override
  String get giftBusy =>
      'Someone is claiming this gift right now. Try again in a moment.';

  @override
  String get giftUpdateFailedTitle => 'Couldn\'t update gift';

  @override
  String get giftUpdateFailedMessage => 'Try again in a moment.';

  @override
  String get giftManage => 'Manage gift';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link stops working in $count minutes',
      one: 'Link stops working in 1 minute',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link stops working in $count hours',
      one: 'Link stops working in 1 hour',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link stops working in $count days',
      one: 'Link stops working in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Link expired';

  @override
  String get giftNewLinkMade => 'New link made. The old link no longer works.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => 'Ready to send';

  @override
  String get giftInventoryReadyDescription =>
      'Nobody can claim these until you send them.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count ready';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, $count ready';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$length for $name';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$length for members of $communityName';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, anyone with the link';
  }

  @override
  String get giftInventorySendOne => 'Send one';

  @override
  String get giftInventorySendSeveral => 'Send several';

  @override
  String get giftInventoryCopyLinks => 'Copy links';

  @override
  String get giftInventoryDownloadLinks => 'Download links';

  @override
  String get giftInventoryLinksSaved => 'Gift links saved';

  @override
  String get giftInventoryMoreActions => 'More actions';

  @override
  String get giftInventoryRedeemOneForYourself => 'Redeem one for yourself';

  @override
  String get giftInventoryRedeemConfirmTitle =>
      'Redeem this gift for yourself?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return 'It adds $duration to your account, and you can\'t send it to anyone afterwards.';
  }

  @override
  String get giftInventorySentTitle => 'Sent';

  @override
  String get giftInventoryClaimedTitle => 'Claimed';

  @override
  String get giftInventoryClaimedDescription =>
      'Gifts claimed in the last 7 days.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return 'Claimed by $name on $date';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return 'Claimed on $date';
  }

  @override
  String get giftInventoryCopyLink => 'Copy link';

  @override
  String get giftInventoryEdit => 'Edit';

  @override
  String get giftInventoryNewLink => 'New link';

  @override
  String get giftInventoryStopLink => 'Stop link';

  @override
  String get giftInventoryLinkStopped =>
      'Link stopped. The gift is ready to send again.';

  @override
  String get giftInventoryCantBeClaimed =>
      'Can\'t be claimed right now. Edit it to choose someone else.';

  @override
  String get giftInventoryLinkCopied => 'Gift link copied';

  @override
  String get giftSendTitle => 'Send a gift';

  @override
  String giftSendDurationTitle(String duration) {
    return 'Send $duration';
  }

  @override
  String get giftEditTitle => 'Edit gift';

  @override
  String get giftSendGiftField => 'Gift';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, $count ready';
  }

  @override
  String get giftSendWhoCanClaim => 'Who can claim it';

  @override
  String get giftSendSpecificPerson => 'A specific person';

  @override
  String get giftSendCommunityMembers => 'Members of a community';

  @override
  String get giftSendPersonField => 'Person';

  @override
  String get giftSendChoosePerson => 'Choose a person';

  @override
  String get giftSendSearchPeople => 'Search people';

  @override
  String get giftSendNoPeople => 'No people found';

  @override
  String get giftSendCommunityField => 'Community';

  @override
  String get giftSendChooseCommunity => 'Choose a community';

  @override
  String get giftSendAnyoneNote =>
      'Anyone who sees the link can claim it, even with a script.';

  @override
  String get giftSendLinkExpires => 'Link stops working';

  @override
  String get giftSendKeepCurrent => 'Keep current';

  @override
  String get giftSendNever => 'Never';

  @override
  String get giftSendOneHour => '1 hour';

  @override
  String get giftSendOneDay => '1 day';

  @override
  String get giftSendSevenDays => '7 days';

  @override
  String get giftSendThirtyDays => '30 days';

  @override
  String giftSendPostInChannel(String channelName) {
    return 'Post in #$channelName';
  }

  @override
  String get giftSendSend => 'Send';

  @override
  String get giftSendAsDm => 'Send as DM';

  @override
  String get giftSendAnother => 'Send another';

  @override
  String get giftSendBuyMore => 'Buy more';

  @override
  String get giftSendBuyGift => 'Buy a gift';

  @override
  String get giftSendNoGiftsReady => 'You have no gifts ready to send.';

  @override
  String get giftSendSentTitle => 'Gift sent';

  @override
  String get giftSendLinkCopiedTitle => 'Gift link copied';

  @override
  String get giftSendLinkReadyTitle => 'Gift link ready';

  @override
  String get giftSendNotDelivered =>
      'The gift link is ready, but it couldn\'t be sent. Copy it and send it yourself.';

  @override
  String get giftSendCopy => 'Copy';

  @override
  String get giftSendUpdated => 'Gift updated';

  @override
  String get giftSendSave => 'Save';

  @override
  String get giftSendCancel => 'Cancel';

  @override
  String get giftSendDone => 'Done';

  @override
  String get giftSendHowMany => 'How many';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Make $count links',
      one: 'Make 1 link',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count links ready',
      one: '1 link ready',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other: 'You chose $requested gifts, but fewer were ready.',
      one: 'You chose 1 gift, but fewer were ready.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => 'Download';

  @override
  String get giftSendPostFailedTitle => 'Couldn\'t post the gift';

  @override
  String get giftSendPostFailedMessage => 'Try again in a moment.';

  @override
  String get giftQuantityLabel => 'How many';

  @override
  String get giftQuantityDecrease => 'One gift fewer';

  @override
  String get giftQuantityIncrease => 'One gift more';

  @override
  String giftPurchaseTitle(String productName) {
    return 'Gift $productName';
  }

  @override
  String get giftPurchaseLength => 'Gift length';

  @override
  String get giftPurchaseOneYear => '1 year';

  @override
  String get giftPurchaseSixMonths => '6 months';

  @override
  String get giftPurchaseOneMonth => '1 month';

  @override
  String giftPurchaseSavePercent(int percent) {
    return 'Save $percent%';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buy $count gifts for $total',
      one: 'Buy 1 gift for $total',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable => 'Gifts aren\'t available right now.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send your $count gifts to $name?',
      one: 'Send your $length gift to $name?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send your $count gifts here?',
      one: 'Send your $length gift here?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => 'Send';

  @override
  String get giftChatNotNow => 'Not now';

  @override
  String get giftCsvLength => 'Length';

  @override
  String get giftCsvLink => 'Link';

  @override
  String get giftCsvRules => 'Who can claim it';

  @override
  String get giftCsvExpires => 'Link stops working';

  @override
  String get giftCsvStatus => 'Status';

  @override
  String get giftCsvNotClaimed => 'Not claimed yet';

  @override
  String get giftCsvClaimed => 'Claimed';

  @override
  String get giftCsvReady => 'Ready to send';

  @override
  String get giftCsvNever => 'Never';

  @override
  String get premiumMonthly => 'Maandelijks';

  @override
  String get premiumYearly => 'Jaarlijks';

  @override
  String get premiumBuyGift => 'Cadeau kopen';

  @override
  String get premiumScrollPrompt =>
      'Scroll omlaag om alle voordelen van Plutonium te bekijken';

  @override
  String get premiumFreeVsPlutonium => 'Gratis versus Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftBannerOne =>
      'Je hebt een nieuwe cadeaubon die op je wacht!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Je hebt $count nieuwe cadeaucodes die op je wachten!';
  }

  @override
  String get premiumViewGifts => 'Cadeaus bekijken';

  @override
  String get premiumReadyToUpgrade => 'Klaar om te upgraden?';

  @override
  String get premiumReadyToBuyGift => 'Cadeau kopen?';

  @override
  String get premiumManageSubscription => 'Abonnement beheren';

  @override
  String get premiumRedeemGiftCode => 'Cadeaucode inwisselen';

  @override
  String get premiumGiftBadge => 'Cadeau';

  @override
  String get premiumCancelSubscriptionTitle => 'Abonnement opzeggen?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Je behoudt je voordelen tot je volgende verlengingsdatum, daarna heb je een respijtperiode van 3 dagen om je opnieuw te abonneren en je abonnementsgeschiedenis te behouden.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Abonnement opzeggen';

  @override
  String get premiumPurchaseHistoryTitle => 'Aankoopgeschiedenis';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Je recente facturen. Om de betaalmethode voor je abonnement te wijzigen, voeg je er een toe of kies je er een in de facturatieportal en stel je deze in als standaard.';

  @override
  String get premiumManagePaymentMethods => 'Betaalmethoden beheren';

  @override
  String get premiumSelfServeRefundButton => 'Laatste aankoop terugbetalen';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Door te kopen ga je akkoord met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>.',
      'terms':
          'Door te kopen ga je akkoord met de <terms>Servicevoorwaarden</terms>.',
      'other':
          'Door te kopen ga je akkoord met het <privacy>Privacybeleid</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Door te kopen ben je akkoord gegaan met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>.',
      'terms':
          'Door te kopen ben je akkoord gegaan met de <terms>Servicevoorwaarden</terms>.',
      'other':
          'Door te kopen ben je akkoord gegaan met het <privacy>Privacybeleid</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Gebruiksvoorwaarden</terms> en <privacy>Privacybeleid</privacy>',
      'terms': '<terms>Gebruiksvoorwaarden</terms>',
      'other': '<privacy>Privacybeleid</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Actief tot $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Opzegging gepland';

  @override
  String premiumCancelsOn(String date) {
    return 'Annuleringen op $date. Voordelen blijven actief tot dan.';
  }

  @override
  String get premiumReactivateSubscription => 'Opnieuw activeren';

  @override
  String premiumGiftedUntil(String date) {
    return 'Cadeau tot $date. Wordt niet automatisch verlengd.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Je cadeautijd is verlopen. Abonneer je om Plutonium te behouden.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Je wordt nu gefactureerd. Je resterende cadeautijd wordt toegevoegd na je betaalde periode, zodat je niets verliest.';

  @override
  String get premiumComparisonFeatureColumn => 'Functie';

  @override
  String get premiumDisclaimerRefund =>
      'Je kunt binnen 3 dagen na betaling zelf een terugbetaling aanvragen, maximaal eens per 30 dagen. Een terugbetaling van een abonnement beëindigt dat abonnement. Kopers uit de EU/EER doen bij het afrekenen afstand van het herroepingsrecht van 14 dagen om direct toegang te krijgen tot de inhoud. Gebruik de terugbetalingsknop in de app in plaats van een chargeback. Chargebacks kunnen tot permanente beperkingen van je account leiden. Stripe verwerkt betalingen veilig. Wij zien nooit je volledige kaartnummer.';

  @override
  String get premiumTermsOfService => 'Gebruiksvoorwaarden';

  @override
  String get premiumPrivacyPolicy => 'Privacybeleid';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Afrekenen kon niet worden gestart';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Er is iets misgegaan bij het starten van de betaling. Probeer het over een ogenblik opnieuw.';

  @override
  String get premiumPlanUnavailable =>
      'Dit abonnement is niet beschikbaar. Neem contact op met de ondersteuning.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Dit abonnement is niet beschikbaar. Neem contact op met de beheerders van deze instantie.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'De prijzen in deze versie van de app zijn iets hoger, omdat $percent van elke betaling naar de kosten van de distributie gaat.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Betaling afronden';

  @override
  String get premiumCompletePaymentBody =>
      'Je wordt nu doorgestuurd naar Stripe om de betaling te voltooien. Keer terug naar Fluxer zodra je dit hebt gedaan.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Kies betaalmethode';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Betaal met automatische Pix om terugkerende kosten rechtstreeks vanaf uw Braziliaanse bank te autoriseren. Of kies \'kaart gebruiken\' om een creditcard in te voeren op het volgende scherm van Stripe.';

  @override
  String get premiumUsePix => 'Gebruik Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Betaal met UPI om een RBI-conform e-mandaat van uw Indiase bank in te stellen. Of kies kaart gebruiken om een creditcard in te voeren op het volgende scherm van Stripe.';

  @override
  String get premiumUseUpi => 'Gebruik UPI';

  @override
  String get premiumUseCard => 'Kaart gebruiken';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Het factureringsportaal kon niet worden geopend';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Er is iets misgegaan bij het openen van het factureringsportaal. Probeer het zo meteen opnieuw.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Je bent al Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary bevat al permanente toegang, dus een terugkerend abonnement is niet nodig. Je kunt nog steeds cadeaus kopen voor anderen.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonnement bestaat al';

  @override
  String get premiumExistingSubscriptionBody =>
      'We hebben een bestaand Fluxer Plutonium-abonnement voor dit account gevonden. Beheer het in het beveiligde factureringsportaal om betalingsgegevens bij te werken of de verlengingsstatus te controleren. Als je net hebt betaald, wacht dan een minuut en open deze pagina opnieuw.';

  @override
  String get premiumPurchasesDisabledTitle => 'Aankopen niet beschikbaar';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Aankopen zijn uitgeschakeld voor dit account. Neem contact op met $supportEmail als dit onjuist lijkt.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Aankopen zijn uitgeschakeld voor dit account. Neem contact op met de beheerders van deze instantie als dit onjuist lijkt.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Claim je account om Fluxer Plutonium te kopen.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Je moet je e-mailadres verifiëren voordat je Fluxer Plutonium kunt kopen.';

  @override
  String get premiumPerkCommunities => 'Communities';

  @override
  String get premiumPerkMessageCharacterLimit => 'Tekenlimiet voor berichten';

  @override
  String get premiumPerkFileUploadSize => 'Grootte van bestandsupload';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Geanimeerde emoji\'s gebruiken';

  @override
  String get premiumPerkVideoQuality => 'Videokwaliteit';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Geanimeerde avatars en profielbanners';

  @override
  String get premiumPerkEarlyAccess => 'Vroege toegang tot nieuwe functies';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Tot 4K/60 FPS';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly of $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'of';

  @override
  String get storePlutoniumManageHeading => 'Je abonnement';

  @override
  String get storePlutoniumCompareProfile =>
      'Een apart profiel voor elke community';

  @override
  String get storePlutoniumCompareBadge => 'Abonnee-badge op je profiel';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Achtergronden voor videogesprekken die je kunt opslaan';

  @override
  String get storePlutoniumCompareCommunities =>
      'Communities waar je lid van kunt worden';

  @override
  String get storePlutoniumCompareCharacters => 'Tekens in één bericht';

  @override
  String get storePlutoniumCompareUpload =>
      'Grootste bestand dat je kunt uploaden';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Gebruik geanimeerde emoji\'s in berichten';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Gebruik aangepaste emoji\'s en stickers in elke community';

  @override
  String get storePlutoniumCompareAvatar =>
      'Geanimeerde avatar en profielbanner';

  @override
  String get storePlutoniumCompareThemes => 'Aangepaste thema\'s voor de app';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Meer informatie over Visionary.';

  @override
  String premiumPageSummaryLead(String productName) {
    return 'Subscribing funds $productName and unlocks';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return 'Uploads up to $size';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send messages up to $countText characters',
      one: 'Send messages up to $countText character',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji =>
      'Aangepaste emoji en stickers in elke chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Geanimeerd profiel, badge en aangepast 4-cijferig nummer';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Een apart profiel voor elke community';

  @override
  String get storePlutoniumHighlightsMore => 'En meer';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Wordt automatisch verlengd via Google Play totdat je opzegt.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Wordt automatisch verlengd via de App Store totdat je opzegt.';

  @override
  String get storePlutoniumAppleEula =>
      'Standaardgebruiksvoorwaarden van Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Aankopen herstellen';

  @override
  String get storePlutoniumRestoreDone =>
      'Je Plutonium-abonnement is hersteld.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Er is geen Plutonium-abonnement om te herstellen voor dit Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Kon aankopen niet herstellen. Probeer het over een ogenblik opnieuw.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Je hebt al een Fluxer Plutonium-abonnement.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Het Apple Account op dit apparaat betaalt al voor Plutonium op een ander Fluxer-account.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium is niet toegevoegd';

  @override
  String get storePlutoniumClaimFailedBody =>
      'De App Store heeft je aankoop bevestigd, maar Plutonium kon niet aan dit account worden toegevoegd. Tik op \"Aankopen herstellen\" om het opnieuw te proberen, of neem contact op met support als het nog steeds niet werkt.';

  @override
  String get storePlutoniumWaiting =>
      'Aankoop ontvangen. Plutonium verschijnt hier zodra het is geactiveerd.';

  @override
  String get storePlutoniumApprovalPending =>
      'Je aankoop wacht op goedkeuring. Plutonium wordt aan je account toegevoegd zodra de aankoop is goedgekeurd.';

  @override
  String get storePlutoniumLoadFailed =>
      'Kon de Plutonium-abonnementen niet laden. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get storePlutoniumRetry => 'Opnieuw proberen';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/yr';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/mo';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return 'Paying yearly costs $percent% less than paying monthly.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return 'Save $percent%';
  }

  @override
  String get premiumPageSubscribeYearly => 'Subscribe yearly';

  @override
  String get premiumPageSubscribeMonthly => 'Subscribe monthly';

  @override
  String get premiumPageRedeemGiftCode => 'Redeem a gift code';

  @override
  String premiumPageGift(String premiumProductName) {
    return 'Gift $premiumProductName';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName is the main way people support $productName. You get higher limits and a few extras on your own account in return.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return 'Learn more about $premiumProductName';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return 'You\'re a $premiumProductName member. Thanks for supporting an independent communication platform.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return 'You\'re a $premiumProductName member.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return 'Someone gifted you $premiumProductName. Your perks stay active until $date.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return 'Your $premiumProductName perks have ended. Subscribe again to bring them back.';
  }

  @override
  String get premiumPageGrace =>
      'We could not renew your subscription. Update your payment method to keep your perks.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return 'Your gift time has ended. Subscribe to keep $premiumProductName.';
  }

  @override
  String get premiumPageAboutCompany =>
      'Fluxer is made by Fluxer Platform AB, a small independent company in Sweden. We have no venture capital, and we won\'t take any. Fluxer is paid for by the people who use it and choose to support it.';

  @override
  String get premiumPageAboutFounderRole => 'Creator of Fluxer';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return 'Why $productName has $premiumProductName';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return 'What $premiumProductName adds';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return 'Screen share in up to $resolution at $fps fps';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return 'Screen share in up to $resolution at $fps fps in the desktop app';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return 'Send files up to $size';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution at $fps fps';
  }

  @override
  String get premiumPagePerkCustomTag =>
      'Pick the 4-digit number after your username';

  @override
  String get premiumPagePerkScreenShare => 'Screen share quality';

  @override
  String get premiumPagePerkCamera => 'Camera quality';

  @override
  String get premiumPagePerkEntranceSound =>
      'An entrance sound that plays when you join a voice channel';

  @override
  String get premiumPageTagFootnoteMarker => 'Footnote about custom tags';

  @override
  String get premiumPageFreeTitle => 'Free for everyone';

  @override
  String get premiumPageFreeAccountTitle => 'Your account';

  @override
  String get premiumPageFreeCommunityTitle => 'Every community';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Join up to $countText communities',
      one: 'Join up to $countText community',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Messages up to $countText characters long',
      one: 'Messages up to $countText character long',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls => 'Voice and video calls and screen sharing';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText custom emojis',
      one: '$countText custom emoji',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText stickers',
      one: '$countText sticker',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => 'Role icons';

  @override
  String get premiumPageFreeAnimatedIcon => 'An animated icon and banner';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText roles',
      one: '$countText role',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText channels',
      one: '$countText channel',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return 'There are no boosts. $premiumProductName only changes your own account.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return 'Other ways to support $productName';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return 'If open source and self-hosting are the parts you care about most, the Operator Pass and donations are good ways to support $productName.';
  }

  @override
  String get premiumPageOperatorPassBody =>
      'A one-time purchase that comes with a numbered certificate.';

  @override
  String get premiumPageDonateTitle => 'Donate';

  @override
  String get premiumPageDonateBody =>
      'Give any amount, once, every month or every year.';

  @override
  String premiumPageClosing(String productName) {
    return 'If you choose to support $productName, thank you.';
  }

  @override
  String get premiumPageClosingGift =>
      'Your remaining gift time is added after your paid period.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary omvat al permanente toegang, dus een terugkerend abonnement is niet nodig.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Privacy Dashboard';

  @override
  String get userSettingsNavAuthorizedApps => 'Geautoriseerde apps';

  @override
  String get userSettingsNavBlockedUsers => 'Geblokkeerde gebruikers';

  @override
  String get userSettingsNavLinkedDevices => 'Gekoppelde apparaten';

  @override
  String get userSettingsNavConnections => 'Verbindingen';

  @override
  String get userSettingsNavLookAndFeel => 'Uiterlijk';

  @override
  String get userSettingsNavAccessibility => 'Toegankelijkheid';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio en video';

  @override
  String get userSettingsNavShortcuts => 'Sneltoetsen';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Configureer je microfoon, luidsprekers en stemverwerking.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Configureer de kwaliteit van je camera en scherm delen.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Gedrag in gesprek';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Bevestigingsprompts tijdens spraak- en videogesprekken.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Invoerapparaat';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Uitvoerapparaat';

  @override
  String get audioAndVideoStreamOutputLabel => 'Stream output';

  @override
  String get audioAndVideoStreamOutputDescription =>
      'Pick another device to hear streams apart from voices.';

  @override
  String get audioAndVideoStreamOutputSameAsVoice => 'Same as voice';

  @override
  String get audioAndVideoInputChannelsLabel => 'Input channels';

  @override
  String get audioAndVideoInputChannelsDescription =>
      'Only these channels are sent. Other channels, like the loopback of an audio interface, stay out of your mic.';

  @override
  String get audioAndVideoInputChannelFirst => 'Channel 1';

  @override
  String get audioAndVideoInputChannelSecond => 'Channel 2';

  @override
  String get audioAndVideoInputChannelFirstTwo => 'Channels 1 and 2';

  @override
  String get audioAndVideoWindowsEffectsLabel => 'Use Windows audio effects';

  @override
  String get audioAndVideoWindowsEffectsDescription =>
      'Keeps the effects Windows and your microphone software add, like an equalizer, noise removal or boost. Applies to this microphone only.';

  @override
  String get audioAndVideoStereoMicrophoneLabel => 'Stereo microphone';

  @override
  String get audioAndVideoStereoMicrophoneDescription =>
      'Sends both channels of a stereo microphone. Needs all processing off and a channel at 64 kbps or higher.';

  @override
  String get audioAndVideoNoiseSuppressionStereo =>
      'Not available with stereo input';

  @override
  String get audioAndVideoNoiseSuppressionWindowsActive =>
      'Windows audio effects already reduce noise on this microphone. None is recommended.';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Standaard';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Gebruik luidspreker';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Als het uit staat, wordt audio afgespeeld via de oortelefoon of aangesloten koptelefoon.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Invoervolume';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Uitvoervolume';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Spraakverwerking';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Stemfocus';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Aanbevolen. Verbetert je microfoongeluid voor duidelijke spraak.';

  @override
  String get audioAndVideoDirectInputLabel => 'Directe invoer';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Verstuurt je audio onbewerkt. Het beste als je externe audiosoftware gebruikt.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Aangepast';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Pas elke instelling zelf aan: ruisonderdrukking, echo-onderdrukking en versterking.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Ruisonderdrukking';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Geen';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Echo-onderdrukking';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatische versterkingsregeling';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Evens out your mic volume so you are not too quiet.';

  @override
  String get audioAndVideoMutedSpeechLabel => 'Warn me if I talk while muted';

  @override
  String get audioAndVideoMutedSpeechDescription =>
      'During calls, shows a reminder with an unmute button.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Noise gate';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Keeps all background noise.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Reduces steady sounds like fans.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Mutes your mic while you\'re quiet. Doesn\'t remove noise while you talk.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Recommended. Removes noise like typing and fans while you talk.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseAlternativeDescription =>
      'Removes noise like typing and fans while you talk.';

  @override
  String get audioAndVideoNoiseSuppressionAppleDescription =>
      'Recommended. Your device removes the noise, and you can pick a mic mode during calls.';

  @override
  String get audioAndVideoNoiseSuppressionAppleNeedsEcho =>
      'Apple noise suppression only works with echo cancellation on. Using RNNoise instead.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return '$requested could not start. Using $effective instead.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Stops your speakers from looping back into your mic.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Audio processing (direct input, raw)';

  @override
  String get voiceAudioProcessingFocusedVoice =>
      'Audio processing (focused voice)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Audio processing (custom, enhanced)';

  @override
  String get voiceAudioProcessingCustom => 'Audio processing (custom)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Audio processing (custom, no suppression)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Looks like you\'re using $processor. Stacking Fluxer\'s processing on top can cause pumping or distortion. Direct input passes your audio through untouched.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => 'Switch to direct input';

  @override
  String get audioAndVideoMicTestSectionTitle => 'Microfoontest';

  @override
  String get audioAndVideoMicTestStartLabel => 'Microfoontest starten';

  @override
  String get audioAndVideoMicTestStopLabel => 'Microfoontest stoppen';

  @override
  String get audioAndVideoCameraLabel => 'Camera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Camera spiegelen';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Camerakwaliteit';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kwaliteit scherm delen';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Beeldsnelheid';

  @override
  String get audioAndVideoFrameRate15Label => '15 beelden/sec';

  @override
  String get audioAndVideoFrameRate30Label => '30 fps';

  @override
  String get audioAndVideoFrameRate60Label => '60 fps';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => 'Source';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Streaming mode';

  @override
  String get audioAndVideoStreamingModeGaming => 'Gaming';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Screen share';

  @override
  String get audioAndVideoStreamingModeCustom => 'Custom';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return 'Smooth $frameRate FPS at up to $resolution';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'Sharp text at up to $resolution, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Dial in your own numbers';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return 'Set by the $preset preset. Picking a value here switches to Custom.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Your saved $savedResolution at $savedFrameRate FPS needs $premiumProductName, so shares use $resolution at $frameRate FPS.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Screen share';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return 'Unlock HD screen share with $premiumProductName';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Share your screen in high definition (1080p), quad HD (1440p), or native source resolution, at up to 60 FPS.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Share your screen in 1080p in the app, and in quad HD (1440p) or native source resolution at up to 60 FPS in the desktop app.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return 'Get $premiumProductName';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Advanced video settings';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Open advanced media settings';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Frame rates above 30 FPS require $premiumProductName';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'This instance currently allows screen sharing up to $resolution at $frameRate FPS.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'Screen sharing on iOS is limited to 1080p.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Bitrate';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'With Automatic, the bitrate follows your resolution and frame rate. Higher values keep fast motion sharper and use more upload bandwidth.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Automatic';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Niet vragen als ik mijn camera verberg';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Niet vragen bij het verbergen van mijn schermdeling';

  @override
  String get userSettingsNavNotifications => 'Meldingen';

  @override
  String get notificationsGeneralSectionTitle => 'Algemeen';

  @override
  String get notificationsEnableNotificationsLabel => 'Meldingen inschakelen';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Ontvang meldingen wanneer je berichten ontvangt. Mogelijk moet je meldingen voor $productName toestaan in de instellingen van je apparaat. Voor meldingen per kanaal/community open je de meldingsinstellingen via het menu van een community.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Desktopmeldingen inschakelen';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Gebruikt het meldingencentrum van het besturingssysteem. Klik voor instellingen per kanaal of community met de rechtermuisknop op een communitypictogram en open de meldingsinstellingen.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Time-out voor pushmeldingen (inactief)';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName stuurt geen pushmeldingen naar je mobiele apparaten zolang je actief bent op je computer. Kies hoelang je op je computer inactief moet zijn voordat je pushmeldingen ontvangt.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuut';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Vermeldingsvoorkeur';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Voorkeur voor vermeldingen in antwoorden';

  @override
  String get notificationsMentionNoPreferenceName => 'Geen voorkeur';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName =>
      'Voorkeur voor @vermeldingen';

  @override
  String get notificationsMentionPreferMentionBody =>
      'Replies @mention you by default. People can turn it off without a warning.';

  @override
  String get notificationsMentionPreferMentionWarnName =>
      'Prefer @mention, with a warning';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      'Replies @mention you by default. People see a lock on the @ button and are asked to confirm before turning it off.';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Voorkeur voor geen @vermelding';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      'Replies don\'t @mention you by default. People can turn it on without a warning.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      'Prefer no @mention, with a warning';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      'Replies don\'t @mention you by default. People see a lock on the @ button and are asked to confirm before turning it on.';

  @override
  String get notificationsMentionPreferenceSearchWarning => 'Warning';

  @override
  String get notificationsMentionPreferenceSearchLock => 'Lock';

  @override
  String get notificationsTtsSectionTitle => 'Tekst-naar-spraakmeldingen';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Spraakweergave inschakelen voor /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Laat /tts je bericht voorlezen. Als je de instelling uitschakelt, blijven deze commando\'s als normale tekst zichtbaar.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Pas afspeelsnelheid aan in ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Toegankelijkheid';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Berichten automatisch voorlezen';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Zet binnenkomende inhoud om in spraak, ongeacht of deze met /tts is verstuurd.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Elk kanaal';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Laat elk binnenkomend bericht voorlezen, ongeacht welk kanaal je hebt geopend.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Alleen actief kanaal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Leest alleen het kanaal voor dat je bekijkt. De voorleesfunctie volgt je tussen kanalen.';

  @override
  String get notificationsTtsModeNeverName => 'Nooit automatisch';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Blijf stil, tenzij iemand handmatig /tts uitvoert.';

  @override
  String get notificationsTtsModeAriaLabel => 'Alle berichten hardop voorlezen';

  @override
  String get notificationsSoundsSectionTitle => 'Geluiden';

  @override
  String get notificationsMasterVolumeLabel => 'Hoofdvolume';

  @override
  String get notificationsMasterVolumeDescription =>
      'Stelt het volume in voor elk geluidseffect. Individuele geluidsinstellingen negeren dit.';

  @override
  String get notificationsResetToDefaultVolume => 'Standaardvolume herstellen';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Alle meldingsgeluiden uitschakelen';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Je bestaande instellingen voor meldingsgeluiden blijven behouden.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Meer geluidseffecten weergeven';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Minder geluidseffecten weergeven';

  @override
  String get notificationsPreviewSound => 'Geluid beluisteren';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume per geluid';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Stel aangepaste volumes in voor individuele geluiden. Geluiden zonder een eigen volume volgen het hoofdvolume.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Actieve aangepaste geluidsvolume-instellingen: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Volgen van hoofd • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Stel $label opnieuw in op hoofdvolume';
  }

  @override
  String get notificationsResetAllOverrides => 'Alle aangepaste waarden wissen';

  @override
  String notificationsMuteSound(String label) {
    return '$label dempen';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Dempen opheffen voor $label';
  }

  @override
  String get notificationsSoundMessage => 'Meldingen voor communityberichten';

  @override
  String get notificationsSoundDirectMessage =>
      'Meldingen voor directe berichten';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Meldingen voor berichten in dit kanaal';

  @override
  String get notificationsSoundMute => 'Microfoon dempen';

  @override
  String get notificationsSoundUnmute => 'Microfoon inschakelen';

  @override
  String get notificationsSoundDeaf => 'Geluid uitschakelen';

  @override
  String get notificationsSoundUndeaf => 'Geluid inschakelen';

  @override
  String get notificationsSoundUserJoin => 'Gebruiker betreedt kanaal';

  @override
  String get notificationsSoundUserLeave => 'Gebruiker verlaat kanaal';

  @override
  String get notificationsSoundUserMove => 'Gebruiker heeft kanaal verplaatst';

  @override
  String get notificationsSoundViewerJoin => 'Kijker is bij de stream gekomen';

  @override
  String get notificationsSoundViewerLeave => 'Kijker verlaat stream';

  @override
  String get notificationsSoundVoiceDisconnect => 'Spraakverbinding verbroken';

  @override
  String get notificationsSoundIncomingRing => 'Inkomende oproep';

  @override
  String get notificationsSoundCameraOn => 'Camera aan';

  @override
  String get notificationsSoundCameraOff => 'Camera uit';

  @override
  String get notificationsSoundScreenShareStart => 'Scherm delen starten';

  @override
  String get notificationsSoundScreenShareStop => 'Scherm delen stoppen';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Kon pushmelding-time-out niet bijwerken. Probeer het opnieuw.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Kon voorkeursinstellingen voor vermeldingen niet bijwerken. Probeer het opnieuw.';

  @override
  String get notificationsPermissionDeniedTitle => 'Meldingen geblokkeerd';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Meldingen inschakelen mislukt. Sta meldingen toe om door te gaan.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Pushprovider';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributeur';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Niet geselecteerd';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Distributeur kiezen';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Pushdistributeur wijzigen';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Gateway';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push-relay';

  @override
  String get notificationsPushDeliveryRelayInUse => 'In gebruik';

  @override
  String get notificationsPushDeliveryRelayOff => 'Uit';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Niet gebruikt';

  @override
  String get notificationsPushRelaySectionTitle => 'Relay voor pushmeldingen';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider levert pushmeldingen alleen via de eigen dienst, dus meldingen voor dit apparaat gaan via de Fluxer-relay.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Fluxer-pushrelay gebruiken';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Als je dit uitschakelt, wordt de pushregistratie van dit apparaat verwijderd en ontvangt het geen pushmeldingen meer.';

  @override
  String get pushRelayConsentTitle => 'Relay voor pushmeldingen';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider levert pushmeldingen alleen via de eigen dienst, dus meldingen voor dit apparaat gaan via de Fluxer-relay.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Ga akkoord met de ';

  @override
  String get pushRelayConsentNoticeLink =>
      'privacyverklaring voor de pushrelay';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' om pushmeldingen op dit apparaat in te schakelen. Je hoeft maar één keer per apparaat akkoord te gaan.';

  @override
  String get pushRelayConsentAgree => 'Akkoord en doorgaan';

  @override
  String get pushRelayConsentDecline => 'Niet nu';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Taal en tijd';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Interfacetaal';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Kies de taal die in de app wordt gebruikt';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Tijdnotatie';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Kies hoe tijden worden weergegeven in de app';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Tijdnotatie selecteren';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatisch';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-uurs';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-uurs';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Tijdnotatie van de apptaal: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Tijdnotatie van het systeem: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Systeeminstellingen gebruiken voor tijdnotatie';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Kon de tijdnotatie niet bijwerken';

  @override
  String get userSettingsNavDefaultApps => 'Standaard-apps';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webbrowser';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Kies welke browser wordt geopend als je op een link tikt.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Als een app voor een site is geïnstalleerd, worden koppelingen eerst in die app geopend.';

  @override
  String get defaultAppsWebBrowserInApp => 'Ingebouwde browser';

  @override
  String get defaultAppsWebBrowserExternal => 'Externe browser';

  @override
  String get userSettingsNavAppIcon => 'App-pictogram';

  @override
  String get appIconSectionTitle => 'App-pictogram';

  @override
  String get appIconSectionDescription =>
      'Kies welk pictogram op je beginscherm verschijnt.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Kies welk pictogram op je startscherm verschijnt. Als je het pictogram wijzigt, wordt de app opnieuw gestart.';

  @override
  String get appIconAndroidChangeTitle => 'App-pictogram wijzigen?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer wordt opnieuw gestart om het nieuwe pictogram op je startscherm toe te passen.';

  @override
  String get appIconAndroidChangeConfirm => 'Pictogram wijzigen';

  @override
  String get appIconOptionDefault => 'Standaard';

  @override
  String get appIconOptionStarfield => 'Sterrenveld';

  @override
  String get appIconOptionSweden => 'Zweden';

  @override
  String get appIconOptionGreyscale => 'Grijstinten';

  @override
  String get appIconOptionRainbow => 'Regenboog';

  @override
  String get appIconOptionWaves => 'Golven';

  @override
  String get appIconOptionChromaticAberration => 'Chromatische aberratie';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistisch';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalistisch in grijstinten';

  @override
  String get appIconUnsupported =>
      'Het wijzigen van het app-icoon is niet beschikbaar op dit apparaat.';

  @override
  String get userSettingsNavAdvanced => 'Geavanceerd';

  @override
  String get advancedPerformanceReportingTitle => 'Prestatierapportage';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Help Fluxer bugs in deze app op te lossen door crash- en prestatiegegevens te delen. Dit staat standaard uit.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Verstuur crash- en prestatierapporten';

  @override
  String get advancedCrashReportingDescription =>
      'Rapporten gaan naar de fouttracker van Fluxer, ook als je bent ingelogd op een andere instantie. Ze zijn gekoppeld aan een willekeurige ID voor deze installatie en bevatten geen account-ID, instantienamen of berichtinhoud.';

  @override
  String get observabilityReportingConsentTitle => 'Help crashes op te lossen';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer is onverwacht afgesloten. Als je een crashrapport stuurt, kunnen we het probleem sneller vinden en oplossen.';

  @override
  String get observabilityReportingConsentBody =>
      'Rapporten bevatten crashlogs, fouten, prestatiegegevens, timings van netwerkverzoeken en de schermen en tikken die tot een probleem hebben geleid, gekoppeld aan een willekeurige ID voor deze installatie. Ze bevatten nooit berichtinhoud en gaan alleen naar de eigen foutentracker van Fluxer. Je kunt dit op elk moment uitschakelen.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Om dit later in te schakelen, open je Instellingen → Geavanceerd → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Crashrapporten sturen';

  @override
  String get observabilityReportingConsentDecline => 'Niet meer vragen';

  @override
  String get observabilityReportingConsentNotNow => 'Niet nu';

  @override
  String get advancedSettingsConfigure => 'Configureren';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privacy';

  @override
  String get advancedSettingsCategoryAppearance => 'Uiterlijk';

  @override
  String get advancedSettingsCategoryAccessibility => 'Toegankelijkheid';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Spraak';

  @override
  String get advancedSettingsCategoryDeveloper => 'Ontwikkelaar';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Tekstselectie inschakelen';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Sta tekstselectie in de app toe';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Miniatuurvoorbeelden op de videotijdlijn inschakelen';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatuur of actueel beeld tijdens het spoelen door video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptische feedback';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Trillingsfeedback voor tikken en acties. Wordt niet gesynchroniseerd met andere apparaten.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko weergeven';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-kat die je cursor achterna zit';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Neko tonen in je chatinvoer';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Splash zoom-animatie';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Zoom het logo uit bij het verlaten van het welkomstscherm';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Citaten op het welkomstscherm';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Toon een willekeurig citaat op het welkomstscherm. Wordt niet gesynchroniseerd tussen apparaten.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Toetsenbordtips';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Sneltoetshints in tooltips';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Gedrag bij deelnemen aan spraakkanaal';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Bevestiging of dubbelklik bij deelname aan spraakkanalen in communities';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Dubbelklikken vereist om spraakkanalen te betreden';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Bevestigen voordat je deelneemt aan spraakkanalen';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'GIF\'s automatisch verzenden zodra je ze selecteert';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIF\'s automatisch verzenden vanuit de kiezer zonder bevestiging';

  @override
  String get advancedSettingMediaButtonsLabel => 'Mediaknoppen';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Pas aan welke knoppen en indicatoren op mediabijlagen en ingesloten inhoud worden weergegeven';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Upload bestanden voordat je ze verzendt';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Begin direct na het toevoegen van bijlagen aan het invoerveld met het uploaden ervan';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Trackingparameters uit URL\'s verwijderen';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Trackingparameters automatisch verwijderen uit URL\'s in berichten die je verstuurt';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Alle externe links vertrouwen';

  @override
  String get advancedSettingSearchEnginesLabel => 'Zoekmachines';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Configureer de zoekmachines die worden gebruikt voor geselecteerde tekst';

  @override
  String get advancedSettingTranslatorsLabel => 'Vertalers';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Configureer de vertaalproviders die worden gebruikt voor geselecteerde tekst';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Omgekeerd zoeken op afbeeldingen';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Aanbieders van omgekeerd zoeken naar afbeeldingen';

  @override
  String get advancedSettingMessageActionBarLabel => 'Actiebalk voor berichten';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Pas de actiebalk aan die verschijnt wanneer je de muis over berichten beweegt';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Suggesties voor expressies';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Kies wat er verschijnt wanneer je een dubbele punt typt in het tekstvak';

  @override
  String get advancedSettingInputButtonsLabel => 'Knoppen voor berichtinvoer';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Kies welke knoppen er in het invoerveld voor berichten worden weergegeven';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Naar beneden scrollen bij het verzenden van een bericht';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Kies hoe de chat scrolt nadat je een bericht hebt verzonden';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Bevestiging voor \"Alles als gelezen markeren\" overslaan';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Markeer alle ongelezen inboxkanalen direct als gelezen, zonder om bevestiging te vragen';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Gedempte kanalen standaard verbergen';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Verberg kanalen die je hebt gedempt in communityzijbalken';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF-indicator tonen';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Vervaldatum bijlagen tonen';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Verwijderknop tonen';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Downloadknop tonen';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Knop voor het verbergen van ingesloten inhoud tonen';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Toon berichtenactiebalk';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Alleen meer-knop weergeven';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Snelle reacties tonen';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Uitvouwen met Shift inschakelen';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Standaardemoji\'s tonen in suggesties voor expressies';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Aangepaste emoji\'s tonen in suggesties voor expressies';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Toon stickers in suggesties voor expressies';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF-knop weergeven';

  @override
  String get advancedSettingShowStickersButtonLabel => 'Stickerknop weergeven';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Toon emoji-knop';

  @override
  String get advancedSettingShowSendButtonLabel => 'Verzendknop tonen';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Meldingen over nieuwe apparaten tonen';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Om bevestiging vragen bij nieuwe audioapparaten';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Volumeregeling voor verbindingen';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Volumeregelaars voor deelnemers per apparaat tonen in spraakmenu’s';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Gedrag van voorbeelden bij schermdelen';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Gedrag van voorbeelden, aparte vensters en streamminiaturen';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Codec voor scherm delen';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videocodec voor scherm delen';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatisch (aanbevolen)';

  @override
  String get advancedSettingScreenShareCodecAv1 => 'AV1';

  @override
  String get advancedSettingScreenShareCodecH265 => 'H.265';

  @override
  String get advancedSettingScreenShareCodecVp9 => 'VP9';

  @override
  String get advancedSettingScreenShareCodecH264 => 'H.264';

  @override
  String get advancedSettingScreenShareCodecVp8 => 'VP8';

  @override
  String get advancedSettingScreenShareEncoderLabel => 'Encoder path';

  @override
  String get advancedSettingScreenShareEncoderDescription =>
      'Encoder preference for screen shares. Takes effect the next time you join voice.';

  @override
  String get advancedSettingScreenShareEncoderNoHardware =>
      'No hardware encoder was found on this device, so Prefer hardware works like Automatic.';

  @override
  String get advancedSettingScreenShareEncoderAutomatic => 'Automatic';

  @override
  String get advancedSettingScreenShareEncoderHardware => 'Prefer hardware';

  @override
  String get advancedSettingScreenShareEncoderSoftware => 'Prefer software';

  @override
  String get advancedSettingsCategoryMediaCache => 'Media cache';

  @override
  String get advancedSettingsMediaCacheSectionDescription =>
      'Images, GIFs, stickers, avatars and video previews are saved so they load faster. These settings only apply to this device.';

  @override
  String get advancedSettingMediaCacheLimitLabel => 'Cache limit';

  @override
  String get advancedSettingMediaCacheLimitDescription =>
      'The most space saved media can use. The least recently used files are removed first.';

  @override
  String get advancedSettingMediaCacheLimitAutomatic => 'Automatic';

  @override
  String get advancedSettingMediaCacheKeepLabel => 'Keep unused media for';

  @override
  String get advancedSettingMediaCacheKeepDescription =>
      'Saved media you haven\'t seen for this long is removed when the app starts.';

  @override
  String advancedSettingMediaCacheKeepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get advancedSettingMediaCacheClearLabel => 'Clear media cache';

  @override
  String get advancedSettingMediaCacheClearDescription =>
      'Removes saved media from this device. It downloads again when you need it.';

  @override
  String advancedSettingMediaCacheUsage(String size) {
    return 'Using $size on this device.';
  }

  @override
  String get advancedSettingMediaCacheClearAction => 'Clear';

  @override
  String get advancedSettingMediaCacheClearConfirmTitle => 'Clear media cache?';

  @override
  String get advancedSettingMediaCacheClearConfirmDescription =>
      'Images, GIFs, stickers, avatars and video previews will be removed from this device and download again when you need them. Your messages and downloaded files aren\'t affected.';

  @override
  String get advancedSettingMediaCacheClearedToast => 'Media cache cleared';

  @override
  String get advancedSettingMediaCacheClearFailedToast =>
      'Couldn\'t clear the media cache. Try again.';

  @override
  String get advancedSettingPauseScreenSharePreviewLabel =>
      'Voorbeeld van mijn gedeelde scherm op de achtergrond pauzeren';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Miniatuur van mijn streamvoorbeeld verbergen';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Ontwikkelaarsmodus inschakelen';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Ontwikkelaarsmodus inschakelen';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Standaard zoekmachine';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Kies welke zoekmachine standaard wordt gebruikt bij het zoeken naar geselecteerde tekst.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Ingebouwde zoekmachines';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Schakel ingebouwde zoekmachines in of uit. Ingeschakelde zoekmachines verschijnen in het contextmenu van berichten wanneer tekst is geselecteerd.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Aangepaste zoekmachines';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Voeg je eigen zoekmachines toe met een aangepast URL-patroon. Gebruik \'$query\' als placeholder voor de zoektekst.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Zoekmachine toevoegen';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Schakel hieronder ten minste één zoekmachine in.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Zoekmachine verwijderen';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Standaard vertaler';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Kies welke vertaler standaard wordt gebruikt bij het vertalen van geselecteerde tekst.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Ingebouwde vertalers';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Schakel ingebouwde vertalers in of uit. Ingeschakelde vertalers verschijnen in het contextmenu van berichten wanneer tekst is geselecteerd.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Aangepaste vertalers';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Voeg je eigen vertalers toe met een aangepast URL-patroon. Gebruik \'$query\' als placeholder voor de te vertalen tekst.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Vertaler toevoegen';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Schakel hieronder ten minste één vertaler in.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Vertaler verwijderen';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Standaard omgekeerd zoeken naar afbeeldingen';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Kies welke zoekmachine voor omgekeerd zoeken standaard wordt gebruikt bij het zoeken naar een afbeelding.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Ingebouwd omgekeerd zoeken naar afbeeldingen';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Schakel ingebouwde providers voor omgekeerd zoeken naar afbeeldingen in of uit. Ingeschakelde providers verschijnen in de opties van afbeeldingen.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Aangepast omgekeerd zoeken naar afbeeldingen';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Voeg je eigen providers voor omgekeerd zoeken op afbeeldingen toe met een aangepast URL-patroon. Gebruik \'$url\' als placeholder voor de afbeeldings-URL.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Omgekeerd zoeken naar afbeeldingen toevoegen';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Zoeken met $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Vertalen met $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Schakel hieronder ten minste één provider voor omgekeerd zoeken naar afbeeldingen in.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Omgekeerd zoeken naar afbeeldingen verwijderen';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Zoekmachine toevoegen';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Zoekmachine bewerken';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Vertalingsprovider toevoegen';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Vertalingsprovider bewerken';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Zoekmachine voor omgekeerd zoeken toevoegen';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Zoekmachine voor omgekeerd zoeken bewerken';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Naam';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-patroon';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mijn zoekmachine';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mijn vertaler';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Mijn omgekeerde afbeeldingszoekopdracht';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Gebruik \'$query\' waar de zoektekst moet worden ingevoegd.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Gebruik \'$query\' waar de te vertalen tekst moet worden ingevoegd.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Gebruik \'$url\' waar de afbeeldings-URL moet worden ingevoegd.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Naam is vereist.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-patroon is vereist.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL-patroon moet \'$query\' bevatten.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-patroon moet \'$url\' bevatten.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL-patroon moet een geldige URL zijn.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Toevoegen';

  @override
  String get advancedSettingEditSearchProviderAction => 'Bewerken';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Verwijderen';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Weet je zeker dat je $engineName wilt verwijderen?';
  }

  @override
  String get userSettingsNavApplications => 'Applicaties';

  @override
  String get userSettingsNavAppLogs => 'App-logboeken';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Privacybeleid van de Fluxer-app';

  @override
  String get userSettingsTitle => 'Instellingen';

  @override
  String get userSettingsCopyAppInfo => 'App-info kopiëren';

  @override
  String get userSettingsNavDeveloperTools => 'Ontwikkelaarstools';

  @override
  String get userSettingsNavLimitsConfig => 'Limieten config';

  @override
  String get userSettingsNavFeatureFlags => 'Functievlaggen';

  @override
  String get userSettingsNavHelp => 'Hulp en ondersteuning';

  @override
  String get userSettingsNavWhatsNew => 'Nieuw';

  @override
  String get userSettingsJoinFluxerLabs => 'Word lid van Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Feedback geven';

  @override
  String get userSettingsNavAppLicenses => 'App-licenties';

  @override
  String get userSettingsAppLicensesDescription =>
      'Open-source software dat door deze app wordt gebruikt. Deze app is gebouwd met Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Kon de app-licenties niet laden.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenties',
      one: '1 licentie',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Uitloggen';

  @override
  String get userSettingsLogOutConfirmTitle => 'Uitloggen?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Je kunt op elk moment weer inloggen.';

  @override
  String get quickSwitcherTabSearch => 'Zoeken';

  @override
  String get quickSwitcherTabFriends => 'Vrienden';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Zoek naar kanalen, mensen of communities';

  @override
  String get quickSwitcherSearchFriends => 'Vrienden zoeken';

  @override
  String get quickSwitcherNoMatchesFound => 'Geen resultaten gevonden';

  @override
  String get quickSwitcherEmptyHint =>
      'Probeer een andere naam of gebruik de voorvoegsels @ / # / ! / * om resultaten te filteren.';

  @override
  String get quickSwitcherTitle => 'Quick switcher';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Start searches with $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix to narrow down results.';
  }

  @override
  String get discoverySidebarApps => 'Apps';

  @override
  String get discoverySidebarThemes => 'Themes';

  @override
  String get discoverySidebarComingSoon => 'Coming soon';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, coming soon';
  }

  @override
  String get quickSwitcherSectionPeople => 'Mensen';

  @override
  String get quickSwitcherSectionTextChannels => 'Tekstkanalen';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Spraakkanalen';

  @override
  String get quickSwitcherSectionCommunities => 'Communities';

  @override
  String get quickSwitcherHomeLabel => 'Start';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Directe berichten';

  @override
  String get quickSwitcherUserSettingsLabel => 'Gebruikersinstellingen';

  @override
  String get quickSwitcherNotificationsLabel => 'Meldingen';

  @override
  String get quickSwitcherBookmarksLabel => 'Opgeslagen berichten';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip =>
      'Verwijderen uit opgeslagen berichten';

  @override
  String get savedMessagesAddedToast => 'Toegevoegd aan opgeslagen berichten';

  @override
  String get savedMessagesRemovedToast => 'Verwijderd uit opgeslagen berichten';

  @override
  String get quickSwitcherMentionsLabel => 'Vermeldingen';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Nog geen vrienden';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Voeg een vriend toe om te beginnen.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Geen vrienden gevonden die overeenkomen met de zoekopdracht';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Probeer een andere naam.';

  @override
  String get uiClose => 'Sluiten';

  @override
  String get chatJumpToBottom => 'Spring naar onderen';

  @override
  String get chatUnreadDividerNew => 'Nieuw';

  @override
  String get uiConfirm => 'Bevestigen';

  @override
  String get uiUnderstood => 'Begrepen';

  @override
  String get uiLoading => 'Laden';

  @override
  String get uiSearch => 'Zoeken';

  @override
  String get uiStartCall => 'Oproep starten';

  @override
  String get uiStartVideoCall => 'Start videogesprek';

  @override
  String get uiPlay => 'Afspelen';

  @override
  String get uiPause => 'Pauzeren';

  @override
  String get uiDownload => 'Downloaden';

  @override
  String get uiMoreActions => 'Meer opties';

  @override
  String get uiUnsavedChanges => 'Niet-opgeslagen wijzigingen';

  @override
  String get uiReset => 'Opnieuw instellen';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Kleurenkiezer openen';

  @override
  String get uiSelectPlaceholder => 'Selecteren';

  @override
  String get uiSearchPlaceholder => 'Zoeken';

  @override
  String get uiNoOptionsFound => 'Geen opties gevonden';

  @override
  String get uiDismissNotification => 'Melding sluiten';

  @override
  String get uiColorPickerTitle => 'Kleurkiezer';

  @override
  String get mentionConfirmTitle => 'Iedereen vermelden?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Dit zal $count leden op de hoogte stellen. Doorgaan?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Dit zal $count online leden op de hoogte stellen. Doorgaan?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Dit zal $count leden met de rol $roleName op de hoogte stellen. Doorgaan?';
  }

  @override
  String get mentionConfirmButton => 'Vermelden';

  @override
  String get composerEmojiUnavailable =>
      'Je kunt die emoji hier niet gebruiken.';

  @override
  String get instanceUrlLabel => 'URL van instantie';

  @override
  String get instanceUrlPlaceholder =>
      'Voer instantie-URL in (bijv. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Gebruik fluxer.com voor de officiële instantie, of de exacte URL van een zelf-gehoste instantie.';

  @override
  String get resetToDefaultInstance => 'Terugzetten naar Fluxer';

  @override
  String get instanceConnect => 'Verbinden';

  @override
  String get instanceConnecting => 'Verbinden…';

  @override
  String get instanceConnectFailed => 'Kon geen verbinding maken met instantie';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Kon geen verbinding maken met $domain. Probeer het opnieuw.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Kon de configuratie van deze instantie niet lezen. Controleer het adres en probeer het opnieuw.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Deze instantie is te oud voor deze app. Vraag de beheerder van $domain om Fluxer bij te werken.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain draait een nieuwere versie van Fluxer dan deze app. Werk de app bij en probeer het opnieuw.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain gebruikt geen beveiligde verbinding (https). Fluxer maakt alleen via http verbinding met instanties op je lokale netwerk.';
  }

  @override
  String get instanceCompatibilityTitle => 'Kan deze instantie niet gebruiken';

  @override
  String get instanceCompatibilityRetry => 'Opnieuw proberen';

  @override
  String get instanceCompatibilityUpdateApp => 'App bijwerken';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Bekijk de statuspagina voor updates.';

  @override
  String get instanceCompatibilityStatusPageLink => 'statuspagina';

  @override
  String get recentInstances => 'Recente instanties';

  @override
  String removeRecentInstance(String domain) {
    return 'Verwijder $domain uit recente instanties';
  }

  @override
  String get instanceSheetTitle => 'Verbinden met instantie';

  @override
  String get changeInstance => 'Wijzigen';

  @override
  String get instanceConnectionRequired =>
      'Verbind met het exemplaar om u aan te melden';

  @override
  String get guildNavbarDirectMessages => 'Directe berichten';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Ontdek communities';

  @override
  String get discoveryExplore => 'Ontdekken';

  @override
  String get discoveryExplorePublicCommunities => 'Ontdek openbare communities';

  @override
  String get discoveryListingSubheading =>
      'Wil je je community hier vermelden? Vraag dit aan als je voldoet aan de vereisten in de instellingen van je community > Ontdekken.';

  @override
  String get discoverySearchCommunities => 'Communities zoeken';

  @override
  String get discoveryFilterByLanguage => 'Filteren op taal';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Alle talen';

  @override
  String get discoveryAllCategories => 'Alles';

  @override
  String get discoveryCategoryGaming => 'Gaming';

  @override
  String get discoveryCategoryMusic => 'Muziek';

  @override
  String get discoveryCategoryEntertainment => 'Amusement';

  @override
  String get discoveryCategoryEducation => 'Onderwijs';

  @override
  String get discoveryCategoryScienceAndTechnology =>
      'Wetenschap en technologie';

  @override
  String get discoveryCategoryContentCreator => 'Contentmaker';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime en manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Films en tv';

  @override
  String get discoveryCategoryOther => 'Overig';

  @override
  String get discoveryNoCommunitiesMatch => 'Geen communities gevonden.';

  @override
  String get discoveryJoinCommunity => 'Word lid van community';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Lid';

  @override
  String discoveryOnlineCount(String count) {
    return '$count online';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString leden',
      one: '1 lid',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Geen beschrijving.';

  @override
  String get discoveryCommunities => 'Communities';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Kon geen lid worden van deze community';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Er is iets misgegaan. Probeer het over een ogenblik opnieuw.';

  @override
  String get discoveryJoinErrorFullTitle => 'Deze community is vol';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Deze community heeft de ledengrens bereikt, dus je kunt nu niet deelnemen.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Je hebt de communitylimiet bereikt';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Je bent lid van het maximale aantal communities. Verlaat er een en probeer het opnieuw.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Je kunt niet deelnemen aan deze community';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Je bent verbannen uit deze community.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Deze community is niet meer beschikbaar';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'De community staat mogelijk niet meer in Ontdekken of accepteert geen nieuwe leden meer. Vernieuw de pagina en je ziet deze niet meer.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Je gaat te snel';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Wacht even en probeer het opnieuw.';

  @override
  String get guildNavbarAddCommunity => 'Community toevoegen';

  @override
  String get guildNavbarHelp => 'Hulp';

  @override
  String get scrollIndicatorNew => 'Nieuw';

  @override
  String get scrollIndicatorNewMessages => 'Nieuwe berichten';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Map $folderName inklappen';
  }

  @override
  String get guildNavbarGuildSelected => 'geselecteerd';

  @override
  String get guildNavbarGuildUnread => 'ongelezen';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vermeldingen',
      one: '1 vermelding',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'gedempt';

  @override
  String get authShowPassword => 'Wachtwoord tonen';

  @override
  String get authHidePassword => 'Wachtwoord verbergen';

  @override
  String get authCheckStillWorking => 'Nog bezig…';

  @override
  String get authVerificationFailed =>
      'Verificatie mislukt. Probeer het opnieuw.';

  @override
  String get chatLoadingMessages => 'Berichten laden';

  @override
  String get friendsMessageFriend => 'Bericht';

  @override
  String get friendsFriendActions => 'Acties voor vrienden';

  @override
  String get friendsAcceptRequest => 'Vriendschapsverzoek accepteren';

  @override
  String get friendsDeclineRequest => 'Vriendschapsverzoek weigeren';

  @override
  String get friendsCancelRequest => 'Vriendschapsverzoek annuleren';

  @override
  String get friendsOpenInbox => 'Inbox';

  @override
  String get friendsPageTitle => 'Mijn vrienden';

  @override
  String get friendsActiveNowTitle => 'Nu actief';

  @override
  String get friendsActiveNowEmptyTitle => 'Het is nu stil...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Als vrienden actief zijn in spraakkanalen, verschijnt hun activiteit hier.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Alles';

  @override
  String get friendsTabPending => 'In behandeling';

  @override
  String get friendsTabBlocked => 'Geblokkeerd';

  @override
  String get friendsSearchOnline => 'Online vrienden zoeken';

  @override
  String get friendsSearchAll => 'Vrienden zoeken';

  @override
  String get friendsSearchPending => 'Openstaande verzoeken zoeken';

  @override
  String get friendsSearchBlocked => 'Geblokkeerde gebruikers zoeken';

  @override
  String get friendsEmptySearchTitle =>
      'Geen vrienden gevonden die overeenkomen met de zoekopdracht';

  @override
  String get friendsEmptySearchBody =>
      'Probeer een andere naam of controleer je spelling.';

  @override
  String get friendsEmptyOnlineTitle => 'Geen vrienden online';

  @override
  String get friendsEmptyOnlineBody =>
      'Als ze online komen, verschijnen ze hier.';

  @override
  String get friendsEmptyAllTitle => 'Nog geen vrienden';

  @override
  String get friendsEmptyAllBody =>
      'Waar we naartoe gaan, hebben we meer vrienden nodig.';

  @override
  String get friendsEmptyPendingTitle => 'Geen openstaande verzoeken';

  @override
  String get friendsEmptyPendingBody =>
      'Openstaande vriendschapsverzoeken verschijnen hier.';

  @override
  String get friendsEmptyBlockedBody => 'Je hebt niemand geblokkeerd.';

  @override
  String get friendsOutgoingStatus => 'Uitgaand vriendschapsverzoek';

  @override
  String get friendsBlockedStatus => 'Geblokkeerd';

  @override
  String get profileRemoveFriend => 'Vriend verwijderen';

  @override
  String get profileUnblockUser => 'Deblokkeer gebruiker';

  @override
  String get profileAcceptFriendRequest => 'Vriendschapsverzoek accepteren';

  @override
  String get profileCancelFriendRequest => 'Vriendschapsverzoek annuleren';

  @override
  String get profileSendFriendRequest => 'Vriend toevoegen';

  @override
  String get accountOverflowMenu => 'Accountopties';

  @override
  String get navHome => 'Start';

  @override
  String get navNotifications => 'Meldingen';

  @override
  String get navYou => 'Jij';

  @override
  String get guildFolderSettingsTitle => 'Mapinstellingen';

  @override
  String get guildFolderNameLabel => 'Mapnaam';

  @override
  String get guildFolderColorLabel => 'Mapkleur';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Pictogram tonen wanneer ingeklapt';

  @override
  String get guildFolderIconLabel => 'Mappictogram';

  @override
  String get guildFolderDelete => 'Map verwijderen';

  @override
  String get guildFolderIconFolder => 'Map';

  @override
  String get guildFolderIconStar => 'Ster';

  @override
  String get guildFolderIconHeart => 'Hart';

  @override
  String get guildFolderIconBookmark => 'Bladwijzer';

  @override
  String get guildFolderIconGameController => 'Gamecontroller';

  @override
  String get guildFolderIconShield => 'Afscherming';

  @override
  String get guildFolderIconMusicNote => 'Muzieknoot';

  @override
  String get guildFolderMarkAsRead => 'Map als gelezen markeren';

  @override
  String get guildBulkMuteCommunities => 'Communities dempen';

  @override
  String get guildBulkUnmuteCommunities => 'Dempen van communities opheffen';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Meldingsinstellingen community';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Privacyinstellingen community';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Sta @everyone en @here toe';

  @override
  String get guildBulkAllowRoleMentions => 'Rolvermeldingen toestaan';

  @override
  String get guildBulkEnableMobilePush => 'Mobiele pushmeldingen inschakelen';

  @override
  String get guildBulkDisableMobilePush => 'Mobiele pushmeldingen uitschakelen';

  @override
  String get guildBulkAllowDirectMessages => 'Directe berichten toestaan';

  @override
  String get guildBulkBlockDirectMessages => 'Blokkeer directe berichten';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Directe berichten van bots toestaan';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Directe berichten van bots blokkeren';

  @override
  String get guildNavbarGroupDm => 'Groeps-DM';

  @override
  String get guildNavbarCreateChannel => 'Kanaal aanmaken';

  @override
  String get guildNavbarChannelType => 'Kanaaltype';

  @override
  String get guildNavbarTextChannel => 'Tekstkanaal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Berichten, afbeeldingen, GIF\'s en emoji\'s verzenden';

  @override
  String get guildNavbarVoiceChannel => 'Spraakkanaal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Kom samen tot rust met spraak, video en scherm delen';

  @override
  String get guildNavbarLinkChannel => 'Kanaal koppelen';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Snelle toegang tot een externe website of bron';

  @override
  String get guildNavbarNameLabel => 'Naam';

  @override
  String get guildNavbarNewChannelHint => 'nieuw-kanaal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://voorbeeld.nl';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanaaltype selecteren';

  @override
  String get guildNavbarPrivateChannel => 'Privékanaal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Alleen geselecteerde leden en rollen kunnen dit kanaal zien.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Leden of rollen toevoegen';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Leden of rollen zoeken';

  @override
  String get guildNavbarCreateCategory => 'Categorie aanmaken';

  @override
  String get guildNavbarNewCategoryHint => 'Nieuwe categorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Nodig vrienden uit voor $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Ontvangers gaan naar #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Vrienden zoeken';

  @override
  String get guildNavbarNoFriendsYet => 'Nog geen vrienden';

  @override
  String get guildNavbarNoResults => 'Geen resultaten';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Of stuur een uitnodigingslink naar een vriend:';

  @override
  String get guildNavbarInviteLink => 'Uitnodigingslink';

  @override
  String get guildNavbarCopy => 'Kopiëren';

  @override
  String get guildNavbarCopied => 'Gekopieerd!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Je uitnodigingslink verloopt over 7 dagen.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Deze uitnodigingslink verloopt nooit.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Uw uitnodigingslink verloopt over $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Uitnodigingslink bewerken';

  @override
  String get guildNavbarInviteLinkSettings => 'Instellingen uitnodigingslink';

  @override
  String get guildNavbarExpireAfter => 'Verloopt na';

  @override
  String get guildNavbarMaxUses => 'Maximaal aantal keer te gebruiken';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Tijdelijk lidmaatschap verlenen';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Leden worden verwijderd wanneer ze offline gaan, tenzij er een rol is toegewezen';

  @override
  String get guildNavbarCreateNewLink => 'Nieuwe link aanmaken';

  @override
  String get guildNavbarSent => 'Verzonden';

  @override
  String get guildNavbarInvite => 'Uitnodigen';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Community verlaten';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Weet je zeker dat je deze community wilt verlaten? Je kunt dan geen berichten meer zien.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Community verlaten';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Je berichten in deze community verwijderen?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Verwijder permanent alle berichten die je hier hebt verzonden, in elk kanaal. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Mijn berichten verwijderen';

  @override
  String get guildNavbarDeletedYourMessages => 'Je berichten zijn verwijderd';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Je berichten konden niet worden verwijderd';

  @override
  String get guildNavbarRemoveOverride => 'Aangepaste instelling verwijderen';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Gedempt tot $formattedDate';
  }

  @override
  String get channelMutedHint => 'Gedempt';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Alleen toegankelijk voor $productName medewerkers';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Uitnodigingen zijn momenteel gepauzeerd in deze community';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Uitnodigingen zijn gepauzeerd na een vermoedelijke raid';

  @override
  String get guildNavbarDurationNever => 'nooit';

  @override
  String get guildNavbarDuration30Minutes => '30 minuten';

  @override
  String get guildNavbarDuration1Hour => '1 uur';

  @override
  String get guildNavbarDuration6Hours => '6 uur';

  @override
  String get guildNavbarDuration12Hours => '12 uur';

  @override
  String get guildNavbarDuration1Day => '1 dag';

  @override
  String get guildNavbarDuration7Days => '7 dagen';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count seconden';
  }

  @override
  String get guildNavbarNever => 'Nooit';

  @override
  String get guildNavbarNoLimit => 'Geen limiet';

  @override
  String get guildNavbarOneUse => '1 keer';

  @override
  String guildNavbarUses(int count) {
    return '$count keer';
  }

  @override
  String get guildMenuMarkAsRead => 'Markeren als gelezen';

  @override
  String get guildMenuInviteMembers => 'Leden uitnodigen';

  @override
  String get guildMenuCommunitySettings => 'Community-instellingen';

  @override
  String get guildMenuEditCommunityProfile => 'Communityprofiel bewerken';

  @override
  String get guildMenuUnmuteCommunity => 'Dempen van community opheffen';

  @override
  String get guildMenuMuteCommunity => 'Community dempen';

  @override
  String get guildMenuHideMutedChannels => 'Gedempte kanalen verbergen';

  @override
  String get guildMenuDebugCommunity => 'Community debuggen';

  @override
  String get guildMenuCopyCommunityId => 'Community-ID kopiëren';

  @override
  String get guildMenuReportCommunity => 'Community melden';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Tot $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Algemeen';

  @override
  String get guildMenuSettingsRoles => 'Rollen en permissies';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stickers';

  @override
  String get guildMenuSettingsSafetyModeration => 'Veiligheid en moderatie';

  @override
  String get guildMenuSettingsActivityLog => 'Activiteitenlogboek';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Ontdekken';

  @override
  String get guildMenuSettingsMembers => 'Leden';

  @override
  String get guildMenuSettingsInviteLinks => 'Uitnodigingen';

  @override
  String get guildMenuSettingsBans => 'Verbanningen';

  @override
  String get guildMenuSettingsChannels => 'Kanalen';

  @override
  String get guildSettingsNoPermission =>
      'Je hebt geen toestemming om dit instellingentabblad te bekijken.';

  @override
  String get guildSettingsOverviewIconTitle => 'Pictogram';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Naam';

  @override
  String get guildSettingsOverviewNameHint => 'Mijn geweldige community';

  @override
  String get guildSettingsCreateRole => 'Rol aanmaken';

  @override
  String get guildSettingsRolesListTitle => 'Rollen';

  @override
  String get guildSettingsRolesNewRole => 'Nieuwe rol';

  @override
  String get guildSettingsRolesDeleteRole => 'Rol verwijderen';

  @override
  String get guildSettingsRolesBackToRoles => 'Terug naar rollen';

  @override
  String get guildSettingsBackToSettings => 'Terug naar instellingen';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Bewerken \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rolinstellingen en -machtigingen configureren';

  @override
  String get guildSettingsRolesDisplaySection => 'Weergave';

  @override
  String get guildSettingsRolesRoleName => 'Rolnaam';

  @override
  String get guildSettingsRolesRoleColor => 'Rolkleur';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Typ een kleur (hex, rgb(), hsl() of naam) of gebruik de kiezer.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Deze rol afzonderlijk weergeven';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Toont leden met deze rol in een eigen sectie in de ledenlijst.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Vermeldingen voor deze rol toestaan';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Leden met de \"$permission\"-permissie kunnen rollen altijd vermelden, ongeacht deze instelling.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rolpictogram';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Upload een afbeelding of kies een emoji. Naast de naam van leden staat het pictogram van hun hoogste rol met een pictogram.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Minimaal $minimumSize, maximaal $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Rolpictogram uploaden';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Huidig rolpictogram, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Huidig rolpictogram, geüploade afbeelding';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji kiezen';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Afbeelding uploaden';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Pictogram verwijderen';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Geanimeerde pictogrammen worden niet ondersteund. Gebruik een statische afbeelding.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Dit bestandstype wordt niet ondersteund. Ondersteunde typen zijn $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Deze afbeelding kon niet worden geladen. Probeer een andere.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Zo worden berichten weergegeven';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rolpictogram, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rolpictogram bijsnijden';

  @override
  String get roleIconCropSave => 'Pictogram opslaan';

  @override
  String get roleIconCropSkip => 'Bijsnijden overslaan';

  @override
  String get roleIconCropFailed =>
      'Bijsnijden van pictogram mislukt. Probeer het opnieuw.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Sleep om het rolpictogram te verplaatsen en gebruik het scrollwiel of een knijpbeweging om te zoomen. De aanbevolen minimale grootte is $minimumWidth×$minimumHeight pixels.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Gebruik deze knop om snel alle machtigingen te wissen.';

  @override
  String get guildSettingsRolesClearPermissions => 'Machtigingen wissen';

  @override
  String get guildSettingsRolesPermissionsSection => 'Machtigingen';

  @override
  String get guildSettingsRolesSearchPermissions => 'Machtigingen zoeken';

  @override
  String get guildSettingsRolesDenseLayout => 'Compacte weergave';

  @override
  String get guildSettingsRolesComfyLayout => 'Comfortabele lay-out';

  @override
  String get guildSettingsRolesSingleColumn => 'Enkele kolom';

  @override
  String get guildSettingsRolesTwoColumns => 'Twee kolommen';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Geen machtigingen gevonden';

  @override
  String get guildSettingsRolesHoistOrder =>
      'Volgorde van apart weergegeven rollen';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Terugzetten naar standaard';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Versleep rollen om de volgorde aan te passen waarin ze in de ledenlijst verschijnen.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Geen afzonderlijk weergegeven rollen. Schakel \"Deze rol afzonderlijk weergeven\" in bij een rol om deze hier te zien.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Je hebt de \"$permission\"-permissie nodig om deze permissies te bewerken';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Je kunt geen rol bewerken die gelijk is aan of hoger is dan je hoogste rol';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Je kunt geen machtiging toekennen die je zelf niet hebt';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Je kunt deze toestemming niet verwijderen omdat je deze dan ook voor jezelf verwijdert';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Rollen succesvol bijgewerkt';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rol succesvol aangemaakt';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rol succesvol verwijderd';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Volgorde van apart weergegeven rollen teruggezet naar standaard';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rolnaam is vereist';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Geef de rol een naam voordat je opslaat.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Rol kon niet worden aangemaakt';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Rollen konden niet worden bijgewerkt';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Rol kon niet worden verwijderd';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" kon niet worden verwijderd. Probeer het opnieuw.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Volgorde van apart weergegeven rollen kon niet worden hersteld';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Weet je zeker dat je de rol $name wilt verwijderen? Leden met deze rol zullen deze niet langer hebben.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Hele community';

  @override
  String get permissionCategoryMessagesMedia => 'Berichten en media';

  @override
  String get permissionCategoryModeration => 'Moderatie';

  @override
  String get permissionCategoryChannelAccess => 'Kanaaltoegang';

  @override
  String get permissionCategoryChannelManagement => 'Kanaalbeheer';

  @override
  String get permissionCategoryAudioVideo => 'Audio en video';

  @override
  String get permissionAdministrator => 'Beheerder';

  @override
  String get permissionAdministratorDescription =>
      'Verleent alle rechten en omzeilt kanaalbeperkingen. Zeer gevoelig.';

  @override
  String get permissionViewActivityLog => 'Activiteitenlogboek bekijken';

  @override
  String get permissionViewActivityLogDescription =>
      'Lees het activiteitenlogboek van de community met wijzigingen en moderatieacties.';

  @override
  String get permissionManageCommunity => 'Community beheren';

  @override
  String get permissionManageCommunityDescription =>
      'Bewerk algemene instellingen zoals naam, beschrijving en pictogram.';

  @override
  String get permissionManageRoles => 'Rollen beheren';

  @override
  String get permissionManageRolesDescription =>
      'Rollen onder je hoogste rol maken, bewerken of verwijderen. Hiermee kun je ook aangepaste toegangsrechten voor kanalen bewerken.';

  @override
  String get permissionManageChannels => 'Kanalen beheren';

  @override
  String get permissionManageChannel => 'Kanaal beheren';

  @override
  String get permissionManageChannelDescription =>
      'Wijzig de naam en instellingen van dit kanaal.';

  @override
  String get permissionManagePermissions => 'Machtigingen beheren';

  @override
  String get permissionManagePermissionsDescription =>
      'Aangepaste toegangsrechten voor rollen en leden in dit kanaal bewerken.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Webhooks voor dit kanaal maken, bewerken of verwijderen.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Bekijk de ledenlijst van dit kanaal.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Beheer uitnodigingslinks voor dit kanaal.';

  @override
  String get permissionOverwriteDeny => 'Weigeren';

  @override
  String get permissionOverwriteInherit => 'Neutraal (overnemen)';

  @override
  String get permissionOverwriteAllow => 'Toestaan';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Gebruik deze knoppen om snel alle machtigingen in te stellen.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanalen en categorieën maken, bewerken of verwijderen.';

  @override
  String get permissionKickMembers => 'Leden uit community verwijderen';

  @override
  String get permissionBanMembers => 'Leden verbannen';

  @override
  String get permissionCreateInviteLinks => 'Uitnodigingslinks aanmaken';

  @override
  String get permissionChangeOwnNickname => 'Eigen bijnaam wijzigen';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Je eigen bijnaam bijwerken.';

  @override
  String get permissionManageNicknames => 'Bijnamen beheren';

  @override
  String get permissionManageNicknamesDescription =>
      'Bijnamen van andere leden wijzigen.';

  @override
  String get permissionCreateEmojiStickers => 'Emoji en stickers maken';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Nieuwe emoji en stickers uploaden en je eigen creaties beheren.';

  @override
  String get permissionManageEmojiStickers => 'Emoji en stickers beheren';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Emoji en stickers bewerken of verwijderen die door andere leden zijn gemaakt.';

  @override
  String get permissionManageWebhooks => 'Webhooks beheren';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhooks maken, bewerken of verwijderen.';

  @override
  String get permissionSendMessages => 'Berichten verzenden';

  @override
  String get permissionSendTtsMessages => 'TTS-berichten verzenden';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Stuur tekst-naar-spraakberichten.';

  @override
  String get permissionManageMessages => 'Berichten beheren';

  @override
  String get permissionManageMessagesDescription =>
      'Berichten van andere leden verwijderen. Vastzetten wordt afzonderlijk beheerd.';

  @override
  String get permissionPinMessages => 'Berichten vastzetten';

  @override
  String get permissionEmbedLinks => 'Links insluiten';

  @override
  String get permissionAttachFiles => 'Bestanden bijvoegen';

  @override
  String get permissionMentionEveryone => '@everyone/@here en @rol gebruiken';

  @override
  String get permissionMentionEveryoneDescription =>
      'Vermeld iedereen of een rol (zelfs als de rol niet is ingesteld als vermeldbaar).';

  @override
  String get permissionUseExternalEmoji => 'Externe emoji gebruiken';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Emoji gebruiken van andere communities.';

  @override
  String get permissionUseExternalStickers => 'Externe stickers gebruiken';

  @override
  String get permissionAddReactions => 'Reacties toevoegen';

  @override
  String get permissionAddReactionsDescription =>
      'Nieuwe reacties toevoegen aan berichten.';

  @override
  String get permissionBypassSlowmode => 'Slowmodus omzeilen';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Negeer de limieten voor hoe snel je berichten in een kanaal kunt versturen.';

  @override
  String get permissionTimeOutMembers => 'Leden een time-out geven';

  @override
  String get permissionTimeOutMembersDescription =>
      'Voorkom gedurende een bepaalde tijd dat leden berichten versturen, reageren en deelnemen aan spraakkanalen.';

  @override
  String get permissionViewChannel => 'Kanaal bekijken';

  @override
  String get permissionViewChannelMembers => 'Kanaalleden bekijken';

  @override
  String get permissionViewChannelMembersDescription =>
      'Bekijk de ledenlijst voor kanalen in deze community.';

  @override
  String get permissionConnect => 'Verbinden';

  @override
  String get permissionSpeak => 'Spreken';

  @override
  String get permissionStreamVideo => 'Video streamen';

  @override
  String get permissionUseVoiceActivity => 'Spraakactiviteit gebruiken';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Zonder deze machtiging is push-to-talk vereist.';

  @override
  String get permissionPrioritySpeaker => 'Prioriteitsspreker';

  @override
  String get permissionMuteMembers => 'Leden dempen';

  @override
  String get permissionDeafenMembers => 'Geluid voor leden uitschakelen';

  @override
  String get permissionMoveMembers => 'Leden verplaatsen';

  @override
  String get permissionMoveMembersDescription =>
      'Sleep leden tussen kanalen waartoe ze toegang hebben.';

  @override
  String get permissionSetVoiceRegion => 'Spraakregio instellen';

  @override
  String get permissionManageThreads => 'Threads beheren';

  @override
  String get permissionManageThreadsDescription =>
      'Threads hernoemen, archiveren, vergrendelen en verwijderen, hun slowmodus instellen en privéthreads bekijken.';

  @override
  String get permissionCreatePublicThreads => 'Openbare threads maken';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Threads starten die iedereen kan zien die het kanaal kan bekijken.';

  @override
  String get permissionCreatePrivateThreads => 'Privéthreads maken';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Threads starten die alleen op uitnodiging toegankelijk zijn.';

  @override
  String get permissionSendMessagesInThreads =>
      'Berichten verzenden in threads';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Berichten versturen in threads en forumposts.';

  @override
  String get permissionCreatePosts => 'Create posts';

  @override
  String get permissionCreatePostsDescription =>
      'Allows members to create posts in this channel.';

  @override
  String get permissionSendMessagesInPosts => 'Send messages in posts';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Allows members to send messages in posts.';

  @override
  String get permissionManagePosts => 'Manage posts';

  @override
  String get permissionManagePostsDescription =>
      'Allows members to rename, close, lock, pin and delete posts, and to edit their tags.';

  @override
  String get threadErrorArchived => 'Deze thread is gearchiveerd.';

  @override
  String get threadErrorLocked =>
      'Deze thread is vergrendeld. Alleen moderators kunnen erin posten of hem heropenen.';

  @override
  String get threadErrorAlreadyCreated =>
      'Er bestaat al een thread voor dit bericht.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Deze community heeft het maximum aantal actieve threads bereikt.';

  @override
  String get threadErrorMaxMembers =>
      'Deze thread heeft het maximum aantal leden bereikt.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Er kan maar één post worden vastgezet in dit forum.';

  @override
  String get threadErrorMaxForumTags =>
      'Een forum kan maximaal 20 tags hebben.';

  @override
  String get threadErrorTagNamesUnique => 'Tagnamen moeten uniek zijn.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Voeg een tag toe die iedereen kan gebruiken voordat je tags verplicht maakt.';

  @override
  String get threadErrorTagRequired => 'Kies minstens één tag voor deze post.';

  @override
  String get threadErrorUnknownTag =>
      'Een van de geselecteerde tags bestaat niet meer.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Deze meldingsinstellingen zijn niet geldig voor een thread.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Posts worden nog geïndexeerd. Probeer het zo meteen opnieuw.';

  @override
  String get threadErrorInvalidChannelType =>
      'Deze actie is niet beschikbaar in dit kanaal.';

  @override
  String get threadCreate => 'Thread maken';

  @override
  String get threadName => 'Naam van thread';

  @override
  String get threadNameRequired => 'Geef de thread een naam.';

  @override
  String get threadNewThreadPlaceholder => 'Nieuwe thread';

  @override
  String get threadPrivate => 'Privéthread';

  @override
  String get threadPrivateDescription =>
      'Alleen mensen die je uitnodigt en moderators kunnen deze thread zien.';

  @override
  String get threadStarterMessage => 'Bericht';

  @override
  String get threadStarterMessagePlaceholder =>
      'Voer een bericht in om het gesprek te starten!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Je kunt over $seconds seconden een nieuwe thread starten.',
      one: 'Je kunt over 1 seconde een nieuwe thread starten.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Kon de thread niet starten: $detail';
  }

  @override
  String get threadBrowserTitle => 'Threads';

  @override
  String get threadBrowserActive => 'Actief';

  @override
  String get threadBrowserArchived => 'Gesloten';

  @override
  String get threadBrowserJoined => 'Lid geworden';

  @override
  String get threadBrowserOtherActive => 'Andere actieve threads';

  @override
  String get threadBrowserPublic => 'Openbare threads';

  @override
  String get threadBrowserPrivate => 'Privéthreads';

  @override
  String get threadBrowserEmpty =>
      'Er zijn geen threads. Blijf gefocust op een gesprek met een thread, een tijdelijk tekstkanaal.';

  @override
  String get threadBrowserArchivedEmpty => 'Er zijn geen gesloten threads.';

  @override
  String get threadBrowserLoadMore => 'Meer laden';

  @override
  String get threadBrowserSearch => 'Threads zoeken';

  @override
  String get threadBrowserSearchEmpty => 'Geen threads gevonden';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Probeer een andere naam of controleer het andere tabblad.';

  @override
  String get threadBrowserSearchFailed =>
      'Kon de threads niet doorzoeken. Probeer het later opnieuw.';

  @override
  String get threadBrowserSearchIndexing =>
      'Zoeken wordt klaargemaakt voor deze community. Probeer het zo meteen opnieuw...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten',
      one: '1 bericht',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Sommige vermelde rollen zijn niet aan deze thread toegevoegd.';

  @override
  String get threadMembers => 'Leden van thread';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '1 lid',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Nog niemand is lid geworden van deze thread.';

  @override
  String threadRemoveMember(String name) {
    return '$name uit thread verwijderen';
  }

  @override
  String get threadJoin => 'Lid worden van thread';

  @override
  String get threadLeave => 'Thread verlaten';

  @override
  String get threadJoinNotice =>
      'Word lid van deze thread om deze in je kanaallijst te volgen en meldingen te ontvangen.';

  @override
  String get threadArchivedNotice =>
      'Deze thread is gesloten. Als je een bericht stuurt, wordt deze weer geopend.';

  @override
  String get threadLockedNotice =>
      'Deze thread is vergrendeld. Alleen moderators kunnen berichten sturen.';

  @override
  String get threadArchive => 'Thread sluiten';

  @override
  String get threadUnarchive => 'Thread weer openen';

  @override
  String get threadLock => 'Thread vergrendelen';

  @override
  String get threadUnlock => 'Thread ontgrendelen';

  @override
  String get threadDelete => 'Thread verwijderen';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Weet je zeker dat je $threadName wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get threadDeleted => 'Thread verwijderd';

  @override
  String get threadMarkAsRead => 'Markeren als gelezen';

  @override
  String get threadMute => 'Thread dempen';

  @override
  String get threadUnmute => 'Dempen van thread opheffen';

  @override
  String get threadMuted => 'Thread gedempt';

  @override
  String get threadUnmuted => 'Dempen van thread opgeheven';

  @override
  String get threadNotificationSettings => 'Meldingsinstellingen';

  @override
  String get threadNotificationParentDefault => 'Kanaalstandaard gebruiken';

  @override
  String get threadCopyLink => 'Link kopiëren';

  @override
  String get threadCopyId => 'Thread-ID kopiëren';

  @override
  String get threadMoreOptions => 'Meer opties';

  @override
  String get threadSettings => 'Threadinstellingen';

  @override
  String get threadSettingsSaved => 'Threadinstellingen opgeslagen';

  @override
  String get threadAutoArchive => 'Verbergen na inactiviteit';

  @override
  String get threadAutoArchiveDescription =>
      'De thread wordt niet meer in de kanaallijst getoond na deze periode van inactiviteit.';

  @override
  String get threadDefaultAutoArchive => 'Standaard verbergen na inactiviteit';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nieuwe threads worden niet meer in de kanaallijst getoond na deze periode van inactiviteit.';

  @override
  String get threadDefaultSlowmode => 'Standaard slowmodus voor threads';

  @override
  String get threadAutoArchiveOneHour => '1 uur';

  @override
  String get threadAutoArchiveOneDay => '24 uur';

  @override
  String get threadAutoArchiveThreeDays => '3 dagen';

  @override
  String get threadAutoArchiveOneWeek => '1 week';

  @override
  String get threadInvitable => 'Iedereen toestaan om uit te nodigen';

  @override
  String get threadInvitableDescription =>
      'Leden van deze privéthread kunnen andere mensen toevoegen.';

  @override
  String threadStartedBy(String name) {
    return 'Gestart door $name';
  }

  @override
  String get threadStarterDeleted => 'Origineel bericht is verwijderd.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username heeft een thread gestart: $threadLink. Bekijk $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'alle threads';

  @override
  String get systemThreadCreatedThreadFallback => 'een thread';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username heeft een thread gestart.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Nog geen aangepaste emoji.';

  @override
  String get guildSettingsStickersEmpty => 'Nog geen aangepaste stickers.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Ledenverificatie';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Kies waaraan leden moeten voldoen voordat ze berichten kunnen plaatsen of communityleden een DM kunnen sturen.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Leden met rollen kunnen deze controles omzeilen. Voor openbare ruimtes raden we aan verificatie in te schakelen.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Communities die in Ontdekken staan, hebben minimaal e-mailverificatie nodig. Je kunt \"Geen\" niet kiezen zolang je community in Ontdekken staat.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Inhoud voor volwassenen en inhoudswaarschuwingen';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Configureer de labeling van volwassen inhoud en optionele inhoudswaarschuwingen voor leden.';

  @override
  String get guildSettingsModerationMatureToggle => 'Inhoud voor volwassenen';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Markeer deze community als inhoud voor volwassenen.';

  @override
  String get guildSettingsVerificationNone => 'Geen';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Geen verificatie vereist.';

  @override
  String get guildSettingsVerificationLow => 'Laag';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Vereist een geverifieerd e-mailadres.';

  @override
  String get guildSettingsVerificationMedium => 'Gemiddeld';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Vereist een geverifieerd e-mailadres en een account dat minstens 5 minuten oud is.';

  @override
  String get guildSettingsVerificationHigh => 'Hoog';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Vereist alles van het niveau Gemiddeld, plus dat je minimaal 10 minuten lid bent van de community.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Houd moderatoracties bij in de hele community.';

  @override
  String get guildSettingsAuditLogEmpty => 'Nog geen logboeken';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderatieacties en communitywijzigingen verschijnen hier.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Alle gebruikers';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Alle acties';

  @override
  String get guildSettingsAuditLogNoReason => 'Geen reden opgegeven.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Onbekende gebruiker';

  @override
  String get guildSettingsAuditLogReason => 'Reden';

  @override
  String get guildSettingsAuditLogSomeone => 'iemand';

  @override
  String get guildSettingsAuditLogSomething => 'iets';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'onbekende entiteit';

  @override
  String get guildSettingsAuditLogNothing => 'niets';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Onbekend doel';

  @override
  String get auditLogActionGuildUpdate => 'Community bijgewerkt';

  @override
  String get auditLogActionChannelCreate => 'Kanaal aangemaakt';

  @override
  String get auditLogActionChannelUpdate => 'Kanaal bijgewerkt';

  @override
  String get auditLogActionChannelDelete => 'Kanaal verwijderd';

  @override
  String get auditLogActionThreadCreate => 'Thread aangemaakt';

  @override
  String get auditLogActionThreadUpdate => 'Thread bijgewerkt';

  @override
  String get auditLogActionThreadDelete => 'Thread verwijderd';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanaaloverheersing toegevoegd';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanaaloverheersing bijgewerkt';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanaaloverheersing verwijderd';

  @override
  String get auditLogActionMemberKick => 'Lid verwijderd';

  @override
  String get auditLogActionMemberPrune => 'Leden opgeschoond';

  @override
  String get auditLogActionMemberBanAdd => 'Lid verbannen';

  @override
  String get auditLogActionMemberBanRemove => 'Verbanning van lid opgeheven';

  @override
  String get auditLogActionMemberUpdate => 'Lid bijgewerkt';

  @override
  String get auditLogActionMemberRoleUpdate => 'Rollen van lid bijgewerkt';

  @override
  String get auditLogActionMemberMove => 'Lid verplaatst';

  @override
  String get auditLogActionMemberDisconnect => 'Verbinding van lid verbroken';

  @override
  String get auditLogActionBotAdd => 'Bot toegevoegd';

  @override
  String get auditLogActionRoleCreate => 'Rol aangemaakt';

  @override
  String get auditLogActionRoleUpdate => 'Rol bijgewerkt';

  @override
  String get auditLogActionRoleDelete => 'Rol verwijderd';

  @override
  String get auditLogActionInviteCreate => 'Uitnodiging aangemaakt';

  @override
  String get auditLogActionInviteUpdate => 'Uitnodiging bijgewerkt';

  @override
  String get auditLogActionInviteDelete => 'Uitnodiging verwijderd';

  @override
  String get auditLogActionWebhookCreate => 'Webhook aangemaakt';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook bijgewerkt';

  @override
  String get auditLogActionWebhookDelete => 'Webhook verwijderd';

  @override
  String get auditLogActionEmojiCreate => 'Emoji aangemaakt';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji bijgewerkt';

  @override
  String get auditLogActionEmojiDelete => 'Emoji verwijderd';

  @override
  String get auditLogActionStickerCreate => 'Sticker gemaakt';

  @override
  String get auditLogActionStickerUpdate => 'Sticker bijgewerkt';

  @override
  String get auditLogActionStickerDelete => 'Sticker verwijderd';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Bericht verwijderd';

  @override
  String get auditLogActionMessageBulkDelete => 'Berichten verwijderd';

  @override
  String get auditLogActionMessagePin => 'Bericht vastgezet';

  @override
  String get auditLogActionMessageUnpin => 'Bericht niet meer vastgezet';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor heeft de community-instellingen bijgewerkt.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor heeft het kanaal $target aangemaakt.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor heeft het kanaal $target bijgewerkt.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor heeft het kanaal $target verwijderd.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor heeft de thread $target gestart.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor heeft de thread $target bijgewerkt.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor heeft de thread $target verwijderd.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor heeft kanaaltoestemmingen toegevoegd voor $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft kanaaltoestemmingen toegevoegd voor $target in $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor heeft kanaaltoestemmingen bijgewerkt voor $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft kanaaltoestemmingen voor $target bijgewerkt in $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor heeft kanaaltoestemmingen voor $target verwijderd.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft kanaaltoestemmingen voor $target verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor heeft $target verwijderd.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor heeft $target verbannen.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor heeft $target gedeblokkeerd.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor heeft $target bijgewerkt.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor heeft rollen bijgewerkt voor $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor heeft inactieve leden verwijderd.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor heeft leden die $days dagen inactief waren, verwijderd.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor heeft $target naar een ander spraakkanaal verplaatst.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft $target naar $channel verplaatst.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor heeft $target verwijderd uit spraak.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor heeft de bot $target toegevoegd.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor heeft de rol $target aangemaakt.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor heeft de rol $target bijgewerkt.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor heeft de rol $target verwijderd.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor heeft de uitnodiging $target aangemaakt.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft de uitnodiging $target aangemaakt voor $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor heeft de uitnodiging $target bijgewerkt.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft de uitnodiging $target voor $channel bijgewerkt.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor heeft de uitnodiging $target verwijderd.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft de uitnodiging $target voor $channel verwijderd.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor heeft de webhook $target aangemaakt.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor heeft de webhook $target bijgewerkt.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor heeft de webhook $target verwijderd.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor heeft de emoji $target toegevoegd.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor heeft de emoji $target bijgewerkt.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor heeft de emoji $target verwijderd.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor heeft de sticker $target toegevoegd.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor heeft de sticker $target bijgewerkt.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor heeft de sticker $target verwijderd.';
  }

  @override
  String auditLogSummarySoundboardSoundCreate(String actor, String target) {
    return '$actor added the sound $target.';
  }

  @override
  String auditLogSummarySoundboardSoundUpdate(String actor, String target) {
    return '$actor updated the sound $target.';
  }

  @override
  String auditLogSummarySoundboardSoundDelete(String actor, String target) {
    return '$actor deleted the sound $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor heeft een bericht verwijderd.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor heeft een bericht verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor heeft meerdere berichten verwijderd.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor heeft $count berichten verwijderd.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor heeft meerdere berichten verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor heeft $count berichten verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor heeft een bericht vastgepind.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor heeft een bericht vastgepind in $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor heeft een bericht losgemaakt.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor heeft een bericht verwijderd uit $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor heeft een auditactie uitgevoerd op $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field gewijzigd van $oldValue naar $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Stel $field in op $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field gewist (was $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Bijgewerkt $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'De community is hernoemd naar $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'De community-afbeelding is bijgewerkt.';

  @override
  String get auditLogChangePausedInvites => 'Uitnodigingen gepauzeerd.';

  @override
  String get auditLogChangeResumedInvites => 'Uitnodigingen hervat.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Losse banner ingeschakeld.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Losse banner uitgeschakeld.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Flexibele tekstkanaalnamen toegestaan.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Flexibele tekstkanaalnamen niet langer toegestaan.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Kroon van de community-eigenaar verborgen.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Kroon van de community-eigenaar niet langer verborgen.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Anderen toegestaan de emoji\'s van deze community te klonen.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Anderen niet langer toegestaan de emoji\'s van deze community te klonen.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Anderen toegestaan de stickers van deze community te klonen.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Anderen niet langer toegestaan de stickers van deze community te klonen.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'De kanaalnaam is gewijzigd naar $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Heeft het onderwerp gewist.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Het onderwerp is gewijzigd naar $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Volwassen inhoud ingeschakeld.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Maturity-inhoud uitgeschakeld.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Nickname ingesteld op $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Nickname $nickname verwijderd.';
  }

  @override
  String get auditLogChangeMutedMember => 'Het lid gedempt.';

  @override
  String get auditLogChangeUnmutedMember => 'Het lid gedempt.';

  @override
  String get auditLogChangeDeafenedMember => 'Het lid gedempt.';

  @override
  String get auditLogChangeUndeafenedMember => 'Het lid weer toegelaten.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Toegevoegd $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Verwijderde $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Het rolpictogram ingesteld op $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Het rolpictogram gewijzigd van $oldEmoji naar $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Het rolpictogram verwijderd';

  @override
  String get auditLogChangeRoleIconSet =>
      'Een aangepast rolpictogram ingesteld';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Het aangepaste rolpictogram gewijzigd';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Het aangepaste rolpictogram is verwijderd';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanaal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Bericht: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Uitgenodigd door $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten verwijderd.',
      one: '$count bericht verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden verwijderd.',
      one: '$count lid verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Deze uitnodiging verloopt nooit.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Verleent tijdelijk lidmaatschap.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Verleent permanent lidmaatschap.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Bekijk en beheer elke webhook die is ingesteld voor je community.';

  @override
  String get guildSettingsWebhooksEmpty => 'Geen webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Deze community heeft nog geen webhooks. Ga naar $channelSettingsPath om er een te maken.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Je hebt de \"$permission\"-permissie nodig om webhooks voor deze community te bekijken en te bewerken.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Webhooks laden mislukt';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de webhooks. Probeer het opnieuw.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks bijgewerkt';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Webhooks bijwerken mislukt';

  @override
  String get guildSettingsUnknownChannel => 'Onbekend kanaal';

  @override
  String get guildSettingsCopiedUrl => 'URL gekopieerd naar klembord';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Zet je community in Ontdekken, zodat anderen deze kunnen vinden en lid kunnen worden.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Niet genoeg leden';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '$count lid',
    );
    return 'Je community heeft minimaal $_temp0 nodig om in Ontdekken te kunnen worden vermeld.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'In behandeling';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Goedgekeurd';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Geweigerd';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Verwijderd';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Reden: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Je community staat in Ontdekken. Je kunt je vermelding hieronder bijwerken of intrekken om deze te verwijderen.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Je aanvraag wacht op beoordeling. Je kunt de gegevens van je vermelding nog bijwerken of de aanvraag intrekken.';

  @override
  String get guildSettingsDiscoveryCategory => 'Categorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Kies de categorie die het beste bij je community past. Je kunt dit op elk moment wijzigen.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Hoofdtaal';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'De taal die de meeste mensen in je community spreken. Hiermee worden de resultaten in Ontdekken gefilterd.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Beschrijving';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Beschrijf waar je community over gaat';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Een beschrijving is vereist.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Beschrijving moet minimaal $minLength tekens lang zijn.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Beschrijving mag niet langer zijn dan $maxLength tekens.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Aangepaste tags';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Met maximaal $maxTags tags vinden mensen je community makkelijker. Ze verschijnen wanneer mensen zoeken in Ontdekken.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Voeg een tag toe en druk op Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Toevoegen';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Tag $tag verwijderen';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tag kon niet worden toegevoegd';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tags moeten 2 tot $maxLength alfanumerieke tekens lang zijn.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Je kunt maximaal $maxTags tags toevoegen.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Toepassen';

  @override
  String get guildSettingsDiscoverySave => 'Opslaan';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Intrekken';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Aanvraag voor Ontdekken verzonden';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Vermelding in Ontdekken bijgewerkt';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Aanvraag voor Ontdekken ingetrokken';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Aanvraag kon niet worden ingetrokken';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String get guildSettingsMembersSearchHint => 'Zoeken op gebruikersnaam of ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count leden';
  }

  @override
  String get guildMembersRecentTitle => 'Nieuwe leden';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Toont $displayedCount van $totalCount leden';
  }

  @override
  String get guildMembersSort => 'Sorteren';

  @override
  String get guildSettingsMembersSortNewest => 'Nieuwste eerst';

  @override
  String get guildMembersSortOldest => 'Oudste eerst';

  @override
  String get guildMembersColumnName => 'Naam';

  @override
  String get guildMembersColumnMemberSince => 'Lid sinds';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Lid geworden van $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Manier van lid worden';

  @override
  String get guildMembersColumnRoles => 'Rollen';

  @override
  String get guildMembersFilterMemberSince =>
      'Filteren op datum van lid worden';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filteren op aanmaakdatum account';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filteren op manier van lid worden';

  @override
  String get guildMembersFilterRoles => 'Filteren op rollen';

  @override
  String get guildMembersFilterAll => 'Alles';

  @override
  String get guildMembersFilterPast1Hour => 'Afgelopen uur';

  @override
  String get guildMembersFilterPast24Hours => 'Afgelopen 24 uur';

  @override
  String get guildMembersFilterPast7Days => 'Afgelopen 7 dagen';

  @override
  String get guildMembersFilterPast2Weeks => 'Afgelopen 2 weken';

  @override
  String get guildMembersFilterPast3Weeks => 'Afgelopen 3 weken';

  @override
  String get guildMembersFilterPast4Weeks => 'Afgelopen 4 weken';

  @override
  String get guildMembersFilterPast3Months => 'Afgelopen 3 maanden';

  @override
  String get guildMembersFilterCustomRange => 'Aangepast bereik...';

  @override
  String get guildMembersDateRangeTitle => 'Aangepast datumbereik';

  @override
  String get guildMembersDateAfter => 'Na datum';

  @override
  String get guildMembersDateBefore => 'Vóór datum';

  @override
  String get guildMembersClearAll => 'Alles wissen';

  @override
  String get guildMembersRowsPerPage => 'Rijen per pagina';

  @override
  String get guildMembersEmptySearch =>
      'Niemand komt overeen met deze zoekopdracht.';

  @override
  String get guildMembersLoadError =>
      'Er is iets misgegaan bij het laden van de leden. Probeer het later opnieuw.';

  @override
  String get guildMembersIndexing => 'Leden indexeren…';

  @override
  String get guildMembersJoinSourceCreator => 'Communitymaker';

  @override
  String get guildMembersJoinSourceInvite => 'Uitnodigen';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Uitnodiging ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Uitgenodigd door $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Aangepaste URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Botuitnodiging';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Platformbeheerder';

  @override
  String get guildMembersJoinSourceDiscovery => 'Ontdekken';

  @override
  String get guildMembersJoinMethodUnknown => 'Onbekend';

  @override
  String get guildMembersCommunityOwner => 'Community-eigenaar';

  @override
  String get guildMembersViewAllRoles => 'Alle rollen bekijken';

  @override
  String get guildMembersJoinedJustNow => 'Zojuist';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten geleden',
      one: '1 minuut geleden',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '1 uur geleden',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Leden';

  @override
  String get guildSettingsInvitesTitle => 'Uitnodigingen';

  @override
  String get guildSettingsInvitesDescription =>
      'Bekijk alle uitnodigingen voor deze community. Om een nieuwe uitnodiging te maken, ga naar een kanaal en gebruik de uitnodigingsknop.';

  @override
  String get guildSettingsInvitesEmpty => 'Geen uitnodigingslinks';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Deze community heeft nog geen uitnodigingslinks. Ga naar een kanaal en maak een uitnodiging aan om mensen uit te nodigen.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Uitnodigingen laden mislukt';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de uitnodigingen. Probeer het opnieuw.';

  @override
  String get guildSettingsInvitesTryAgain => 'Opnieuw proberen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Toon aanmaakdatum in plaats van vervaldatum';

  @override
  String get guildSettingsInvitesPauseInvites => 'Uitnodigingen pauzeren';

  @override
  String get guildSettingsInvitesEnableInvites => 'Uitnodigingen inschakelen';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Uitnodigingen voor deze community pauzeren';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Uitnodigingen voor deze community inschakelen';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Uitnodigingen pauzeren? Nieuwe gebruikers kunnen niet deelnemen via uitnodigingslinks totdat je ze opnieuw inschakelt. Bestaande leden worden niet beïnvloed.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Uitnodigingen inschakelen? Gebruikers kunnen dan weer via uitnodigingslinks lid worden van deze community.';

  @override
  String get guildSettingsInvitesPause => 'Pauzeren';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Uitnodigingen zijn gepauzeerd voor deze community.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Uitnodigingen zijn gepauzeerd omdat $productName een mogelijke raid heeft gedetecteerd. Nieuwe gebruikers kunnen nu niet deelnemen.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Uitnodiger:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanaal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Code:';

  @override
  String get guildSettingsInvitesLabelUses => 'Aantal keren gebruikt:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Gemaakt:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Verloopt:';

  @override
  String get guildSettingsInvitesUnknown => 'Onbekend';

  @override
  String get guildSettingsInvitesNoCategory => 'Geen categorie';

  @override
  String get guildSettingsInvitesExpired => 'Verlopen';

  @override
  String get guildSettingsInvitesNever => 'Nooit';

  @override
  String get guildSettingsInvitesCopyLink => 'Uitnodigingslink kopiëren';

  @override
  String get guildSettingsInvitesRevoke => 'Uitnodiging intrekken';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Uitnodiging kon niet worden ingetrokken';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'De link werkt mogelijk nog steeds. Probeer het over een ogenblik opnieuw.';

  @override
  String get guildSettingsBansDescription =>
      'Verbannen gebruikers bekijken en beheren.';

  @override
  String get guildSettingsBansSearchHint => 'Verbanningen zoeken';

  @override
  String get guildSettingsBansEmpty => 'Geen geblokkeerde gebruikers.';

  @override
  String get guildSettingsBanExpiresLabel => 'Verloopt';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Geen verbanningen gevonden die overeenkomen met je zoekopdracht.';

  @override
  String get guildSettingsBanDetailsTitle => 'Details van verbanning';

  @override
  String get guildSettingsBanViewDetails => 'Details bekijken';

  @override
  String get guildSettingsBannedOn => 'Verbannen op';

  @override
  String get guildSettingsBannedBy => 'Verbannen door';

  @override
  String get guildSettingsRevokeBanTitle => 'Verbanning opheffen';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Weet je zeker dat je de ban van $displayName wilt intrekken? Diegene kan dan weer lid worden van de community.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Ban van $displayName ingetrokken';
  }

  @override
  String get guildSettingsCommunitySettings => 'Community-instellingen';

  @override
  String get guildSettingsDeleteCommunity => 'Community verwijderen';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Weet je zeker dat je deze community wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt. Alle kanalen, berichten en instellingen worden permanent verwijderd.';

  @override
  String get guildSettingsCommunityDeleted => 'Community verwijderd';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Deze community kon niet worden verwijderd';

  @override
  String get guildSettingsCategoryExpressions => 'Expressies';

  @override
  String get guildSettingsCategoryCommunity => 'Community';

  @override
  String get guildSettingsCategoryIntegrations => 'Integraties';

  @override
  String get guildSettingsCategoryPeople => 'Mensen';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Huisstijl';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Werk je pictogram, naam, banner en achtergrond voor uitnodigingen bij';

  @override
  String get guildSettingsOverviewBannerUpload => 'Banner uploaden';

  @override
  String get guildSettingsOverviewIdleTitle => 'Inactiviteitsinstellingen';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Configureer de AFK-kanaal en time-out';

  @override
  String get guildSettingsOverviewSystemTitle => 'Systeem en welkom';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Kies bestemming voor systeem- en welkomstberichten';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Standaardmeldingen';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Bij communities met meer dan 250 leden wordt de instelling \"Alleen vermeldingen\" afgedwongen. Je oorspronkelijke instelling blijft behouden en wordt hersteld als de community minder dan 250 leden heeft.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Flexibele tekstkanaalnamen toestaan';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Kroon van community-eigenaar verbergen';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Losgekoppelde banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Toont de banner in een eigen sectie onder de communityheader.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Pictogram uploaden';

  @override
  String get guildSettingsOverviewRemoveImage => 'Verwijderen';

  @override
  String get guildSettingsOverviewSplashTitle => 'Achtergrond van uitnodiging';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Achtergrond chat-embed';

  @override
  String get guildSettingsOverviewUploadBackground => 'Achtergrond uploaden';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Geen communitybanner';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Geen uitnodigingsachtergrond';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Voorbeeld';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Bekijk hoe je uitnodiging eruitziet voor bezoekers.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Namen van tekstkanalen';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Kroon van community-eigenaar';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Configureer of het kroon-icoon naast de community-eigenaar wordt weergegeven';

  @override
  String get guildSettingsSplashCardAlignment => 'Uitlijning kaart';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centreren';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Links';

  @override
  String get guildSettingsSplashAlignmentRight => 'Rechts';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Alleen van toepassing op brede schermen.';

  @override
  String get permissionReadMessageHistory => 'Berichtgeschiedenis lezen';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Wijzig wat gebruikers zonder \"$permission\" kunnen zien';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Gebruik een speciaal venster om een datum voor de berichtengeschiedenis in te stellen voor leden die niet de $permission machtiging hebben.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Drempel voor berichtgeschiedenis openen';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Drempel voor berichtgeschiedenis';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Drempel voor berichtgeschiedenis inschakelen';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Drempeldatum';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Leden zonder leesgeschiedenis kunnen berichten bekijken die na deze datum zijn verzonden.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Drempel voor berichtgeschiedenis bijgewerkt';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Sta hoofdletters en spaties toe in tekstkanaalnamen. Als dit is uitgeschakeld, zijn namen beperkt tot kleine letters met koppeltekens en underscores.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Verbergt het kroon-icoon naast de community-eigenaar op alle weergaven.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Geanimeerde pictogrammen vereisen de communityfunctie Geanimeerde pictogrammen.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Geanimeerde banners vereisen de communityfunctie Geanimeerde banners.';

  @override
  String get guildSettingsAfkChannel => 'AFK-kanaal voor inactieve leden';

  @override
  String get guildSettingsAfkChannelHint =>
      'Verplaats leden naar dit kanaal als ze AFK zijn.';

  @override
  String get guildSettingsNoAfkChannel => 'Geen AFK-kanaal';

  @override
  String get guildSettingsAfkTimeout => 'AFK-time-out';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuut';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minuten';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minuten';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minuten';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 uur';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds seconden';
  }

  @override
  String get guildSettingsSystemChannel => 'Bestemmingskanaal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Welkomst- en systeemberichten verschijnen hier.';

  @override
  String get guildSettingsNoSystemChannel => 'Geen systeemkanaal';

  @override
  String get guildSettingsHideJoinMessages =>
      'Berichten over nieuwe leden verbergen';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Onderdrukt join-berichten in het doelkanaal.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Standaardmeldingsinstellingen';

  @override
  String get guildSettingsNotificationsAll => 'Alle berichten';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Meld me aan voor alle berichten';

  @override
  String get guildSettingsNotificationsMentions => 'Alleen vermeldingen';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Meld alleen bij vermeldingen';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimaal: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimaal: 960×540px (16:9). Wordt weergegeven in uitnodigings-embeds in chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Inhoud filteren';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Berichten automatisch controleren op seksueel expliciete inhoud in kanalen die niet zijn gemarkeerd voor inhoud voor volwassenen.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Communities die in Ontdekken staan, moeten berichten van alle leden scannen. Je kunt deze instelling niet wijzigen zolang je community in Ontdekken staat.';

  @override
  String get guildSettingsContentFilterOff => 'Uit';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Laat de community zelf modereren';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Berichten van leden zonder rollen filteren';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Aanbevolen voor de meeste communities';

  @override
  String get guildSettingsContentFilterAll => 'Berichten van iedereen filteren';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maximale bescherming voor gezinsvriendelijke ruimtes';

  @override
  String get guildSettingsContentWarningToggle =>
      'Toon een inhoudswaarschuwing';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Schakelt een toestemmingsprompt in voordat een kanaal wordt geopend.';

  @override
  String get guildSettingsContentWarningText => 'Aangepaste waarschuwingstekst';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Dit bevat gevoelige inhoud.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-vereiste';

  @override
  String get guildSettingsModeration2faDescription =>
      'Vereis tweefactorauthenticatie voor moderators voordat ze gebruikers kunnen bannen, kicken, time-outen of berichten kunnen verwijderen.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      '2FA vereisen voor moderatieacties';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Schakel 2FA in voor je account om deze instelling te wijzigen';

  @override
  String get guildSettingsEmojiSearchHint => 'Emoji zoeken';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji uploaden';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emojiplaatsen';

  @override
  String get guildSettingsEmojiDropZone => 'Sleep emoji-bestanden hierheen';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emoji\'s laden mislukt. Probeer het later opnieuw.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Geen emoji\'s gevonden die overeenkomen met je zoekopdracht.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Je hebt het maximale aantal emoji\'s bereikt. Verwijder bestaande emoji\'s om ruimte te maken.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Namen van emoji\'s moeten minimaal 2 tekens bevatten en mogen letters, cijfers en underscores gebruiken. Emoji\'s moeten kleiner zijn dan $maxSize. Statische afbeeldingen worden automatisch aangepast naar 128x128 pixels en gecomprimeerd. Geanimeerde emoji\'s en SVG\'s moeten al aan de limiet voldoen.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Sommige emoji\'s konden niet worden toegevoegd';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emoji hernoemen';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 tekens, letters, cijfers, underscores.';

  @override
  String get guildSettingsEmojiColumnName => 'Naam';

  @override
  String get guildSettingsEmojiColumnUploader => 'Geüpload door';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emoji verwijderen';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Verwijder :$name:? Dit kan niet ongedaan gemaakt worden.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Deze emoji verwijderen uit opslag en CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'De naam van de emoji moet minstens 2 tekens lang zijn';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'De emojinaam mag maximaal 32 tekens lang zijn';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Ongeldige emojinaam';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Deze emoji kon niet worden hernoemd';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Deze emoji kon niet worden verwijderd';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Anderen toestaan je emoji\'s te klonen';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Als dit is ingeschakeld, kunnen leden van andere community\'s de in-app \'Klonen\'-snelkoppeling met één klik gebruiken voor je aangepaste emoji\'s. Dit voorkomt niet dat ze de afbeelding opslaan en zelf uploaden.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Anderen toestaan je stickers te klonen';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Als dit is ingeschakeld, kunnen leden van andere communities de in-app \'Klonen\'-snelkoppeling gebruiken voor je aangepaste stickers. Dit voorkomt niet dat ze de afbeelding opslaan en zelf uploaden.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Alleen leden met de \"$permission\"-permissie kunnen dit wijzigen.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Klonen van emoji\'s kon niet worden bijgewerkt';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Klonen van stickers kon niet worden bijgewerkt';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Niet-geanimeerde emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Geanimeerde emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Stickers zoeken';

  @override
  String get guildSettingsStickerSlotsTitle => 'Stickerplaatsen';

  @override
  String get guildSettingsStickerUploadTitle => 'Sticker uploaden';

  @override
  String get guildSettingsStickerDropZone =>
      'Sleep hier een stickerbestand naartoe (één tegelijk)';

  @override
  String get guildSettingsStickerDensity => 'Dichtheid van stickerweergave';

  @override
  String get guildSettingsStickerDensityCozy => 'Ruim';

  @override
  String get guildSettingsStickerDensityCompact => 'Compact';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Stickers laden mislukt';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Er is een fout opgetreden bij het laden van de stickers. Probeer het opnieuw.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Geen stickers gevonden die overeenkomen met je zoekopdracht.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Je hebt het maximale aantal stickers bereikt. Verwijder enkele bestaande stickers om ruimte te maken.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Stickers worden opgeslagen in 320x320 pixels en mogen maximaal $maxSize zijn. Statische afbeeldingen worden automatisch verkleind en gecomprimeerd. Geanimeerde stickers en SVG\'s moeten al aan de limiet voldoen.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Sticker toevoegen';

  @override
  String get guildSettingsStickerEditTitle => 'Sticker bewerken';

  @override
  String get guildSettingsStickerNameLabel => 'Naam';

  @override
  String get guildSettingsStickerNameHint => 'Mijn geweldige sticker';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Beschrijving';

  @override
  String get guildSettingsStickerDescriptionHint => 'Beschrijf de sticker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tags ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tag toevoegen';

  @override
  String get guildSettingsStickerTagAdd => 'Toevoegen';

  @override
  String get guildSettingsStickerNameRequired => 'Naam is vereist';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Naam moet minimaal 2 tekens lang zijn';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Naam mag maximaal 30 tekens lang zijn';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Beschrijving mag maximaal 500 tekens bevatten';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Sticker kon niet worden gemaakt';

  @override
  String get guildSettingsStickerDeleteTitle => 'Sticker verwijderen';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Verwijder \"$name\"? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Sticker uit opslag en CDN verwijderen';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Deze sticker kon niet worden verwijderd';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Om een webhook te maken, open je $channelSettingsPath. Je kunt hier nog steeds alle bestaande webhooks bewerken en organiseren.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Verbannen gebruikers';

  @override
  String get guildSettingsInvitesTableInviter => 'Uitnodiger';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanaal';

  @override
  String get guildSettingsInvitesTableCode => 'Code';

  @override
  String get guildSettingsInvitesTableUses => 'Aantal keren gebruikt';

  @override
  String get guildSettingsInvitesTableCreated => 'Aangemaakt';

  @override
  String get guildSettingsInvitesTableExpires => 'Verloopt';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filteren op gebruiker';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filteren op actie';

  @override
  String get createDm => 'Nieuw DM-gesprek';

  @override
  String get createGroupDm => 'Groeps-DM maken';

  @override
  String get createDmNewMessage => 'Nieuw bericht';

  @override
  String get createDmSelectFriends => 'Vrienden selecteren';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Kies vrienden aan wie je een bericht wilt sturen.';

  @override
  String get createDmSearchFriends => 'Vrienden zoeken';

  @override
  String get createDmNoFriendsFound => 'Geen vrienden gevonden';

  @override
  String get createDmNoFriendsYet => 'Je hebt nog geen vrienden';

  @override
  String get createDmClaimToStartDms =>
      'Voltooi de registratie van je account om DM-gesprekken te starten.';

  @override
  String get createDmVerifyToStartDms =>
      'Verifieer je e-mailadres om DM\'s te starten.';

  @override
  String get createDmVerifyYourEmail => 'Verifieer je e-mailadres';

  @override
  String get createDmNewGroup => 'Nieuwe groep';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Nieuwe groep maken met $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Nieuwe groep bevestigen';

  @override
  String get createDmCreateNewGroup => 'Nieuwe groep aanmaken';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName verwijderen';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Je hebt al een groep met deze gebruikers. Wil je echt een nieuwe aanmaken? Dat is ook prima!';

  @override
  String get createDmNoActivityYet => 'Nog geen activiteit';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Sommige gebruikers kunnen niet worden toegevoegd';

  @override
  String get createDmCreateWithoutThem => 'Aanmaken zonder hen';

  @override
  String get createDmUnaddableIntro =>
      'De volgende personen kunnen niet aan deze groeps-DM worden toegevoegd:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Groeps-DM maken met de overige $count ontvanger(s) en de anderen overslaan?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Geen ontvangers meer om een groeps-DM mee te starten.';

  @override
  String get createDmUnaddableUserNotFound => 'Gebruiker niet gevonden';

  @override
  String get createDmUnaddableBlocked =>
      'Je kunt deze gebruiker geen bericht sturen';

  @override
  String get createDmUnaddableNotFriends => 'Niet in je vriendenlijst';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Staat toevoegen aan groeps-DM\'s niet toe';

  @override
  String get dmListMessagesTitle => 'Berichten';

  @override
  String get dmListDirectMessagesTitle => 'Directe berichten';

  @override
  String get dmListFriendsButton => 'Vrienden';

  @override
  String get keybindsSearchShortcuts => 'Zoek sneltoetsen';

  @override
  String get keybindSectionDefaults => 'Standaard';

  @override
  String get keybindSectionMessages => 'Berichten';

  @override
  String get keybindSectionNavigation => 'Navigatie';

  @override
  String get keybindSectionDragAndDrop => 'Slepen en neerzetten';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Spraak en video';

  @override
  String get keybindSectionMisc => 'Overig';

  @override
  String get keybindActionShowShortcutsList =>
      'Toon lijst met toetscombinaties';

  @override
  String get keybindActionCopyText => 'Tekst kopiëren';

  @override
  String get keybindActionMarkUnread => 'Markeren als ongelezen';

  @override
  String get keybindActionFocusTextarea => 'Tekstveld selecteren';

  @override
  String get keybindActionSwitchCommunities => 'Wissel tussen communities';

  @override
  String get keybindActionSwitchChannels => 'Wissel tussen kanalen';

  @override
  String get keybindActionHistoryBack =>
      'Teruggaan door eerder bekeken kanalen';

  @override
  String get keybindActionHistoryForward =>
      'Vooruitgaan door eerder bekeken kanalen';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Navigeer tussen ongelezen kanalen';

  @override
  String get keybindActionJumpMentionChannels =>
      'Navigeer tussen ongelezen kanalen met vermeldingen';

  @override
  String get keybindActionJumpCurrentCall => 'Ga naar het huidige gesprek';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Wissel tussen laatste community en DM\'s';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Schakel over naar vorige community of DM\'s';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Ga naar volgende community of DM\'s';

  @override
  String get keybindActionGoToDms => 'Ga naar directe berichten';

  @override
  String get keybindActionGoToFirstCommunity => 'Ga naar de eerste community';

  @override
  String get keybindActionGoToSecondCommunity => 'Ga naar de tweede community';

  @override
  String get keybindActionGoToThirdCommunity => 'Ga naar de derde community';

  @override
  String get keybindActionGoToFourthCommunity => 'Ga naar de vierde community';

  @override
  String get keybindActionGoToFifthCommunity => 'Ga naar de vijfde community';

  @override
  String get keybindActionGoToSixthCommunity => 'Ga naar de zesde community';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Ga naar de zevende community';

  @override
  String get keybindActionGoToEighthCommunity => 'Ga naar de achtste community';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Snelle wisselaar tonen/verbergen';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Community maken of eraan deelnemen';

  @override
  String get keybindActionStartDragAndDrop => 'Slepen en neerzetten starten';

  @override
  String get keybindActionMove => 'Verplaatsen';

  @override
  String get keybindActionDropItem => 'Item neerzetten';

  @override
  String get keybindActionCancel => 'Annuleren';

  @override
  String get keybindActionMarkCommunityRead => 'Markeer community als gelezen';

  @override
  String get keybindActionMarkChannelRead => 'Markeer kanaal als gelezen';

  @override
  String get keybindActionStartGroupDm => 'Groeps-DM starten';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Vastgezette berichten tonen/verbergen';

  @override
  String get keybindActionToggleInbox => 'Inbox tonen of verbergen';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Markeer bovenste inboxkanaal als gelezen';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Markeer alle inboxkanalen als gelezen';

  @override
  String get keybindActionToggleMemberList =>
      'Ledenlijst of spraakchat in-/uitschakelen';

  @override
  String get keybindActionToggleEmojiPicker => 'Emoji-kiezer openen/sluiten';

  @override
  String get keybindActionToggleGifPicker => 'GIF-kiezer tonen/verbergen';

  @override
  String get keybindActionToggleStickerPicker => 'Stickerkiezer openen/sluiten';

  @override
  String get keybindActionScrollChatUp => 'Omhoog scrollen in chat';

  @override
  String get keybindActionScrollChatDown => 'Scroll chat omlaag';

  @override
  String get keybindActionJumpOldestUnread =>
      'Ga naar het oudste ongelezen bericht';

  @override
  String get keybindActionFocusComposer => 'Focus op het tekstveld';

  @override
  String get keybindActionUploadFile => 'Bestand uploaden';

  @override
  String get keybindActionCopyChannelLink => 'Kanaallink kopiëren';

  @override
  String get keybindActionSendVoiceMessage => 'Spraakbericht verzenden';

  @override
  String get keybindActionAnswerCall => 'Inkomende oproep beantwoorden';

  @override
  String get keybindActionDeclineCall => 'Inkomende oproep weigeren';

  @override
  String get keybindActionStartDmCall => 'Start een gesprek in een DM of groep';

  @override
  String get keybindActionToggleSoundboard => 'Soundboard tonen of verbergen';

  @override
  String get keybindActionToggleCompactCallView =>
      'Compacte gespreksweergave uitvouwen of inklappen';

  @override
  String get keybindActionPushToTalkPriority =>
      'Indrukken om te spreken (prioriteit)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Prioriteit voor spraakactiviteit';

  @override
  String get keybindActionOpenHelp => 'Help openen';

  @override
  String get keybindActionSearchMessages => 'Berichten zoeken';

  @override
  String get keybindActionOpenContextMenu => 'Open het contextmenu';

  @override
  String get keybindActionOpenSettings => 'Open je instellingen';

  @override
  String get keybindActionOpenThemeStudio =>
      'Themastudio in apart venster openen';

  @override
  String get keybindActionZoomIn => 'Inzoomen';

  @override
  String get keybindActionZoomOut => 'Uitzoomen';

  @override
  String get keybindActionZoomReset => 'Zoom opnieuw instellen';

  @override
  String get clipboardPasteFailed =>
      'Kon niet plakken. Het klembord was leeg of geblokkeerd voor deze app.';

  @override
  String get homeQuickActionDms => 'DM\'s';

  @override
  String get assistantNeedsLogin => 'Open Fluxer en log eerst in.';

  @override
  String get assistantNotInVoice => 'Je zit niet in een gesprek.';

  @override
  String get assistantNotFound => 'Fluxer kan dat niet vinden.';

  @override
  String get assistantDmsDisabled =>
      'Directe berichten zijn uitgeschakeld op deze instance.';

  @override
  String get assistantFailed => 'Fluxer kon dat niet voltooien.';

  @override
  String get assistantOkMuted => 'Microfoon gedempt.';

  @override
  String get assistantOkUnmuted => 'Microfoon niet meer gedempt.';

  @override
  String get assistantOkLeftVoice => 'Spraakkanaal verlaten.';

  @override
  String get assistantOkJoinedVoice => 'Spraakkanaal wordt betreden.';

  @override
  String get assistantOkStartedCall => 'Gesprek wordt gestart.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status ingesteld op $status.';
  }

  @override
  String get assistantOkOpened => 'Fluxer wordt geopend.';

  @override
  String get assistantOkMessageSent => 'Bericht verzonden.';

  @override
  String get assistantOkCustomStatusSet => 'Aangepaste status bijgewerkt.';

  @override
  String get assistantOkCustomStatusCleared => 'Aangepaste status gewist.';

  @override
  String get guildNavbarAnnouncementChannel => 'Aankondigingskanaal';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Plaats updates die andere communities in hun eigen kanalen kunnen volgen';

  @override
  String get channelDetailsAnnouncementChannel => 'Aankondigingskanaal';

  @override
  String get channelSettingsAnnouncementChannel => 'Aankondigingskanaal';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Laat andere communities dit kanaal volgen en kopieën ontvangen van wat je publiceert.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Stoppen als aankondigingskanaal?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanalen volgen dit kanaal. Als je het omzet naar een tekstkanaal, volgen die kanalen het niet meer.',
      one:
          '1 kanaal volgt dit kanaal. Als je het omzet naar een tekstkanaal, volgt dat kanaal het niet meer.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Als je dit kanaal omzet naar een tekstkanaal, volgt geen enkel kanaal het nog.';

  @override
  String get channelSettingsConvertChannel => 'Omzetten';

  @override
  String get channelSettingsConvertFailed =>
      'Dit kanaal kon niet worden omgezet';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Andere kanalen volgen dit kanaal nog. Verwijder die eerst voordat je het omzet.';

  @override
  String get channelMenuFollow => 'Kanaal volgen';

  @override
  String get channelFollowTitle => 'Volg dit kanaal';

  @override
  String get channelFollowBody =>
      'Kies waar de gepubliceerde berichten naartoe moeten. Je kunt op elk moment stoppen met volgen via Community-instellingen → Webhooks.';

  @override
  String get channelFollowCommunity => 'Community';

  @override
  String get channelFollowChannel => 'Kanaal';

  @override
  String get channelFollowAgeWarning =>
      'Dit is een kanaal met leeftijdsbeperking. Updates kunnen alleen naar kanalen met leeftijdsbeperking gaan.';

  @override
  String get channelFollowContentWarning =>
      'Dit kanaal heeft een inhoudswaarschuwing. Updates kunnen alleen naar kanalen met een inhoudswaarschuwing of leeftijdsbeperking gaan.';

  @override
  String get channelFollowHiddenHint =>
      'Communities en kanalen waar je geen webhooks kunt beheren, worden verborgen.';

  @override
  String get channelFollowEmpty =>
      'Je kunt in geen enkele community webhooks beheren. Vraag een beheerder om dit kanaal te volgen.';

  @override
  String get channelFollowSubmit => 'Volgen';

  @override
  String get channelFollowFailed => 'Dit kanaal kon niet worden gevolgd.';

  @override
  String get channelFollowSuccessTitle => 'Updates zijn onderweg!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Berichten die zijn gepubliceerd in $sourceName worden weergegeven in #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Oké!';

  @override
  String get channelFollowBarrier =>
      'Volg dit kanaal om deze aankondigingen in een kanaal naar keuze te ontvangen.';

  @override
  String get channelHeaderFollow => 'Kanaal volgen';

  @override
  String get chatMessagePublish => 'Publiceren';

  @override
  String get chatMessagePublished => 'Gepubliceerd';

  @override
  String get chatMessagePublishConfirmTitle => 'Bericht publiceren?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Dit stuurt een kopie naar elk kanaal dat dit kanaal volgt.';

  @override
  String get chatMessagePublishedToast => 'Bericht gepubliceerd';

  @override
  String get chatMessageAlreadyPublished => 'Dit bericht is al gepubliceerd.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Dit bericht kon niet worden gepubliceerd';

  @override
  String get chatMessagePublishFailedBody =>
      'Er is iets misgegaan. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatMessagePublishLimitTitle => 'Rustig aan';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Je kunt weer publiceren over $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Je publiceert te snel. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatMessageDeletePublished =>
      'Dit verwijdert ook de kopieën die zijn verzonden naar kanalen die dit kanaal volgen.';

  @override
  String get chatMessageEditPublishedTitle => 'Gepubliceerd bericht bewerken?';

  @override
  String get chatMessageEditPublishedBody =>
      'Dit werkt de kopieën bij die naar de kanalen zijn verzonden die dit kanaal volgen.';

  @override
  String get chatMessageEditPublishedSave => 'Opslaan';

  @override
  String get chatMessageEditLimitTitle => 'Rustig aan';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Je kunt dit gepubliceerde bericht over $duration opnieuw bewerken.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Je bewerkt dit gepubliceerde bericht te snel. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatMessageOriginalDeleted => '[Origineel bericht verwijderd]';

  @override
  String get userTagCommunity => 'Community';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username laat dit kanaal nu $source volgen. Berichten die daar worden gepubliceerd, verschijnen hier.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username laat dit kanaal nu $source volgen.';
  }

  @override
  String get publishNudgeNotSent => 'Nog niet naar volgers verzonden.';

  @override
  String get publishNudgeHideForever => 'Niet meer weergeven';

  @override
  String get publishNudgeDismiss => 'Sluiten';

  @override
  String get channelSettingsFollowedChannels => 'Gevolgde kanalen';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Aankondigingskanalen die dit kanaal volgt. Ontvolg ze om geen kopieën meer te ontvangen.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Aankondigingskanalen die door kanalen in deze community worden gevolgd.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Van $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Updates zijn gepauzeerd omdat het bronkanaal niet langer beschikbaar is.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name niet meer volgen?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Dit kanaal ontvangt dan geen kopieën meer van dat aankondigingskanaal.';

  @override
  String get channelSettingsUnfollow => 'Ontvolgen';

  @override
  String get crosspostCommunityTitle => 'Community';

  @override
  String get crosspostGoToCommunity => 'Ga naar community';

  @override
  String get crosspostJoinCommunity => 'Lid worden van community';

  @override
  String get crosspostSourceFailed =>
      'Kon deze community niet laden. Probeer het later opnieuw.';

  @override
  String crosspostMembers(int count) {
    return '$count leden';
  }

  @override
  String crosspostOnline(int count) {
    return '$count online';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconden',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Niet-ondersteund kanaaltype';

  @override
  String get channelUnsupportedBody =>
      'Deze versie van de app ondersteunt dit kanaaltype niet.';

  @override
  String get channelDetailsUnsupportedChannel => 'Niet-ondersteund kanaal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Posts geordend op onderwerp en tags';

  @override
  String get forumChannelTypeMedia => 'Media';

  @override
  String get forumChannelTypeMediaDescription =>
      'Posts rond afbeeldingen en video\'s';

  @override
  String get forumNewPost => 'Nieuwe post';

  @override
  String get forumNewMediaPost => 'Nieuwe mediapost';

  @override
  String get forumSearchPosts => 'Posts zoeken';

  @override
  String get forumViewOptions => 'Sorteren en weergave';

  @override
  String get forumSearchIndexing =>
      'Zoeken wordt nog voorbereid voor deze community. Posts verschijnen hier zodra het klaar is.';

  @override
  String get forumNoPosts => 'Er zijn nog geen posts';

  @override
  String get forumNoPostsHint => 'Begin hier als eerste een gesprek.';

  @override
  String get forumNoSearchResults => 'Geen posts gevonden voor je zoekopdracht';

  @override
  String get forumNoSearchResultsHint =>
      'Probeer andere woorden of wis het tagfilter.';

  @override
  String get forumCreateFirstPost => 'Eerste post maken';

  @override
  String get forumOlderPosts => 'Oudere posts';

  @override
  String get forumPostsLoadFailed => 'Posts konden niet worden geladen.';

  @override
  String get forumRetry => 'Opnieuw proberen';

  @override
  String get forumPostPinned => 'Vastgezet';

  @override
  String get forumPostLocked => 'Vergrendeld';

  @override
  String get forumPostArchived => 'Gearchiveerd';

  @override
  String get forumPostNewBadge => 'Nieuw';

  @override
  String get forumPostStarterDeleted =>
      'Het oorspronkelijke bericht is verwijderd.';

  @override
  String get forumPostBlockedAuthor =>
      'Post van iemand die je hebt geblokkeerd';

  @override
  String get threadBlockedAuthor => 'Thread van iemand die je hebt geblokkeerd';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe berichten',
      one: '$count nieuw bericht',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'New';

  @override
  String get forumPostHasNewMessages => 'New messages';

  @override
  String get forumPostReact => 'Standaardreactie toevoegen';

  @override
  String get forumOpenPost => 'Post openen';

  @override
  String get forumEditTags => 'Tags bewerken';

  @override
  String get forumSaveTags => 'Tags opslaan';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kies maximaal $count tags.',
      one: 'Kies maximaal 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Post vastzetten';

  @override
  String get forumUnpinPost => 'Post losmaken';

  @override
  String get forumMarkPostRead => 'Markeren als gelezen';

  @override
  String get forumReportPost => 'Post melden';

  @override
  String get forumCopyPostLink => 'Link kopiëren';

  @override
  String get forumPostGuidelines => 'Richtlijnen voor posts';

  @override
  String get forumGuidelinesPlaceholder =>
      'Vertel mensen wat ze hier moeten posten en hoe.';

  @override
  String get forumPostTitle => 'Titel';

  @override
  String get forumPostMessage => 'Bericht';

  @override
  String get forumPostMessagePlaceholder =>
      'Schrijf het eerste bericht van je post';

  @override
  String get forumPostMediaPlaceholder => 'Bijschrift toevoegen';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (verplicht)';

  @override
  String get forumPostAddMedia => 'Media toevoegen';

  @override
  String get forumPostAddFile => 'Bestand toevoegen';

  @override
  String get forumPostRemoveAttachment => 'Bijlage verwijderen';

  @override
  String get forumPostSubmit => 'Plaatsen';

  @override
  String get forumPostTitleRequired => 'Geef je post een titel.';

  @override
  String get forumPostMediaRequired =>
      'Voeg minstens één afbeelding of video toe om hier te posten.';

  @override
  String get forumPostContentRequired =>
      'Schrijf een bericht of voeg een bestand toe.';

  @override
  String get forumSortLatestActivity => 'Meest recent actief';

  @override
  String get forumSortCreationTime => 'Datum geplaatst';

  @override
  String get forumLayoutList => 'Lijstweergave';

  @override
  String get forumLayoutGallery => 'Galerijweergave';

  @override
  String get forumNewPostsUnread => 'Ongelezen tonen voor nieuwe posts';

  @override
  String get forumNewPostsUnreadDescription =>
      'Markeer dit kanaal als ongelezen wanneer iemand een post maakt.';

  @override
  String get forumPostSlowmode => 'Slowmodus voor posts';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Wachttijd tussen het maken van posts. \"$bypassSlowmodePermissionLabel\" kan dit omzeilen.';
  }

  @override
  String get forumMessageSlowmode => 'Slowmodus voor berichten in posts';

  @override
  String get forumMessageSlowmodeDescription =>
      'Slowmodus die geldt voor berichten in nieuwe posts.';

  @override
  String get forumDefaultAutoArchive => 'Verbergen na inactiviteit';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nieuwe posts worden gearchiveerd na deze periode zonder activiteit.';

  @override
  String get forumDefaultReaction => 'Standaardreactie';

  @override
  String get forumSetDefaultReaction => 'Kies een emoji';

  @override
  String get forumChangeDefaultReaction => 'Wijzigen';

  @override
  String get forumRemoveDefaultReaction => 'Verwijderen';

  @override
  String get forumDefaultSortOrder => 'Standaard sorteervolgorde';

  @override
  String get forumDefaultLayout => 'Standaard lay-out';

  @override
  String get forumTagMatchSetting => 'Tagfilter';

  @override
  String get forumTagMatchSome =>
      'Overeenkomen met een van de geselecteerde tags';

  @override
  String get forumTagMatchAll => 'Overeenkomen met alle geselecteerde tags';

  @override
  String get forumRequireTag => 'Tags verplichten';

  @override
  String get forumRequireTagDescription =>
      'Mensen moeten minstens één tag kiezen wanneer ze een post maken.';

  @override
  String get forumHideMediaDownloads =>
      'Opties voor het downloaden van media verbergen';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Verberg downloaden, openen in browser en link kopiëren voor afbeeldingen en video\'s in posts.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tags helpen mensen posts te vinden en te filteren. Alleen moderators kunnen gemodereerde tags toepassen.';

  @override
  String get forumCreateTag => 'Tag maken';

  @override
  String get forumEditTag => 'Tag bewerken';

  @override
  String get forumSaveTag => 'Tag opslaan';

  @override
  String get forumDeleteTag => 'Tag verwijderen';

  @override
  String get forumTagName => 'Tag-naam';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emoji verwijderen';

  @override
  String get forumTagModerated => 'Alleen moderators kunnen toepassen';

  @override
  String get forumTagModeratedDescription =>
      'Alleen leden die threads kunnen beheren, kunnen deze tag toepassen of verwijderen.';

  @override
  String get forumTagModeratedBadge => 'Gemodereerd';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Je kunt over $seconds seconden weer posten.',
      one: 'Je kunt over 1 seconde weer posten.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Starten in P2P-modus?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio en video gaan direct tussen deelnemers, met lagere vertraging. Andere deelnemers kunnen je IP-adres zien. Er kunnen maximaal $maxParticipants mensen deelnemen. Wie geen directe verbinding kan maken, kan pas deelnemen als iemand overschakelt naar een standaardgesprek.';
  }

  @override
  String get voiceP2pStartConfirm => 'Starten in P2P-modus';

  @override
  String get voiceP2pStartStandard => 'Standaardgesprek starten';

  @override
  String get voiceP2pJoinTitle => 'Deelnemen aan een P2P-gesprek?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Dit gesprek verbindt deelnemers direct met elkaar. Andere deelnemers kunnen je IP-adres zien. Er kunnen maximaal $maxParticipants mensen deelnemen. Als je geen directe verbinding kunt maken, kun je pas deelnemen als iemand overschakelt naar een standaardgesprek.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Dit kanaal staat alleen P2P-gesprekken toe. Deelnemers maken direct verbinding en kunnen je IP-adres zien. Er kunnen maximaal $maxParticipants mensen deelnemen. Als je geen directe verbinding kunt maken, kun je niet deelnemen.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Deelnemen';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Niet meer vragen, altijd akkoord gaan';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Altijd akkoord gaan met deelnemen aan P2P-gesprekken';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Deelnemen aan P2P-gesprekken zonder bevestiging. Andere deelnemers kunnen je IP-adres zien.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Directe verbinding. Media is versleuteld tussen deelnemers.';

  @override
  String get voiceP2pSwitchToStandard => 'Overschakelen naar standaardgesprek';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Iedereen in het gesprek gaat over naar een standaardgesprek via de server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Er kon geen directe verbinding worden gemaakt. Verlaat het gesprek of schakel iedereen over naar een standaardgesprek.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-gesprekken zijn momenteel niet beschikbaar.';

  @override
  String get voiceDirectUnavailableError =>
      'Calls that connect people directly are turned off right now, so you left this channel. You can join again once they are back on.';

  @override
  String get voiceDirectConnectedStatus => 'Direct';

  @override
  String get voiceDirectRelayStatus => 'Direct through relay';

  @override
  String get voiceDirectHostedStatus => 'On the voice server';

  @override
  String get voiceDirectNoticeUnsupported =>
      'This app can\'t connect directly yet.';

  @override
  String get voiceDirectNoticePeerUnsupported =>
      'The other person\'s app can\'t connect directly.';

  @override
  String get voiceDirectNoticeDisabled =>
      'Direct calls are turned off right now.';

  @override
  String get voiceDirectNoticeThirdMember => 'Someone else is joining.';

  @override
  String get voiceDirectNoticeFailed =>
      'A direct connection couldn\'t be made. The app will try again.';

  @override
  String get voiceDirectNoticeLost =>
      'The direct connection dropped. The app will try again.';

  @override
  String get voiceDirectNoticeMoving =>
      'The call is moving to another voice server.';

  @override
  String get voiceDirectNoticeConsent => 'Direct connection is off.';

  @override
  String get voiceDirectNoticeGrant =>
      'A moderator setting keeps this call on the voice server.';

  @override
  String get voiceDirectScreenHosted =>
      'Screen shares in this call go through the voice server.';

  @override
  String get voiceDirectMeshConsentOff =>
      'You won\'t hear anyone in this channel until you turn direct connection back on or leave.';

  @override
  String voiceDirectUnreachable(String name) {
    return 'Can\'t reach $name directly.';
  }

  @override
  String get voiceDirectConnectionLabel => 'Direct connection';

  @override
  String get voiceDirectConnectionDescription =>
      'The other person can see your IP address in a direct call unless you hide it.';

  @override
  String get voiceDirectRelayOnlyLabel => 'Hide my IP address in direct calls';

  @override
  String get voiceDirectRelayOnlyDescription =>
      'Direct calls go through a relay server. This can add a little delay.';

  @override
  String get voiceDirectMeshOffTitle => 'You can\'t hear anyone right now';

  @override
  String get voiceDirectMeshOffDescription =>
      'This channel connects people directly. With direct connections off, you stay in the channel but nobody can hear or see you, and you can\'t hear or see them, until you turn direct connections back on or leave.';

  @override
  String get voiceDirectMeshOffStay => 'Stay';

  @override
  String get voiceDirectMeshOffRestore => 'Turn direct connections back on';

  @override
  String get voiceDirectMeshOffLeave => 'Leave channel';

  @override
  String get voiceP2pNativeRequiredError =>
      'This channel connects people directly, which this app can\'t do yet.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Dit is een P2P-gesprek en je moet akkoord gaan om deel te nemen.';

  @override
  String get voiceChannelFullError => 'Dit gesprek is vol.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Scherm delen vanaf dit apparaat is niet beschikbaar in P2P-gesprekken.';

  @override
  String get channelMenuJoinP2p => 'P2P-gesprek starten';

  @override
  String get channelSettingsRtcP2pLabel => 'Alleen P2P-gesprekken';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Deelnemers maken direct verbinding en kunnen elkaars IP-adressen zien. Iedereen moet eerst akkoord gaan om deel te nemen. Er kunnen maximaal $maxParticipants mensen deelnemen.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Kan geen directe verbinding maken met $name';
  }

  @override
  String get favoritesRenameCategory => 'Naam van categorie wijzigen';

  @override
  String get friendAcceptFailedTitle =>
      'Vriendschapsverzoek kon niet worden geaccepteerd';

  @override
  String get friendAcceptUnavailable =>
      'Dat vriendschapsverzoek is niet meer beschikbaar. Vernieuw en probeer het opnieuw.';

  @override
  String get friendAcceptClaimToAccept =>
      'Voltooi je registratie om vriendschapsverzoeken te accepteren.';

  @override
  String get friendAcceptFailedMessage =>
      'Vriendschapsverzoek kon niet worden geaccepteerd. Probeer het opnieuw.';

  @override
  String get friendCancelFailedTitle =>
      'Vriendschapsverzoek kon niet worden geannuleerd';

  @override
  String get friendIgnoreFailedTitle =>
      'Vriendschapsverzoek kon niet worden genegeerd';

  @override
  String get friendIgnoreFailedMessage =>
      'Vriendschapsverzoek kon niet worden genegeerd. Probeer het opnieuw.';

  @override
  String get friendRemoveFailedTitle => 'Vriend kon niet worden verwijderd';

  @override
  String get friendRemoveFailedMessage =>
      'Deze vriend kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get userBlockFailedTitle => 'Gebruiker kon niet worden geblokkeerd';

  @override
  String get userBlockSystemAccount =>
      'Dit account kan niet worden geblokkeerd.';

  @override
  String get userBlockFailedMessage =>
      'Deze gebruiker kon niet worden geblokkeerd. Probeer het opnieuw.';

  @override
  String get userUnblockFailedTitle =>
      'Gebruiker kon niet worden gedeblokkeerd';

  @override
  String get userUnblockFailedMessage =>
      'Gebruiker kon niet worden gedeblokkeerd. Probeer het opnieuw.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Vriendschapsverzoek aan $userName annuleren?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Er is iets misgegaan';

  @override
  String get errorUnexpectedTryAgain =>
      'Er is een onverwachte fout opgetreden. Probeer het opnieuw.';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Two-factor authentication required';

  @override
  String get errorTwoFactorRequiredMessage =>
      'This community requires two-factor authentication for moderation actions. Set up 2FA on your account to continue.';

  @override
  String get errorTwoFactorRequiredSetUp => 'Set up 2FA';

  @override
  String get memberRolesUpdateFailed =>
      'Couldn\'t update this member\'s roles. Try again.';

  @override
  String get errorMessagingPausedTitle => 'Berichten sturen is gepauzeerd';

  @override
  String get errorMessagingPausedMessage =>
      'Berichten sturen is gepauzeerd voor je account. Kijk in je e-mail voor één snelle stap om verder te gaan.';

  @override
  String get errorFeatureDisabledTitle => 'Functie tijdelijk uitgeschakeld';

  @override
  String get errorFeatureDisabledMessage =>
      'Deze functie is gepauzeerd. Probeer het later opnieuw.';

  @override
  String get dmErrorStartConversationTitle => 'Kan dit gesprek niet starten';

  @override
  String get dmErrorCannotMessageMessage =>
      'Deze gebruiker accepteert mogelijk geen berichten van je, of jullie delen geen community meer.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Deze gebruiker bestaat niet meer. Vernieuw en probeer het opnieuw.';

  @override
  String get dmErrorClaimMessage =>
      'Je moet de registratie van je account voltooien voordat je een DM kunt starten.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Je moet je e-mailadres verifiëren voordat je een DM kunt starten.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Deze groep heeft te veel mensen';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Je hebt meer mensen toegevoegd dan een groeps-DM toestaat. Verwijder er een paar en probeer het opnieuw.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Je hebt de groeps-DM-limiet bereikt';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Jij of iemand die je toevoegt heeft al het maximale aantal groeps-DM\'s openstaan. Verlaat er een en probeer het opnieuw.';

  @override
  String get groupDmAddFailedTitle => 'Kon niet toevoegen aan groep';

  @override
  String get groupDmInviteFailedTitle => 'Kon geen uitnodigingslink maken';

  @override
  String get dmCloseFailedTitle => 'DM kon niet worden gesloten';

  @override
  String get groupDmLeaveFailedTitle => 'Groep verlaten mislukt';

  @override
  String get inviteJoinFailedTitle => 'Kon geen lid worden van de community';

  @override
  String get inviteErrorPausedMessage =>
      'Beheerders hebben uitnodigingen gepauzeerd — je kunt nu niet deelnemen.';

  @override
  String get inviteErrorAtCapacityTitle => 'Community zit vol';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Deze community heeft het maximale aantal leden bereikt en accepteert op dit moment geen nieuwe leden.';

  @override
  String get inviteErrorPresenceTitle => 'Gatewayverbinding vereist';

  @override
  String get inviteErrorPresenceMessage =>
      'Tijdelijke uitnodigingen vereisen een live verbinding. Controleer de jouwe en probeer het opnieuw.';

  @override
  String get inviteErrorBannedTitle => 'Je bent verbannen';

  @override
  String get inviteErrorBannedMessage =>
      'Je bent verbannen uit deze community en kunt niet deelnemen.';

  @override
  String get inviteErrorIpBannedTitle => 'Je IP-adres is verbannen';

  @override
  String get inviteErrorIpBannedMessage =>
      'Je IP-adres is verbannen uit deze community en je kunt niet deelnemen.';

  @override
  String get inviteErrorClaimTitle => 'Accountverificatie vereist';

  @override
  String get inviteErrorClaimMessage =>
      'Voeg eerst een e-mailadres en wachtwoord toe aan je account.';

  @override
  String get leaveCommunityFailedTitle => 'Community verlaten mislukt';

  @override
  String get leaveCommunityFailedMessage =>
      'Verlaten is nu niet gelukt. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatSendFailedTitle => 'Je bericht is niet verzonden';

  @override
  String get chatSendFailedMessage =>
      'Probeer je bericht opnieuw te verzenden.';

  @override
  String get chatSendTooQuickTitle => 'Je verstuurt te snel berichten';

  @override
  String get chatRateLimitedMessage =>
      'Rustig aan — wacht even voordat je het opnieuw probeert.';

  @override
  String get chatMatureContentTitle =>
      'Inhoud voor volwassenen niet toegestaan';

  @override
  String get chatMatureContentGuildMessage =>
      'Dit kanaal is niet gemarkeerd voor inhoud voor volwassenen. Inhoud voor volwassenen kan alleen worden verzonden in kanalen die hiervoor zijn gemarkeerd. Vraag een moderator om dit kanaal bij te werken indien van toepassing.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Jij of de persoon met wie je chat, heeft ervoor gekozen om gevoelige media in directe berichten te blokkeren. Jullie kunnen dit allebei aanpassen in $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Deze groep is niet gemarkeerd voor inhoud voor volwassenen. De groepseigenaar kan Inhoud voor volwassenen inschakelen in de groepsinstellingen als iedereen in de groep 18 jaar of ouder is.';

  @override
  String get chatFileTooLargeTitle => 'Bestand te groot';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Een of meer bestanden die je probeert te uploaden, zijn groter dan de maximale bestandsgrootte van $maxSize per bestand.';
  }

  @override
  String get chatHeavyTitle => 'Wauw, dit is zwaar';

  @override
  String get chatReactionsHeavyMessage =>
      'Dit is een zwaar bericht. Verwijder eerst wat reacties voordat je er meer kunt toevoegen.';

  @override
  String get chatReactionTimedOut =>
      'Je kunt geen nieuwe reacties toevoegen als je een time-out hebt.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '$count bestand',
    );
    return 'Je kunt maar $_temp0 tegelijk uploaden. Probeer het opnieuw met minder bestanden.';
  }

  @override
  String get chatEditTooQuickTitle => 'Je bewerkt berichten te snel';

  @override
  String get chatEditFailedMessage => 'Probeer je bericht opnieuw te bewerken.';

  @override
  String get chatDeleteTooQuickTitle => 'Je verwijdert berichten te snel';

  @override
  String get chatDeleteTooQuickMessage =>
      'Wacht even voordat je meer berichten verwijdert.';

  @override
  String get chatDeleteFailedTitle => 'Dat bericht is niet verwijderd';

  @override
  String get chatDeleteFailedMessage =>
      'Probeer dat bericht opnieuw te verwijderen.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Kon bijlage niet verwijderen';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Probeer die bijlage opnieuw te verwijderen.';

  @override
  String get chatAltTextFailedTitle =>
      'Alternatieve tekst kon niet worden bijgewerkt';

  @override
  String get chatAltTextUnknownMessage => 'Dit bericht bestaat niet meer.';

  @override
  String get chatAltTextNoPermission => 'Je kunt dit bericht niet bewerken.';

  @override
  String get chatAltTextUnavailable =>
      'Bewerken is tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get chatAltTextFailedMessage =>
      'De alternatieve tekst kon niet worden bijgewerkt. Probeer het opnieuw.';

  @override
  String get chatPinFailedTitle => 'Vastzetten van bericht mislukt';

  @override
  String get chatUnpinFailedTitle => 'Bericht losmaken mislukt';

  @override
  String get chatPinFailedMessage =>
      'Er is iets misgegaan. Probeer het later opnieuw.';

  @override
  String get chatPinBlockedMessage =>
      'Je kunt nu niet communiceren met deze gebruiker.';

  @override
  String get bookmarkLimitTitle => 'Limiet voor opgeslagen berichten bereikt';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgeslagen berichten',
      one: '$count opgeslagen bericht',
    );
    return 'Je hebt $_temp0. Verwijder er een om een nieuw bericht op te slaan.';
  }

  @override
  String get errorContentBlockedTitle => 'Inhoud geblokkeerd';

  @override
  String get errorContentBlockedMessage =>
      'Je actie kon niet worden voltooid omdat deze is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de ondersteuning.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Je actie kon niet worden voltooid omdat deze is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de beheerders van deze instantie.';

  @override
  String get channelDeletedToast => 'Kanaal verwijderd';

  @override
  String get categoryDeletedToast => 'Categorie verwijderd';

  @override
  String get channelDeleteNoPermissionTitle => 'Je kunt dit niet verwijderen';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Je hebt geen toestemming om dit kanaal te verwijderen.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Je hebt geen toestemming om deze categorie te verwijderen.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Al verwijderd';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Dit kanaal bestaat niet meer. Het is mogelijk al verwijderd.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Deze categorie bestaat niet meer. Deze is mogelijk al verwijderd.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Dit kanaal kon niet worden verwijderd';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Deze categorie kon niet worden verwijderd';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanaalmachtigingen konden niet worden bijgewerkt';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kanaalinstellingen konden niet worden opgeslagen';

  @override
  String get emojiSlotsFullTitle => 'Geen emojiplaatsen beschikbaar';

  @override
  String get stickerSlotsFullTitle => 'Geen stickerplaatsen beschikbaar';

  @override
  String get emojiSomeFailedMessage =>
      'Controleer deze bestanden en probeer het opnieuw met kleinere of eenvoudigere afbeeldingen.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emojinamen mogen alleen letters, cijfers en underscores bevatten.';

  @override
  String get emojiErrorGoneTitle => 'Deze emoji bestaat niet meer';

  @override
  String get emojiRenameGoneMessage =>
      'De emoji is mogelijk verwijderd. De naam is teruggezet naar de vorige naam.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Je kunt deze emoji niet hernoemen';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Je hebt geen toestemming om deze emoji te hernoemen. De naam is teruggezet naar de vorige naam.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Wacht even en probeer de naam opnieuw te wijzigen.';

  @override
  String get emojiRenameFailedMessage =>
      'De vorige naam is hersteld. Probeer het zo meteen opnieuw.';

  @override
  String get emojiDeleteGoneMessage =>
      'Het lijkt erop dat deze al is verwijderd.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Je kunt deze emoji niet verwijderen';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Je hebt geen toestemming om deze emoji te verwijderen.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Wacht even en probeer het opnieuw te verwijderen.';

  @override
  String get stickerTooLargeTitle => 'Sticker is te groot';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'De uploadservice heeft deze sticker geweigerd omdat deze groter is dan $maxSize. Probeer een kleiner bestand, een eenvoudigere afbeelding of een kortere animatie.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Er is iets misgegaan bij het voorbereiden van deze sticker. Probeer een ander bestand of probeer het over een ogenblik opnieuw.';

  @override
  String get stickerUpdateFailedTitle => 'Kon deze sticker niet bijwerken';

  @override
  String get moderationTimeoutFailed =>
      'Lid een time-out geven mislukt. Probeer het opnieuw.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Time-out opheffen mislukt. Probeer het opnieuw.';

  @override
  String get moderationKickFailed =>
      'Lid verwijderen mislukt. Probeer het opnieuw.';

  @override
  String get moderationBanFailed =>
      'Lid verbannen mislukt. Probeer het opnieuw.';

  @override
  String get transferOwnershipFailedTitle => 'Eigendom overdragen mislukt';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Het eigendom kon op dit moment niet worden overgedragen aan $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Verbanning kon niet worden opgeheven';

  @override
  String get voiceModerationNoPermissionTitle => 'Dat kun je niet doen';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Je hebt geen toestemming om deze actie op dit lid uit te voeren.';

  @override
  String get voiceModerationLeftTitle => 'Diegene heeft het gesprek verlaten';

  @override
  String get voiceModerationLeftMessage =>
      'Dit lid is niet meer verbonden met een spraakkanaal.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Lid niet gevonden';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Dit lid is niet langer lid van de community. Vernieuw en probeer het opnieuw.';

  @override
  String get voiceJoinTimedOut =>
      'Je kunt niet deelnemen zolang je een time-out hebt.';

  @override
  String get voiceJoinClaimAccount =>
      'Voltooi de registratie van je account om deel te nemen aan dit spraakkanaal.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Voltooi de registratie van je account om een-op-eengesprekken te starten of eraan deel te nemen.';

  @override
  String get voiceJoinUserLimit =>
      'Dit spraakkanaal heeft de gebruikerslimiet bereikt. Probeer het later opnieuw of sluit je aan bij een ander kanaal.';

  @override
  String get voiceJoinConnectionLimit =>
      'Je hebt de verbindingslimiet van dit spraakkanaal bereikt.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Dit spraakkanaal is niet langer beschikbaar.';

  @override
  String get avatarUploadFailedTitle => 'Avatar kon niet worden geüpload';

  @override
  String get bannerUploadFailedTitle => 'Banner kon niet worden geüpload';

  @override
  String get animatedImageUseStatic =>
      'Upload in plaats daarvan een statische afbeelding.';

  @override
  String get passkeyDeleteFailedTitle => 'Passkey kon niet worden verwijderd';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Betalingen zijn niet beschikbaar';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Betalingen zijn tijdelijk niet beschikbaar. Probeer het over een ogenblik opnieuw.';

  @override
  String get premiumNoSubscriptionTitle => 'Geen actief abonnement';

  @override
  String get premiumNoSubscriptionMessage =>
      'We konden geen actief abonnement vinden voor dit account. Vernieuw en probeer het opnieuw.';

  @override
  String get premiumAlreadyCancelingTitle => 'Al opgezegd';

  @override
  String get premiumAlreadyCancelingMessage =>
      'De opzegging van je abonnement aan het einde van je factureringsperiode staat al gepland.';

  @override
  String get premiumNotCancelingTitle =>
      'Er staat geen opzegging voor dit abonnement gepland';

  @override
  String get premiumNotCancelingMessage =>
      'Er staat geen opzegging voor je abonnement gepland, dus er is niets om opnieuw te activeren.';

  @override
  String get premiumCancelFailedTitle => 'Abonnement kon niet worden opgezegd';

  @override
  String get premiumCancelFailedMessage =>
      'Er is iets misgegaan bij het opzeggen van je abonnement. Probeer het zo meteen opnieuw.';

  @override
  String get premiumReactivateFailedTitle =>
      'Abonnement kon niet opnieuw worden geactiveerd';

  @override
  String get premiumReactivateFailedMessage =>
      'Er is iets misgegaan bij het opnieuw activeren van je abonnement. Probeer het over een ogenblik opnieuw.';

  @override
  String get premiumRefundConfirmTitle =>
      'Je meest recente aankoop terugbetalen?';

  @override
  String get premiumRefundConfirmBody =>
      'Hiermee wordt je meest recente factuur terugbetaald en een eventueel bijbehorend abonnement beëindigd. Je kunt de komende 30 dagen niet opnieuw zelf een terugbetaling aanvragen.';

  @override
  String get premiumRefundConfirm => 'Aankoop terugbetalen';

  @override
  String get premiumRefundIssuedToast =>
      'Terugbetaling uitgevoerd. Het kan een paar werkdagen duren voordat deze zichtbaar is.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Buiten de terugbetalingstermijn';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'De termijn voor een terugbetaling van je meest recente aankoop is verstreken. Neem bij factureringsproblemen contact op met het supportteam.';

  @override
  String get premiumRefundCooldownTitle =>
      'Je hebt onlangs een terugbetaling aangevraagd';

  @override
  String get premiumRefundCooldownMessage =>
      'Je hebt onlangs al zelf een terugbetaling aangevraagd. Je kunt dit opnieuw doen zodra de wachttijd voorbij is.';

  @override
  String get premiumRefundNothingTitle => 'Niets om terug te betalen';

  @override
  String get premiumRefundNothingMessage =>
      'We konden geen recente aankoop vinden om terug te betalen op dit account.';

  @override
  String get premiumRefundFailedTitle => 'Aankoop kon niet worden terugbetaald';

  @override
  String get premiumRefundFailedMessage =>
      'Er is iets misgegaan bij het verwerken van je terugbetaling. Neem contact op met de ondersteuning als dit blijft gebeuren.';

  @override
  String get premiumVerifyEmailTitle => 'Verifieer eerst je e-mailadres';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Je moet je e-mailadres verifiëren voordat je $productName kunt kopen.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Afrekenen niet beschikbaar';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Afrekenen is geblokkeerd voor dit account. Neem contact op met $supportEmail als je hulp nodig hebt.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Afrekenen is geblokkeerd voor dit account.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Kan geen verbinding maken met $domain. Controleer je internetverbinding en probeer het opnieuw.';
  }

  @override
  String get appLockSettingTitle => 'App lock';

  @override
  String get appLockConfigure => 'Configure';

  @override
  String get appLockSettingDescription =>
      'Fluxer asks for your PIN after it has been in the background for the time you choose. App lock applies to every account on this device.';

  @override
  String get appLockTimeoutLabel => 'Lock after';

  @override
  String get appLockTimeoutImmediately => 'Immediately';

  @override
  String get appLockTimeoutThirtySeconds => '30 seconds';

  @override
  String get appLockTimeoutOneMinute => '1 minute';

  @override
  String get appLockTimeoutFiveMinutes => '5 minutes';

  @override
  String get appLockTimeoutFifteenMinutes => '15 minutes';

  @override
  String get appLockTimeoutOneHour => '1 hour';

  @override
  String get appLockTurnOff => 'Turn off app lock';

  @override
  String get appLockTurnOffConfirmTitle => 'Turn off app lock?';

  @override
  String get appLockTurnOffConfirmBody =>
      'Fluxer will open without asking for your PIN.';

  @override
  String get appLockEnterCurrentPinTitle => 'Enter your PIN';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Enter your current $digits-digit PIN to continue.';
  }

  @override
  String get appLockSetPinTitle => 'Set a PIN';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Choose a $digits-digit PIN.';
  }

  @override
  String get appLockConfirmPinSubtitle => 'Enter the PIN again to confirm';

  @override
  String get appLockPinMismatch => 'The PINs don\'t match. Try again.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Too many attempts. Wait before trying again.';

  @override
  String get appLockUnlockTitle => 'Unlock Fluxer';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Enter your $digits-digit PIN';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Too many attempts. Try again in $time.';
  }

  @override
  String get appLockWrongPin => 'Incorrect PIN';

  @override
  String get appLockForgotPin => 'Forgot PIN? Sign out';

  @override
  String get appLockSignOutConfirmTitle => 'Sign out and turn off app lock?';

  @override
  String get appLockSignOutConfirmBody =>
      'Every account on this device will be signed out and app lock will be turned off.';

  @override
  String get appLockBiometricReason => 'Unlock Fluxer';

  @override
  String get appLockPinFieldLabel => 'PIN';

  @override
  String get appLockBiometricFailed => 'That didn\'t match. Try again.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'face unlock';

  @override
  String get appLockBiometricFingerprint => 'fingerprint';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'biometrics';

  @override
  String appLockUseBiometric(String method) {
    return 'Use $method';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Use $method or enter your PIN';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Unlock with $method';
  }

  @override
  String get appLockSetPinButton => 'Set PIN';

  @override
  String get appLockChangePinButton => 'Change PIN';

  @override
  String get appLockRowDescription => 'Require a PIN to open Fluxer';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'On. Locks after $duration in the background.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'On. Locks as soon as you leave Fluxer.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Require a PIN or $method to open Fluxer';
  }

  @override
  String get appLockBiometricSwitchHint => 'Your PIN still works too';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first or $second';
  }

  @override
  String get voiceDiagnosticsCopy => 'Copy voice diagnostics';

  @override
  String get voiceDiagnosticsCopyDescription =>
      'Share with the developers to help fix call issues';

  @override
  String get voiceDiagnosticsCopied => 'Copied voice diagnostics to clipboard';

  @override
  String get voiceDiagnosticsInCallHint => 'In a call';

  @override
  String get oxygenUpdateAvailable => 'Update available';

  @override
  String get oxygenUpdating => 'Updating…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Updating… $percent%';
  }

  @override
  String get desktopDownloadsView => 'View downloads';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString downloads in progress',
      one: '$countString download in progress',
    );
    return 'View downloads. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'Downloads';

  @override
  String get desktopDownloadsClear => 'Clear list';

  @override
  String get desktopDownloadsShowInFolder => 'Show in folder';

  @override
  String get desktopDownloadsCancel => 'Cancel download';

  @override
  String get desktopDownloadsRemove => 'Remove from list';

  @override
  String get desktopDownloadsCompleted => 'Completed';

  @override
  String get desktopDownloadsCancelled =>
      'Cancelled. The partial file was deleted.';

  @override
  String get desktopDownloadsFileMissing => 'The file was moved or deleted.';

  @override
  String get desktopDownloadsFailed => 'Failed';

  @override
  String get desktopDownloadsStarting => 'Starting';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress of $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'Download complete';

  @override
  String desktopTrayShow(String productName) {
    return 'Show $productName';
  }

  @override
  String desktopTrayHide(String productName) {
    return 'Hide $productName';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Unread messages: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Open settings';

  @override
  String get desktopTrayStatus => 'Status';

  @override
  String get desktopTrayAccounts => 'Accounts';

  @override
  String get desktopTrayMuteMic => 'Mute microphone';

  @override
  String get desktopTrayUnmuteMic => 'Unmute microphone';

  @override
  String get desktopTrayDeafen => 'Deafen';

  @override
  String get desktopTrayUndeafen => 'Undeafen';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Disconnect from $channel';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Disconnect from voice';

  @override
  String get desktopTrayCheckForUpdates => 'Check for updates';

  @override
  String desktopTrayUpdateNow(String productName) {
    return 'Update $productName now';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Copy build info';

  @override
  String desktopTrayRestart(String productName) {
    return 'Restart $productName';
  }

  @override
  String desktopTrayQuit(String productName) {
    return 'Quit $productName';
  }

  @override
  String get userSettingsNavDesktop => 'Desktop';

  @override
  String get desktopSettingsWindowSectionTitle => 'Desktop window';

  @override
  String get desktopSettingsShowTrayIcon => 'Show system tray icon';

  @override
  String get desktopSettingsShowMenuBarIcon => 'Show menu bar icon';

  @override
  String get desktopSettingsMinimizeToTray => 'Minimize to tray';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'Minimize to menu bar';

  @override
  String get desktopSettingsCloseToTray => 'Close to tray';

  @override
  String get desktopSettingsCloseToMenuBar => 'Close to menu bar';

  @override
  String get desktopSettingsLaunchAtLogin => 'Launch at login';

  @override
  String get desktopSettingsStartMinimized => 'Start minimized';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'When launched at login, start in the system tray instead of opening the window';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'When launched at login, start in the menu bar instead of opening the window';

  @override
  String get desktopSettingsRememberWindowState =>
      'Remember window size and position';

  @override
  String get desktopSettingsColoredTrayIcon => 'Use colored tray icon';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Show the full-color icon instead of a monochrome one that matches your taskbar.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'Badge the app icon for unread messages';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Linux taskbars can only show a number, so unread messages without mentions show as 1. Mentions always show their count.';

  @override
  String get desktopSettingsDarkTaskbarBadge => 'Use dark taskbar badge';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Draw the unread badge on the taskbar button in dark gray instead of red.';

  @override
  String get desktopSettingsUseNativeTitleBar => 'Use native title bar';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Takes effect after you restart the app.';

  @override
  String get desktopSettingsTrayIconColorTitle => 'Tray icon color';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Turn off the colored tray icon to choose a color here.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'Match the taskbar';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Pick white or black from the color of your taskbar or panel.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'White';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Black';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Unread messages';

  @override
  String get notificationsInAppLabel => 'Show in-app notifications';

  @override
  String get notificationsInAppDescription =>
      'Show a banner at the top of the app when a new message arrives while you\'re using it.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Double tap to open. Swipe left for the next notification.';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Enable unread message badge';

  @override
  String get keybindActionPushToTalk => 'Push to talk';

  @override
  String get keybindActionPushToMute => 'Push to mute';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Toggle voice activity / push-to-talk';

  @override
  String get keybindRecorderSemanticLabel => 'Record keybind';

  @override
  String get keybindRecorderRecording =>
      'Press a key combination or mouse button…';

  @override
  String get keybindRecorderUnassigned => 'Not assigned';

  @override
  String get keybindMouseButtonLeft => 'Left mouse button';

  @override
  String get keybindMouseButtonMiddle => 'Middle mouse button';

  @override
  String get keybindMouseButtonRight => 'Right mouse button';

  @override
  String get keybindMouseButtonBack => 'Mouse back button';

  @override
  String get keybindMouseButtonForward => 'Mouse forward button';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Mouse button $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Custom keybinds';

  @override
  String get keybindsCustomSectionDescription =>
      'Add your own keybinds. A custom keybind replaces the built-in shortcut for the same action.';

  @override
  String get keybindsAddKeybind => 'Add keybind';

  @override
  String get keybindsRemoveKeybind => 'Remove keybind';

  @override
  String get keybindsChooseAction => 'Choose an action';

  @override
  String get keybindsDisableBuiltinLabel => 'Disable built-in shortcuts';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Only your custom keybinds will work.';

  @override
  String get keybindsSyncAcrossDevicesLabel => 'Sync keybinds across devices';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Use the same custom keybinds and push-to-talk settings on every device signed in to this account.';

  @override
  String get audioAndVideoInputModeTitle => 'Input mode';

  @override
  String get audioAndVideoPushToTalkLabel => 'Push-to-talk';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Your microphone only transmits while you hold the push-to-talk key and the app is focused.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel => 'Push-to-talk keybind';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Release delay';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'How long your microphone stays on after you let go of the key.';

  @override
  String audioAndVideoReleaseDelayMilliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String audioAndVideoReleaseDelaySeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get audioAndVideoAutoActivityThresholdLabel =>
      'Auto-set activity threshold';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Turn off to choose how loud you need to be before your microphone transmits.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Activity threshold';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Your microphone transmits when your input is above this level. Use the mic test to check your levels.';

  @override
  String get audioAndVideoShowConnectionIdsLabel => 'Show connection IDs';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Show the connection ID in the voice connection panel, useful when reporting call problems.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Disable picture-in-picture popout for screen shares';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'Allow AV1 screen sharing';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'Allow H.265 (HEVC) screen sharing';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'Off by default because it may cause compatibility issues for viewers.';

  @override
  String get entranceSoundSectionTitle => 'Entrance sound';

  @override
  String get entranceSoundSectionDescription =>
      'Play a short sound for everyone when you join a voice channel.';

  @override
  String get entranceSoundUnavailable =>
      'Custom entrance sounds aren\'t available on your account.';

  @override
  String get entranceSoundLoadFailed => 'Couldn\'t load your entrance sounds.';

  @override
  String get entranceSoundUploadFailed =>
      'Couldn\'t upload that sound. Use an MP3, OGG, M4A or WAV clip up to 5.2 seconds.';

  @override
  String get entranceSoundUpdateFailed =>
      'Couldn\'t update your entrance sound.';

  @override
  String get entranceSoundTooLarge => 'That file is larger than 1 MB.';

  @override
  String get entranceSoundAppliesTo => 'Applies to';

  @override
  String get entranceSoundScopeGlobal => 'All communities and DMs';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Used by default unless a community or DM sound overrides it.';

  @override
  String get entranceSoundScopeGuilds => 'All communities';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Used in communities that do not have their own sound.';

  @override
  String get entranceSoundScopeDms => 'Direct messages';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Used for all direct-message calls.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Used only in this community.';

  @override
  String get entranceSoundNone => 'No sound';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds s';
  }

  @override
  String get entranceSoundPreview => 'Play sound';

  @override
  String get entranceSoundDelete => 'Delete from library';

  @override
  String get entranceSoundUpload => 'Upload new';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Library: $count of $max';
  }

  @override
  String get streamerModeSectionTitle => 'Streamer mode';

  @override
  String get streamerModeSectionDescription =>
      'Hide personal details and quiet the app while you stream or share your screen.';

  @override
  String get streamerModeEnableLabel => 'Enable streamer mode';

  @override
  String get streamerModeAutoEnableLabel =>
      'Automatically enable streamer mode';

  @override
  String get streamerModeAutoEnableDescription =>
      'Turns on when OBS or XSplit is running.';

  @override
  String get streamerModeHidePersonalLabel => 'Hide personal information';

  @override
  String get streamerModeHidePersonalDescription =>
      'Hides your email, profile connections and notes.';

  @override
  String get streamerModeHideInviteLinksLabel => 'Hide invite links';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Invite links are hidden but can still be copied.';

  @override
  String get streamerModeDisableSoundsLabel => 'Disable all sound effects';

  @override
  String get streamerModeDisableNotificationsLabel => 'Disable notifications';

  @override
  String get streamerModeNagbarMessage =>
      'Streamer mode is on. Personal details are hidden.';

  @override
  String get streamerModeNagbarDisable => 'Turn off';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Regional format';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Dates, times and numbers follow this format. Prices stay in the currency of your billing country.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Search formats…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage => 'Same as language';

  @override
  String get languageAndTimeRegionalFormatSystem => 'System format';

  @override
  String get languageAndTimeDateFormatTitle => 'Date format';

  @override
  String get languageAndTimeDateFormatAuto => 'Auto';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Day first';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Month first';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Couldn\'t save your format. Try again.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Send file messages in order';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Wait for earlier uploads to finish so messages with files arrive in the order you sent them.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Keep attachments when clearing an edit';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Saving an edit with no text keeps the attachments instead of doing nothing.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Double-click a message to edit or reply';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Double-click your own message to edit it, or someone else\'s to reply.';

  @override
  String get messagesMediaConvertEmoticonsLabel => 'Convert emoticons to emoji';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Turns text like :) into 🙂 when you send a message.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Spellcheck';

  @override
  String get languageAndTimeSpellcheckLabel => 'Enable spellcheck';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Underline misspelled words while you type messages.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'Require a passkey as your second factor';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Ask for a passkey after your password when you sign in.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Couldn\'t update passkey two-factor authentication.';

  @override
  String get advancedSettingShowHelpButtonLabel => 'Show help center button';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Show the question mark button at the bottom of the community list.';

  @override
  String get advancedSettingsCategoryExperimental => 'Experimental';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Hide messages from blocked users';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Blocked messages are removed from the chat instead of showing a collapsed row.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'Play GIFs in the GIF picker';

  @override
  String get guildVanityUrlTitle => 'Vanity URL';

  @override
  String get guildVanityUrlDescription =>
      'Give your community a custom invite link. Leave it empty to remove it.';

  @override
  String get guildVanityUrlHint => 'your-community';

  @override
  String get guildVanityUrlSave => 'Save';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uses',
      one: '1 use',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'Vanity URL saved.';

  @override
  String get guildVanityUrlRemoved => 'Your vanity URL has been removed.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Couldn\'t save the vanity URL. It may already be taken.';

  @override
  String get guildVanityUrlLoadFailed =>
      'Failed to load vanity URL. Try again.';

  @override
  String get guildVanityUrlTooShort =>
      'Vanity URL must be at least 2 characters long.';

  @override
  String get guildVanityUrlTooLong =>
      'Vanity URL must be no more than 32 characters long.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Vanity URL can only contain letters, numbers and hyphens between them.';

  @override
  String get operatorPassWallTitle => 'Operators\' wall';

  @override
  String get operatorPassWallShowMeLabel => 'Show me on the wall';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Send profile changes to the wall';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Add my name to the yearly Operators list';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Each yearly list goes into the notes of a Fluxer release and a file in its source code. Earlier versions and copies others made can\'t be recalled.';

  @override
  String get operatorPassLabsTitle => 'Fluxer Labs';

  @override
  String get operatorPassLabsDescription =>
      'Your pass opens #operators in Fluxer Labs, where you can talk about self-hosting, bots and the API.';

  @override
  String get operatorPassShowOperatorsLabel => 'Show #operators';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Turning this off takes away your access to #operators until you turn it on again.';

  @override
  String get operatorPassGreetingLabel => 'Welcome me in #operators';

  @override
  String get operatorPassGreetingDescription =>
      'We welcome you by name in #operators once, soon after your pass is delivered or you turn this on.';

  @override
  String get operatorPassUpdateFailed =>
      'Couldn\'t update your Operator Pass settings.';

  @override
  String get macPermissionMicrophone => 'Microphone';

  @override
  String get macPermissionCamera => 'Camera';

  @override
  String get macPermissionScreenRecording => 'Screen Recording';

  @override
  String get macPermissionInputMonitoring => 'Input Monitoring';

  @override
  String get macPermissionMicrophonePurpose => 'Lets people hear you in calls.';

  @override
  String get macPermissionCameraPurpose => 'Lets people see you on video.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Lets you share your screen or a window.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Lets push-to-talk and keybinds work in other apps.';

  @override
  String get macPermissionAllow => 'Allow';

  @override
  String get macPermissionOpenSystemSettings => 'Open System Settings';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'If macOS asks to quit and reopen $productName, choose Later.';
  }

  @override
  String get macPermissionAllowed => 'Allowed';

  @override
  String get macPermissionNotAllowed => 'Not allowed';

  @override
  String get macPermissionNotNow => 'Not now';

  @override
  String get macPermissionRelaunchToApply => 'Relaunch to apply';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'macOS permissions';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return 'Review the permissions $productName uses for voice, video, screen sharing, and keybinds.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return 'Enable $permissionName permission';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return 'Push-to-talk only works while $productName is focused until $permissionName is enabled.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Your microphone only transmits while you hold the push-to-talk key.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle =>
      'Microphone permission required';

  @override
  String get mediaPermissionBlockedCameraTitle => 'Camera permission required';

  @override
  String get mediaPermissionBlockedScreenTitle =>
      'Screen recording permission required';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName needs access to your microphone. Allow microphone access in your operating system privacy settings and restart the app.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName needs access to your camera. Allow camera access in your operating system privacy settings and restart the app.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName needs screen recording access. Allow screen recording in your operating system privacy settings and restart the app.';
  }

  @override
  String get messageAuthorMenuMention => 'Mention';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Copy webhook ID';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$emojiName reacted by $reactors';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '1 other',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first and $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items, and $last';
  }

  @override
  String get reactionTooltipViewAll => 'Click to view all reactions';

  @override
  String get emojiMenuCopyUrl => 'Copy emoji URL';

  @override
  String get emojiMenuOpenInBrowser => 'Open emoji in browser';

  @override
  String get emojiMenuCopyId => 'Copy emoji ID';

  @override
  String get stickerMenuCopyId => 'Copy sticker ID';

  @override
  String get stickerMenuCopyUrl => 'Copy sticker URL';

  @override
  String get stickerMenuOpenInBrowser => 'Open sticker in browser';

  @override
  String get emojiMenuCloneTo => 'Clone emoji to…';

  @override
  String get stickerMenuCloneTo => 'Clone sticker to…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Emoji slots full';

  @override
  String get expressionMenuStickerSlotsFull => 'Sticker slots full';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return 'Cloned :$sourceName: to $targetName';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return 'Cloned sticker $stickerName to $targetName';
  }

  @override
  String get mediaViewerDownload => 'Download media';

  @override
  String get mediaViewerRotateClockwise => 'Rotate clockwise';

  @override
  String get mediaViewerRotateCounterclockwise => 'Rotate counterclockwise';

  @override
  String get mediaViewerResetPosition => 'Reset media position';

  @override
  String get keybindActionReplyAdjacent => 'Reply to messages above or below';

  @override
  String get keybindActionEditAdjacent => 'Edit your messages above or below';

  @override
  String get keybindActionToggleEmbeds => 'Toggle embed suppression';

  @override
  String get chatMediaUrlCopied => 'URL copied to clipboard';

  @override
  String get chatMediaMoreActions => 'More media actions';

  @override
  String get chatMediaReverseImageSearch => 'Reverse image search';

  @override
  String get chatMediaCopyAttachmentId => 'Copy attachment ID';

  @override
  String get chatMessageRemoveReactions => 'Remove reactions';

  @override
  String get searchProviderDefaultHint => 'Default';

  @override
  String get searchProviderPickerWebSearchTitle => 'Pick a web search provider';

  @override
  String get searchProviderPickerReverseImageTitle =>
      'Pick a reverse image search provider';

  @override
  String get searchProviderPickerTranslationTitle =>
      'Pick a translation provider';

  @override
  String get searchProviderPickerWebSearchLabel => 'Web search provider';

  @override
  String get searchProviderPickerReverseImageLabel =>
      'Reverse image search provider';

  @override
  String get searchProviderPickerTranslationLabel => 'Translation provider';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Choose where $productName should search highlighted text. We\'ll remember your pick. You can change it or add your own provider later in $settingsPath.';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Choose where $productName should send images for reverse image search. We\'ll remember your pick. You can change it or add your own provider later in $settingsPath.';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Choose where $productName should send highlighted text for translation. We\'ll remember your pick. You can change it or add your own provider later in $settingsPath.';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => 'Search';

  @override
  String get chatMessageCopySelection => 'Copy';

  @override
  String get chatMessageSearchWeb => 'Search the web';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Copy image',
      'gif': 'Copy GIF',
      'gifv': 'Copy GIF',
      'video': 'Copy video',
      'audio': 'Copy audio',
      'file': 'Copy link',
      'other': 'Copy media',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Copy image link',
      'gif': 'Copy GIF link',
      'gifv': 'Copy GIF link',
      'video': 'Copy video link',
      'audio': 'Copy audio link',
      'file': 'Copy file link',
      'other': 'Copy link',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Open image link',
      'gif': 'Open GIF link',
      'gifv': 'Open GIF link',
      'video': 'Open video link',
      'audio': 'Open audio link',
      'file': 'Open file link',
      'other': 'Open link',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Download image',
      'gif': 'Download GIF',
      'gifv': 'Download GIF',
      'video': 'Download video',
      'audio': 'Download audio',
      'file': 'Download file',
      'other': 'Download media',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return 'Press $shortcut to react';
  }

  @override
  String get railMenuMarkAllDmsRead => 'Mark all DMs as read';

  @override
  String get railMenuShowInlineDmList => 'Show inline DM list';

  @override
  String get railMenuCollapseInlineDmList => 'Collapse inline DM list';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Show unread DM count when collapsed';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Show incoming friend request count';

  @override
  String get railMenuMarkAllCommunitiesRead => 'Mark all communities as read';

  @override
  String get railMenuMuteDms => 'Mute DMs';

  @override
  String get railMenuUnmuteDms => 'Unmute DMs';

  @override
  String get railMenuDmNotificationSettings => 'DM notification settings';

  @override
  String get railMenuDmPrivacySettings => 'DM privacy settings';

  @override
  String get railMenuIncomingCallsNobody => 'Incoming calls: nobody';

  @override
  String get railMenuIncomingCallsFriendsOnly => 'Incoming calls: friends only';

  @override
  String get railMenuIncomingCallsEveryone => 'Incoming calls: everyone';

  @override
  String get railMenuGroupChatAddsNobody => 'Group chat adds: nobody';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Group chat adds: friends only';

  @override
  String get railMenuGroupChatAddsEveryone => 'Group chat adds: everyone';

  @override
  String get railMenuHideHelpButton => 'Hide help center button';

  @override
  String get channelHeaderShowMembers => 'Show members';

  @override
  String get channelHeaderHideMembers => 'Hide members';

  @override
  String get channelHeaderMembersUnavailable =>
      'Member list unavailable at this screen width';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Escape to $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Enter to $action';
  }

  @override
  String get chatInlineEditCancelAction => 'cancel';

  @override
  String get chatInlineEditSaveAction => 'save';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return 'Jump to the message from $authorName';
  }

  @override
  String get composerPlusMenuOpen => 'Open menu';

  @override
  String get composerPlusUploadFile => 'Upload file';

  @override
  String get composerPlusUploadAsFile => 'Upload your message as a file';

  @override
  String get composerPlusSendGift => 'Send gift';

  @override
  String get composerPlusSendVoiceMessage => 'Send voice message';

  @override
  String get composerPlusCustomize => 'Customize';

  @override
  String get composerPlusCannotUploadFiles =>
      'You can\'t upload files in this channel.';

  @override
  String get composerPendingStickerRemove => 'Remove sticker';

  @override
  String uploadDropTitle(String destination) {
    return 'Upload to $destination';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Upload directly to $destination';
  }

  @override
  String get uploadDropDescription =>
      'You can add comments before uploading. Hold Shift to upload directly.';

  @override
  String get uploadDropDirectDescription =>
      'Files will be sent immediately without preview.';

  @override
  String get uploadDropSlowmodeDescription =>
      'You can add comments before uploading. Direct upload is disabled during slowmode.';

  @override
  String get uploadDropDirectActive => 'Direct upload active';

  @override
  String get uploadDropHoldHint => 'Hold for instant upload';

  @override
  String get userMenuViewProfile => 'View profile';

  @override
  String get userMenuMention => 'Mention';

  @override
  String get userMenuMessage => 'Message';

  @override
  String get userMenuStartVoiceCall => 'Start voice call';

  @override
  String get userMenuAddNote => 'Add note';

  @override
  String get userMenuChangeFriendNickname => 'Change friend nickname';

  @override
  String get userMenuInviteToCommunity => 'Invite to community';

  @override
  String get userMenuAddFriend => 'Add friend';

  @override
  String get userMenuFriendRequestSent => 'Friend request sent';

  @override
  String get userMenuAcceptFriendRequest => 'Accept friend request';

  @override
  String get userMenuIgnoreFriendRequest => 'Ignore friend request';

  @override
  String get userMenuCancelFriendRequest => 'Cancel friend request';

  @override
  String get userMenuRemoveFriend => 'Remove friend';

  @override
  String get userMenuReportMessage => 'Report message';

  @override
  String get userMenuReportProfile => 'Report profile';

  @override
  String get userMenuBlock => 'Block';

  @override
  String get userMenuUnblock => 'Unblock';

  @override
  String get userMenuRemoveFromThread => 'Remove from thread';

  @override
  String get userMenuDebugUser => 'Debug user';

  @override
  String get userMenuDebugMember => 'Debug member';

  @override
  String get userMenuCopyUserId => 'Copy user ID';

  @override
  String get confirmShiftSkipTipLabel => 'Pro tip:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Hold $key while choosing this action to skip this confirmation.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => 'Copy role ID';

  @override
  String get roleMenuDuplicate => 'Duplicate role';

  @override
  String roleDuplicateName(String name) {
    return '$name copy';
  }

  @override
  String get userProfileEditNoteLabel => 'Edit note';

  @override
  String get userProfileLimitedNotice =>
      'This user has limited their profile. Some details are hidden from people who aren\'t their friends.';

  @override
  String get userProfileVoiceInVoice => 'In voice';

  @override
  String get userProfileVoiceStreaming => 'Streaming';

  @override
  String get userProfileVoiceJoin => 'Join voice';

  @override
  String get userProfileVoiceOpen => 'Open voice';

  @override
  String get userProfileVoiceActivityCall => 'Call';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'And $count other calls',
      one: 'And 1 other call',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Copy avatar URL';

  @override
  String get userProfileOpenAvatar => 'Open avatar in browser';

  @override
  String get userProfileReverseSearchAvatar => 'Reverse search avatar';

  @override
  String get userProfileCopyBannerUrl => 'Copy banner URL';

  @override
  String get userProfileOpenBanner => 'Open banner in browser';

  @override
  String get userProfileReverseSearchBanner => 'Reverse search banner';

  @override
  String get userProfileTabOverview => 'Overview';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Mutual groups ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Mutual places ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'No preview yet';

  @override
  String get userProfileVoiceWatching => 'Watching';

  @override
  String get userProfileVoiceCannotJoin => 'You can\'t join this voice channel';

  @override
  String get userProfileNotePlaceholder => 'Click to add a note';

  @override
  String get userProfileMutualPlacesTitle => 'Mutual places';

  @override
  String get userProfileMutualGroupsTitle => 'Mutual groups';

  @override
  String get keybindCheatsheetSearch => 'Search keybinds';

  @override
  String get keybindCheatsheetEmpty => 'No keybinds found';

  @override
  String get keybindCheatsheetTitle => 'Keybinds';

  @override
  String get keybindSectionAccounts => 'Accounts';

  @override
  String get keybindActionSwitchVoiceChannel => 'Switch voice channel';

  @override
  String get keybindActionToggleDownloads => 'Toggle the downloads panel';

  @override
  String get keybindActionOpenAccountSwitcher => 'Open account switcher';

  @override
  String get keybindActionSwitchAccountNext => 'Switch to next account';

  @override
  String get keybindActionSwitchAccountPrevious => 'Switch to previous account';

  @override
  String get keybindActionSwitchAccountRecent => 'Switch back to last account';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Jump to newest mention on another account';

  @override
  String get keybindActionSearchOtherAccounts => 'Search other accounts';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return 'Switch to account $slot';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'No new mentions on your other accounts.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Other accounts';

  @override
  String get quickSwitcherSearchingAllUsers => 'Searching all users';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return 'Searching users in $communityName';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$accountName on $host';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Session expired';

  @override
  String get quickSwitcherSectionPreviousChannels => 'Previous channels';

  @override
  String get quickSwitcherSectionUnreadChannels => 'Unread channels';

  @override
  String get quickSwitcherSearchingTextChannels => 'Searching text channels';

  @override
  String get quickSwitcherSearchingVoiceChannels => 'Searching voice channels';

  @override
  String get quickSwitcherSearchingCommunities => 'Searching communities';

  @override
  String get quickSwitcherGoToMessage => 'Go to message';

  @override
  String get quickSwitcherOpenLink => 'Open link';

  @override
  String get quickSwitcherSearchingPeople => 'Searching for people...';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return 'Autocomplete suggestion for $query: $label, $position of $count';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return 'Autocomplete suggestion: $label, $position of $count';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '$position of $count';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty =>
      'Your recent channels show up here';

  @override
  String get quickSwitcherNoOtherAccounts => 'No other accounts are signed in';

  @override
  String get keybindsMoreOptions => 'More keybind options';

  @override
  String get keybindsCustomOptions => 'Custom keybind options';

  @override
  String get keybindsSetCustom => 'Set custom keybind';

  @override
  String keybindsSetCustomFor(String label) {
    return 'Set custom keybind for \"$label\"';
  }

  @override
  String get keybindsDisableBuiltin => 'Disable built-in keybind';

  @override
  String get keybindsReEnableBuiltin => 'Re-enable built-in keybind';

  @override
  String get keybindsResetToBuiltin => 'Reset to built-in';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return 'Reset \"$label\" to built-in';
  }

  @override
  String get keybindsAddAnotherCustom => 'Add another custom keybind';

  @override
  String get keybindsGlobalKeybind => 'Global keybind';

  @override
  String get keybindsDeleteKeybind => 'Delete keybind';

  @override
  String get keybindsResetToDefaults => 'Reset to defaults';

  @override
  String get keybindsResetAllTitle => 'Reset all keybinds?';

  @override
  String get keybindsResetAllDescription =>
      'This removes every custom keybind and re-enables all built-in keybinds. This cannot be undone.';

  @override
  String keybindsConflictsWith(String label) {
    return 'Conflicts with $label';
  }

  @override
  String get keybindsUnassignedAction => '(unassigned)';

  @override
  String get keybindsNoCustomYet => 'No custom keybinds yet.';

  @override
  String get keybindsNoCustomMatch => 'No custom keybinds match that search.';

  @override
  String get keybindsNoDefaultsMatch => 'No keybinds match that search.';

  @override
  String get keybindsChipOverridden => 'Overridden';

  @override
  String get keybindsChipDisabled => 'Disabled';

  @override
  String get keybindsChipUnassigned => 'Unassigned';

  @override
  String get keybindsPausedWhileRecording =>
      'Keybinds are paused while recording.';

  @override
  String get keybindRecorderClear => 'Clear keybind';

  @override
  String get keybindsChooseActionHint => 'Choose an action.';

  @override
  String get accountSwitcherSlotHint => 'Press 1 to 9 to switch directly.';

  @override
  String get accountSwitcherOpenHint => 'Open this anytime with';

  @override
  String get accountSwitcherManageHint =>
      'Choose an account to manage it, or drag accounts to reorder them.';

  @override
  String get accountSwitcherDone => 'Done';

  @override
  String get accountSwitcherCurrentAccount => 'Current account';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return 'Press $slot';
  }

  @override
  String get accountSwitcherMoveLeft => 'Move left';

  @override
  String get accountSwitcherMoveRight => 'Move right';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return 'Moved $displayName to position $position of $count';
  }

  @override
  String get accountSwitcherSearch => 'Search accounts';

  @override
  String accountSwitcherNoMatches(String query) {
    return 'No accounts match \"$query\".';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return 'Push to talk is on. Hold $pushToTalkHint to speak.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      'Push-to-talk is on. Hold your push-to-talk key to speak.';

  @override
  String get voiceMutedByModerators => 'Muted by moderators';

  @override
  String get voiceDeafenedByModerators => 'Deafened by moderators';

  @override
  String get voiceNoSpeakPermission => 'You can\'t speak in this channel';

  @override
  String get voiceMenuInputProfile => 'Input profile';

  @override
  String get voiceMicrophoneMode => 'Mic mode';

  @override
  String get voiceMicrophoneModeStandard => 'Standard';

  @override
  String get voiceMicrophoneModeVoiceIsolation => 'Voice Isolation';

  @override
  String get voiceMicrophoneModeWideSpectrum => 'Wide Spectrum';

  @override
  String get voiceMicrophoneBlocked =>
      'Your phone is blocking your microphone. Check your phone\'s microphone access, or close other apps that use it.';

  @override
  String get voiceMutedSpeech =>
      'You\'re talking, but your microphone is muted.';

  @override
  String get voiceMenuInputLevel => 'Input level';

  @override
  String get voiceMenuVideoSettings => 'Video settings';

  @override
  String get voiceMenuPreviewCamera => 'Preview camera';

  @override
  String get voiceMenuShowMyScreenShare => 'Show my screen share';

  @override
  String get voiceMenuVoiceRegionFailed => 'Couldn\'t change the voice region.';

  @override
  String get voiceMenuMoveTo => 'Move to…';

  @override
  String get voiceMenuSwitchTo => 'Switch to…';

  @override
  String get voiceMenuMuteEntranceSound => 'Mute entrance sound';

  @override
  String get voiceMenuEntranceSoundVolume => 'Entrance sound volume';

  @override
  String get voiceMenuDisableVideoLocally => 'Disable video locally';

  @override
  String get voiceMenuShowNonVideoParticipants => 'Show non-video participants';

  @override
  String voiceMenuDevices(int count) {
    return 'Devices ($count)';
  }

  @override
  String get voiceMenuThisDevice => 'This device';

  @override
  String get voiceMenuDesktopDevice => 'Desktop';

  @override
  String get voiceMenuMobileDevice => 'Mobile';

  @override
  String get voiceMenuMuteDevice => 'Mute device';

  @override
  String get voiceMenuDeafenDevice => 'Deafen device';

  @override
  String get voiceMenuTurnOffDeviceCamera => 'Turn off device camera';

  @override
  String get voiceMenuTurnOffDeviceStream => 'Turn off device stream';

  @override
  String get voiceMenuDisconnectDevice => 'Disconnect device';

  @override
  String get voiceMenuCopyDeviceId => 'Copy device ID';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expand $count other devices',
      one: 'Expand 1 other device',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => 'Collapse devices';

  @override
  String get voiceStreamDoubleClickTip =>
      'Double-click someone to watch their stream.';

  @override
  String get voicePipResize => 'Resize picture-in-picture';

  @override
  String get voicePipDisableScreenSharePopouts =>
      'Disable screen share picture-in-picture popouts';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      'Disable screen share picture-in-picture popouts?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return 'This will stop screen share picture-in-picture popouts from opening automatically. You can turn them back on in $settingsPath.';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm => 'Disable popouts';

  @override
  String get voiceScreenShareShareAudio => 'Share audio';

  @override
  String get voiceScreenSharePreviewsEnabled =>
      'Screen share previews are enabled.';

  @override
  String get voiceScreenSharePreviewsDisabled =>
      'Screen share previews are disabled.';

  @override
  String get voiceScreenSharePreviewsDisable => 'Disable';

  @override
  String get voiceScreenSharePreviewsEnable => 'Enable';

  @override
  String get voiceScreenSharePreviewsLearnMore =>
      'Learn about screen share previews';

  @override
  String get voiceScreenSharePreviewsTitle => 'Screen share previews';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Upload preview frames for screen shares.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'When previews are enabled, $productName uploads occasional JPEG frames from your screen share so people with permission to connect to this voice channel can see a thumbnail before they watch.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'When previews are enabled, $productName uploads occasional JPEG frames from your screen share so other people in this group DM can see a thumbnail before they watch.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'When previews are enabled, $productName uploads occasional JPEG frames from your screen share so the other person in this DM can see a thumbnail before they watch.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Preview images are stored by $productName temporarily for delivery and are not end-to-end encrypted. People still need permission to connect, but they do not need to be actively watching your stream.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Preview images are stored by $productName temporarily for delivery and are not end-to-end encrypted. People in this group DM do not need to be actively watching your stream to see the thumbnail.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Preview images are stored by $productName temporarily for delivery and are not end-to-end encrypted. Disable previews if you do not want screen-share frames uploaded for thumbnails.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'Disabling previews stops future preview uploads. Existing preview images may remain visible until the stream ends or the preview refreshes.';

  @override
  String get stageAudienceHeading => 'Listening';

  @override
  String get stageNotStarted => 'This stage hasn\'t started yet';

  @override
  String get stageEnded => 'This stage has ended';

  @override
  String get stageJoin => 'Join';

  @override
  String get stageStart => 'Go live';

  @override
  String get stageEnd => 'End stage';

  @override
  String get stageEndConfirmTitle => 'End the stage?';

  @override
  String get stageEndConfirmBody => 'Everyone in the stage is disconnected.';

  @override
  String get stageEditTopic => 'Change the topic';

  @override
  String get stageTopicLabel => 'Topic';

  @override
  String get stageTopicPlaceholder => 'Ask me anything about the next update';

  @override
  String get stageTopicRequired => 'The topic cannot be empty.';

  @override
  String stageTopicTooLong(int max) {
    return 'Keep the topic to $max characters or fewer.';
  }

  @override
  String get stageNotifyEveryone => 'Mention everyone in this community';

  @override
  String get stageNotifyEveryoneDescription =>
      'They get a notification when you go live.';

  @override
  String get stageSaveTopic => 'Save';

  @override
  String get stageRequestToSpeak => 'Raise hand';

  @override
  String get stageCancelRequest => 'Lower hand';

  @override
  String get stageMoveToAudience => 'Move to listeners';

  @override
  String get stageInviteToSpeak => 'Ask to go on stage';

  @override
  String get stageCancelInvite => 'Cancel invite';

  @override
  String get stageDismissRequest => 'Dismiss';

  @override
  String get stageInvitedStatus => 'Invited to speak';

  @override
  String get stageSpeakersFull => 'The stage is full.';

  @override
  String get stageRequestQueueFull =>
      'Too many people are asking to speak right now.';

  @override
  String get stageNotLive => 'This stage isn\'t live.';

  @override
  String get stageUnavailable =>
      'Stages aren\'t available in this community right now.';

  @override
  String get stageNotInStage => 'This member isn\'t in the stage anymore.';

  @override
  String get stageRequestClock =>
      'Your device\'s clock is set too far ahead. Check its date and time, then raise your hand again.';

  @override
  String get stageJoinFull =>
      'This stage is full right now. Try again in a little while.';

  @override
  String get stageJoinClientUnsupported =>
      'This stage can\'t be joined from this connection yet. Restart Fluxer and try again.';

  @override
  String get channelTypeStage => 'Stage';

  @override
  String get stageChannelLabel => 'Stage channel';

  @override
  String get createChannelTypeStageDescription =>
      'Host talks and events for a large audience';

  @override
  String get channelA11yStageKind => 'stage channel';

  @override
  String get channelA11yStageLive => 'live';

  @override
  String duplicateChannelStageHelper(String channel) {
    return 'The new stage channel will reuse the permissions, participant limit, and bitrate from $channel.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username started the stage $topic.';
  }

  @override
  String systemStageStarted(String username) {
    return '$username started the stage.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username ended the stage.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username ended the stage $topic.';
  }

  @override
  String get systemStageEndedAutomatically => 'The stage ended.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return 'The stage $topic ended.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username is now on stage.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username raised a hand.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username changed the stage topic to $topic.';
  }

  @override
  String get permissionRequestToSpeak => 'Request to speak';

  @override
  String get permissionRequestToSpeakDescription =>
      'Ask to speak in stage channels. Stage moderators decide who becomes a speaker.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      'Ask to speak in this stage. Stage moderators decide who becomes a speaker.';

  @override
  String get permissionModerateStage => 'Moderate stage';

  @override
  String get permissionModerateStageDescription =>
      'Lets members invite speakers, move speakers back to the audience, change the topic and start or end the stage in stage channels. Does not let them edit or delete channels.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Lets members invite speakers, move speakers back to the audience, change the topic and start or end this stage. Does not let them edit or delete the channel.';

  @override
  String get permissionCategoryStage => 'Stage';

  @override
  String get auditLogActionStageInstanceCreate => 'Stage started';

  @override
  String get auditLogActionStageInstanceUpdate => 'Stage updated';

  @override
  String get auditLogActionStageInstanceDelete => 'Stage ended';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor started the stage in $channel.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor updated the stage in $channel.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor ended the stage in $channel.';
  }

  @override
  String get stageJoinAsSpeaker => 'Join as speaker';

  @override
  String get stageJoinAsAudience => 'Join as audience';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString listening',
      one: '$countString listening',
      zero: 'Nobody is listening yet',
    );
    return '$_temp0';
  }

  @override
  String stageSpeakingCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString on stage',
      one: '$countString on stage',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'On stage';

  @override
  String get stageNobodySpeaking => 'Nobody is on stage.';

  @override
  String get stageNobodyListening => 'Nobody is listening yet';

  @override
  String get stageWaitingToStart => 'Waiting for the stage to start.';

  @override
  String get stageEndedEmpty => 'This stage has ended.';

  @override
  String stageOneSpeaking(String name) {
    return '$name is speaking';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return '$first and $second are speaking';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString others',
      one: '$countString other',
    );
    return '$first, $second and $_temp0 are speaking';
  }

  @override
  String get stageSpeakOnStage => 'Go on stage';

  @override
  String get stageAcceptInvite => 'Go on stage';

  @override
  String get stageDeclineInvite => 'Keep listening';

  @override
  String get stageMute => 'Mute stage';

  @override
  String get stageUnmute => 'Unmute stage';

  @override
  String get stageMoreOptions => 'More stage options';

  @override
  String get stageRoleListening => 'Listening';

  @override
  String get stageRoleHandRaised => 'Hand raised';

  @override
  String get stageRoleSpeaker => 'Speaker';

  @override
  String get stageRequestsToSpeak => 'Raised hands';

  @override
  String get stageNoRequests => 'No requests yet';

  @override
  String get stageNoRequestsDescription =>
      'When a listener raises a hand, they show up here.';

  @override
  String get stageAllowRequests => 'Let anyone raise a hand';

  @override
  String get stageShowRequests => 'Show requests';

  @override
  String get stageHideRequests => 'Hide requests';

  @override
  String get stageInviteSent => 'Invite sent';

  @override
  String get stageRaiseHandDisabled => 'Raising your hand is turned off';

  @override
  String get stageLeaveTheStage => 'Leave the stage';

  @override
  String get stageEndForEveryone => 'End stage for everyone';

  @override
  String get stageEndConfirmStayBody =>
      'Everyone on stage goes back to listening and nobody is disconnected.';

  @override
  String get stageEndTooTitle => 'Do you want to also end the stage?';

  @override
  String get stageEndTooBody => 'You\'re the last moderator on stage.';

  @override
  String get stageJustDisconnect => 'No, just disconnect';

  @override
  String get stageDisconnectAndEnd => 'Disconnect and end';

  @override
  String get stageInvitedNotice => 'A moderator wants you on stage';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, asked to go on stage';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, hand raised';
  }

  @override
  String get stageModeratorsOnlyLine => 'Only stage moderators can see this.';

  @override
  String get stageDismissMessage => 'Dismiss message';

  @override
  String stageCollapseSection(String section) {
    return 'Collapse $section';
  }

  @override
  String stageExpandSection(String section) {
    return 'Expand $section';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return 'A moderator wants you on stage in $channel to talk about $topic.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return 'A moderator wants you on stage in $channel.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'A moderator moved you back to listening.';

  @override
  String get stageStartDescription => 'Everyone can listen once it is live.';

  @override
  String get stageJoinWithoutStarting => 'Mic check first';

  @override
  String get stageJoinWithoutStartingDescription => 'Join without going live.';

  @override
  String get stageJoinAndWait => 'You can join now and wait.';

  @override
  String get stageResizeChat => 'Resize chat';

  @override
  String get stageChat => 'Chat';

  @override
  String get stageFullScreen => 'Full screen';

  @override
  String get stageExitFullScreen => 'Exit full screen';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, on stage';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, on stage, muted';
  }

  @override
  String get stageModerator => 'Stage moderator';

  @override
  String get stageLiveNow => 'This stage is live';

  @override
  String get stageListenIn => 'Listen in';

  @override
  String get stageLiveCardDismiss => 'Hide this stage';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString others',
      one: '$countString other',
    );
    return '$name and $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name is on stage.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString people are on stage.',
      one: '$countString person is on stage.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => 'Invite';

  @override
  String get stageInAStage => 'In a stage';

  @override
  String get stageOpen => 'Open stage';

  @override
  String get stageCantJoin => 'You can\'t join this stage';

  @override
  String get stageJoinConfirmBody => 'Join this stage as a listener?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You\'re already in this stage on $countString other devices. What would you like to do?',
      one:
          'You\'re already in this stage on $countString other device. What would you like to do?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'You\'re already using all $limit allowed connections for this stage. Switch to this device or cancel.',
      one:
          'You\'re already in this stage on another device. Switch to this device or cancel.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => 'recording';

  @override
  String a11yMoreOptionsFor(String name) {
    return 'More options for $name';
  }

  @override
  String get a11yMoreOptions => 'More options';

  @override
  String get a11yOpensMenu => 'Opens a menu';

  @override
  String get channelA11yTextKind => 'text channel';

  @override
  String get channelA11yVoiceKind => 'voice channel';

  @override
  String get channelA11yAnnouncementKind => 'announcement channel';

  @override
  String get channelA11yForumKind => 'forum';

  @override
  String get channelA11yMediaKind => 'media channel';

  @override
  String get channelA11yLinkKind => 'link';

  @override
  String get channelA11yThreadKind => 'thread';

  @override
  String get channelA11yPrivateThreadKind => 'private thread';

  @override
  String get channelA11yAgeRestricted => 'age-restricted';

  @override
  String get channelA11yPrivate => 'private';

  @override
  String get channelA11yCannotConnect => 'you can\'t connect';

  @override
  String get channelA11yEncrypted => 'end-to-end encrypted';

  @override
  String get channelA11yTyping => 'someone is typing';

  @override
  String get channelA11yConnected => 'you\'re connected';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString people in voice',
      one: '1 person in voice',
    );
    return '$_temp0';
  }

  @override
  String channelA11yVoiceCountWithLimit(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString of $limitString people in voice';
  }

  @override
  String get a11yPopup => 'Popup';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString people in stage',
      one: '1 person in stage',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => 'camera on';

  @override
  String get messageA11yEdited => 'edited';

  @override
  String get messageA11yPinned => 'pinned';

  @override
  String get messageA11ySilent => 'silent';

  @override
  String messageA11yReactions(String list) {
    return 'reactions: $list';
  }

  @override
  String messageA11yReactionItem(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$emoji $countString';
  }

  @override
  String messageA11yOpenLink(String target) {
    return 'Open link: $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return 'View $name\'s profile';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString more messages loaded',
      one: '1 more message loaded',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return 'Messages from $date';
  }

  @override
  String get settingsA11yColorHue => 'Hue';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString degrees';
  }

  @override
  String get settingsA11yColorArea => 'Saturation and brightness';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return 'Saturation $saturationString%, brightness $brightnessString%';
  }

  @override
  String get settingsA11yColorBrighter => 'Increase brightness';

  @override
  String get settingsA11yColorDarker => 'Decrease brightness';

  @override
  String get pickerA11ySkinToneDefault => 'Default skin tone';

  @override
  String get pickerA11ySkinToneLight => 'Light skin tone';

  @override
  String get pickerA11ySkinToneMediumLight => 'Medium-light skin tone';

  @override
  String get pickerA11ySkinToneMedium => 'Medium skin tone';

  @override
  String get pickerA11ySkinToneMediumDark => 'Medium-dark skin tone';

  @override
  String get pickerA11ySkinToneDark => 'Dark skin tone';

  @override
  String get pickerA11ySkinTone => 'Skin tone';

  @override
  String get pickerA11yEmojiPicker => 'Emoji picker';

  @override
  String pickerA11yReactWith(String emoji) {
    return 'React with $emoji';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return 'Remove sticker $name';
  }

  @override
  String get pickerA11yExpand => 'Expand';

  @override
  String get pickerA11yCollapse => 'Collapse';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, favorite';
  }

  @override
  String pickerA11yGalleryPhoto(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Photo, $positionString of $totalString';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Video, $positionString of $totalString';
  }

  @override
  String pickerA11yGalleryVideoDuration(
    String duration,
    int position,
    int total,
  ) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Video, $duration, $positionString of $totalString';
  }

  @override
  String get navA11yCommunityOptionsHint => 'Opens community options';

  @override
  String composerA11yUploading(String filename) {
    return 'Uploading $filename';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return '$filename uploaded';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return 'Upload failed: $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get composerA11yEditingMessage => 'Editing message';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString suggestions',
      one: '1 suggestion',
      zero: 'No suggestions',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => 'Record voice message';

  @override
  String get composerA11yRecordVoiceMessageHint =>
      'Starts a hands-free recording';

  @override
  String get voiceA11yAnnounceConnecting => 'Connecting to voice';

  @override
  String get voiceA11yAnnouncePoorConnection => 'Poor connection';

  @override
  String get voiceA11yAnnounceConnectionRecovered => 'Connection improved';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name turned on their camera';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name turned off their camera';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name started sharing their screen';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name stopped sharing their screen';
  }

  @override
  String get voiceA11yAnnounceDeafened => 'Deafened';

  @override
  String get voiceA11yAnnounceUndeafened => 'Undeafened';

  @override
  String get stageA11yNowSpeaker => 'You\'re now a speaker';

  @override
  String get stageA11yNowAudience => 'You\'re now in the audience';

  @override
  String get stageA11yHandLowered => 'Hand lowered';

  @override
  String get stageA11yRequestDeclined => 'Your request to speak was declined';

  @override
  String get stageA11yInviteDeclined => 'Invite declined';

  @override
  String get stageA11yInviteWithdrawn => 'Your invite to speak was withdrawn';

  @override
  String stageA11yLive(String topic) {
    return 'The stage is live: $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return 'Stage topic changed to $topic';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name raised their hand';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString people raised their hand',
      one: '$countString person raised their hand',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return 'Invite sent to $name';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return '$name moved to the audience';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return 'Invite $name to speak';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return 'Move $name to audience';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return 'Cancel $name\'s invite';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return 'Dismiss $name\'s request';
  }

  @override
  String get stageA11yYou => 'you';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, live';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, live stage';
  }

  @override
  String get stageA11yLoadingListeners => 'Loading listeners';

  @override
  String get stageA11yDismissInvite => 'Dismiss invite';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return 'This stage is live, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => 'The stage is live';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => 'Move up';

  @override
  String get settingsA11yMoveDown => 'Move down';

  @override
  String get messageA11yReadSpoilers => 'Read spoilers';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pending friend requests',
      one: '1 pending friend request',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => 'pinned';

  @override
  String get navA11yBotTag => 'bot';

  @override
  String get navA11yKindUser => 'user';

  @override
  String get navA11yKindGroupDm => 'group message';

  @override
  String get navA11yKindCommunity => 'community';

  @override
  String get navA11yKindAccount => 'account';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => 'Locked';

  @override
  String get settingsA11yShowPresets => 'Show presets';

  @override
  String get settingsA11yLevelSilent => 'Silent';

  @override
  String get settingsA11yLevelLow => 'Low';

  @override
  String get settingsA11yLevelMedium => 'Medium';

  @override
  String get settingsA11yLevelHigh => 'High';

  @override
  String get voiceA11yConnectionGood => 'good';

  @override
  String get voiceA11yConnectionFair => 'fair';

  @override
  String get voiceA11yConnectionPoor => 'poor';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return 'Connection: $quality, $latencyString ms';
  }

  @override
  String voiceA11yPageOf(int page, int count) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Page $pageString of $countString';
  }

  @override
  String get voiceA11yStageMediaBlocked =>
      'Not available on this stage right now';

  @override
  String get voiceControlVideoNoPermission =>
      'You can\'t turn on your camera in this channel';

  @override
  String get voiceControlScreenShareNoPermission =>
      'You can\'t share your screen in this channel';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return 'Record keybind for $action';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return 'Clear keybind for $action';
  }

  @override
  String get settingsA11yKeybindEnabled => 'Keybind enabled';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return '$action keybind enabled';
  }

  @override
  String get settingsA11yExpressionName => 'Name';

  @override
  String settingsA11yRename(String name) {
    return 'Rename $name';
  }

  @override
  String get voiceA11yPipMoveTopLeft => 'Move to top left';

  @override
  String get voiceA11yPipMoveTopRight => 'Move to top right';

  @override
  String get voiceA11yPipMoveBottomLeft => 'Move to bottom left';

  @override
  String get voiceA11yPipMoveBottomRight => 'Move to bottom right';

  @override
  String voiceA11yScreenOf(String name) {
    return '$name\'s screen';
  }

  @override
  String settingsA11yPercent(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString%';
  }

  @override
  String settingsA11ySoundVolume(String sound) {
    return '$sound volume';
  }

  @override
  String get voiceA11yYou => 'you';

  @override
  String get voiceA11yCameraOn => 'camera on';

  @override
  String get voiceA11ySharingScreen => 'sharing screen';

  @override
  String get voiceA11yFocused => 'focused';

  @override
  String get voiceA11yMuteStream => 'Mute stream';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return 'Mute $name\'s stream';
  }

  @override
  String get settingsWallpaperPresetSlate => 'Slate';

  @override
  String get settingsWallpaperPresetNavy => 'Navy';

  @override
  String get settingsWallpaperPresetForest => 'Forest';

  @override
  String get settingsWallpaperPresetBurgundy => 'Burgundy';

  @override
  String get settingsWallpaperPresetPlum => 'Plum';

  @override
  String get settingsWallpaperPresetTeal => 'Teal';

  @override
  String get settingsWallpaperPresetCharcoal => 'Charcoal';

  @override
  String get settingsWallpaperPresetIndigo => 'Indigo';

  @override
  String get settingsWallpaperPresetDusk => 'Dusk';

  @override
  String get settingsWallpaperPresetOcean => 'Ocean';

  @override
  String get settingsWallpaperPresetEmber => 'Ember';

  @override
  String get settingsWallpaperPresetAurora => 'Aurora';

  @override
  String get settingsWallpaperPresetMidnight => 'Midnight';

  @override
  String get settingsWallpaperPresetGrape => 'Grape';

  @override
  String get navA11yMoveUp => 'Move up';

  @override
  String get navA11yMoveDown => 'Move down';

  @override
  String get navA11yAddToFolder => 'Add to folder…';

  @override
  String get navA11yChooseFolder => 'Choose a folder';

  @override
  String get navA11yRemoveFromFolder => 'Remove from folder';

  @override
  String get navA11yFolder => 'folder';

  @override
  String get navA11yFolderContainsCurrent => 'contains the current community';

  @override
  String get navA11yInvitesPaused => 'invites paused';

  @override
  String get navA11yGuildVoiceActive => 'people in voice';

  @override
  String get navA11yGuildStreaming => 'someone is streaming';

  @override
  String get navA11yGuildVideoActive => 'video on';

  @override
  String get navA11yGuildStageLive => 'stage live';

  @override
  String get navA11yUnreadMentions => 'mentions';

  @override
  String get navA11yJumpToUnreadAbove => 'Jumps to the unread item above';

  @override
  String get navA11yJumpToUnreadBelow => 'Jumps to the unread item below';

  @override
  String get navA11yShowChat => 'Show chat';

  @override
  String get navA11yWindowMinimize => 'Minimize';

  @override
  String get navA11yWindowMaximize => 'Maximize';

  @override
  String get navA11yWindowRestore => 'Restore';

  @override
  String get navA11yFilterActive => 'filtered';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Page $pageString';
  }

  @override
  String get navA11yMorePages => 'More pages';

  @override
  String get navA11yViewFullProfile => 'Opens full profile';

  @override
  String get navA11yProfileBanner => 'Profile banner';

  @override
  String get navA11ySignInPage => 'Sign-in page';

  @override
  String get navA11yAllPermissions => 'All permissions';

  @override
  String get uiA11yEightCharacterCodeHint => '8-character code';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String mediaA11ySeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$position of $duration';
  }

  @override
  String get mediaA11ySeekBar => 'Playback position';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return 'Play video: $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, image $positionString of $totalString';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, video $positionString of $totalString';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString reactions',
      one: '1 reaction',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => 'Show who reacted';

  @override
  String get chatA11ySpoilerRevealed => 'Spoiler revealed';

  @override
  String get chatA11ySpoilerHidden => 'Spoiler, hidden';

  @override
  String get mediaA11yEmbedImage => 'Image';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return 'Image: $title';
  }

  @override
  String get uiA11yShowDetails => 'Show details';

  @override
  String uiA11yEmojiNamed(String name) {
    return '$name emoji';
  }

  @override
  String get uiA11yRecoveryKeyHint => '32 characters in 8 groups of 4';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString reactions',
      one: '1 reaction',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => 'You reacted';

  @override
  String get forumA11yRemoveReaction => 'Remove the default reaction';

  @override
  String get uiColorHexHelper => 'Type a hex color or use the picker.';

  @override
  String get uiColorInvalid => 'Invalid color. Try a hex value like #FF5733.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Muted, $valueString%';
  }

  @override
  String get voiceA11yPages => 'Pages';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '$widthString pixels wide';
  }

  @override
  String get navA11yConnectionVerified => 'verified';

  @override
  String get navA11yConnectionUnverified => 'unverified';

  @override
  String get stageDeclineInviteToSpeak => 'Decline invite to speak';

  @override
  String stageJoinChannelLabel(String channel) {
    return 'Join $channel';
  }

  @override
  String get stageStartTitle => 'Ready to go live?';

  @override
  String get stageStartSubtitle =>
      'People see the topic in the channel list and on the stage.';

  @override
  String stageInvitedDialogBody(String channel) {
    return 'Everyone in $channel will be able to hear you.';
  }

  @override
  String get stageMusicTurnOff => 'Turn off music';

  @override
  String get stageMusicTurnOn => 'Turn on music';

  @override
  String get stageMusicLive => 'Music is off while the stage is live';

  @override
  String get stageMusicDeafened => 'Music is off while you are deafened';

  @override
  String get stageMusicMicOn => 'Music is off while your mic is on';

  @override
  String get stageMusicStreamer => 'Music is off in streamer mode';

  @override
  String get stageMusicMenu => 'Background music';

  @override
  String get stageShowMyOwnCamera => 'Show my own camera';

  @override
  String get stageNobodyOnStageLine => 'Nobody is on stage';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first and $second';
  }

  @override
  String get stageLiveCardOpenStage => 'Open stage';

  @override
  String get stageLiveCardViewing => 'Viewing this stage';

  @override
  String get stageLiveCardListening => 'You are listening';

  @override
  String get stageLiveCardOnStage => 'You are on stage';

  @override
  String get stageLiveCardShowAgain => 'Show again';

  @override
  String stageLiveCardEndedAt(String time) {
    return 'Ended at $time';
  }

  @override
  String get stageLiveCardHidden => 'Hidden from the list';

  @override
  String get stageLiveCardNoTopic => 'No topic yet';

  @override
  String get stageLiveCardJoining => 'Joining…';

  @override
  String get stageWelcomeTitle => 'You joined as a listener';

  @override
  String get stageWelcomeBody =>
      'You are here to listen for now. Raise your hand if you want to say something, and a moderator can bring you up.';

  @override
  String get stageWelcomeConfirm => 'Start listening';

  @override
  String get stageInStageStatus => 'In stage';

  @override
  String get stagePanelVideo => 'Video';

  @override
  String get stagePanelScreen => 'Screen';

  @override
  String get stageCameraSpeakersOnly =>
      'Only people on stage can turn on the camera';

  @override
  String get stageScreenSpeakersOnly =>
      'Only people on stage can share their screen';

  @override
  String get stageWaitingTitle => 'Waiting for the stage to start';

  @override
  String get stageWaitingModerator => 'Go live when you are ready.';

  @override
  String get stageWaitingListener => 'A moderator will start it soon.';

  @override
  String stageWaitingOne(String name) {
    return '$name is waiting';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first and $second are waiting';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString others',
      one: '$countString other',
    );
    return '$name and $_temp0 are waiting';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel => 'Always show call controls';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      'Keep the call controls and tile buttons on screen during calls instead of hiding them when idle.';

  @override
  String get navA11yTyping => 'typing';

  @override
  String get composerPlusCreatePoll => 'Create poll';

  @override
  String get pollCreateTitle => 'Create a poll';

  @override
  String get pollCreatePost => 'Post';

  @override
  String get pollCreateQuestionLabel => 'Question';

  @override
  String get pollCreateQuestionHint => 'What do you want to ask?';

  @override
  String get pollCreateQuestionRequired => 'Enter a question.';

  @override
  String get pollCreateAnswersLabel => 'Answers';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Answer $numberString';
  }

  @override
  String get pollCreateAnswerRequired => 'Add at least one answer.';

  @override
  String get pollCreateAddAnswer => 'Add answer';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Remove answer $numberString';
  }

  @override
  String get pollCreateAddEmoji => 'Add emoji';

  @override
  String get pollCreateAddEmojiToQuestion => 'Add emoji to question';

  @override
  String get pollCreateChangeEmoji => 'Change emoji';

  @override
  String get pollCreateRemoveEmoji => 'Remove emoji';

  @override
  String get pollCreateDurationLabel => 'Duration';

  @override
  String get pollCreateAllowMultiple => 'Allow multiple answers';

  @override
  String get pollCreateVotesLabel => 'Votes';

  @override
  String get pollCreateVotesPublic => 'Public';

  @override
  String get pollCreateVotesAnonymous => 'Anonymous';

  @override
  String get pollCreateMoreOptions => 'More options';

  @override
  String get pollCreateShowResultsLabel => 'Show results';

  @override
  String get pollCreateResultsAlways => 'Always';

  @override
  String get pollCreateResultsAlwaysHint =>
      'Everyone can see the counts while the poll is open.';

  @override
  String get pollCreateResultsAfterVoting => 'After voting';

  @override
  String get pollCreateResultsAfterVotingHint =>
      'People see the counts once they vote.';

  @override
  String get pollCreateResultsAfterEnd => 'When the poll ends';

  @override
  String get pollCreateResultsAfterEndHint =>
      'Counts stay hidden until the poll ends.';

  @override
  String get pollCreateResultsSummaryAlways => 'Results always shown';

  @override
  String get pollCreateResultsSummaryAfterVoting =>
      'Results shown after voting';

  @override
  String get pollCreateResultsSummaryAfterEnd =>
      'Results shown when the poll ends';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, multiple answers allowed';
  }

  @override
  String get pollCreateSettingsFixed =>
      'You can\'t change these after posting.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours',
      one: '$countString hour',
    );
    return '$_temp0';
  }

  @override
  String pollDurationDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '$countString day',
    );
    return '$_temp0';
  }

  @override
  String pollDurationWeeks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString weeks',
      one: '$countString week',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => 'Select one answer';

  @override
  String get pollSelectMultipleAnswers => 'Select one or more answers';

  @override
  String get pollPrivacyPublic =>
      'Public poll. Everyone in this channel can see how you vote.';

  @override
  String get pollPrivacyModerators =>
      'Anonymous poll. Moderators can see how you vote, other members can\'t.';

  @override
  String get pollPrivacyAnonymous =>
      'Anonymous poll. Nobody else can see how you vote.';

  @override
  String get pollPrivacyAnonymousGroup =>
      'Anonymous poll. Other people in this group can\'t see how you vote.';

  @override
  String get pollPrivacySmallGroup =>
      'In a small group, the count changing can give your vote away.';

  @override
  String get pollResultsAfterVoting => 'Results show after you vote.';

  @override
  String get pollResultsAfterEnd => 'Results show when the poll ends.';

  @override
  String get pollClosed => 'Poll closed';

  @override
  String get pollVote => 'Vote';

  @override
  String get pollRemoveVote => 'Remove vote';

  @override
  String get pollShowResults => 'Show results';

  @override
  String get pollGoBack => 'Go back';

  @override
  String pollShowVoters(String answer) {
    return 'Show voters for $answer';
  }

  @override
  String get pollYourVote => 'Your vote';

  @override
  String get pollWinningAnswer => 'Winning answer';

  @override
  String get pollTiedForMostVotes => 'Tied for most votes';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString votes',
      one: '$countString vote',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => 'No votes yet';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => 'Less than a minute left';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes left',
      one: '$countString minute left',
    );
    return '$_temp0';
  }

  @override
  String pollHoursLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours left',
      one: '$countString hour left',
    );
    return '$_temp0';
  }

  @override
  String pollDaysLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days left',
      one: '$countString day left',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => 'End poll now';

  @override
  String get pollEndTitle => 'End poll now?';

  @override
  String get pollEndBody =>
      'Voting stops right away and everyone sees the final results.';

  @override
  String get pollEndConfirm => 'End poll';

  @override
  String get pollEndFailed => 'The poll couldn\'t be ended. Try again.';

  @override
  String get pollVoteTimedOut =>
      'You can\'t vote in polls while you\'re timed out.';

  @override
  String get pollVoteEnded => 'This poll has ended.';

  @override
  String get pollVoteUnknownAnswer => 'That answer isn\'t part of this poll.';

  @override
  String get pollVoteSingleAnswer => 'This poll only allows one answer.';

  @override
  String get pollVoteLimitReached =>
      'That answer already has the most votes it can get.';

  @override
  String get pollVoteFailed => 'Your vote didn\'t go through. Try again.';

  @override
  String get pollVoteAddEmail => 'Add an email to vote in polls.';

  @override
  String get pollVoteConfirmEmail => 'Confirm your email to vote in polls.';

  @override
  String get pollsUnavailable => 'Polls aren\'t available for your account.';

  @override
  String get pollResultTied => 'The results were tied';

  @override
  String get pollResultTiedAnswers => 'Tied answers';

  @override
  String pollResultTiedPercent(String percent) {
    return '$percent each';
  }

  @override
  String get pollResultNoVotes => 'There were no votes';

  @override
  String get pollResultViewPoll => 'View poll';

  @override
  String systemPollClosed(String username, String question) {
    return '$username\'s poll $question has closed.';
  }

  @override
  String notificationPollPreview(String question) {
    return 'Poll: $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return 'Poll closed: $question';
  }

  @override
  String get permissionCreatePolls => 'Create polls';

  @override
  String get permissionCreatePollsDescription =>
      'Post polls that members can vote on.';

  @override
  String get permissionCreatePollsChannelDescription =>
      'Post polls in this channel.';

  @override
  String get permissionSeeVotesOnAnonymousPolls =>
      'See votes on anonymous polls';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      'See who voted for each answer on anonymous polls, in channels where \"Moderators can see anonymous votes\" is on.';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      'See who voted for each answer on anonymous polls in this channel, if \"Moderators can see anonymous votes\" is on.';

  @override
  String get selfAssignableRolesPageTitle => 'Roles';

  @override
  String get selfAssignableRolesNotAvailableTitle =>
      'There\'s nothing to pick here';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      'This community doesn\'t have any roles you can pick.';

  @override
  String get selfAssignableRolesIntro =>
      'Pick roles for yourself. You can change them at any time.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      'Members can\'t see this section until it has a role.';

  @override
  String get selfAssignableRolesPickOne => 'Pick one';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return 'Pick up to $count';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      'Only members with a required role can see this section.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      'Add a section with some text and roles, and members can pick those roles here.';

  @override
  String get selfAssignableRolesNoRolesToPick =>
      'There are no roles to pick right now.';

  @override
  String get selfAssignableRolesAddSection => 'Add section';

  @override
  String get selfAssignableRolesEditSections => 'Edit sections';

  @override
  String get selfAssignableRolesCantPickYetTitle => 'You can\'t pick roles yet';

  @override
  String get selfAssignableRolesAccountTooNew =>
      'Your account is too new to pick roles in this community.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      'You haven\'t been a member of this community long enough to pick roles.';

  @override
  String get selfAssignableRolesTimedOut =>
      'You can\'t pick roles while you\'re timed out.';

  @override
  String get selfAssignableRolesFinishAccount =>
      'Finish setting up your account to pick roles in this community.';

  @override
  String get selfAssignableRolesRoleElevated =>
      'Roles with moderation or admin permissions can\'t be self-assignable.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      'Self-assignable roles must be below every role with moderation permissions.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return 'Section $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return 'Move section $sectionNumber up';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return 'Move section $sectionNumber down';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return 'Delete section $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return 'Add role to section $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return 'Add role to the required roles of section $sectionNumber';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      'Some roles in this section are above your highest role. You can\'t open it to more members.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      'Tell members what these roles are for';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return 'Remove $roleName from this section';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return 'Move $roleName';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return 'Description for $roleName';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder =>
      'Description (optional)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole => 'Add at least one role.';

  @override
  String get selfAssignableRolesRoleLimitLabel => 'Members can pick';

  @override
  String get selfAssignableRolesRoleLimitAny => 'Any number of roles';

  @override
  String get selfAssignableRolesRoleLimitOne => 'Only one role';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count roles',
      one: '$count role',
    );
    return 'Up to $_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel =>
      'Only show to members with';

  @override
  String get selfAssignableRolesEveryoneCanSee =>
      'Everyone can see this section.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return 'Stop requiring $roleName';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      'No sections yet. Add one to let members pick roles for themselves.';

  @override
  String get selfAssignableRolesNoRolesToAdd => 'No roles to add';

  @override
  String get selfAssignableRolesSwitchLabel => 'Self-assignable roles';

  @override
  String get selfAssignableRolesSwitchDescription =>
      'Members can pick roles for themselves on the Roles page.';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      'Members can pick this role on the Roles page.';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      'This role is on the Roles page, but members can\'t pick it while it has moderation permissions.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      'This role is on the Roles page, but members can\'t pick it until it\'s below every role with moderation permissions.';

  @override
  String get selfAssignableRolesPageLinkHint => 'Opens the Roles page';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn =>
      'Turned on self-assignable roles';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff =>
      'Turned off self-assignable roles';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      'Changed the self-assignable role sections';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => 'Description';

  @override
  String get selfAssignableRolesAddRole => 'Add role';

  @override
  String get selfAssignableRolesRolesLabel => 'Roles';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor updated their roles.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor updated their self-assigned roles.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return 'Options for section $sectionNumber';
  }

  @override
  String get selfAssignableRolesEditRoleHint => 'Edit description or remove';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return 'Image from $name';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return 'GIF from $name';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return 'Video from $name';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return 'Audio from $name';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return 'Sticker from $name';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return 'Link from $name';
  }

  @override
  String get favoriteItemsKindImage => 'Image';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => 'Video';

  @override
  String get favoriteItemsKindAudio => 'Audio';

  @override
  String get favoriteItemsKindSticker => 'Sticker';

  @override
  String get favoriteItemsKindLink => 'Link';

  @override
  String get favoriteItemsAddedToast => 'Added to Favorites';

  @override
  String get favoriteItemsOpenAction => 'Open';

  @override
  String get favoriteItemsRemovedToast => 'Removed from Favorites';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removed $count favorites',
      one: 'Removed $count favorite',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => 'Undo';

  @override
  String get favoriteItemsCouldNotAdd =>
      'Couldn\'t add that to Favorites. Try again.';

  @override
  String get favoriteItemsCouldNotRemove =>
      'Couldn\'t remove that from Favorites. Try again.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Couldn\'t remove $count favorites. Try again.',
      one: 'Couldn\'t remove $count favorite. Try again.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave =>
      'Couldn\'t save your changes. Try again.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return 'Restored $name';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return 'Couldn\'t restore $name. The copy on this computer is a different file.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return '$name is too large to restore. The limit is $limit.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return 'Couldn\'t restore $name. Try again.';
  }

  @override
  String get favoriteItemsSizeUnitByte => 'B';

  @override
  String get favoriteItemsSizeUnitKilobyte => 'kB';

  @override
  String get favoriteItemsSizeUnitMegabyte => 'MB';

  @override
  String get favoriteItemsSizeUnitGigabyte => 'GB';

  @override
  String get favoriteItemsSizeUnitTerabyte => 'TB';

  @override
  String favoriteLinkOpen(String filename) {
    return 'Open $filename';
  }

  @override
  String get favoriteLinkRole => 'favorite link';

  @override
  String favoriteItemsShowProviderGifs(String gifProviderName) {
    return 'Show $gifProviderName GIFs';
  }

  @override
  String favoriteItemsProviderGifsHidden(String gifProviderName) {
    return '$gifProviderName GIFs are hidden';
  }

  @override
  String favoriteItemsAllProviderGifs(String gifProviderName) {
    return 'All your favorites are $gifProviderName GIFs.';
  }

  @override
  String gifPickerFavoriteProviderGifs(String gifProviderName) {
    return 'Favorite $gifProviderName GIFs';
  }

  @override
  String get gifPickerFavoriteGifOptions => 'Favorite GIF options';

  @override
  String gifPickerProviderGifsOnly(String gifProviderName) {
    return '$gifProviderName GIFs only';
  }

  @override
  String gifPickerNoFavoriteProviderGifs(String gifProviderName) {
    return 'No favorite $gifProviderName GIFs';
  }

  @override
  String gifPickerTurnOffProviderGifsOnly(String gifProviderName) {
    return 'Turn off $gifProviderName GIFs only in the menu to see all your favorite GIFs.';
  }

  @override
  String get favoriteItemsLinksPlaceholder => 'Paste one or more links';

  @override
  String favoriteItemsLinkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count links',
      one: '$count link',
      zero: 'No links found',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsTooManyLinks(int max) {
    return 'You can add up to $max links at a time. Remove some and try again.';
  }

  @override
  String favoriteItemsLinksFailedIntro(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'These links couldn\'t be added. Fix them or remove them, then try again.',
      one: 'This link couldn\'t be added. Fix it or remove it, then try again.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsLinksFailedList => 'Links that couldn\'t be added';

  @override
  String get favoriteItemsLinkReasonInvalid => 'This is not a valid link.';

  @override
  String favoriteItemsLinkReasonUnsupported(String productName) {
    return '$productName couldn\'t open this link.';
  }

  @override
  String get favoriteItemsLinkReasonBlocked => 'Blocked by our safety systems.';

  @override
  String get favoriteItemsLinkReasonFailed =>
      'Something went wrong. Try again.';

  @override
  String favoriteItemsAddingLink(int done, int total) {
    return 'Adding link $done of $total';
  }

  @override
  String get favoriteItemsAddingLinksSpoken => 'Adding links to Favorites';

  @override
  String favoriteItemsLinksAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count links to Favorites',
      one: 'Added $count link to Favorites',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsLinksAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count links were already in your Favorites',
      one: '$count link was already in your Favorites',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsLinksCancelled => 'Stopped adding links';

  @override
  String get favoriteItemsAddToFavorites => 'Add to Favorites';

  @override
  String get favoriteItemsRemoveFromFavorites => 'Remove from Favorites';

  @override
  String get favoritesChannelsTitle => 'Favorite channels';

  @override
  String get favoritesAddToFavoriteChannels => 'Add to Favorite channels';

  @override
  String get favoritesRemoveFromFavoriteChannels =>
      'Remove from Favorite channels';

  @override
  String get emojiMenuPinToPicker => 'Pin to emoji picker';

  @override
  String get emojiMenuUnpinFromPicker => 'Unpin from emoji picker';

  @override
  String get stickerMenuPinToPicker => 'Pin to sticker picker';

  @override
  String get stickerMenuUnpinFromPicker => 'Unpin from sticker picker';

  @override
  String get bookmarksSearchPlaceholder => 'Search bookmarks';

  @override
  String get bookmarksOnlyWithFiles => 'Only with files';

  @override
  String get bookmarksNoLongerAvailable => 'No longer available';

  @override
  String get bookmarksEditedAfterSave => 'Edited after you bookmarked it';

  @override
  String bookmarksSavedOn(String date) {
    return 'Bookmarked $date';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return 'Copy taken $date';
  }

  @override
  String get bookmarksPoll => 'Poll';

  @override
  String get bookmarksFromAdultChannel => 'From an 18+ channel';

  @override
  String get bookmarksEditLabel => 'Edit label';

  @override
  String get bookmarksAddALabel => 'Add a label';

  @override
  String get bookmarksPartialSearch =>
      'Only your newest bookmarks were searched.';

  @override
  String get bookmarksLoadFailed => 'Couldn\'t load bookmarks';

  @override
  String get bookmarksCouldNotChange =>
      'Couldn\'t change the bookmark. Try again.';

  @override
  String get bookmarksEmptyTitle => 'No bookmarks yet';

  @override
  String get bookmarksEndTitle => 'You\'re at the end';

  @override
  String get bookmarksEndText => 'That\'s all of them.';

  @override
  String get bookmarksCopyText => 'Copy text';

  @override
  String get bookmarksLostAccess =>
      'You lost access to this bookmarked message. Remove the bookmark?';

  @override
  String get bookmarksRemove => 'Remove';

  @override
  String bookmarksJumpTo(String name) {
    return 'Jump to $name';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '$count member',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'Direct message';

  @override
  String bookmarksLabel(String label) {
    return 'Label: $label';
  }

  @override
  String get favoriteItemsTab => 'Favorites';

  @override
  String get favoriteItemsSearchPlaceholder => 'Search favorites';

  @override
  String get favoriteItemsOptions => 'Favorites options';

  @override
  String get favoriteItemsSend => 'Send';

  @override
  String get favoriteItemsRename => 'Rename';

  @override
  String get favoriteItemsEditTags => 'Edit tags';

  @override
  String get favoriteItemsCopyLink => 'Copy link';

  @override
  String get favoriteItemsJumpToMessage => 'Jump to message';

  @override
  String get favoriteItemsShowInFolder => 'Show in folder';

  @override
  String get favoriteItemsDownload => 'Download';

  @override
  String get favoriteItemsDownloadFailed =>
      'Couldn\'t download that. Try again.';

  @override
  String get favoriteItemsRestore => 'Restore';

  @override
  String get favoriteItemsUploadAgain => 'Upload again';

  @override
  String get favoriteItemsFileMissing => 'File missing';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, file missing';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return 'Added $date';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return 'Restore $name';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return 'Send $name';
  }

  @override
  String get favoriteItemsName => 'Name';

  @override
  String get favoriteItemsTags => 'Tags';

  @override
  String get favoriteItemsAltText => 'Alt text';

  @override
  String get favoriteItemsAltTextPlaceholder =>
      'Describe it for people using screen readers';

  @override
  String get favoriteItemsTagsPlaceholder => 'Separate tags with commas';

  @override
  String get favoriteItemsSortBy => 'Sort by';

  @override
  String get favoriteItemsType => 'Type';

  @override
  String get favoriteItemsExport => 'Export favorites';

  @override
  String get favoriteItemsImport => 'Import favorites';

  @override
  String get favoriteItemsSettings => 'Favorites settings';

  @override
  String get favoriteItemsOpenFavorites => 'Open Favorites';

  @override
  String get favoriteItemsEmptyTitle => 'No favorites yet';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      'Hover any media and select the star, or right-click it';

  @override
  String get favoriteItemsEmptyHintTouch =>
      'Press and hold any media, then tap Add to Favorites';

  @override
  String get favoriteItemsNoResults => 'No results';

  @override
  String get favoriteItemsTryAnotherSearch =>
      'Try another word or show all types.';

  @override
  String get favoriteItemsTryAnotherWord => 'Try another word.';

  @override
  String get favoriteItemsCheckConnection =>
      'Check your connection and try again.';

  @override
  String get favoriteItemsLoadFailed => 'Couldn\'t load favorites';

  @override
  String get favoriteItemsLoadStale =>
      'Couldn\'t refresh favorites. What you see may be out of date.';

  @override
  String get favoriteItemsTryAgain => 'Try again';

  @override
  String get favoriteItemsDone => 'Done';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results for \"$query\" in names and tags',
      one: '$count result for \"$query\" in names and tags',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsFirstTitle => 'Your first favorite is here';

  @override
  String get favoriteItemsFirstText =>
      'Everything you add shows up in this tab. Select one to send it, or rename and tag it from its menu.';

  @override
  String get favoriteItemsFirstTextTouch =>
      'Everything you add shows up in this tab. Tap one to send it, or press and hold it to rename or tag it.';

  @override
  String get favoriteItemsUploadFiles => 'Upload files';

  @override
  String get favoriteItemsDropToAdd => 'Drop files to add them to Favorites';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Uploading $name ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Uploading $done of $total ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken => 'Uploading files to Favorites';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count files to Favorites',
      one: 'Added $count file to Favorites',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files were already in your Favorites',
      one: '$count file was already in your Favorites',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return '$name is too large to add to Favorites. The limit is $limit.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return '$name can\'t be added to Favorites. Choose an image, GIF, video or audio file.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return 'Couldn\'t add $name to Favorites. Try again.';
  }

  @override
  String get favoriteItemsUploadCancelled => 'Upload cancelled';

  @override
  String get favoriteItemsAddFromLinks => 'Add from links';

  @override
  String get favoriteItemsLinksLabel => 'Links';

  @override
  String get favoriteItemsLinkAdd => 'Add';

  @override
  String get favoriteItemsLinkInvalid =>
      'Enter a link that starts with http:// or https://.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return 'Open $title';
  }

  @override
  String get favoriteItemsGotIt => 'Got it';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Showing results from your newest $countString favorites';
  }

  @override
  String get favoriteItemsFilterAll => 'All favorites';

  @override
  String get favoriteItemsFilterImages => 'Images';

  @override
  String get favoriteItemsFilterGifs => 'GIFs';

  @override
  String get favoriteItemsFilterVideos => 'Videos';

  @override
  String get favoriteItemsFilterStickers => 'Stickers';

  @override
  String get favoriteItemsFilterLinks => 'Links';

  @override
  String get favoriteItemsFilterAudio => 'Audio';

  @override
  String get favoriteItemsRecentlyUsed => 'Recently used';

  @override
  String get favoriteItemsSortAdded => 'Recently added';

  @override
  String get favoriteItemsSortName => 'Name';

  @override
  String get favoriteItemsSortSize => 'Size';

  @override
  String get favoriteItemsToggleShortcut => 'Toggle Favorites';

  @override
  String get favoriteItemsShowButton => 'Show Favorites button';

  @override
  String get favoriteItemsPinned => 'Pinned';

  @override
  String get favoriteItemsCopiesOnThisComputer => 'Copies on this computer';

  @override
  String get favoriteItemsCopiesOffTitle => 'Copies on this computer are off';

  @override
  String get favoriteItemsCopiesOffDetail =>
      'Keep a copy of each favorite in a folder you choose.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Copying $doneString of $totalString';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle =>
      'Copies on this computer are up to date';

  @override
  String get favoriteItemsCopiesUpToDate => 'Up to date';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files, $size',
      one: '$count file, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return 'Up to date, last copied $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => 'Copies paused';

  @override
  String get favoriteItemsCopiesPausedDetail =>
      'Resume from Favorites settings';

  @override
  String get favoriteItemsCopiesOfflineTitle => 'Waiting for a connection';

  @override
  String get favoriteItemsCopiesOfflineDetail =>
      'Copying resumes when you\'re back online';

  @override
  String get favoriteItemsCopiesDiskFull =>
      'Your disk is full. Free up some space and try again.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'Fluxer can\'t find the folder. Reconnect the drive or choose another folder.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'Fluxer isn\'t allowed to write to this folder. Choose another folder or change its permissions.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      'This folder has another account\'s favorites. Choose another folder.';

  @override
  String get favoriteItemsOpenFolder => 'Open folder';

  @override
  String get favoriteItemsChooseFolder => 'Choose folder';

  @override
  String get favoriteItemsCopiesPause => 'Pause';

  @override
  String get favoriteItemsCopiesResume => 'Resume';

  @override
  String get favoriteItemsCopiesOnThisPhone => 'Copies on this phone';

  @override
  String get favoriteItemsCopiesOffTitlePhone => 'Copies on this phone are off';

  @override
  String get favoriteItemsCopiesOffDetailPhone =>
      'Keep a copy of each favorite on this phone.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone =>
      'Copies on this phone are up to date';

  @override
  String get favoriteItemsKeepCopiesPhone => 'Keep copies on this phone';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'Fluxer saves every favorite as a file on this phone and updates the copies when you add or remove favorites. If the original file of a favorite is no longer available, you can restore it from this copy.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      'Copying is off. The copies already on this phone are still there.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      'When you remove a favorite, its copy on this phone is kept for 30 days and then deleted.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      'This phone is out of storage. Free up some space and try again.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      'Fluxer couldn\'t save copies on this phone. Try again.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return 'Couldn\'t restore $name. The copy on this phone is a different file.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The original files of $count favorites are no longer available. You can restore them from the copies on this phone.',
      one:
          'The original file of $count favorite is no longer available. You can restore it from the copy on this phone.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => 'Storage used';

  @override
  String get favoriteItemsKeepCopies => 'Keep copies on this computer';

  @override
  String get favoriteItemsKeepCopiesText =>
      'Fluxer saves every favorite as a file in a folder you choose and updates the folder when you add or remove favorites. If the original file of a favorite is no longer available, you can restore it from this copy.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      'Copying is off. Your folder and the files in it are still there.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      'When you remove a favorite, its copy moves to the Removed folder in this folder and is deleted after 30 days.';

  @override
  String get favoriteItemsCopiesStatus => 'Status';

  @override
  String get favoriteItemsCopiesFiles => 'Files';

  @override
  String get favoriteItemsCopiesOnDisk => 'On disk';

  @override
  String get favoriteItemsCopiesLastCopied => 'Last copied';

  @override
  String get favoriteItemsCopiesNever => 'Not yet';

  @override
  String get favoriteItemsRestoreBannerTitle => 'Missing files';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The original files of $count favorites are no longer available. You can restore them from the copies on this computer.',
      one:
          'The original file of $count favorite is no longer available. You can restore it from the copy on this computer.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => 'Restore all';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return 'Restoring $done of $total';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restored $count files',
      one: 'Restored $count file',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restored $count files.',
      one: 'Restored $count file.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => 'Export and import';

  @override
  String get favoriteItemsTransferText =>
      'An export is a single .zip with every file and a list of names, tags and where each one came from. Importing it doesn\'t need the original messages or links and skips anything you already have.';

  @override
  String get favoriteItemsShowInSuggestions => 'Show favorites in suggestions';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      'When you type a colon and a word in the message box, matching favorites show up next to emojis.';

  @override
  String get favoriteItemsShowButtonText =>
      'Shows a star button next to the message box. Select it to open Favorites.';

  @override
  String get favoriteItemsHowItWorks => 'How Favorites works';

  @override
  String get favoriteItemsLearnMore => 'Learn more';

  @override
  String get favoriteItemsYourFavorites => 'Your favorites';

  @override
  String get favoriteItemsExportPreparing => 'Getting your favorites ready';

  @override
  String get favoriteItemsImportPreparing => 'Reading the file';

  @override
  String get favoriteItemsExportRunning => 'Exporting favorites';

  @override
  String get favoriteItemsImportRunning => 'Importing favorites';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return 'Exporting $done of $total';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return 'Importing $done of $total';
  }

  @override
  String get favoriteItemsAllTypes => 'All types';

  @override
  String get favoriteItemsSelect => 'Select';

  @override
  String get favoriteItemsListView => 'List';

  @override
  String get favoriteItemsGridView => 'Grid';

  @override
  String get favoriteItemsLayout => 'Layout';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '$count selected',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => 'Export';

  @override
  String get favoriteItemsMore => 'More';

  @override
  String get favoriteItemsSelectAll => 'Select all';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count favorites',
      one: 'Exported $count favorite',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count favorites.',
      one: 'Exported $count favorite.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files were no longer available.',
      one: '$count file was no longer available.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed =>
      'Couldn\'t export your favorites. Try again.';

  @override
  String get favoriteItemsNothingToExport =>
      'There are no favorites to export yet';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count favorites',
      one: 'Imported $count favorite',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count favorites.',
      one: 'Imported $count favorite.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count were already in your favorites.',
      one: '$count was already in your favorites.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nothing new to import. All $count are already in your favorites.',
      one: 'Nothing new to import. It is already in your favorites.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items couldn\'t be added',
      one: '$count item couldn\'t be added',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      'That file can\'t be read. Choose a Fluxer favorites archive (.zip) or a list of links (.txt).';

  @override
  String get favoriteItemsImportNewer =>
      'This archive was made by a newer version of Fluxer. Update the app and try again.';

  @override
  String get favoriteItemsExportCancelled => 'Export cancelled';

  @override
  String get favoriteItemsImportCancelled => 'Import cancelled';

  @override
  String get favoriteItemsImportCancelledSentence => 'Import cancelled.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      'An export or import is still running. Try again when it finishes.';

  @override
  String get favoriteItemsKeywordExport => 'Export';

  @override
  String get favoriteItemsKeywordImport => 'Import';

  @override
  String get favoriteItemsKeywordFolder => 'Folder';

  @override
  String get favoriteItemsKeywordRestore => 'Restore';

  @override
  String get accountsRailLabel => 'Accounts';

  @override
  String get accountsRailNotLoaded => 'Not loaded';

  @override
  String get accountsRailStopped => 'Stopped working';

  @override
  String get accountsRailInCall => 'In a call';

  @override
  String accountsRailInCallFor(String duration) {
    return 'In a call for $duration';
  }

  @override
  String get accountsRailUnread => 'Unread messages';

  @override
  String accountsRailMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '1 mention',
    );
    return '$_temp0';
  }

  @override
  String accountsRailNameOnHost(String name, String host) {
    return '$name on $host';
  }

  @override
  String get accountsRailOpen => 'Open';

  @override
  String notificationAccountContext(String context, String accountName) {
    return '$context · $accountName';
  }

  @override
  String get accountsRailMarkAllRead => 'Mark all as read';

  @override
  String get accountsRailMoveUp => 'Move up';

  @override
  String get accountsRailMoveDown => 'Move down';

  @override
  String get accountsRailUnload => 'Unload';

  @override
  String get accountsRailCancelSignIn => 'Cancel sign-in';

  @override
  String accountSwitchedTo(String name) {
    return 'Switched to $name';
  }

  @override
  String get accountSwitchNext => 'Next account';

  @override
  String get accountSwitchPrevious => 'Previous account';

  @override
  String get accountIdInUse =>
      'This account has the same ID as one you use on another instance. Sign out of that one first.';

  @override
  String accountOtherActivity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions on other accounts',
      one: '1 mention on other accounts',
      zero: 'Activity on other accounts',
    );
    return '$_temp0';
  }

  @override
  String get accountConnecting => 'Connecting…';

  @override
  String get callSwitchTitle => 'Switch calls?';

  @override
  String callSwitchBody(String channel, String username, String host) {
    return 'You\'re in a call in $channel as $username on $host. Joining this one will leave that call.';
  }

  @override
  String callSwitchBodyNoChannel(String username, String host) {
    return 'You\'re in a call as $username on $host. Joining this one will leave that call.';
  }

  @override
  String get callSwitchConfirm => 'Switch call';

  @override
  String get callLeaveTitle => 'Leave the call?';

  @override
  String callLeaveBody(String username, String channel) {
    return '$username is in a call in $channel.';
  }

  @override
  String callLeaveBodyNoChannel(String username) {
    return '$username is in a call.';
  }

  @override
  String get callLeaveConfirm => 'Leave call';

  @override
  String callOtherAccount(String username) {
    return 'In a call as $username';
  }

  @override
  String get callOtherAccountReturn => 'Return to call';

  @override
  String get tabsLabel => 'Tabs';

  @override
  String get tabsNew => 'New tab';

  @override
  String get tabsBack => 'Back';

  @override
  String get tabsForward => 'Forward';

  @override
  String get tabsClose => 'Close tab';

  @override
  String get tabsOptions => 'Tab options';

  @override
  String get tabsLimitTooltip => 'You can have up to 9 tabs open';

  @override
  String get tabsLimitToast =>
      'You can have up to 9 tabs open. Close one to open another.';

  @override
  String get tabsPin => 'Pin tab';

  @override
  String get tabsUnpin => 'Unpin tab';

  @override
  String get tabsCloseOthers => 'Close other tabs';

  @override
  String get tabsCloseRight => 'Close tabs to the right';

  @override
  String get tabsOpenInNew => 'Open in new tab';

  @override
  String get tabsGroupUnnamed => 'Unnamed group';

  @override
  String tabsGroupLabel(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tabs',
      one: '1 tab',
    );
    return '$name, $_temp0';
  }

  @override
  String get tabsGroupAddNew => 'Add to new group';

  @override
  String get tabsGroupAdd => 'Add to group';

  @override
  String get tabsGroupRemove => 'Remove from group';

  @override
  String get tabsGroupEdit => 'Edit group';

  @override
  String get tabsGroupCollapse => 'Collapse group';

  @override
  String get tabsGroupExpand => 'Expand group';

  @override
  String get tabsGroupUngroup => 'Ungroup';

  @override
  String get tabsGroupClose => 'Close group';

  @override
  String get tabsGroupName => 'Group name';

  @override
  String get tabsGroupColor => 'Color';

  @override
  String get tabsGroupColorGrey => 'Gray';

  @override
  String get tabsGroupColorBlue => 'Blue';

  @override
  String get tabsGroupColorTeal => 'Teal';

  @override
  String get tabsGroupColorGreen => 'Green';

  @override
  String get tabsGroupColorYellow => 'Yellow';

  @override
  String get tabsGroupColorOrange => 'Orange';

  @override
  String get tabsGroupColorRed => 'Red';

  @override
  String get tabsGroupColorPink => 'Pink';

  @override
  String get tabsGroupColorPurple => 'Purple';

  @override
  String tabsInCall(String label) {
    return '$label, in a call';
  }

  @override
  String tabsWithMentions(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '1 mention',
    );
    return '$label, $_temp0';
  }

  @override
  String tabsWithUnread(String label) {
    return '$label, unread messages';
  }

  @override
  String get tabsShortcutOpen => 'Open new tab';

  @override
  String get tabsShortcutNext => 'Next tab';

  @override
  String get tabsShortcutPrevious => 'Previous tab';

  @override
  String tabsShortcutGoTo(int number) {
    return 'Go to tab $number';
  }

  @override
  String get tabsShortcutPin => 'Pin or unpin tab';

  @override
  String get tabsShortcutSplit => 'Open or close split view';

  @override
  String get tabsSplitOpen => 'Open in split view';

  @override
  String get tabsSplitReverse => 'Reverse views';

  @override
  String get tabsSplitExit => 'Exit split view';

  @override
  String get tabsSplitOpenAsMain => 'Open as main view';

  @override
  String get tabsSplitOptions => 'Split view options';

  @override
  String get tabsSplitMainView => 'Main view';

  @override
  String tabsSplitPane(String name) {
    return '$name, in split view';
  }

  @override
  String get tabsSplitResize => 'Resize split view';

  @override
  String get tabsShortcutMoveLeft => 'Move tab left';

  @override
  String get tabsShortcutMoveRight => 'Move tab right';

  @override
  String get accountsRailToggleShortcut => 'Show or hide account bar';

  @override
  String get accountsRailShow => 'Show account bar';

  @override
  String get accountsRailHide => 'Hide account bar';

  @override
  String get tabsSettingLabel => 'Tabs';

  @override
  String get tabsSettingLabelPhone => 'Fast account switching';

  @override
  String get tabsSettingTitleBarDescription =>
      'Open channels and DMs in tabs in the title bar.';

  @override
  String get tabsSettingScreenDescription =>
      'Open channels and DMs in tabs at the top of the screen.';

  @override
  String get accountsSettingLabel => 'Multiple accounts';

  @override
  String get accountsSettingDescription =>
      'Keep several accounts signed in at once, on Fluxer and on other instances, with an account bar, an account switcher and one inbox for all of them.';

  @override
  String get accountBarSettingLabel => 'Account bar shows';

  @override
  String get accountBarSettingDescription =>
      'Show the profile picture of each account in the account bar, or the icon of the instance it is on. Accounts on the same instance keep a small profile picture.';

  @override
  String get accountBarSettingPictures => 'Profile pictures';

  @override
  String get accountBarSettingInstances => 'Instance icons';

  @override
  String get newTabSettingLabel => 'New tabs open';

  @override
  String get newTabSettingDescription =>
      'Choose what the new tab button and its shortcut open.';

  @override
  String get newTabSettingDuplicate => 'Copy of the current tab';

  @override
  String get navigationButtonsSettingLabel => 'Back and forward buttons';

  @override
  String get navigationButtonsSettingTitleBarDescription =>
      'Show back and forward buttons in the title bar to move through the places you have visited.';

  @override
  String get navigationButtonsSettingScreenDescription =>
      'Show back and forward buttons at the top of the screen to move through the places you have visited.';

  @override
  String get tabsSettingDescriptionPhone =>
      'Keeps your last used account ready, so you can switch back instantly. Swipe across the You tab to switch.';

  @override
  String accountOptionsFor(String name) {
    return 'Options for $name';
  }

  @override
  String get inboxOtherAccounts => 'Other accounts';

  @override
  String inboxOtherAccountsMentions(int mentionCount, int accountCount) {
    String _temp0 = intl.Intl.pluralLogic(
      mentionCount,
      locale: localeName,
      other: '$mentionCount mentions',
      one: '1 mention',
    );
    String _temp1 = intl.Intl.pluralLogic(
      accountCount,
      locale: localeName,
      other: '$accountCount other accounts',
      one: '1 other account',
    );
    return '$_temp0 on $_temp1';
  }

  @override
  String inboxOtherAccountsUnread(int accountCount) {
    String _temp0 = intl.Intl.pluralLogic(
      accountCount,
      locale: localeName,
      other: '$accountCount other accounts',
      one: '1 other account',
    );
    return 'Unread messages on $_temp0';
  }

  @override
  String get inboxOtherAccountsShow => 'Show activity on other accounts';

  @override
  String get inboxOtherAccountsHide => 'Hide activity on other accounts';

  @override
  String get inboxOtherAccountsEmpty => 'Nothing new on your other accounts.';

  @override
  String get inboxSwitch => 'Switch';

  @override
  String inboxSwitchTo(String accountName) {
    return 'Switch to $accountName';
  }

  @override
  String inboxMarkChannelRead(String channelName, String accountName) {
    return 'Mark $channelName as read on $accountName';
  }

  @override
  String inboxChannelOnAccount(
    String channelName,
    String communityName,
    String accountName,
  ) {
    return '$channelName in $communityName on $accountName';
  }

  @override
  String inboxConversationOnAccount(String channelName, String accountName) {
    return '$channelName on $accountName';
  }

  @override
  String get inboxRecentMentions => 'Recent mentions';

  @override
  String inboxMentionFrom(
    String authorName,
    String channelName,
    String accountName,
  ) {
    return 'Mention from $authorName in $channelName on $accountName';
  }

  @override
  String inboxMentionPlace(String channelName, String communityName) {
    return '$channelName · $communityName';
  }

  @override
  String get inboxDirectMessage => 'Direct message';

  @override
  String get inboxMentionsFailed => 'Couldn\'t load this account\'s mentions.';

  @override
  String get inboxMentionsTryAgain => 'Try again';

  @override
  String get inboxMentionsHidden =>
      'This account\'s own mention filters hide some mentions here.';

  @override
  String get soundboardTitle => 'Soundboard';

  @override
  String get soundboardDefaultSounds => 'Default sounds';

  @override
  String get soundboardPreview => 'Preview';

  @override
  String soundboardPreviewSound(String name) {
    return 'Preview: $name';
  }

  @override
  String get soundboardPlayHint => 'Play for everyone in the call';

  @override
  String get soundboardHoldHint =>
      'Tap to play for everyone. Hold to hear it just for you.';

  @override
  String get soundboardNoPermission =>
      'You don\'t have permission to use the soundboard here.';

  @override
  String get soundboardVoiceBlocked =>
      'You can\'t play sounds while you\'re deafened or muted by a moderator.';

  @override
  String get soundboardEmpty => 'There are no sounds here yet.';

  @override
  String get soundboardSearch => 'Search sounds';

  @override
  String get soundboardNoResults => 'No sounds match your search.';

  @override
  String get soundboardSendFailed => 'Couldn\'t play that sound.';

  @override
  String soundboardCallBusy(int seconds) {
    return 'Too many sounds in this call, try again in ${seconds}s';
  }

  @override
  String get soundboardUnavailable => 'This sound can\'t be played here.';

  @override
  String get soundboardMuteUser => 'Mute soundboard';

  @override
  String get soundboardVolume => 'Soundboard volume';

  @override
  String get soundboardSlots => 'Soundboard sounds';

  @override
  String get soundboardUpload => 'Upload sound';

  @override
  String get soundboardUploadRequirements =>
      'Sounds can be up to 5.2 seconds long. Longer files can be trimmed before upload, and every sound is saved as a small Ogg file.';

  @override
  String get soundboardNoSlotsTitle => 'No sound slots available';

  @override
  String get soundboardNoSlotsDescription =>
      'You can\'t add more sounds. Delete a sound to make room.';

  @override
  String get soundboardLoadFailed =>
      'Couldn\'t load the sounds. Try again later.';

  @override
  String get soundboardGuildEmpty => 'This community has no sounds yet.';

  @override
  String soundboardAddedBy(String username) {
    return 'Added by $username';
  }

  @override
  String get soundboardOverSlots =>
      'Not available with the current number of slots';

  @override
  String soundboardEditSoundLabel(String name) {
    return 'Edit: $name';
  }

  @override
  String soundboardDeleteSoundLabel(String name) {
    return 'Delete: $name';
  }

  @override
  String get soundboardDeleteTitle => 'Delete sound';

  @override
  String soundboardDeleteDescription(String name) {
    return 'Delete $name? It will stop playing for everyone and anyone using it as an entrance sound loses it.';
  }

  @override
  String soundboardDeleteFailed(String detail) {
    return 'Couldn\'t delete the sound. $detail';
  }

  @override
  String get soundboardAddTitle => 'Add sound';

  @override
  String get soundboardEditTitle => 'Edit sound';

  @override
  String get soundboardNameLabel => 'Name';

  @override
  String get soundboardEmojiLabel => 'Emoji';

  @override
  String get soundboardPickEmoji => 'Pick an emoji';

  @override
  String get soundboardRemoveEmoji => 'Remove';

  @override
  String get soundboardVolumeLabel => 'Volume';

  @override
  String get soundboardUploadAction => 'Upload';

  @override
  String soundboardSaveFailed(String detail) {
    return 'Couldn\'t save the sound. $detail';
  }

  @override
  String get soundboardTrimTitle => 'Trim sound';

  @override
  String get soundboardTrimHelp =>
      'Drag the handles to choose up to 5.2 seconds of audio. The selected region is what gets uploaded.';

  @override
  String get soundboardTrimUse => 'Use selection';

  @override
  String get soundboardTrimPlay => 'Play selection';

  @override
  String soundboardTrimSelection(String length, String limit) {
    return 'Selection: $length (max $limit)';
  }

  @override
  String soundboardTrimRange(String start, String end) {
    return '$start → $end';
  }

  @override
  String soundboardTrimSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String soundboardTrimTooLarge(String limit) {
    return 'Trimmed clip is over the $limit size limit. Try a shorter selection.';
  }

  @override
  String get soundboardTrimDecodeFailed => 'Could not decode this audio file.';

  @override
  String get soundboardTrimStart => 'Selection start';

  @override
  String get soundboardTrimEnd => 'Selection end';

  @override
  String get permissionUseSoundboard => 'Use soundboard';

  @override
  String get permissionUseSoundboardDescription =>
      'Play sounds from the soundboard in voice channels.';

  @override
  String get permissionUseSoundboardChannelDescription =>
      'Play sounds from the soundboard in this voice channel.';

  @override
  String get permissionUseExternalSounds => 'Use external sounds';

  @override
  String get permissionUseExternalSoundsDescription =>
      'Play soundboard sounds from other communities in voice channels.';

  @override
  String get permissionUseExternalSoundsChannelDescription =>
      'Play soundboard sounds from other communities in this voice channel.';

  @override
  String get premiumPagePerkSoundboard =>
      'Use soundboard sounds from your communities in any voice channel or call';

  @override
  String get joinSoundPlayOthers => 'Play other people\'s entrance sounds';

  @override
  String get joinSoundPlayOthersDescription =>
      'When this is off, you hear only the regular join sound.';

  @override
  String get joinSoundLabel => 'Sound';

  @override
  String get joinSoundNone => 'None';

  @override
  String get joinSoundMissing => 'Sound not available';

  @override
  String get joinSoundDefault => 'Default sound';

  @override
  String get joinSoundEarlier => 'Your earlier entrance sound';

  @override
  String get joinSoundAllHint =>
      'Plays when you join a voice channel in a community that has no entrance sound of its own.';

  @override
  String get joinSoundGuildHint =>
      'Plays when you join a voice channel in this community.';

  @override
  String get joinSoundInheritedHint =>
      'This community uses your entrance sound for all communities.';

  @override
  String get joinSoundEarlierTitle => 'Your earlier entrance sounds';

  @override
  String get joinSoundEarlierHint =>
      'Only you can use these, and only as your entrance sound.';

  @override
  String get joinSoundUse => 'Use';

  @override
  String joinSoundUseLabel(String name) {
    return 'Use: $name';
  }

  @override
  String joinSoundDeleteDescription(String name) {
    return 'Delete $name? This can\'t be undone, and earlier entrance sounds can\'t be added again.';
  }

  @override
  String get joinSoundSaved => 'Entrance sound saved';

  @override
  String get joinSoundSaveFailed => 'Couldn\'t save your entrance sound.';

  @override
  String get joinSoundDeleted => 'Sound deleted';

  @override
  String get joinSoundDeleteFailed => 'Couldn\'t delete that sound.';

  @override
  String joinSoundPremiumTitle(String premiumProductName) {
    return 'Entrance sounds with $premiumProductName';
  }

  @override
  String get joinSoundPremiumDescription =>
      'Pick a soundboard sound that plays for everyone when you join a voice channel.';

  @override
  String get joinSoundDisabled =>
      'Entrance sounds are not enabled on this instance.';

  @override
  String voiceStreamViewersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count watching',
      one: '1 watching',
    );
    return '$_temp0';
  }

  @override
  String get voiceStreamSpectators => 'Spectators';

  @override
  String voiceStreamSpectatorsHeader(int count) {
    return 'Spectators - $count';
  }

  @override
  String voiceStreamSpectatorOpenProfile(String displayName) {
    return 'View profile for $displayName';
  }

  @override
  String get voiceStreamSpectatorOnPhone => 'On a phone';

  @override
  String get voiceDetailsTabs => 'Voice connection details';

  @override
  String get voiceDetailsConnection => 'Connection';

  @override
  String get voiceDetailsPrivacy => 'Privacy';

  @override
  String get voiceDetailsOpen => 'Connection stats';

  @override
  String get voicePrivacyEncrypted => 'End-to-end encrypted';

  @override
  String get voicePrivacySettingUp => 'Setting up encryption';

  @override
  String get voicePrivacyAlone => 'No one else is here yet';

  @override
  String get voicePrivacyAloneHint =>
      'You\'re the only one here. A privacy code shows up once someone else joins.';

  @override
  String get voicePrivacyCode => 'Privacy code';

  @override
  String get voicePrivacyCodeHint => 'Everyone in the call sees the same code.';

  @override
  String get voicePrivacyCodeWaiting =>
      'Your privacy code shows up here once encryption is set up.';

  @override
  String get voicePrivacyCopyCode => 'Copy code';

  @override
  String get voicePrivacyStreams => 'Streams';

  @override
  String get voicePrivacyStreamSecuring => 'Securing stream';

  @override
  String get voicePrivacyStreamNotWatched => 'Watch to see the code';

  @override
  String get voicePrivacyStreamNoViewers => 'No viewers yet';

  @override
  String get voicePrivacyPreviewsNote =>
      'Preview images aren\'t end-to-end encrypted.';

  @override
  String get voicePrivacyPeople => 'People';

  @override
  String get voicePrivacyCallMember => 'Call member';

  @override
  String get voiceVerifyAction => 'Verify';

  @override
  String get voiceVerified => 'Verified';

  @override
  String get voiceVerifyEncryption => 'Verify encryption';

  @override
  String voiceVerifyCompare(String name) {
    return 'Compare these numbers with $name.';
  }

  @override
  String get voiceVerifyMark => 'Mark as verified';

  @override
  String get voiceVerifyRotationNote =>
      'The code changes every call unless you both use a saved identity.';

  @override
  String get voiceVerifyOnlyThisCall => 'Verified for this call only.';

  @override
  String get voiceVerifyFailed =>
      'Couldn\'t save this verification. Try again.';

  @override
  String get privacyVoiceEncryptionTitle => 'Voice encryption';

  @override
  String get privacySavedIdentityLabel => 'Use a saved identity on this device';

  @override
  String privacySavedIdentityDescription(String productName) {
    return 'Keeps your verification codes the same between calls. This device\'s public key is stored with $productName.';
  }

  @override
  String get voiceStatsPacketLoss => 'Packet loss';

  @override
  String voiceStatsPercent(String percent) {
    return '$percent%';
  }

  @override
  String get voiceStatsPingGraph => 'Latency graph';

  @override
  String get voiceVideoPaused => 'Video paused to keep the call smooth';

  @override
  String get voiceVideoUndecodable =>
      'Can\'t play this video on your device. Switching to a format that works.';

  @override
  String get voiceVideoFrozen => 'Video is frozen';

  @override
  String get voiceVideoOpening => 'Opening stream';

  @override
  String get voiceShareEndedTitle => 'Screen share ended';

  @override
  String get voiceShareEndedDescription =>
      'The screen share source stopped sending video, so your screen share was stopped.';

  @override
  String get voiceShareEndedEncodeFailed =>
      'Your screen share stopped because your computer couldn\'t encode it. Try sharing again.';

  @override
  String get voiceShareEndedCallFull =>
      'Your screen share stopped because this call can\'t take more video right now. Try again in a few minutes.';

  @override
  String get voiceShareEndedNotSecured =>
      'Your screen share stopped because it couldn\'t be encrypted. Try sharing again.';

  @override
  String get voiceShareEndedLocked =>
      'Your screen share stopped because your phone was locked.';

  @override
  String get voiceShareAppHidden =>
      'The app you\'re sharing isn\'t on screen, so others may not see it.';

  @override
  String get voiceShareEndedFailed =>
      'Your screen share stopped and couldn\'t restart. Try sharing again.';

  @override
  String get voiceCameraEncodeFailed =>
      'Your camera turned off because your computer couldn\'t encode its video. Try turning it on again.';

  @override
  String get voiceShareEndedEncodeFailedPhone =>
      'Your screen share stopped because your device couldn\'t encode it. Try sharing again.';

  @override
  String get voiceCameraEncodeFailedPhone =>
      'Your camera turned off because your device couldn\'t encode its video. Try turning it on again.';

  @override
  String get voiceStreamStop => 'Stop';

  @override
  String voiceStreamStoppedWatching(String name) {
    return 'Stopped watching $name';
  }

  @override
  String get voiceStreamSwitch => 'Switch stream';

  @override
  String get voiceStreamWatching => 'Watching';

  @override
  String get voiceStreamWatchingNow => 'Watching now';

  @override
  String voiceStreamEnded(String name) {
    return '$name stopped sharing';
  }

  @override
  String voiceStreamOthersLive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other streams are live',
      one: '1 other stream is live',
    );
    return '$_temp0';
  }

  @override
  String voiceStreamWatchPerson(String name) {
    return 'Watch $name\'s screen';
  }

  @override
  String get voiceStreamHideChat => 'Hide chat';

  @override
  String get voiceWatchNotSecured =>
      'Couldn\'t secure this stream. Try watching again.';

  @override
  String get voiceWatchFailed =>
      'Couldn\'t keep this stream playing. Try watching again.';

  @override
  String voiceShareFramerateLowered(int framerate) {
    return 'Lowered to $framerate FPS to keep up';
  }

  @override
  String get voiceQualityEntitlement =>
      'Your stream quality changed to match your plan.';

  @override
  String get voiceQualityChannel =>
      'Quality is limited by this channel\'s settings.';

  @override
  String get voiceQualityCommunity =>
      'Quality is limited by this community\'s settings.';

  @override
  String voiceQualityStaff(String productName) {
    return 'Quality for this call is limited by $productName staff.';
  }

  @override
  String voiceQualityNodeBusy(String productName) {
    return '$productName\'s voice service is busy, so quality is lowered for now.';
  }

  @override
  String get voiceQualityOverLimit =>
      'Your video went over its quality limit and has been paused.';

  @override
  String get voiceQualityRestored => 'Quality is back to normal.';

  @override
  String voiceSoftwareEncoderPhone(String codec) {
    return 'Your device can\'t use its video hardware for this screen share ($codec). Quality may be lower and the battery may drain faster.';
  }

  @override
  String voiceSoftwareEncoder(String codec) {
    return 'Screen share is using software encoding ($codec). Quality may be reduced and CPU usage increased. Your GPU may not support hardware encoding for this codec.';
  }

  @override
  String get voiceShareWindowMinimized =>
      'The window you\'re sharing is minimized. Restore it so others can see it.';

  @override
  String get screenShareCursor => 'Show cursor';

  @override
  String get screenShareCursorDescription =>
      'Automatic shows the cursor when you share a screen and hides it when you share a window. Pick Never if a game\'s own cursor disappears while you share it.';

  @override
  String get screenShareCursorAutomatic => 'Automatic';

  @override
  String get screenShareCursorAlways => 'Always';

  @override
  String get screenShareCursorNever => 'Never';

  @override
  String get voicePanelConnecting => 'Connecting...';

  @override
  String get voicePanelSecuring => 'Securing...';

  @override
  String get voicePanelReconnecting => 'Reconnecting...';

  @override
  String get voicePanelConnected => 'Voice connected';

  @override
  String get voicePanelPoorConnection => 'Poor connection';

  @override
  String get voicePanelFailedTimeout => 'Timed out';

  @override
  String get voicePanelFailedNoReply => 'No reply';

  @override
  String get voicePanelFailedRefused => 'Couldn\'t join';

  @override
  String get voicePanelFailedNoRoute => 'No route';

  @override
  String get voicePanelFailedUnavailable => 'Voice unavailable';

  @override
  String get voicePanelFailedLost => 'Disconnected';

  @override
  String get voicePanelFailedEngine => 'Voice error';

  @override
  String get voicePanelReasonTimeout =>
      'The voice server took too long to answer.';

  @override
  String get voicePanelReasonNoReply =>
      'Fluxer didn\'t reply to the join in time.';

  @override
  String get voicePanelReasonRefused =>
      'The voice server turned down the join.';

  @override
  String get voicePanelReasonNoRoute => 'Your network seems to block UDP.';

  @override
  String get voicePanelReasonUnavailable =>
      'No voice server can take the call.';

  @override
  String get voicePanelReasonLost => 'The connection kept dropping.';

  @override
  String get voicePanelReasonEngine => 'The voice engine hit an error.';

  @override
  String get voicePanelReasonTransport =>
      'Fluxer couldn\'t reach the voice server.';

  @override
  String get voicePanelPriorityOn => 'Priority speaker on';

  @override
  String get voicePanelStreaming => 'Streaming';

  @override
  String get voicePanelYourScreen => 'Your screen';

  @override
  String get voicePanelWindow => 'A window';

  @override
  String voicePanelSourceAndCamera(String sourceName) {
    return '$sourceName and camera';
  }

  @override
  String get voicePanelMuteStreamAudio => 'Mute stream audio';

  @override
  String get voicePanelUnmuteStreamAudio => 'Unmute stream audio';

  @override
  String get voicePanelTurnOnCamera => 'Turn on camera';

  @override
  String get voicePanelTurnOffCamera => 'Turn off camera';

  @override
  String get voiceSpeakingWithPriority => 'Speaking with priority';

  @override
  String get voiceDetailsExcellent => 'Excellent connection';

  @override
  String get voiceDetailsGood => 'Good connection';

  @override
  String get voiceDetailsUnstable => 'Unstable connection';

  @override
  String get voiceDetailsConnectingHint => 'Reaching the voice server.';

  @override
  String get voiceDetailsSecuringHint =>
      'Exchanging end-to-end encryption keys with everyone in the call.';

  @override
  String get voiceDetailsReconnectingHint =>
      'The connection dropped for a moment. Fluxer is getting you back in.';

  @override
  String get voiceDetailsMeasuringHint =>
      'Audio is connected. Measuring the connection quality.';

  @override
  String voiceDetailsSmoothHint(String ping) {
    return 'Audio is flowing smoothly at $ping.';
  }

  @override
  String voiceDetailsLossHint(String loss) {
    return '$loss of incoming audio is getting lost, so people may sound choppy.';
  }

  @override
  String voiceDetailsLatencyHint(String ping) {
    return 'Audio takes $ping to make the round trip, so replies may feel delayed.';
  }

  @override
  String get voiceDetailsAdviceTimeout =>
      'The server may be busy. Wait a moment, then try again.';

  @override
  String get voiceDetailsAdviceCheckConnection =>
      'Check your internet connection, then try again.';

  @override
  String get voiceDetailsAdviceRefused =>
      'The channel may be full, or it may need a newer version of Fluxer.';

  @override
  String get voiceDetailsAdviceNoRoute =>
      'Voice calls need UDP. Try another network, or ask whoever runs this one to allow UDP.';

  @override
  String get voiceDetailsAdviceUnavailable =>
      'This usually clears up within a minute.';

  @override
  String get voiceDetailsAdviceLost =>
      'Check your internet connection, then join again.';

  @override
  String get voiceDetailsAdviceEngine =>
      'Try again. If it keeps happening, copy the voice diagnostics for a bug report.';

  @override
  String get voiceDetailsAverage => 'Average';

  @override
  String get voiceDetailsAudio => 'Audio';

  @override
  String get voiceDetailsProcessingRaw => 'Direct input, raw';

  @override
  String get voiceDetailsProcessingFocused => 'Focused voice';

  @override
  String get voiceDetailsProcessingEnhanced =>
      'Custom, enhanced noise suppression';

  @override
  String get voiceDetailsProcessingStandard =>
      'Custom, standard noise suppression';

  @override
  String get voiceDetailsProcessingNone => 'Custom, no noise suppression';

  @override
  String get voiceDetailsPushToTalk => 'Push to talk';

  @override
  String voiceDetailsPushToTalkHint(String key) {
    return 'Hold $key to talk';
  }

  @override
  String get voiceDetailsPushToTalkNoKey =>
      'Hold your push to talk key to talk';

  @override
  String get voiceDetailsVoiceActivity => 'Voice activity';

  @override
  String get voiceDetailsVoiceActivityHint => 'Sends when you speak';

  @override
  String get voiceDetailsSelfMuted => 'Your microphone is muted';

  @override
  String get voiceDetailsSelfDeafened => 'You are deafened and muted';

  @override
  String get voiceDetailsModeratorMuted =>
      'Others cannot hear you until a moderator unmutes you';

  @override
  String get voiceDetailsModeratorDeafened =>
      'You cannot hear or speak until a moderator lets you';

  @override
  String get voiceDetailsPriority => 'Priority speaker';

  @override
  String get voiceDetailsPriorityActive => 'On, other people sound quieter';

  @override
  String get voiceDetailsPriorityAvailable =>
      'Hold your priority speaker key to talk over others';

  @override
  String get voiceDetailsStreams => 'Your streams';

  @override
  String voiceDetailsStreamingSource(String sourceName) {
    return 'Streaming $sourceName';
  }

  @override
  String get voiceDetailsStreamingScreen => 'Streaming your screen';

  @override
  String get voiceDetailsStreamingWindow => 'Streaming a window';

  @override
  String get voiceDetailsStreamAudioShared => 'Sharing audio';

  @override
  String get voiceDetailsStreamAudioMuted => 'Audio muted';

  @override
  String get voiceDetailsStreamAudioNone => 'No audio';

  @override
  String get voiceDetailsCamera => 'Camera';

  @override
  String get voiceDetailsCameraHint => 'Everyone in the call can see you';

  @override
  String voiceDetailsVerified(int verified, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$verified of $total people verified',
      one: '$verified of 1 person verified',
    );
    return '$_temp0';
  }

  @override
  String get voiceJoinSheetDirect => 'Direct connection';

  @override
  String get voiceJoinSheetPeopleNow => 'In voice now';

  @override
  String get voiceJoinSheetEmpty => 'Nobody is here yet';

  @override
  String voiceJoinSheetThreePeople(String first, String second, String third) {
    return '$first, $second and $third';
  }

  @override
  String voiceJoinSheetPeopleAndOthers(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '$count other',
    );
    return '$first, $second and $_temp0';
  }

  @override
  String get voiceJoinSheetWatch => 'Join and watch';

  @override
  String voiceJoinSheetWatchPerson(String name) {
    return 'Join and watch $name';
  }

  @override
  String stageJoinSheetLiveIn(String live, String channel) {
    return '$live in $channel';
  }

  @override
  String get stageJoinSheetSharingScreen => 'Sharing screen';

  @override
  String get stageJoinSheetCameraOn => 'Camera on';

  @override
  String get stageJoinSheetSeeAll => 'See all';

  @override
  String stageJoinSheetSeeEveryone(int count) {
    return 'See everyone on stage, $count';
  }

  @override
  String stageJoinSheetPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '$count person',
    );
    return '$_temp0';
  }

  @override
  String stageJoinSheetListeningRaiseHand(String listening) {
    return '$listening. You can raise your hand to speak.';
  }

  @override
  String get stageJoinSheetWaiting =>
      'A moderator will start it soon. You can join now and wait.';

  @override
  String get stageJoinSheetRole => 'How to join';

  @override
  String stageJoinSheetSpeakerWith(String names) {
    return 'Go on stage with $names';
  }

  @override
  String get stageJoinSheetSpeakerFirst => 'Be the first on stage';

  @override
  String get stageJoinSheetAudience => 'Audience';

  @override
  String stageJoinSheetAudienceWith(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Listen with $count others',
      one: 'Listen with $count other',
      zero: 'Listen without speaking',
    );
    return '$_temp0';
  }
}
