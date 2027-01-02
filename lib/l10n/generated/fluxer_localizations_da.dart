// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class FluxerLocalizationsDa extends FluxerLocalizations {
  FluxerLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get chatJumpToPresent => 'Gå til nyeste';

  @override
  String get chatViewingOlderMessages => 'Du ser ældre beskeder';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Gå til første ulæste besked';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Markér som læst';

  @override
  String get chatNewMessagesBarMarkRead => 'Markér som læst';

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

    return '$unreadCountString+ nye beskeder siden $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nye beskeder',
      one: '$unreadCount ny besked',
    );
    return '$_temp0 siden $compactTime';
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

    return '$unreadCountString+ nye siden $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nye',
      one: '$unreadCount ny',
    );
    return '$_temp0 siden $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Noget er galt med instansen.\nDet burde være fikset om et øjeblik!';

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
  String get gatewayReconnectingToast => 'Opretter forbindelse igen …';

  @override
  String get gatewayReconnectTryAgain => 'Prøv igen';

  @override
  String get gatewayConnectedToast => 'Forbundet';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Du er offline. Fluxer opretter forbindelse igen, når du er online.';

  @override
  String get sessionExpiredToast =>
      'Din session er udløbet. Log venligst ind igen.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Din konto bliver slettet den $date. Hvis du logger ind inden da, annulleres sletningen.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Din konto er planlagt til sletning. Hvis du logger ind inden sletningsdatoen, annulleres den.';

  @override
  String get accountDeletionImmediateNotice =>
      'Vi sletter din konto nu. Hvis din konto har en e-mailadresse, sender vi dig en e-mail, når det er gjort.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Vi sletter din konto nu.';

  @override
  String get accountDisabledNotice =>
      'Din konto er deaktiveret. Log ind igen, når du vil bruge den.';

  @override
  String splashStartupFailed(String error) {
    return 'Kunne ikke starte: $error';
  }

  @override
  String get retry => 'Prøv igen';

  @override
  String get splashConnectionLost => 'Forbindelsen blev afbrudt';

  @override
  String get splashViewOnStatusPage => 'Se på status-siden';

  @override
  String get splashConnectionIssuesPrompt => 'Forbindelsesproblemer?';

  @override
  String get splashStatusPageLink => 'Status-side';

  @override
  String get splashReadIncident => 'Læs hændelse';

  @override
  String get splashIncidentHistory => 'Hændelseshistorik';

  @override
  String get nagbarLearnMore => 'Læs mere';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Vedligeholdelse er planlagt til $localizedTime. Forventet varighed: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Vedligeholdelse er i gang. Forventet varighed: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Vedligeholdelse er afsluttet.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hej $displayName, fuldfør oprettelsen af din konto, så du ikke mister adgang til den.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hej $displayName, bekræft venligst din e-mailadresse.';
  }

  @override
  String get verificationResendEmail => 'Send mail igen';

  @override
  String get verificationEmailSent =>
      'Bekræftelsesmail sendt. Tjek din indbakke.';

  @override
  String get verificationEmailRateLimited =>
      'Du har anmodet om for mange bekræftelsesmails. Vent et øjeblik, og prøv igen.';

  @override
  String get nagbarOpenSettings => 'Åbn indstillinger';

  @override
  String get systemPermissionSettingsTitle => 'Aktivér tilladelse';

  @override
  String get systemPermissionSettingsOpenSettings => 'Åbn indstillinger';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName har ikke adgang til din mikrofon. Du kan aktivere den i din enheds privatlivsindstillinger.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName har ikke adgang til dit kamera. Du kan aktivere det i din enheds privatlivsindstillinger.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName har ikke adgang til dit fotobibliotek. Du kan aktivere det i din enheds privatlivsindstillinger.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName har ikke tilladelse til at sende notifikationer. Du kan aktivere det i dine enhedsindstillinger.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Dit abonnement kunne ikke fornyes, men du har stadig adgang til $productName-fordele indtil $graceDate. Gør noget nu, ellers mister du alle fordele.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Dit $productName-abonnement kunne ikke fornyes. Du beholder dine $productName-fordele indtil $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Dit $productName-abonnement er udløbet. Forny nu for at beholde dine fordele.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Dit $productName-abonnement er udløbet.';
  }

  @override
  String get nagbarManageSubscription => 'Administrer abonnement';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Velkommen til $productFullName. Udforsk dine $productName-fordele og administrer dit abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Se $productName-funktioner';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Du har en ny gavekode, der venter i din gavebeholdning.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Du har $count nye gavekoder, der venter i din gavebeholdning.';
  }

  @override
  String get nagbarViewGiftInventory => 'Se gaveoversigt';

  @override
  String get nagbarVisionaryMfa =>
      'Aktivér totrinsgodkendelse for at beskytte din Visionary-konto.';

  @override
  String get nagbarEnableMfa => 'Aktivér 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Aktivér notifikationer, så du ikke går glip af beskeder og omtaler.';

  @override
  String get nagbarEnableNotifications => 'Slå notifikationer til';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Indtast venligst en gyldig e-mailadresse.';

  @override
  String get password => 'Adgangskode';

  @override
  String get forgotPassword => 'Glemt din adgangskode?';

  @override
  String get logIn => 'Log ind';

  @override
  String get logInWithPasskey => 'Log ind med en adgangsnøgle';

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
          'Ved at logge ind accepterer du <terms>Servicevilkårene</terms> og <privacy>Fortrolighedspolitikken</privacy>.',
      'terms':
          'Ved at logge ind accepterer du <terms>Servicevilkårene</terms>.',
      'other':
          'Ved at logge ind accepterer du <privacy>Fortrolighedspolitikken</privacy>.',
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
    return 'Fortsæt med $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Log ind med din organisations udbyder af single sign-on.';

  @override
  String get failedToStartSso => 'Kunne ikke starte SSO';

  @override
  String get ssoCancelled => 'SSO-login blev annulleret';

  @override
  String preferSso(String provider) {
    return 'Foretrækker du at bruge SSO? Fortsæt med $provider.';
  }

  @override
  String get needAccountPrompt => 'Har du brug for en konto? ';

  @override
  String get register => 'Registrer';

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
  String get orDivider => 'ELLER';

  @override
  String get cancel => 'Annuller';

  @override
  String get ipAuthCheckEmail => 'Tjek din e-mail';

  @override
  String ipAuthDescription(String email) {
    return 'Vi har sendt et link til din e-mail for at godkende dette login. Åbn venligst din indbakke for $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Forbindelsen blev afbrudt';

  @override
  String get ipAuthConnectionLostDescription =>
      'Vi mistede forbindelsen, mens vi ventede på godkendelse. Prøv igen.';

  @override
  String get ipAuthLinkExpired => 'Login-link udløbet';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Dette godkendelseslink er udløbet. Log venligst ind igen.';

  @override
  String get ipAuthResendEmail => 'Send mail igen';

  @override
  String get ipAuthResent => 'Sendt igen';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Tilbage';

  @override
  String get next => 'Næste';

  @override
  String get create => 'Opret';

  @override
  String get mfaTitle => 'Tofaktorgodkendelse';

  @override
  String get mfaChooseMethod => 'Vælg en bekræftelsesmetode';

  @override
  String get mfaMethodTotp => 'Godkendelsesapp';

  @override
  String get mfaMethodWebauthn => 'Sikkerhedsnøgle/adgangsnøgle';

  @override
  String get mfaTotpDescription =>
      'Indtast den 6-cifrede kode fra din godkendelsesapp eller en af dine backupkoder.';

  @override
  String get mfaCodeLabel => 'Kode';

  @override
  String get mfaTryAnotherMethod => 'Prøv en anden metode';

  @override
  String get mfaPasskeyUnavailable =>
      'Adgangsnøgler fra denne instans virker ikke i denne app, og din konto har ingen anden bekræftelsesmetode. Log ind på nettet i stedet.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Prøv sikkerhedsnøgle/adgangsnøgle i stedet';

  @override
  String get mfaUseBackupCode => 'Brug en backupkode';

  @override
  String get mfaUseAuthenticatorCode => 'Brug en kode fra din godkendelsesapp';

  @override
  String get accountSelectorTitle => 'Vælg en konto';

  @override
  String get accountSelectorDescription =>
      'Vælg en konto for at fortsætte, eller tilføj en anden.';

  @override
  String get accountAdd => 'Tilføj en konto';

  @override
  String get accountRemoveDescription =>
      'Dette fjerner den gemte session for denne konto.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Log ud af $identifier?';
  }

  @override
  String get accountExpired => 'Udløbet';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Din session for $name er udløbet. Log ind igen.';
  }

  @override
  String get accountManageTitle => 'Administrer konti';

  @override
  String get accountSwitchFailed => 'Kunne ikke skifte konto. Prøv igen.';

  @override
  String get profileTabMenuSwitchAccounts => 'Skift konto';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Angiv status';

  @override
  String get statusOnlineStatusSection => 'Onlinestatus';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inaktiv';

  @override
  String get statusDnd => 'Forstyr ikke';

  @override
  String get statusInvisible => 'Usynlig';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Indtil jeg ændrer den';

  @override
  String get statusDontClear => 'Behold';

  @override
  String get statusFor10Seconds => 'I 10 sekunder';

  @override
  String get statusClearAfter10Seconds => '10 sekunder';

  @override
  String get statusClearAfter15Minutes => '15 minutter';

  @override
  String get statusClearAfter30Minutes => '30 minutter';

  @override
  String get statusClearAfter1Hour => '1 time';

  @override
  String get statusClearAfter3Hours => '3 timer';

  @override
  String get statusClearAfter4Hours => '4 timer';

  @override
  String get statusClearAfter8Hours => '8 timer';

  @override
  String get statusClearAfter24Hours => '24 timer';

  @override
  String get statusClearAfter3Days => '3 dage';

  @override
  String get statusDndDescription =>
      'Du modtager ikke notifikationer på computeren';

  @override
  String get statusInvisibleDescription => 'Du vises som offline';

  @override
  String get customStatusSetTitle => 'Angiv tilpasset status';

  @override
  String get customStatusCurrentHint => 'Tilpasset status';

  @override
  String get customStatusClear => 'Ryd brugerdefineret status';

  @override
  String get customStatusPlaceholder => 'Hvad sker der?';

  @override
  String get customStatusChooseEmoji => 'Vælg en emoji';

  @override
  String get customStatusClearAfter => 'Ryd efter';

  @override
  String get customStatusSave => 'Gem';

  @override
  String get accountActive => 'Aktiv konto';

  @override
  String get signOut => 'Log ud';

  @override
  String get suspendedTemporaryTitle => 'Konto suspenderet';

  @override
  String get suspendedBannedTitle => 'Konto udelukket';

  @override
  String get suspendedClosedTitle => 'Konto lukket';

  @override
  String get suspendedWhatHappened => 'Hvad der skete';

  @override
  String get suspendedWhy => 'Hvorfor';

  @override
  String get suspendedHowWeDecided => 'Sådan traf vi afgørelsen';

  @override
  String get suspendedHowToAppeal => 'Sådan klager du';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Besked fra vores team: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Afgørelses-ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regel: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Hvis du mener, at vi har taget fejl, så send en e-mail til $email, og skriv dit brugernavn.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Hvis du mener, at vi har taget fejl, så send en e-mail til $email senest $deadline. Skriv afgørelses-ID\'et og dit brugernavn. Det er gratis at klage, og en person gennemgår hver klage.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Hvis du mener, at vi har taget fejl, så send en e-mail til $email senest $deadline. Skriv fra e-mailadressen på din konto, hvis du kan, og angiv afgørelses-ID\'et. Det er gratis at klage, og en person gennemgår hver klage.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Hvis du vil bede os om at slette din konto og dine data, så send en e-mail til $email fra adressen på din konto.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Hvis du vil bede os om at slette din konto og dine data, så send en e-mail til $email, og skriv dit brugernavn.';
  }

  @override
  String get suspendedBackToLogin => 'Tilbage til login';

  @override
  String get forgotPasswordTitle => 'Glemt din adgangskode?';

  @override
  String get forgotPasswordDescription =>
      'Indtast din e-mailadresse, så sender vi dig et link til at nulstille din adgangskode.';

  @override
  String get forgotPasswordSubmit => 'Send link til nulstilling';

  @override
  String get forgotPasswordSentTitle => 'Tjek din e-mail';

  @override
  String get forgotPasswordSentDescription =>
      'Vi har sendt instruktioner til nulstilling af adgangskode til din e-mailadresse. Tjek venligst din indbakke og følg linket for at nulstille din adgangskode.';

  @override
  String get forgotPasswordBackToLogin => 'Tilbage til login';

  @override
  String get resetPasswordTitle => 'Angiv ny adgangskode';

  @override
  String get resetPasswordDescription =>
      'Indtast din nye adgangskode nedenfor for at fuldføre nulstillingsprocessen.';

  @override
  String get resetPasswordNewPassword => 'Ny adgangskode';

  @override
  String get resetPasswordConfirm => 'Bekræft ny adgangskode';

  @override
  String get resetPasswordSubmit => 'Nulstil adgangskode';

  @override
  String get resetPasswordMismatch => 'Adgangskoder stemmer ikke overens.';

  @override
  String get recoverAccountTitle => 'Gendan din konto';

  @override
  String get recoverAccountDescription =>
      'Indtast dit brugernavn og den gendannelsesnøgle, du fik fra dit gendannelsessæt, og vælg derefter en ny adgangskode.';

  @override
  String get recoverAccountNoKit =>
      'Ingen gendannelsespakke? Bed en administrator af denne instans om et link til nulstilling af adgangskode.';

  @override
  String get recoveryKitTitle => 'Dit gendannelsessæt';

  @override
  String get recoveryKitCreatedDescription =>
      'Hvis du glemmer din adgangskode, er dette kit den eneste måde at komme ind i din konto igen. Opbevar det et sikkert sted, f.eks. i en adgangskodeadministrator eller som en udskrift.';

  @override
  String get recoveryKitReplacedDescription =>
      'Dit gamle gendannelsessæt virker ikke længere. Opbevar dette nye et sikkert sted.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Din adgangskode er nulstillet. Dit gamle gendannelsessæt virker ikke længere. Opbevar dette nye et sikkert sted.';

  @override
  String get recoveryKitWarning =>
      'Alle med denne nøgle kan nulstille din adgangskode. Del den aldrig.';

  @override
  String get recoveryKitKeyLabel => 'Gendannelsesnøgle';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName gendannelsessæt';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Opbevar denne side et sikkert sted. Hvis du glemmer din adgangskode, kan du bruge den til at få adgang til din konto igen. Enhver med denne gendannelsesnøgle kan nulstille din adgangskode, så del den aldrig.';

  @override
  String get recoveryKitInstanceLabel => 'Instans';

  @override
  String get recoveryKitCreatedAtLabel => 'Oprettet';

  @override
  String get recoveryKitQrCaption =>
      'Scan for at åbne genoprettelsessiden med dine oplysninger udfyldt.';

  @override
  String get recoveryKitStepsTitle => 'Sådan gendanner du din konto';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Gå til $recoverUrl eller scan QR-koden.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Indtast dit brugernavn og denne gendannelsesnøgle.';

  @override
  String get recoveryKitStepPassword =>
      'Vælg en ny adgangskode. Du får et nyt gendannelsessæt, og dette holder op med at virke.';

  @override
  String get recoveryKitBackupCodesTitle => 'To-faktor backupkoder';

  @override
  String get recoveryKitBackupCodesNote =>
      'Hver kode kan bruges én gang i stedet for din godkendelsesapp.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Kunne ikke indlæse dine backupkoder.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Medtag mine backupkoder til totrinsbekræftelse i det gemte billede';

  @override
  String get recoveryKitCopy => 'Kopiér';

  @override
  String get recoveryKitCopied => 'Gendannelsesnøgle kopieret';

  @override
  String get recoveryKitSaveImage => 'Gem billede';

  @override
  String get recoveryKitSaved => 'Gendannelsessæt gemt';

  @override
  String get recoveryKitSavedToPhotos => 'Gendannelsessæt gemt i Fotos';

  @override
  String get recoveryKitSaveFailed =>
      'Gendannelsessættet kunne ikke gemmes. Prøv igen, eller kopiér nøglen i stedet.';

  @override
  String get recoveryKitAcknowledge =>
      'Jeg har gemt mit gendannelsessæt et sikkert sted';

  @override
  String get recoveryKitCreateFailed =>
      'Kunne ikke oprette dit gendannelsessæt. Du kan oprette et senere i dine kontoindstillinger.';

  @override
  String get recoveryKitSectionTitle => 'Gendannelsessæt';

  @override
  String get recoveryKitSectionDescription =>
      'Gør det muligt at nulstille din adgangskode, hvis du glemmer den.';

  @override
  String get recoveryKitNone => 'Du har endnu ikke et gendannelsessæt';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Oprettet $time';
  }

  @override
  String get recoveryKitCreate => 'Opret gendannelsessæt';

  @override
  String get recoveryKitCreateNew => 'Opret et nyt sæt';

  @override
  String get recoveryKitReplaceTitle => 'Opret et nyt gendannelsessæt?';

  @override
  String get recoveryKitReplaceDescription =>
      'Dit nuværende kit holder op med at virke, så snart det nye er oprettet.';

  @override
  String get recoveryKitReminderTitle => 'Gem et gendannelsessæt';

  @override
  String get recoveryKitReminderBody =>
      'Din konto har ingen e-mailadresse. Hvis du glemmer din adgangskode, er et gendannelsessæt den eneste vej tilbage. Det tager kun et minut.';

  @override
  String get registerUsernameSignInHint =>
      'Du logger ind med dette brugernavn. Vælg et, du vil huske.';

  @override
  String get registerUsernameTaken => 'Dette brugernavn er allerede taget';

  @override
  String get registerUsernameAvailable => 'Brugernavnet er ledigt';

  @override
  String get claimAccountUsernameDescription =>
      'Gør krav på din konto ved at vælge et brugernavn og en adgangskode. Du logger ind med dem, så vælg nogle, du kan huske.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Din konto er endnu ikke gjort krav på. Uden et brugernavn og en adgangskode vil du ikke kunne logge ind fra andre enheder, og du kan miste adgangen til din konto. Gør din konto krav på nu for at sikre den.';

  @override
  String get registerTitle => 'Opret en konto';

  @override
  String get registerDisplayName => 'Visningsnavn (valgfrit)';

  @override
  String get registerDisplayNameHint => 'Hvad skal folk kalde dig?';

  @override
  String get registerUsername => 'Brugernavn (valgfrit)';

  @override
  String get registerUsernameHint =>
      'Lad feltet være tomt for et tilfældigt brugernavn';

  @override
  String get registerUsernameTagHint =>
      'Et 4-cifret tag vil blive tilføjet automatisk for at sikre unikhed';

  @override
  String get registerDateOfBirth => 'Fødselsdato';

  @override
  String get registerDateOfBirthDone => 'Færdig';

  @override
  String get registerDateOfBirthNotSet => 'Ikke angivet';

  @override
  String get registerMonth => 'Måned';

  @override
  String get registerDay => 'Dag';

  @override
  String get registerYear => 'År';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Jeg accepterer <terms>Servicevilkårene</terms> og <privacy>Fortrolighedspolitikken</privacy>',
      'terms': 'Jeg accepterer <terms>Servicevilkårene</terms>',
      'other': 'Jeg accepterer <privacy>Fortrolighedspolitikken</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Jeg accepterer, at denne instans har nultolerance over for stødende indhold og krænkende brugere, og at dens administratorer kan fjerne indhold og konti, der bryder disse regler.';

  @override
  String get registerConfirmPassword => 'Bekræft adgangskode';

  @override
  String get registerSubmit => 'Opret konto';

  @override
  String get registerHaveAccount => 'Har du allerede en konto? ';

  @override
  String get registerPendingApproval =>
      'Din kontoanmodning afventer godkendelse. Du kan logge ind, når en administrator har godkendt den.';

  @override
  String get registerClosed =>
      'Registrering er i øjeblikket lukket. Brug et registreringslink fra en administrator for at oprette en konto.';

  @override
  String get passkeyNoCredentials =>
      'Ingen passkeys fundet til denne app. Log ind med e-mail og adgangskode i stedet.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Denne enhed har ingen adgangsnøgle til denne konto. Brug den enhed eller adgangskodeadministrator, hvor du gemte den.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys understøttes ikke på denne enhed.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys er ikke konfigureret til denne app. Log ind med e-mail og adgangskode i stedet.';

  @override
  String get passkeyTimeout => 'Passkey-godkendelse udløb. Prøv igen.';

  @override
  String get passkeyFailed =>
      'Adgangskoden-godkendelse mislykkedes. Prøv igen.';

  @override
  String get errorUnableToCreateAccount =>
      'Kunne ikke oprette konto. Prøv igen.';

  @override
  String get errorUnableToSignIn => 'Kunne ikke logge ind lige nu. Prøv igen.';

  @override
  String get errorServiceUnavailable =>
      'Denne instans er midlertidigt utilgængelig. Prøv igen om et øjeblik.';

  @override
  String get errorInvalidEmailOrPassword => 'Ugyldig e-mail eller adgangskode.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Ugyldigt brugernavn eller adgangskode.';

  @override
  String get errorUnableToSendResetLink =>
      'Kunne ikke sende nulstillingslink. Prøv igen.';

  @override
  String get errorUnableToResetPassword =>
      'Kunne ikke nulstille adgangskode. Prøv igen.';

  @override
  String get embedInviteJoin => 'Bliv medlem af fællesskabet';

  @override
  String get embedInviteGoTo => 'Gå til fællesskab';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount medlemmer',
      one: '$formattedCount medlem',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Ukendt invitation';

  @override
  String get embedInviteUnknownSubtitle => 'Prøv at bede om en ny invitation.';

  @override
  String get embedInviteUnavailable => 'Invitation ikke tilgængelig';

  @override
  String get embedInviteJoinGroup => 'Deltag i gruppen';

  @override
  String get embedInviteAlreadyJoined => 'Allerede medlem';

  @override
  String get embedInviteDisabled => 'Invitationer deaktiveret';

  @override
  String get embedInvitePaused =>
      'Invitationer er sat på pause for dette fællesskab.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName har registreret et potentielt raid, så nye brugere kan ikke tilmelde sig lige nu.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Dette fællesskab har sat invitationer på pause. Du kan prøve igen senere.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName har registreret et potentielt raid i dette fællesskab. Invitationer er sat på pause, så nye brugere kan ikke tilmelde sig lige nu.';
  }

  @override
  String get inviteAcceptTitle => 'Du er blevet inviteret til at deltage';

  @override
  String get inviteAcceptJoinButton => 'Bliv medlem af fællesskabet';

  @override
  String get inviteAcceptGoToButton => 'Gå til fællesskab';

  @override
  String get inviteAcceptInvitesPaused => 'Invitationer sat på pause';

  @override
  String get inviteAcceptNotFoundTitle => 'Invitation ugyldig';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Denne invitation kan være udløbet eller ugyldig.';

  @override
  String get invalidDeepLinkTitle => 'Link kunne ikke åbnes';

  @override
  String get invalidDeepLinkDescription =>
      'Dette link er muligvis brudt, kun tilgængeligt på nettet, eller du har muligvis ikke adgang. Tjek linket, og prøv igen.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Gå til startside';

  @override
  String get inviteAcceptJoinGroupButton => 'Deltag i gruppen';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Du er blevet inviteret til at deltage i en gruppe-DM af $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'en';

  @override
  String get mentionUnknownChannel => 'ukendt-kanal';

  @override
  String get channelAccessDeniedTitle => 'Adgang til kanal nægtet';

  @override
  String get channelAccessDeniedDescription =>
      'Du har ikke adgang til den kanal, hvor denne besked blev sendt.';

  @override
  String get messageJumpLinkNoAccess => 'Ingen adgang';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Delt tema';

  @override
  String get embedThemeWebOnly =>
      'Du kan kun importere temaer på web eller computer.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionær (livstid $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage med $productName',
      one: '1 dag med $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger med $productName',
      one: '1 uge med $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneder med $productName',
      one: '1 måned med $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count år med $productName',
      one: '1 år med $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Fra $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Klik for at indløse din gave!';

  @override
  String get embedGiftAlreadyRedeemed => 'Allerede indløst';

  @override
  String get embedGiftClaimAccountHelp =>
      'Fuldfør oprettelsen af din konto for at indløse denne gave.';

  @override
  String get embedGiftClaim => 'Indløs gave';

  @override
  String get embedGiftClaimAccount => 'Fuldfør kontooprettelsen for at indløse';

  @override
  String get embedGiftUnknownTitle => 'Ukendt gave';

  @override
  String get embedGiftUnknownSubtitle =>
      'Denne gavekode er ugyldig eller er allerede indløst.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Indløs din gave for at aktivere dit $productName-abonnement!';
  }

  @override
  String get giftAcceptAlreadyClaimed =>
      'Denne gave er allerede blevet indløst.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Denne gave kan ikke indløses i iOS-appen. Du kan indløse den i desktopappen.';

  @override
  String get giftAcceptMaybeLater => 'Måske senere';

  @override
  String get giftRedeemedToast => 'Gave indløst!';

  @override
  String get giftRedeemInvalidTitle => 'Ugyldig gavekode';

  @override
  String get giftRedeemInvalidMessage =>
      'Koden er ugyldig eller allerede brugt.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Gave er allerede indløst';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Denne kode er allerede indløst.';

  @override
  String get giftRedeemNotFoundTitle => 'Gave ikke fundet';

  @override
  String get giftRedeemNotFoundMessage => 'Denne kode findes ikke.';

  @override
  String get giftRedeemFailedTitle => 'Kunne ikke indløse gave';

  @override
  String get giftRedeemFailedMessage =>
      'Kunne ikke indløse denne gave. Prøv igen.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Kan ikke indløse denne gave';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary-konti kan ikke indløse Plutonium-gaver. Kopier linket for at dele det med en ven i stedet.';

  @override
  String get giftCopyLink => 'Kopiér gavelink';

  @override
  String get privacySettings => 'Privatlivsindstillinger';

  @override
  String get privacyDirectMessages => 'Direkte beskeder';

  @override
  String get privacyDirectMessagesDescription =>
      'Tillad direkte beskeder fra andre medlemmer i dette fællesskab';

  @override
  String get privacyBotDirectMessages => 'Direkte beskeder fra bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Tillad bots fra dette fællesskab at sende dig direkte beskeder';

  @override
  String get privacyMutualDmsDisabled =>
      'Fællesskabets administratorer har deaktiveret modtagelse af direkte beskeder udelukkende fra gensidige medlemmer i dette fællesskab.';

  @override
  String get communityDebug => 'Fejlfinding for fællesskab';

  @override
  String get copiedToClipboard => 'Kopieret til udklipsholder';

  @override
  String get notificationSettings => 'Notifikationsindstillinger';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Sæt $guildName på lydløs';
  }

  @override
  String get notificationMuteDescription =>
      'At slå lydstyrken fra for et fællesskab forhindrer ulæste indikatorer og notifikationer i at blive vist, medmindre du er nævnt';

  @override
  String get notificationCommunitySettings =>
      'Notifikationsindstillinger for fællesskabet';

  @override
  String get notificationAllMessages => 'Alle beskeder';

  @override
  String get notificationOnlyMentions => 'Kun omtaler';

  @override
  String get notificationNothing => 'Ingen';

  @override
  String get notificationSuppressEveryone => 'Undertryk @everyone og @here';

  @override
  String get notificationSuppressRoles => 'Undertryk alle rolmention';

  @override
  String get notificationMobilePush => 'Push-notifikationer på mobil';

  @override
  String get notificationOverrides => 'Tilpassede notifikationer';

  @override
  String get notificationSelectChannel => 'Vælg en kanal eller kategori';

  @override
  String get notificationOnlyAtMentions => 'Kun @mention';

  @override
  String get notificationMuteChannel => 'Sæt kanal på lydløs';

  @override
  String get notificationUnmuteChannel => 'Slå lydløs fra for kanal';

  @override
  String get notificationUseCategoryDefault =>
      'Brug kategoriens standardindstilling';

  @override
  String get notificationUseCommunityDefault => 'Brug fællesskabets standard';

  @override
  String get notificationNoCategory => 'Ingen kategori';

  @override
  String get dmMarkAsRead => 'Markér som læst';

  @override
  String get dmMuteConversation => 'Sæt DM på lydløs';

  @override
  String get dmUnmuteConversation => 'Slå lydløs fra for DM';

  @override
  String get dmPinDm => 'Fastgør DM';

  @override
  String get dmUnpinDm => 'Fjern fastgørelse af DM';

  @override
  String get dmAlwaysShowInSidebar => 'Vis altid i sidebjælken';

  @override
  String get dmRemoveFromAlwaysShown => 'Fjern fra \'Vis altid\'';

  @override
  String get dmCloseDm => 'Luk DM';

  @override
  String get dmCloseDmConfirmTitle => 'Luk DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Er du sikker på, at du vil lukke din DM med $username? Du kan altid genåbne den senere.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Slet dine beskeder i denne samtale?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Dette vil slette alle beskeder, du nogensinde har sendt i denne samtale, permanent. Dette kan ikke fortrydes.';

  @override
  String get dmCopyChannelId => 'Kopiér kanal-ID';

  @override
  String get dmChannelIdCopied => 'Kanal-id kopieret';

  @override
  String get dmCopyUserId => 'Kopiér bruger-id';

  @override
  String get dmUserIdCopied => 'Bruger-ID kopieret';

  @override
  String get dmViewProfile => 'Se profil';

  @override
  String get dmVoiceCall => 'Start taleopkald';

  @override
  String get incomingVoiceCallTitle => 'Indgående taleopkald';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Accepter';

  @override
  String get incomingVoiceCallDecline => 'Afvis';

  @override
  String get incomingVoiceCallLabel => 'Indgående opkald';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignorer';

  @override
  String get directVoiceCallNotEligible =>
      'Dette opkald kan ikke startes lige nu. Prøv igen om et øjeblik.';

  @override
  String get voiceJoinCallFailed =>
      'Kunne ikke oprette forbindelse til dette opkald. Tjek din forbindelse, og prøv igen.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Kunne ikke deltage i dette opkald. Tjek din forbindelse, og prøv igen.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Kunne ikke opdatere dette opkald på serveren. Tjek din forbindelse, og prøv igen.';

  @override
  String get dmAddNote => 'Tilføj note';

  @override
  String get dmEditGroup => 'Rediger gruppe';

  @override
  String get dmInviteToCommunity => 'Inviter til fællesskab';

  @override
  String get dmBlock => 'Bloker';

  @override
  String get dmLeaveGroup => 'Forlad gruppe';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Invitation til $communityName sendt';
  }

  @override
  String get dmInviteSendFailed => 'Kunne ikke sende invitation. Prøv igen.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmer',
      one: '$count medlem',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'I 15 minutter';

  @override
  String get dmMuteFor30Min => 'I 30 minutter';

  @override
  String get dmMuteFor1Hour => 'I 1 time';

  @override
  String get dmMuteFor3Hours => 'I 3 timer';

  @override
  String get dmMuteFor4Hours => 'I 4 timer';

  @override
  String get dmMuteFor8Hours => 'I 8 timer';

  @override
  String get dmMuteFor24Hours => 'I 24 timer';

  @override
  String get dmMuteFor3Days => 'I 3 dage';

  @override
  String get dmMuteForever => 'Indtil jeg slår den til igen';

  @override
  String get dmPinGroupDm => 'Fastgør gruppe-DM';

  @override
  String get dmUnpinGroupDm => 'Fjern fastgørelse af gruppe-DM';

  @override
  String get dmUnnamedGroup => 'Navnløs gruppe';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Gruppen med $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Skift vens kaldenavn';

  @override
  String get dmRemoveFriend => 'Fjern ven';

  @override
  String get dmAddFriend => 'Tilføj ven';

  @override
  String get dmAcceptFriendRequest => 'Accepter venneanmodning';

  @override
  String get dmIgnoreFriendRequest => 'Ignorer venneanmodning';

  @override
  String get dmFriendRequestSent => 'Venneanmodning sendt';

  @override
  String get dmUnblock => 'Fjern blokering';

  @override
  String get dmDebugUser => 'Fejlfind bruger';

  @override
  String get dmDebugChannel => 'Fejlfind kanal';

  @override
  String get dmDebugCategory => 'Debug kategori';

  @override
  String get dmPinned => 'Fastgjort direkte besked';

  @override
  String get dmUnpinned => 'Fastgørelse af DM fjernet';

  @override
  String get dmMuted => 'Besked slået fra';

  @override
  String get dmUnmuted => 'Besked slået til igen';

  @override
  String get dmRemoveFriendConfirmTitle => 'Fjern ven';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Er du sikker på, at du vil fjerne $username som ven?';
  }

  @override
  String get dmBlockConfirmTitle => 'Bloker bruger';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Er du sikker på, at du vil blokere $username? De vil ikke kunne sende dig beskeder eller venneanmodninger.';
  }

  @override
  String get dmFriendRequestSentToast => 'Venneanmodning sendt';

  @override
  String get dmAddFriends => 'Tilføj venner';

  @override
  String get addFriendSheetTitle => 'Tilføj ven';

  @override
  String get addFriendUsernameLabel => 'Vens brugernavn';

  @override
  String get addFriendSendRequest => 'Send anmodning';

  @override
  String get addFriendNoUserFound => 'Ingen bruger fundet med det brugernavn.';

  @override
  String get addFriendInvalidUsername =>
      'Indtast et gyldigt brugernavn (Brugernavn#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Venneanmodning sendt';

  @override
  String get addFriendClaimTitle => 'Fuldfør oprettelsen af din konto';

  @override
  String get addFriendClaimDescription =>
      'Fuldfør oprettelsen af din konto for at sende venneanmodninger.';

  @override
  String get addFriendVerifyTitle => 'Bekræft din e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Du skal bekræfte din e-mailadresse, før du kan sende venneanmodninger.';

  @override
  String get addFriendVerifyEmail => 'Bekræft e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Indgående venneanmodninger ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Udgående venneanmodninger ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Indgående venneanmodning';

  @override
  String get addFriendOutgoingStatus => 'Venneanmodning sendt';

  @override
  String get addFriendViewProfile => 'Se profil';

  @override
  String get addFriendAccept => 'Accepter';

  @override
  String get addFriendIgnore => 'Ignorer';

  @override
  String get addFriendAcceptTitle => 'Accepter venneanmodning';

  @override
  String get addFriendIgnoreTitle => 'Ignorer venneanmodning';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Accepter venneanmodningen fra $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignorer venneanmodningen fra $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Annuller anmodning';

  @override
  String get addFriendCancelRequestFailed =>
      'Kunne ikke annullere venneanmodningen. Prøv igen.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Vedkommende modtager ikke venneanmodninger lige nu.';

  @override
  String get addFriendUnblockFirst =>
      'Fjern blokeringen først for at sende en venneanmodning.';

  @override
  String get addFriendCannotSendToSelf =>
      'Du kan ikke sende en venneanmodning til dig selv.';

  @override
  String get addFriendAlreadyFriends => 'I er allerede venner.';

  @override
  String get addFriendClaimToSend =>
      'Fuldfør oprettelsen af din konto for at sende venneanmodninger.';

  @override
  String get addFriendVerifyToSend =>
      'Bekræft din e-mail, før du sender venneanmodninger.';

  @override
  String get addFriendFriendsListFull =>
      'Din venneliste er fuld, eller også er deres. Fjern en ven, og prøv igen.';

  @override
  String get addFriendSendFailedTitle => 'Kunne ikke sende venneanmodning';

  @override
  String get addFriendSendFailedMessage =>
      'Kunne ikke sende venneanmodningen. Prøv igen.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Find den emoji, du drømmer om';

  @override
  String get emojiSearchEmpty => 'Ingen emojis matcher din søgning';

  @override
  String get emojiAutocompleteDefaultLabel => 'Standard-emoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Dette er en standard-emoji på $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Denne emoji kommer fra dette community. Du kan bruge den overalt.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Dette er en tilpasset emoji fra et fællesskab.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Dette er en specialfremstillet emoji fra et fællesskab. Spørg forfatteren om en invitation for at bruge denne emoji.';

  @override
  String get emojiInfoFromHeader => 'Denne emoji er fra';

  @override
  String get emojiInfoDiscoverableCommunity => 'Vises i Udforsk';

  @override
  String get emojiInfoPrivateCommunity => 'Privat community';

  @override
  String get emojiInfoVerifiedCommunity => 'Verificeret fællesskab';

  @override
  String get emojiFrequentlyUsed => 'Ofte brugt';

  @override
  String get emojiTabGifs => 'GIF\'er';

  @override
  String get emojiTabStickers => 'Klistermærker';

  @override
  String get emojiTabEmojis => 'Emojis';

  @override
  String get gifPickerSearch => 'Søg efter GIF\'er';

  @override
  String get gifPickerSearchKlipy => 'Søg i Klipy';

  @override
  String get gifPickerSearchTenor => 'Søg i Tenor';

  @override
  String get gifPickerFavorites => 'Favoritter';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Ingen GIF-favoritter endnu';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Populære GIF\'er';

  @override
  String get gifPickerNoResultsTitle => 'Ingen søgeresultater';

  @override
  String get gifPickerNoResultsDescription => 'Prøv et andet søgeord';

  @override
  String get gifPickerLoadFailedTitle => 'Kunne ikke indlæse GIF\'er';

  @override
  String get gifPickerLoadFailedBody => 'Tjek din forbindelse, og prøv igen.';

  @override
  String get emojiCategoryPeople => 'Personer';

  @override
  String get emojiCategoryNature => 'Natur';

  @override
  String get emojiCategoryFood => 'Mad og drikke';

  @override
  String get emojiCategoryActivity => 'Aktiviteter';

  @override
  String get emojiCategoryTravel => 'Rejser og steder';

  @override
  String get emojiCategoryObjects => 'Objekter';

  @override
  String get emojiCategorySymbols => 'Symboler';

  @override
  String get emojiCategoryFlags => 'Flag';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Lås op for $emojiCount ud af $communityCount med Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Vis ikke igen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brugerdefinerede emojis',
      one: '1 brugerdefineret emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fællesskaber',
      one: '1 fællesskab',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Find det perfekte klistermærke';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Ingen klistermærker tilgængelige';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Deltag i et fællesskab med klistermærker for at bruge dem her.';

  @override
  String get stickerPickerEmptyHereTitle => 'Ingen klistermærker tilgængelige';

  @override
  String get stickerPickerEmptyHereBody =>
      'Der er ingen klistermærker tilgængelige i denne samtale.';

  @override
  String get stickerPickerNoResultsTitle => 'Ingen klistermærker fundet';

  @override
  String get stickerPickerNoResultsBody => 'Prøv et andet søgeord.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Lås op for $stickerCount fra $communityCount med Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klistermærker',
      one: '1 klistermærke',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Advarsel om eksternt link';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Du er ved at forlade $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Eksterne links kan være farlige. Vær forsigtig.';

  @override
  String get externalLinkWarningDestinationUrl => 'Destinationswebadresse:';

  @override
  String get externalLinksSectionTitle => 'Eksterne links';

  @override
  String get externalLinksSectionDescription =>
      'Konfigurer, hvordan advarsler om eksterne links håndteres.';

  @override
  String get externalLinkWarningTrustPrefix => 'Stol altid på ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — spring denne advarsel over næste gang';

  @override
  String get externalLinkVisitSite => 'Besøg side';

  @override
  String get externalLinkTrustAllLabel => 'Stol på alle eksterne links';

  @override
  String get externalLinkStripTrackingLabel =>
      'Fjern sporingsparametre fra webadresser';

  @override
  String get externalLinkStripTrackingDescription =>
      'Fjern automatisk sporingsparametre (som utm_source, fbclid og gclid) fra URL’er i beskeder, du sender. Linket renses, før andre modtager det.';

  @override
  String get externalLinkTrustAllConfirmTitle => 'Stol på alle eksterne links?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Dette markerer alle eksterne links som betroede og springer advarslen over for alle domæner. Dine eksisterende betroede domæner erstattes. Dette er mindre sikkert.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Stol på alle';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Stop med at stole på alle links?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Advarsler om eksterne links vises igen. Du skal tilføje godkendte domæner individuelt.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Slå tillid til alle links fra';

  @override
  String get externalLinkTrustedAllDescription =>
      'Alle eksterne links er godkendt. Der vises ingen advarsler.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Du har $count betroet domæne(r). Tilføj flere ved at markere afkrydsningsfeltet, når du besøger eksterne links.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Når aktiveret, vil ingen advarsler om eksterne links blive vist. Dette er mindre sikkert.';

  @override
  String get imageFileTooLarge =>
      'Billedfilen er for stor. Vælg venligst en fil, der er mindre end 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animerede avatarer kræver Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animerede bannere kræver Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animeret AVIF understøttes ikke';

  @override
  String get animatedAvifNotSupportedBody =>
      'Beskæring og rotation af animerede AVIF-filer understøttes endnu ikke. Hvis du fortsætter, uploades den i sin oprindelige form.';

  @override
  String get uploadAsIs => 'Upload som den er';

  @override
  String get croppingAnimatedNotSupported =>
      'Beskæring af animerede billeder understøttes endnu ikke. Den oprindelige upload vil blive brugt.';

  @override
  String get cropAvatar => 'Beskær avatar';

  @override
  String get cropBanner => 'Beskær banner';

  @override
  String get skip => 'Spring over';

  @override
  String get crop => 'Beskær';

  @override
  String get cropTouchHint => 'Knib for at zoome, træk for at flytte';

  @override
  String get cropMouseHint =>
      'Træk i hjørnerne for at ændre størrelse, træk indeni for at flytte';

  @override
  String get changeYourFluxerTag => 'Skift dit brugernavn';

  @override
  String get fluxerTagDescriptionBase =>
      'Brugernavne må kun indeholde bogstaver (a-z, A-Z), tal (0-9) og understregningstegn. Der skelnes ikke mellem store og små bogstaver.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Brugernavne kan kun indeholde bogstaver (a-z, A-Z), tal (0-9) og understregninger. Brugernavne er ufølsomme over for store og små bogstaver. Du kan vælge enhver tilgængelig 4-cifret tag fra #0000 til #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Brugernavne kan kun indeholde bogstaver (a-z, A-Z), tal (0-9) og understregninger. Brugernavne er ufølsomme over for store og små bogstaver. Du kan vælge enhver tilgængelig 4-cifret tag fra #0001 til #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Mellem $min og $max tegn';
  }

  @override
  String get validationAllowedChars =>
      'Kun bogstaver (a-z, A-Z), tal (0-9) og understregningstegn (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Brugernavnet er allerede i brug';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Brugernavn $username#$discriminator er allerede taget. Fortsætter du, vil din discriminator blive omrullet automatisk.';
  }

  @override
  String get customTagIsTemporary => 'Brugerdefineret tag er midlertidig';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Din brugerdefinerede 4-cifrede tag er kun tilgængelig, mens dit Plutonium-abonnement er aktivt. Når dit abonnement udløber den $date, vil din tag vende tilbage til et tilfældigt tildelt nummer efter en 3-dages overgangsperiode.';
  }

  @override
  String get customTagTemporaryBody =>
      'Din brugerdefinerede 4-cifrede tag er kun tilgængelig, mens dit Plutonium-abonnement er aktivt. Når dit abonnement udløber, vil din tag vende tilbage til et tilfældigt tildelt nummer efter en 3-dages overgangsperiode.';

  @override
  String get iUnderstandContinue => 'Jeg forstår, fortsæt';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Hvis du gemmer denne Brugernavn, vil din brugerdefinerede 4-cifrede tag vende tilbage til et tilfældigt nummer, når dit Plutonium-abonnement udløber. Hvis dit abonnement ikke fornyes, har du en 3-dages overgangsperiode, før taggen ændres.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Din brugerdefinerede 4-cifrede tag (#$discriminator) er aktiv, mens dit Plutonium-abonnement er aktivt. Hvis dit abonnement udløber eller ikke fornyes efter en 3-dages overgangsperiode, vil din tag vende tilbage til et tilfældigt nummer.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Tilpas din 4-cifrede tag eller behold den, når du ændrer dit brugernavn';

  @override
  String get fluxerTagUpdated => 'Brugernavn opdateret';

  @override
  String get fluxerTagUpdateFailed =>
      'Kunne ikke opdatere Brugernavn. Prøv venligst igen.';

  @override
  String get continueAction => 'Fortsæt';

  @override
  String get profileCustomizationTitle => 'Profiltilpasning';

  @override
  String get profileCustomizationDescription =>
      'Rediger din profils udseende, og se ændringerne i forhåndsvisningen med det samme';

  @override
  String get usernameLabel => 'Brugernavn';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Fuldfør kontooprettelsen for at ændre dit brugernavn';

  @override
  String get changeFluxerTag => 'Skift brugernavn';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Tilpas din 4-cifrede tag (#$discriminator) som du vil med Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Skift dit brugernavn og 4-cifrede tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Din brugerdefinerede tag (#$discriminator) er knyttet til dit Plutonium-abonnement og vil blive gendannet til en tilfældig tag, hvis det udløber.';
  }

  @override
  String get displayNameLabel => 'Visningsnavn';

  @override
  String get pronounsLabel => 'Pronominer';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Skift profilbillede';

  @override
  String get removeAvatar => 'Fjern profilbillede';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10MB. Anbefalet: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Skift banner';

  @override
  String get removeBanner => 'Fjern banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Accentfarve';

  @override
  String get accentColorDescription =>
      'Tilpasser kant- og bannerfarven på din profil';

  @override
  String get aboutMeLabel => 'Om mig';

  @override
  String get aboutMeHelperText => 'Du kan bruge links, emojis og Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Badges';

  @override
  String get profileBadgesSettingsDescription =>
      'Vælg, hvilke badges andre kan se på din profil.';

  @override
  String get profileBadgesSettingsEmpty => 'Du har ingen badges endnu.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Dine badges kunne ikke indlæses.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Vis $badgeLabel på din profil';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Vis alle badges';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count badges mere, vis alle',
      one: '+$count badge mere, vis alle',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Vises kun, når dit Visionary-badge er synligt og ikke vises som et abonnement.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Privatliv for Plutonium-badge';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Styr, hvordan dit Plutonium-badge vises for andre';

  @override
  String get hidePlutoniumBadgeLabel => 'Skjul Plutonium-badge helt';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Skjul dit Plutonium-badge fuldstændigt for andre brugere';

  @override
  String get hidePlutoniumPurchaseDate => 'Skjul købsdato for Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Skjul købsdato for Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Fjern hvornår du først købte Plutonium fra dit badge';

  @override
  String get maskVisionaryAsSubscription => 'Vis Visionary som et abonnement';

  @override
  String get maskVisionaryDescription =>
      'Vis dit Visionary som et almindeligt abonnement i stedet';

  @override
  String get hideVisionaryIdBadge => 'Skjul Visionary ID-badge';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Skjul Visionary ID-badge (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Fjern dit Visionary ID-badge';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass siden $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Vis badge på min profil';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Skjul, hvornår du fik dit $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Skjul, hvor mange Operator Pass du har';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks. 10MB. Anbefalet: 512×512px. Animerede avatarer (GIF) kræver Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Tilpas din profil med et statisk eller animeret bannerbillede for at få den til at skille sig ud.';

  @override
  String get getPlutonium => 'Få Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium kan ikke købes i denne version af appen.';

  @override
  String get profilePreviewLabel => 'Forhåndsvisning';

  @override
  String get profilePreviewMessage => 'Besked';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName-medlem siden';
  }

  @override
  String get unclaimedAccountTitle => 'Kontooprettelse ikke fuldført';

  @override
  String get unclaimedAccountDescription =>
      'Din konto er endnu ikke krænget. Uden en e-mail og adgangskode kan du miste adgangen. Kræv din konto nu for at sikre den.';

  @override
  String get claimAccount => 'Fuldfør kontooprettelsen';

  @override
  String get profileTypeLabel => 'Profiltype';

  @override
  String get profileTypeGlobal => 'Global profil';

  @override
  String get profileTypeGuildDescription =>
      'Du redigerer din profil for dette fællesskab. Denne profil vil kun være synlig her og bruges i stedet for din globale profil.';

  @override
  String get communityNicknameLabel => 'Kaldenavn i fællesskabet';

  @override
  String get perGuildPremiumUpsellText =>
      'Du skal have Plutonium for at tilpasse dit banner, din accentfarve og din bio for de enkelte fællesskaber. Kaldenavne, avatarer og pronominer i fællesskaber er gratis for alle. Animerede avatarer kræver Plutonium.';

  @override
  String get avatarModeInherit => 'Brug global profil';

  @override
  String get avatarModeCustom => 'Brug et tilpasset billede';

  @override
  String get avatarModeUnset => 'Vis ikke';

  @override
  String get profileSavedToast => 'Profil opdateret';

  @override
  String get sudoTitle => 'Bekræft din identitet';

  @override
  String get sudoDescription =>
      'Denne handling kræver bekræftelse for at fortsætte.';

  @override
  String get sudoAuthenticatorCode => 'Kode fra godkendelsesapp';

  @override
  String get sudoMethodPassword => 'Adgangskode';

  @override
  String get sudoMethodTotp => 'Godkendelsesapp';

  @override
  String get sudoVerificationFailed => 'Bekræftelse mislykkedes. Prøv igen.';

  @override
  String get sudoWrongPassword => 'Adgangskoden er forkert. Prøv igen.';

  @override
  String get sudoEmailCodeSend => 'Send mig en kode';

  @override
  String get sudoEmailCodeSent =>
      'Vi har sendt en 6-cifret kode til din e-mailadresse.';

  @override
  String get sudoEmailCodeLabel => 'Kode fra e-mailen';

  @override
  String get sudoEmailCodeResend => 'Send en ny kode';

  @override
  String get sudoSsoReauthHint =>
      'Log ind igen for at bekræfte, at det er dig.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Log ind igen';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Log ind med $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Du loggede ind på en anden konto. Log ind med den konto, du bruger her.';

  @override
  String get sudoPasskeyUnavailable =>
      'Adgangsnøgler fra denne instans virker ikke i denne app. Brug din godkendelsesapp eller en backupkode, eller bekræft på nettet.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Administrer din e-mail, adgangskode og kontoindstillinger';

  @override
  String get securitySectionTitle => 'Sikkerhed';

  @override
  String get securitySectionDescription =>
      'Beskyt din konto med totrinsgodkendelse og adgangsnøgler';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Beskyt din konto med totrinsgodkendelse';

  @override
  String get securityLoginEmailSectionTitle => 'E-mailindstillinger';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Administrer den e-mailadresse, du bruger til at logge ind på $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-mailadresse';

  @override
  String get securityLoginNoEmailSet => 'Ingen e-mailadresse angivet';

  @override
  String get securityLoginChangeEmail => 'Skift e-mailadresse';

  @override
  String get securityLoginAddEmail => 'Tilføj e-mailadresse';

  @override
  String get securityLoginReveal => 'Vis';

  @override
  String get securityLoginHide => 'Skjul';

  @override
  String get securityLoginPasswordSectionTitle => 'Adgangskode';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Skift din adgangskode for at holde din konto sikker';

  @override
  String get securityLoginCurrentPasswordLabel => 'Nuværende adgangskode';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Sidst ændret: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Sidst ændret: Aldrig';

  @override
  String get securityLoginNoPasswordSet => 'Ingen adgangskode angivet';

  @override
  String get securityLoginChangePassword => 'Skift adgangskode';

  @override
  String get securityLoginSetPassword => 'Angiv adgangskode';

  @override
  String get passwordChangeTitle => 'Skift adgangskode';

  @override
  String get passwordChangeIntroDescription =>
      'Vi sender en bekræftelseskode til din e-mailadresse for at bekræfte din identitet, før du skifter adgangskode.';

  @override
  String get passwordChangeStart => 'Start';

  @override
  String get passwordChangeVerifyTitle => 'Bekræft din e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Indtast bekræftelseskoden, der blev sendt til din e-mailadresse.';

  @override
  String get passwordChangeVerificationCode => 'Bekræftelseskode';

  @override
  String get passwordChangeVerify => 'Bekræft';

  @override
  String get passwordChangeNewPasswordTitle => 'Angiv ny adgangskode';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Indtast din nye adgangskode nedenfor.';

  @override
  String get passwordChangeNewPassword => 'Ny adgangskode';

  @override
  String get passwordChangeConfirmPassword => 'Bekræft ny adgangskode';

  @override
  String get passwordChangeSubmit => 'Skift adgangskode';

  @override
  String get passwordChangeSuccess => 'Adgangskode ændret';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Adgangskoderne stemmer ikke overens';

  @override
  String get passwordChangeInvalidCode => 'Ugyldig eller udløbet kode';

  @override
  String get emailChangeTitle => 'Skift e-mailadresse';

  @override
  String get emailChangeIntroDescription =>
      'Vi sender bekræftelseskoder for at verificere din identitet, før vi ændrer din e-mailadresse.';

  @override
  String get emailChangeStart => 'Start';

  @override
  String get emailChangeVerifyOriginalTitle => 'Bekræft nuværende e-mail';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Indtast bekræftelseskoden, der blev sendt til din nuværende e-mailadresse.';

  @override
  String get emailChangeNewEmailTitle => 'Indtast ny e-mailadresse';

  @override
  String get emailChangeNewEmailDescription =>
      'Indtast den nye e-mailadresse, du vil bruge.';

  @override
  String get emailChangeNewEmailLabel => 'Ny e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Send bekræftelseskode';

  @override
  String get emailChangeVerifyNewTitle => 'Bekræft ny e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Indtast bekræftelseskoden, der blev sendt til din nye e-mailadresse.';

  @override
  String get emailChangeSuccess => 'E-mailadresse ændret';

  @override
  String get emailChangeInvalidCode => 'Ugyldig eller udløbet kode';

  @override
  String get resend => 'Send igen';

  @override
  String resendCountdown(int seconds) {
    return 'Send igen (${seconds}s)';
  }

  @override
  String get verificationCode => 'Bekræftelseskode';

  @override
  String get verify => 'Bekræft';

  @override
  String get enable => 'Slå til';

  @override
  String get disable => 'Deaktiver';

  @override
  String get delete => 'Slet';

  @override
  String get save => 'Gem';

  @override
  String get securityTfaSectionTitle => 'Tofaktorgodkendelse';

  @override
  String get securityTfaSectionDescription =>
      'Tilføj et ekstra sikkerhedslag til din konto';

  @override
  String get securityTfaAuthenticatorApp => 'Godkendelsesapp';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Tofaktorgodkendelse er aktiveret';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Brug en godkendelsesapp til at generere koder til tofaktorgodkendelse';

  @override
  String get securityTfaBackupCodes => 'Backupkoder';

  @override
  String get securityTfaBackupCodesDescription =>
      'Se og administrer dine backupkoder til gendannelse af konto';

  @override
  String get securityTfaViewCodes => 'Se koder';

  @override
  String get securityPasskeysSectionTitle => 'Adgangsnøgler';

  @override
  String get securityPasskeysSectionDescription =>
      'Brug adgangsnøgler til login uden adgangskode og totrinsgodkendelse';

  @override
  String get securityPasskeysRegistered => 'Registrerede adgangsnøgler';

  @override
  String get securityPasskeysNone => 'Ingen adgangsnøgler registreret';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'adgangsnøgler',
      one: 'adgangsnøgle',
    );
    return '$count $_temp0 registreret (max 10)';
  }

  @override
  String get securityPasskeysAdd => 'Tilføj adgangsnøgle';

  @override
  String securityPasskeysAdded(String date) {
    return 'Tilføjet: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Sidst brugt: $date';
  }

  @override
  String get securityPasskeysRename => 'Omdøb';

  @override
  String get securityPasskeysDeleteTitle => 'Slet adgangsnøgle';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Er du sikker på, at du vil slette adgangsnøglen \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'Navngiv adgangsnøgle';

  @override
  String get securityPasskeyNameLabel => 'Navn på adgangsnøgle';

  @override
  String get securityPasskeyNameHint =>
      'f.eks. YubiKey, iPhone, arbejdscomputer';

  @override
  String get securityClaimTitle => 'Sikkerhedsfunktioner';

  @override
  String get securityClaimDescription =>
      'Fuldfør oprettelsen af din konto for at få adgang til sikkerhedsfunktioner som tofaktorgodkendelse og adgangsnøgler.';

  @override
  String get securityVerifyEmailRequired =>
      'Du skal bekræfte din e-mailadresse, før du kan opsætte totrinsgodkendelse eller adgangsnøgler.';

  @override
  String get totpEnableTitle => 'Opsætning af godkendelsesapp';

  @override
  String get totpEnableDescription =>
      'Scan QR-koden med din godkendelsesapp for at generere koder til totrinsgodkendelse.';

  @override
  String get totpEnableCodeLabel => 'Kode';

  @override
  String get totpEnableCodeHint =>
      'Indtast den 6-cifrede kode fra din godkendelsesapp';

  @override
  String get totpEnableSuccess => 'Totrinsgodkendelse er blevet aktiveret';

  @override
  String get totpDisableTitle => 'Fjern godkendelsesapp';

  @override
  String get totpDisableDescription =>
      'Indtast den 6-cifrede kode fra din godkendelsesapp for at deaktivere totrinsgodkendelse.';

  @override
  String get totpDisableSuccess => 'Tofaktorgodkendelse deaktiveret';

  @override
  String get backupCodesTitle => 'Backupkoder';

  @override
  String get backupCodesWarning =>
      'Hvis du mister adgangen til din godkendelsesapp og ikke har disse koder, vil du blive permanent låst ude af din konto. Download eller kopier dem nu, og gem dem et sikkert sted.';

  @override
  String get backupCodesCopy => 'Kopiér';

  @override
  String get backupCodesCopied =>
      'Sikkerhedskopieringskoder kopieret til udklipsholderen';

  @override
  String get backupCodesAcknowledge =>
      'Jeg har downloadet eller kopieret mine sikkerhedskopieringskoder og gemt dem et sikkert sted.';

  @override
  String get backupCodesDone => 'Færdig';

  @override
  String get dangerZoneSectionTitle => 'Farezone';

  @override
  String get dangerZoneSectionDescription =>
      'Uigenkaldelige og destruktive handlinger';

  @override
  String get dangerZoneDisableTitle => 'Deaktiver konto';

  @override
  String get dangerZoneDisableDescription =>
      'Deaktiver din konto midlertidigt. Du kan genaktivere den senere ved at logge ind igen.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Slet din konto og dine personoplysninger. Du kan også slette dine beskeder.';

  @override
  String get dangerZoneDeleteIntro =>
      'Din konto, din profil og dine personoplysninger bliver slettet. Beskeder, du ikke sletter, bliver, hvor du sendte dem, uden dit navn eller din profil.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Slet også mine beskeder';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Sletter alle beskeder, du har sendt i DM\'er, gruppe-DM\'er og fællesskaber, sammen med din konto.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Hvis du vil beholde en kopi af dine data, så anmod om en eksport i $privacyDashboard først.';
  }

  @override
  String get dangerZoneDeleteLater => 'Slet om 14 dage';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Du kan annullere ved at logge ind inden for de 14 dage.';

  @override
  String get dangerZoneDeleteSchedule => 'Planlæg sletning';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Din konto bliver slettet efter denne instans\' venteperiode. Hvis du logger ind inden da, annulleres sletningen.';

  @override
  String get dangerZoneDeleteNow => 'Slet nu';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Vil du slette din konto nu?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Din konto bliver slettet med det samme og kan ikke gendannes.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Dit Plutonium-abonnement faktureres af Apple. Det bliver ikke opsagt, når du sletter din konto, så opsig det i App Store først.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Dit Plutonium-abonnement faktureres af Google Play. Det bliver ikke opsagt, når du sletter din konto, så opsig det i Google Play først.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Deaktivering af din konto vil logge dig ud af alle sessioner. Du kan genaktivere din konto når som helst ved at logge ind igen.';

  @override
  String get dangerZoneDeleteTitle => 'Slet konto';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Kan ikke slette konto';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Du ejer disse fællesskaber. Slet hvert af dem, eller giv dem til et andet medlem, før du sletter din konto.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Tryk på et fællesskab for at åbne dets indstillinger. \"Slet fællesskab\" er nederst. Hvis du vil give det væk, så åbn \"Medlemmer\", tryk på et medlem, tryk på de tre prikker på vedkommendes profil, og vælg \"Overfør ejerskab\".';

  @override
  String get claimAccountTitle => 'Fuldfør oprettelsen af din konto';

  @override
  String get claimAccountDescription =>
      'Fuldfør oprettelsen af din konto ved at tilføje en e-mailadresse og en adgangskode. Vi sender en kode for at bekræfte din e-mailadresse, før oprettelsen afsluttes.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Adgangskode';

  @override
  String get claimAccountSendCode => 'Send kode';

  @override
  String get claimAccountVerifyDescription =>
      'Indtast den kode, vi har sendt til din e-mailadresse, for at bekræfte den. Din adgangskode bliver gemt, når koden er bekræftet.';

  @override
  String get claimAccountSuccess => 'Kontooprettelsen er fuldført';

  @override
  String get genericError => 'Der opstod en fejl';

  @override
  String get networkErrorMessage => 'Der gik noget galt. Prøv igen.';

  @override
  String get invalidCode => 'Ugyldig kode';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count år siden',
      one: '1 år siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneder siden',
      one: '1 måned siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage siden',
      one: '1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer siden',
      one: '1 time siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter siden',
      one: '1 minut siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger siden',
      one: '1 uge siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count minutter',
      one: 'om 1 minut',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count timer',
      one: 'om 1 time',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count dage',
      one: 'om 1 dag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count uger',
      one: 'om 1 uge',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count måneder',
      one: 'om 1 måned',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count år',
      one: 'om 1 år',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'lige nu';

  @override
  String get authorizedAppsTitle => 'Autoriserede apps';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Disse applikationer har fået adgang til din $productName-konto.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Ingen godkendte apps';

  @override
  String get authorizedAppsEmptyDescription =>
      'Du har ikke godkendt nogen apps til at få adgang til din konto.';

  @override
  String get authorizedAppsLoadError => 'Kunne ikke indlæse godkendte apps';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autoriseret den $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Tilladelser givet';

  @override
  String get authorizedAppsRevoke => 'Tilbagekald';

  @override
  String get authorizedAppsRevokeTitle => 'Tilbagekald applikationsadgang';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Er du sikker på, at du vil tilbagekalde adgangen for $appName? Denne applikation vil ikke længere have adgang til din konto.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Få adgang til dine grundlæggende profiloplysninger (brugernavn, avatar osv.)';

  @override
  String get authorizedAppsScopeEmail => 'Se din e-mailadresse';

  @override
  String get authorizedAppsScopeGuilds => 'Se de fællesskaber, du er medlem af';

  @override
  String get authorizedAppsScopeConnections => 'Se dine tilknyttede konti';

  @override
  String get authorizedAppsScopeBot =>
      'Tilføj en bot til et fællesskab med de ønskede tilladelser';

  @override
  String get authorizedAppsScopeAdmin =>
      'Få adgang til administrative slutpunkter';

  @override
  String get applicationsTitle => 'Apps';

  @override
  String get applicationsCreate => 'Opret app';

  @override
  String get applicationsCreateSubmit => 'Opret';

  @override
  String get applicationsCreateClaimTooltip =>
      'Fuldfør oprettelsen af din konto for at oprette apps.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Læs dokumentationen ($domain)';
  }

  @override
  String get applicationsLoadError => 'Kunne ikke indlæse applikationer';

  @override
  String get applicationsLoadErrorDescription =>
      'Tjek din forbindelse, og prøv igen.';

  @override
  String get applicationsEmptyTitle => 'Ingen apps endnu';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Opret din første app for at komme i gang med $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Oprettet $date';
  }

  @override
  String get applicationsName => 'Appnavn';

  @override
  String get applicationsNameHint => 'Min app';

  @override
  String get applicationsNameRequired => 'Appnavn er påkrævet';

  @override
  String get applicationsBackToList => 'Tilbage til listen';

  @override
  String get applicationsDetailLoadError => 'Kunne ikke indlæse denne app';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Prøv igen, eller gå tilbage til applikationslisten.';

  @override
  String get applicationsId => 'App-ID';

  @override
  String get applicationsCopyId => 'Kopiér id';

  @override
  String get applicationsSecretsTitle => 'Hemmeligheder og tokens';

  @override
  String get applicationsSecretsDescription =>
      'Opbevar dem sikkert. Hvis du genererer nye, holder eksisterende integrationer op med at virke.';

  @override
  String get applicationsClientSecret => 'Klienthemmelighed';

  @override
  String get applicationsBotToken => 'Bot-token';

  @override
  String get applicationsRegenerate => 'Generer ny';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Vil du generere en ny klienthemmelighed?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Vil du generere et nyt bot-token?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Hvis du genererer en ny klienthemmelighed, bliver den nuværende ugyldig. Opdater al kode, der bruger den gamle værdi.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Hvis du genererer et nyt token, bliver det nuværende ugyldigt. Opdater al kode, der bruger den gamle værdi.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klienthemmeligheden er fornyet. Opdater al kode, der bruger den gamle hemmelighed.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot-tokenet er fornyet. Opdater al kode, der bruger det gamle token.';

  @override
  String get applicationsRegenerateFailed => 'Kunne ikke forny hemmeligheden';

  @override
  String get applicationsInfoTitle => 'Appoplysninger';

  @override
  String get applicationsInfoDescription =>
      'Grundlæggende indstillinger og tilladte omdirigerings-URI\'er.';

  @override
  String get applicationsPublicBot => 'Offentlig bot';

  @override
  String get applicationsPublicBotDescription =>
      'Tillad alle at invitere denne bot til deres fællesskaber.';

  @override
  String get applicationsRequireCodeGrant => 'Kræv OAuth2-kodebevilling';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Kræver en omdirigerings-URI og en autorisationskode, når denne bot inviteres.';

  @override
  String get applicationsRedirectUris => 'Omdirigerings-URI\'er';

  @override
  String get applicationsAddRedirect => 'Tilføj omdirigering';

  @override
  String get applicationsDeleteRedirect => 'Slet omdirigerings-URI';

  @override
  String get applicationsBotProfileTitle => 'Botprofil';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag og detaljerede profiloplysninger for din bot.';

  @override
  String get applicationsBotAvatar => 'Bot-avatar';

  @override
  String get applicationsUsernameRequired => 'Brugernavn er påkrævet';

  @override
  String get applicationsUsernameTooLong =>
      'Brugernavnet må højst være 32 tegn';

  @override
  String get applicationsUsernameInvalid =>
      'Brugernavnet må kun indeholde bogstaver, tal og understregningstegn';

  @override
  String get applicationsBotUsername => 'Botbrugernavn';

  @override
  String get applicationsDiscriminator => 'Tag';

  @override
  String get applicationsBotBio => 'Bot-bio';

  @override
  String get applicationsBotBioHint =>
      'En hjælpsom bot, der kan fantastiske ting!';

  @override
  String get applicationsNoBotBanner => 'Intet bot-banner';

  @override
  String get applicationsFriendlyBot => 'Venlig bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Tillad brugere at sende venneanmodninger til denne bot for manuel godkendelse.';

  @override
  String get applicationsManualFriendApproval =>
      'Kræv manuel godkendelse af venner';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Venneanmodninger til denne bot skal godkendes manuelt.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2-URL-bygger';

  @override
  String get applicationsOauthBuilderDescription =>
      'Konstruer en autoriserings-URL med scopes og tilladelser.';

  @override
  String get applicationsScopes => 'Adgangsområder';

  @override
  String get applicationsRedirectUri => 'Omdirigerings-URI';

  @override
  String get applicationsSelectRedirectUri => 'Vælg en omdirigerings-URI';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Omdirigerings-URI er påkrævet, fordi denne bot kræver OAuth2-kodebevilling.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'En omdirigerings-URI er påkrævet, når der bruges andre adgangsområder end kun \"bot\".';

  @override
  String get applicationsBotPermissions => 'Bot-tilladelser';

  @override
  String get applicationsAuthorizeUrl => 'Autoriserings-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Vælg adgangsområder (og omdirigerings-URI, hvis det kræves)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopiér autoriserings-URL';

  @override
  String get applicationsCopiedUrl => 'URL kopieret til udklipsholder';

  @override
  String get applicationsDangerTitle => 'Farezone';

  @override
  String get applicationsDangerSubtitle =>
      'Dette kan ikke fortrydes. Hvis du fjerner applikationen, slettes dens bot også.';

  @override
  String get applicationsDangerHelper =>
      'Når appen slettes, fjernes den og dens adgangsoplysninger permanent.';

  @override
  String get applicationsDelete => 'Slet app';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Er du sikker på, at du vil slette $name? Denne handling kan ikke fortrydes. Alle tilknyttede data, inklusive botbrugeren, vil blive permanent slettet.';
  }

  @override
  String get applicationsDeleteFailed => 'Kunne ikke slette appen';

  @override
  String get applicationsUpdated => 'Appen er opdateret';

  @override
  String get applicationsNoChanges => 'Ingen ændringer at gemme';

  @override
  String get applicationsSearchBots => 'Apps og bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Opret og administrer apps og bots til din konto';

  @override
  String get applicationsSearchInfoDescription =>
      'Rediger appens grundlæggende oplysninger og omdirigerings-URI’er';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Rediger bottens avatar, tag, biografi, banner og håndtering af venneanmodninger';

  @override
  String get applicationsSearchOauthDescription =>
      'Opret en autorisations-URL med rettighedsområder, omdirigeringer og bottilladelser';

  @override
  String get applicationsSearchSecretsDescription =>
      'Se og generer nye klienthemmeligheder og bot-tokens';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Dokumentation';

  @override
  String get blockedUsersTitle => 'Blokerede brugere';

  @override
  String get blockedUsersDescription =>
      'Blokerede brugere kan ikke sende dig venneanmodninger eller beskeder direkte.';

  @override
  String get blockedUsersEmptyTitle => 'Ingen blokerede brugere';

  @override
  String get blockedUsersEmptyDescription =>
      'Du har ikke blokeret nogen endnu.';

  @override
  String get blockedUsersLoadError => 'Kunne ikke indlæse blokerede brugere';

  @override
  String get blockedUsersUnblock => 'Fjern blokering';

  @override
  String get blockedUsersUnblockTitle => 'Fjern blokering af bruger';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Er du sikker på, at du vil fjerne blokeringen af $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopiér brugernavn';

  @override
  String get blockedUsersCopyId => 'Kopiér bruger-id';

  @override
  String get userProfileLoadError => 'Kunne ikke indlæse profil';

  @override
  String get userProfileLoading => 'Indlæser profil';

  @override
  String get userProfileRetry => 'Prøv igen';

  @override
  String get userProfileMessage => 'Besked';

  @override
  String get userProfileVoiceCall => 'Taleopkald';

  @override
  String get userProfileVideoCall => 'Videoopkald';

  @override
  String get userProfileEditProfile => 'Rediger profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-medarbejder';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName fællesskabsteam';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Fejljæger hos $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName-abonnent siden $date';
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
    return '$productName Visionær siden $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionær ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Fælles venner ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Fælles fællesskaber ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Fælles venner';

  @override
  String get userProfileMutualCommunitiesTitle => 'Fælles fællesskaber';

  @override
  String get userProfileNoMutualFriends => 'Ingen fælles venner fundet.';

  @override
  String get userProfileNoMutualCommunities =>
      'Ingen fælles fællesskaber fundet.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Kaldenavn: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Åbn direkte besked';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Du har blokeret $username. Du kan ikke sende beskeder, medmindre du fjerner blokeringen.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Fjern blokering';

  @override
  String get userProfileOpenDm => 'Åbn direkte besked';

  @override
  String get userProfileNoteTitle => 'Note';

  @override
  String get userProfileNoteVisibility => '(kun synlig for dig)';

  @override
  String get userProfileNoteSave => 'Gem';

  @override
  String get userProfileNoteDelete => 'Slet';

  @override
  String get userProfileMemberSince => 'Medlem siden';

  @override
  String get userProfileAboutMe => 'Om mig';

  @override
  String get userProfileRoles => 'Roller';

  @override
  String get memberRoleAdd => 'Tilføj rolle';

  @override
  String memberRoleRemove(String roleName) {
    return 'Fjern rolle $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Denne bruger har ingen roller i dette fællesskab.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ingen roller endnu. Tilføj roller under $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Ingen roller tilgængelige';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Der er ingen roller at tildele i dette community lige nu, men du kan oprette en ny rolle i $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Fællesskabsindstillinger';

  @override
  String get guildSettingsRolesTab => 'Roller';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Lokaltid';

  @override
  String get profileLocalTimeSettingsTitle => 'Profilens lokale tid';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Indstil din tidszone én gang, så $productName kan holde din UTC-forskel opdateret, når sommertiden ændres. Andre brugere kan kun se din UTC-forskel og ikke din præcise tidszoneidentifikator.';
  }

  @override
  String get profileLocalTimeEditButton => 'Rediger lokal tid for profil';

  @override
  String get profileLocalTimeTimezoneLabel => 'Tidszone';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Vælg den tidszone, som $productName bruger til at beregne UTC-forskydningen for den lokale tid på din profil.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Søg tidszoner';

  @override
  String get profileLocalTimeNotSet => 'Ikke angivet';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Andre kan kun se din aktuelle UTC-tidsforskel, når du vælger at dele din lokale tid i profilen. De ser ikke dit præcise tidszone-id, som f.eks. $timezoneIdentifierExample. $productName gemmer dette id, så tidsforskellen automatisk kan opdateres, når sommertiden ændres.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Alle';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Tillad alle, der kan se din fulde profil, at se din lokale tid på profilen';

  @override
  String get profileLocalTimePrivacyFriends => 'Venner';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Tillad dine venner at se din lokale tid på profilen';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Fællesskabsmedlemmer';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Tillad medlemmer fra fællesskaber, du er med i, at se din lokale tid på profilen';

  @override
  String get userProfileSameTimeAsYou => 'Samme tid som dig';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration foran dig';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration efter dig';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timer',
      one: '1 time',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter',
      one: '1 minut',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timer',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopiér brugernavn';

  @override
  String get userProfileCopyUserId => 'Kopiér bruger-id';

  @override
  String get userProfileViewMainProfile => 'Vis hovedprofil';

  @override
  String get userProfileViewCommunityProfile => 'Se fællesskabsprofil';

  @override
  String get userProfileBlockUser => 'Bloker bruger';

  @override
  String get userProfileUnblockUser => 'Fjern blokering af bruger';

  @override
  String get userProfileRemoveFriend => 'Fjern ven';

  @override
  String get userProfileBlockConfirmTitle => 'Bloker bruger';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Er du sikker på, at du vil blokere $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Fjern blokering af bruger';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Er du sikker på, at du vil fjerne blokeringen af $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Fjern ven';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Er du sikker på, at du vil fjerne $username som ven?';
  }

  @override
  String get userProfileFailedSaveNote => 'Kunne ikke gemme note';

  @override
  String get userProfileChangeNickname => 'Skift kaldenavn';

  @override
  String get userProfileKick => 'Fjern fra fællesskab';

  @override
  String get userProfileBan => 'Udeluk';

  @override
  String get userProfileTimeout => 'Giv timeout';

  @override
  String get userProfileRemoveTimeout => 'Fjern timeout';

  @override
  String get userProfileTransferOwnership => 'Overfør ejerskab';

  @override
  String get userProfileReportMessage => 'Anmeld besked';

  @override
  String get userProfileReportUserProfile => 'Anmeld profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Spark $username ud?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Er du sikker på, at du vil sparke $username ud? De kan genindtræde med en ny invitation.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Fjern timeout?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Fjernelse af timeout vil give $username mulighed for at sende beskeder, reagere og deltage i stemmekanaler igen.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Overfør ejerskab?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Overfør ejerskab af dette community til $username? Dette kan ikke fortrydes, og du vil miste alle ejerrettigheder.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Udeluk $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Varighed af udelukkelse';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Brugerdefineret varighed (sekunder)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Enhver værdi fra $min til $max sekunder';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Slet beskedhistorik';

  @override
  String get userProfileBanDeleteNone => 'Slet ingen';

  @override
  String get userProfileBanDelete24h => 'Seneste 24 timer';

  @override
  String get userProfileBanDelete7d => 'Seneste 7 dage';

  @override
  String get userProfileBanReasonLabel => 'Årsag (valgfrit)';

  @override
  String get userProfileBanReasonHint => 'Angiv en grund til udelukkelsen';

  @override
  String get userProfileBanSubmit => 'Udeluk medlem';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Giv $username timeout';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Varighed af timeout';

  @override
  String get userProfileTimeoutSubmit => 'Timeout medlem';

  @override
  String get userProfileNicknameLabel => 'Kaldenavn';

  @override
  String get userProfileNicknameHint => 'Indtast et kaldenavn';

  @override
  String get userProfileNicknameSave => 'Gem';

  @override
  String userProfileKickSuccess(String username) {
    return 'Har smidt $username ud';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Har banlyst $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Har sat $username i timeout';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Har fjernet timeout for $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Kaldenavn opdateret';

  @override
  String get userProfileTransferSuccess => 'Ejerskab overført';

  @override
  String get durationPermanent => 'Permanent';

  @override
  String get duration60Seconds => '60 sekunder';

  @override
  String get duration5Minutes => '5 minutter';

  @override
  String get duration10Minutes => '10 minutter';

  @override
  String get duration1Hour => '1 time';

  @override
  String get duration12Hours => '12 timer';

  @override
  String get duration1Day => '1 dag';

  @override
  String get duration3Days => '3 dage';

  @override
  String get duration5Days => '5 dage';

  @override
  String get duration1Week => '1 uge';

  @override
  String get duration2Weeks => '2 uger';

  @override
  String get duration1Month => '1 måned';

  @override
  String get durationCustom => 'Tilpasset…';

  @override
  String typingIndicatorOne(String name) {
    return '$name skriver...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 og $name2 skriver...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 og $name3 skriver...';
  }

  @override
  String get typingIndicatorMultiple => 'Flere skriver...';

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
  String get typingIndicatorHandful => 'En håndfuld tastaturkrigere samles...';

  @override
  String get typingIndicatorSymphony => 'En symfoni af tastetryk er i gang...';

  @override
  String get typingIndicatorFiesta =>
      'Det er en fuldblods skrive-fiesta herinde';

  @override
  String get typingIndicatorApocalypse =>
      'Hold da op, det er en skrive-apokalypse';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Dejligt, du er her, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Velkommen, $username! Gør dig hjemme.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hej, $username! Dejligt at have dig her.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hej, $username! Hop ind, når du er klar.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hej $username, fedt at se dig her!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hej, $username! Vi håber, du nyder dit ophold.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hej, $username, velkommen om bord!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Dejligt, du er her, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Velkommen, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Velkommen, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Velkommen, $username! Vi er glade for, at du er her.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Velkommen, $username! Vi håber, du får en god oplevelse her.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Velkommen, $username! Din næste samtale starter her.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Velkommen, $username. Vi er glade for at have dig her.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Dejligt at se dig, $username! Velkommen til.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Velkommen, $username! Godt at have dig med.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Velkommen, $username! Lad os komme i gang.';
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
      other: '${count}t',
      one: '1t',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}d',
      one: '1d',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}m',
      one: '1m',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countå',
      one: '1å',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Mine enheder';

  @override
  String get linkedDevicesDescription =>
      'Se alle enheder, der er logget ind på din konto. Afbryd eventuelle sessioner, du ikke genkender.';

  @override
  String get linkedDevicesCurrentDevice => 'Denne enhed';

  @override
  String get linkedDevicesOtherDevices => 'Andre enheder';

  @override
  String get linkedDevicesEnterSelection => 'Gå til valgtilstand';

  @override
  String get linkedDevicesExitSelection => 'Afslut valgtilstand';

  @override
  String get linkedDevicesSelectAll => 'Vælg alt';

  @override
  String get linkedDevicesClearSelection => 'Ryd markering';

  @override
  String get linkedDevicesRevokeTooltip => 'Log enhed ud';

  @override
  String get linkedDevicesSignOutAll => 'Log ud fra alle andre enheder';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Log $count enheder ud',
      one: 'Log 1 enhed ud',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Log $count enheder ud',
      one: 'Log 1 enhed ud',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Log ud fra alle andre enheder';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dette vil logge de valgte enheder ud af din konto. Du skal logge ind igen på de enheder.',
      one:
          'Dette vil logge den valgte enhed ud af din konto. Du skal logge ind igen på den enhed.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Dette vil logge de valgte enheder ud af din konto. Du skal logge ind igen på de enheder.';

  @override
  String get linkedDevicesSignOutConfirm => 'Fortsæt';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Du skal logge ind igen på alle udloggede enheder';

  @override
  String get linkedDevicesLoadErrorTitle => 'Netværksfejl';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Vi har problemer med at forbinde til rum-tid-kontinuummet. Tjek venligst din forbindelse og prøv igen.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enheder afbrudt',
      one: 'Enhed afbrudt',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Kunne ikke logge ud. Prøv igen.';

  @override
  String get linkedDevicesUnknownOs => 'Ukendt OS';

  @override
  String get linkedDevicesUnknownPlatform => 'Ukendt platform';

  @override
  String get linkedDevicesViewDetails => 'Se detaljer';

  @override
  String get linkedDevicesDetailsTitle => 'Enhedsdetaljer';

  @override
  String get linkedDevicesDetailsDevice => 'Enhed';

  @override
  String get linkedDevicesDetailsClient => 'Klient';

  @override
  String get linkedDevicesDetailsLocation => 'Sted';

  @override
  String get linkedDevicesDetailsIp => 'IP-adresse';

  @override
  String get linkedDevicesDetailsLastUsed => 'Sidst brugt';

  @override
  String get linkedDevicesCurrentSession => 'Aktuel session';

  @override
  String get linkedDevicesUnknown => 'Ukendt';

  @override
  String get slowmodeStatusEnabled => 'Langsom tilstand er aktiveret';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Langsom tilstand er aktiv ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Langsom tilstand er sat til $durationLabel, men du er fritaget.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Langsom tilstand er sat til $durationLabel. Vent, før du sender en ny besked.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Langsom tilstand er sat til $durationLabel for denne kanal.';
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
      'Du kan ikke sende beskeder i denne kanal.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systemmeddelelser fra $productName-medarbejdere. Du kan ikke svare her.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Afsendelse af beskeder er midlertidigt sat på pause i dette fællesskab.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Du har timeout. Du kan ikke sende beskeder, reagere eller deltage i taleopkald, før timeouten udløber.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Du skal fuldføre oprettelsen af din konto for at sende beskeder i dette fællesskab.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Du skal bekræfte din e-mail for at sende beskeder i dette fællesskab.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Din konto er for ny til at sende beskeder i dette fællesskab.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Du har ikke været medlem af dette fællesskab længe nok til at sende beskeder.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Bekræft e-mail';

  @override
  String get accountLimitedNotice =>
      'Beskeder er sat på pause på din konto. Tjek din e-mail for et hurtigt trin, så du kan fortsætte.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Min sms gik ikke igennem';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Skriv til $supportEmail, så kigger en person på din konto. Du kan også svare på den e-mail, vi sendte dig.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Land, du er i';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopiér oplysninger';

  @override
  String get messagingPausedHelpEmailSupport => 'Skriv til support';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Konto-id: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Brugernavn: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto oprettet: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Land: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Disse filer er for store til at sende sammen';

  @override
  String get chatAttachmentDropToUpload => 'Slip filer for at uploade';

  @override
  String get chatAttachmentDropToSend => 'Slip filer for at sende nu';

  @override
  String get voiceMessageTitle => 'Talebesked';

  @override
  String get voiceMessageHoldHint =>
      'Hold for at optage. Træk til papirkurven for at slette, skub op for at låse, eller slip for at sende.';

  @override
  String get voiceMessageDiscard => 'Kassér talebesked';

  @override
  String get voiceMessageSend => 'Send talebesked';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kan ikke starte optagelse. Giv adgang til mikrofon.';

  @override
  String get voiceMessageMicInUse =>
      'Forlad taleopkaldet for at optage en stemmemeddelelse.';

  @override
  String get voiceMessageRecordingFailed => 'Optagelse mislykkedes. Prøv igen.';

  @override
  String get voiceMessageSendFailed => 'Kan ikke sende talebesked. Prøv igen.';

  @override
  String get voiceMessagePlay => 'Afspil';

  @override
  String get voiceMessagePause => 'Sæt på pause';

  @override
  String get voiceMessageSeekForward => 'Spol frem';

  @override
  String get voiceMessageSeekBackward => 'Spol tilbage';

  @override
  String get chatAttachmentEditTitle => 'Rediger vedhæftet fil';

  @override
  String get chatAttachmentFilenameLabel => 'Filnavn';

  @override
  String get chatAttachmentDescriptionLabel => 'Beskrivelse';

  @override
  String get chatAttachmentDescriptionHint => 'Valgfri alt-tekst';

  @override
  String get chatAttachmentSpoilerLabel => 'Markér som spoiler';

  @override
  String get chatAttachmentRemove => 'Fjern vedhæftet fil';

  @override
  String get chatAttachmentDownload => 'Download';

  @override
  String get chatAttachmentDownloadedToast => 'Gemt i billeder';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Kunne ikke downloade vedhæftning';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName skal have adgang til dit fotobibliotek for at gemme denne vedhæftning.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Vedhæftet fil er udløbet';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vis ($count linjer)',
      one: 'Vis ($count linje)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skjul ($count linjer)',
      one: 'Skjul ($count linje)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vis ($count rækker)',
      one: 'Vis ($count række)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skjul ($count rækker)',
      one: 'Skjul ($count række)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count linjer tilbage)',
      one: '... ($count linje tilbage)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count rækker tilbage)',
      one: '... ($count række tilbage)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Se hele filen';

  @override
  String get chatTextualPreviewChangeLanguage => 'Skift sprog';

  @override
  String get chatTextualPreviewSearchLanguage => 'Søg efter sprog…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaksfremhævning';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Ingen resultater fundet';

  @override
  String get chatTextualPreviewMoreOptions => 'Flere valgmuligheder';

  @override
  String get chatTextualPreviewWrapText => 'Ombryd tekst';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Filen er for stor til forhåndsvisning i beskeden (grænse $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Kunne ikke indlæse forhåndsvisning.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Almindelig tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiér';

  @override
  String get chatAttachmentSourceGallery => 'Galleri';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Gennemse filer';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Vis spoiler';

  @override
  String get matureMediaRevealButton => 'Vis';

  @override
  String get matureMediaRevealLabel => 'Vis følsomme medier';

  @override
  String get matureMediaAppLockedLabel =>
      'Følsomme medier er skjult på iPhone og iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Følsomme medier er skjult for din konto.';

  @override
  String get matureContentTitle => 'Indhold for voksne';

  @override
  String get matureCommunityTitle => 'Fællesskab med indhold for voksne';

  @override
  String get matureCategoryTitle => 'Kategori for voksne';

  @override
  String get matureChannelTitle => 'Kanal med indhold for voksne';

  @override
  String get communityContentWarningTitle => 'Advarsel om fællesskabsindhold';

  @override
  String get categoryContentWarningTitle => 'Advarsel om kategoriindhold';

  @override
  String get channelContentWarningTitle => 'Advarsel om kanalindhold';

  @override
  String get defaultContentWarningBody => 'Dette indeholder følsomt indhold.';

  @override
  String get matureCommunityBody =>
      'Dette fællesskab er mærket som indhold for voksne og kan indeholde materiale, der er upassende for nogle brugere.';

  @override
  String get matureCategoryBody =>
      'Denne kategori er mærket som indhold for voksne og kan indeholde materiale, der er upassende for nogle brugere.';

  @override
  String get matureChannelBody =>
      'Denne kanal er mærket som indhold for voksne og kan indeholde materiale, der er upassende for nogle brugere.';

  @override
  String get matureVoiceChannelBody =>
      'Denne talekanal er mærket som indhold for voksne og kan indeholde materiale, der er upassende for nogle brugere.';

  @override
  String get matureLinkChannelBody =>
      'Denne linkkanal er mærket som indhold for voksne og kan åbne materiale, der er upassende for nogle brugere.';

  @override
  String get matureCommunityUnavailableBody =>
      'Dette fællesskab med indhold for voksne er ikke tilgængeligt for din konto.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Denne kategori med indhold for voksne er ikke tilgængelig for din konto.';

  @override
  String get matureChannelUnavailableBody =>
      'Denne kanal med indhold for voksne er ikke tilgængelig for din konto.';

  @override
  String get matureContentAppLockedBody =>
      '18+-indhold er slået fra på iPhone og iPad. Hvis du vil se fællesskaber og kanaler markeret 18+ her, så åbn Fluxer på nettet eller på computeren, gå til \"Privatliv\" i dine indstillinger, og slå \"Tillad 18+-indhold på iPhone og iPad\" til.';

  @override
  String get matureMessageHiddenPreview => 'Besked i en 18+-kanal';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer er ikke tilgængelig på denne konto';

  @override
  String get ageRangeUnderMinimumBody =>
      'Det aldersinterval, din Apple Account deler, er under 13 år. Fluxer er kun for personer på 13 år og derover.';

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
  String get matureContentProceedButton => 'Fortsæt';

  @override
  String get matureContentUnderstandButton => 'Jeg forstår';

  @override
  String get matureContentOpenLinkButton => 'Åbn link';

  @override
  String get sensitiveContentFriendDmLabel => 'Direkte beskeder fra venner';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Direkte beskeder fra andre';

  @override
  String get sensitiveContentGuildLabel => 'Beskeder i fællesskabskanaler';

  @override
  String get sensitiveContentFilterShow => 'Vis';

  @override
  String get sensitiveContentFilterBlur => 'Slør';

  @override
  String get sensitiveContentFilterBlock => 'Bloker';

  @override
  String get sensitiveContentResetButton => 'Nulstil';

  @override
  String get sensitiveContentSaveButton => 'Gem';

  @override
  String get sensitiveContentAppLockedHint =>
      'Hvis du vil vælge \"Vis\" her, så åbn Fluxer på nettet eller på computeren, gå til \"Privatliv\" i dine indstillinger, og slå \"Tillad 18+-indhold på iPhone og iPad\" til.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return 'Overfører $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Udløber den $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Udløber mellem $start og $end';
  }

  @override
  String get connectionsTitle => 'Forbindelser';

  @override
  String connectionsDescription(String productName) {
    return 'Knyt eksterne konti og domæner til din $productName-profil. Verificerede forbindelser vil blive vist på din profil, så andre kan se dem.';
  }

  @override
  String get connectionsEmptyTitle => 'Ingen forbindelser endnu';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Knyt din Bluesky-konto eller verificer domæneejerskab for at vise dem på din profil.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verificer domæneejerskab for at vise det på din profil.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domæne';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Tilføj Bluesky-forbindelse';

  @override
  String get connectionsAddDomainAriaLabel => 'Tilføj domæneforbindelse';

  @override
  String get connectionEdit => 'Rediger';

  @override
  String get connectionRemove => 'Fjern';

  @override
  String get connectionVerifiedLabel => 'Forbindelsen er bekræftet.';

  @override
  String get connectionUnverifiedLabel =>
      'Denne forbindelse er ikke blevet bekræftet.';

  @override
  String get connectionAddTitle => 'Tilføj forbindelse';

  @override
  String get connectionTypeLabel => 'Forbindelsestype';

  @override
  String get connectionHandleLabel => 'Brugernavn';

  @override
  String get connectionDomainLabel => 'Domæne';

  @override
  String get connectionHandlePlaceholder => 'brugernavn.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'eksempel.dk';

  @override
  String get connectionAlreadyExists => 'Du har allerede denne forbindelse.';

  @override
  String get connectionConnectBluesky => 'Forbind med Bluesky';

  @override
  String get connectionContinue => 'Fortsæt';

  @override
  String get connectionVerifyTitle => 'Bekræft forbindelse';

  @override
  String get connectionVerifyInstructions =>
      'Brug posten herunder til at bevise ejerskab af domænet.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT-post';

  @override
  String get connectionDnsHostLabel => 'Vært';

  @override
  String get connectionDnsValueLabel => 'Værdi';

  @override
  String get connectionCopyHost => 'Kopiér vært';

  @override
  String get connectionCopyValue => 'Kopiér værdi';

  @override
  String get connectionCopied => 'Kopieret!';

  @override
  String get connectionTokenFileTitle => 'Gør tokenfilen tilgængelig';

  @override
  String get connectionTokenFileDescription =>
      'Download **fluxer-verification** og placer den i din **.well-known**-mappe, så vi kan validere domænet.';

  @override
  String get connectionTokenFileDownload => 'Download fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Filen indeholder den verificeringstoken, vi vil hente fra **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Gem fluxer-verification';

  @override
  String get connectionVerifyButton => 'Bekræft';

  @override
  String get connectionBack => 'Tilbage';

  @override
  String get connectionEditTitle => 'Rediger forbindelse';

  @override
  String get connectionEditDescription =>
      'Vælg, hvem der kan se denne forbindelse på din profil.';

  @override
  String get connectionVisibilityEveryone => 'Alle';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Tillad alle at se denne forbindelse på din profil';

  @override
  String get connectionVisibilityFriends => 'Venner';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Tillad dine venner at se denne forbindelse';

  @override
  String get connectionVisibilityCommunityMembers => 'Fællesskabsmedlemmer';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Tillad medlemmer fra fællesskaber, du er med i, at se denne forbindelse';

  @override
  String get connectionRemoveTitle => 'Fjern forbindelse';

  @override
  String get connectionRemoveDescription =>
      'Er du sikker på, at du vil fjerne denne forbindelse? Denne handling kan ikke fortrydes.';

  @override
  String get connectionRemoveConfirm => 'Fjern';

  @override
  String get connectionsLoadError => 'Kunne ikke indlæse forbindelser';

  @override
  String get connectionsReorderError => 'Kunne ikke opdatere rækkefølge';

  @override
  String get connectionInitiateFailed =>
      'Kunne ikke starte verificering. Prøv igen.';

  @override
  String get connectionVerifyFailed =>
      'Kunne ikke verificere. Tjek din DNS-record og prøv igen.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Kunne ikke starte Bluesky-autorisation.';

  @override
  String get connectionUpdateFailed => 'Kunne ikke opdatere forbindelse';

  @override
  String get connectionRemoveFailed => 'Kunne ikke fjerne forbindelse';

  @override
  String get connectionTokenSavedToast => 'Gemt fluxer-verificering';

  @override
  String get connectionTokenSaveFailedToast => 'Kunne ikke gemme fil';

  @override
  String get connectionEnterHandle => 'Indtast et Bluesky-håndtag.';

  @override
  String get connectionEnterDomain => 'Indtast et domæne.';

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
  String get lookAndFeelThemeSectionTitle => 'Tema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Vælg systemets udseende eller et mørkt, kulsort eller lyst udseende.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Stort dynamikområde';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Styr, hvordan HDR-billeder vises på HDR-kompatible skærme.';

  @override
  String get lookAndFeelHdrFullName => 'Fuldt dynamikområde';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Vis HDR-billeder med fuld lysstyrke og farveområde.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardområde';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Tone-map HDR-billeder til standardområde, hvilket reducerer den maksimale lysstyrke.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Visningstilstand for stort dynamikområde';

  @override
  String get lookAndFeelThemeDark => 'Mørkt tema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Mørkt (ældre) tema';

  @override
  String get lookAndFeelThemeCoal => 'Kulsort tema';

  @override
  String get lookAndFeelThemeLight => 'Lyst tema';

  @override
  String get lookAndFeelThemeSystem => 'Systemtema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synkroniser tema på tværs af enheder';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Når det er aktiveret, synkroniseres temaændringer til alle dine enheder. Når det er deaktiveret, bruger denne enhed sin egen tema-indstilling.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Systemtema deaktiverer automatisk synkronisering for at spore din systemspræference på denne enhed.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Kunne ikke synkronisere tema til din konto. Prøv igen.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Temafarver';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Tilpas de enkelte temafarver på denne enhed.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Redigerer $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synkronisering med Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Brug farver fra Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Når den er slået til, bliver farveændringer fra Theme Studio på computeren brugt på denne enhed. Når den er slået fra, beholder denne enhed sine egne farver.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Send farveændringer til Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Når den er slået til, bliver farver, du ændrer her, synkroniseret til Theme Studio på dine andre enheder. Når den er slået fra, beholder Theme Studio på computeren sine egne farver.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Farveændringer fra Theme Studio på computeren bliver ikke brugt på denne enhed.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Vigtigste farver';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Hvis du har valgt et chatbaggrundsbillede, kan du ikke se denne farve.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Nulstil alle farver for $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'Nulstil temafarver?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Dette fjerner dine tilpassede farver for $mode på denne enhed.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Brand og knapper';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat og beskeder';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Sidebjælker og navigation';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Overskrifter';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Indlejringer og omtaler';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Accenter og advarsler';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Flader og kontroller';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skalering af chat-skrifttype';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Juster skriftstørrelsen i chatten.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Skriftstørrelse i chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Appens zoomniveau';

  @override
  String get lookAndFeelAppZoomDescription => 'Juster appens zoomniveau.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Chatbaggrund';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Vælg en baggrund til chatten. Den forbliver på denne enhed.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Denne indstilling forbliver på denne enhed';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Chatbaggrund gemmes kun på denne enhed og synkroniseres ikke til andre enheder.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Standard';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Brugerdefineret billede';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Stjernefelt';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Farve $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Farveovergang $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Dæmpet baggrund';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Kunne ikke indstille dette billede som dit baggrundsbillede.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Beskeder';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Vælg, hvordan beskeder vises i chatkanaler.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Mellemrum mellem beskedgrupper';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Visning af beskeder';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Behagelig';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Rummeligt layout med tydelig visuel adskillelse mellem beskeder.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Tæt';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Viser flest mulige beskeder med minimal afstand.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Skjul brugeravatarer';

  @override
  String get lookAndFeelInterfaceTitle => 'Brugerflade';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Tilpas grænsefladeelementer og -funktioner.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Skriveindikatorer i kanallisten';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Vælg, hvordan skrivningsindikatorer vises i kanal-listen, når nogen skriver i en kanal.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Skriveindikator + avatarer';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Vis skriveindikator med brugeravatarer på kanallisten';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Kun skriveindikator';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Vis kun skriveindikatoren uden avatarer';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Skjult';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Vis ikke skriveindikatorer på kanallisten';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Vis skrivning i valgt kanal';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Når deaktiveret (standard), vises skrivningsindikatorer ikke i den kanal, du i øjeblikket ser.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'generel';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Tastaturtips';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Styr, om tastaturgenvejs-hints vises i værktøjstip.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Skjul tastaturhints i værktøjstip';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Når det er aktiveret, skjules genvejs-ikoner i værktøjstip-popups.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Server-sidebar';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfigurer, hvordan server-sidebaren viser direkte beskeder.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count communities er midlertidigt utilgængelige på grund af en fejl i flux-kondensatoren.',
      one:
          '1 community er midlertidigt utilgængelig på grund af en fejl i flux-kondensatoren.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Fællesskabet er midlertidigt utilgængeligt';

  @override
  String get guildUnavailableDescription =>
      'Der gik noget galt. Vi arbejder på det.';

  @override
  String get guildNotFoundTitle =>
      'Dette er ikke det fællesskab, du leder efter.';

  @override
  String get guildNotFoundDescription =>
      'Det fællesskab, du leder efter, er muligvis blevet slettet, eller også har du ikke adgang til det.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName er i øjeblikket kun tilgængelig for $productName-medarbejdere';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'midlertidigt utilgængelig';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Kollaps DM\'er i mappe';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Når det er aktiveret, kollapses ulæste DM\'er i server-sidebaren til en mappe på $productName-knappen. Klik på $productName-knappen, mens du er på DM-siden, for at udvide eller kollapse mappen.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Åbn fællesskaber i din seneste kanal';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Når du trykker på et fællesskab, kommer du direkte til den kanal, du senest så der. Stryg til højre for at se dets kanalliste.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalliste';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Styr, hvordan ulæstindikatoren fungerer for kanaler, der er sat på lydløs, i kanallister.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Vis indikator for ulæste beskeder i kanaler sat på lydløs';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Når det er aktiveret, viser lydløse kanaler en svag ulæst indikator til venstre. Mentioner vises stadig uanset denne indstilling.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktiv nu';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Styr, hvordan Aktiv nu vises i appen.';

  @override
  String get lookAndFeelShowActiveNowLabel => 'Vis aktiv nu på startskærmen';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Vis Aktiv nu på startskærmen for at se venner, der er aktive i taleopkald. Du får vist en forhåndsvisning, hvilken kanal de er i, hvem der allerede er der, og en hurtig måde at deltage på.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Styr synligheden af favoritter i hele appen.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Når det er aktiveret, kan du markere kanaler som favoritter, og de vises i sektionen Favoritter. Når det er deaktiveret, skjules alle favorit-relaterede UI-elementer (knapper, menupunkter). Dine eksisterende favoritter bevares.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Stjernemarkér kanaler fra chat-headeren for at have dem her.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Dit personlige område med hurtig adgang til kanaler, direkte beskeder og grupper, du holder af. Tryk på stjernen på en kanal for at tilføje den her.';

  @override
  String get favoritesWelcomeTip =>
      'Ikke noget for dig? Slå det fra når som helst.';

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
  String get favoritesCreateCategory => 'Opret kategori';

  @override
  String get favoritesCategoryNameLabel => 'Kategorinavn';

  @override
  String get favoritesHideMutedChannels =>
      'Skjul kanaler, der er sat på lydløs';

  @override
  String get favoritesShowMutedChannels => 'Vis kanaler sat på lydløs';

  @override
  String get favoritesSetNickname => 'Angiv kaldenavn';

  @override
  String get favoritesNicknameLabel => 'Kaldenavn';

  @override
  String get favoritesSaveNickname => 'Gem kaldenavn';

  @override
  String get favoritesMoveToCategory => 'Flyt til kategori';

  @override
  String get favoritesUncategorized => 'Uden kategori';

  @override
  String get favoritesOtherCategory => 'Andet';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Dette vil skjule alle favoritrelaterede UI-elementer, inklusive knapper og menupunkter. Dine eksisterende favoritter vil blive bevaret og kan genaktiveres når som helst fra Indstillinger > Avanceret > Udseende.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direkte besked';

  @override
  String get messagesMediaDisplayGroupTitle => 'Visning';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Styr, hvordan beskeder, medier og andet indhold vises.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medier';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Tilpas præferencer for mediestørrelse og knapper.';

  @override
  String get messagesMediaInputGroupTitle => 'Indtastning';

  @override
  String get messagesMediaInputGroupDescription =>
      'Tilpas indstillinger for beskedinput.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Sidepanel';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfigurer, hvordan community-sidebjælken vises.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Skjul som standard kanaler, der er sat på lydløs';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Skjul automatisk dæmpede kanaler i sidebjælken, når du tilslutter dig nye communities';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Skjul som standard kanaler, der er sat på lydløs?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'I nye fællesskaber, du bliver medlem af, skjules kanaler sat på lydløs automatisk. Vil du også anvende denne indstilling på alle dine eksisterende fællesskaber?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Stop med at skjule kanaler sat på lydløs som standard?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'I nye fællesskaber, du bliver medlem af, skjules kanaler sat på lydløs ikke længere automatisk. Vil du også vise disse kanaler i alle dine eksisterende fællesskaber?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Anvend for alle fællesskaber';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Vis i alle fællesskaber';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Kun nye fællesskaber';

  @override
  String get messagesMediaDisplaySectionTitle => 'Visning af medier';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Styr, hvordan billeder, videoer og andre medier vises. Alle medier ændres størrelse og konverteres. Ekstremt store filer, der ikke kan komprimeres til en forhåndsvisning, vil ikke blive indlejret uanset disse indstillinger.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Når de postes som links til chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Når de uploades direkte til $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Linkforhåndsvisninger';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Styr, hvordan weblink forhåndsvises i chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Vis indlejringer og forhåndsvisning af weblinks';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaktioner';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfigurer emoji-reaktioner på beskeder';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Vis emoji-reaktioner på beskeder';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoilerindhold';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Styr, hvordan spoiler-indhold vises';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Vis spoiler-indhold';

  @override
  String get messagesMediaSpoilersOnClickName => 'Ved klik';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Vis spoilerindhold, når der klikkes';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'I kanaler, jeg modererer';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Vis altid spoiler-indhold i kanaler, hvor du har tilladelsen \"Administrer beskeder\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Altid';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Vis altid spoilerindhold';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Indstillinger for mediestørrelse';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Tilpas den maksimale visningsstørrelse for indlejret og vedhæftet medie. Mindre størrelser bruger mindre skærmplads, mens større størrelser viser flere detaljer.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Medie fra links (indlejringer)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Uploadede vedhæftninger';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Mindre mediestørrelse';

  @override
  String get messagesMediaSizeComfortableName => 'Komfortabel (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Større mediestørrelse med flere detaljer';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-adfærd';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Styr, hvordan GIF\'er indsættes i chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Send GIF\'er automatisk, når de er valgt';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kameraoverførsler';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Vælg, om billeder og videoer taget med kameraet i appen gemmes på din enhed';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Gem på enhed';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Udtryksautocompletion (kolon-autocompletion)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Styr, hvad der vises i udtryksautocompletion, når du skriver kolon. Tilpas, hvilke forslag der vises, så de passer til dine præferencer.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Vis standardemojis i autofuldførelse af udtryk';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Vis tilpassede emojis i autofuldførelse af udtryk';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Vis klistermærker i autofuldførelse af udtryk';

  @override
  String get accessibilitySaturationTitle => 'Mætning';

  @override
  String get accessibilityVisualGroupTitle => 'Visuelt';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'Understreg altid links';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Vis alternativ tekst på billeder';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Vis alternativ tekst under billeder, når den er tilgængelig.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Dæmp gennemstreget tekst';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Forhåndsvisninger af DM-beskeder';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Tilstand for forhåndsvisning af DM-beskeder';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Alle beskeder';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Vis beskedforhåndsvisninger for alle private samtaler';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => 'Kun ulæste DM\'er';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Vis kun beskedforhåndsvisninger for DM\'er med ulæste beskeder';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Ingen';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Vis ikke beskedforhåndsvisninger på DM-listen';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Skærmlæser';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Styr, hvordan $productName fungerer med skærmlæsere.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Læs nye beskeder op';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Lad skærmlæsere annoncere nye beskeder, når de ankommer i den åbne kanal. Notifikationslyde påvirkes ikke.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekst til tale';

  @override
  String get accessibilityTtsGroupDescription =>
      'Vælg en hastighed for oplæsning af tekst.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Afspilningshastighed for tale';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Afspil eksempel';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Stop eksemplet';

  @override
  String get accessibilityPreviewButtonLabel => 'Forhåndsvisningsknap';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Sådan vises links: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Forhåndsvisning af bruger';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tastatur';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Vis fokusring på chattekstfelt';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Escape-tasten afslutter tastaturtilstand';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Vis genveje til kontekstmenu';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Bekræft, før opkald startes';

  @override
  String get accessibilityAnimationGroupTitle => 'Animation';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Reduceret bevægelse er slået til, så indholdsanimationer er som standard sat på pause. Du kan stadig slå dem til igen for at afspille dem.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Afspil animerede emojis';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Afspil GIF\'er automatisk';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Afspil automatisk GIF\'er, når $productName er i fokus';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Afspiller trods reduceret bevægelse.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Sat på pause på grund af reduceret bevægelse. Slå til for at lade animerede emojis fortsætte med at animere.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Sat på pause på grund af reduceret bevægelse. Slå til for at afspille GIF\'er.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Klistermærkeanimationer';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Præference for klistermærkeanimation';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Vis altid animationer';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Klistermærker animeres altid';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animer ved interaktion';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Klistermærker animeres, når du trykker på dem';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Klistermærker animeres, når du holder musen over dem eller interagerer med dem';

  @override
  String get accessibilityStickerNeverAnimateName => 'Animer aldrig';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Klistermærker animeres aldrig';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Altid animeret på trods af reduceret bevægelse.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Begrænset bevægelse begrænser klistermærker til at animere ved interaktion. Vælg altid animer for at tilsidesætte.';

  @override
  String get accessibilityMotionGroupTitle => 'Bevægelse';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synkroniser indstilling for reduceret bevægelse med systemet';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Brug enhedens systemindstilling for reduceret bevægelse, eller tilpas den nedenfor.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Reducer bevægelse';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Deaktiver animationer og overgange. Styres i øjeblikket af dine systemindstillinger.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Deaktiver animationer og overgange i hele appen.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Du styrer animerede emojis, GIF’er og klistermærker under fanen Animation.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Start opkald?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Er du sikker på, at du vil starte denne opkald?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Start opkald';

  @override
  String get accessibilityTtsSampleDescription =>
      'Hør eksempellinjen læst op med den valgte hastighed.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, jeg er fra fremtiden. Jeg kom hertil i en tidsmaskine, som du opfandt. Nu har jeg brug for din hjælp til at komme tilbage til år 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Talegenkendelse er ikke tilgængelig på denne enhed.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Afspilning af tale mislykkedes. Prøv igen, eller tjek, at lyden virker.';

  @override
  String get ttsSubstitutionUnknownUser => 'ukendt bruger';

  @override
  String get ttsSubstitutionUnknownRole => 'ukendt rolle';

  @override
  String get ttsSubstitutionUnknownChannel => 'ukendt kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'kodeblok';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'skråstreg $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName sagde: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Svarer $replyAuthorName: $authorName sagde: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'sendte et klistermærke';

  @override
  String get ttsSentAttachment => 'sendte en vedhæftet fil';

  @override
  String ttsSentAttachments(int count) {
    return 'sendt $count vedhæftede filer';
  }

  @override
  String get ttsSentEmbed => 'sendte en indlejring';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author sendte $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Sendte en vedhæftet fil';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username har fastgjort en besked til denne kanal.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username føjede $userName til gruppen.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username har tilføjet en person til gruppen.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username har forladt gruppen.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username fjernede $userName fra gruppen.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username fjernede en person fra gruppen.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username ændrede kanalnavnet til $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username ændrede kanalnavnet.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username ændrede kanalikonet.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username startede et opkald.';
  }

  @override
  String get systemCallJoinTheCall => 'Deltag i opkaldet';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username started et opkald, der varede $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Du missede et opkald fra $username, som varede $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Du missede et opkald fra $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'få sekunder';

  @override
  String get systemCallDurationMinute => 'et minut';

  @override
  String get systemCallDurationOneYear => '1 år';

  @override
  String get systemCallDurationOneMonth => '1 måned';

  @override
  String get systemCallDurationOneWeek => '1 uge';

  @override
  String get systemCallDurationOneDay => '1 dag';

  @override
  String get systemCallDurationOneHour => '1 time';

  @override
  String systemCallDurationYears(int count) {
    return '$count år';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count måneder';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count uger';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dage';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count timer';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minutter';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Opdater $productName for at se denne besked.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Bekræftelse af taleforbindelse';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du er allerede forbundet til denne stemmekanal fra $count andre enheder. Hvad vil du gøre?',
      one:
          'Du er allerede forbundet til denne stemmekanal fra 1 anden enhed. Hvad vil du gøre?',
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
  String get voiceConnectionConfirmSwitch => 'Skift til denne enhed';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Deltag bare (behold andre forbindelser)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Gør intet, jeg vil ikke deltage';

  @override
  String get voiceJoinFailedTitle => 'Kunne ikke deltage i stemmekanal';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Kunne ikke afbryde forbindelsen til dine andre enheder. Prøv igen om et øjeblik.';

  @override
  String get voiceChannelJoin => 'Deltag i talekanal';

  @override
  String get voiceCallJoin => 'Deltag i opkald';

  @override
  String get voiceChannelJoinConnect => 'Opret forbindelse til taleopkald';

  @override
  String get voiceChannelNoConnectPermission =>
      'Du har ikke tilladelse til at deltage i denne talekanal';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon-, kamera- og skærmdelingsindhold er ende-til-ende-krypteret.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon-, kamera- og skærmdelingsindhold er ende-til-ende-krypteret.';

  @override
  String get voiceChannelE2eeBroken =>
      'End-to-end-kryptering er ikke tilgængelig, fordi en deltager i denne talekanal ikke understøtter funktionen.';

  @override
  String get voiceCallE2eeBroken =>
      'End-to-end-kryptering er ikke tilgængelig, fordi en deltager i dette opkald ikke understøtter funktionen.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Denne klient skal opdateres, før du kan deltage i dette krypterede opkald.';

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
      'Kunne ikke starte din mikrofon. Du er stadig i opkaldet.';

  @override
  String get voiceChannelStatusConnecting => 'Forbinder…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobilenhed';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Computer';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Fællesskabets mute';

  @override
  String get voiceParticipantTooltipMuted => 'Mikrofon slået fra';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Fællesskabets døvhed';

  @override
  String get voiceParticipantTooltipDeafened => 'Lyden er slået fra';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Forbindelse: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deltagere',
      one: '1 deltager',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Forlad';

  @override
  String get voiceControlMute => 'Slå mikrofon fra';

  @override
  String get voiceControlUnmute => 'Slå mikrofon til';

  @override
  String get voiceControlDeafen => 'Slå lyden fra';

  @override
  String get voiceControlUndeafen => 'Slå lyden til';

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
  String get voiceControlFlipCamera => 'Skift kamera';

  @override
  String get voiceControlScreenShare => 'Skærmdeling';

  @override
  String get voiceScreenShareNotificationText => 'Deler din skærm.';

  @override
  String get voiceControlDisconnect => 'Afbryd forbindelse';

  @override
  String get voiceInChat => 'I talechat';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Forbindelse mislykkedes';

  @override
  String get voiceConnectionRetry => 'Prøv igen';

  @override
  String get voiceConnectionDismiss => 'Luk';

  @override
  String get voiceCallControlsSheetLabel => 'Styring af taleopkald';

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
  String get voiceConnectionDisconnected => 'Afbrudt';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Måler svartid ...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Gå til $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Tilpas sidebjælkens bredde';

  @override
  String get voiceConnectionTitle => 'Taleforbindelse';

  @override
  String get voiceConnectionAdvancedStats => 'Avanceret';

  @override
  String get voiceShowCallAvatars => 'Vis opkaldsavatarer';

  @override
  String get voiceShowConnectionId => 'Vis forbindelses-id';

  @override
  String get voiceAudioProcessing => 'Lydbehandling';

  @override
  String get voiceConnectionSessionSection => 'Session';

  @override
  String get voiceConnectionDurationLabel => 'Varighed';

  @override
  String get voiceConnectionParticipantsLabel => 'Deltagere';

  @override
  String get voiceConnectionNetworkSection => 'Netværk';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Udgående';

  @override
  String get voiceConnectionReceiveLabel => 'Modtag';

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
  String get userAreaMuteMicrophone => 'Slå mikrofonen fra';

  @override
  String get userAreaUnmuteMicrophone => 'Slå mikrofonen til';

  @override
  String get userAreaUserSettings => 'Brugerindstillinger';

  @override
  String get voiceParticipantMenuViewProfile => 'Se profil';

  @override
  String get voiceParticipantMenuReport => 'Anmeld';

  @override
  String get voiceParticipantMenuFocus => 'Fremhæv denne person';

  @override
  String get voiceParticipantMenuUnfocus => 'Fjern fremhævelse';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Slå mikrofonen fra for medlemmet i fællesskabet';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Slå lyden fra for medlemmet i fællesskabet';

  @override
  String get voiceParticipantMenuUserVolume => 'Brugerens lydstyrke';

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
  String get voiceParticipantMenuStreamVolume => 'Streamlydstyrke';

  @override
  String get voiceParticipantMenuStopStreaming => 'Stop stream';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Vis';

  @override
  String get voiceCallViewModeGrid => 'Gitter';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Taleindstillinger';

  @override
  String get voicePanelUseEarpieceLabel => 'Brug øresnegl';

  @override
  String get voiceOutputRouteSpeaker => 'Højttaler';

  @override
  String get voiceOutputRouteEarpiece => 'Øresnegl';

  @override
  String get voiceOutputRouteHeadset => 'Hovedtelefoner';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Skift lydudgang';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Vis kun videoer';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Vis kun deltagere, der har deres kamera tændt.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Vis mit eget kamera';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioritér talere';

  @override
  String get voiceTextChatShow => 'Vis chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ulæste beskeder',
      one: '$count ulæst besked',
    );
    return 'Vis chat med $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Kameratilladelse er påkrævet for video.';

  @override
  String get voiceMicPermissionRequired =>
      'Giv adgang til mikrofonen for at slå mikrofonen til i dette opkald.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Kunne ikke starte skærmdeling. Prøv igen.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Tilladelse til skærmdeling blev nægtet.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Skærmdeling er ikke tilgængelig på denne enhed.';

  @override
  String get voiceWatchStream => 'Se stream';

  @override
  String get voiceStopWatching => 'Stop med at se';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Stop med at se det aktuelle stream';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Fuld skærm';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Afslut fuld skærm';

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
  String get voiceOwnScreenShareTitle => 'Du sender';

  @override
  String get voiceOwnScreenShareSubtitle => 'Dit stream er live for deltagere.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video fra en, du har blokeret';

  @override
  String get voiceLiveBadge => 'Live';

  @override
  String get dmVoiceViewCall => 'Se opkald';

  @override
  String get dmVoiceCallFullScreen => 'Fuld skærm';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Åbn opkald i fuld skærm';

  @override
  String get dmVoiceStripStatusConnecting => 'Forbinder…';

  @override
  String get dmVoiceStripStatusInCall => 'I opkald';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Taleopkald';

  @override
  String get dmVoiceCallBarConnecting => 'Forbinder…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direkte opkald';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Gruppekald';

  @override
  String get dmVoiceCallBarIssueFallback => 'Stemmeproblem';

  @override
  String get dmVoiceFullscreenTitle => 'Tale';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Stemme forbundet';

  @override
  String get notificationsPageTitle => 'Notifikationer';

  @override
  String get notificationsFilterUnreads => 'Ulæste';

  @override
  String get notificationsFilterMentions => 'Omtaler';

  @override
  String get notificationsBookmarksTooltip => 'Gemte beskeder';

  @override
  String get notificationsMentionFilterTooltip => 'Filtrer omtaler';

  @override
  String get notificationsMentionFiltersTitle => 'Nævnelsesfiltre';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Inkluder @alle og @her-nævnelser';

  @override
  String get notificationsMentionIncludeRoles => 'Inkluder rollenævnelser';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Inkluder alle omtaler fra fællesskabet';

  @override
  String get notificationsNoUnreadTitle => 'Ingen ulæste beskeder';

  @override
  String get notificationsNoUnreadBody => 'Du er helt opdateret.';

  @override
  String get notificationsNoMentionsTitle => 'Ingen nylige omtaler';

  @override
  String get notificationsNoMentionsBody =>
      'Alle @nævnelser af dig vil blive vist her i 7 dage.';

  @override
  String get notificationsMentionsEndTitle => 'Du har nået slutningen';

  @override
  String get notificationsMentionsEndBody =>
      'Du har set alle dine seneste nævnelser. Bare rolig, der dukker flere op snart.';

  @override
  String get notificationsJump => 'Gå til';

  @override
  String get notificationsRemoveMentionTooltip => 'Fjern omtale';

  @override
  String get notificationsViewAllUnread => 'Se alle ulæste';

  @override
  String get notificationsMarkAsRead => 'Markér som læst';

  @override
  String get notificationsExpand => 'Udvid';

  @override
  String get notificationsCollapse => 'Skjul';

  @override
  String get notificationsMessageUnavailable =>
      'Denne besked kunne ikke indlæses.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author nævnte dig i $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author svarede dig i $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author nævnte dig:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author svarede dig:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Send et svar';

  @override
  String get notificationsRecentActivity => 'Seneste aktivitet';

  @override
  String get notificationsRemoveNotification => 'Fjern notifikation';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining tegn tilbage';
  }

  @override
  String get characterCounterTooLong => 'Beskeden er for lang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Beskeder kan være op til $maxLengthString tegn. Gør denne besked kortere for at sende den.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining tegn tilbage. Få $productName til at skrive op til $premiumMaxLength tegn.';
  }

  @override
  String get chatMessageFailedToSend => 'Besked kunne ikke sendes';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Kunne ikke sende besked. Tryk for indstillinger.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Din besked kunne ikke leveres. Dette skyldes normalt, at du ikke deler et fællesskab med modtageren, eller at modtageren kun accepterer direkte beskeder fra venner. Du skal muligvis også justere dine egne indstillinger for direkte beskeders privatliv i $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Din besked kunne ikke leveres. Du skal fuldføre oprettelsen af din konto for at sende direkte beskeder.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Din besked kunne ikke leveres. Du skal fuldføre oprettelsen af din konto for at sende beskeder.';

  @override
  String get chatSendFailureContentBlocked =>
      'Din besked kunne ikke leveres, fordi den blev markeret af vores sikkerhedssystemer. Hvis du mener, at dette er en fejl, bedes du kontakte support.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Din besked kunne ikke leveres, fordi den blev markeret af vores sikkerhedssystemer. Hvis du mener, at dette er en fejl, bedes du kontakte administratorerne af denne instans.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Din besked kunne ikke leveres, fordi den indeholder modne emoji eller klistermærker, der ikke er tilladt i denne kontekst.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Kun du kan se denne besked.';

  @override
  String get chatClientSystemDismiss => 'Luk';

  @override
  String get privacyDashboardCommunicationSection => 'Kommunikation';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profilsynlighed';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Venner og direkte beskeder';

  @override
  String get privacyDashboardActivitySharingSection => 'Aktivitetsdeling';

  @override
  String get privacyDashboardSensitiveContentSection => 'Følsomt indhold';

  @override
  String get privacyDashboardDataExportSection => 'Dataeksport';

  @override
  String get privacyDashboardDataDeletionSection => 'Sletning af data';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Hvem kan se din fulde profil';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Venner og alle fællesskaber';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Din fulde profil er synlig for venner og alle i dine fællesskaber';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Kun venner og små fællesskaber';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Din fulde profil er synlig for venner og medlemmer af dine fællesskaber med 200 eller færre medlemmer';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Kun venner';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Din fulde profil er kun synlig for dine venner';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Venneanmodninger';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Alle';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Venner af venner';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Fællesskabsmedlemmer';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Direkte beskeder';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Tillad direkte beskeder fra fællesskabsmedlemmer';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Tillad direkte beskeder fra bots i fællesskaber';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Indgående opkald';

  @override
  String get privacyDashboardAllowedCallers => 'Tilladte opkaldere';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Bloker alle indgående opkald';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Tillad kun venner at ringe til dig (anbefalet)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Tillad venner plus yderligere grupper, du vælger';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Tillad alle at ringe til dig, selv fremmede';

  @override
  String get privacyDashboardAdditionalGroups => 'Yderligere grupper';

  @override
  String get privacyDashboardRingBehavior => 'Opkaldsindstillinger';

  @override
  String get privacyDashboardSilentCalls => 'Lydløse opkald fra alle';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Hvem kan føje dig til gruppechats';

  @override
  String get privacyDashboardAllowedInvites => 'Tilladte invitationer';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Lad ingen tilføje dig til gruppechats uden at spørge';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Tillad kun venner at tilføje dig uden at spørge (anbefales)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Tillad venner plus yderligere grupper at tilføje dig';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Tillad alle at tilføje dig til gruppechats uden at spørge';

  @override
  String get privacyDashboardVoiceActivityTitle => 'Taleaktivitet i Aktiv nu';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Del din taleaktivitet med venner';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Del taleaktivitet med alle venner?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Stop med at dele taleaktivitet med alle venner?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Du er ved at begynde at dele din taleaktivitet med alle dine venner, også fremtidige. Dette sender en opdatering til dem alle og kan først ændres igen om 24 timer.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Du er ved at stoppe med at dele din taleaktivitet med alle dine venner, også fremtidige. Dette sender en opdatering til dem alle og kan først ændres igen om 24 timer.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ja, del med alle venner';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'Ja, stop deling';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Tilgængelig igen om $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Deling af taleaktivitet opdateret';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Kunne ikke opdatere deling af taleaktivitet lige nu';

  @override
  String get privacyDashboardDataExportDesc =>
      'Opret et arkiv med dine kontodata, herunder beskeder og URL’er til vedhæftede filer, som du kan downloade. De fleste vil have det hele, men du kan begrænse omfanget nedenfor.';

  @override
  String get privacyDashboardExportMyData => 'Eksporter mine data';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Fjern permanent beskeder, du har sendt i DM\'er, gruppe-DM\'er og fællesskaber. Arbejdet udføres i baggrunden, og du får en direkte besked, når det er færdigt.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Slet mine beskeder';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Tillad direkte beskeder fra fællesskabsmedlemmer?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Bloker direkte beskeder fra fællesskabsmedlemmer?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Tillad bots at sende dig direkte beskeder?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Bloker bots fra at sende dig direkte beskeder?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Vil du også tillade direkte beskeder fra medlemmer af dine eksisterende fællesskaber?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Vil du også blokere direkte beskeder fra medlemmer af dine eksisterende fællesskaber?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Vil du også tillade bots fra dine eksisterende fællesskaber at sende dig direkte beskeder?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Vil du også blokere bots fra dine eksisterende fællesskaber?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Du kan også ændre denne indstilling pr. fællesskab ved at trykke og holde på fællesskabets navn og vælge Privatlivsindstillinger.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Tillad for alle fællesskaber';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Bloker for alle fællesskaber';

  @override
  String get privacyDashboardDmConfirmSkip => 'Spring dette trin over';

  @override
  String get privacyDashboardDataRequestGoBack => 'Gå tilbage';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Eksporter mine data';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Slet mine beskeder';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Vi behandler dette hurtigst muligt. Du får en e-mail, når dit arkiv er klar.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Vi behandler dette hurtigst muligt. Du får en direkte besked fra os, når det er færdigt.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Hvad skal medtages';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Alt';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Eksporter alle beskeder, du nogensinde har sendt, plus alle dine kontoindstillinger, medlemskaber og metadata.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Brugerdefineret valg';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Vælg, hvilke samtaletyper, fællesskaber og tidsrum der skal inkluderes i arkivet.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Vælg, hvad der skal inkluderes';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Vælg, hvilke typer samtaler der skal ryddes op i.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Kun steder, jeg ikke længere har adgang til';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Slet kun beskeder fra fællesskaber og gruppe-DM\'er, du har forladt eller er blevet fjernet fra.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Hvilke samtaler';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Vælg, hvilke typer samtaler du vil inkludere.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Åbne DM\'er';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Lukkede direkte beskeder';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Gruppechats';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Fællesskaber';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Hvilke fællesskaber';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Fællesskabsfilter';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Inkluder alle undtagen valgte';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Kun de valgte';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Du er ikke medlem af nogen fællesskaber lige nu.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Tidsinterval';

  @override
  String get privacyDashboardDataRequestDateMode => 'Tidsinterval';

  @override
  String get privacyDashboardDataRequestAllTime => 'Hele perioden';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Brugerdefineret interval';

  @override
  String get privacyDashboardDataRequestStartDate => 'Startdato';

  @override
  String get privacyDashboardDataRequestEndDate => 'Slutdato';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Lad et felt stå tomt, hvis perioden ikke skal have en grænse i den retning.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Vælg mindst én samtaletype, der skal inkluderes.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Startdatoen skal være før slutdatoen.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Gennemse og bekræft';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Vi opretter et arkiv, der kan downloades, med alle de beskeder, du nogensinde har sendt, og sender dig en e-mail, når det er klar. Downloadlinket i den e-mail udløber efter 7 dage.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Vi opretter et arkiv, der kan downloades, som matcher filtrene nedenfor, og sender dig en e-mail, når det er klar. Downloadlinket i e-mailen udløber efter 7 dage.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Slet permanent de beskeder, der matcher filtrene nedenfor. Dette kan ikke fortrydes.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Dette kan ikke fortrydes, når det er startet. Vi sender dig en direkte besked, når det er færdigt.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Anmod om eksport';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Slet beskeder';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Søgeområde';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Samtaler';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Fællesskaber';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Tidsinterval';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Ingen';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Fra $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Indtil $end';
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
      other: '$count fællesskaber',
      one: '$count fællesskab',
    );
    return 'Alle undtagen $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fællesskaber',
      one: '$count fællesskab',
    );
    return 'Kun $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Åbne direkte beskeder';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Lukkede direkte beskeder';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Direkte beskeder (åbne og lukkede)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Gruppechats';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Fællesskaber';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timer',
      one: '$hours time',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter',
      one: '$minutes minut',
    );
    return '$_temp0 og $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timer',
      one: '$hours time',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter',
      one: '$minutes minut',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekunder',
      one: '$seconds sekund',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Kunne ikke indlæse privatlivsindstillinger';

  @override
  String get privacyDashboardRetry => 'Prøv igen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Kunne ikke gemme indstillinger for følsomt indhold.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Kunne ikke fuldføre anmodning.';

  @override
  String get chatMessageDeleteFailed => 'Sletning mislykkedes';

  @override
  String get chatMessageAddReaction => 'Tilføj reaktion';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dobbelttryk på en besked for at';

  @override
  String get doubleTapEditHint =>
      'Dobbelttryk på din egen besked for at redigere den';

  @override
  String get doubleTapReactionEdit => 'Rediger';

  @override
  String get doubleTapReactionEditTitle => 'Rediger standard';

  @override
  String get doubleTapReactionEditSubtitle => 'Vælg emoji til dobbelttryk';

  @override
  String get messagesMediaGesturesSectionTitle => 'Bevægelser';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Indstil dobbelttryk og strygning på beskeder.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reaktionsemoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Bruges, når dobbelttryk er sat til at tilføje en reaktion.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Handling ved dobbelttryk';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Tilføj reaktion';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Tilføjer din standardemoji for dobbelttryk som reaktion.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Rediger besked';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Åbner redigering af beskeder, du har sendt. Andre beskeder påvirkes ikke.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Ingen handling';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dobbelttryk er slået fra.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Stryg fra højre mod venstre';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Stryg for at svare';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Stryg på en besked for at svare, og hold nede for at redigere dine egne beskeder.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Vis kanaldetaljer';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Stryg på en besked, eller tryk på kanalens overskrift for at åbne kanaldetaljer i et sidepanel.';

  @override
  String get chatMessageEdit => 'Rediger besked';

  @override
  String get chatMessageReply => 'Svar';

  @override
  String get notificationReplyPlaceholder => 'Besked';

  @override
  String get notificationReplyFailed => 'Kunne ikke sende svar';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Beskeder';

  @override
  String get notificationChannelDirectMessages => 'Direkte beskeder';

  @override
  String get notificationChannelForumPosts => 'Nye forumindlæg';

  @override
  String get notificationChannelMessagesSilent => 'Beskeder uden lyd';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Direkte beskeder uden lyd';

  @override
  String get notificationChannelDescription => 'Beskeder og advarsler';

  @override
  String get notificationNewMessageFallback => 'Ny besked';

  @override
  String get notificationLocalUserName => 'Mig';

  @override
  String get notificationGroupDmTitle => 'Gruppebesked';

  @override
  String get notificationUnknownSender => 'Ukendt';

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
  String get chatMessageForward => 'Videresend';

  @override
  String get forwardMessageTitle => 'Videresend besked';

  @override
  String get forwardSearchHint => 'Søg i kanaler eller DM\'er';

  @override
  String get forwardDirectMessagesSection => 'Direkte beskeder';

  @override
  String get forwardCommentHint => 'Tilføj en kommentar (valgfrit)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Send ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Ingen kanaler fundet';

  @override
  String get forwardSuccessToast => 'Besked videresendt';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Kommentarer er utilgængelige, fordi en valgt kanal har slowmode aktiveret.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Venter på, at ventetiden i langsom tilstand udløber i en eller flere valgte kanaler.';

  @override
  String get slowmodeRateLimitedTitle => 'Langsom tilstand aktiv';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Slowmode er slået til – vent $duration, før du sender en ny besked.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Direkte upload er deaktiveret under slowmotion.';

  @override
  String get shareMediaTitle => 'Del til';

  @override
  String get shareMediaMessageHint => 'Tilføj en valgfri besked…';

  @override
  String get shareMediaSendButton => 'Send';

  @override
  String get shareMediaSuccessToast => 'Medier delt';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Delt med $count destinationer';
  }

  @override
  String get shareMediaFailedToast => 'Kunne ikke dele medier';

  @override
  String get forwardDestinationNoSendPermission =>
      'Du kan ikke sende beskeder her';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Du kan ikke indlejre links her';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Du kan ikke vedhæfte filer her';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Afsendelse af beskeder er deaktiveret i dette fællesskab';

  @override
  String get forwardDestinationTimedOut =>
      'Du er på timeout i dette fællesskab';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Slowmode - vent $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopiér besked';

  @override
  String get chatMessageCopyEmbedText => 'Kopiér embed-tekst';

  @override
  String get chatMessageTranslate => 'Oversæt';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Oversat fra $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Se original';

  @override
  String get chatMessageSeeTranslation => 'Se oversættelse';

  @override
  String get chatMessageTranslating => 'Oversætter…';

  @override
  String get chatMessageTranslateFailed => 'Kunne ikke oversætte denne besked.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Oversættelse er ikke tilgængelig på denne enhed.';

  @override
  String get chatMessageSpeak => 'Læs besked op';

  @override
  String get chatMessageStopSpeaking => 'Stop oplæsning';

  @override
  String get chatMessagePin => 'Fastgør besked';

  @override
  String get chatMessageUnpin => 'Fjern fastgørelse af besked';

  @override
  String get chatMessageUnpinIt => 'Fjern fastgørelse';

  @override
  String get chatMessageBookmark => 'Gem besked';

  @override
  String get chatMessageRemoveBookmark => 'Fjern fra gemte beskeder';

  @override
  String get chatMessageMarkAsUnread => 'Markér som ulæst';

  @override
  String get chatMessageCopyMessageLink => 'Kopiér link til besked';

  @override
  String get chatMessageOpenLink => 'Åbn link';

  @override
  String get chatMessageCopyLink => 'Kopiér link';

  @override
  String get chatMessageCopyMessageId => 'Kopiér besked-ID';

  @override
  String get chatMessageViewReactions => 'Se reaktioner';

  @override
  String get chatMessageRemoveAllReactions => 'Fjern alle reaktioner';

  @override
  String get chatMessageDebug => 'Fejlfind besked';

  @override
  String get messageAlertNote => 'Bemærk';

  @override
  String get messageAlertTip => 'Tip';

  @override
  String get messageAlertImportant => 'Vigtigt';

  @override
  String get messageAlertWarning => 'Advarsel';

  @override
  String get messageAlertCaution => 'Pas på';

  @override
  String get chatMessageDebugSheetTitle => 'Fejlfind besked';

  @override
  String get chatMessageDebugCopyJson => 'Kopiér JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Besked-JSON kopieret til udklipsholder';

  @override
  String get chatReactionsSheetTitle => 'Reaktioner';

  @override
  String get chatReactionsSheetEmpty => 'Ingen har reageret med denne endnu.';

  @override
  String get chatReactionAddFailed => 'Kunne ikke tilføje reaktion';

  @override
  String get chatReactionRemoveFailed => 'Kunne ikke fjerne reaktion';

  @override
  String get chatMessageReport => 'Anmeld besked';

  @override
  String get reportFlowTitleMessage => 'Anmeld besked';

  @override
  String get reportFlowTitleUserProfile => 'Anmeld profil';

  @override
  String get reportFlowTitleCommunity => 'Anmeld fællesskab';

  @override
  String get reportFlowSummaryTitle => 'Tjek din anmeldelse';

  @override
  String get reportFlowSummarySubtitle =>
      'Sørg for, at det ser rigtigt ud, før du sender det.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Anmeld kun det, du ærligt mener bryder reglerne. Misbrug af anmeldelser går imod vores $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink =>
      'retningslinjer for fællesskabet';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Anmeld kun det, du ærligt mener bryder reglerne, og send helst ikke den samme anmeldelse to gange.';

  @override
  String get reportFlowSelectedMessage => 'Besked, du anmelder';

  @override
  String get reportFlowSelectedPerson => 'Person, du anmelder';

  @override
  String get reportFlowSelectedCommunity => 'Fællesskab, du anmelder';

  @override
  String get reportFlowReportCategory => 'Dine svar';

  @override
  String get reportFlowSubmit => 'Send anmeldelse';

  @override
  String get reportFlowBack => 'Tilbage';

  @override
  String get reportFlowNext => 'Næste';

  @override
  String get reportFlowDone => 'Færdig';

  @override
  String get reportFlowThankYouTitle => 'Anmeldelse sendt';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Tak, fordi du gjorde os opmærksom på det';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Sikkerhedsteamet hos $productName vil gennemgå din anmeldelse. Vi afslører ikke, at den kom fra dig.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratorerne af denne instans vil gennemgå din anmeldelse. Vi afslører ikke, at den kom fra dig.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Tak, fordi du fortalte os det. Dette overtræder ikke i sig selv vores regler, så vi har ikke sendt en anmeldelse. Hvis det er rettet mod nogen eller indeholder nedsættende udtryk, så anmeld det igen, og vælg »Krænkende eller skadeligt indhold«.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Tak, fordi du fortalte os det. Dette overtræder ikke i sig selv vores regler, så vi har ikke sendt en anmeldelse.';

  @override
  String get reportFlowMoreYouCanDo => 'Dine muligheder';

  @override
  String reportFlowBlockName(String name) {
    return 'Bloker $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Skjuler vedkommendes beskeder og forhindrer vedkommende i at sende dig direkte beskeder';

  @override
  String get reportFlowBlockButton => 'Bloker';

  @override
  String get reportFlowBlockedButton => 'Blokeret';

  @override
  String get reportFlowUrgentBanner =>
      'Hvis nogen er i umiddelbar fare, skal du først kontakte de lokale nødtjenester.';

  @override
  String get reportFlowLoadFailed =>
      'Kunne ikke indlæse anmeldelsesformularen.';

  @override
  String get reportFlowTryAgain => 'Prøv igen';

  @override
  String get reportFlowOutdated =>
      'Anmeldelsesformularen er ændret. Start venligst forfra.';

  @override
  String get reportFlowAlreadyReported =>
      'Du har allerede anmeldt denne besked.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Du har allerede anmeldt denne profil i dag.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Du har allerede anmeldt dette fællesskab.';

  @override
  String get reportFlowRateLimited =>
      'Du sender anmeldelser for hurtigt. Prøv igen senere.';

  @override
  String get reportFlowSubmitFailed =>
      'Din anmeldelse blev ikke sendt. Prøv igen.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Fuldfør oprettelsen af din konto, og bekræft din e-mailadresse for at sende anmeldelser.';

  @override
  String get chatMessageSuppressEmbeds => 'Skjul indlejringer';

  @override
  String get chatMessageUnsuppressEmbeds => 'Vis indlejringer';

  @override
  String get chatMessageDelete => 'Slet besked';

  @override
  String get chatMessageDeleteConfirmTitle => 'Slet besked';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Er du sikker på, at du vil slette denne besked?';

  @override
  String get chatMessageDeleteAttachment => 'Slet vedhæftet fil';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Er du sikker på, at du vil slette denne vedhæftede fil?';

  @override
  String get chatMessageEditAttachmentAltText => 'Rediger alternativ tekst';

  @override
  String get chatMessageMore => 'Mere';

  @override
  String get chatEditingMessage => 'Redigerer besked';

  @override
  String get chatReplyOriginalDeleted => 'Oprindelig besked blev slettet';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Kunne ikke indlæse den originale besked';

  @override
  String get chatReplyAttachedMedia => 'Beskeden indeholder vedhæftet medie';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokerede beskeder',
      one: '1 blokeret besked',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potentielle spam-beskeder',
      one: '1 potentiel spam-besked',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Svar skjult, fordi den oprindelige forfatter er blokeret.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Svar skjult, fordi den oprindelige forfatter er markeret som spammer.';

  @override
  String get devMarkAsSpamLocally => 'Markér som spam lokalt';

  @override
  String get devIgnoreSpamFlag => 'Ignorer spammarkering';

  @override
  String get chatMessagesLoadError => 'Kunne ikke indlæse beskeder.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Kunne ikke indlæse beskeder';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Tilsidesæt indstillingen for omtaler?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname foretrækker at blive @omtalt i svar. Send uden omtalen alligevel?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname foretrækker svar uden en @omtale. Send alligevel med omtalen?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignorer præference';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klik for at slå omtalen af den bruger, du svarer, fra.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klik for at slå omtalen af den bruger, du svarer, til.';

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
  String get chatReplyMentionAccessibilityLabel => 'Mention svar-bruger';

  @override
  String get chatReplyMentionOn => 'TIL';

  @override
  String get chatReplyMentionOff => 'FRA';

  @override
  String chatReplyingTo(String authorName) {
    return 'Svarer $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Videresendt fra $source';
  }

  @override
  String get chatForwardedLabel => 'Videresendt';

  @override
  String get chatForwardedFromLabel => 'Videresendt fra';

  @override
  String get chatReplyCancel => 'Annuller svar';

  @override
  String get chatEditMessageHint => 'Rediger besked';

  @override
  String get chatEditNoChanges => 'Ingen ændringer at gemme';

  @override
  String get chatEditFailed => 'Din besked blev ikke opdateret';

  @override
  String get chatEditFailedEditAgain => 'Rediger igen';

  @override
  String get chatChannelNotReady =>
      'Denne kanal er ikke klar endnu. Prøv igen om et øjeblik.';

  @override
  String get chatMessageEdited => '(redigeret)';

  @override
  String get chatMessageSilent => 'Dette var en @silent besked.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'I dag kl. $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'I går kl. $time';
  }

  @override
  String get mediaViewerImagePreview => 'Billedforhåndsvisning';

  @override
  String get mediaViewerClose => 'Luk mediefremviser';

  @override
  String get mediaViewerOpenInBrowser => 'Åbn i browser';

  @override
  String get mediaViewerOptions => 'Medieindstillinger';

  @override
  String get mediaViewerCopyLink => 'Kopiér link';

  @override
  String get mediaViewerForward => 'Videresend';

  @override
  String get mediaViewerZoomIn => 'Zoom ind';

  @override
  String get mediaViewerZoomOut => 'Zoom ud';

  @override
  String get mediaViewerPreviousAttachment => 'Forrige vedhæftede fil';

  @override
  String get mediaViewerNextAttachment => 'Næste vedhæftede fil';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Vedhæftning $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Luk';

  @override
  String get videoPlayerPlay => 'Afspil';

  @override
  String get videoPlayerPause => 'Sæt på pause';

  @override
  String get videoPlayerVolume => 'Lydstyrke';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Afspilningshastighed ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Fuld skærm';

  @override
  String get chatAttachmentVideoToggleControls => 'Skift video-kontroller';

  @override
  String get chatAttachmentVideoMute => 'Slå video fra';

  @override
  String get chatAttachmentVideoUnmute => 'Slå video til';

  @override
  String get chatAttachmentVideoPlay => 'Afspil video';

  @override
  String get chatAttachmentVideoPause => 'Sæt video på pause';

  @override
  String get chatAttachmentVideoProgress => 'Videoens afspilningsposition';

  @override
  String get chatVideoPlaybackFailed => 'Kunne ikke afspille denne video.';

  @override
  String get chatImageCouldNotLoad => 'Kunne ikke indlæse dette billede.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Giv brugere med denne rolle, der har tilladelse til at se denne kanal, besked.';

  @override
  String get composerAutocompleteSuggestions => 'Forslag';

  @override
  String get composerAutocompleteCommandsHeading => 'Kommandoer';

  @override
  String get composerAutocompleteChoicesHeading => 'Valg';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Valgfrie argumenter';

  @override
  String get composerAutocompleteStickersHeading => 'Klistermærker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojis';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'er';

  @override
  String get composerAutocompleteNoGifs => 'Ingen GIF\'er fundet';

  @override
  String get composerCommandShrugDescription =>
      'Tilføjer ¯\\_(ツ)_/¯ til din besked.';

  @override
  String get composerCommandTableflipDescription =>
      'Tilføjer (╯°□°)╯︵ ┻━┻ til din besked.';

  @override
  String get composerCommandUnflipDescription =>
      'Tilføjer ┬─┬ ノ( ゜-゜ノ) til din besked.';

  @override
  String get composerCommandMeDescription =>
      'Send en handlingsbesked (vises med kursiv).';

  @override
  String get composerCommandSpoilerDescription =>
      'Send en spoilerbesked (pakkes ind i spoilertags).';

  @override
  String get composerCommandTtsDescription => 'Send en tekst-til-tale-besked.';

  @override
  String get composerCommandNickDescription =>
      'Skift dit kaldenavn i dette fællesskab.';

  @override
  String get composerCommandKickDescription =>
      'Fjern et medlem fra dette fællesskab.';

  @override
  String get composerCommandBanDescription =>
      'Udeluk et medlem fra dette fællesskab.';

  @override
  String get composerCommandMsgDescription =>
      'Send en direkte besked til en bruger.';

  @override
  String get composerCommandSavedDescription => 'Send et gemt medieelement.';

  @override
  String get composerCommandStickerDescription => 'Send et klistermærke.';

  @override
  String get composerCommandGifDescription => 'Søg efter og send en GIF.';

  @override
  String get composerCommandMemberOption =>
      'Det medlem, handlingen skal gælde for.';

  @override
  String get composerCommandReasonOption => 'Årsag (valgfri).';

  @override
  String get composerCommandMessageOption => 'Beskeden, der skal sendes.';

  @override
  String get composerCommandQueryOption => 'Hvad du skal søge efter.';

  @override
  String get composerCommandNicknameOption =>
      'Dit nye kaldenavn, eller lad stå tomt for at nulstille det.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Hvor meget af medlemmets seneste beskedhistorik der skal slettes.';

  @override
  String get composerCommandDeleteMessagesNone => 'Slet ingen';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Tidligere $count dage';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Seneste 24 timer';

  @override
  String get composerCommandOptionRequired =>
      'Denne indstilling er påkrævet. Angiv venligst en værdi.';

  @override
  String get composerCommandClear => 'Ryd kommando';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Du ændrede dit kaldenavn i dette fællesskab fra **$previousNickname** til **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Ukendt bruger';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Kunne ikke sende en besked til **$username**. De har muligvis deaktiveret direkte beskeder, eller du er muligvis blokeret.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count mere';
  }

  @override
  String get addGuildModalTitle => 'Tilføj et fællesskab';

  @override
  String get addGuildModalLandingDescription =>
      'Opret et nyt fællesskab, eller bliv medlem af et eksisterende.';

  @override
  String get addGuildCreateCommunity => 'Opret fællesskab';

  @override
  String get addGuildJoinCommunity => 'Bliv medlem af fællesskabet';

  @override
  String get addGuildImportDiscordTemplate => 'Importer Discord-skabelon';

  @override
  String get addGuildJoinTitle => 'Bliv medlem af et fællesskab';

  @override
  String get addGuildJoinDescription =>
      'Indtast invitationslinket for at blive medlem af et fællesskab.';

  @override
  String get addGuildInviteLinkLabel => 'Invitationslink';

  @override
  String get addGuildJoinSubmit => 'Bliv medlem af fællesskabet';

  @override
  String get addGuildInviteInvalid =>
      'Denne invite er ugyldig eller er udløbet.';

  @override
  String get addGuildCreateTitle => 'Opret et fællesskab';

  @override
  String get addGuildCreateDescription =>
      'Opret et fællesskab, hvor du og dine venner kan chatte.';

  @override
  String get addGuildCreateNameLabel => 'Navn på fællesskab';

  @override
  String get addGuildCreateSubmit => 'Opret fællesskab';

  @override
  String get addGuildCreateFailed => 'Kunne ikke oprette community. Prøv igen.';

  @override
  String get addGuildCreateClaimTitle => 'Fuldfør oprettelsen af din konto';

  @override
  String get addGuildCreateClaimDescription =>
      'Du skal fuldføre oprettelsen af din konto, før du kan oprette et fællesskab.';

  @override
  String get addGuildCreateVerifyTitle => 'Bekræft din e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Du skal bekræfte din e-mailadresse, før du kan oprette et fællesskab.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animerede ikoner understøttes ikke, når du opretter et nyt fællesskab. Brug et statisk billede.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Ved at oprette et fællesskab accepterer du at følge og overholde ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Retningslinjer for fællesskaber på $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Denne instans er et enkelt fællesskab, så yderligere fællesskaber kan ikke oprettes.';

  @override
  String get addGuildCreateChangeIcon => 'Skift ikon';

  @override
  String get addGuildCreateIconLabel => 'Fællesskabsikon';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10 MB. Anbefalet: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Indsæt en Discord-skabelon-URL for at importere dens struktur til et nyt fællesskab.';

  @override
  String get addGuildImportUrlLabel => 'Skabelon-URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Indtast en gyldig Discord-skabelon URL eller kode.';

  @override
  String get addGuildImportFetchFailed =>
      'Kunne ikke hente community-skabelonen. Skabelonen findes muligvis ikke, eller den eksterne tjeneste er utilgængelig.';

  @override
  String get addGuildImportInvalidResponse =>
      'Dette ligner ikke et gyldigt skabelonsvar.';

  @override
  String get addGuildImportTemplateLabel => 'Skabelon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekst, $voiceChannelCount tale, $categoryCount kategorier, $roleCount roller';
  }

  @override
  String get addGuildImportRemoveIcon => 'Fjern ikon';

  @override
  String get addGuildImportTemplateInvalid =>
      'Skabelondataet for fællesskabet er ugyldigt eller forkert formateret.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Fjern alle reaktioner';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Er du sikker på, at du vil fjerne alle reaktioner fra denne besked?';

  @override
  String get chatMessagePinConfirm => 'Fastgør';

  @override
  String get chatMessagePinConfirmDescription =>
      'Fastgør denne besked til kanalen, så alle kan se den.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Fjern fastgørelse af besked';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Send denne fastgjorte besked tilbage i tiden?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username pinnede $messageLink til denne kanal. Se $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'en besked';

  @override
  String get systemPinMessageAllPinsLink => 'alle pinned-beskeder';

  @override
  String get channelPinsEmptyTitle => 'Ingen fastgjorte beskeder';

  @override
  String get channelPinsEmptyDescription => 'Fastgjorte beskeder vises her.';

  @override
  String get channelDetailsFallbackTitle => 'Detaljer';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Gruppechat · $count medlemmer';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Luk din samtale med $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Forlad $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanalindstillinger';

  @override
  String get channelDetailsGroupSettingsTitle => 'Gruppeindstillinger';

  @override
  String get channelDetailsDmSettingsTitle => 'DM-indstillinger';

  @override
  String get channelDetailsInvitePeople => 'Inviter folk';

  @override
  String get channelDetailsCopyLink => 'Kopiér link';

  @override
  String get channelMenuCopyChannelLink => 'Kopiér kanallink';

  @override
  String get channelMenuCopyRedirectLink => 'Kopiér omdirigeringslink';

  @override
  String get channelDetailsAddFriendsToGroup => 'Tilføj venner til gruppen';

  @override
  String get channelDetailsGroupInvites => 'Gruppeinvitationer';

  @override
  String get channelDetailsEditChannel => 'Rediger kanal';

  @override
  String get channelDetailsDeleteChannel => 'Slet kanal';

  @override
  String get channelSettingsEditCategory => 'Rediger kategori';

  @override
  String get channelSettingsTabOverview => 'Oversigt';

  @override
  String get channelSettingsTabPermissions => 'Tilladelser';

  @override
  String get channelSettingsTabInvites => 'Invitationer';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Slet kanal';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Er du sikker på, at du vil slette $channelName? Dette kan ikke fortrydes.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Er du sikker på, at du vil slette $categoryName? Dette kan ikke fortrydes.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Slet kategori';

  @override
  String get channelSettingsChannelUpdated => 'Kanal opdateret';

  @override
  String get channelSettingsChannelName => 'Kanalnavn';

  @override
  String get channelSettingsCategoryName => 'Kategorinavn';

  @override
  String get channelSettingsMyCategory => 'Min kategori';

  @override
  String get categoryExpandCategory => 'Udvid kategori';

  @override
  String get categoryCollapseCategory => 'Skjul kategori';

  @override
  String get categoryExpandAllCategories => 'Udvid alle kategorier';

  @override
  String get categoryCollapseAllCategories => 'Skjul alle kategorier';

  @override
  String get categoryMuteCategory => 'Sæt kategori på lydløs';

  @override
  String get categoryUnmuteCategory => 'Slå lydløs fra for kategori';

  @override
  String get categoryCopyCategoryId => 'Kopiér kategori-id';

  @override
  String get categoryIdCopied => 'Kategori-ID kopieret';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Generelt';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://eksempel.dk';

  @override
  String get channelSettingsTopic => 'Emne';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Tilføj et emne til denne kanal';

  @override
  String get channelSettingsInsertEmoji => 'Indsæt emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanalemnet er for langt.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Forkort emnet, og prøv igen.';

  @override
  String get channelSettingsSlowmode => 'Langsom tilstand';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Ventetid mellem beskeder. \"$bypassSlowmodePermissionLabel\" kan tilsidesætte dette.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Fra';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekunder';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minutter';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours timer';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minut';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour time';
  }

  @override
  String get channelSettingsVoiceQuality => 'Talekvalitet';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Højere bitrate = bedre kvalitet og højere båndbreddeforbrug.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Maksimalt antal deltagere';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maksimalt antal medlemmer, der kan deltage ad gangen. 0 betyder ubegrænset.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deltagere',
      one: '1 deltager',
      zero: '∞ Ingen grænse',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Forbindelsesgrænse';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maksimalt antal aktive forbindelser, et medlem kan have i denne kanal.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forbindelser',
      one: '1 forbindelse',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Taleregion';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Vælg en stemmeregion for denne kanal. Automatisk bruger den nærmeste region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatisk';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Kunne ikke indlæse taleregioner';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Prøv igen om et øjeblik.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Overskriv indstillingen for $scopeLevel-niveau for denne kanal. Modent indhold vises bag en port, før man kommer ind.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Arv';

  @override
  String get channelSettingsMatureContentOn => 'Til';

  @override
  String get channelSettingsMatureContentOff => 'Fra';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Marker denne kanal som indhold for voksne.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Lad denne kanal være åben for voksent indhold.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Arvet fra $inheritedSourceLabel: til';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Arvet fra $inheritedSourceLabel: slået fra';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategori';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Fællesskab';

  @override
  String get channelSettingsContentWarningToggle =>
      'Vis en indholdsadvarsel i denne kanal';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Viser en anmodning om samtykke, før du går ind i denne kanal.';

  @override
  String get channelSettingsContentWarningText => 'Tilpasset advarselstekst';

  @override
  String get channelSettingsContentWarningDefault =>
      'Dette indeholder følsomt indhold.';

  @override
  String get channelSettingsUnknownRole => 'Ukendt rolle';

  @override
  String get channelSettingsUnknownUser => 'Ukendt bruger';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Tilpassede adgangstilladelser';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Rediger adgang for $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Tilbage til tilpassede tilladelser';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Konfigurer grundlæggende adgang for denne kanal';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Konfigurer tilpassede tilladelser for denne rolle';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Konfigurer tilpassede tilladelser for dette medlem';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Søg tilladelser…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanaladgang opdateret';

  @override
  String get channelSettingsPermissionsTitle => 'Adgangskontrol';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Denne kanal er synkroniseret med den overordnede kategori ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Denne kanal er ikke synkroniseret med den overordnede kategori ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synkroniser med kategori';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal synkroniseret med overordnet kategori';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Tilføj tilpassede tilladelser';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Søg efter roller eller medlemmer …';

  @override
  String get channelSettingsDeleteInvite => 'Slet invitation';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Slet denne invitation? Kan ikke fortrydes.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopiér invitationskode';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopiér invitationslink';

  @override
  String get channelSettingsWebhookCreated => 'Webhook oprettet';

  @override
  String get channelSettingsWebhookCreateFailed => 'Kunne ikke oprette webhook';

  @override
  String get channelSettingsCreateWebhook => 'Opret webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Administrer invitationslinks for denne kanal.';

  @override
  String get channelSettingsInvitesCreate => 'Opret invitation';

  @override
  String get channelSettingsInvitesEmpty => 'Ingen invitationslinks';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Denne kanal har ingen invitationslinks endnu. Opret et for at invitere folk til kanalen.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Der opstod en fejl under indlæsning af invitationslinkene til denne kanal. Prøv igen.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Administrer indgående webhooks, der kan sende beskeder til denne kanal.';

  @override
  String get channelSettingsWebhooksEmpty => 'Ingen webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Der er ingen webhooks konfigureret for denne kanal. Opret en webhook for at give eksterne applikationer mulighed for at sende beskeder.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Denne kanal understøtter ikke webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Du skal bruge \"$permission\"-tilladelsen for at se og redigere webhooks for denne kanal.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Kunne ikke indlæse webhooks';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Der opstod en fejl under indlæsning af webhooks for denne kanal. Prøv igen.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Oprettet af $creator den $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Upload billede';

  @override
  String get channelSettingsWebhooksRemove => 'Fjern';

  @override
  String get channelSettingsWebhooksName => 'Navn';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhook-navn';

  @override
  String get channelSettingsWebhooksChannel => 'Kanal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopiér webhook-URL';

  @override
  String get channelSettingsWebhooksDelete => 'Slet webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Kunne ikke slette denne webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Slet denne webhook? Kan ikke fortrydes.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Prøv igen om et øjeblik.';

  @override
  String get channelMenuOpenChat => 'Åbn chat';

  @override
  String get channelMenuDuplicateChannel => 'Duplikér kanal';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Den nye kanal får de samme tilladelser som $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Den nye talekanal får de samme tilladelser, brugergrænse og bitrate som $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Flyt til kategori';

  @override
  String get channelMenuNoCategory => 'Ingen kategori';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorien er fuld';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Denne kategori indeholder allerede det maksimale antal på $maxChannelsPerCategory kanaler.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Nulstil accept af indhold for voksne';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Slet dine beskeder i denne kanal?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Dette vil slette alle de beskeder, du nogensinde har sendt i denne kanal, permanent. Dette kan ikke fortrydes.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Slet mine beskeder';

  @override
  String get channelMenuDeletedYourMessages => 'Dine beskeder er slettet';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Kunne ikke slette dine beskeder';

  @override
  String get channelDetailsSystemMessage => 'Systembesked';

  @override
  String get channelDetailsTextChannel => 'Tekstkanal';

  @override
  String get channelDetailsVoiceChannel => 'Talekanal';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Link kanal';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation => 'Samtale slået fra';

  @override
  String get channelDetailsUnmutedConversation => 'Samtale slået fra lydløs';

  @override
  String get channelDetailsMutedChannel => 'Kanal slået fra';

  @override
  String get channelDetailsUnmutedChannel => 'Kanalen er slået fra lydløs';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Notifikationsindstillinger opdateret';

  @override
  String get channelDetailsTabMembers => 'Medlemmer';

  @override
  String get channelDetailsTabPins => 'Fastgjorte beskeder';

  @override
  String get channelDetailsActionMute => 'Slå lyd fra';

  @override
  String get channelDetailsActionUnmute => 'Slå lyd til';

  @override
  String get channelDetailsActionSearch => 'Søg';

  @override
  String get channelDetailsActionMore => 'Mere';

  @override
  String get channelDetailsMembersEmptyTitle => 'Ingen medlemmer at vise';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Medlemmer vil dukke op her, når community-dataene er indlæst.';

  @override
  String get memberListPermissionDeniedTitle => 'Du kan ikke se medlemmerne';

  @override
  String get memberListPermissionDeniedBody =>
      'Du kan ikke se medlemmerne af denne kanal i dette fællesskab';

  @override
  String get memberListUnavailableTitle => 'Medlemsliste er ikke tilgængelig';

  @override
  String get memberListUnavailableBody =>
      'Medlemslister er midlertidigt utilgængelige i dette fællesskab';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'Filer kunne ikke indlæses';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Medlemmer med tilladelsen \"Fastgør beskeder\" kan fastgøre beskeder, så alle kan se dem.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Du kan fastgøre beskeder i denne samtale, så alle kan se dem.';

  @override
  String get channelDetailsPinsEndReached => 'Du har nået slutningen';

  @override
  String get channelHeaderPinnedMessages => 'Fastgjorte beskeder';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Fastgjorte beskeder, ulæste';

  @override
  String get channelHeaderMemberList => 'Medlemsliste';

  @override
  String get channelHeaderInbox => 'Indbakke';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Notifikationsindstillinger, slået fra';

  @override
  String get channelHeaderOpenDetails => 'Åbn kanaldetaljer';

  @override
  String get channelDetailsSearchTitle => 'Søg';

  @override
  String get channelDetailsSearchHint => 'Søg i beskeder';

  @override
  String get channelDetailsSearchFilterFrom => 'Fra';

  @override
  String get channelDetailsSearchFilterHas => 'Har';

  @override
  String get channelDetailsSearchFilterIn => 'I';

  @override
  String get channelDetailsSearchFilterMentions => 'Omtaler';

  @override
  String get channelDetailsSearchFilterMore => 'Mere';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktiv';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanaler';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count brugere';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Bruger';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtrer efter kanal';

  @override
  String get channelDetailsSearchChannelsHint => 'Søg kanaler';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Ingen kanaler fundet';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Fastgjort';

  @override
  String get channelDetailsSearchPinnedTrue => 'Kun fastgjorte';

  @override
  String get channelDetailsSearchPinnedFalse => 'Ekskluder fastgjorte';

  @override
  String get channelDetailsSearchClearFilter => 'Ryd';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Forfattertype';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Dato';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Datotilstand';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Vælg en dato';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Link-værtsnavn';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Filnavn indeholder';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Filer-udvidelse';

  @override
  String get channelDetailsSearchContentPoll => 'Afstemning';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Beskeder med en afstemning';

  @override
  String get channelDetailsSearchContentForward => 'Videresend';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Videresendte beskeder';

  @override
  String get channelDetailsSearchFilterSort => 'Sortér';

  @override
  String get channelHeaderSearchFiltersTitle => 'Søgefiltre';

  @override
  String get channelHeaderSearchRecentTitle => 'Seneste søgninger';

  @override
  String get channelHeaderSearchUsersTitle => 'Brugere';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanaler';

  @override
  String get channelHeaderSearchValuesTitle => 'Værdier';

  @override
  String get channelHeaderSearchDatesTitle => 'Datoer';

  @override
  String get channelHeaderSearchDefaultBadge => 'Standard';

  @override
  String get channelHeaderSearchClearHistory => 'Ryd';

  @override
  String get channelSearchRemoveRecent => 'Fjern fra seneste søgninger';

  @override
  String get channelSearchFiltersButton => 'Filtre';

  @override
  String get channelSearchFilterMenuTitle => 'Filtrer resultater';

  @override
  String get channelSearchFilterFromLabel => 'Fra en bestemt person';

  @override
  String get channelSearchFilterMentionsLabel => 'Nævner en bestemt person';

  @override
  String get channelSearchFilterHasLabel =>
      'Har et link, en fil eller en indlejring';

  @override
  String get channelSearchFilterInLabel => 'I en bestemt kanal';

  @override
  String get channelSearchFilterDuringLabel => 'Sendt på en dato';

  @override
  String get channelSearchFilterBeforeLabel => 'Sendt før en dato';

  @override
  String get channelSearchFilterAfterLabel => 'Sendt efter en dato';

  @override
  String get channelSearchFilterPinnedLabel => 'Fastgjort eller ikke fastgjort';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Efter forfattertype';

  @override
  String get channelSearchDateToday => 'I dag';

  @override
  String get channelSearchDateYesterday => 'I går';

  @override
  String get channelSearchTabMessages => 'Beskeder';

  @override
  String get channelSearchTabImages => 'Billeder';

  @override
  String get channelSearchTabPins => 'Fastgjorte beskeder';

  @override
  String get channelSearchTabLinks => 'Links';

  @override
  String get channelSearchTabFiles => 'Filer';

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
  String get channelHeaderSearchFilterDescFrom => 'en bruger';

  @override
  String get channelHeaderSearchFilterDescMentions => 'en bruger';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, embed, billede, video, lyd, fil, sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'en dato eller et datointerval';

  @override
  String get channelHeaderSearchFilterDescOn => 'en dato eller et datointerval';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'en dato eller et datointerval';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'en dato eller et datointerval';

  @override
  String get channelHeaderSearchFilterDescIn => 'en kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'sandt eller falsk';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'bruger, bot eller webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'et værtsnavn, f.eks. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'del af navnet på en vedhæftet fil';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'en filendelse, f.eks. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'tidsstempel eller relevans';

  @override
  String get channelHeaderSearchFilterDescOrder => 'stigende eller faldende';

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
      other: '$countString resultater',
      one: '1 resultat',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtrer efter bruger';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtrer efter indhold';

  @override
  String get channelDetailsSearchSortBy => 'Sortér resultater efter';

  @override
  String get channelDetailsSearchIn => 'Søg i';

  @override
  String get channelDetailsSearchEmptyTitle => 'Søg i denne samtale';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Indtast tekst, en forfatter eller et indholdsfilter for at finde beskeder.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Beskeder indekseres';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Prøv igen om lidt, når søgningen er færdig med at indeksere dette omfang.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Ingen resultater';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Prøv andre søgetermer eller filtre.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Dig';

  @override
  String get channelDetailsSearchUsersHint => 'Søg brugere';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Skriv for at søge efter medlemmer';

  @override
  String get channelDetailsSearchUsersEmpty => 'Ingen brugere fundet';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Ingen brugere tilgængelige';

  @override
  String get channelDetailsDone => 'Færdig';

  @override
  String get channelDetailsHasFilterPrompt => 'Vis beskeder, der indeholder:';

  @override
  String get channelDetailsRetry => 'Prøv igen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Fastgjort besked';

  @override
  String get channelDetailsSearchResultTitle => 'Søgeresultat';

  @override
  String get channelDetailsJumpToMessage => 'Gå til besked';

  @override
  String get channelDetailsUnpinMessage => 'Fjern fastgørelse af besked';

  @override
  String get channelDetailsCopyMessageLink => 'Kopiér link til besked';

  @override
  String get channelDetailsCopyMessageId => 'Kopiér besked-ID';

  @override
  String get channelDetailsMessageUnpinned => 'Beskedens fastgørelse fjernet';

  @override
  String get channelDetailsSearchScopeCurrentCommunity =>
      'Nuværende fællesskab';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Aktuel DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Alle fællesskaber';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Kun alle direkte beskeder';

  @override
  String get channelDetailsSearchScopeAllDms => 'Alle direkte beskeder';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Kun åbne direkte beskeder';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Åbne DM\'er';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Alle DM\'er + fællesskaber';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Åbne DM\'er + fællesskaber';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Søg kun i det aktuelle fællesskab';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Søg kun i denne direkte besked';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'På tværs af alle fællesskaber, du er medlem af';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Kun i alle DM’er, du nogensinde har været med i';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'I alle DM’er, du nogensinde har været med i';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'På tværs af alle dine åbne DM\'er';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'På tværs af alle dine åbne DMs';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'På tværs af alle direkte beskeder, du nogensinde har været i + alle fællesskaber, du aktuelt er i';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'På tværs af alle åbne DMs + alle fællesskaber, du er medlem af';

  @override
  String get channelDetailsSearchSortNewest => 'Nyeste først';

  @override
  String get channelDetailsSearchSortOldest => 'Ældste først';

  @override
  String get channelDetailsSearchSortRelevance => 'Mest relevant';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Vis nyeste beskeder først';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Vis ældste beskeder først';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Vis de mest relevante beskeder først';

  @override
  String get channelDetailsSearchContentImage => 'Billedupload';

  @override
  String get channelDetailsSearchContentVideo => 'Videoupload';

  @override
  String get channelDetailsSearchContentAudio => 'Upload af lydfil';

  @override
  String get channelDetailsSearchContentFile => 'Filupload';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Linkforhåndsvisning eller indlejring';

  @override
  String get channelDetailsSearchContentSticker => 'Klistermærke';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Kun uploadede billedfiler';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Kun uploadede videofiler';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Kun uploadede lydfiler';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Enhver uploadet vedhæftet fil';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL skrevet i beskedteksten';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Hentede forhåndsvisninger og indlejringer med formatering, ikke uploadede filer';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Klistermærke vedhæftet beskeden';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typer';
  }

  @override
  String get personalNotesTitle => 'Personlige noter';

  @override
  String get personalNotesSubtitle =>
      'Dit private sted til tanker og påmindelser';

  @override
  String groupDmWelcome(String displayName) {
    return 'Velkommen til $displayName. Tilføj venner for at få gang i gruppen.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Rediger gruppe';

  @override
  String get groupDmWelcomeAddFriends => 'Tilføj venner til gruppen';

  @override
  String get dmGroupInvites => 'Invitationer';

  @override
  String get groupDmEditTitle => 'Rediger gruppe';

  @override
  String get groupDmGroupName => 'Gruppenavn';

  @override
  String get groupDmMyGroup => 'Min gruppe';

  @override
  String get groupDmGroupNameMaxLength =>
      'Gruppenavnet må ikke overstige 100 tegn';

  @override
  String get groupDmGroupIcon => 'Gruppeikon';

  @override
  String get groupDmUploadIcon => 'Upload ikon';

  @override
  String get groupDmChangeIcon => 'Skift ikon';

  @override
  String get groupDmRemoveIcon => 'Fjern ikon';

  @override
  String get groupDmUpdated => 'Gruppe opdateret';

  @override
  String get groupDmUpdateFailed => 'Kunne ikke opdatere gruppen. Prøv igen.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animerede ikoner understøttes ikke. Brug et statisk billede.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animerede ikoner understøttes ikke';

  @override
  String get groupDmIconFileTooLargeTitle => 'Ikonfilen er for stor';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Filen er for stor. Vælg en fil, der er mindre end $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Ikke-understøttet ikonformat';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Ikke-understøttet filtype.';

  @override
  String get groupDmInvalidImage => 'Ugyldigt billede';

  @override
  String get groupDmInvalidImageBody => 'Billedet er ugyldigt. Prøv et andet.';

  @override
  String get groupDmAddFriends => 'Tilføj';

  @override
  String get groupDmOrSendInvite => 'eller send en invitation til en ven:';

  @override
  String get groupDmGenerateInviteLink => 'Generér invitationslink';

  @override
  String get groupDmCreateInvite => 'Opret';

  @override
  String get groupDmInviteExpires24Hours =>
      'Din invitation udløber om 24 timer';

  @override
  String get groupDmAddFriendFailed =>
      'Kunne ikke tilføje denne ven til gruppen. Prøv venligst igen.';

  @override
  String get groupDmGroupFull =>
      'Denne gruppe er fuld. Fjern en person, før du tilføjer flere.';

  @override
  String get groupDmRateLimited =>
      'Du er for hurtig. Vent et øjeblik, og prøv igen.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Kunne ikke oprette et invitationslink. Prøv venligst igen.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Kunne ikke oprette et invitationlink. Prøv igen.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Du har ikke tilladelse til at oprette en invitation i denne kanal.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Dette community har nået sin grænse for invitationer.';

  @override
  String get groupDmCopyInviteFailed => 'Kunne ikke kopiere invitationslink';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Kun gruppeejeren kan administrere invitationer.';

  @override
  String get groupDmNoInvitesCreated => 'Ingen invitationer oprettet';

  @override
  String get groupDmLoadingInvites => 'Indlæser invitationer ...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Kunne ikke indlæse invitationer. Prøv igen.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Træk denne invitation tilbage? Kan ikke fortrydes.';

  @override
  String get groupDmInviteRevoked => 'Invitation tilbagekaldt';

  @override
  String get groupDmRemoveFromGroup => 'Fjern fra gruppe';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Fjern $userName fra gruppen?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Fjern';

  @override
  String get groupDmRemovedFromGroup => 'Fjernet fra gruppe';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName er stadig i gruppen. Prøv igen om lidt.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Oprettet af $name. Udløber om $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Dette er starten på $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Send en besked til dig selv';

  @override
  String channelComposerHint(String channelName) {
    return 'Skriv til #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Skriv til @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Skriv til $groupName';
  }

  @override
  String get groupDmComposerHint => 'Beskedgruppe';

  @override
  String get composerHint => 'Besked';

  @override
  String get composerOpenExpressionPicker => 'Åbn udtryksvælger';

  @override
  String get composerShowKeyboard => 'Vis tastatur';

  @override
  String get composerCloseAttachmentPanel => 'Luk vedhæftningsvælger';

  @override
  String get composerSendMessage => 'Send besked';

  @override
  String get chatAttachmentPanelPhotos => 'Fotos';

  @override
  String get chatAttachmentPanelFiles => 'Filer';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Adgang til fotobibliotek nødvendig';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Tillad adgang til fotobiblioteket for at gennemse og vedhæfte seneste billeder og videoer.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Åbn indstillinger';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Kun de billeder og videoer, du har valgt at dele, vises her.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Administrer';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', sender';

  @override
  String get messageAccessibilityFailedSuffix => ', kunne ikke sendes';

  @override
  String get messageAccessibilityAttachmentSummary => 'en vedhæftning';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count vedhæftninger';
  }

  @override
  String get messageAccessibilityImageSummary => 'et billede';

  @override
  String get messageAccessibilityVideoSummary => 'en video';

  @override
  String get messageAccessibilityAudioSummary => 'en lydfil';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'klistermærke $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'fil $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'en vedhæftet spoiler';

  @override
  String get messageAccessibilityEmbedSummary => 'en indlejring';

  @override
  String get messageAccessibilityEmptySummary => 'en besked';

  @override
  String get personalNotesPrivateSpace => 'Dit private rum';

  @override
  String get purgePersonalNotes => 'Ryd personlige noter';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Dette vil permanent slette alle beskeder og vedhæftede filer i dine personlige noter. Dette kan ikke fortrydes.';

  @override
  String get purgePersonalNotesConfirmButton => 'Ryd';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Rydde $count beskeder fra personlige noter';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Personlige noter var allerede tomme';

  @override
  String get purgePersonalNotesFailed => 'Kunne ikke rydde personlige noter';

  @override
  String get userSettingsGroupYourAccount => 'Din konto';

  @override
  String get userSettingsGroupBilling => 'Fakturering';

  @override
  String get userSettingsGroupApplication => 'App';

  @override
  String get userSettingsGroupDeveloper => 'Udvikler';

  @override
  String get userSettingsGroupStaffOnly => 'Kun for personale';

  @override
  String get userSettingsSearchPlaceholder => 'Søg i indstillinger...';

  @override
  String get userSettingsSearchClear => 'Ryd søgning';

  @override
  String get userSettingsSearchNoResults => 'Ingen indstillinger fundet';

  @override
  String get userSettingsCopyLinkToSection => 'Kopiér link til sektionen';

  @override
  String get userSettingsCopyLinkToPage => 'Kopiér link til siden';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName-side';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sikkerhed og login';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Gaver';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Fuldfør oprettelsen af din konto';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Gør krav på din konto for at indløse eller administrere Plutonium-gavekoder.';

  @override
  String get giftSettingsRedeemTitle => 'Indløs en gave';

  @override
  String get giftSettingsRedeemDescription =>
      'Indtast en gavekode for at indløse Plutonium til din konto.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Indtast gavekode…';

  @override
  String get giftSettingsRedeemButton => 'Indløs';

  @override
  String get giftSettingsRedeemSuccess => 'Gave indløst. Nyd din Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Købte gaver';

  @override
  String get giftSettingsPurchasedDescription =>
      'Administrer dine købte Plutonium-gavekoder. Del gave-URL\'en med en speciel person, eller indløs den selv!';

  @override
  String get giftSettingsEmptyTitle => 'Ingen gaver endnu';

  @override
  String get giftSettingsEmptyDescription =>
      'Køb en Plutonium-gave fra Plutonium-fanen for at dele med venner.';

  @override
  String get giftSettingsGoToPlutonium => 'Gå til Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'Kunne ikke indlæse gaveoversigt';

  @override
  String get giftSettingsLoadFailedDescription => 'Prøv igen senere.';

  @override
  String get giftSettingsTryAgain => 'Prøv igen';

  @override
  String get giftSettingsGiftUrl => 'Gave-URL';

  @override
  String get giftSettingsCopy => 'Kopiér';

  @override
  String get giftSettingsCopied => 'Kopieret';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Købt $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Indløst $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Indløst af $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Denne gave er blevet indløst';

  @override
  String get giftSettingsRedeemForYourself => 'Indløs til dig selv';

  @override
  String get giftSettingsShareWithFriend => 'Del med en ven';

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
  String get premiumMonthly => 'Månedligt';

  @override
  String get premiumYearly => 'Årligt';

  @override
  String get premiumBuyGift => 'Køb gave';

  @override
  String get premiumScrollPrompt =>
      'Rul ned for at se alle fordelene ved Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratis vs Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftBannerOne =>
      'Du har en ny gavekode, der venter på dig!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Du har $count nye gavekoder, der venter på dig!';
  }

  @override
  String get premiumViewGifts => 'Se gaver';

  @override
  String get premiumReadyToUpgrade => 'Klar til at opgradere?';

  @override
  String get premiumReadyToBuyGift => 'Klar til at købe en gave?';

  @override
  String get premiumManageSubscription => 'Administrer abonnement';

  @override
  String get premiumRedeemGiftCode => 'Indløs gavekode';

  @override
  String get premiumGiftBadge => 'Gave';

  @override
  String get premiumCancelSubscriptionTitle => 'Opsig abonnement?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Du beholder dine fordele indtil din næste fornyelsesdato og har derefter en overgangsperiode på 3 dage til at tegne abonnement igen og bevare din abonnementshistorik.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Opsig abonnement';

  @override
  String get premiumPurchaseHistoryTitle => 'Købshistorik';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Dine seneste fakturaer. For at ændre betalingsmetoden for dit abonnement, skal du tilføje eller vælge en i faktureringsportalen og gøre den til standard.';

  @override
  String get premiumManagePaymentMethods => 'Administrer betalingsmetoder';

  @override
  String get premiumSelfServeRefundButton => 'Tilbagebetal seneste køb';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ved at købe accepterer du <terms>Servicevilkårene</terms> og <privacy>Fortrolighedspolitikken</privacy>.',
      'terms': 'Ved at købe accepterer du <terms>Servicevilkårene</terms>.',
      'other':
          'Ved at købe accepterer du <privacy>Fortrolighedspolitikken</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ved at købe accepterede du <terms>Servicevilkårene</terms> og <privacy>Fortrolighedspolitikken</privacy>.',
      'terms': 'Ved at købe accepterede du <terms>Servicevilkårene</terms>.',
      'other':
          'Ved at købe accepterede du <privacy>Fortrolighedspolitikken</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Servicevilkår</terms> og <privacy>Fortrolighedspolitik</privacy>',
      'terms': '<terms>Servicevilkår</terms>',
      'other': '<privacy>Fortrolighedspolitik</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktiv indtil $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Opsigelse planlagt';

  @override
  String premiumCancelsOn(String date) {
    return 'Opsiges den $date. Fordele forbliver aktive indtil da.';
  }

  @override
  String get premiumReactivateSubscription => 'Genaktiver';

  @override
  String premiumGiftedUntil(String date) {
    return 'Givet indtil $date. Fornyes ikke automatisk.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Din gaveperiode er udløbet. Abonner for at beholde Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Du bliver opkrævet nu. Din resterende gavetid lægges til efter din betalte periode, så intet går tabt.';

  @override
  String get premiumComparisonFeatureColumn => 'Funktion';

  @override
  String get premiumDisclaimerRefund =>
      'Selvbetjent refusion er tilgængelig inden for 3 dage efter betaling, én gang hver 30. dag. Refusion af et abonnement annullerer det. Købere fra EU/EØS giver afkald på den 14-dages fortrydelsesret ved betaling for at få adgang til indholdet med det samme. Brug refusionsknappen i appen i stedet for at gøre indsigelse mod betalingen. Betalingsindsigelser kan medføre permanente begrænsninger på din konto. Stripe håndterer betalingen sikkert. Vi ser aldrig dit fulde kortnummer.';

  @override
  String get premiumTermsOfService => 'Servicevilkår';

  @override
  String get premiumPrivacyPolicy => 'Fortrolighedspolitik';

  @override
  String get premiumCheckoutStartFailedTitle => 'Kunne ikke starte betaling';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Der opstod en fejl under start af betaling. Prøv venligst igen om et øjeblik.';

  @override
  String get premiumPlanUnavailable =>
      'Dette abonnement er ikke tilgængeligt. Kontakt support.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Dette abonnement er ikke tilgængeligt. Kontakt administratorerne af denne instans.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Priserne i denne version af appen er lidt højere, fordi $percent af hver betaling går til omkostningerne ved at distribuere den.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Gennemfør betaling';

  @override
  String get premiumCompletePaymentBody =>
      'Du navigerer nu til Stripe for at gennemføre betalingen. Vend tilbage til Fluxer, når du er færdig.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Vælg betalingsmetode';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Betal med Pix automático for at godkende tilbagevendende betalinger direkte fra din brasilianske bank. Eller vælg brug kort for at indtaste et kreditkort på Stripes næste skærm.';

  @override
  String get premiumUsePix => 'Brug Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Betal med UPI for at opsætte en RBI-kompatibel e-mandat fra din indiske bank. Eller vælg brug kort for at indtaste et kreditkort på Stripes næste skærm.';

  @override
  String get premiumUseUpi => 'Brug UPI';

  @override
  String get premiumUseCard => 'Brug kort';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Kunne ikke åbne faktureringsportalen';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Der opstod en fejl under åbning af faktureringsportalen. Prøv venligst igen om et øjeblik.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Du er allerede Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary inkluderer allerede permanent adgang, så et tilbagevendende abonnement er ikke nødvendigt. Du kan stadig købe gaver til andre.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonnementet findes allerede';

  @override
  String get premiumExistingSubscriptionBody =>
      'Vi fandt et eksisterende Fluxer Plutonium-abonnement til denne konto. Administrer det i den sikre faktureringsportal for at opdatere betalingsoplysninger eller kontrollere fornyelsesstatus. Hvis du lige har betalt, skal du vente et minut og genåbne denne side.';

  @override
  String get premiumPurchasesDisabledTitle => 'Køb er ikke tilgængelige';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Køb er deaktiveret for denne konto. Kontakt $supportEmail, hvis dette ser forkert ud.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Køb er deaktiveret for denne konto. Kontakt administratorerne af denne instans, hvis dette ser forkert ud.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Gør krav på din konto for at købe Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Du skal bekræfte din e-mail, før du kan købe Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Fællesskaber';

  @override
  String get premiumPerkMessageCharacterLimit => 'Tegnbegrænsning for beskeder';

  @override
  String get premiumPerkFileUploadSize => 'Størrelse på filupload';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Brug animerede emojis';

  @override
  String get premiumPerkVideoQuality => 'Videokvalitet';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animerede avatarer og profilbannere';

  @override
  String get premiumPerkEarlyAccess => 'Tidlig adgang til nye funktioner';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Op til 4K/60 fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly eller $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'eller';

  @override
  String get storePlutoniumManageHeading => 'Dit abonnement';

  @override
  String get storePlutoniumCompareProfile =>
      'En separat profil for hvert fællesskab';

  @override
  String get storePlutoniumCompareBadge => 'Abonnent-badge på din profil';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Videoopkaldsbaggrunde, du kan gemme';

  @override
  String get storePlutoniumCompareCommunities =>
      'Fællesskaber, du kan deltage i';

  @override
  String get storePlutoniumCompareCharacters => 'Tegn i en enkelt besked';

  @override
  String get storePlutoniumCompareUpload => 'Største fil, du kan uploade';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Brug animerede emojis i beskeder';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Brug brugerdefinerede emojis og klistermærker i ethvert fællesskab';

  @override
  String get storePlutoniumCompareAvatar => 'Animeret avatar og profilbanner';

  @override
  String get storePlutoniumCompareThemes => 'Brugerdefinerede temaer til appen';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Læs mere om Visionary.';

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
      'Brugerdefinerede emojis og klistermærker i enhver chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animeret profil, badge og brugerdefineret 4-cifret nummer';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'En separat profil for hvert fællesskab';

  @override
  String get storePlutoniumHighlightsMore => 'Og mere';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Fornyes automatisk via Google Play, indtil du opsiger det.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Fornyes automatisk via App Store, indtil du opsiger det.';

  @override
  String get storePlutoniumAppleEula => 'Apples standardvilkår for brug (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Gendan køb';

  @override
  String get storePlutoniumRestoreDone =>
      'Dit Plutonium-abonnement blev gendannet.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Der er intet Plutonium-abonnement at gendanne for denne Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Kunne ikke gendanne køb. Prøv igen om et øjeblik.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Du har allerede et Fluxer Plutonium-abonnement.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account på denne enhed betaler allerede for Plutonium på en anden Fluxer-konto.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium blev ikke tilføjet';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store har bekræftet dit køb, men Plutonium kunne ikke tilføjes til denne konto. Tryk på \"Gendan køb\" for at prøve igen, eller kontakt support, hvis det stadig ikke virker.';

  @override
  String get storePlutoniumWaiting =>
      'Køb modtaget. Plutonium vises her, når det er aktiveret.';

  @override
  String get storePlutoniumApprovalPending =>
      'Dit køb venter på godkendelse. Plutonium bliver tilføjet til din konto, når det er godkendt.';

  @override
  String get storePlutoniumLoadFailed =>
      'Kunne ikke indlæse Plutonium-abonnementer. Tjek din forbindelse, og prøv igen.';

  @override
  String get storePlutoniumRetry => 'Prøv igen';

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
      'Visionary inkluderer allerede permanent adgang, så et tilbagevendende abonnement er ikke nødvendigt.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Privatlivsoverblik';

  @override
  String get userSettingsNavAuthorizedApps => 'Autoriserede apps';

  @override
  String get userSettingsNavBlockedUsers => 'Blokerede brugere';

  @override
  String get userSettingsNavLinkedDevices => 'Tilsluttede enheder';

  @override
  String get userSettingsNavConnections => 'Forbindelser';

  @override
  String get userSettingsNavLookAndFeel => 'Udseende';

  @override
  String get userSettingsNavAccessibility => 'Tilgængelighed';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Lyd og video';

  @override
  String get userSettingsNavShortcuts => 'Genveje';

  @override
  String get audioAndVideoAudioSectionTitle => 'Lyd';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Konfigurer din mikrofon, højttalere og stemmebehandling.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Indstil kvaliteten for dit kamera og skærmdeling.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Adfærd under opkald';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Styr bekræftelsesprompter under tale- og videoopkald.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Inputenhed';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Outputenhed';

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
  String get audioAndVideoDefaultDeviceLabel => 'Standard';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Brug højttaler';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Når den er slået fra, afspilles lyd via ørestykket eller tilsluttede hovedtelefoner.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Indgangslydstyrke';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Lydstyrke for output';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Talebehandling';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Fokuseret tale';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Anbefales. Renser mikrofonlyden, så talen bliver tydelig.';

  @override
  String get audioAndVideoDirectInputLabel => 'Direkte input';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sender din lyd uændret. Bedst, hvis du bruger ekstern lydsoftware.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Brugerdefineret';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Juster selv hver indstilling: støjundertrykkelse, ekkoannullering og forstærkning.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Støjreduktion';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Ingen';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Ekkoannullering';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatisk forstærkningskontrol';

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
  String get audioAndVideoMicTestSectionTitle => 'Mikrofontest';

  @override
  String get audioAndVideoMicTestStartLabel => 'Start mikrofontest';

  @override
  String get audioAndVideoMicTestStopLabel => 'Stop mikrofontest';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Spejl kamera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kamerakvalitet';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kvalitet af skærmdeling';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Billedhastighed';

  @override
  String get audioAndVideoFrameRate15Label => '15 billeder/sek';

  @override
  String get audioAndVideoFrameRate30Label => '30 billeder/sek';

  @override
  String get audioAndVideoFrameRate60Label => '60 billeder/sek';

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
      'Spørg ikke, når jeg skjuler mit kamera';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Spørg ikke, når jeg skjuler min skærmdeling';

  @override
  String get userSettingsNavNotifications => 'Notifikationer';

  @override
  String get notificationsGeneralSectionTitle => 'Generelt';

  @override
  String get notificationsEnableNotificationsLabel => 'Slå notifikationer til';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Få notifikationer, når du modtager beskeder. Du skal muligvis tillade notifikationer for $productName i enhedsindstillingerne. Åbn notifikationsindstillingerne fra et fællesskabs menu for at tilpasse dem for enkelte kanaler eller fællesskaber.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Slå notifikationer til på computeren';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Bruger operativsystemets notifikationscenter. Højreklik på et fællesskabsikon, og åbn notifikationsindstillingerne for at ændre dem for enkelte kanaler eller fællesskaber.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Inaktivitetstimeout for push-notifikationer';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName forhindrer, at der sendes push-notifikationer til dine mobilenheder, når du er ved din computer. Vælg hvor længe du skal være inaktiv på din computer, før du modtager push-notifikationer.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minut';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minutter';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Indstillinger for omtale';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Indstillinger for omtale i svar';

  @override
  String get notificationsMentionNoPreferenceName => 'Ingen præference';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Foretræk @omtale';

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
      'Foretræk ingen @omtaler';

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
  String get notificationsTtsSectionTitle => 'Tekst-til-tale-notifikationer';

  @override
  String get notificationsTtsEnableCommandLabel => 'Slå oplæsning med /tts til';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Lad /tts læse din besked højt. Hvis du deaktiverer indstillingen, forbliver disse kommandoer som almindelig tekst.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Juster afspilningshastighed i ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Tilgængelighed';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatisk oplæsning af beskeder';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Konverterer indgående indhold til tale, uanset om det kom fra /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Alle kanaler';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Få alle indgående beskeder læst op, uanset hvilken kanal der er åben.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Kun aktiv kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Oplæser kun den kanal, du ser. Oplæsningen følger dig mellem kanaler.';

  @override
  String get notificationsTtsModeNeverName => 'Aldrig automatisk';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Forbliv lydløs, medmindre nogen manuelt kører /tts.';

  @override
  String get notificationsTtsModeAriaLabel => 'Læs alle beskeder højt';

  @override
  String get notificationsSoundsSectionTitle => 'Lyde';

  @override
  String get notificationsMasterVolumeLabel => 'Overordnet lydstyrke';

  @override
  String get notificationsMasterVolumeDescription =>
      'Indstiller niveauet for alle lydeffekter. Individuelle lydindstillinger tilsidesætter dette.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Nulstil til standardlydstyrke';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Slå alle notifikationslyde fra';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Dine eksisterende notifikationslydindstillinger bevares.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'Vis flere lydeffekter';

  @override
  String get notificationsShowFewerSoundEffects => 'Vis færre lydeffekter';

  @override
  String get notificationsPreviewSound => 'Afspil lyd';

  @override
  String get notificationsPerSoundVolumeTitle => 'Lydstyrke pr. lyd';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Indstil individuelle lydstyrker for hver lyd. Lyde uden en tilpasset indstilling følger den overordnede lydstyrke.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktive brugerdefinerede lydstyrkeindstillinger: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Følger master • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Nulstil $label til overordnet lydstyrke';
  }

  @override
  String get notificationsResetAllOverrides => 'Nulstil alle lydtilpasninger';

  @override
  String notificationsMuteSound(String label) {
    return 'Slå lyden fra for $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Slå lyden til for $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Notifikationer for fællesskabsbeskeder';

  @override
  String get notificationsSoundDirectMessage =>
      'Notifikationer for direkte beskeder';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notifikationer for beskeder i nuværende kanal';

  @override
  String get notificationsSoundMute => 'Slå mikrofonen fra';

  @override
  String get notificationsSoundUnmute => 'Slå mikrofonen til';

  @override
  String get notificationsSoundDeaf => 'Slå lyden fra i taleopkald';

  @override
  String get notificationsSoundUndeaf => 'Slå lyden til i taleopkald';

  @override
  String get notificationsSoundUserJoin => 'Bruger tilslutter sig kanal';

  @override
  String get notificationsSoundUserLeave => 'Bruger forlader kanal';

  @override
  String get notificationsSoundUserMove => 'Bruger flyttede kanal';

  @override
  String get notificationsSoundViewerJoin => 'Seer tilslutter sig stream';

  @override
  String get notificationsSoundViewerLeave => 'Seer forlader stream';

  @override
  String get notificationsSoundVoiceDisconnect => 'Taleforbindelse afbrudt';

  @override
  String get notificationsSoundIncomingRing => 'Indgående opkald';

  @override
  String get notificationsSoundCameraOn => 'Kamera til';

  @override
  String get notificationsSoundCameraOff => 'Kamera fra';

  @override
  String get notificationsSoundScreenShareStart => 'Start af skærmdeling';

  @override
  String get notificationsSoundScreenShareStop => 'Stop af skærmdeling';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Kunne ikke opdatere push-notifikationers timeout. Prøv igen.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Kunne ikke opdatere præference for omtale. Prøv igen.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifikationer blokeret';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Kunne ikke aktivere notifikationer. Tillad notifikationstilladelse for at fortsætte.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Push-udbyder';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributør';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Ikke valgt';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Vælg distributør';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Skift push-distributør';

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
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push-relæ';

  @override
  String get notificationsPushDeliveryRelayInUse => 'I brug';

  @override
  String get notificationsPushDeliveryRelayOff => 'Fra';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Bruges ikke';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Relæ til push-notifikationer';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider leverer kun push-notifikationer via sin egen tjeneste, så notifikationer til denne enhed går gennem Fluxers relæ.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Brug Fluxers push-relæ';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Hvis du slår dette fra, fjernes enhedens push-registrering, og enheden holder op med at modtage push-notifikationer.';

  @override
  String get pushRelayConsentTitle => 'Relæ til push-notifikationer';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider leverer kun push-notifikationer via sin egen tjeneste, så notifikationer til denne enhed går gennem Fluxers relæ.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Accepter ';

  @override
  String get pushRelayConsentNoticeLink =>
      'privatlivsmeddelelsen for push-relæet';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' for at slå push-notifikationer til på denne enhed. Du skal kun acceptere én gang pr. enhed.';

  @override
  String get pushRelayConsentAgree => 'Accepter og fortsæt';

  @override
  String get pushRelayConsentDecline => 'Ikke nu';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Sprog og tid';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Brugerfladesprog';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Vælg det sprog, der bruges i hele appen';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Tidsformat';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Vælg, hvordan klokkeslæt vises i appen';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Valg af tidsformat';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatisk';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-timers';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-timers';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Tidsformat fra appsproget: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Tidsformat fra systemet: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Brug systemets sprogindstillinger til tidsformat';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Kunne ikke opdatere tidsformat';

  @override
  String get userSettingsNavDefaultApps => 'Standardapps';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webbrowser';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Vælg hvilken browser der åbnes, når du trykker på et link.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Hvis en app er installeret til et websted, åbnes links i den app først.';

  @override
  String get defaultAppsWebBrowserInApp => 'Browser i appen';

  @override
  String get defaultAppsWebBrowserExternal => 'Ekstern browser';

  @override
  String get userSettingsNavAppIcon => 'App-ikon';

  @override
  String get appIconSectionTitle => 'App-ikon';

  @override
  String get appIconSectionDescription =>
      'Vælg, hvilket ikon der vises på din startskærm.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Vælg, hvilket ikon der vises på din startskærm. Appen genstarter, når du skifter ikon.';

  @override
  String get appIconAndroidChangeTitle => 'Skift appikon?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer genstarter for at bruge det nye ikon på startskærmen.';

  @override
  String get appIconAndroidChangeConfirm => 'Skift ikon';

  @override
  String get appIconOptionDefault => 'Standard';

  @override
  String get appIconOptionStarfield => 'Stjernefelt';

  @override
  String get appIconOptionSweden => 'Sverige';

  @override
  String get appIconOptionGreyscale => 'Gråtoner';

  @override
  String get appIconOptionRainbow => 'Regnbue';

  @override
  String get appIconOptionWaves => 'Bølger';

  @override
  String get appIconOptionChromaticAberration => 'Kromatisk aberration';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistisk';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalistisk i gråtoner';

  @override
  String get appIconUnsupported =>
      'Ændring af appikon er ikke tilgængelig på denne enhed.';

  @override
  String get userSettingsNavAdvanced => 'Avanceret';

  @override
  String get advancedPerformanceReportingTitle => 'Ydelsesrapportering';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Hjælp Fluxer med at rette fejl i denne app ved at dele data om nedbrud og ydeevne. Dette er slået fra som standard.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Send rapporter om nedbrud og ydeevne';

  @override
  String get advancedCrashReportingDescription =>
      'Rapporter sendes til Fluxers fejlsporing, også når du er logget ind på en anden instans. De er knyttet til et tilfældigt id for denne installation og indeholder ikke dit konto-id, instansnavne eller beskedindhold.';

  @override
  String get observabilityReportingConsentTitle => 'Hjælp med at rette nedbrud';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer lukkede uventet. Når du sender en nedbrudsrapport, hjælper du os med at finde og rette problemet hurtigere.';

  @override
  String get observabilityReportingConsentBody =>
      'Rapporter indeholder nedbrudslogfiler, fejl, ydeevnedata, tidsmålinger af netværksanmodninger og de skærme og tryk, der førte til et problem, knyttet til et tilfældigt ID for denne installation. De indeholder aldrig beskedindhold, og de sendes kun til Fluxers egen fejlsporing. Du kan slå det fra når som helst.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Hvis du vil slå det til senere, skal du åbne Indstillinger → Avanceret → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Send nedbrudsrapporter';

  @override
  String get observabilityReportingConsentDecline => 'Spørg ikke igen';

  @override
  String get observabilityReportingConsentNotNow => 'Ikke nu';

  @override
  String get advancedSettingsConfigure => 'Konfigurer';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privatliv';

  @override
  String get advancedSettingsCategoryAppearance => 'Udseende';

  @override
  String get advancedSettingsCategoryAccessibility => 'Tilgængelighed';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Medier';

  @override
  String get advancedSettingsCategoryVoice => 'Tale';

  @override
  String get advancedSettingsCategoryDeveloper => 'Udvikler';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Slå tekstmarkering til';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Tillad markering af tekst i appen';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Aktiver miniaturebilleder ved spoling i video';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniaturebillede eller aktuelt videobillede, når du spoler i videoen';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptisk feedback';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Vibrationsfeedback til tryk og handlinger. Synkroniseres ikke på tværs af enheder.';

  @override
  String get advancedSettingShowNekoLabel => 'Vis Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-kat, der jager din markør';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Vis Neko på din chat-input';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Zoomanimation ved start';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Zoom ud på logoet, når du forlader startskærmen';

  @override
  String get advancedSettingSplashQuotesLabel => 'Citater på startskærmen';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Vis et tilfældigt citat på startskærmen. Synkroniseres ikke mellem enheder.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Tastaturtips';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Vis genvejstips i værktøjstips';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Indstillinger for deltagelse i talekanal';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Bekræftelse eller dobbeltklik ved deltagelse i fællesskabets talekanaler';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Kræv dobbeltklik for at deltage i talekanaler';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Bekræft, før du deltager i talekanaler';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Send GIF\'er automatisk, når de er valgt';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Send automatisk GIF\'er fra vælgeren uden bekræftelse';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medieknapper';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Tilpas, hvilke knapper og indikatorer der vises på mediefiler og indlejringer';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Upload vedhæftede filer før afsendelse';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Begynd at uploade vedhæftede filer, så snart de er tilføjet i beskedfeltet';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Fjern sporingsparametre fra webadresser';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Fjern automatisk sporingsparametre fra webadresser i beskeder, du sender';

  @override
  String get advancedSettingTrustAllLinksLabel => 'Stol på alle eksterne links';

  @override
  String get advancedSettingSearchEnginesLabel => 'Søgemaskiner';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Konfigurer søgemaskiner til søgning efter markeret tekst';

  @override
  String get advancedSettingTranslatorsLabel => 'Oversættere';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfigurer oversættelsesudbydere til markeret tekst';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Omvendt billedsøgning';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Udbydere af omvendt billedsøgning';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Handlingslinje for beskeder';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Tilpas den handlingslinje, der vises, når du holder musen over beskeder';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Autoudfyldelse af udtryk';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Vælg, hvad der vises, når du skriver et kolon i skrivefeltet';

  @override
  String get advancedSettingInputButtonsLabel => 'Knapper i skrivefeltet';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Vælg, hvilke knapper der skal vises i skrivefeltet';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Rul til bunden, når du sender en besked';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Vælg, hvordan chatten ruller, når du har sendt en besked';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Spring \"Markér alle som læst\"-bekræftelse over';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Markér alle ulæste indbakkekanaler som læst med det samme, uden at spørge om bekræftelse';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Skjul som standard kanaler, der er sat på lydløs';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Skjul kanaler, du har sat på lydløs, i fællesskabernes sidepaneler';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Vis GIF-indikator';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Vis indikator for udløb af vedhæftet fil';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Vis slet-knap';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Vis download-knap';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Vis knap til at skjule indlejringer';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Vis handlingslinje for beskeder';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'Vis kun mere-knap';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Vis hurtige reaktioner';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Aktiver Shift for at udvide';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Vis standardemojis i autofuldførelse af udtryk';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Vis tilpassede emojis i autofuldførelse af udtryk';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Vis klistermærker i autofuldførelse af udtryk';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Vis GIF-knap';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Vis knap til klistermærker';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Vis emoji-knap';

  @override
  String get advancedSettingShowSendButtonLabel => 'Vis send-knap';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Vis notifikationer om nye enheder';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Vis prompt for nye lydenheder';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Lydstyrkekontroller for forbindelsen';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Vis lydstyrkeskydere for deltagernes enkelte enheder i talemenuer';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Indstillinger for forhåndsvisning af skærmdeling';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Indstillinger for forhåndsvisning, separate vinduer og streamminiaturer';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Kodek til skærmdeling';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videokodek til skærmdeling';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatisk (anbefales)';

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
      'Sæt forhåndsvisning af skærmdeling på pause i baggrunden';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Skjul miniaturebilledet af min stream';

  @override
  String get advancedSettingDeveloperModeLabel => 'Slå udviklertilstand til';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Slå udviklertilstand til';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Standardsøgemaskine';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Vælg, hvilken søgemaskine der skal bruges som standard, når du søger efter markeret tekst.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Indbyggede søgemaskiner';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Slå indbyggede søgemaskiner til eller fra. Aktiverede søgemaskiner vises i beskedens kontekstmenu, når tekst er markeret.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Tilpassede søgemaskiner';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Tilføj dine egne søgemaskiner med et brugerdefineret URL-mønster. Brug \'$query\' som pladsholder for søgeteksten.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Tilføj søgemaskine';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aktiver mindst én søgemaskine herunder.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Fjern søgemaskine';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Standardoversætter';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Vælg, hvilken oversætter der skal bruges som standard, når du oversætter markeret tekst.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Indbyggede oversættere';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Slå indbyggede oversættere til eller fra. Aktiverede oversættere vises i beskedens kontekstmenu, når tekst er markeret.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Tilpassede oversættere';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Tilføj dine egne oversættere med et brugerdefineret URL-mønster. Brug \'$query\' som pladsholder for den tekst, der skal oversættes.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Tilføj oversætter';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aktiver mindst én oversætter herunder.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Fjern oversætter';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Standard omvendt billedsøgning';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Vælg, hvilken tjeneste til omvendt billedsøgning der skal bruges som standard, når du søger efter et billede.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Indbygget omvendt billedsøgning';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Slå indbyggede udbydere af omvendt billedsøgning til eller fra. Aktiverede udbydere vises i billedmenuen.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Tilpasset omvendt billedsøgning';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Tilføj dine egne udbydere af omvendt billedsøgning med et brugerdefineret URL-mønster. Brug \'$url\' som pladsholder for billedets URL.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Tilføj omvendt billedsøgning';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Søg med $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Oversæt med $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aktivér mindst én udbyder af omvendt billedsøgning herunder.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Fjern omvendt billedsøgning';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Tilføj søgemaskine';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Rediger søgemaskine';

  @override
  String get advancedSettingAddTranslatorTitle => 'Tilføj oversættelsesudbyder';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Rediger oversættelsesudbyder';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Tilføj søgemaskine til omvendt billedsøgning';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Rediger søgemaskine til omvendt billedsøgning';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Navn';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-mønster';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Min søgemaskine';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Min oversætter';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Min omvendte billedsøgning';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Brug \'$query\' hvor søgeteksten skal indsættes.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Brug \'$query\' hvor teksten, der skal oversættes, skal indsættes.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Brug \'$url\' hvor billedets URL skal indsættes.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Navn er påkrævet.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-mønster er påkrævet.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL-mønsteret skal indeholde pladsholderen \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-mønsteret skal indeholde pladsholderen \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL-mønsteret skal være en gyldig URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Tilføj';

  @override
  String get advancedSettingEditSearchProviderAction => 'Rediger';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Fjern';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Er du sikker på, at du vil fjerne $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Apps';

  @override
  String get userSettingsNavAppLogs => 'App-logfiler';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Fortrolighedspolitik for Fluxer-appen';

  @override
  String get userSettingsTitle => 'Indstillinger';

  @override
  String get userSettingsCopyAppInfo => 'Kopiér appoplysninger';

  @override
  String get userSettingsNavDeveloperTools => 'Udviklerværktøjer';

  @override
  String get userSettingsNavLimitsConfig => 'Grænsekonfiguration';

  @override
  String get userSettingsNavFeatureFlags => 'Funktionsflag';

  @override
  String get userSettingsNavHelp => 'Hjælp og support';

  @override
  String get userSettingsNavWhatsNew => 'Nyheder';

  @override
  String get userSettingsJoinFluxerLabs => 'Deltag i Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Giv feedback';

  @override
  String get userSettingsNavAppLicenses => 'App-licenser';

  @override
  String get userSettingsAppLicensesDescription =>
      'Open source-software, der bruges af denne app. Denne app er bygget med Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Kunne ikke indlæse app-licenser.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenser',
      one: '1 licens',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Log ud';

  @override
  String get userSettingsLogOutConfirmTitle => 'Log ud?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Du kan logge ind igen når som helst.';

  @override
  String get quickSwitcherTabSearch => 'Søg';

  @override
  String get quickSwitcherTabFriends => 'Venner';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Søg efter kanaler, personer eller fællesskaber';

  @override
  String get quickSwitcherSearchFriends => 'Søg venner';

  @override
  String get quickSwitcherNoMatchesFound => 'Ingen resultater fundet';

  @override
  String get quickSwitcherEmptyHint =>
      'Prøv et andet navn, eller brug præfikserne @ / # / ! / * til at filtrere resultater.';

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
  String get quickSwitcherSectionPeople => 'Personer';

  @override
  String get quickSwitcherSectionTextChannels => 'Tekstkanaler';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Talekanaler';

  @override
  String get quickSwitcherSectionCommunities => 'Fællesskaber';

  @override
  String get quickSwitcherHomeLabel => 'Hjem';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Direkte beskeder';

  @override
  String get quickSwitcherUserSettingsLabel => 'Brugerindstillinger';

  @override
  String get quickSwitcherNotificationsLabel => 'Notifikationer';

  @override
  String get quickSwitcherBookmarksLabel => 'Gemte beskeder';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Fjern fra gemte beskeder';

  @override
  String get savedMessagesAddedToast => 'Føjet til gemte beskeder';

  @override
  String get savedMessagesRemovedToast => 'Fjernet fra gemte beskeder';

  @override
  String get quickSwitcherMentionsLabel => 'Omtaler';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Ingen venner endnu';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Tilføj en ven for at komme i gang.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Ingen venner matcher søgningen';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Prøv et andet navn.';

  @override
  String get uiClose => 'Luk';

  @override
  String get chatJumpToBottom => 'Spring til bunden';

  @override
  String get chatUnreadDividerNew => 'Ny';

  @override
  String get uiConfirm => 'Bekræft';

  @override
  String get uiUnderstood => 'Forstået';

  @override
  String get uiLoading => 'Indlæser';

  @override
  String get uiSearch => 'Søg';

  @override
  String get uiStartCall => 'Start opkald';

  @override
  String get uiStartVideoCall => 'Start videoopkald';

  @override
  String get uiPlay => 'Afspil';

  @override
  String get uiPause => 'Sæt på pause';

  @override
  String get uiDownload => 'Download';

  @override
  String get uiMoreActions => 'Flere handlinger';

  @override
  String get uiUnsavedChanges => 'Ugemte ændringer';

  @override
  String get uiReset => 'Nulstil';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Åbn farvevælger';

  @override
  String get uiSelectPlaceholder => 'Vælg';

  @override
  String get uiSearchPlaceholder => 'Søg';

  @override
  String get uiNoOptionsFound => 'Ingen valgmuligheder fundet';

  @override
  String get uiDismissNotification => 'Luk notifikation';

  @override
  String get uiColorPickerTitle => 'Farvevælger';

  @override
  String get mentionConfirmTitle => 'Nævn alle?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Dette vil underrette $count medlemmer. Fortsæt?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Dette vil underrette $count online medlemmer. Fortsæt?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Dette vil give besked til $count medlemmer med rollen $roleName. Fortsæt?';
  }

  @override
  String get mentionConfirmButton => 'Omtal';

  @override
  String get composerEmojiUnavailable => 'Du kan ikke bruge denne emoji her.';

  @override
  String get instanceUrlLabel => 'Instans-URL';

  @override
  String get instanceUrlPlaceholder =>
      'Indtast instans-URL (f.eks. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Brug fluxer.com til den officielle instans, eller den nøjagtige URL for en selvhostet instans.';

  @override
  String get resetToDefaultInstance => 'Nulstil til Fluxer';

  @override
  String get instanceConnect => 'Forbind';

  @override
  String get instanceConnecting => 'Forbinder…';

  @override
  String get instanceConnectFailed =>
      'Kunne ikke oprette forbindelse til instans';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Kunne ikke oprette forbindelse til $domain. Prøv igen.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Kunne ikke læse denne instans\' konfiguration. Tjek adressen, og prøv igen.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Denne instans er for gammel til denne app. Bed den, der driver $domain, om at opdatere Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain kører en nyere version af Fluxer end denne app. Opdater appen, og prøv igen.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain bruger ikke en sikker forbindelse (https). Fluxer forbinder kun via http til instanser på dit lokale netværk.';
  }

  @override
  String get instanceCompatibilityTitle => 'Denne instans kan ikke bruges';

  @override
  String get instanceCompatibilityRetry => 'Prøv igen';

  @override
  String get instanceCompatibilityUpdateApp => 'Opdater app';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Tjek statussiden for opdateringer.';

  @override
  String get instanceCompatibilityStatusPageLink => 'statusside';

  @override
  String get recentInstances => 'Seneste instanser';

  @override
  String removeRecentInstance(String domain) {
    return 'Fjern $domain fra seneste instanser';
  }

  @override
  String get instanceSheetTitle => 'Opret forbindelse til instans';

  @override
  String get changeInstance => 'Skift';

  @override
  String get instanceConnectionRequired =>
      'Opret forbindelse til instansen for at logge ind';

  @override
  String get guildNavbarDirectMessages => 'Direkte beskeder';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Udforsk fællesskaber';

  @override
  String get discoveryExplore => 'Udforsk';

  @override
  String get discoveryExplorePublicCommunities =>
      'Udforsk offentlige communities';

  @override
  String get discoveryListingSubheading =>
      'Vil du have dit community listet her? Ansøg, hvis du opfylder kravene i dit communitys indstillinger > Udforsk.';

  @override
  String get discoverySearchCommunities => 'Søg i fællesskaber';

  @override
  String get discoveryFilterByLanguage => 'Filtrer efter sprog';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Alle sprog';

  @override
  String get discoveryAllCategories => 'Alle';

  @override
  String get discoveryCategoryGaming => 'Gaming';

  @override
  String get discoveryCategoryMusic => 'Musik';

  @override
  String get discoveryCategoryEntertainment => 'Underholdning';

  @override
  String get discoveryCategoryEducation => 'Uddannelse';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Videnskab og teknologi';

  @override
  String get discoveryCategoryContentCreator => 'Indholdsskaber';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime og manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Film og tv';

  @override
  String get discoveryCategoryOther => 'Andet';

  @override
  String get discoveryNoCommunitiesMatch => 'Ingen fællesskaber matcher.';

  @override
  String get discoveryJoinCommunity => 'Bliv medlem af fællesskabet';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Deltog';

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
      other: '$countString medlemmer',
      one: '1 medlem',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Ingen beskrivelse.';

  @override
  String get discoveryCommunities => 'Fællesskaber';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Kunne ikke deltage i dette fællesskab';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Der opstod en fejl. Prøv venligst igen om et øjeblik.';

  @override
  String get discoveryJoinErrorFullTitle => 'Dette fællesskab er fyldt';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Dette fællesskab har nået sin medlemsgrænse, så du kan ikke blive medlem lige nu.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Du har nået grænsen for fællesskaber';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Du er i det maksimale antal fællesskaber. Forlad et, og prøv igen.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Du kan ikke deltage i dette fællesskab';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Du er blevet udelukket fra dette fællesskab.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Dette fællesskab er ikke længere tilgængeligt';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Fællesskabet vises muligvis ikke længere i Udforsk eller har lukket for nye medlemmer. Genindlæs siden, så vises det ikke igen.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Du er for hurtig';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Vent et øjeblik, og prøv igen.';

  @override
  String get guildNavbarAddCommunity => 'Tilføj et fællesskab';

  @override
  String get guildNavbarHelp => 'Hjælp';

  @override
  String get scrollIndicatorNew => 'Ny';

  @override
  String get scrollIndicatorNewMessages => 'Nye beskeder';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Skjul $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'valgt';

  @override
  String get guildNavbarGuildUnread => 'ulæst';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count omtaler',
      one: '1 omtale',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'sat på lydløs';

  @override
  String get authShowPassword => 'Vis adgangskode';

  @override
  String get authHidePassword => 'Skjul adgangskode';

  @override
  String get authCheckStillWorking => 'Stadig i gang…';

  @override
  String get authVerificationFailed =>
      'Kunne ikke gennemføre bekræftelse. Prøv igen.';

  @override
  String get chatLoadingMessages => 'Indlæser beskeder';

  @override
  String get friendsMessageFriend => 'Besked';

  @override
  String get friendsFriendActions => 'Vennehandlinger';

  @override
  String get friendsAcceptRequest => 'Accepter venneanmodning';

  @override
  String get friendsDeclineRequest => 'Afvis venneanmodning';

  @override
  String get friendsCancelRequest => 'Annuller venneanmodning';

  @override
  String get friendsOpenInbox => 'Indbakke';

  @override
  String get friendsPageTitle => 'Mine venner';

  @override
  String get friendsActiveNowTitle => 'Aktiv nu';

  @override
  String get friendsActiveNowEmptyTitle => 'Her er stille lige nu...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Når venner er aktive i talekanaler, vises deres aktivitet her.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Alle';

  @override
  String get friendsTabPending => 'Afventer';

  @override
  String get friendsTabBlocked => 'Blokeret';

  @override
  String get friendsSearchOnline => 'Søg blandt online venner';

  @override
  String get friendsSearchAll => 'Søg venner';

  @override
  String get friendsSearchPending => 'Søg i ventende anmodninger';

  @override
  String get friendsSearchBlocked => 'Søg blandt blokerede brugere';

  @override
  String get friendsEmptySearchTitle => 'Ingen venner matcher søgningen';

  @override
  String get friendsEmptySearchBody =>
      'Prøv et andet navn, eller tjek din stavning.';

  @override
  String get friendsEmptyOnlineTitle => 'Ingen venner online';

  @override
  String get friendsEmptyOnlineBody => 'Når de kommer online, vises de her.';

  @override
  String get friendsEmptyAllTitle => 'Ingen venner endnu';

  @override
  String get friendsEmptyAllBody =>
      'Hvor vi skal hen, får vi brug for flere venner.';

  @override
  String get friendsEmptyPendingTitle => 'Ingen ventende anmodninger';

  @override
  String get friendsEmptyPendingBody => 'Ventende venneanmodninger vises her.';

  @override
  String get friendsEmptyBlockedBody => 'Du har ikke blokeret nogen.';

  @override
  String get friendsOutgoingStatus => 'Udgående venneanmodning';

  @override
  String get friendsBlockedStatus => 'Blokeret';

  @override
  String get profileRemoveFriend => 'Fjern ven';

  @override
  String get profileUnblockUser => 'Fjern blokering af bruger';

  @override
  String get profileAcceptFriendRequest => 'Accepter venneanmodning';

  @override
  String get profileCancelFriendRequest => 'Annuller venneanmodning';

  @override
  String get profileSendFriendRequest => 'Tilføj ven';

  @override
  String get accountOverflowMenu => 'Kontoindstillinger';

  @override
  String get navHome => 'Hjem';

  @override
  String get navNotifications => 'Notifikationer';

  @override
  String get navYou => 'Dig';

  @override
  String get guildFolderSettingsTitle => 'Mappeindstillinger';

  @override
  String get guildFolderNameLabel => 'Mappenavn';

  @override
  String get guildFolderColorLabel => 'Mappefarve';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Vis ikon, når mappen er foldet sammen';

  @override
  String get guildFolderIconLabel => 'Mappeikon';

  @override
  String get guildFolderDelete => 'Slet mappe';

  @override
  String get guildFolderIconFolder => 'Mappe';

  @override
  String get guildFolderIconStar => 'Stjerne';

  @override
  String get guildFolderIconHeart => 'Hjerte';

  @override
  String get guildFolderIconBookmark => 'Bogmærke';

  @override
  String get guildFolderIconGameController => 'Spilcontroller';

  @override
  String get guildFolderIconShield => 'Skjold';

  @override
  String get guildFolderIconMusicNote => 'Node';

  @override
  String get guildFolderMarkAsRead => 'Markér mappe som læst';

  @override
  String get guildBulkMuteCommunities => 'Sæt fællesskaber på lydløs';

  @override
  String get guildBulkUnmuteCommunities => 'Slå lydløs fra for fællesskaber';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Notifikationsindstillinger for fællesskabet';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Privatlivsindstillinger for fællesskabet';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Tillad @everyone og @here';

  @override
  String get guildBulkAllowRoleMentions => 'Tillad rolleomtaler';

  @override
  String get guildBulkEnableMobilePush =>
      'Slå push-notifikationer til på mobilen';

  @override
  String get guildBulkDisableMobilePush =>
      'Deaktiver push-notifikationer på mobilen';

  @override
  String get guildBulkAllowDirectMessages => 'Tillad direkte beskeder';

  @override
  String get guildBulkBlockDirectMessages => 'Bloker direkte beskeder';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Tillad direkte beskeder fra bots';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Bloker direkte beskeder fra bots';

  @override
  String get guildNavbarGroupDm => 'Gruppe-DM';

  @override
  String get guildNavbarCreateChannel => 'Opret kanal';

  @override
  String get guildNavbarChannelType => 'Kanaltype';

  @override
  String get guildNavbarTextChannel => 'Tekstkanal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Send beskeder, billeder, GIF\'er og emoji';

  @override
  String get guildNavbarVoiceChannel => 'Talekanal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Vær sammen med stemme, video og skærmdeling';

  @override
  String get guildNavbarLinkChannel => 'Link-kanal';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Hurtig adgang til et eksternt websted eller en ressource';

  @override
  String get guildNavbarNameLabel => 'Navn';

  @override
  String get guildNavbarNewChannelHint => 'ny-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://eksempel.dk';

  @override
  String get guildNavbarChannelTypeSelection => 'Valg af kanaltype';

  @override
  String get guildNavbarPrivateChannel => 'Privat kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Kun udvalgte medlemmer og roller vil kunne se denne kanal.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Tilføj medlemmer eller roller';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Søg efter medlemmer eller roller';

  @override
  String get guildNavbarCreateCategory => 'Opret kategori';

  @override
  String get guildNavbarNewCategoryHint => 'Ny kategori';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Inviter venner til $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Modtagere vil blive sendt til #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Søg venner';

  @override
  String get guildNavbarNoFriendsYet => 'Ingen venner endnu';

  @override
  String get guildNavbarNoResults => 'Ingen resultater';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Eller send et invitationslink til en ven:';

  @override
  String get guildNavbarInviteLink => 'Invitationslink';

  @override
  String get guildNavbarCopy => 'Kopiér';

  @override
  String get guildNavbarCopied => 'Kopieret!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Dit invitationslink udløber om 7 dage.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Dette invitationslink udløber aldrig.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Dit invitationslink udløber om $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Rediger invitationslink';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Indstillinger for invitationslink';

  @override
  String get guildNavbarExpireAfter => 'Udløber efter';

  @override
  String get guildNavbarMaxUses => 'Maks. antal anvendelser';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Giv midlertidigt medlemskab';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Medlemmer fjernes, når de går offline, medmindre en rolle er tildelt';

  @override
  String get guildNavbarCreateNewLink => 'Opret nyt link';

  @override
  String get guildNavbarSent => 'Sendt';

  @override
  String get guildNavbarInvite => 'Inviter';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Forlad fællesskab';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Er du sikker på, at du vil forlade dette fællesskab? Du vil ikke længere kunne se nogen beskeder.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Forlad fællesskab';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Slet dine beskeder i dette fællesskab?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Slet permanent alle beskeder, du har sendt her, i alle kanaler. Kan ikke fortrydes.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Slet mine beskeder';

  @override
  String get guildNavbarDeletedYourMessages => 'Dine beskeder blev slettet';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Kunne ikke slette dine beskeder';

  @override
  String get guildNavbarRemoveOverride => 'Fjern tilpasning';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Muted indtil $formattedDate';
  }

  @override
  String get channelMutedHint => 'Lydløs';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Kun tilgængelig for $productName-personale';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Invitationer er midlertidigt sat på pause i dette fællesskab';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Invitationer er sat på pause efter et formodet raid';

  @override
  String get guildNavbarDurationNever => 'aldrig';

  @override
  String get guildNavbarDuration30Minutes => '30 minutter';

  @override
  String get guildNavbarDuration1Hour => '1 time';

  @override
  String get guildNavbarDuration6Hours => '6 timer';

  @override
  String get guildNavbarDuration12Hours => '12 timer';

  @override
  String get guildNavbarDuration1Day => '1 dag';

  @override
  String get guildNavbarDuration7Days => '7 dage';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekunder';
  }

  @override
  String get guildNavbarNever => 'Aldrig';

  @override
  String get guildNavbarNoLimit => 'Ingen grænse';

  @override
  String get guildNavbarOneUse => '1 anvendelse';

  @override
  String guildNavbarUses(int count) {
    return '$count brug';
  }

  @override
  String get guildMenuMarkAsRead => 'Markér som læst';

  @override
  String get guildMenuInviteMembers => 'Inviter medlemmer';

  @override
  String get guildMenuCommunitySettings => 'Fællesskabsindstillinger';

  @override
  String get guildMenuEditCommunityProfile => 'Rediger fællesskabsprofil';

  @override
  String get guildMenuUnmuteCommunity => 'Slå lydløs fra for fællesskab';

  @override
  String get guildMenuMuteCommunity => 'Sæt fællesskab på lydløs';

  @override
  String get guildMenuHideMutedChannels =>
      'Skjul kanaler, der er sat på lydløs';

  @override
  String get guildMenuDebugCommunity => 'Fejlfind fællesskab';

  @override
  String get guildMenuCopyCommunityId => 'Kopiér fællesskabs-ID';

  @override
  String get guildMenuReportCommunity => 'Anmeld fællesskab';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Indtil $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Generelt';

  @override
  String get guildMenuSettingsRoles => 'Roller & tilladelser';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Klistermærker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sikkerhed & moderation';

  @override
  String get guildMenuSettingsActivityLog => 'Aktivitetslog';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Udforsk';

  @override
  String get guildMenuSettingsMembers => 'Medlemmer';

  @override
  String get guildMenuSettingsInviteLinks => 'Invitationer';

  @override
  String get guildMenuSettingsBans => 'Udelukkelser';

  @override
  String get guildMenuSettingsChannels => 'Kanaler';

  @override
  String get guildSettingsNoPermission =>
      'Du har ikke tilladelse til at se denne fane i indstillingerne.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikon';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Navn';

  @override
  String get guildSettingsOverviewNameHint => 'Mit fantastiske fællesskab';

  @override
  String get guildSettingsCreateRole => 'Opret rolle';

  @override
  String get guildSettingsRolesListTitle => 'Roller';

  @override
  String get guildSettingsRolesNewRole => 'Ny rolle';

  @override
  String get guildSettingsRolesDeleteRole => 'Slet rolle';

  @override
  String get guildSettingsRolesBackToRoles => 'Tilbage til roller';

  @override
  String get guildSettingsBackToSettings => 'Tilbage til indstillinger';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Rediger \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Konfigurer rolleindstillinger og tilladelser';

  @override
  String get guildSettingsRolesDisplaySection => 'Vis';

  @override
  String get guildSettingsRolesRoleName => 'Rollenavn';

  @override
  String get guildSettingsRolesRoleColor => 'Rollefarve';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Skriv en farve (hex, rgb(), hsl() eller navn), eller brug farvevælgeren.';

  @override
  String get guildSettingsRolesShowSeparately => 'Vis denne rolle separat';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Viser medlemmer med denne rolle i deres egen sektion på medlemslisten.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Tillad omtaler for denne rolle';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Medlemmer med tilladelsen \"$permission\" kan altid nævne roller, uanset denne indstilling.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rolleikon';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Upload et billede eller vælg en emoji. Ved et medlems navn vises ikonet fra medlemmets højeste rolle med et ikon.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Mindst $minimumSize, højst $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Upload rolleikon';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Nuværende rolleikon, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Nuværende rolleikon, uploadet billede';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Vælg emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Upload billede';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Fjern ikon';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animerede ikoner understøttes ikke. Brug et statisk billede.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Filtypen understøttes ikke. Understøttede typer er $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Billedet kunne ikke indlæses. Prøv et andet.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Sådan vises beskeder';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rolleikon, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Beskær rolleikon';

  @override
  String get roleIconCropSave => 'Gem ikon';

  @override
  String get roleIconCropSkip => 'Spring beskæring over';

  @override
  String get roleIconCropFailed => 'Kunne ikke beskære ikon. Prøv igen.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Træk for at flytte rolleikonet, og brug musehjulet eller knib med to fingre for at zoome. Den anbefalede minimumsstørrelse er $minimumWidth×$minimumHeight pixels.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Brug denne knap til hurtigt at rydde alle tilladelser.';

  @override
  String get guildSettingsRolesClearPermissions => 'Ryd tilladelser';

  @override
  String get guildSettingsRolesPermissionsSection => 'Tilladelser';

  @override
  String get guildSettingsRolesSearchPermissions => 'Søg tilladelser';

  @override
  String get guildSettingsRolesDenseLayout => 'Kompakt layout';

  @override
  String get guildSettingsRolesComfyLayout => 'Behageligt layout';

  @override
  String get guildSettingsRolesSingleColumn => 'Én kolonne';

  @override
  String get guildSettingsRolesTwoColumns => 'To kolonner';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Ingen tilladelser fundet';

  @override
  String get guildSettingsRolesHoistOrder =>
      'Rækkefølge for separat rollevisning';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Nulstil til standard';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Træk roller for at tilpasse den rækkefølge, de vises i på medlemslisten.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Ingen roller vises separat. Aktivér \"Vis denne rolle separat\" for en rolle for at se den her.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Du skal have \"$permission\"-tilladelsen for at redigere disse tilladelser';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Du kan ikke redigere en rolle, der er på niveau med eller over din højeste rolle';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Du kan ikke give en tilladelse, du ikke selv har';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Du kan ikke fjerne denne tilladelse, da du ville fjerne den fra dig selv';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roller opdateret';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rolle oprettet';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rolle slettet';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Rækkefølgen for separat rollevisning er nulstillet til standard';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rollenavn er påkrævet';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Giv rollen et navn, før du gemmer.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Kunne ikke oprette rolle';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Kunne ikke opdatere roller';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Kunne ikke slette rolle';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" kunne ikke slettes. Prøv igen.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Kunne ikke nulstille rækkefølgen for separat rollevisning';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Prøv igen om et øjeblik.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Er du sikker på, at du vil slette rollen $name? Medlemmer med denne rolle vil ikke længere have den.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Hele fællesskabet';

  @override
  String get permissionCategoryMessagesMedia => 'Beskeder og medier';

  @override
  String get permissionCategoryModeration => 'Moderering';

  @override
  String get permissionCategoryChannelAccess => 'Kanaladgang';

  @override
  String get permissionCategoryChannelManagement => 'Kanaladministration';

  @override
  String get permissionCategoryAudioVideo => 'Lyd og video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Giver alle tilladelser og omgår kanalbegrænsninger. Giver omfattende adgang.';

  @override
  String get permissionViewActivityLog => 'Se aktivitetslog';

  @override
  String get permissionViewActivityLogDescription =>
      'Læs fællesskabets aktivitetslog over ændringer og moderatorhandlinger.';

  @override
  String get permissionManageCommunity => 'Administrer fællesskab';

  @override
  String get permissionManageCommunityDescription =>
      'Rediger globale indstillinger som navn, beskrivelse og ikon.';

  @override
  String get permissionManageRoles => 'Administrer roller';

  @override
  String get permissionManageRolesDescription =>
      'Opret, rediger eller slet roller under din højeste rolle. Giver også mulighed for at redigere tilpassede kanaltilladelser.';

  @override
  String get permissionManageChannels => 'Administrer kanaler';

  @override
  String get permissionManageChannel => 'Administrer kanal';

  @override
  String get permissionManageChannelDescription =>
      'Omdøb og rediger indstillingerne for denne kanal.';

  @override
  String get permissionManagePermissions => 'Administrer tilladelser';

  @override
  String get permissionManagePermissionsDescription =>
      'Rediger tilpassede tilladelser for roller og medlemmer i denne kanal.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Opret, rediger eller slet webhooks for denne kanal.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Se medlemslisten for denne kanal.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Administrer invitationslinks for denne kanal.';

  @override
  String get permissionOverwriteDeny => 'Afvis';

  @override
  String get permissionOverwriteInherit => 'Neutral (nedarvet)';

  @override
  String get permissionOverwriteAllow => 'Tillad';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Brug disse knapper til hurtigt at indstille alle tilladelser.';

  @override
  String get permissionManageChannelsDescription =>
      'Opret, rediger eller slet kanaler og kategorier.';

  @override
  String get permissionKickMembers => 'Fjern medlemmer fra fællesskab';

  @override
  String get permissionBanMembers => 'Udeluk medlemmer';

  @override
  String get permissionCreateInviteLinks => 'Opret invitationslinks';

  @override
  String get permissionChangeOwnNickname => 'Skift eget kaldenavn';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Opdater dit eget kaldenavn.';

  @override
  String get permissionManageNicknames => 'Administrer kaldenavne';

  @override
  String get permissionManageNicknamesDescription =>
      'Skift andre medlemmers kaldenavne.';

  @override
  String get permissionCreateEmojiStickers => 'Opret emojis og klistermærker';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Upload nye emojis og klistermærker, og administrer dine egne kreationer.';

  @override
  String get permissionManageEmojiStickers =>
      'Administrer emojis og klistermærker';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Rediger eller slet emojis og klistermærker, der er oprettet af andre medlemmer.';

  @override
  String get permissionManageWebhooks => 'Administrer webhooks';

  @override
  String get permissionManageWebhooksDescription =>
      'Opret, rediger eller slet webhooks.';

  @override
  String get permissionSendMessages => 'Send beskeder';

  @override
  String get permissionSendTtsMessages => 'Send TTS-beskeder';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Send tekst-til-tale-beskeder.';

  @override
  String get permissionManageMessages => 'Administrer beskeder';

  @override
  String get permissionManageMessagesDescription =>
      'Slet andre medlemmers beskeder. Fastgørelse styres separat.';

  @override
  String get permissionPinMessages => 'Fastgør beskeder';

  @override
  String get permissionEmbedLinks => 'Indlejr links';

  @override
  String get permissionAttachFiles => 'Vedhæft filer';

  @override
  String get permissionMentionEveryone => 'Brug @everyone/@here og @rolle';

  @override
  String get permissionMentionEveryoneDescription =>
      'Omtal alle eller en hvilken som helst rolle (også selvom rollen ikke er indstillet til at kunne omtales).';

  @override
  String get permissionUseExternalEmoji => 'Brug eksterne emojis';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Brug emojis fra andre fællesskaber.';

  @override
  String get permissionUseExternalStickers => 'Brug eksterne klistermærker';

  @override
  String get permissionAddReactions => 'Tilføj reaktioner';

  @override
  String get permissionAddReactionsDescription =>
      'Tilføj nye reaktioner til beskeder.';

  @override
  String get permissionBypassSlowmode => 'Omgå langsom tilstand';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignorer beskedhastighedsgrænser pr. kanal.';

  @override
  String get permissionTimeOutMembers => 'Giv medlemmer timeout';

  @override
  String get permissionTimeOutMembersDescription =>
      'Forhindr medlemmer i at sende beskeder, reagere og deltage i taleopkald i en periode.';

  @override
  String get permissionViewChannel => 'Se kanal';

  @override
  String get permissionViewChannelMembers => 'Se kanalmedlemmer';

  @override
  String get permissionViewChannelMembersDescription =>
      'Se medlemslisten for kanaler i dette fællesskab.';

  @override
  String get permissionConnect => 'Opret forbindelse';

  @override
  String get permissionSpeak => 'Tal';

  @override
  String get permissionStreamVideo => 'Stream video';

  @override
  String get permissionUseVoiceActivity => 'Brug taleaktivitet';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Uden denne tilladelse skal du bruge Tryk for at tale.';

  @override
  String get permissionPrioritySpeaker => 'Prioritetstaler';

  @override
  String get permissionMuteMembers => 'Slå medlemmers mikrofon fra';

  @override
  String get permissionDeafenMembers => 'Slå lyden fra for medlemmer';

  @override
  String get permissionMoveMembers => 'Flyt medlemmer';

  @override
  String get permissionMoveMembersDescription =>
      'Træk medlemmer mellem kanaler, de har adgang til.';

  @override
  String get permissionSetVoiceRegion => 'Angiv taleregion';

  @override
  String get permissionManageThreads => 'Administrer tråde';

  @override
  String get permissionManageThreadsDescription =>
      'Omdøb, arkivér, lås og slet tråde, indstil deres langsomme tilstand, og se private tråde.';

  @override
  String get permissionCreatePublicThreads => 'Opret offentlige tråde';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Start tråde, som alle, der kan se kanalen, kan se.';

  @override
  String get permissionCreatePrivateThreads => 'Opret private tråde';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Start tråde, man kun kan deltage i via invitation.';

  @override
  String get permissionSendMessagesInThreads => 'Send beskeder i tråde';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Send beskeder i tråde og forumopslag.';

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
  String get threadErrorArchived => 'Denne tråd er arkiveret.';

  @override
  String get threadErrorLocked =>
      'Denne tråd er låst. Kun moderatorer kan skrive i den eller genåbne den.';

  @override
  String get threadErrorAlreadyCreated =>
      'Der findes allerede en tråd til denne besked.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Dette fællesskab har nået sin grænse for aktive tråde.';

  @override
  String get threadErrorMaxMembers =>
      'Denne tråd har nået sin grænse for medlemmer.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Der kan kun fastgøres ét opslag i dette forum.';

  @override
  String get threadErrorMaxForumTags => 'Et forum kan højst have 20 tags.';

  @override
  String get threadErrorTagNamesUnique => 'Tagnavne skal være unikke.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Tilføj et tag, som alle kan bruge, før du kræver tags.';

  @override
  String get threadErrorTagRequired => 'Vælg mindst ét tag til dette opslag.';

  @override
  String get threadErrorUnknownTag =>
      'Et af de valgte tags findes ikke længere.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Disse notifikationsindstillinger er ikke gyldige for en tråd.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Opslagene bliver stadig indekseret. Prøv igen om lidt.';

  @override
  String get threadErrorInvalidChannelType =>
      'Denne handling er ikke tilgængelig i denne kanal.';

  @override
  String get threadCreate => 'Opret tråd';

  @override
  String get threadName => 'Trådens navn';

  @override
  String get threadNameRequired => 'Giv tråden et navn.';

  @override
  String get threadNewThreadPlaceholder => 'Ny tråd';

  @override
  String get threadPrivate => 'Privat tråd';

  @override
  String get threadPrivateDescription =>
      'Kun personer, du inviterer, og moderatorer kan se denne tråd.';

  @override
  String get threadStarterMessage => 'Besked';

  @override
  String get threadStarterMessagePlaceholder =>
      'Skriv en besked for at starte samtalen!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kan starte en ny tråd om $seconds sekunder.',
      one: 'Du kan starte en ny tråd om 1 sekund.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Kunne ikke starte tråden: $detail';
  }

  @override
  String get threadBrowserTitle => 'Tråde';

  @override
  String get threadBrowserActive => 'Aktiv';

  @override
  String get threadBrowserArchived => 'Lukket';

  @override
  String get threadBrowserJoined => 'Tilmeldt';

  @override
  String get threadBrowserOtherActive => 'Andre aktive tråde';

  @override
  String get threadBrowserPublic => 'Offentlige tråde';

  @override
  String get threadBrowserPrivate => 'Private tråde';

  @override
  String get threadBrowserEmpty =>
      'Der er ingen tråde. Brug en tråd, en midlertidig tekstkanal, til at holde fokus på en samtale.';

  @override
  String get threadBrowserArchivedEmpty => 'Der er ingen lukkede tråde.';

  @override
  String get threadBrowserLoadMore => 'Indlæs mere';

  @override
  String get threadBrowserSearch => 'Søg i tråde';

  @override
  String get threadBrowserSearchEmpty => 'Ingen tråde matcher';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Prøv et andet navn eller tjek den anden fane.';

  @override
  String get threadBrowserSearchFailed =>
      'Kunne ikke søge i tråde. Prøv igen senere.';

  @override
  String get threadBrowserSearchIndexing =>
      'Søgningen gøres klar til dette fællesskab. Prøver igen om lidt...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beskeder',
      one: '1 besked',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Nogle nævnte roller blev ikke tilføjet til denne tråd.';

  @override
  String get threadMembers => 'Trådens medlemmer';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmer',
      one: '1 medlem',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Ingen har deltaget i denne tråd endnu.';

  @override
  String threadRemoveMember(String name) {
    return 'Fjern $name fra tråden';
  }

  @override
  String get threadJoin => 'Deltag i tråd';

  @override
  String get threadLeave => 'Forlad tråd';

  @override
  String get threadJoinNotice =>
      'Deltag i denne tråd for at følge den i din kanalliste og få notifikationer.';

  @override
  String get threadArchivedNotice =>
      'Denne tråd er lukket. Hvis du sender en besked, åbnes den igen.';

  @override
  String get threadLockedNotice =>
      'Denne tråd er låst. Kun moderatorer kan sende beskeder.';

  @override
  String get threadArchive => 'Luk tråd';

  @override
  String get threadUnarchive => 'Åbn tråd igen';

  @override
  String get threadLock => 'Lås tråd';

  @override
  String get threadUnlock => 'Lås tråd op';

  @override
  String get threadDelete => 'Slet tråd';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Er du sikker på, at du vil slette $threadName? Dette kan ikke fortrydes.';
  }

  @override
  String get threadDeleted => 'Tråd slettet';

  @override
  String get threadMarkAsRead => 'Markér som læst';

  @override
  String get threadMute => 'Sæt tråd på lydløs';

  @override
  String get threadUnmute => 'Slå lydløs fra for tråd';

  @override
  String get threadMuted => 'Tråd sat på lydløs';

  @override
  String get threadUnmuted => 'Lydløs slået fra for tråd';

  @override
  String get threadNotificationSettings => 'Notifikationsindstillinger';

  @override
  String get threadNotificationParentDefault => 'Brug kanalens standard';

  @override
  String get threadCopyLink => 'Kopiér link';

  @override
  String get threadCopyId => 'Kopiér tråd-id';

  @override
  String get threadMoreOptions => 'Flere valgmuligheder';

  @override
  String get threadSettings => 'Trådindstillinger';

  @override
  String get threadSettingsSaved => 'Trådindstillinger gemt';

  @override
  String get threadAutoArchive => 'Skjul efter inaktivitet';

  @override
  String get threadAutoArchiveDescription =>
      'Tråden vises ikke længere i kanallisten efter så lang tid uden aktivitet.';

  @override
  String get threadDefaultAutoArchive => 'Skjul som standard efter inaktivitet';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nye tråde vises ikke længere i kanallisten efter så lang tid uden aktivitet.';

  @override
  String get threadDefaultSlowmode => 'Standard for langsom tilstand i tråde';

  @override
  String get threadAutoArchiveOneHour => '1 time';

  @override
  String get threadAutoArchiveOneDay => '24 timer';

  @override
  String get threadAutoArchiveThreeDays => '3 dage';

  @override
  String get threadAutoArchiveOneWeek => '1 uge';

  @override
  String get threadInvitable => 'Tillad alle at invitere';

  @override
  String get threadInvitableDescription =>
      'Medlemmer af denne private tråd kan tilføje andre.';

  @override
  String threadStartedBy(String name) {
    return 'Startet af $name';
  }

  @override
  String get threadStarterDeleted => 'Den oprindelige besked blev slettet.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username startede en tråd: $threadLink. Se $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'alle tråde';

  @override
  String get systemThreadCreatedThreadFallback => 'en tråd';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username startede en tråd.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Ingen brugerdefinerede emojis endnu.';

  @override
  String get guildSettingsStickersEmpty =>
      'Ingen brugerdefinerede klistermærker endnu.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Bekræftelse af medlemmer';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Vælg, hvilke krav medlemmer skal opfylde, før de kan skrive beskeder eller sende direkte beskeder til medlemmer af fællesskabet.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Medlemmer med roller kan omgå disse tjek. Til offentlige rum anbefaler vi at aktivere bekræftelse.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Fællesskaber i Udforsk skal mindst kræve en bekræftet e-mailadresse. Du kan ikke vælge \"Ingen\", mens dit fællesskab vises i Udforsk.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Indhold for voksne og indholdsadvarsler';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfigurer mærkning af modent indhold og valgfrie indholdsadvarsler for medlemmer.';

  @override
  String get guildSettingsModerationMatureToggle => 'Indhold for voksne';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Marker dette community som indeholdende modent indhold.';

  @override
  String get guildSettingsVerificationNone => 'Ingen';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Ingen bekræftelse er påkrævet.';

  @override
  String get guildSettingsVerificationLow => 'Lavt';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Kræver en bekræftet e-mailadresse.';

  @override
  String get guildSettingsVerificationMedium => 'Mellem';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Kræver en verificeret e-mailadresse og en konto, der er mindst 5 minutter gammel.';

  @override
  String get guildSettingsVerificationHigh => 'Højt';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Kræver alt fra niveauet Mellem samt medlemskab af fællesskabet i mindst 10 minutter.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Hold styr på moderatorers handlinger i fællesskabet.';

  @override
  String get guildSettingsAuditLogEmpty => 'Ingen logposter endnu';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderatorhandlinger og fællesskabsændringer vises her.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Alle brugere';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Alle handlinger';

  @override
  String get guildSettingsAuditLogNoReason => 'Ingen grund blev angivet.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Ukendt bruger';

  @override
  String get guildSettingsAuditLogReason => 'Årsag';

  @override
  String get guildSettingsAuditLogSomeone => 'nogen';

  @override
  String get guildSettingsAuditLogSomething => 'noget';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'ukendt enhed';

  @override
  String get guildSettingsAuditLogNothing => 'intet';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Ukendt mål';

  @override
  String get auditLogActionGuildUpdate => 'Fællesskab opdateret';

  @override
  String get auditLogActionChannelCreate => 'Kanal oprettet';

  @override
  String get auditLogActionChannelUpdate => 'Kanal opdateret';

  @override
  String get auditLogActionChannelDelete => 'Kanal slettet';

  @override
  String get auditLogActionThreadCreate => 'Tråd oprettet';

  @override
  String get auditLogActionThreadUpdate => 'Tråd opdateret';

  @override
  String get auditLogActionThreadDelete => 'Tråd slettet';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanal-overskrivning tilføjet';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanal-overskrivning opdateret';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanal-overskrivning fjernet';

  @override
  String get auditLogActionMemberKick => 'Medlem fjernet fra fællesskabet';

  @override
  String get auditLogActionMemberPrune => 'Medlemmer beskåret';

  @override
  String get auditLogActionMemberBanAdd => 'Medlem udelukket';

  @override
  String get auditLogActionMemberBanRemove => 'Medlems udelukkelse ophævet';

  @override
  String get auditLogActionMemberUpdate => 'Medlem opdateret';

  @override
  String get auditLogActionMemberRoleUpdate => 'Medlemsroller opdateret';

  @override
  String get auditLogActionMemberMove => 'Medlem flyttet';

  @override
  String get auditLogActionMemberDisconnect => 'Medlem afbrudt fra taleopkald';

  @override
  String get auditLogActionBotAdd => 'Bot tilføjet';

  @override
  String get auditLogActionRoleCreate => 'Rolle oprettet';

  @override
  String get auditLogActionRoleUpdate => 'Rolle opdateret';

  @override
  String get auditLogActionRoleDelete => 'Rolle slettet';

  @override
  String get auditLogActionInviteCreate => 'Invitation oprettet';

  @override
  String get auditLogActionInviteUpdate => 'Invitation opdateret';

  @override
  String get auditLogActionInviteDelete => 'Invitation slettet';

  @override
  String get auditLogActionWebhookCreate => 'Webhook oprettet';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook opdateret';

  @override
  String get auditLogActionWebhookDelete => 'Webhook slettet';

  @override
  String get auditLogActionEmojiCreate => 'Emoji oprettet';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji opdateret';

  @override
  String get auditLogActionEmojiDelete => 'Emoji slettet';

  @override
  String get auditLogActionStickerCreate => 'Klistermærke oprettet';

  @override
  String get auditLogActionStickerUpdate => 'Klistermærke opdateret';

  @override
  String get auditLogActionStickerDelete => 'Klistermærke slettet';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Besked slettet';

  @override
  String get auditLogActionMessageBulkDelete => 'Beskeder slettet';

  @override
  String get auditLogActionMessagePin => 'Besked fastgjort';

  @override
  String get auditLogActionMessageUnpin => 'Beskedens fastgørelse fjernet';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor opdaterede community-indstillingerne.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor oprettede kanalen $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor opdaterede kanalen $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor slettede kanalen $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor startede tråden $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor opdaterede tråden $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor slettede tråden $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor tilføjede kanalrettigheder for $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor tilføjede kanalrettigheder for $target i $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor opdaterede kanalrettigheder for $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor opdaterede kanalrettigheder for $target i $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor fjernede kanalrettigheder for $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor fjernede kanalrettigheder for $target i $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor sparkede $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor bannede $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor unbannede $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor opdaterede $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor opdaterede roller for $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor rensede inaktive medlemmer.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor rensede medlemmer inaktive i $days dage.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor flyttede $target til en anden stemmekanal.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor flyttede $target til $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor afbrød $target fra stemme.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor tilføjede botten $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor oprettede rollen $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor opdaterede rollen $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor slettede rollen $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor oprettede invitationen $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor oprettede invitationen $target til $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor opdaterede invitationen $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor opdaterede invitationen $target til $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor slettede invitationen $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor slettede invitationen $target til $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor oprettede webhooken $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor opdaterede webhooken $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor slettede webhooken $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor tilføjede emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor opdaterede emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor slettede emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor tilføjede sticker $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor opdaterede sticker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor slettede sticker $target.';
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
    return '$actor slettede en besked.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor slettede en besked i $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor slettede flere beskeder.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor slettede $count beskeder.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor slettede flere beskeder i $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor slettede $count beskeder i $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor fastgjorde en besked.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor fastgjorde en besked i $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor fjernede fastgørelse af en besked.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor fjernede fastgørelse af en besked i $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor udførte en audit-handling på $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Opdaterede $field fra $oldValue til $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Indstillede $field til $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Rydde $field (var $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Opdaterede $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Omdøbte fællesskabet til $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Opdaterede fællesskabets ikon.';

  @override
  String get auditLogChangePausedInvites => 'Satte invitationer på pause.';

  @override
  String get auditLogChangeResumedInvites => 'Genoptog invitationer.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Slog det fritstående banner til.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Slog det fritstående banner fra.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Tillod fleksible navne på tekstkanaler.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Holdt op med at tillade fleksible navne på tekstkanaler.';

  @override
  String get auditLogChangeHidOwnerCrown => 'Skjulte fællesskabsejerens krone.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Holdt op med at skjule fællesskabsejerens krone.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Tillod andre at kopiere dette fællesskabs emojis.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Holdt op med at tillade andre at kopiere dette fællesskabs emojis.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Tillod andre at kopiere dette fællesskabs klistermærker.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Holdt op med at tillade andre at kopiere dette fællesskabs klistermærker.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Omdøbte kanalen til $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Rydde emnet.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Opdaterede emnet til $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Aktiverede voksenindhold.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Deaktiverede voksenindhold.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Indstillede kaldenavn til $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Fjernede kaldenavn $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Dæmpede medlemmet.';

  @override
  String get auditLogChangeUnmutedMember => 'Fjernede dæmpning af medlemmet.';

  @override
  String get auditLogChangeDeafenedMember => 'Døvede medlemmet.';

  @override
  String get auditLogChangeUndeafenedMember => 'Fjernede døvning af medlemmet.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Tilføjede $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Fjernede $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Angav rollens ikon til $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Ændrede rollens ikon fra $oldEmoji til $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Fjernede rolleikonet';

  @override
  String get auditLogChangeRoleIconSet => 'Angav et brugerdefineret rolleikon';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Ændrede det brugerdefinerede rolleikon';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Fjernede det brugerdefinerede rolleikon';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Besked: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Inviteret af $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slettet $count beskeder.',
      one: 'Slettet $count besked.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fjernede $count medlemmer.',
      one: 'Fjernede $count medlem.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Denne invitation udløber aldrig.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Giver midlertidigt medlemskab.';

  @override
  String get auditLogOptionPermanentMembership => 'Giver permanent medlemskab.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Se og administrer alle webhooks, der er konfigureret i dit fællesskab.';

  @override
  String get guildSettingsWebhooksEmpty => 'Ingen webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Dette community har ingen webhooks endnu. Gå til $channelSettingsPath for at oprette en.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Du skal have tilladelsen \"$permission\" for at se og redigere webhooks for dette community.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Kunne ikke indlæse webhooks';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Der opstod en fejl under indlæsning af webhooks. Prøv igen.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks opdateret';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Kunne ikke opdatere webhooks';

  @override
  String get guildSettingsUnknownChannel => 'Ukendt kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL kopieret til udklipsholder';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Vis dit fællesskab i Udforsk, så andre kan finde det og blive medlem.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Ikke nok medlemmer';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmer',
      one: '$count medlem',
    );
    return 'Dit fællesskab skal have mindst $_temp0, før det kan vises i Udforsk.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Afventer';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Godkendt';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Afvist';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Fjernet';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Årsag: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Dit fællesskab vises i Udforsk. Du kan opdatere oplysningerne herunder eller trække det tilbage for at fjerne det.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Din ansøgning afventer gennemgang. Du kan stadig opdatere oplysningerne om dit fællesskab eller trække ansøgningen tilbage.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Vælg den kategori, der bedst beskriver dit fællesskab. Du kan ændre dette når som helst.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Primært sprog';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Det sprog, de fleste i dit fællesskab taler. Det bruges til at filtrere resultater i Udforsk.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Beskrivelse';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Beskriv, hvad dit fællesskab handler om';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'En beskrivelse er påkrævet.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Beskrivelsen skal være mindst $minLength tegn.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Beskeden må højst være på $maxLength tegn.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Brugerdefinerede tags';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Op til $maxTags tags hjælper folk med at finde dit fællesskab. De vises, når folk søger i Udforsk.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Tilføj et tag, og tryk på Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Tilføj';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Fjern tagget $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Kunne ikke tilføje tag';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tags skal være på 2 til $maxLength tegn og alfanumeriske.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Du kan kun tilføje op til $maxTags tags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Anvend';

  @override
  String get guildSettingsDiscoverySave => 'Gem';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Træk tilbage';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Ansøgning til Udforsk sendt';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Oplysninger i Udforsk opdateret';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Ansøgning til Udforsk trukket tilbage';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Kunne ikke trække ansøgning tilbage';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Prøv igen om et øjeblik.';

  @override
  String get guildSettingsMembersSearchHint => 'Søg efter brugernavn eller id';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count medlemmer';
  }

  @override
  String get guildMembersRecentTitle => 'Nye medlemmer';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Viser $displayedCount af $totalCount medlemmer i alt';
  }

  @override
  String get guildMembersSort => 'Sortér';

  @override
  String get guildSettingsMembersSortNewest => 'Nyeste først';

  @override
  String get guildMembersSortOldest => 'Ældste først';

  @override
  String get guildMembersColumnName => 'Navn';

  @override
  String get guildMembersColumnMemberSince => 'Medlem siden';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Blev medlem af $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Sådan blev du medlem';

  @override
  String get guildMembersColumnRoles => 'Roller';

  @override
  String get guildMembersFilterMemberSince =>
      'Filtrer efter dato for medlemskab';

  @override
  String get guildMembersFilterJoinedProduct => 'Filtrer efter oprettelsesdato';

  @override
  String get guildMembersFilterJoinMethod => 'Filtrer efter tilmeldingsmetode';

  @override
  String get guildMembersFilterRoles => 'Filtrer efter roller';

  @override
  String get guildMembersFilterAll => 'Alle';

  @override
  String get guildMembersFilterPast1Hour => 'Seneste time';

  @override
  String get guildMembersFilterPast24Hours => 'Seneste 24 timer';

  @override
  String get guildMembersFilterPast7Days => 'Seneste 7 dage';

  @override
  String get guildMembersFilterPast2Weeks => 'Seneste 2 uger';

  @override
  String get guildMembersFilterPast3Weeks => 'Seneste 3 uger';

  @override
  String get guildMembersFilterPast4Weeks => 'Seneste 4 uger';

  @override
  String get guildMembersFilterPast3Months => 'Seneste 3 måneder';

  @override
  String get guildMembersFilterCustomRange => 'Brugerdefineret interval...';

  @override
  String get guildMembersDateRangeTitle => 'Brugerdefineret datointerval';

  @override
  String get guildMembersDateAfter => 'Efter dato';

  @override
  String get guildMembersDateBefore => 'Før dato';

  @override
  String get guildMembersClearAll => 'Ryd alle';

  @override
  String get guildMembersRowsPerPage => 'Rækker pr. side';

  @override
  String get guildMembersEmptySearch => 'Ingen matcher den søgning.';

  @override
  String get guildMembersLoadError =>
      'Der opstod en fejl under indlæsning af medlemmer. Prøv igen senere.';

  @override
  String get guildMembersIndexing => 'Indekserer medlemmer…';

  @override
  String get guildMembersJoinSourceCreator => 'Fællesskabets skaber';

  @override
  String get guildMembersJoinSourceInvite => 'Inviter';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Inviter ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Inviteret af $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl =>
      'Brugerdefineret invitationslink';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bot-invitation';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Platformadministrator';

  @override
  String get guildMembersJoinSourceDiscovery => 'Udforsk';

  @override
  String get guildMembersJoinMethodUnknown => 'Ukendt';

  @override
  String get guildMembersCommunityOwner => 'Fællesskabsejer';

  @override
  String get guildMembersViewAllRoles => 'Se alle roller';

  @override
  String get guildMembersJoinedJustNow => 'Lige nu';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter siden',
      one: '1 minut siden',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gange siden',
      one: '1 time siden',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Medlemmer';

  @override
  String get guildSettingsInvitesTitle => 'Invitationer';

  @override
  String get guildSettingsInvitesDescription =>
      'Se alle invitationer til dette fællesskab. For at oprette en ny invitation skal du gå til en kanal og bruge invitationsknappen.';

  @override
  String get guildSettingsInvitesEmpty => 'Ingen invitationslinks';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Dette fællesskab har ingen invitationslinks endnu. Gå til en kanal, og opret en invitation for at invitere folk.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Kunne ikke indlæse invitationer';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Der opstod en fejl under indlæsning af invitationerne. Prøv igen.';

  @override
  String get guildSettingsInvitesTryAgain => 'Prøv igen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Vis oprettelsesdato i stedet for udløbsdato';

  @override
  String get guildSettingsInvitesPauseInvites => 'Sæt invitationer på pause';

  @override
  String get guildSettingsInvitesEnableInvites => 'Slå invitationer til';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Sæt invitationer på pause for dette fællesskab';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Slå invitationer til for dette fællesskab';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Sæt invitationer på pause? Nye brugere kan ikke blive medlem via invitationslinks, før du aktiverer dem igen. Eksisterende medlemmer påvirkes ikke.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Aktiver invitationer? Brugere vil igen kunne deltage i dette fællesskab via invitationslinks.';

  @override
  String get guildSettingsInvitesPause => 'Sæt på pause';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Invitationer er sat på pause for dette fællesskab.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Invitationer er sat på pause, fordi $productName har registreret et muligt raid. Nye brugere kan ikke blive medlem lige nu.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Inviteret af:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kode:';

  @override
  String get guildSettingsInvitesLabelUses => 'Anvendelser:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Oprettet:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Udløber:';

  @override
  String get guildSettingsInvitesUnknown => 'Ukendt';

  @override
  String get guildSettingsInvitesNoCategory => 'Ingen kategori';

  @override
  String get guildSettingsInvitesExpired => 'Udløbet';

  @override
  String get guildSettingsInvitesNever => 'Aldrig';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopiér invitationslink';

  @override
  String get guildSettingsInvitesRevoke => 'Træk invitation tilbage';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Kunne ikke tilbagekalde invitation';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Linket fungerer muligvis stadig. Prøv igen om et øjeblik.';

  @override
  String get guildSettingsBansDescription =>
      'Se og administrer udelukkede brugere.';

  @override
  String get guildSettingsBansSearchHint => 'Søg i udelukkelser';

  @override
  String get guildSettingsBansEmpty => 'Ingen udelukkede brugere.';

  @override
  String get guildSettingsBanExpiresLabel => 'Udløber';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Ingen udelukkelser fundet, der matcher din søgning.';

  @override
  String get guildSettingsBanDetailsTitle => 'Oplysninger om udelukkelse';

  @override
  String get guildSettingsBanViewDetails => 'Se detaljer';

  @override
  String get guildSettingsBannedOn => 'Udelukket den';

  @override
  String get guildSettingsBannedBy => 'Udelukket af';

  @override
  String get guildSettingsRevokeBanTitle => 'Ophæv udelukkelse';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Er du sikker på, at du vil ophæve udelukkelsen for $displayName? De vil kunne genindtræde i fællesskabet.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Udelukkelse ophævet for $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Fællesskabsindstillinger';

  @override
  String get guildSettingsDeleteCommunity => 'Slet fællesskab';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Er du sikker på, at du vil slette dette fællesskab? Denne handling kan ikke fortrydes. Alle kanaler, beskeder og indstillinger slettes permanent.';

  @override
  String get guildSettingsCommunityDeleted => 'Fællesskab slettet';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Kunne ikke slette dette fællesskab';

  @override
  String get guildSettingsCategoryExpressions => 'Udtryk';

  @override
  String get guildSettingsCategoryCommunity => 'Fællesskab';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrationer';

  @override
  String get guildSettingsCategoryPeople => 'Personer';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Visuel identitet';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Opdater dit ikon, navn, banner og invitationsbaggrund';

  @override
  String get guildSettingsOverviewBannerUpload => 'Upload banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Indstillinger for inaktivitet';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Konfigurer AFK-kanal og timeout';

  @override
  String get guildSettingsOverviewSystemTitle => 'System og velkomst';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Vælg destination for system- og velkomstbeskeder';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Standardnotifikationer';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Fællesskaber med over 250 personer tvinges til indstillingen \"kun omtaler\". Din oprindelige indstilling bevares og gendannes, hvis fællesskabet falder til under 250 medlemmer.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Tillad fleksible navne på tekstkanaler';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Skjul fællesskabsejerens krone';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Frakoblet banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Viser banneret i sin egen sektion under fællesskabsoverskriften.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Upload ikon';

  @override
  String get guildSettingsOverviewRemoveImage => 'Fjern';

  @override
  String get guildSettingsOverviewSplashTitle => 'Invitationsbaggrund';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Baggrund for chatindlejring';

  @override
  String get guildSettingsOverviewUploadBackground => 'Upload baggrund';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Intet fællesskabsbanner';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Ingen invitationsbaggrund';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Forhåndsvisning';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Se, hvordan din invitation ser ud for besøgende.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Navne på tekstkanaler';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Krone for fællesskabsejer';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Konfigurer, om kroneikonet vises ved siden af community-ejeren';

  @override
  String get guildSettingsSplashCardAlignment => 'Placering af kort';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centrer';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Venstre';

  @override
  String get guildSettingsSplashAlignmentRight => 'Højre';

  @override
  String get guildSettingsSplashAlignmentHint => 'Gælder kun på brede skærme.';

  @override
  String get permissionReadMessageHistory => 'Læs beskedhistorik';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Skift hvad brugere uden \"$permission\" kan se';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Brug en dedikeret modal til at indstille en dato for grænsen for beskedhistorik for medlemmer, der ikke har $permission-tilladelsen.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Åbn skæringsdato for beskedhistorik';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Skæringsdato for beskedhistorik';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Slå skæringsdato for beskedhistorik til';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Skæringsdato';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Medlemmer uden Læs beskedhistorik kan se beskeder sendt efter denne dato.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Skæringsdato for beskedhistorik opdateret';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Tillad store bogstaver og mellemrum i tekstkanalnavne. Når indstillingen er slået fra, må navnene kun indeholde små bogstaver, bindestreger og understregningstegn.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Skjuler kroneikonet ved siden af community-ejeren på alle overflader.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animerede ikoner kræver community-funktionen Animeret ikon.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animerede bannere kræver community-funktionen Animeret banner.';

  @override
  String get guildSettingsAfkChannel => 'AFK-/inaktivitetskanal';

  @override
  String get guildSettingsAfkChannelHint =>
      'Flyt medlemmer til denne kanal, når de er AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Ingen AFK-kanal';

  @override
  String get guildSettingsAfkTimeout => 'AFK-timeout';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minut';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minutter';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minutter';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minutter';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 time';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekunder';
  }

  @override
  String get guildSettingsSystemChannel => 'Destinationskanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Velkomst- og systembeskeder vises her.';

  @override
  String get guildSettingsNoSystemChannel => 'Ingen systemkanal';

  @override
  String get guildSettingsHideJoinMessages => 'Skjul beskeder om nye medlemmer';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Undertrykker join-beskeder i destinationskanalen.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Standardnotifikationsindstillinger';

  @override
  String get guildSettingsNotificationsAll => 'Alle beskeder';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Notificer om alle beskeder';

  @override
  String get guildSettingsNotificationsMentions => 'Kun omtaler';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Notificer kun om @-omtaler';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10MB. Minimum: 960×540px (16:9). Vises i invite-embeds i chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Indholdsfiltrering';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Scan automatisk beskeder for eksplicit indhold i kanaler, der ikke er markeret for indhold for voksne.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Fællesskaber i Udforsk skal scanne beskeder fra alle medlemmer. Du kan ikke ændre denne indstilling, mens dit fællesskab vises i Udforsk.';

  @override
  String get guildSettingsContentFilterOff => 'Fra';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Lad fællesskabet selv moderere';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Filtrer medlemmer uden roller';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Foreslået til de fleste fællesskaber';

  @override
  String get guildSettingsContentFilterAll => 'Filtrer alle';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maksimal beskyttelse af familievenlige fællesskaber';

  @override
  String get guildSettingsContentWarningToggle => 'Vis en indholdsadvarsel';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Viser en samtykkeprompt før indtastning i en kanal.';

  @override
  String get guildSettingsContentWarningText => 'Tilpasset advarselstekst';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Dette indeholder følsomt indhold.';

  @override
  String get guildSettingsModeration2faTitle => 'Krav om 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Kræv to-faktor-godkendelse for moderatorer, før de kan forbyde, sparke, timeout eller fjerne beskeder.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Kræv 2FA for moderatorhandlinger';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Slå 2FA til på din konto for at ændre denne indstilling';

  @override
  String get guildSettingsEmojiSearchHint => 'Søg efter emojis';

  @override
  String get guildSettingsEmojiUploadTitle => 'Upload emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emoji-pladser';

  @override
  String get guildSettingsEmojiDropZone => 'Træk og slip emoji-filer her';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Kunne ikke indlæse emojis. Prøv igen senere.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Ingen emojis fundet, der matcher din søgning.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Du har nået det maksimale antal emojis. Slet nogle eksisterende emojis for at gøre plads.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Emojinavne skal bestå af mindst 2 tegn og må indeholde bogstaver, tal og understregningstegn. Emojis skal fylde mindre end $maxSize. Statiske billeder skaleres til 128x128 pixels og komprimeres automatisk. Animerede emojis og SVG-filer skal overholde størrelsesgrænsen på forhånd.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Nogle emojis kunne ikke tilføjes';

  @override
  String get guildSettingsEmojiRenameTitle => 'Omdøb emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 tegn, bogstaver, tal, understreger.';

  @override
  String get guildSettingsEmojiColumnName => 'Navn';

  @override
  String get guildSettingsEmojiColumnUploader => 'Uploadet af';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Slet emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Slet :$name:? Kan ikke fortrydes.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Slet denne emoji fra lager og CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Emoji-navnet skal være på mindst 2 tegn';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Emojinavnet må højst være 32 tegn langt';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Ugyldigt emoji-navn';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Kunne ikke omdøbe denne emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Kunne ikke slette denne emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Tillad andre at klone dine emojis';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Når den er aktiveret, kan medlemmer af andre fællesskaber bruge genvejen \"Klon\" med ét klik i appen på dine tilpassede emojis. Dette forhindrer dem ikke i at gemme billedet og uploade det selv.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Tillad andre at klone dine klistermærker';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Når den er aktiveret, kan medlemmer af andre fællesskaber bruge genvejen \"Klon\" med ét klik i appen på dine tilpassede klistermærker. Dette forhindrer dem ikke i at gemme billedet og uploade det selv.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Kun medlemmer med \"$permission\"-tilladelsen kan ændre dette.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Kunne ikke opdatere kloning af emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Kunne ikke opdatere kloningsindstilling for klistermærker';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Ikke-animeret emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animeret emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Søg efter klistermærker';

  @override
  String get guildSettingsStickerSlotsTitle => 'Klistermærkepladser';

  @override
  String get guildSettingsStickerUploadTitle => 'Upload klistermærke';

  @override
  String get guildSettingsStickerDropZone =>
      'Træk og slip en klistermærkefil her (én ad gangen)';

  @override
  String get guildSettingsStickerDensity => 'Klistermærketæthed';

  @override
  String get guildSettingsStickerDensityCozy => 'Hyggelig';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Kunne ikke indlæse klistermærker';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Der opstod en fejl under indlæsning af klistermærkerne. Prøv igen.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Ingen klistermærker fundet, der matcher din søgning.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Du har nået det maksimale antal klistermærker. Slet nogle eksisterende klistermærker for at gøre plads.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Klistermærker gemmes i 320x320 pixels og skal være under $maxSize. Statiske billeder skaleres og komprimeres automatisk. Animerede klistermærker og SVG\'er skal allerede overholde grænsen.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Tilføj klistermærke';

  @override
  String get guildSettingsStickerEditTitle => 'Rediger klistermærke';

  @override
  String get guildSettingsStickerNameLabel => 'Navn';

  @override
  String get guildSettingsStickerNameHint => 'Mit fede klistermærke';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Beskrivelse';

  @override
  String get guildSettingsStickerDescriptionHint => 'Beskriv klistermærket';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tags ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tilføj et tag';

  @override
  String get guildSettingsStickerTagAdd => 'Tilføj';

  @override
  String get guildSettingsStickerNameRequired => 'Navn skal udfyldes';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Navnet skal være på mindst 2 tegn';

  @override
  String get guildSettingsStickerNameTooLong => 'Navnet må højst være 30 tegn';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Beskrivelsen må højst være 500 tegn';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Kunne ikke oprette dette klistermærke';

  @override
  String get guildSettingsStickerDeleteTitle => 'Slet klistermærke';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Slet \"$name\"? Kan ikke fortrydes.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Slet dette klistermærke fra lager og CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Kunne ikke slette dette klistermærke';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'For at oprette en webhook skal du åbne $channelSettingsPath. Du kan stadig redigere og organisere alle eksisterende webhooks her.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Udelukkede brugere';

  @override
  String get guildSettingsInvitesTableInviter => 'Inviteret af';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Kode';

  @override
  String get guildSettingsInvitesTableUses => 'Anvendelser';

  @override
  String get guildSettingsInvitesTableCreated => 'Oprettet';

  @override
  String get guildSettingsInvitesTableExpires => 'Udløber';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtrer efter bruger';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtrer efter handling';

  @override
  String get createDm => 'Opret direkte samtale';

  @override
  String get createGroupDm => 'Opret gruppe-DM';

  @override
  String get createDmNewMessage => 'Ny besked';

  @override
  String get createDmSelectFriends => 'Vælg venner';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Vælg venner at sende besked til.';

  @override
  String get createDmSearchFriends => 'Søg venner';

  @override
  String get createDmNoFriendsFound => 'Ingen venner fundet';

  @override
  String get createDmNoFriendsYet => 'Du har ingen venner endnu';

  @override
  String get createDmClaimToStartDms =>
      'Fuldfør oprettelsen af din konto for at starte direkte samtaler.';

  @override
  String get createDmVerifyToStartDms =>
      'Bekræft din e-mail for at starte private samtaler.';

  @override
  String get createDmVerifyYourEmail => 'Bekræft din e-mail';

  @override
  String get createDmNewGroup => 'Ny gruppe';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Opret en ny gruppe med $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Bekræft ny gruppe';

  @override
  String get createDmCreateNewGroup => 'Opret ny gruppe';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Fjern $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Du har allerede en gruppe med disse brugere. Vil du virkelig oprette en ny? Det er også helt fint!';

  @override
  String get createDmNoActivityYet => 'Ingen aktivitet endnu';

  @override
  String get createDmSomeUsersCantBeAdded => 'Nogle brugere kan ikke tilføjes';

  @override
  String get createDmCreateWithoutThem => 'Opret uden dem';

  @override
  String get createDmUnaddableIntro =>
      'Følgende personer kan ikke føjes til denne gruppe-DM:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Opret gruppechatten med de resterende $count modtager(e) og spring resten over?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Ingen tilbageværende modtagere at oprette en gruppe-DM med.';

  @override
  String get createDmUnaddableUserNotFound => 'Brugeren blev ikke fundet';

  @override
  String get createDmUnaddableBlocked =>
      'Du kan ikke sende beskeder til denne bruger';

  @override
  String get createDmUnaddableNotFriends => 'Ikke på din venneliste';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Kan ikke føjes til gruppe-DM\'er';

  @override
  String get dmListMessagesTitle => 'Beskeder';

  @override
  String get dmListDirectMessagesTitle => 'Direkte beskeder';

  @override
  String get dmListFriendsButton => 'Venner';

  @override
  String get keybindsSearchShortcuts => 'Søg genveje';

  @override
  String get keybindSectionDefaults => 'Standard';

  @override
  String get keybindSectionMessages => 'Beskeder';

  @override
  String get keybindSectionNavigation => 'Navigation';

  @override
  String get keybindSectionDragAndDrop => 'Træk og slip';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Lyd og video';

  @override
  String get keybindSectionMisc => 'Diverse';

  @override
  String get keybindActionShowShortcutsList => 'Vis liste over tastaturgenveje';

  @override
  String get keybindActionCopyText => 'Kopiér tekst';

  @override
  String get keybindActionMarkUnread => 'Markér som ulæst';

  @override
  String get keybindActionFocusTextarea => 'Fokuser tekstfelt';

  @override
  String get keybindActionSwitchCommunities => 'Skift mellem fællesskaber';

  @override
  String get keybindActionSwitchChannels => 'Skift kanal';

  @override
  String get keybindActionHistoryBack =>
      'Gå tilbage i historikken for viste kanaler';

  @override
  String get keybindActionHistoryForward =>
      'Gå frem i historikken for viste kanaler';

  @override
  String get keybindActionJumpUnreadChannels => 'Skift mellem ulæste kanaler';

  @override
  String get keybindActionJumpMentionChannels =>
      'Skift mellem ulæste kanaler med omtaler';

  @override
  String get keybindActionJumpCurrentCall => 'Gå til det aktuelle opkald';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Skift mellem seneste fællesskab og direkte beskeder';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Skift til forrige fællesskab eller direkte beskeder';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Skift til næste fællesskab eller direkte beskeder';

  @override
  String get keybindActionGoToDms => 'Gå til direkte beskeder';

  @override
  String get keybindActionGoToFirstCommunity => 'Gå til første fællesskab';

  @override
  String get keybindActionGoToSecondCommunity => 'Gå til andet fællesskab';

  @override
  String get keybindActionGoToThirdCommunity => 'Gå til tredje fællesskab';

  @override
  String get keybindActionGoToFourthCommunity => 'Gå til fjerde fællesskab';

  @override
  String get keybindActionGoToFifthCommunity => 'Gå til femte fællesskab';

  @override
  String get keybindActionGoToSixthCommunity => 'Gå til sjette fællesskab';

  @override
  String get keybindActionGoToSeventhCommunity => 'Gå til syvende fællesskab';

  @override
  String get keybindActionGoToEighthCommunity => 'Gå til ottende fællesskab';

  @override
  String get keybindActionToggleQuickSwitcher => 'Åbn/luk hurtigskifter';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Opret eller tilmeld dig et fællesskab';

  @override
  String get keybindActionStartDragAndDrop => 'Start træk og slip';

  @override
  String get keybindActionMove => 'Flyt';

  @override
  String get keybindActionDropItem => 'Slip element';

  @override
  String get keybindActionCancel => 'Annuller';

  @override
  String get keybindActionMarkCommunityRead => 'Markér fællesskab som læst';

  @override
  String get keybindActionMarkChannelRead => 'Markér kanal som læst';

  @override
  String get keybindActionStartGroupDm => 'Start en gruppesamtale';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Vis/skjul fastgjorte beskeder';

  @override
  String get keybindActionToggleInbox => 'Åbn/luk indbakken';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Markér den øverste kanal i indbakken som læst';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Markér alle kanaler i indbakken som læst';

  @override
  String get keybindActionToggleMemberList =>
      'Vis/skjul medlemslisten eller talechatten';

  @override
  String get keybindActionToggleEmojiPicker => 'Åbn/luk emojivælgeren';

  @override
  String get keybindActionToggleGifPicker => 'Åbn/luk GIF-vælgeren';

  @override
  String get keybindActionToggleStickerPicker => 'Åbn/luk klistermærkevælgeren';

  @override
  String get keybindActionScrollChatUp => 'Rul chat op';

  @override
  String get keybindActionScrollChatDown => 'Rul chat ned';

  @override
  String get keybindActionJumpOldestUnread => 'Gå til den ældste ulæste besked';

  @override
  String get keybindActionFocusComposer => 'Fokuser tekstfeltet';

  @override
  String get keybindActionUploadFile => 'Upload en fil';

  @override
  String get keybindActionCopyChannelLink => 'Kopiér kanallink';

  @override
  String get keybindActionSendVoiceMessage => 'Send talebesked';

  @override
  String get keybindActionAnswerCall => 'Besvar det indgående opkald';

  @override
  String get keybindActionDeclineCall => 'Afvis indgående opkald';

  @override
  String get keybindActionStartDmCall =>
      'Start et opkald i en direkte besked eller gruppe';

  @override
  String get keybindActionToggleSoundboard => 'Åbn/luk soundboardet';

  @override
  String get keybindActionToggleCompactCallView =>
      'Udvid eller skjul kompakt opkaldsvisning';

  @override
  String get keybindActionPushToTalkPriority => 'Tryk for at tale (prioritet)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Prioritet for taleaktivitet';

  @override
  String get keybindActionOpenHelp => 'Åbn hjælp';

  @override
  String get keybindActionSearchMessages => 'Søg i beskeder';

  @override
  String get keybindActionOpenContextMenu => 'Åbn genvejsmenuen';

  @override
  String get keybindActionOpenSettings => 'Åbn dine indstillinger';

  @override
  String get keybindActionOpenThemeStudio =>
      'Åbn temastudiet i et separat vindue';

  @override
  String get keybindActionZoomIn => 'Zoom ind';

  @override
  String get keybindActionZoomOut => 'Zoom ud';

  @override
  String get keybindActionZoomReset => 'Nulstil zoom';

  @override
  String get clipboardPasteFailed =>
      'Kunne ikke indsætte. Udklipsholderen var tom eller blokeret for denne app.';

  @override
  String get homeQuickActionDms => 'Beskeder';

  @override
  String get assistantNeedsLogin => 'Åbn Fluxer, og log ind først.';

  @override
  String get assistantNotInVoice => 'Du er ikke i et opkald.';

  @override
  String get assistantNotFound => 'Fluxer kunne ikke finde det.';

  @override
  String get assistantDmsDisabled =>
      'Direkte beskeder er deaktiveret på denne instans.';

  @override
  String get assistantFailed => 'Fluxer kunne ikke udføre det.';

  @override
  String get assistantOkMuted => 'Mikrofonen er slået fra.';

  @override
  String get assistantOkUnmuted => 'Mikrofonen er slået til.';

  @override
  String get assistantOkLeftVoice => 'Forlod stemmekanalen.';

  @override
  String get assistantOkJoinedVoice => 'Går ind i stemmekanalen.';

  @override
  String get assistantOkStartedCall => 'Starter opkaldet.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status sat til $status.';
  }

  @override
  String get assistantOkOpened => 'Åbner Fluxer.';

  @override
  String get assistantOkMessageSent => 'Besked sendt.';

  @override
  String get assistantOkCustomStatusSet => 'Tilpasset status opdateret.';

  @override
  String get assistantOkCustomStatusCleared => 'Tilpasset status ryddet.';

  @override
  String get guildNavbarAnnouncementChannel => 'Annonceringskanal';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Send opdateringer, som andre fællesskaber kan følge i deres egne kanaler';

  @override
  String get channelDetailsAnnouncementChannel => 'Annonceringskanal';

  @override
  String get channelSettingsAnnouncementChannel => 'Annonceringskanal';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Giver andre fællesskaber mulighed for at følge denne kanal og få kopier af det, du udgiver.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Stop med at være en annonceringskanal?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanaler følger denne kanal. Hvis du konverterer den til en tekstkanal, holder de kanaler op med at følge den.',
      one:
          '1 kanal følger denne kanal. Hvis du konverterer den til en tekstkanal, holder den kanal op med at følge den.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Hvis du konverterer denne kanal til en tekstkanal, holder alle kanaler, der følger den, op med at følge den.';

  @override
  String get channelSettingsConvertChannel => 'Konverter';

  @override
  String get channelSettingsConvertFailed =>
      'Kunne ikke konvertere denne kanal';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Andre kanaler følger stadig denne kanal. Fjern dem, før du konverterer den.';

  @override
  String get channelMenuFollow => 'Følg kanal';

  @override
  String get channelFollowTitle => 'Følg denne kanal';

  @override
  String get channelFollowBody =>
      'Vælg, hvor de udgivne beskeder skal sendes hen. Du kan til enhver tid stoppe med at følge under Fællesskabsindstillinger → Webhooks.';

  @override
  String get channelFollowCommunity => 'Fællesskab';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Dette er en aldersbegrænset kanal. Opdateringer kan kun sendes til aldersbegrænsede kanaler.';

  @override
  String get channelFollowContentWarning =>
      'Denne kanal har en indholdsadvarsel. Opdateringer kan kun sendes til kanaler med en indholdsadvarsel eller en aldersbegrænsning.';

  @override
  String get channelFollowHiddenHint =>
      'Fællesskaber og kanaler, hvor du ikke kan administrere webhooks, er skjult.';

  @override
  String get channelFollowEmpty =>
      'Du kan ikke administrere webhooks i noget fællesskab. Bed en administrator om at følge denne kanal.';

  @override
  String get channelFollowSubmit => 'Følg';

  @override
  String get channelFollowFailed => 'Kunne ikke følge denne kanal.';

  @override
  String get channelFollowSuccessTitle => 'Opdateringer er på vej!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Beskeder, der er udgivet i $sourceName, vises i #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Forstået!';

  @override
  String get channelFollowBarrier =>
      'Følg denne kanal for at få disse annonceringer i en kanal, du vælger.';

  @override
  String get channelHeaderFollow => 'Følg kanal';

  @override
  String get chatMessagePublish => 'Udgiv';

  @override
  String get chatMessagePublished => 'Udgivet';

  @override
  String get chatMessagePublishConfirmTitle => 'Udgiv besked?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Dette sender en kopi til alle kanaler, der følger denne.';

  @override
  String get chatMessagePublishedToast => 'Besked udgivet';

  @override
  String get chatMessageAlreadyPublished => 'Denne besked er allerede udgivet.';

  @override
  String get chatMessagePublishFailedTitle => 'Kunne ikke udgive denne besked';

  @override
  String get chatMessagePublishFailedBody =>
      'Der opstod en fejl. Prøv igen om et øjeblik.';

  @override
  String get chatMessagePublishLimitTitle => 'Lidt langsommere';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Du kan udgive igen om $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Du udgiver for hurtigt. Prøv igen om et øjeblik.';

  @override
  String get chatMessageDeletePublished =>
      'Dette fjerner også de kopier, der blev sendt til kanaler, der følger denne.';

  @override
  String get chatMessageEditPublishedTitle => 'Rediger udgivet besked?';

  @override
  String get chatMessageEditPublishedBody =>
      'Dette opdaterer de kopier, der blev sendt til kanaler, der følger denne.';

  @override
  String get chatMessageEditPublishedSave => 'Gem';

  @override
  String get chatMessageEditLimitTitle => 'Lidt langsommere';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Du kan redigere denne udgivne besked igen om $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Du redigerer denne udgivne besked for hurtigt. Prøv igen om et øjeblik.';

  @override
  String get chatMessageOriginalDeleted => '[Oprindelig besked slettet]';

  @override
  String get userTagCommunity => 'Fællesskab';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username fik denne kanal til at følge $source. Beskeder, der udgives der, vises her.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username fik denne kanal til at følge $source.';
  }

  @override
  String get publishNudgeNotSent => 'Ikke sendt til følgere endnu.';

  @override
  String get publishNudgeHideForever => 'Vis ikke igen';

  @override
  String get publishNudgeDismiss => 'Luk';

  @override
  String get channelSettingsFollowedChannels => 'Fulgte kanaler';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Annonceringskanaler, som denne kanal følger. Stop med at følge for ikke længere at modtage kopier.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Annonceringskanaler, der følges af kanaler i dette fællesskab.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Fra $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Opdateringer er sat på pause, fordi kildekanalen ikke længere er tilgængelig.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Stop med at følge $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Denne kanal stopper med at modtage kopier fra den annonceringskanal.';

  @override
  String get channelSettingsUnfollow => 'Stop med at følge';

  @override
  String get crosspostCommunityTitle => 'Fællesskab';

  @override
  String get crosspostGoToCommunity => 'Gå til fællesskab';

  @override
  String get crosspostJoinCommunity => 'Deltag i fællesskabet';

  @override
  String get crosspostSourceFailed =>
      'Kunne ikke indlæse dette fællesskab. Prøv igen om et øjeblik.';

  @override
  String crosspostMembers(int count) {
    return '$count medlemmer';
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
      other: '$count minutter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekunder',
      one: '1 sekund',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Kanaltype understøttes ikke';

  @override
  String get channelUnsupportedBody =>
      'Denne version af appen understøtter ikke denne kanaltype.';

  @override
  String get channelDetailsUnsupportedChannel => 'Kanal understøttes ikke';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Opslag organiseret efter emne og tags';

  @override
  String get forumChannelTypeMedia => 'Medier';

  @override
  String get forumChannelTypeMediaDescription =>
      'Opslag bygget op omkring billeder og videoer';

  @override
  String get forumNewPost => 'Nyt opslag';

  @override
  String get forumNewMediaPost => 'Nyt medieopslag';

  @override
  String get forumSearchPosts => 'Søg i opslag';

  @override
  String get forumViewOptions => 'Sortering og visning';

  @override
  String get forumSearchIndexing =>
      'Søgning bliver stadig klargjort for dette fællesskab. Opslag vises her, så snart den er klar.';

  @override
  String get forumNoPosts => 'Der er ingen opslag endnu';

  @override
  String get forumNoPostsHint => 'Vær den første til at starte en samtale her.';

  @override
  String get forumNoSearchResults => 'Ingen opslag matcher din søgning';

  @override
  String get forumNoSearchResultsHint =>
      'Prøv andre ord, eller fjern tagfilteret.';

  @override
  String get forumCreateFirstPost => 'Opret det første opslag';

  @override
  String get forumOlderPosts => 'Ældre opslag';

  @override
  String get forumPostsLoadFailed => 'Opslagene kunne ikke indlæses.';

  @override
  String get forumRetry => 'Prøv igen';

  @override
  String get forumPostPinned => 'Fastgjort';

  @override
  String get forumPostLocked => 'Låst';

  @override
  String get forumPostArchived => 'Arkiveret';

  @override
  String get forumPostNewBadge => 'Ny';

  @override
  String get forumPostStarterDeleted => 'Den oprindelige besked blev slettet.';

  @override
  String get forumPostBlockedAuthor => 'Opslag fra en, du har blokeret';

  @override
  String get threadBlockedAuthor => 'Tråd fra en, du har blokeret';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nye beskeder',
      one: '$count ny besked',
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
  String get forumPostReact => 'Tilføj standardreaktionen';

  @override
  String get forumOpenPost => 'Åbn opslag';

  @override
  String get forumEditTags => 'Rediger tags';

  @override
  String get forumSaveTags => 'Gem tags';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vælg op til $count tags.',
      one: 'Vælg op til 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Fastgør opslag';

  @override
  String get forumUnpinPost => 'Fjern fastgørelse af opslag';

  @override
  String get forumMarkPostRead => 'Markér som læst';

  @override
  String get forumReportPost => 'Anmeld opslag';

  @override
  String get forumCopyPostLink => 'Kopiér link';

  @override
  String get forumPostGuidelines => 'Retningslinjer for opslag';

  @override
  String get forumGuidelinesPlaceholder =>
      'Fortæl folk, hvad de skal skrive her, og hvordan de skal gøre det.';

  @override
  String get forumPostTitle => 'Titel';

  @override
  String get forumPostMessage => 'Besked';

  @override
  String get forumPostMessagePlaceholder =>
      'Skriv den første besked i dit opslag';

  @override
  String get forumPostMediaPlaceholder => 'Tilføj en billedtekst';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (påkrævet)';

  @override
  String get forumPostAddMedia => 'Tilføj medie';

  @override
  String get forumPostAddFile => 'Tilføj fil';

  @override
  String get forumPostRemoveAttachment => 'Fjern vedhæftet fil';

  @override
  String get forumPostSubmit => 'Send';

  @override
  String get forumPostTitleRequired => 'Giv dit opslag en titel.';

  @override
  String get forumPostMediaRequired =>
      'Tilføj mindst ét billede eller én video for at skrive her.';

  @override
  String get forumPostContentRequired =>
      'Skriv en besked, eller tilføj en fil.';

  @override
  String get forumSortLatestActivity => 'Senest aktiv';

  @override
  String get forumSortCreationTime => 'Oprettelsesdato';

  @override
  String get forumLayoutList => 'Listevisning';

  @override
  String get forumLayoutGallery => 'Gallerivisning';

  @override
  String get forumNewPostsUnread => 'Vis nye opslag som ulæste';

  @override
  String get forumNewPostsUnreadDescription =>
      'Markér denne kanal som ulæst, når nogen opretter et opslag.';

  @override
  String get forumPostSlowmode => 'Langsom tilstand for opslag';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Ventetid mellem oprettelse af opslag. \"$bypassSlowmodePermissionLabel\" kan omgå den.';
  }

  @override
  String get forumMessageSlowmode => 'Langsom tilstand for beskeder i opslag';

  @override
  String get forumMessageSlowmodeDescription =>
      'Langsom tilstand, der gælder for beskeder i nye opslag.';

  @override
  String get forumDefaultAutoArchive => 'Skjul efter inaktivitet';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nye opslag arkiveres efter så lang tid uden aktivitet.';

  @override
  String get forumDefaultReaction => 'Standardreaktion';

  @override
  String get forumSetDefaultReaction => 'Vælg en emoji';

  @override
  String get forumChangeDefaultReaction => 'Skift';

  @override
  String get forumRemoveDefaultReaction => 'Fjern';

  @override
  String get forumDefaultSortOrder => 'Standardsortering';

  @override
  String get forumDefaultLayout => 'Standardlayout';

  @override
  String get forumTagMatchSetting => 'Tagfilter';

  @override
  String get forumTagMatchSome => 'Match et af de valgte tags';

  @override
  String get forumTagMatchAll => 'Match alle valgte tags';

  @override
  String get forumRequireTag => 'Kræv tags';

  @override
  String get forumRequireTagDescription =>
      'Folk skal vælge mindst ét tag, når de opretter et opslag.';

  @override
  String get forumHideMediaDownloads => 'Skjul downloadmuligheder for medier';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Skjul download, åbn i browser og kopiér link for billeder og videoer i opslag.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tags hjælper folk med at finde og filtrere opslag. Kun moderatorer kan anvende modererede tags.';

  @override
  String get forumCreateTag => 'Opret tag';

  @override
  String get forumEditTag => 'Rediger tag';

  @override
  String get forumSaveTag => 'Gem tag';

  @override
  String get forumDeleteTag => 'Slet tag';

  @override
  String get forumTagName => 'Navn på tag';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Fjern emoji';

  @override
  String get forumTagModerated => 'Kun moderatorer kan anvende';

  @override
  String get forumTagModeratedDescription =>
      'Kun medlemmer, der kan administrere tråde, kan anvende eller fjerne dette tag.';

  @override
  String get forumTagModeratedBadge => 'Modereret';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kan skrive igen om $seconds sekunder.',
      one: 'Du kan skrive igen om 1 sekund.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Start i P2P-tilstand?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Lyd og video sendes direkte mellem deltagerne med lavere forsinkelse. Andre deltagere kan se din IP-adresse. Op til $maxParticipants personer kan deltage. Den, der ikke kan oprette direkte forbindelse, kan ikke deltage, før nogen skifter til et almindeligt opkald.';
  }

  @override
  String get voiceP2pStartConfirm => 'Start i P2P-tilstand';

  @override
  String get voiceP2pStartStandard => 'Start almindeligt opkald';

  @override
  String get voiceP2pJoinTitle => 'Vil du deltage i et P2P-opkald?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Dette opkald forbinder deltagerne direkte. Andre deltagere kan se din IP-adresse. Op til $maxParticipants personer kan deltage. Hvis du ikke kan oprette direkte forbindelse, kan du ikke deltage, før nogen skifter til et almindeligt opkald.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Denne kanal tillader kun P2P-opkald. Deltagerne forbindes direkte og kan se din IP-adresse. Op til $maxParticipants personer kan deltage. Hvis du ikke kan oprette direkte forbindelse, kan du ikke deltage.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Deltag';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Spørg ikke igen, accepter altid';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Accepter altid at deltage i P2P-opkald';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Deltag i P2P-opkald uden at blive spurgt. Andre deltagere kan se din IP-adresse.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Direkte forbindelse. Medier er krypteret mellem deltagere.';

  @override
  String get voiceP2pSwitchToStandard => 'Skift til almindeligt opkald';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Alle i opkaldet flyttes til et almindeligt opkald via serveren.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Der kunne ikke oprettes en direkte forbindelse. Forlad opkaldet, eller skift alle til et almindeligt opkald.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-opkald er ikke tilgængelige lige nu.';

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
      'Dette er et P2P-opkald, og du skal acceptere det for at deltage.';

  @override
  String get voiceChannelFullError => 'Dette opkald er fuldt.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Skærmdeling fra denne enhed er ikke tilgængelig i P2P-opkald.';

  @override
  String get channelMenuJoinP2p => 'Start P2P-opkald';

  @override
  String get channelSettingsRtcP2pLabel => 'Kun P2P-opkald';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Deltagerne forbindes direkte og kan se hinandens IP-adresser. Alle skal acceptere, før de deltager. Op til $maxParticipants personer kan deltage.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Kan ikke oprette direkte forbindelse til $name';
  }

  @override
  String get favoritesRenameCategory => 'Omdøb kategori';

  @override
  String get friendAcceptFailedTitle => 'Kunne ikke acceptere venneanmodning';

  @override
  String get friendAcceptUnavailable =>
      'Den venneanmodning er ikke længere tilgængelig. Opdater og prøv igen.';

  @override
  String get friendAcceptClaimToAccept =>
      'Fuldfør oprettelsen af din konto for at acceptere venneanmodninger.';

  @override
  String get friendAcceptFailedMessage =>
      'Kunne ikke acceptere venneanmodningen. Prøv igen.';

  @override
  String get friendCancelFailedTitle => 'Kunne ikke annullere venneanmodning';

  @override
  String get friendIgnoreFailedTitle => 'Kunne ikke ignorere venneanmodning';

  @override
  String get friendIgnoreFailedMessage =>
      'Kunne ikke ignorere venneanmodningen. Prøv igen.';

  @override
  String get friendRemoveFailedTitle => 'Kunne ikke fjerne ven';

  @override
  String get friendRemoveFailedMessage =>
      'Kunne ikke fjerne denne ven. Prøv igen.';

  @override
  String get userBlockFailedTitle => 'Kunne ikke blokere bruger';

  @override
  String get userBlockSystemAccount => 'Denne konto kan ikke blokeres.';

  @override
  String get userBlockFailedMessage =>
      'Kunne ikke blokere denne bruger. Prøv igen.';

  @override
  String get userUnblockFailedTitle => 'Kunne ikke fjerne blokering af bruger';

  @override
  String get userUnblockFailedMessage =>
      'Kunne ikke fjerne blokering af denne bruger. Prøv igen.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Annuller din venneanmodning til $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Der opstod en fejl';

  @override
  String get errorUnexpectedTryAgain =>
      'Der opstod en uventet fejl. Prøv igen.';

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
  String get errorMessagingPausedTitle => 'Beskeder er sat på pause';

  @override
  String get errorMessagingPausedMessage =>
      'Beskeder er sat på pause på din konto. Tjek din e-mail for et hurtigt trin, så du kan fortsætte.';

  @override
  String get errorFeatureDisabledTitle =>
      'Funktionen er midlertidigt deaktiveret';

  @override
  String get errorFeatureDisabledMessage =>
      'Denne funktion er sat på pause. Prøv igen senere.';

  @override
  String get dmErrorStartConversationTitle => 'Kunne ikke starte denne samtale';

  @override
  String get dmErrorCannotMessageMessage =>
      'Vedkommende accepterer muligvis ikke beskeder fra dig, eller I er ikke længere i samme fællesskab.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Denne bruger findes ikke længere. Opdater, og prøv igen.';

  @override
  String get dmErrorClaimMessage =>
      'Du skal fuldføre oprettelsen af din konto, før du kan sende en direkte besked.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Du skal bekræfte din e-mailadresse, før du kan sende en direkte besked.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Denne gruppe har for mange personer';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Du har tilføjet flere personer, end en gruppe-DM tillader. Fjern et par stykker, og prøv igen.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Du har nået grænsen for gruppe-DM\'er';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Du eller en person, du tilføjer, har allerede det maksimale antal gruppe-DM\'er åbne. Forlad en og prøv igen.';

  @override
  String get groupDmAddFailedTitle => 'Kunne ikke tilføje til gruppen';

  @override
  String get groupDmInviteFailedTitle => 'Kunne ikke oprette invitationslink';

  @override
  String get dmCloseFailedTitle => 'Kunne ikke lukke den direkte samtale';

  @override
  String get groupDmLeaveFailedTitle => 'Kunne ikke forlade gruppe';

  @override
  String get inviteJoinFailedTitle => 'Kunne ikke deltage i fællesskabet';

  @override
  String get inviteErrorPausedMessage =>
      'Administratorer har sat invitationer på pause – du kan ikke deltage lige nu.';

  @override
  String get inviteErrorAtCapacityTitle => 'Fællesskabet er fyldt op';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Dette fællesskab har nået sin maksimale medlemsgrænse og accepterer ikke nye medlemmer i øjeblikket.';

  @override
  String get inviteErrorPresenceTitle => 'Gateway-forbindelse påkrævet';

  @override
  String get inviteErrorPresenceMessage =>
      'Midlertidige invitationer kræver en liveforbindelse. Tjek din forbindelse, og prøv igen.';

  @override
  String get inviteErrorBannedTitle => 'Du er blevet udelukket';

  @override
  String get inviteErrorBannedMessage =>
      'Du er blevet udelukket fra dette fællesskab og kan ikke deltage.';

  @override
  String get inviteErrorIpBannedTitle => 'Din IP-adresse er udelukket';

  @override
  String get inviteErrorIpBannedMessage =>
      'Din IP-adresse er udelukket fra dette fællesskab, og du kan ikke deltage.';

  @override
  String get inviteErrorClaimTitle => 'Kontobekræftelse påkrævet';

  @override
  String get inviteErrorClaimMessage =>
      'Tilføj først en e-mailadresse og en adgangskode til din konto.';

  @override
  String get leaveCommunityFailedTitle => 'Kunne ikke forlade fællesskabet';

  @override
  String get leaveCommunityFailedMessage =>
      'Kunne ikke forlade fællesskabet lige nu. Prøv igen om et øjeblik.';

  @override
  String get chatSendFailedTitle => 'Din besked blev ikke sendt';

  @override
  String get chatSendFailedMessage => 'Prøv at sende din besked igen.';

  @override
  String get chatSendTooQuickTitle => 'Du sender beskeder for hurtigt';

  @override
  String get chatRateLimitedMessage =>
      'Sæt farten ned – vent et øjeblik, før du prøver igen.';

  @override
  String get chatMatureContentTitle => 'Indhold for voksne er ikke tilladt';

  @override
  String get chatMatureContentGuildMessage =>
      'Denne kanal er ikke markeret til indhold for voksne. Indhold for voksne må kun sendes i kanaler, der er markeret til det. Bed en moderator om at ændre kanalen, hvis det er relevant.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Du eller personen, du skriver til, har valgt at blokere følsomt medieindhold i direkte beskeder. I kan begge ændre dette under $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Denne gruppe er ikke markeret til indhold for voksne. Gruppens ejer kan slå \"Indhold for voksne\" til i gruppens indstillinger, hvis alle i gruppen er 18 år eller ældre.';

  @override
  String get chatFileTooLargeTitle => 'Filstørrelsen er for stor';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'En eller flere af de filer, du prøver at uploade, overskrider den maksimale størrelsesgrænse på $maxSize pr. fil.';
  }

  @override
  String get chatHeavyTitle => 'Wow, den er tung';

  @override
  String get chatReactionsHeavyMessage =>
      'Dette er en tung besked. Nogle reaktioner skal fjernes, før du kan tilføje flere.';

  @override
  String get chatReactionTimedOut =>
      'Du kan ikke tilføje nye reaktioner, mens du har timeout.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '$count fil',
    );
    return 'Du kan kun uploade $_temp0 ad gangen. Prøv igen med færre filer.';
  }

  @override
  String get chatEditTooQuickTitle => 'Du redigerer beskeder for hurtigt';

  @override
  String get chatEditFailedMessage => 'Prøv at redigere din besked igen.';

  @override
  String get chatDeleteTooQuickTitle => 'Du sletter beskeder for hurtigt';

  @override
  String get chatDeleteTooQuickMessage =>
      'Vent et øjeblik, før du sletter flere beskeder.';

  @override
  String get chatDeleteFailedTitle => 'Beskeden kunne ikke slettes';

  @override
  String get chatDeleteFailedMessage => 'Prøv at slette beskeden igen.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Kunne ikke slette vedhæftet fil';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Prøv at slette den vedhæftede fil igen.';

  @override
  String get chatAltTextFailedTitle => 'Kunne ikke opdatere alternativ tekst';

  @override
  String get chatAltTextUnknownMessage => 'Denne besked findes ikke længere.';

  @override
  String get chatAltTextNoPermission => 'Du kan ikke redigere denne besked.';

  @override
  String get chatAltTextUnavailable =>
      'Redigering er midlertidigt utilgængelig. Prøv venligst igen senere.';

  @override
  String get chatAltTextFailedMessage =>
      'Kunne ikke opdatere den alternative tekst. Prøv igen.';

  @override
  String get chatPinFailedTitle => 'Kunne ikke fastgøre besked';

  @override
  String get chatUnpinFailedTitle =>
      'Kunne ikke fjerne fastgørelsen af beskeden';

  @override
  String get chatPinFailedMessage => 'Der opstod en fejl. Prøv igen senere.';

  @override
  String get chatPinBlockedMessage =>
      'Du kan ikke interagere med denne bruger lige nu.';

  @override
  String get bookmarkLimitTitle => 'Grænsen for gemte beskeder er nået';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemte beskeder',
      one: '$count gemt besked',
    );
    return 'Du har $_temp0. Fjern en for at tilføje en ny.';
  }

  @override
  String get errorContentBlockedTitle => 'Indhold blokeret';

  @override
  String get errorContentBlockedMessage =>
      'Din handling kunne ikke gennemføres, da den blev markeret af vores sikkerhedssystemer. Hvis du mener, at dette er en fejl, bedes du kontakte support.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Din handling kunne ikke gennemføres, da den blev markeret af vores sikkerhedssystemer. Hvis du mener, at dette er en fejl, bedes du kontakte administratorerne af denne instans.';

  @override
  String get channelDeletedToast => 'Kanal slettet';

  @override
  String get categoryDeletedToast => 'Kategori slettet';

  @override
  String get channelDeleteNoPermissionTitle => 'Du kan ikke slette dette';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Du har ikke tilladelse til at slette denne kanal.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Du har ikke tilladelse til at slette denne kategori.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Allerede slettet';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Denne kanal findes ikke længere. Den er muligvis allerede blevet slettet.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Denne kategori findes ikke længere. Den er muligvis allerede blevet slettet.';

  @override
  String get channelDeleteFailedChannelTitle => 'Kunne ikke slette denne kanal';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Kunne ikke slette denne kategori';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kunne ikke opdatere kanaltilladelser';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kunne ikke gemme kanalindstillinger';

  @override
  String get emojiSlotsFullTitle => 'Ingen ledige emoji-pladser';

  @override
  String get stickerSlotsFullTitle => 'Ingen ledige klistermærkepladser';

  @override
  String get emojiSomeFailedMessage =>
      'Gennemgå disse filer, og prøv igen med mindre eller enklere billeder.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emojinavne kan kun indeholde bogstaver, tal og understregninger.';

  @override
  String get emojiErrorGoneTitle => 'Denne emoji findes ikke længere';

  @override
  String get emojiRenameGoneMessage =>
      'Den er muligvis blevet slettet. Navnet blev gendannet til det, det var før.';

  @override
  String get emojiRenameNoPermissionTitle => 'Du kan ikke omdøbe denne emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Du har ikke tilladelse til at omdøbe denne emoji. Navnet blev gendannet til det oprindelige.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Vent venligst et øjeblik, og prøv at omdøbe igen.';

  @override
  String get emojiRenameFailedMessage =>
      'Navnet blev gendannet til det, det var før. Prøv venligst igen om et øjeblik.';

  @override
  String get emojiDeleteGoneMessage =>
      'Det ser ud til, at den allerede er blevet slettet.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Du kan ikke slette denne emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Du har ikke tilladelse til at slette denne emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Vent venligst et øjeblik, og prøv at slette igen.';

  @override
  String get stickerTooLargeTitle => 'Klistermærket er for stort';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Uploadtjenesten afviste dette klistermærke, fordi det er større end $maxSize. Prøv en mindre fil, et enklere billede eller en kortere animation.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Der opstod en fejl under forberedelsen af dette klistermærke. Prøv en anden fil, eller prøv igen om et øjeblik.';

  @override
  String get stickerUpdateFailedTitle =>
      'Kunne ikke opdatere dette klistermærke';

  @override
  String get moderationTimeoutFailed =>
      'Kunne ikke give medlemmet timeout. Prøv igen.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Kunne ikke fjerne timeout. Prøv igen.';

  @override
  String get moderationKickFailed =>
      'Kunne ikke fjerne medlemmet fra fællesskabet. Prøv igen.';

  @override
  String get moderationBanFailed => 'Kunne ikke udelukke medlem. Prøv igen.';

  @override
  String get transferOwnershipFailedTitle => 'Kunne ikke overføre ejerskab';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Ejerskabet kunne ikke overføres til $username lige nu.';
  }

  @override
  String get revokeBanFailedTitle => 'Kunne ikke ophæve udelukkelse';

  @override
  String get voiceModerationNoPermissionTitle => 'Du kan ikke gøre det';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Du har ikke tilladelse til at gøre dette ved dette medlem.';

  @override
  String get voiceModerationLeftTitle => 'Vedkommende forlod opkaldet';

  @override
  String get voiceModerationLeftMessage =>
      'Dette medlem er ikke længere i taleopkaldet.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Medlem ikke fundet';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Dette medlem er ikke længere i fællesskabet. Opdater og prøv igen.';

  @override
  String get voiceJoinTimedOut => 'Du kan ikke deltage, mens du har timeout.';

  @override
  String get voiceJoinClaimAccount =>
      'Fuldfør oprettelsen af din konto for at deltage i denne talekanal.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Fuldfør oprettelsen af din konto for at starte eller deltage i 1:1-opkald.';

  @override
  String get voiceJoinUserLimit =>
      'Denne talekanal har nået sin deltagergrænse. Prøv igen senere, eller deltag i en anden kanal.';

  @override
  String get voiceJoinConnectionLimit =>
      'Du har nået grænsen for antal forbindelser i denne talekanal.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Denne talekanal er ikke længere tilgængelig.';

  @override
  String get avatarUploadFailedTitle => 'Kunne ikke uploade avatar';

  @override
  String get bannerUploadFailedTitle => 'Kunne ikke uploade banner';

  @override
  String get animatedImageUseStatic => 'Upload et statisk billede i stedet.';

  @override
  String get passkeyDeleteFailedTitle => 'Kunne ikke slette adgangsnøgle';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Betalinger er ikke tilgængelige';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Betalinger er midlertidigt utilgængelige. Prøv venligst igen om et øjeblik.';

  @override
  String get premiumNoSubscriptionTitle => 'Intet aktivt abonnement';

  @override
  String get premiumNoSubscriptionMessage =>
      'Vi kunne ikke finde et aktivt abonnement på denne konto. Opdater og prøv igen.';

  @override
  String get premiumAlreadyCancelingTitle => 'Allerede opsagt';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Dit abonnement er allerede indstillet til at blive opsagt ved udgangen af din faktureringsperiode.';

  @override
  String get premiumNotCancelingTitle =>
      'Abonnementet er ikke planlagt til opsigelse';

  @override
  String get premiumNotCancelingMessage =>
      'Dit abonnement er ikke indstillet til at blive opsagt, så der er intet at genaktivere.';

  @override
  String get premiumCancelFailedTitle => 'Kunne ikke opsige dit abonnement';

  @override
  String get premiumCancelFailedMessage =>
      'Der opstod en fejl, da du forsøgte at opsige dit abonnement. Prøv igen om et øjeblik.';

  @override
  String get premiumReactivateFailedTitle =>
      'Kunne ikke genaktivere dit abonnement';

  @override
  String get premiumReactivateFailedMessage =>
      'Der opstod en fejl under genaktivering af dit abonnement. Prøv venligst igen om et øjeblik.';

  @override
  String get premiumRefundConfirmTitle => 'Vil du refundere dit seneste køb?';

  @override
  String get premiumRefundConfirmBody =>
      'Dette refunderer din seneste faktura og opsiger et eventuelt tilknyttet abonnement. Du kan ikke selv refundere igen i 30 dage.';

  @override
  String get premiumRefundConfirm => 'Refunder køb';

  @override
  String get premiumRefundIssuedToast =>
      'Refusion gennemført. Det kan tage et par hverdage, før den vises.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Uden for refusionsperioden';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Dit seneste køb er ikke længere inden for refusionsperioden. Kontakt support for faktureringsproblemer.';

  @override
  String get premiumRefundCooldownTitle => 'Du har for nylig fået en refusion';

  @override
  String get premiumRefundCooldownMessage =>
      'Du har for nylig fået en refusion via selvbetjeningen. Du kan få refusion igen, når ventetiden er udløbet.';

  @override
  String get premiumRefundNothingTitle => 'Intet at refundere';

  @override
  String get premiumRefundNothingMessage =>
      'Vi kunne ikke finde et nyligt køb, der kan refunderes, på denne konto.';

  @override
  String get premiumRefundFailedTitle => 'Kunne ikke refundere dette køb';

  @override
  String get premiumRefundFailedMessage =>
      'Der opstod en fejl under behandlingen af din refusion. Kontakt support, hvis dette fortsætter.';

  @override
  String get premiumVerifyEmailTitle => 'Bekræft din e-mail først';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Du skal bekræfte din e-mail, før du kan købe $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Betaling ikke tilgængelig';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Betaling er blokeret for denne konto. Kontakt $supportEmail, hvis du har brug for hjælp.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Betaling er blokeret for denne konto.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Kan ikke oprette forbindelse til $domain. Tjek din internetforbindelse, og prøv igen.';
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
