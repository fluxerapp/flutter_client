// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class FluxerLocalizationsNb extends FluxerLocalizations {
  FluxerLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get chatJumpToPresent => 'Gå til de nyeste meldingene';

  @override
  String get chatViewingOlderMessages => 'Du ser på eldre meldinger';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Gå til første uleste melding';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Merk som lest';

  @override
  String get chatNewMessagesBarMarkRead => 'Merk som lest';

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

    return '$unreadCountString+ nye meldinger siden $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nye meldinger',
      one: '$unreadCount ny melding',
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
      'Noe er galt med instansen.\nSkal fikses om et øyeblikk!';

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
  String get gatewayReconnectingToast => 'Kobler til på nytt …';

  @override
  String get gatewayReconnectTryAgain => 'Prøv igjen';

  @override
  String get gatewayConnectedToast => 'Tilkoblet';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Du er frakoblet. Fluxer kobler til igjen når du er på nett igjen.';

  @override
  String get sessionExpiredToast =>
      'Sesjonen din er utløpt. Vennligst logg inn igjen.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Kontoen din slettes $date. Hvis du logger inn før det, avbrytes slettingen.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Kontoen din er planlagt slettet. Hvis du logger inn før slettedatoen, avbrytes slettingen.';

  @override
  String get accountDeletionImmediateNotice =>
      'Vi sletter kontoen din nå. Hvis kontoen din har en e-postadresse, sender vi deg en e-post når det er gjort.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Vi sletter kontoen din nå.';

  @override
  String get accountDisabledNotice =>
      'Kontoen din er deaktivert. Logg inn igjen når du vil bruke den.';

  @override
  String splashStartupFailed(String error) {
    return 'Kunne ikke starte: $error';
  }

  @override
  String get retry => 'Prøv igjen';

  @override
  String get splashConnectionLost => 'Tilkoblingen ble brutt';

  @override
  String get splashViewOnStatusPage => 'Se på statusiden';

  @override
  String get splashConnectionIssuesPrompt => 'Tilkoblingsproblemer?';

  @override
  String get splashStatusPageLink => 'Statuside';

  @override
  String get splashReadIncident => 'Les hendelse';

  @override
  String get splashIncidentHistory => 'Hendelseshistorikk';

  @override
  String get nagbarLearnMore => 'Les mer';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Vedlikehold er planlagt til $localizedTime. Forventet varighet: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Vedlikehold pågår. Forventet varighet: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Vedlikeholdet er fullført.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hei, $displayName! Fullfør registreringen av kontoen din for å unngå å miste tilgangen.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hei, $displayName! Bekreft e-postadressen din.';
  }

  @override
  String get verificationResendEmail => 'Send e-post på nytt';

  @override
  String get verificationEmailSent =>
      'E-post for bekreftelse er sendt. Sjekk innboksen din.';

  @override
  String get verificationEmailRateLimited =>
      'Du har bedt om for mange bekreftelses-e-poster. Vent litt og prøv igjen.';

  @override
  String get nagbarOpenSettings => 'Åpne innstillinger';

  @override
  String get systemPermissionSettingsTitle => 'Aktiver tillatelse';

  @override
  String get systemPermissionSettingsOpenSettings => 'Åpne innstillinger';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName har ikke tilgang til mikrofonen din. Du kan aktivere den i enhetsinnstillingene for personvern.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName har ikke tilgang til kameraet ditt. Du kan aktivere det i enhetsinnstillingene for personvern.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName har ikke tilgang til bildebiblioteket ditt. Du kan aktivere det i enhetsinnstillingene for personvern.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName har ikke tillatelse til å sende varsler. Du kan aktivere dette i enhetsinnstillingene dine.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Abonnementet ditt ble ikke fornyet, men du har fortsatt tilgang til $productName-fordeler frem til $graceDate. Gjør noe nå, ellers mister du alle fordeler.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName-abonnementet ditt ble ikke fornyet. Du beholder $productName-fordelene dine til $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Abonnementet ditt på $productName har utløpt. Forny nå for å beholde fordelene dine.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productName-abonnementet ditt har utløpt.';
  }

  @override
  String get nagbarManageSubscription => 'Administrer abonnement';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Velkommen til $productFullName. Utforsk dine $productName-fordeler og administrer abonnementet ditt.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Se $productName-funksjoner';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Du har en ny gavekode som venter i gavebeholdningen din.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Du har $count nye gavekoder som venter i gavebeholdningen din.';
  }

  @override
  String get nagbarViewGiftInventory => 'Se gavebeholdning';

  @override
  String get nagbarVisionaryMfa =>
      'Aktiver totrinnsautentisering for å beskytte din Visionary-konto.';

  @override
  String get nagbarEnableMfa => 'Aktiver totrinnsbekreftelse';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Aktiver varsler slik at du ikke går glipp av meldinger og @omtaler.';

  @override
  String get nagbarEnableNotifications => 'Slå på varsler';

  @override
  String get email => 'E-post';

  @override
  String get emailInvalid => 'Vennligst oppgi en gyldig e-postadresse.';

  @override
  String get password => 'Passord';

  @override
  String get forgotPassword => 'Glemt passordet ditt?';

  @override
  String get logIn => 'Logg inn';

  @override
  String get logInWithPasskey => 'Logg inn med en passnøkkel';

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
          'Ved å logge inn godtar du <terms>vilkårene for bruk</terms> og <privacy>personvernreglene</privacy>.',
      'terms': 'Ved å logge inn godtar du <terms>vilkårene for bruk</terms>.',
      'other':
          'Ved å logge inn godtar du <privacy>personvernreglene</privacy>.',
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
    return 'Fortsett med $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Logg på med organisasjonens leverandør for enkeltpålogging.';

  @override
  String get failedToStartSso => 'Kunne ikke starte SSO';

  @override
  String get ssoCancelled => 'SSO-pålogging ble avbrutt';

  @override
  String preferSso(String provider) {
    return 'Foretrekker du å bruke SSO? Fortsett med $provider.';
  }

  @override
  String get needAccountPrompt => 'Trenger du en konto? ';

  @override
  String get register => 'Registrer deg';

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
  String get cancel => 'Avbryt';

  @override
  String get ipAuthCheckEmail => 'Sjekk e-posten din';

  @override
  String ipAuthDescription(String email) {
    return 'Vi sendte en e-post med en lenke for å godkjenne denne påloggingen. Vennligst åpne innboksen din for $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Tilkoblingen ble brutt';

  @override
  String get ipAuthConnectionLostDescription =>
      'Vi mistet tilkoblingen mens vi ventet på godkjenning. Vennligst prøv igjen.';

  @override
  String get ipAuthLinkExpired => 'Påloggingslenke utløpt';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Denne godkjenningslenken utløp. Vennligst logg inn igjen.';

  @override
  String get ipAuthResendEmail => 'Send e-post på nytt';

  @override
  String get ipAuthResent => 'Sendt på nytt';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Tilbake';

  @override
  String get next => 'Neste';

  @override
  String get create => 'Opprett';

  @override
  String get mfaTitle => 'Tofaktorautentisering';

  @override
  String get mfaChooseMethod => 'Velg en bekreftelsesmetode';

  @override
  String get mfaMethodTotp => 'Autentiseringsapp';

  @override
  String get mfaMethodWebauthn => 'Sikkerhetsnøkkel / passnøkkel';

  @override
  String get mfaTotpDescription =>
      'Skriv inn 6-sifret kode fra autentiseringsappen din eller en av backupkodene dine.';

  @override
  String get mfaCodeLabel => 'Kode';

  @override
  String get mfaTryAnotherMethod => 'Prøv en annen metode';

  @override
  String get mfaPasskeyUnavailable =>
      'Passnøkler fra denne instansen fungerer ikke i denne appen, og kontoen din har ingen annen bekreftelsesmetode. Logg inn på nettet i stedet.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Prøv sikkerhetsnøkkel / passnøkkel i stedet';

  @override
  String get mfaUseBackupCode => 'Bruk en backupkode';

  @override
  String get mfaUseAuthenticatorCode => 'Bruk en kode fra autentiseringsappen';

  @override
  String get accountSelectorTitle => 'Velg en konto';

  @override
  String get accountSelectorDescription =>
      'Velg en konto for å fortsette, eller legg til en annen.';

  @override
  String get accountAdd => 'Legg til en konto';

  @override
  String get accountRemoveDescription =>
      'Dette vil fjerne den lagrede økten for denne kontoen.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Logge ut av $identifier?';
  }

  @override
  String get accountExpired => 'Utløpt';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Økten din for $name er utløpt. Logg inn igjen.';
  }

  @override
  String get accountManageTitle => 'Administrer kontoer';

  @override
  String get accountSwitchFailed => 'Kunne ikke bytte konto. Prøv igjen.';

  @override
  String get profileTabMenuSwitchAccounts => 'Bytt konto';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Angi status';

  @override
  String get statusOnlineStatusSection => 'Nettstatus';

  @override
  String get statusOnline => 'Pålogget';

  @override
  String get statusIdle => 'Inaktiv';

  @override
  String get statusDnd => 'Ikke forstyrr';

  @override
  String get statusInvisible => 'Usynlig';

  @override
  String get statusOffline => 'Frakoblet';

  @override
  String get statusUntilIChangeIt => 'Til jeg endrer den';

  @override
  String get statusDontClear => 'Ikke tøm';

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
  String get statusClearAfter3Days => '3 dager';

  @override
  String get statusDndDescription => 'Du mottar ikke varsler på datamaskinen';

  @override
  String get statusInvisibleDescription => 'Du vises som frakoblet';

  @override
  String get customStatusSetTitle => 'Angi egendefinert status';

  @override
  String get customStatusCurrentHint => 'Egendefinert status';

  @override
  String get customStatusClear => 'Fjern egendefinert status';

  @override
  String get customStatusPlaceholder => 'Hva skjer?';

  @override
  String get customStatusChooseEmoji => 'Velg en emoji';

  @override
  String get customStatusClearAfter => 'Fjern etter';

  @override
  String get customStatusSave => 'Lagre';

  @override
  String get accountActive => 'Aktiv konto';

  @override
  String get signOut => 'Logg ut';

  @override
  String get suspendedTemporaryTitle => 'Konto suspendert';

  @override
  String get suspendedBannedTitle => 'Konto utestengt';

  @override
  String get suspendedClosedTitle => 'Konto stengt';

  @override
  String get suspendedWhatHappened => 'Hva som skjedde';

  @override
  String get suspendedWhy => 'Hvorfor';

  @override
  String get suspendedHowWeDecided => 'Slik tok vi avgjørelsen';

  @override
  String get suspendedHowToAppeal => 'Slik klager du';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Merknad fra teamet vårt: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Avgjørelses-ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regel: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Hvis du mener vi har tatt feil, send en e-post til $email og oppgi brukernavnet ditt.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Hvis du mener vi har tatt feil, send en e-post til $email innen $deadline. Oppgi avgjørelses-ID-en og brukernavnet ditt. Det er gratis å klage, og en person går gjennom hver klage.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Hvis du mener vi har tatt feil, send en e-post til $email innen $deadline. Skriv fra e-postadressen på kontoen din hvis du kan, og oppgi avgjørelses-ID-en. Det er gratis å klage, og en person går gjennom hver klage.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'For å be oss slette kontoen og dataene dine, send en e-post til $email fra adressen på kontoen din.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'For å be oss slette kontoen og dataene dine, send en e-post til $email og oppgi brukernavnet ditt.';
  }

  @override
  String get suspendedBackToLogin => 'Tilbake til innlogging';

  @override
  String get forgotPasswordTitle => 'Glemt passordet ditt?';

  @override
  String get forgotPasswordDescription =>
      'Skriv inn e-postadressen din, så sender vi deg en lenke for å tilbakestille passordet ditt.';

  @override
  String get forgotPasswordSubmit => 'Send tilbakestillingslenke';

  @override
  String get forgotPasswordSentTitle => 'Sjekk e-posten din';

  @override
  String get forgotPasswordSentDescription =>
      'Vi har sendt instruksjoner for tilbakestilling av passord til e-postadressen din. Vennligst sjekk innboksen din og følg lenken for å tilbakestille passordet.';

  @override
  String get forgotPasswordBackToLogin => 'Tilbake til innlogging';

  @override
  String get resetPasswordTitle => 'Angi nytt passord';

  @override
  String get resetPasswordDescription =>
      'Skriv inn ditt nye passord nedenfor for å fullføre tilbakestillingsprosessen.';

  @override
  String get resetPasswordNewPassword => 'Nytt passord';

  @override
  String get resetPasswordConfirm => 'Bekreft nytt passord';

  @override
  String get resetPasswordSubmit => 'Tilbakestill passord';

  @override
  String get resetPasswordMismatch => 'Passordene stemmer ikke.';

  @override
  String get recoverAccountTitle => 'Gjenopprett kontoen din';

  @override
  String get recoverAccountDescription =>
      'Skriv inn brukernavnet ditt og gjenopprettingsnøkkelen fra gjenopprettingssettet ditt, og velg deretter et nytt passord.';

  @override
  String get recoverAccountNoKit =>
      'Ingen gjenopprettingspakke? Be en administrator av denne instansen om en lenke for tilbakestilling av passord.';

  @override
  String get recoveryKitTitle => 'Gjenopprettingssettet ditt';

  @override
  String get recoveryKitCreatedDescription =>
      'Hvis du glemmer passordet ditt, er dette settet den eneste måten å komme inn på kontoen din igjen. Oppbevar det et trygt sted, for eksempel en passordbehandler eller en utskrift.';

  @override
  String get recoveryKitReplacedDescription =>
      'Ditt gamle gjenopprettingssett fungerer ikke lenger. Oppbevar dette nye et trygt sted.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Passordet ditt er tilbakestilt. Din gamle gjenopprettingspakke fungerer ikke lenger. Oppbevar denne nye et trygt sted.';

  @override
  String get recoveryKitWarning =>
      'Alle med denne nøkkelen kan tilbakestille passordet ditt. Aldri del den.';

  @override
  String get recoveryKitKeyLabel => 'Gjenopprettingsnøkkel';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName gjenopprettingssett';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Ta vare på denne siden. Hvis du glemmer passordet ditt, kan du bruke den til å logge inn på kontoen din igjen. Alle som har denne gjenopprettingsnøkkelen, kan tilbakestille passordet ditt, så aldri del den.';

  @override
  String get recoveryKitInstanceLabel => 'Instans';

  @override
  String get recoveryKitCreatedAtLabel => 'Opprettet';

  @override
  String get recoveryKitQrCaption =>
      'Skann for å åpne gjenopprettingssiden med detaljene dine forhåndsfylt.';

  @override
  String get recoveryKitStepsTitle => 'Slik gjenoppretter du kontoen din';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Gå til $recoverUrl eller skann QR-koden.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Skriv inn brukernavnet ditt og denne gjenopprettingsnøkkelen.';

  @override
  String get recoveryKitStepPassword =>
      'Velg et nytt passord. Du får et nytt gjenopprettingssett, og dette slutter å virke.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Sikkerhetskopikoder for totrinnsbekreftelse';

  @override
  String get recoveryKitBackupCodesNote =>
      'Hver kode fungerer én gang i stedet for autentiseringsappen din.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Kunne ikke laste inn sikkerhetskopikodene dine.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Ta med reservekodene mine for tofaktorautentisering i det lagrede bildet';

  @override
  String get recoveryKitCopy => 'Kopier';

  @override
  String get recoveryKitCopied => 'Gjenopprettingsnøkkel kopiert';

  @override
  String get recoveryKitSaveImage => 'Lagre bilde';

  @override
  String get recoveryKitSaved => 'Gjenopprettingssett lagret';

  @override
  String get recoveryKitSavedToPhotos => 'Gjenopprettingssett lagret i Bilder';

  @override
  String get recoveryKitSaveFailed =>
      'Kunne ikke lagre gjenopprettingssettet. Prøv igjen, eller kopier nøkkelen i stedet.';

  @override
  String get recoveryKitAcknowledge =>
      'Jeg har lagret gjenopprettingssettet mitt et trygt sted';

  @override
  String get recoveryKitCreateFailed =>
      'Kunne ikke opprette gjenopprettingssettet ditt. Du kan opprette et senere i kontoinnstillingene dine.';

  @override
  String get recoveryKitSectionTitle => 'Gjenopprettingssett';

  @override
  String get recoveryKitSectionDescription =>
      'Lar deg tilbakestille passordet ditt hvis du glemmer det.';

  @override
  String get recoveryKitNone => 'Du har ikke et gjenopprettingssett ennå';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Opprettet $time';
  }

  @override
  String get recoveryKitCreate => 'Opprett gjenopprettingssett';

  @override
  String get recoveryKitCreateNew => 'Opprett et nytt sett';

  @override
  String get recoveryKitReplaceTitle => 'Opprette et nytt gjenopprettingssett?';

  @override
  String get recoveryKitReplaceDescription =>
      'Ditt nåværende sett slutter å fungere så snart det nye er opprettet.';

  @override
  String get recoveryKitReminderTitle => 'Lagre et gjenopprettingssett';

  @override
  String get recoveryKitReminderBody =>
      'Kontoen din har ingen e-postadresse. Hvis du glemmer passordet ditt, er et gjenopprettingssett den eneste måten å komme inn igjen på. Det tar bare et minutt.';

  @override
  String get registerUsernameSignInHint =>
      'Du logger inn med dette brukernavnet. Velg et du vil huske.';

  @override
  String get registerUsernameTaken => 'Dette brukernavnet er allerede i bruk';

  @override
  String get registerUsernameAvailable => 'Dette brukernavnet er ledig';

  @override
  String get claimAccountUsernameDescription =>
      'Gjør krav på kontoen din ved å velge et brukernavn og passord. Du logger inn med dem, så velg noen du vil huske.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Kontoen din er ikke gjort krav på ennå. Uten brukernavn og passord vil du ikke kunne logge inn fra andre enheter, og du kan miste tilgangen til kontoen din. Gjør krav på kontoen din nå for å sikre den.';

  @override
  String get registerTitle => 'Opprett en konto';

  @override
  String get registerDisplayName => 'Visningsnavn (valgfritt)';

  @override
  String get registerDisplayNameHint => 'Hva skal folk kalle deg?';

  @override
  String get registerUsername => 'Brukernavn (valgfritt)';

  @override
  String get registerUsernameHint => 'La stå tomt for et tilfeldig brukernavn';

  @override
  String get registerUsernameTagHint =>
      'En 4-sifret kode vil bli lagt til automatisk for å sikre unikhet';

  @override
  String get registerDateOfBirth => 'Fødselsdato';

  @override
  String get registerDateOfBirthDone => 'Ferdig';

  @override
  String get registerDateOfBirthNotSet => 'Ikke angitt';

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
          'Jeg godtar <terms>vilkårene for bruk</terms> og <privacy>personvernreglene</privacy>',
      'terms': 'Jeg godtar <terms>vilkårene for bruk</terms>',
      'other': 'Jeg godtar <privacy>personvernreglene</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Jeg godtar at denne instansen har nulltoleranse for støtende innhold og krenkende brukere, og at administratorene kan fjerne innhold og kontoer som bryter disse reglene.';

  @override
  String get registerConfirmPassword => 'Bekreft passord';

  @override
  String get registerSubmit => 'Opprett konto';

  @override
  String get registerHaveAccount => 'Har du allerede en konto? ';

  @override
  String get registerPendingApproval =>
      'Kontoforespørselen din venter på godkjenning. Du kan logge på når en administrator har godkjent den.';

  @override
  String get registerClosed =>
      'Registrering er stengt for øyeblikket. Bruk en registreringslenke fra en administrator for å opprette en konto.';

  @override
  String get passkeyNoCredentials =>
      'Ingen passnøkler funnet for denne appen. Logg inn med e-post og passord i stedet.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Denne enheten har ingen passnøkkel for denne kontoen. Bruk enheten eller passordbehandleren der du lagret den.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passnøkler støttes ikke på denne enheten.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passnøkler er ikke konfigurert for denne appen. Logg inn med e-post og passord i stedet.';

  @override
  String get passkeyTimeout =>
      'Passnøkkelautentisering tok for lang tid. Prøv igjen.';

  @override
  String get passkeyFailed =>
      'Passordnøkkel-autentisering mislyktes. Prøv igjen.';

  @override
  String get errorUnableToCreateAccount =>
      'Kunne ikke opprette konto. Prøv igjen.';

  @override
  String get errorUnableToSignIn =>
      'Kunne ikke logge inn akkurat nå. Prøv igjen.';

  @override
  String get errorServiceUnavailable =>
      'Denne instansen er midlertidig utilgjengelig. Prøv igjen om et øyeblikk.';

  @override
  String get errorInvalidEmailOrPassword => 'Ugyldig e-post eller passord.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Ugyldig brukernavn eller passord.';

  @override
  String get errorUnableToSendResetLink =>
      'Kunne ikke sende tilbakestillingslenke. Prøv igjen.';

  @override
  String get errorUnableToResetPassword =>
      'Kunne ikke tilbakestille passord. Prøv igjen.';

  @override
  String get embedInviteJoin => 'Bli med i fellesskapet';

  @override
  String get embedInviteGoTo => 'Gå til fellesskap';

  @override
  String embedInviteOnline(String count) {
    return '$count pålogget';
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
  String get embedInviteUnknownTitle => 'Ukjent invitasjon';

  @override
  String get embedInviteUnknownSubtitle => 'Prøv å be om en ny invitasjon.';

  @override
  String get embedInviteUnavailable => 'Invitasjon utilgjengelig';

  @override
  String get embedInviteJoinGroup => 'Bli med i gruppen';

  @override
  String get embedInviteAlreadyJoined => 'Allerede medlem';

  @override
  String get embedInviteDisabled => 'Invitasjoner deaktivert';

  @override
  String get embedInvitePaused =>
      'Invitasjoner er satt på pause for dette fellesskapet.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName oppdaget et potensielt raid, så nye brukere kan ikke bli med akkurat nå.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Dette fellesskapet har satt invitasjoner på pause. Du kan prøve igjen senere.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName oppdaget et potensielt raid i dette fellesskapet. Invitasjoner er satt på pause, så nye brukere kan ikke bli med akkurat nå.';
  }

  @override
  String get inviteAcceptTitle => 'Du er invitert til å bli med';

  @override
  String get inviteAcceptJoinButton => 'Bli med i fellesskapet';

  @override
  String get inviteAcceptGoToButton => 'Gå til fellesskap';

  @override
  String get inviteAcceptInvitesPaused => 'Invitasjoner er satt på pause';

  @override
  String get inviteAcceptNotFoundTitle => 'Invitasjon ugyldig';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Denne invitasjonen kan være utløpt eller ugyldig.';

  @override
  String get invalidDeepLinkTitle => 'Koblingen kunne ikke åpnes';

  @override
  String get invalidDeepLinkDescription =>
      'Denne lenken kan være ødelagt, kun tilgjengelig på nettet, eller du har kanskje ikke tilgang. Sjekk lenken og prøv igjen.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Gå til startsiden';

  @override
  String get inviteAcceptJoinGroupButton => 'Bli med i gruppen';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Du har blitt invitert til å bli med i en gruppechat av $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'noen';

  @override
  String get mentionUnknownChannel => 'ukjent-kanal';

  @override
  String get channelAccessDeniedTitle => 'Ingen tilgang til kanal';

  @override
  String get channelAccessDeniedDescription =>
      'Du har ikke tilgang til kanalen meldingen ble sendt i.';

  @override
  String get messageJumpLinkNoAccess => 'Ingen tilgang';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Delt tema';

  @override
  String get embedThemeWebOnly =>
      'Du kan bare importere temaer på nett eller datamaskin.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionær (livstid $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager med $productName',
      one: '1 dag med $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uker med $productName',
      one: '1 uke med $productName',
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
  String get embedGiftClaimHelp => 'Trykk for å hente gaven din!';

  @override
  String get embedGiftAlreadyRedeemed => 'Allerede innløst';

  @override
  String get embedGiftClaimAccountHelp =>
      'Fullfør registreringen av kontoen din for å løse inn denne gaven.';

  @override
  String get embedGiftClaim => 'Hent gave';

  @override
  String get embedGiftClaimAccount =>
      'Fullfør registreringen av kontoen for å løse inn';

  @override
  String get embedGiftUnknownTitle => 'Ukjent gave';

  @override
  String get embedGiftUnknownSubtitle =>
      'Denne gavekoden er ugyldig eller allerede innløst.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Hent gaven din for å aktivere abonnementet ditt på $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Denne gaven er allerede hentet.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Denne gaven kan ikke løses inn i iOS-appen. Du kan løse den inn i skrivebordsappen.';

  @override
  String get giftAcceptMaybeLater => 'Kanskje senere';

  @override
  String get giftRedeemedToast => 'Gave innløst!';

  @override
  String get giftRedeemInvalidTitle => 'Ugyldig gavekode';

  @override
  String get giftRedeemInvalidMessage =>
      'Denne koden er ugyldig eller allerede brukt.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Gaven er allerede innløst';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Denne koden er allerede innløst.';

  @override
  String get giftRedeemNotFoundTitle => 'Gaven ble ikke funnet';

  @override
  String get giftRedeemNotFoundMessage => 'Denne koden finnes ikke.';

  @override
  String get giftRedeemFailedTitle => 'Kunne ikke løse inn gave';

  @override
  String get giftRedeemFailedMessage =>
      'Kunne ikke løse inn denne gaven. Prøv igjen.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Kan ikke løse inn denne gaven';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Kontoer med Visionary-status kan ikke løse inn Plutonium-gaver. Kopier heller lenken for å dele den med en venn.';

  @override
  String get giftCopyLink => 'Kopier gavelenke';

  @override
  String get privacySettings => 'Personverninnstillinger';

  @override
  String get privacyDirectMessages => 'Direktemeldinger';

  @override
  String get privacyDirectMessagesDescription =>
      'Tillat direktemeldinger fra andre medlemmer i dette fellesskapet';

  @override
  String get privacyBotDirectMessages => 'Direktemeldinger fra boter';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Tillat boter fra dette fellesskapet å sende deg direktemeldinger';

  @override
  String get privacyMutualDmsDisabled =>
      'Fellesskapsadministratorene har deaktivert mottak av direktemeldinger kun fra gjensidige medlemmer i dette fellesskapet.';

  @override
  String get communityDebug => 'Feilsøking for fellesskap';

  @override
  String get copiedToClipboard => 'Kopiert til utklippstavlen';

  @override
  String get notificationSettings => 'Varslingsinnstillinger';

  @override
  String notificationMuteGuild(String guildName) {
    return ' Demp $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Dempe et fellesskap forhindrer at uleste indikatorer og varsler vises, med mindre du blir nevnt';

  @override
  String get notificationCommunitySettings =>
      'Varslingsinnstillinger for fellesskap';

  @override
  String get notificationAllMessages => 'Alle meldinger';

  @override
  String get notificationOnlyMentions => 'Bare omtaler';

  @override
  String get notificationNothing => 'Ingenting';

  @override
  String get notificationSuppressEveryone => 'Skjul @everyone og @here';

  @override
  String get notificationSuppressRoles => 'Skjul alle rolletags';

  @override
  String get notificationMobilePush => 'Push-varsler på mobil';

  @override
  String get notificationOverrides => 'Egendefinerte varselinnstillinger';

  @override
  String get notificationSelectChannel => 'Velg en kanal eller kategori';

  @override
  String get notificationOnlyAtMentions => 'Kun @omtaler';

  @override
  String get notificationMuteChannel => 'Demp kanal';

  @override
  String get notificationUnmuteChannel => 'Opphev demping av kanal';

  @override
  String get notificationUseCategoryDefault => 'Bruk kategoriens standard';

  @override
  String get notificationUseCommunityDefault => 'Bruk fellesskapets standard';

  @override
  String get notificationNoCategory => 'Ingen kategori';

  @override
  String get dmMarkAsRead => 'Merk som lest';

  @override
  String get dmMuteConversation => 'Demp direktemeldingssamtale';

  @override
  String get dmUnmuteConversation => 'Opphev demping av direktemeldingssamtale';

  @override
  String get dmPinDm => 'Fest direktemeldingssamtale';

  @override
  String get dmUnpinDm => 'Løsne direktemeldingssamtale';

  @override
  String get dmAlwaysShowInSidebar => 'Vis alltid i sidefeltet';

  @override
  String get dmRemoveFromAlwaysShown => 'Fjern fra «vis alltid»';

  @override
  String get dmCloseDm => 'Lukk direktemeldingssamtale';

  @override
  String get dmCloseDmConfirmTitle => 'Lukk direktemeldingssamtale';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Er du sikker på at du vil lukke direktemeldingen med $username? Du kan alltid åpne den igjen senere.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Slette meldingene dine i denne samtalen?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Dette vil slette alle meldingene du har sendt i denne samtalen permanent. Dette kan ikke angres.';

  @override
  String get dmCopyChannelId => 'Kopier kanal-ID';

  @override
  String get dmChannelIdCopied => 'Kanal-ID kopiert';

  @override
  String get dmCopyUserId => 'Kopier bruker-ID';

  @override
  String get dmUserIdCopied => 'Bruker-ID kopiert';

  @override
  String get dmViewProfile => 'Vis profil';

  @override
  String get dmVoiceCall => 'Start taleanrop';

  @override
  String get incomingVoiceCallTitle => 'Innkommende anrop';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Godta';

  @override
  String get incomingVoiceCallDecline => 'Avvis';

  @override
  String get incomingVoiceCallLabel => 'Innkommende anrop';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignorer';

  @override
  String get directVoiceCallNotEligible =>
      'Dette anropet kan ikke startes akkurat nå. Prøv igjen om litt.';

  @override
  String get voiceJoinCallFailed =>
      'Kunne ikke koble til dette anropet. Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Kunne ikke bli med i dette anropet. Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Kunne ikke oppdatere dette anropet på serveren. Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get dmAddNote => 'Legg til notat';

  @override
  String get dmEditGroup => 'Rediger gruppe';

  @override
  String get dmInviteToCommunity => 'Inviter til fellesskap';

  @override
  String get dmBlock => 'Blokker';

  @override
  String get dmLeaveGroup => 'Forlat gruppe';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Invitasjon til $communityName sendt';
  }

  @override
  String get dmInviteSendFailed => 'Kunne ikke sende invitasjon. Prøv igjen.';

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
  String get dmMuteFor3Days => 'I 3 dager';

  @override
  String get dmMuteForever => 'Til jeg slår den på igjen';

  @override
  String get dmPinGroupDm => 'Fest gruppechat';

  @override
  String get dmUnpinGroupDm => 'Løsne gruppechat';

  @override
  String get dmUnnamedGroup => 'Gruppe uten navn';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Gruppen til $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Endre vennens kallenavn';

  @override
  String get dmRemoveFriend => 'Fjern venn';

  @override
  String get dmAddFriend => 'Legg til venn';

  @override
  String get dmAcceptFriendRequest => 'Godta venneforespørsel';

  @override
  String get dmIgnoreFriendRequest => 'Ignorer venneforespørsel';

  @override
  String get dmFriendRequestSent => 'Venneforespørsel sendt';

  @override
  String get dmUnblock => 'Opphev blokkering';

  @override
  String get dmDebugUser => 'Feilsøk bruker';

  @override
  String get dmDebugChannel => 'Feilsøk kanal';

  @override
  String get dmDebugCategory => 'Feilsøk kategori';

  @override
  String get dmPinned => 'Festet direktemeldingssamtale';

  @override
  String get dmUnpinned => 'Løsnet direktemeldingssamtale';

  @override
  String get dmMuted => 'Dempet DM';

  @override
  String get dmUnmuted => 'Slått på lyd for DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Fjern venn';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Er du sikker på at du vil fjerne $username som venn?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blokker bruker';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Er du sikker på at du vil blokkere $username? De vil ikke kunne sende deg meldinger eller venneforespørsler.';
  }

  @override
  String get dmFriendRequestSentToast => 'Venneforespørsel sendt';

  @override
  String get dmAddFriends => 'Legg til venner';

  @override
  String get addFriendSheetTitle => 'Legg til venn';

  @override
  String get addFriendUsernameLabel => 'Vennens brukernavn';

  @override
  String get addFriendSendRequest => 'Send forespørsel';

  @override
  String get addFriendNoUserFound =>
      'Ingen bruker funnet med det brukernavnet.';

  @override
  String get addFriendInvalidUsername =>
      'Skriv inn et gyldig brukernavn (Brukernavn#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Venneforespørsel sendt';

  @override
  String get addFriendClaimTitle => 'Fullfør registreringen av kontoen din';

  @override
  String get addFriendClaimDescription =>
      'Fullfør registreringen av kontoen din for å sende venneforespørsler.';

  @override
  String get addFriendVerifyTitle => 'Bekreft e-posten din';

  @override
  String get addFriendVerifyDescription =>
      'Du må bekrefte e-postadressen din før du kan sende venneforespørsler.';

  @override
  String get addFriendVerifyEmail => 'Bekreft e-post';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Innkommende venneforespørsler ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Utgående venneforespørsler ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Innkommende venneforespørsel';

  @override
  String get addFriendOutgoingStatus => 'Venneforespørsel sendt';

  @override
  String get addFriendViewProfile => 'Vis profil';

  @override
  String get addFriendAccept => 'Godta';

  @override
  String get addFriendIgnore => 'Ignorer';

  @override
  String get addFriendAcceptTitle => 'Godta venneforespørsel';

  @override
  String get addFriendIgnoreTitle => 'Ignorer venneforespørsel';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Godta venneforespørselen fra $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignorere venneforespørselen fra $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Avbryt forespørsel';

  @override
  String get addFriendCancelRequestFailed =>
      'Kunne ikke trekke tilbake venneforespørselen. Prøv igjen.';

  @override
  String get addFriendNotAcceptingRequests =>
      'De godtar ikke venneforespørsler akkurat nå.';

  @override
  String get addFriendUnblockFirst =>
      'Opphev blokkeringen først for å sende en venneforespørsel.';

  @override
  String get addFriendCannotSendToSelf =>
      'Du kan ikke sende en venneforespørsel til deg selv.';

  @override
  String get addFriendAlreadyFriends =>
      'Du er allerede venn med denne brukeren.';

  @override
  String get addFriendClaimToSend =>
      'Fullfør registreringen for å sende venneforespørsler.';

  @override
  String get addFriendVerifyToSend =>
      'Bekreft e-postadressen din før du sender venneforespørsler.';

  @override
  String get addFriendFriendsListFull =>
      'Enten vennelisten din eller den andres er full. Fjern noen og prøv igjen.';

  @override
  String get addFriendSendFailedTitle => 'Kunne ikke sende venneforespørsel';

  @override
  String get addFriendSendFailedMessage =>
      'Kunne ikke sende venneforespørselen. Prøv igjen.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'TS';

  @override
  String get emojiSearchPlaceholder => 'Finn emojien du drømmer om';

  @override
  String get emojiSearchEmpty => 'Ingen emojier samsvarer med søket ditt';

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
      'Denne emojien er fra dette fellesskapet. Du kan bruke den overalt.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Dette er en egendefinert emoji fra et fellesskap.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Dette er en egendefinert emoji fra et fellesskap. Spør forfatteren om en invitasjon for å bruke denne emojien.';

  @override
  String get emojiInfoFromHeader => 'Denne emojien er fra';

  @override
  String get emojiInfoDiscoverableCommunity => 'Oppført i Utforsk';

  @override
  String get emojiInfoPrivateCommunity => 'Privat fellesskap';

  @override
  String get emojiInfoVerifiedCommunity => 'Verifisert fellesskap';

  @override
  String get emojiFrequentlyUsed => 'Ofte brukt';

  @override
  String get emojiTabGifs => 'GIF-er';

  @override
  String get emojiTabStickers => 'Klistremerker';

  @override
  String get emojiTabEmojis => 'Emojier';

  @override
  String get gifPickerSearch => 'Søk etter GIF-er';

  @override
  String get gifPickerSearchKlipy => 'Søk i Klipy';

  @override
  String get gifPickerSearchTenor => 'Søk i Tenor';

  @override
  String get gifPickerFavorites => 'Favoritter';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Ingen favoritt-GIF-er ennå';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Populære GIF-er';

  @override
  String get gifPickerNoResultsTitle => 'Ingen søkeresultater';

  @override
  String get gifPickerNoResultsDescription => 'Prøv et annet søkeord';

  @override
  String get gifPickerLoadFailedTitle => 'Kunne ikke laste GIF-er';

  @override
  String get gifPickerLoadFailedBody => 'Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get emojiCategoryPeople => 'Personer';

  @override
  String get emojiCategoryNature => 'Natur';

  @override
  String get emojiCategoryFood => 'Mat og drikke';

  @override
  String get emojiCategoryActivity => 'Aktiviteter';

  @override
  String get emojiCategoryTravel => 'Reise og steder';

  @override
  String get emojiCategoryObjects => 'Objekter';

  @override
  String get emojiCategorySymbols => 'Symboler';

  @override
  String get emojiCategoryFlags => 'Flagg';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Lås opp $emojiCount fra $communityCount med Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Ikke vis dette igjen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count egendefinerte emojier',
      one: '1 egendefinert emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fellesskap',
      one: '1 fellesskap',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Finn det perfekte klistremerket';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Ingen klistremerker tilgjengelig';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Bli med i et fellesskap med klistremerker for å bruke dem her.';

  @override
  String get stickerPickerEmptyHereTitle => 'Ingen klistremerker tilgjengelig';

  @override
  String get stickerPickerEmptyHereBody =>
      'Ingen klistremerker er tilgjengelige i denne samtalen.';

  @override
  String get stickerPickerNoResultsTitle => 'Ingen klistremerker funnet';

  @override
  String get stickerPickerNoResultsBody => 'Prøv et annet søkeord.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Lås opp $stickerCount fra $communityCount med Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klistremerker',
      one: '1 klistremerke',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Advarsel om ekstern lenke';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Du er i ferd med å forlate $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Eksterne lenker kan være farlige. Vær forsiktig.';

  @override
  String get externalLinkWarningDestinationUrl => 'Måladresse:';

  @override
  String get externalLinksSectionTitle => 'Eksterne lenker';

  @override
  String get externalLinksSectionDescription =>
      'Konfigurer hvordan advarsler om eksterne lenker håndteres.';

  @override
  String get externalLinkWarningTrustPrefix => 'Stol alltid på ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — hopp over denne advarselen neste gang';

  @override
  String get externalLinkVisitSite => 'Besøk nettsted';

  @override
  String get externalLinkTrustAllLabel => 'Stol på alle eksterne lenker';

  @override
  String get externalLinkStripTrackingLabel =>
      'Fjern sporingsparametere fra URL-er';

  @override
  String get externalLinkStripTrackingDescription =>
      'Fjerner automatisk sporingsparametere (som utm_source, fbclid, gclid) fra URL-er i meldinger du sender. Lenken renses før den når andre.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Stole på alle eksterne lenker?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Dette klarerer alle eksterne lenker og hopper over advarselen for alle domener. Dine eksisterende klarerte domener blir erstattet. Dette er mindre sikkert.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Stol på alle';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Slutte å stole på alle lenker?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Advarsler for eksterne lenker vises igjen. Du må legge til klarerte domener individuelt.';

  @override
  String get externalLinkStopTrustingAllAction => 'Deaktiver «Stol på alle»';

  @override
  String get externalLinkTrustedAllDescription =>
      'Alle eksterne lenker er klarert. Advarsler vises ikke.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Du har $count klarert domene(r). Legg til flere ved å krysse av boksen når du besøker eksterne lenker.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Når aktivert, vil ingen eksterne lenkeadvarsler vises. Dette er mindre sikkert.';

  @override
  String get imageFileTooLarge =>
      'Bildefilen er for stor. Velg en fil som er mindre enn 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animerte avatarer krever Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animerte bannere krever Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animerte AVIF-filer støttes ikke';

  @override
  String get animatedAvifNotSupportedBody =>
      'Beskjæring og rotering av animerte AVIF-filer støttes ennå ikke. Hvis du fortsetter, vil den bli lastet opp i sin opprinnelige form.';

  @override
  String get uploadAsIs => 'Last opp som den er';

  @override
  String get croppingAnimatedNotSupported =>
      'Beskjæring av animerte bilder støttes ennå ikke. Den opprinnelige opplastingen vil bli brukt.';

  @override
  String get cropAvatar => 'Beskjær avatar';

  @override
  String get cropBanner => 'Beskjær banner';

  @override
  String get skip => 'Hopp over';

  @override
  String get crop => 'Beskjær';

  @override
  String get cropTouchHint => 'Knip for å zoome, dra for å flytte';

  @override
  String get cropMouseHint =>
      'Dra i hjørnene for å endre størrelse, dra inni for å flytte';

  @override
  String get changeYourFluxerTag => 'Endre brukernavnet ditt';

  @override
  String get fluxerTagDescriptionBase =>
      'Brukernavn kan bare inneholde bokstaver (a-z, A-Z), tall (0-9) og understreker. Brukernavn skiller ikke mellom store og små bokstaver.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Brukernavn kan kun inneholde bokstaver (a-z, A-Z), tall (0-9) og understreker. Brukernavn er ikke sensitiv for store/små bokstaver. Du kan velge en hvilken som helst tilgjengelig 4-sifret tag fra #0000 til #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Brukernavn kan kun inneholde bokstaver (a-z, A-Z), tall (0-9) og understreker. Brukernavn er ikke sensitiv for store/små bokstaver. Du kan velge en hvilken som helst tilgjengelig 4-sifret tag fra #0001 til #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Mellom $min og $max tegn';
  }

  @override
  String get validationAllowedChars =>
      'Kun bokstaver (a-z, A-Z), tall (0-9) og understrek (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Brukernavnet er allerede tatt';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Brukernavn $username#$discriminator er allerede tatt. Fortsetter du, vil diskriminatoren din bli rullet om automatisk.';
  }

  @override
  String get customTagIsTemporary => 'Egendefinert tag er midlertidig';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Din egendefinerte 4-sifrede tag er kun tilgjengelig mens Plutonium-abonnementet ditt er aktivt. Når abonnementet ditt utløper $date, vil taggen din gå tilbake til et tilfeldig tildelt nummer etter en 3-dagers grace-periode.';
  }

  @override
  String get customTagTemporaryBody =>
      'Din egendefinerte 4-sifrede tag er kun tilgjengelig mens Plutonium-abonnementet ditt er aktivt. Når abonnementet ditt utløper, vil taggen din gå tilbake til et tilfeldig tildelt nummer etter en 3-dagers grace-periode.';

  @override
  String get iUnderstandContinue => 'Jeg forstår, fortsett';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Hvis du lagrer denne Brukernavn, vil din egendefinerte 4-sifrede tag gå tilbake til et tilfeldig nummer når Plutonium-abonnementet ditt avsluttes. Hvis abonnementet ditt ikke fornyes, har du en 3-dagers grace-periode før taggen endres.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Din egendefinerte 4-sifrede tag (#$discriminator) er aktiv mens Plutonium-abonnementet ditt er aktivt. Hvis abonnementet ditt avsluttes eller ikke fornyes etter en 3-dagers grace-periode, vil taggen din gå tilbake til et tilfeldig nummer.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Tilpass din 4-sifrede tag eller behold den når du endrer brukernavnet ditt';

  @override
  String get fluxerTagUpdated => 'Brukernavn oppdatert';

  @override
  String get fluxerTagUpdateFailed =>
      'Kunne ikke oppdatere Brukernavn. Prøv igjen.';

  @override
  String get continueAction => 'Fortsett';

  @override
  String get profileCustomizationTitle => 'Profiltilpasning';

  @override
  String get profileCustomizationDescription =>
      'Rediger profilens utseende og se en forhåndsvisning som oppdateres fortløpende';

  @override
  String get usernameLabel => 'Brukernavn';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Fullfør registreringen av kontoen din for å endre brukernavnet ditt';

  @override
  String get changeFluxerTag => 'Endre brukernavn';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Tilpass din 4-sifrede tag (#$discriminator) slik du vil med Plutonium';
  }

  @override
  String get changeUsernameAndTagHint => 'Endre brukernavn og 4-sifret tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Din egendefinerte tag (#$discriminator) er knyttet til Plutonium-abonnementet ditt og vil tilbakestilles til en tilfeldig tag hvis det utløper.';
  }

  @override
  String get displayNameLabel => 'Visningsnavn';

  @override
  String get pronounsLabel => 'Pronomen';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Endre avatar';

  @override
  String get removeAvatar => 'Fjern avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks 10 MB. Anbefalt: 512×512 piksler';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Endre banner';

  @override
  String get removeBanner => 'Fjern banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks 10 MB. Minimum: 960×540 piksler (16:9)';

  @override
  String get accentColorLabel => 'Aksentfarge';

  @override
  String get accentColorDescription =>
      'Tilpasser rammen og bannerfargen på profilen din';

  @override
  String get aboutMeLabel => 'Om meg';

  @override
  String get aboutMeHelperText => 'Du kan bruke lenker, emojier og Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Merker';

  @override
  String get profileBadgesSettingsDescription =>
      'Velg hvilke merker andre ser på profilen din.';

  @override
  String get profileBadgesSettingsEmpty => 'Du har ingen merker ennå.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Merkene dine kunne ikke lastes inn.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Vis $badgeLabel på profilen din';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Vis alle merker';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count merker til, vis alle',
      one: '+$count merke til, vis alle',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Vises bare når Visionary-merket ditt er synlig og ikke vises som et vanlig abonnement.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Personvern for Plutonium-merke';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Kontroller hvordan Plutonium-merket ditt vises for andre';

  @override
  String get hidePlutoniumBadgeLabel => 'Skjul Plutonium-merket helt';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Skjul Plutonium-merket ditt helt for andre brukere';

  @override
  String get hidePlutoniumPurchaseDate => 'Skjul kjøpsdato for Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Skjul kjøpsdato for Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Fjern datoen du først kjøpte Plutonium fra merket ditt';

  @override
  String get maskVisionaryAsSubscription =>
      'Vis Visionary som et vanlig abonnement';

  @override
  String get maskVisionaryDescription =>
      'Vis Visionary som et vanlig abonnement i stedet';

  @override
  String get hideVisionaryIdBadge => 'Skjul Visionary-ID-merket';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Skjul Visionary ID-merke (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Fjern Visionary ID-merket ditt';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass siden $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Vis merket på profilen min';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Skjul når du fikk $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Skjul hvor mange Operator Pass du har';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks 10 MB. Anbefalt: 512×512 piksler. Animerte avatarer (GIF) krever Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Tilpass profilen din med et statisk eller animert bannerbilde for å få den til å skille seg ut.';

  @override
  String get getPlutonium => 'Skaff Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium kan ikke kjøpes i denne versjonen av appen.';

  @override
  String get profilePreviewLabel => 'Forhåndsvisning';

  @override
  String get profilePreviewMessage => 'Melding';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Medlem av $productName siden';
  }

  @override
  String get unclaimedAccountTitle => 'Uregistrert konto';

  @override
  String get unclaimedAccountDescription =>
      'Kontoen din er ennå ikke hentet. Uten e-post og passord kan du miste tilgangen. Hent kontoen din nå for å sikre den.';

  @override
  String get claimAccount => 'Fullfør registreringen av kontoen din';

  @override
  String get profileTypeLabel => 'Profiltype';

  @override
  String get profileTypeGlobal => 'Global profil';

  @override
  String get profileTypeGuildDescription =>
      'Du redigerer profilen din for dette fellesskapet. Denne profilen er bare synlig i dette fellesskapet og overstyrer den globale profilen din.';

  @override
  String get communityNicknameLabel => 'Kallenavn i fellesskapet';

  @override
  String get perGuildPremiumUpsellText =>
      'For å tilpasse banner, aksentfarge og bio for individuelle fellesskap trenger du Plutonium. Kallenavn, avatarer og pronomen for hvert fellesskap er gratis for alle. Animerte avatarer krever Plutonium.';

  @override
  String get avatarModeInherit => 'Bruk global profil';

  @override
  String get avatarModeCustom => 'Bruk egendefinert bilde';

  @override
  String get avatarModeUnset => 'Ikke vis';

  @override
  String get profileSavedToast => 'Profilen er oppdatert';

  @override
  String get sudoTitle => 'Bekreft identiteten din';

  @override
  String get sudoDescription =>
      'Denne handlingen krever bekreftelse for å fortsette.';

  @override
  String get sudoAuthenticatorCode => 'Kode fra autentiseringsappen';

  @override
  String get sudoMethodPassword => 'Passord';

  @override
  String get sudoMethodTotp => 'Autentiseringsapp';

  @override
  String get sudoVerificationFailed => 'Bekreftelse mislyktes. Prøv igjen.';

  @override
  String get sudoWrongPassword => 'Passordet er feil. Prøv igjen.';

  @override
  String get sudoEmailCodeSend => 'Send meg en kode';

  @override
  String get sudoEmailCodeSent =>
      'Vi har sendt en 6-sifret kode til e-postadressen din.';

  @override
  String get sudoEmailCodeLabel => 'Kode fra e-posten';

  @override
  String get sudoEmailCodeResend => 'Send en ny kode';

  @override
  String get sudoSsoReauthHint =>
      'Logg inn igjen for å bekrefte at det er deg.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Logg inn igjen';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Logg inn med $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Du logget på en annen konto. Logg på med kontoen du bruker her.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passnøkler fra denne instansen fungerer ikke i denne appen. Bruk autentiseringsappen din eller en sikkerhetskopikode, eller bekreft på nettet.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Administrer e-post, passord og kontoinnstillinger';

  @override
  String get securitySectionTitle => 'Sikkerhet';

  @override
  String get securitySectionDescription =>
      'Beskytt kontoen din med tofaktorautentisering og passnøkler';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Beskytt kontoen din med tofaktorautentisering';

  @override
  String get securityLoginEmailSectionTitle => 'E-postinnstillinger';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Administrer e-postadressen du bruker for å logge inn på $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-postadresse';

  @override
  String get securityLoginNoEmailSet => 'Ingen e-postadresse er angitt';

  @override
  String get securityLoginChangeEmail => 'Endre e-postadresse';

  @override
  String get securityLoginAddEmail => 'Legg til e-postadresse';

  @override
  String get securityLoginReveal => 'Vis';

  @override
  String get securityLoginHide => 'Skjul';

  @override
  String get securityLoginPasswordSectionTitle => 'Passord';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Endre passordet ditt for å holde kontoen din sikker';

  @override
  String get securityLoginCurrentPasswordLabel => 'Nåværende passord';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Sist endret: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Sist endret: Aldri';

  @override
  String get securityLoginNoPasswordSet => 'Ikke noe passord angitt';

  @override
  String get securityLoginChangePassword => 'Endre passord';

  @override
  String get securityLoginSetPassword => 'Angi passord';

  @override
  String get passwordChangeTitle => 'Endre passord';

  @override
  String get passwordChangeIntroDescription =>
      'Vi sender en bekreftelseskode til e-postadressen din for å bekrefte identiteten din før du endrer passord.';

  @override
  String get passwordChangeStart => 'Start';

  @override
  String get passwordChangeVerifyTitle => 'Bekreft e-posten din';

  @override
  String get passwordChangeVerifyDescription =>
      'Skriv inn bekreftelseskoden som ble sendt til e-postadressen din.';

  @override
  String get passwordChangeVerificationCode => 'Bekreftelseskode';

  @override
  String get passwordChangeVerify => 'Bekreft';

  @override
  String get passwordChangeNewPasswordTitle => 'Angi nytt passord';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Skriv inn ditt nye passord nedenfor.';

  @override
  String get passwordChangeNewPassword => 'Nytt passord';

  @override
  String get passwordChangeConfirmPassword => 'Bekreft nytt passord';

  @override
  String get passwordChangeSubmit => 'Endre passord';

  @override
  String get passwordChangeSuccess => 'Passord endret';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Passordene samsvarer ikke';

  @override
  String get passwordChangeInvalidCode => 'Ugyldig eller utløpt kode';

  @override
  String get emailChangeTitle => 'Endre e-postadresse';

  @override
  String get emailChangeIntroDescription =>
      'Vi sender verifiseringskoder for å bekrefte identiteten din før vi endrer e-postadressen din.';

  @override
  String get emailChangeStart => 'Start';

  @override
  String get emailChangeVerifyOriginalTitle => 'Bekreft gjeldende e-post';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Skriv inn verifiseringskoden som ble sendt til din gjeldende e-postadresse.';

  @override
  String get emailChangeNewEmailTitle => 'Skriv inn ny e-postadresse';

  @override
  String get emailChangeNewEmailDescription =>
      'Skriv inn den nye e-postadressen du vil bruke.';

  @override
  String get emailChangeNewEmailLabel => 'Ny e-post';

  @override
  String get emailChangeNewEmailSubmit => 'Send bekreftelseskode';

  @override
  String get emailChangeVerifyNewTitle => 'Bekreft ny e-post';

  @override
  String get emailChangeVerifyNewDescription =>
      'Skriv inn verifiseringskoden som ble sendt til din nye e-postadresse.';

  @override
  String get emailChangeSuccess => 'E-postadresse endret';

  @override
  String get emailChangeInvalidCode => 'Ugyldig eller utløpt kode';

  @override
  String get resend => 'Send på nytt';

  @override
  String resendCountdown(int seconds) {
    return 'Send på nytt (${seconds}s)';
  }

  @override
  String get verificationCode => 'Bekreftelseskode';

  @override
  String get verify => 'Bekreft';

  @override
  String get enable => 'Aktiver';

  @override
  String get disable => 'Deaktiver';

  @override
  String get delete => 'Slett';

  @override
  String get save => 'Lagre';

  @override
  String get securityTfaSectionTitle => 'Tofaktorautentisering';

  @override
  String get securityTfaSectionDescription =>
      'Legg til et ekstra sikkerhetslag på kontoen din';

  @override
  String get securityTfaAuthenticatorApp => 'Autentiseringsapp';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Tofaktorautentisering er aktivert';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Bruk en autentiseringsapp for å generere koder for tofaktorautentisering';

  @override
  String get securityTfaBackupCodes => 'Reservekoder';

  @override
  String get securityTfaBackupCodesDescription =>
      'Vis og administrer reservekodene dine for kontogjenoppretting';

  @override
  String get securityTfaViewCodes => 'Vis koder';

  @override
  String get securityPasskeysSectionTitle => 'Passnøkler';

  @override
  String get securityPasskeysSectionDescription =>
      'Bruk passnøkler for innlogging uten passord og tofaktorautentisering';

  @override
  String get securityPasskeysRegistered => 'Registrerte passnøkler';

  @override
  String get securityPasskeysNone => 'Ingen passnøkler registrert';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passnøkler',
      one: 'passnøkkel',
    );
    return '$count $_temp0 registrert (maks 10)';
  }

  @override
  String get securityPasskeysAdd => 'Legg til passnøkkel';

  @override
  String securityPasskeysAdded(String date) {
    return 'Lagt til: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Sist brukt: $date';
  }

  @override
  String get securityPasskeysRename => 'Gi nytt navn';

  @override
  String get securityPasskeysDeleteTitle => 'Slett passnøkkel';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Er du sikker på at du vil slette passnøkkelen «$name»?';
  }

  @override
  String get securityPasskeyNameTitle => 'Gi passnøkkelen et navn';

  @override
  String get securityPasskeyNameLabel => 'Passnøkkelnavn';

  @override
  String get securityPasskeyNameHint => 'f.eks. YubiKey, iPhone, jobb-PC';

  @override
  String get securityClaimTitle => 'Sikkerhetsfunksjoner';

  @override
  String get securityClaimDescription =>
      'Fullfør registreringen av kontoen din for å få tilgang til sikkerhetsfunksjoner som tofaktorautentisering og passnøkler.';

  @override
  String get securityVerifyEmailRequired =>
      'Du må bekrefte e-postadressen din før du kan sette opp totrinnsbekreftelse eller passnøkler.';

  @override
  String get totpEnableTitle => 'Sett opp autentiseringsapp';

  @override
  String get totpEnableDescription =>
      'Skann QR-koden med autentiseringsappen din for å generere koder for totrinnsbekreftelse.';

  @override
  String get totpEnableCodeLabel => 'Kode';

  @override
  String get totpEnableCodeHint =>
      'Skriv inn 6-sifret kode fra autentiseringsappen din';

  @override
  String get totpEnableSuccess => 'Totrinnsbekreftelse er aktivert';

  @override
  String get totpDisableTitle => 'Fjern autentiseringsapp';

  @override
  String get totpDisableDescription =>
      'Skriv inn 6-sifret kode fra autentiseringsappen din for å deaktivere totrinnsbekreftelse.';

  @override
  String get totpDisableSuccess => 'Tofaktorautentisering deaktivert';

  @override
  String get backupCodesTitle => 'Reservekoder';

  @override
  String get backupCodesWarning =>
      'Hvis du mister tilgangen til autentiseringsappen din og ikke har disse kodene, vil du bli permanent utestengt fra kontoen din. Last ned eller kopier dem nå og lagre dem et trygt sted.';

  @override
  String get backupCodesCopy => 'Kopier';

  @override
  String get backupCodesCopied =>
      'Sikkerhetskopikoder kopiert til utklippstavlen';

  @override
  String get backupCodesAcknowledge =>
      'Jeg har lastet ned eller kopiert sikkerhetskopikodene mine og lagret dem på et trygt sted.';

  @override
  String get backupCodesDone => 'Ferdig';

  @override
  String get dangerZoneSectionTitle => 'Faresone';

  @override
  String get dangerZoneSectionDescription =>
      'Uopprettelige og destruktive handlinger';

  @override
  String get dangerZoneDisableTitle => 'Deaktiver konto';

  @override
  String get dangerZoneDisableDescription =>
      'Deaktiver kontoen din midlertidig. Du kan aktivere den igjen senere ved å logge på.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Slett kontoen din og personopplysningene dine. Du kan også slette meldingene dine.';

  @override
  String get dangerZoneDeleteIntro =>
      'Kontoen, profilen og personopplysningene dine slettes. Meldinger du ikke sletter, blir værende der du sendte dem, uten navnet eller profilen din.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Slett også meldingene mine';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Sletter alle meldinger du har sendt i direktemeldinger, gruppechatter og fellesskap, sammen med kontoen din.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Hvis du vil beholde en kopi av dataene dine, ber du om en eksport i $privacyDashboard først.';
  }

  @override
  String get dangerZoneDeleteLater => 'Slett om 14 dager';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Du kan avbryte ved å logge inn i løpet av de 14 dagene.';

  @override
  String get dangerZoneDeleteSchedule => 'Planlegg sletting';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Kontoen din slettes etter ventetiden til denne instansen. Hvis du logger inn før det, avbrytes slettingen.';

  @override
  String get dangerZoneDeleteNow => 'Slett nå';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Vil du slette kontoen din nå?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Kontoen din slettes med en gang og kan ikke gjenopprettes.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Plutonium-abonnementet ditt faktureres av Apple. Å slette kontoen avslutter det ikke, så avslutt det i App Store først.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Plutonium-abonnementet ditt faktureres av Google Play. Å slette kontoen avslutter det ikke, så avslutt det i Google Play først.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Deaktivering av kontoen din vil logge deg ut av alle økter. Du kan reaktivere kontoen din når som helst ved å logge inn igjen.';

  @override
  String get dangerZoneDeleteTitle => 'Slett konto';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Kan ikke slette konto';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Du eier disse fellesskapene. Slett hvert av dem, eller gi det til et annet medlem, før du sletter kontoen din.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Trykk på et fellesskap for å åpne innstillingene. «Slett fellesskap» ligger nederst. For å gi det bort åpner du «Medlemmer», trykker på et medlem, trykker på de tre prikkene på profilen og velger «Overfør eierskap».';

  @override
  String get claimAccountTitle => 'Fullfør registreringen av kontoen din';

  @override
  String get claimAccountDescription =>
      'Fullfør registreringen av kontoen din ved å legge til en e-postadresse og et passord. Vi sender en bekreftelseskode for å bekrefte e-postadressen før registreringen fullføres.';

  @override
  String get claimAccountEmailLabel => 'E-post';

  @override
  String get claimAccountPasswordLabel => 'Passord';

  @override
  String get claimAccountSendCode => 'Send kode';

  @override
  String get claimAccountVerifyDescription =>
      'Skriv inn koden vi sendte til e-postadressen din, for å bekrefte den. Passordet ditt blir angitt når koden er bekreftet.';

  @override
  String get claimAccountSuccess => 'Registreringen av kontoen er fullført';

  @override
  String get genericError => 'En feil oppstod';

  @override
  String get networkErrorMessage => 'Noe gikk galt. Prøv igjen.';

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
      other: '$count dager siden',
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
      one: '1 minutt siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uker siden',
      one: '1 uke siden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count minutter',
      one: 'om 1 minutt',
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
      other: 'om $count dager',
      one: 'om 1 dag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'om $count uker',
      one: 'om 1 uke',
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
  String get relativeTimeJustNow => 'akkurat nå';

  @override
  String get authorizedAppsTitle => 'Autoriserte apper';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Disse applikasjonene har fått tilgang til $productName-kontoen din.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Ingen autoriserte apper';

  @override
  String get authorizedAppsEmptyDescription =>
      'Du har ikke gitt noen apper tilgang til kontoen din.';

  @override
  String get authorizedAppsLoadError =>
      'Kunne ikke laste inn autoriserte apper';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorisert den $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Tillatelser gitt';

  @override
  String get authorizedAppsRevoke => 'Trekk tilbake';

  @override
  String get authorizedAppsRevokeTitle => 'Fjern applikasjonstilgang';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Er du sikker på at du vil fjerne tilgangen for $appName? Denne applikasjonen vil ikke lenger ha tilgang til kontoen din.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Få tilgang til den grunnleggende profilinformasjonen din (brukernavn, avatar osv.)';

  @override
  String get authorizedAppsScopeEmail => 'Vis e-postadressen din';

  @override
  String get authorizedAppsScopeGuilds => 'Se fellesskapene du er medlem av';

  @override
  String get authorizedAppsScopeConnections => 'Se dine tilkoblede kontoer';

  @override
  String get authorizedAppsScopeBot =>
      'Legg til en bot i et fellesskap med forespurte tillatelser';

  @override
  String get authorizedAppsScopeAdmin =>
      'Få tilgang til administrative endepunkter';

  @override
  String get applicationsTitle => 'Apper';

  @override
  String get applicationsCreate => 'Opprett app';

  @override
  String get applicationsCreateSubmit => 'Opprett';

  @override
  String get applicationsCreateClaimTooltip =>
      'Fullfør registreringen av kontoen din for å opprette apper.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Les dokumentasjonen ($domain)';
  }

  @override
  String get applicationsLoadError => 'Kunne ikke laste inn apper';

  @override
  String get applicationsLoadErrorDescription =>
      'Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get applicationsEmptyTitle => 'Ingen apper ennå';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Opprett din første app for å komme i gang med $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Opprettet $date';
  }

  @override
  String get applicationsName => 'Appnavn';

  @override
  String get applicationsNameHint => 'Min app';

  @override
  String get applicationsNameRequired => 'Appnavn er påkrevd';

  @override
  String get applicationsBackToList => 'Tilbake til listen';

  @override
  String get applicationsDetailLoadError => 'Kunne ikke laste inn denne appen';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Prøv igjen, eller gå tilbake til listen over apper.';

  @override
  String get applicationsId => 'App-ID';

  @override
  String get applicationsCopyId => 'Kopier ID';

  @override
  String get applicationsSecretsTitle => 'Hemmeligheter og tokens';

  @override
  String get applicationsSecretsDescription =>
      'Oppbevar disse trygt. Hvis du genererer dem på nytt, vil eksisterende integrasjoner slutte å fungere.';

  @override
  String get applicationsClientSecret => 'Klienthemmelighet';

  @override
  String get applicationsBotToken => 'Bot-token';

  @override
  String get applicationsRegenerate => 'Generer på nytt';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Vil du generere en ny klienthemmelighet?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Generere et nytt bot-token?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Hvis du genererer på nytt, blir den nåværende hemmeligheten ugyldig. Oppdater all kode som bruker den gamle verdien.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Hvis du genererer på nytt, blir det nåværende tokenet ugyldig. Oppdater all kode som bruker den gamle verdien.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klienthemmeligheten er fornyet. Oppdater all kode som bruker den gamle hemmeligheten.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot-tokenet er fornyet. Oppdater all kode som bruker det gamle tokenet.';

  @override
  String get applicationsRegenerateFailed => 'Kunne ikke fornye hemmeligheten';

  @override
  String get applicationsInfoTitle => 'Appinformasjon';

  @override
  String get applicationsInfoDescription =>
      'Grunnleggende innstillinger og tillatte omdirigerings-URI-er.';

  @override
  String get applicationsPublicBot => 'Offentlig bot';

  @override
  String get applicationsPublicBotDescription =>
      'Tillat alle å invitere denne boten til fellesskapene sine.';

  @override
  String get applicationsRequireCodeGrant =>
      'Krev autorisasjonskodeflyten i OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Krever en omdirigerings-URI og en autorisasjonskode når denne boten inviteres.';

  @override
  String get applicationsRedirectUris => 'Omdirigerings-URI-er';

  @override
  String get applicationsAddRedirect => 'Legg til omdirigering';

  @override
  String get applicationsDeleteRedirect => 'Slett omdirigerings-URI';

  @override
  String get applicationsBotProfileTitle => 'Botprofil';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tagg og utfyllende profilinformasjon for boten din.';

  @override
  String get applicationsBotAvatar => 'Botavatar';

  @override
  String get applicationsUsernameRequired => 'Brukernavn er påkrevd';

  @override
  String get applicationsUsernameTooLong =>
      'Brukernavnet kan ikke være lenger enn 32 tegn';

  @override
  String get applicationsUsernameInvalid =>
      'Brukernavn kan bare inneholde bokstaver, tall og understreker';

  @override
  String get applicationsBotUsername => 'Botbrukernavn';

  @override
  String get applicationsDiscriminator => 'Diskriminator';

  @override
  String get applicationsBotBio => 'Botbio';

  @override
  String get applicationsBotBioHint =>
      'En hjelpsom bot som gjør fantastiske ting!';

  @override
  String get applicationsNoBotBanner => 'Ingen botbanner';

  @override
  String get applicationsFriendlyBot => 'Vennlig bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Tillat brukere å sende venneforespørsler til denne boten for manuell godkjenning.';

  @override
  String get applicationsManualFriendApproval =>
      'Krev manuell godkjenning av venneforespørsler';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Venneforespørsler til denne boten må godkjennes manuelt.';

  @override
  String get applicationsOauthBuilderTitle => 'URL-bygger for OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Lag en autoriserings-URL med scopes og tillatelser.';

  @override
  String get applicationsScopes => 'Omfang';

  @override
  String get applicationsRedirectUri => 'Omdirigerings-URI';

  @override
  String get applicationsSelectRedirectUri => 'Velg en omdirigerings-URI';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Omdirigerings-URI er påkrevd fordi denne boten krever autorisasjonskodeflyten i OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Omdirigerings-URI er påkrevd når du ikke bare bruker bot-omfanget.';

  @override
  String get applicationsBotPermissions => 'Bottillatelser';

  @override
  String get applicationsAuthorizeUrl => 'Autorisasjons-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Velg omfang (og omdirigerings-URI om nødvendig)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopier autoriserings-URL';

  @override
  String get applicationsCopiedUrl => 'URL kopiert til utklippstavlen';

  @override
  String get applicationsDangerTitle => 'Faresone';

  @override
  String get applicationsDangerSubtitle =>
      'Dette kan ikke angres. Hvis du fjerner appen, slettes også boten.';

  @override
  String get applicationsDangerHelper =>
      'Når appen slettes, fjernes den og tilgangsopplysningene permanent.';

  @override
  String get applicationsDelete => 'Slett app';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Er du sikker på at du vil slette $name? Denne handlingen kan ikke angres. Alle tilknyttede data, inkludert botbrukeren, vil bli permanent slettet.';
  }

  @override
  String get applicationsDeleteFailed => 'Kunne ikke slette appen';

  @override
  String get applicationsUpdated => 'Appen er oppdatert';

  @override
  String get applicationsNoChanges => 'Ingen endringer å lagre';

  @override
  String get applicationsSearchBots => 'Apper og boter';

  @override
  String get applicationsSearchBotsDescription =>
      'Opprett og administrer apper og boter for kontoen din';

  @override
  String get applicationsSearchInfoDescription =>
      'Rediger grunnleggende appinformasjon og omdirigerings-URI-er';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Rediger botens avatar, tagg, bio, banner og virkemåte for venneforespørsler';

  @override
  String get applicationsSearchOauthDescription =>
      'Opprett en autorisasjons-URL med tilgangsomfang, omdirigeringer og bottillatelser';

  @override
  String get applicationsSearchSecretsDescription =>
      'Vis og generer nye klienthemmeligheter og bot-tokener';

  @override
  String get applicationsSearchBotsKeyword => 'Boter';

  @override
  String get applicationsSearchDocumentation => 'Dokumentasjon';

  @override
  String get blockedUsersTitle => 'Blokkerte brukere';

  @override
  String get blockedUsersDescription =>
      'Blokkerte brukere kan ikke sende deg venneforespørsler eller direktemeldinger.';

  @override
  String get blockedUsersEmptyTitle => 'Ingen blokkerte brukere';

  @override
  String get blockedUsersEmptyDescription => 'Du har ikke blokkert noen ennå.';

  @override
  String get blockedUsersLoadError => 'Kunne ikke laste blokkerte brukere';

  @override
  String get blockedUsersUnblock => 'Opphev blokkering';

  @override
  String get blockedUsersUnblockTitle => 'Opphev blokkering av bruker';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Er du sikker på at du vil fjerne blokkeringen av $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopier brukernavn';

  @override
  String get blockedUsersCopyId => 'Kopier bruker-ID';

  @override
  String get userProfileLoadError => 'Kunne ikke laste profil';

  @override
  String get userProfileLoading => 'Laster inn profil';

  @override
  String get userProfileRetry => 'Prøv igjen';

  @override
  String get userProfileMessage => 'Melding';

  @override
  String get userProfileVoiceCall => 'Taleanrop';

  @override
  String get userProfileVideoCall => 'Videosamtale';

  @override
  String get userProfileEditProfile => 'Rediger profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-ansatt';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName fellesskapsteam';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName-feilfinner';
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
    return '$productName Visionary siden $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary-ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Felles venner ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Felles fellesskap ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Felles venner';

  @override
  String get userProfileMutualCommunitiesTitle => 'Felles fellesskap';

  @override
  String get userProfileNoMutualFriends => 'Ingen felles venner funnet.';

  @override
  String get userProfileNoMutualCommunities =>
      'Ingen felles fellesskap funnet.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Kallenavn: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Åpne direktemeldingssamtale';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Du blokkerte $username. Du kan ikke sende meldinger med mindre du fjerner blokkeringen.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Opphev blokkering';

  @override
  String get userProfileOpenDm => 'Åpne direktemeldingssamtale';

  @override
  String get userProfileNoteTitle => 'Notat';

  @override
  String get userProfileNoteVisibility => '(bare synlig for deg)';

  @override
  String get userProfileNoteSave => 'Lagre';

  @override
  String get userProfileNoteDelete => 'Slett';

  @override
  String get userProfileMemberSince => 'Medlem siden';

  @override
  String get userProfileAboutMe => 'Om meg';

  @override
  String get userProfileRoles => 'Roller';

  @override
  String get memberRoleAdd => 'Legg til rolle';

  @override
  String memberRoleRemove(String roleName) {
    return 'Fjern rolle $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Denne brukeren har ingen roller i dette fellesskapet.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ingen roller ennå. Legg til roller i $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Ingen roller tilgjengelige';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Det er ingen roller å tildele i dette fellesskapet for øyeblikket, men du kan opprette en ny rolle i $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Fellesskapsinnstillinger';

  @override
  String get guildSettingsRolesTab => 'Roller';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Lokal tid';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokal tid på profilen';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Angi tidssonen din én gang slik at $productName kan holde UTC-forskyvningen oppdatert når sommertid endres. Andre brukere kan bare se UTC-forskyvningen din, ikke den nøyaktige tidssoneidentifikatoren.';
  }

  @override
  String get profileLocalTimeEditButton => 'Rediger lokal tid på profilen';

  @override
  String get profileLocalTimeTimezoneLabel => 'Tidssone';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Velg tidssonen $productName bruker til å beregne din UTC-forskyvning for lokal tid i profilen din.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Søk etter tidssoner';

  @override
  String get profileLocalTimeNotSet => 'Ikke angitt';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Andre kan bare se din nåværende UTC-forskyvning når du velger å dele lokal tid i profilen din. De ser ikke den nøyaktige tidssoneidentifikatoren, for eksempel $timezoneIdentifierExample. $productName lagrer denne identifikatoren bare for at forskyvningen skal kunne oppdateres automatisk ved overgangen til eller fra sommertid.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Alle';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Tillat alle som kan se hele profilen din, å se din lokale tid';

  @override
  String get profileLocalTimePrivacyFriends => 'Venner';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'La vennene dine se din lokale tid';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Fellesskapsmedlemmer';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'La medlemmer fra fellesskapene du er med i, se din lokale tid';

  @override
  String get userProfileSameTimeAsYou => 'Samme klokkeslett som deg';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration foran deg';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration bak deg';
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
      one: '1 minutt',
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
      one: '1 minutt',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopier brukernavn';

  @override
  String get userProfileCopyUserId => 'Kopier bruker-ID';

  @override
  String get userProfileViewMainProfile => 'Vis hovedprofil';

  @override
  String get userProfileViewCommunityProfile => 'Vis fellesskapsprofil';

  @override
  String get userProfileBlockUser => 'Blokker bruker';

  @override
  String get userProfileUnblockUser => 'Opphev blokkering av bruker';

  @override
  String get userProfileRemoveFriend => 'Fjern venn';

  @override
  String get userProfileBlockConfirmTitle => 'Blokker bruker';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Er du sikker på at du vil blokkere $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Opphev blokkering av bruker';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Er du sikker på at du vil fjerne blokkeringen av $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Fjern venn';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Er du sikker på at du vil fjerne $username som venn?';
  }

  @override
  String get userProfileFailedSaveNote => 'Kunne ikke lagre notat';

  @override
  String get userProfileChangeNickname => 'Endre kallenavn';

  @override
  String get userProfileKick => 'Fjern fra fellesskapet';

  @override
  String get userProfileBan => 'Utesteng';

  @override
  String get userProfileTimeout => 'Gi timeout';

  @override
  String get userProfileRemoveTimeout => 'Fjern timeout';

  @override
  String get userProfileTransferOwnership => 'Overfør eierskap';

  @override
  String get userProfileReportMessage => 'Rapporter melding';

  @override
  String get userProfileReportUserProfile => 'Rapporter profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Kjenn ut $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Er du sikker på at du vil kjenne ut $username? De kan bli med igjen med en ny invitasjon.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Fjern tidsavbrudd?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Fjerning av tidsavbruddet vil tillate $username å sende meldinger, reagere og bli med i stemmekanaler igjen.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Overfør eierskap?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Overfør eierskap av dette fellesskapet til $username? Dette er ugjenkallelig, og du vil miste alle eierprivilegier.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Bannlys $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Varighet for utestengelse';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Egendefinert varighet (sekunder)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Alle verdier fra $min til $max sekunder';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Slett meldingshistorikk';

  @override
  String get userProfileBanDeleteNone => 'Ikke slett noen';

  @override
  String get userProfileBanDelete24h => 'Siste 24 timer';

  @override
  String get userProfileBanDelete7d => 'Siste 7 dager';

  @override
  String get userProfileBanReasonLabel => 'Årsak (valgfritt)';

  @override
  String get userProfileBanReasonHint => 'Skriv inn en grunn for utestengelsen';

  @override
  String get userProfileBanSubmit => 'Utesteng medlem';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Tidsavbrudd for $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Varighet på timeout';

  @override
  String get userProfileTimeoutSubmit => 'Tidsavbrudd for medlem';

  @override
  String get userProfileNicknameLabel => 'Kallenavn';

  @override
  String get userProfileNicknameHint => 'Skriv inn et kallenavn';

  @override
  String get userProfileNicknameSave => 'Lagre';

  @override
  String userProfileKickSuccess(String username) {
    return 'Sparket $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Bannlyst $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Tidsavbrudd for $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Fjernet tidsavbrudd for $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Kallenavn oppdatert';

  @override
  String get userProfileTransferSuccess => 'Eierskap overført';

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
  String get duration3Days => '3 dager';

  @override
  String get duration5Days => '5 dager';

  @override
  String get duration1Week => '1 uke';

  @override
  String get duration2Weeks => '2 uker';

  @override
  String get duration1Month => '1 måned';

  @override
  String get durationCustom => 'Egendefinert …';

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
  String get typingIndicatorMultiple => 'Flere skriver …';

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
  String get typingIndicatorHandful => 'En håndfull tastaturkrigere samles...';

  @override
  String get typingIndicatorSymphony => 'En symfoni av tastetrykk er i gang...';

  @override
  String get typingIndicatorFiesta =>
      'Det er en fullverdig skrivefiesta her inne';

  @override
  String get typingIndicatorApocalypse => 'Oi, det er en skrive-apokalypse';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Så bra at du er her, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Velkommen, $username! Gjør deg hjemme.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hei, $username! Hyggelig å ha deg her.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hei, $username! Bli med når du er klar.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hei, $username! Så hyggelig å se deg her!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hei, $username! Håper du trives.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hei, $username! Velkommen skal du være!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Så bra at du kom, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Velkommen inn, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Velkommen, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Velkommen, $username! Vi er glade for at du er her.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Velkommen, $username! Håper du trives her.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Velkommen, $username! Den neste samtalen din starter her.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Velkommen, $username. Vi er glade for å ha deg her.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Hyggelig å se deg, $username! Velkommen skal du være.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Du er her, $username! Godt å ha deg med oss.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Du er fremme, $username! La oss komme i gang.';
  }

  @override
  String get relativeTimeShortNow => 'nå';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}m',
      one: '1m',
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
      other: '${count}mnd',
      one: '1mnd',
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
  String get linkedDevicesTitle => 'Mine enheter';

  @override
  String get linkedDevicesDescription =>
      'Se alle enheter som er logget inn på kontoen din. Trekk tilbake økter du ikke kjenner igjen.';

  @override
  String get linkedDevicesCurrentDevice => 'Denne enheten';

  @override
  String get linkedDevicesOtherDevices => 'Andre enheter';

  @override
  String get linkedDevicesEnterSelection => 'Gå inn i valgmodus';

  @override
  String get linkedDevicesExitSelection => 'Avslutt valgmodus';

  @override
  String get linkedDevicesSelectAll => 'Merk alt';

  @override
  String get linkedDevicesClearSelection => 'Fjern markering';

  @override
  String get linkedDevicesRevokeTooltip => 'Trekk tilbake tilgang for enhet';

  @override
  String get linkedDevicesSignOutAll => 'Logg ut fra alle andre enheter';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logg ut $count enheter',
      one: 'Logg ut 1 enhet',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logg ut $count enheter',
      one: 'Logg ut 1 enhet',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Logg ut fra alle andre enheter';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dette vil logge ut de valgte enhetene fra kontoen din. Du må logge inn igjen på disse enhetene.',
      one:
          'Dette vil logge ut den valgte enheten fra kontoen din. Du må logge inn igjen på den enheten.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Dette vil logge ut de valgte enhetene fra kontoen din. Du må logge inn igjen på disse enhetene.';

  @override
  String get linkedDevicesSignOutConfirm => 'Fortsett';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Du må logge inn igjen på alle utloggede enheter';

  @override
  String get linkedDevicesLoadErrorTitle => 'Nettverksfeil';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Vi har problemer med å koble til tid-rom-kontinuumet. Vennligst sjekk tilkoblingen din og prøv igjen.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enheter trukket tilbake',
      one: 'Enhet trukket tilbake',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Kunne ikke logge ut. Prøv igjen.';

  @override
  String get linkedDevicesUnknownOs => 'Ukjent OS';

  @override
  String get linkedDevicesUnknownPlatform => 'Ukjent plattform';

  @override
  String get linkedDevicesViewDetails => 'Vis detaljer';

  @override
  String get linkedDevicesDetailsTitle => 'Enhetsdetaljer';

  @override
  String get linkedDevicesDetailsDevice => 'Enhet';

  @override
  String get linkedDevicesDetailsClient => 'Klient';

  @override
  String get linkedDevicesDetailsLocation => 'Sted';

  @override
  String get linkedDevicesDetailsIp => 'IP-adresse';

  @override
  String get linkedDevicesDetailsLastUsed => 'Sist brukt';

  @override
  String get linkedDevicesCurrentSession => 'Gjeldende økt';

  @override
  String get linkedDevicesUnknown => 'Ukjent';

  @override
  String get slowmodeStatusEnabled => 'Sakte modus er aktivert';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Sakte modus er aktiv ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Sakte modus er satt til $durationLabel, men du er unntatt.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Sakte modus er satt til $durationLabel. Vent før du sender en ny melding.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Sakte modus er satt til $durationLabel for denne kanalen.';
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
      'Du kan ikke sende meldinger i denne kanalen.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systemkunngjøringer fra $productName-ansatte. Du kan ikke svare her.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Sending av meldinger er midlertidig satt på pause i dette fellesskapet.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Du har timeout. Meldinger, reaksjoner og tale er satt på pause til timeouten er over.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Du må fullføre registreringen av kontoen din for å sende meldinger i dette fellesskapet.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Du må bekrefte e-postadressen din for å sende meldinger i dette fellesskapet.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Kontoen din er for ny til å sende meldinger i dette fellesskapet.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Du har ikke vært medlem av dette fellesskapet lenge nok til å sende meldinger.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Bekreft e-post';

  @override
  String get accountLimitedNotice =>
      'Meldinger er satt på pause for kontoen din. Sjekk e-posten din for et raskt steg så du kan fortsette.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS-en min kom ikke frem';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Send e-post til $supportEmail, så ser en person på kontoen din. Du kan også svare på e-posten vi sendte deg.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Landet du er i';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopier detaljer';

  @override
  String get messagingPausedHelpEmailSupport => 'Send e-post til kundestøtte';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Konto-ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Brukernavn: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto opprettet: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Land: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Disse filene er for store til å sendes sammen';

  @override
  String get chatAttachmentDropToUpload => 'Slipp filer for å laste opp';

  @override
  String get chatAttachmentDropToSend => 'Slipp filer for å sende nå';

  @override
  String get voiceMessageTitle => 'Talemelding';

  @override
  String get voiceMessageHoldHint =>
      'Hold for å ta opp. Dra til søppel for å slette, sveip opp for å låse, eller slipp for å sende.';

  @override
  String get voiceMessageDiscard => 'Forkast talemelding';

  @override
  String get voiceMessageSend => 'Send talemelding';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kan ikke starte opptak. Tillat mikrofontilgang.';

  @override
  String get voiceMessageMicInUse =>
      'Forlat anropet for å ta opp en talemelding.';

  @override
  String get voiceMessageRecordingFailed => 'Opptak mislyktes. Prøv igjen.';

  @override
  String get voiceMessageSendFailed =>
      'Kan ikke sende talemelding. Prøv igjen.';

  @override
  String get voiceMessagePlay => 'Spill av';

  @override
  String get voiceMessagePause => 'Pause';

  @override
  String get voiceMessageSeekForward => 'Spol fremover';

  @override
  String get voiceMessageSeekBackward => 'Spol tilbake';

  @override
  String get chatAttachmentEditTitle => 'Rediger vedlegg';

  @override
  String get chatAttachmentFilenameLabel => 'Filnavn';

  @override
  String get chatAttachmentDescriptionLabel => 'Beskrivelse';

  @override
  String get chatAttachmentDescriptionHint => 'Valgfri alt-tekst';

  @override
  String get chatAttachmentSpoilerLabel => 'Merk som spoiler';

  @override
  String get chatAttachmentRemove => 'Fjern vedlegg';

  @override
  String get chatAttachmentDownload => 'Last ned';

  @override
  String get chatAttachmentDownloadedToast => 'Lagret i bilder';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Kunne ikke laste ned vedlegg';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName trenger tilgang til bildebiblioteket ditt for å lagre dette vedlegget.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Vedlegg utløpt';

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
      other: 'Vis ($count rader)',
      one: 'Vis ($count rad)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skjul ($count rader)',
      one: 'Skjul ($count rad)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count linjer igjen)',
      one: '... ($count linje igjen)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count rader igjen)',
      one: '... ($count rad igjen)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Vis hele filen';

  @override
  String get chatTextualPreviewChangeLanguage => 'Endre språk';

  @override
  String get chatTextualPreviewSearchLanguage => 'Søk etter språk…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaksutheving';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Ingen resultater funnet';

  @override
  String get chatTextualPreviewMoreOptions => 'Flere alternativer';

  @override
  String get chatTextualPreviewWrapText => 'Bryt tekst';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Filen er for stor for forhåndsvisning i chatten (grense $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Kan ikke laste inn forhåndsvisning.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Ren tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopier';

  @override
  String get chatAttachmentSourceGallery => 'Galleri';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Bla gjennom filer';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Vis spoiler';

  @override
  String get matureMediaRevealButton => 'Vis';

  @override
  String get matureMediaRevealLabel => 'Vis sensitive medier';

  @override
  String get matureMediaAppLockedLabel =>
      'Sensitive medier er skjult på iPhone og iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Sensitive medier er skjult for kontoen din.';

  @override
  String get matureContentTitle => 'Voksent innhold';

  @override
  String get matureCommunityTitle => 'Fellesskap med voksent innhold';

  @override
  String get matureCategoryTitle => 'Kategori med voksent innhold';

  @override
  String get matureChannelTitle => 'Kanal med voksent innhold';

  @override
  String get communityContentWarningTitle =>
      'Advarsel om innhold i fellesskapet';

  @override
  String get categoryContentWarningTitle => 'Innholdsvarsel for kategori';

  @override
  String get channelContentWarningTitle => 'Advarsel om kanalinnhold';

  @override
  String get defaultContentWarningBody => 'Dette inneholder sensitivt innhold.';

  @override
  String get matureCommunityBody =>
      'Dette fellesskapet er merket for voksent innhold og kan inneholde materiale som kan være upassende for enkelte brukere.';

  @override
  String get matureCategoryBody =>
      'Denne kategorien er merket for voksent innhold og kan inneholde materiale som kan være upassende for enkelte brukere.';

  @override
  String get matureChannelBody =>
      'Denne kanalen er merket for voksent innhold og kan inneholde materiale som kan være upassende for enkelte brukere.';

  @override
  String get matureVoiceChannelBody =>
      'Denne talekanalen er merket for voksent innhold og kan inneholde materiale som kan være upassende for enkelte brukere.';

  @override
  String get matureLinkChannelBody =>
      'Denne lenkekanalen er merket for voksent innhold og kan åpne materiale som kan være upassende for enkelte brukere.';

  @override
  String get matureCommunityUnavailableBody =>
      'Dette fellesskapet med voksent innhold er ikke tilgjengelig for kontoen din.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Denne kategorien med voksent innhold er ikke tilgjengelig for kontoen din.';

  @override
  String get matureChannelUnavailableBody =>
      'Denne kanalen med voksent innhold er ikke tilgjengelig for kontoen din.';

  @override
  String get matureContentAppLockedBody =>
      '18+-innhold er slått av på iPhone og iPad. For å se fellesskap og kanaler merket 18+ her, åpne Fluxer på nettet eller på datamaskinen, gå til «Personvern» i innstillingene og slå på «Tillat 18+-innhold på iPhone og iPad».';

  @override
  String get matureMessageHiddenPreview => 'Melding i en 18+-kanal';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer er ikke tilgjengelig på denne kontoen';

  @override
  String get ageRangeUnderMinimumBody =>
      'Aldersgruppen som Apple Account deler, er under 13 år. Fluxer er bare for personer som er 13 år eller eldre.';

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
  String get matureContentProceedButton => 'Fortsett';

  @override
  String get matureContentUnderstandButton => 'Jeg forstår';

  @override
  String get matureContentOpenLinkButton => 'Åpne lenke';

  @override
  String get sensitiveContentFriendDmLabel => 'Direktemeldinger fra venner';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Direktemeldinger fra andre';

  @override
  String get sensitiveContentGuildLabel => 'Meldinger i fellesskapskanaler';

  @override
  String get sensitiveContentFilterShow => 'Vis';

  @override
  String get sensitiveContentFilterBlur => 'Gjør uskarp';

  @override
  String get sensitiveContentFilterBlock => 'Blokker';

  @override
  String get sensitiveContentResetButton => 'Tilbakestill';

  @override
  String get sensitiveContentSaveButton => 'Lagre';

  @override
  String get sensitiveContentAppLockedHint =>
      'For å velge «Vis» her, åpne Fluxer på nettet eller på datamaskinen, gå til «Personvern» i innstillingene og slå på «Tillat 18+-innhold på iPhone og iPad».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return 'Laster opp $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Utløper $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Utløper mellom $start og $end';
  }

  @override
  String get connectionsTitle => 'Tilkoblinger';

  @override
  String connectionsDescription(String productName) {
    return 'Koble eksterne kontoer og domener til $productName-profilen din. Verifiserte tilkoblinger vil bli vist på profilen din for andre å se.';
  }

  @override
  String get connectionsEmptyTitle => 'Ingen tilkoblinger ennå';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Koble til Bluesky-kontoen din eller verifiser domene-eierskap for å vise dem på profilen din.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifiser domene-eierskap for å vise det på profilen din.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domene';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Legg til Bluesky-tilkobling';

  @override
  String get connectionsAddDomainAriaLabel => 'Legg til domenetilkobling';

  @override
  String get connectionEdit => 'Rediger';

  @override
  String get connectionRemove => 'Fjern';

  @override
  String get connectionVerifiedLabel => 'Denne tilkoblingen er bekreftet.';

  @override
  String get connectionUnverifiedLabel =>
      'Denne tilkoblingen er ikke bekreftet.';

  @override
  String get connectionAddTitle => 'Legg til tilkobling';

  @override
  String get connectionTypeLabel => 'Tilkoblingstype';

  @override
  String get connectionHandleLabel => 'Brukernavn';

  @override
  String get connectionDomainLabel => 'Domene';

  @override
  String get connectionHandlePlaceholder => 'brukernavn.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'eksempel.no';

  @override
  String get connectionAlreadyExists => 'Du har allerede denne tilkoblingen.';

  @override
  String get connectionConnectBluesky => 'Koble til med Bluesky';

  @override
  String get connectionContinue => 'Fortsett';

  @override
  String get connectionVerifyTitle => 'Bekreft tilkobling';

  @override
  String get connectionVerifyInstructions =>
      'Bruk oppføringen nedenfor for å bevise domeneeierskap.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT-oppføring';

  @override
  String get connectionDnsHostLabel => 'Vert';

  @override
  String get connectionDnsValueLabel => 'Verdi';

  @override
  String get connectionCopyHost => 'Kopier vert';

  @override
  String get connectionCopyValue => 'Kopier verdi';

  @override
  String get connectionCopied => 'Kopiert!';

  @override
  String get connectionTokenFileTitle =>
      'Gjør token-filen tilgjengelig på nettstedet';

  @override
  String get connectionTokenFileDescription =>
      'Last ned **fluxer-verification** og plasser den i **.well-known**-mappen din slik at vi kan validere domenet.';

  @override
  String get connectionTokenFileDownload => 'Last ned fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Filen inneholder verifikasjonstokenet vi vil hente fra **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Lagre fluxer-verification';

  @override
  String get connectionVerifyButton => 'Bekreft';

  @override
  String get connectionBack => 'Tilbake';

  @override
  String get connectionEditTitle => 'Rediger tilkobling';

  @override
  String get connectionEditDescription =>
      'Velg hvem som kan se denne tilkoblingen på profilen din.';

  @override
  String get connectionVisibilityEveryone => 'Alle';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Tillat alle å se denne tilkoblingen på profilen din';

  @override
  String get connectionVisibilityFriends => 'Venner';

  @override
  String get connectionVisibilityFriendsDesc =>
      'La vennene dine se denne tilkoblingen';

  @override
  String get connectionVisibilityCommunityMembers => 'Fellesskapsmedlemmer';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'La medlemmer fra fellesskapene du er med i, se denne tilkoblingen';

  @override
  String get connectionRemoveTitle => 'Fjern tilkobling';

  @override
  String get connectionRemoveDescription =>
      'Er du sikker på at du vil fjerne denne tilkoblingen? Denne handlingen kan ikke angres.';

  @override
  String get connectionRemoveConfirm => 'Fjern';

  @override
  String get connectionsLoadError => 'Kunne ikke laste tilkoblinger';

  @override
  String get connectionsReorderError => 'Kunne ikke oppdatere rekkefølge';

  @override
  String get connectionInitiateFailed =>
      'Kunne ikke starte verifisering. Prøv igjen.';

  @override
  String get connectionVerifyFailed =>
      'Kunne ikke verifisere. Sjekk DNS-oppføringen din og prøv igjen.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Kunne ikke starte Bluesky-autorisasjon.';

  @override
  String get connectionUpdateFailed => 'Kunne ikke oppdatere tilkobling';

  @override
  String get connectionRemoveFailed => 'Kunne ikke fjerne tilkobling';

  @override
  String get connectionTokenSavedToast => 'Lagret fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'Kunne ikke lagre fil';

  @override
  String get connectionEnterHandle => 'Skriv inn et Bluesky-håndtak.';

  @override
  String get connectionEnterDomain => 'Skriv inn et domene.';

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
      'Velg systemets utseende eller et mørkt, kullsvart eller lyst utseende.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Høyt dynamisk område';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontroller hvordan HDR-bilder vises på HDR-kompatible skjermer.';

  @override
  String get lookAndFeelHdrFullName => 'Fullt dynamisk område';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Vis HDR-bilder med full lysstyrke og fargespekter.';

  @override
  String get lookAndFeelHdrStandardName => 'Standard dynamisk område';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Tilpass tonene i HDR-bilder til standard dynamisk område for å redusere maksimal lysstyrke.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Visningsmodus for høyt dynamisk område';

  @override
  String get lookAndFeelThemeDark => 'Mørkt tema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Mørkt tema (eldre versjon)';

  @override
  String get lookAndFeelThemeCoal => 'Kull-tema';

  @override
  String get lookAndFeelThemeLight => 'Lyst tema';

  @override
  String get lookAndFeelThemeSystem => 'Systemtema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synkroniser tema på tvers av enheter';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Når aktivert, synkroniseres temainnstillinger til alle enhetene dine. Når deaktivert, vil denne enheten bruke sin egen temainnstilling.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Systemtema deaktiverer automatisk synkronisering for å spore systemets preferanser på denne enheten.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Kunne ikke synkronisere tema til kontoen din. Prøv igjen.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Temafarger';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Tilpass enkeltfarger i temaet for denne enheten.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Redigerer $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synkronisering med temastudio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Bruk farger fra temastudio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Når dette er på, brukes fargeendringer fra temastudio på datamaskinen også på denne enheten. Når det er av, beholder denne enheten sine egne farger.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Send fargeendringer til temastudio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Når dette er på, synkroniseres farger du endrer her til temastudio på de andre enhetene dine. Når det er av, beholder temastudio på datamaskinen sine egne farger.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Fargeendringer fra temastudio på datamaskinen brukes ikke på denne enheten.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Viktigste farger';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Hvis du har valgt et bakgrunnsbilde i chatten, ser du ikke denne fargen.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Tilbakestill alle farger for $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Tilbakestille temafarger?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Dette fjerner de egendefinerte fargene dine for $mode på denne enheten.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Merkevare og knapper';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat og meldinger';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Sidepaneler og navigasjon';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Toppfelt';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Innbygginger og omtaler';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Aksenter og varsler';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Flater og kontroller';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skalering av skrift i chat';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Juster skriftstørrelsen i chatten.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Skriftstørrelse for chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Appens zoomnivå';

  @override
  String get lookAndFeelAppZoomDescription => 'Juster appens zoomnivå.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Bakgrunnsbilde for samtale';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Velg en bakgrunn for chatten. Denne beholdes på denne enheten.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Denne innstillingen beholdes på denne enheten';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Chatbakgrunn lagres kun på denne enheten og synkroniseres ikke til andre enheter.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Standard';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Egendefinert bilde';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Stjernefelt';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Farge $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Fargeovergang $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Dempet bakgrunn';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Kunne ikke angi bildet som bakgrunn.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Meldinger';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Velg hvordan meldinger vises i chatkanaler.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Avstand mellom meldingsgrupper';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Visningsmodus for meldinger';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Komfortabel';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Romslig oppsett med tydelig visuelt skille mellom meldinger.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Kompakt';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Viser flest mulig meldinger med minimal avstand.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Skjul brukeravatarer';

  @override
  String get lookAndFeelInterfaceTitle => 'Grensesnitt';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Tilpass grensesnittelementer og -atferd.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Skriveindikatorer i kanallisten';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Velg hvordan skriveindikatorer vises i kanallisten når noen skriver i en kanal.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Skriveindikator + avatarer';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Vis skriveindikator med brukeravatarer i kanallisten';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Kun skriveindikator';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Vis kun skriveindikatoren uten avatarer';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Skjult';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Ikke vis skriveindikatorer i kanallisten';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Vis skriving i valgt kanal';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Når deaktivert (standard), vises ikke skriveindikatorer i kanalen du ser på.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'generelt';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Tastaturtips';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Kontroller om hint for tastatursnarveier vises i verktøytips.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Skjul tastaturhint i verktøytips';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Når aktivert, skjules snarvei-ikoner i verktøytips.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Serverliste';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfigurer hvordan serverlisten viser direktemeldinger.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fellesskap er midlertidig utilgjengelige på grunn av en feil med fluxkondensatoren.',
      one:
          '1 fellesskap er midlertidig utilgjengelig på grunn av en feil med fluxkondensatoren.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Fellesskapet er midlertidig utilgjengelig';

  @override
  String get guildUnavailableDescription =>
      'Noe gikk galt. Vi jobber med saken.';

  @override
  String get guildNotFoundTitle => 'Dette er ikke fellesskapet du leter etter.';

  @override
  String get guildNotFoundDescription =>
      'Fellesskapet du leter etter kan ha blitt slettet, eller du har kanskje ikke tilgang til det.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName er for øyeblikket kun tilgjengelig for ansatte i $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'midlertidig utilgjengelig';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Kollaps DM-er til mappe';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Når aktivert, kollapses uleste DM-er i serverlisten til en mappe på $productName-knappen. Klikk på $productName-knappen mens du er på DM-siden for å utvide eller kollapse mappen.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Åpne fellesskap i den siste kanalen du så';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Når du trykker på et fellesskap, kommer du direkte til den siste kanalen du så der. Sveip til høyre for å se kanallisten.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalliste';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Styr hvordan indikatorer for uleste meldinger vises for dempede kanaler i kanallister.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Vis ulest-indikator på dempede kanaler';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Når aktivert, viser dempede kanaler en svak ulest indikator på venstre side. Nevnelser vises fortsatt uavhengig av denne innstillingen.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktiv nå';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Kontroller hvordan Aktiv nå vises i appen.';

  @override
  String get lookAndFeelShowActiveNowLabel => 'Vis «Aktiv nå» på startskjermen';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Vis «Aktiv nå» på startskjermen for å se venner som er aktive i talesamtaler. Du får en forhåndsvisning, informasjon om kanalen, oversikt over hvem som er der, og en rask måte å bli med på.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Kontroller synligheten av favoritter i hele appen.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Når aktivert, kan du favorittmerke kanaler, og de vil vises i Favoritter-seksjonen. Når deaktivert, vil alle favorittrelaterte UI-elementer (knapper, menyelementer) være skjult. Dine eksisterende favoritter vil bli bevart.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Stjernemarker kanaler fra chattoppen for å ha dem her.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Din personlige plass for rask tilgang til kanaler, direktemeldinger og gruppechatter du liker. Trykk på stjernen på en kanal for å legge den til her.';

  @override
  String get favoritesWelcomeTip =>
      'Ikke noe for deg? Slå det av når som helst.';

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
  String get favoritesCreateCategory => 'Opprett kategori';

  @override
  String get favoritesCategoryNameLabel => 'Kategorinavn';

  @override
  String get favoritesHideMutedChannels => 'Skjul dempede kanaler';

  @override
  String get favoritesShowMutedChannels => 'Vis dempede kanaler';

  @override
  String get favoritesSetNickname => 'Angi kallenavn';

  @override
  String get favoritesNicknameLabel => 'Kallenavn';

  @override
  String get favoritesSaveNickname => 'Lagre kallenavn';

  @override
  String get favoritesMoveToCategory => 'Flytt til kategori';

  @override
  String get favoritesUncategorized => 'Ukategorisert';

  @override
  String get favoritesOtherCategory => 'Annet';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Dette vil skjule alle favorittrelaterte UI-elementer, inkludert knapper og menyelementer. Dine eksisterende favoritter vil bli bevart og kan aktiveres igjen når som helst fra Innstillinger > Avansert > Utseende.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direktemelding';

  @override
  String get messagesMediaDisplayGroupTitle => 'Visning';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Kontroller hvordan meldinger, medier og annet innhold vises.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medier';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Tilpass innstillinger og knapper for mediestørrelse.';

  @override
  String get messagesMediaInputGroupTitle => 'Inndata';

  @override
  String get messagesMediaInputGroupDescription =>
      'Tilpass innstillinger for meldingsinndata.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Sidefelt';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfigurer hvordan fellesskapets sidefelt vises.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Skjul dempede kanaler som standard';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Skjul automatisk dempede kanaler i sidefeltet når du blir med i nye fellesskap';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Skjule dempede kanaler som standard?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Dempede kanaler skjules automatisk i nye fellesskap du blir med i. Vil du også bruke denne innstillingen på alle dine eksisterende fellesskap?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Slutte å skjule dempede kanaler som standard?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Nye fellesskap du blir med i, vil ikke lenger automatisk skjule dempede kanaler. Vil du også vise dempede kanaler i alle dine eksisterende fellesskap?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Bruk på alle fellesskap';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Vis i alle fellesskap';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Kun nye fellesskap';

  @override
  String get messagesMediaDisplaySectionTitle => 'Medievisning';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Kontroller hvordan bilder, videoer og andre medier vises. Alle medier blir endret størrelse og konvertert. Ekstremt store filer som ikke kan komprimeres til en forhåndsvisning, vil ikke bli innebygd uavhengig av disse innstillingene.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Når postet som lenker til chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Når de lastes opp direkte til $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle =>
      'Forhåndsvisning av lenker';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Kontroller hvordan nettstedslenker forhåndsvises i chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Vis innebygd innhold og forhåndsvis lenker til nettsteder';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaksjoner';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfigurer emojireaksjoner på meldinger';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Vis emojireaksjoner på meldinger';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoilerinnhold';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Kontroller hvordan spoilerinnhold vises';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Vis spoilerinnhold';

  @override
  String get messagesMediaSpoilersOnClickName => 'Ved klikk';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Vis spoilerinnhold ved klikk';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'I kanaler jeg modererer';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Vis alltid spoilerinnhold i kanaler der du har \"Administrer meldinger\"-tillatelsen';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Alltid';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Vis alltid spoilerinnhold';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Innstillinger for medienstørrelse';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Tilpass den maksimale visningsstørrelsen for innebygd og vedlagt media. Mindre størrelser bruker mindre skjermplass, mens større størrelser viser mer detaljer.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media fra lenker (innebygginger)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Opplastede vedlegg';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Mindre medienstørrelse';

  @override
  String get messagesMediaSizeComfortableName => 'Komfortabel (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Større medienstørrelse med mer detaljer';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-atferd';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Kontroller hvordan GIF-er settes inn i chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Send GIF-er automatisk når de er valgt';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kameranedlastinger';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Velg om bilder og videoer tatt med kameraet i appen skal lagres på enheten din';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Lagre til enhet';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Autofullføring av uttrykk (kolon-autofullføring)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Kontroller hva som vises i autofullføringen av uttrykk når du skriver kolon. Tilpass hvilke forslag som vises for å matche dine preferanser.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Vis standardemojier i autofullføring av uttrykk';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Vis egendefinerte emojier i autofullføring av uttrykk';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Vis klistremerker i autofullføring av uttrykk';

  @override
  String get accessibilitySaturationTitle => 'Metning';

  @override
  String get accessibilityVisualGroupTitle => 'Visuelt';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Understrek alltid lenker';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Vis alternativ tekst på bilder';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Vis alternativ tekst under bilder når det er tilgjengelig.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Demp gjennomstreket tekst';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Forhåndsvisninger av direktemeldinger';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Forhåndsvisningsmodus for direktemeldinger';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Alle meldinger';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Vis forhåndsvisninger av meldinger for alle direktemeldingssamtaler';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Kun uleste direktemeldinger';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Vis bare forhåndsvisninger for direktemeldingssamtaler med uleste meldinger';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Ingen';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Ikke vis forhåndsvisninger av meldinger i listen over direktemeldingssamtaler';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Skjermleser';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Kontroller hvordan $productName fungerer med skjermlesere.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Les opp nye meldinger';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'La skjermlesere kunngjøre nye meldinger når de kommer inn i den åpne kanalen. Varsellyder påvirkes ikke.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekst til tale';

  @override
  String get accessibilityTtsGroupDescription =>
      'Velg hastighet for opplesing av tekst.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Avspillingshastighet for tale';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Spill av prøve';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Stopp lydprøven';

  @override
  String get accessibilityPreviewButtonLabel => 'Forhåndsvisningsknapp';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Slik vises lenker: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Forhåndsvisning av bruker';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tastatur';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Vis fokusring på chattefeltet';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Esc-tasten avslutter tastaturmodus';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Vis snarveier for hurtigmeny';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Bekreft før anrop startes';

  @override
  String get accessibilityAnimationGroupTitle => 'Animasjon';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Redusert bevegelse er på, så animasjoner er som standard satt på pause. Du kan fortsatt slå på hvilken som helst av dem for å spille den av.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Spill av animerte emojier';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Spill av GIF-er automatisk';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Spill av GIF-er automatisk når $productName er i fokus';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Spiller av til tross for redusert bevegelse.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Satt på pause på grunn av redusert bevegelse. Slå på for å fortsette avspillingen av animerte emojier.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Satt på pause på grunn av redusert bevegelse. Slå på for å fortsette avspillingen av GIF-er.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Klistremerkeanimasjoner';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Innstillinger for klistremerkeanimasjon';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Animer alltid';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Klistremerker vil alltid animeres';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animer ved interaksjon';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Klistremerker animeres når du trykker på dem';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Klistremerker animeres når du holder musepekeren over dem eller samhandler med dem';

  @override
  String get accessibilityStickerNeverAnimateName => 'Aldri animer';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Klistremerker vil aldri animeres';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Animerer alltid til tross for redusert bevegelse.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Redusert bevegelse begrenser klistremerker til å animere ved interaksjon. Velg «Animer alltid» for å overstyre.';

  @override
  String get accessibilityMotionGroupTitle => 'Bevegelse';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synkroniser innstilling for redusert bevegelse med systemet';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Bruk enhetens systeminnstilling for redusert bevegelse, eller tilpass den nedenfor.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Reduser bevegelse';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Deaktiver animasjoner og overganger. Kontrolleres for øyeblikket av systeminnstillingene dine.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Deaktiver animasjoner og overganger i hele appen.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Du styrer animerte emojier, GIF-er og klistremerker i fanen Animasjon.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Starte samtale?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Er du sikker på at du vil starte denne samtalen?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Start samtale';

  @override
  String get accessibilityTtsSampleDescription =>
      'Hør eksempelteksten lest opp med valgt hastighet.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, jeg er fra fremtiden. Jeg kom hit i en tidsmaskin du fant opp. Nå trenger jeg hjelpen din for å komme tilbake til 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Talelydsyntese er ikke tilgjengelig på denne enheten.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Avspilling av tale mislyktes. Prøv igjen, eller sjekk at lydutgangen fungerer.';

  @override
  String get ttsSubstitutionUnknownUser => 'ukjent bruker';

  @override
  String get ttsSubstitutionUnknownRole => 'ukjent rolle';

  @override
  String get ttsSubstitutionUnknownChannel => 'ukjent kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'kodeblokk';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'skråstrek $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName sa: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Som svar til $replyAuthorName sa $authorName: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'sendte et klistremerke';

  @override
  String get ttsSentAttachment => 'sendte et vedlegg';

  @override
  String ttsSentAttachments(int count) {
    return 'sendte $count vedlegg';
  }

  @override
  String get ttsSentEmbed => 'sendte et innebygd element';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author sendte $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Sendte et vedlegg';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username festet en melding i denne kanalen.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username la til $userName i gruppen.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username la til noen i gruppen.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username har forlatt gruppen.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username fjernet $userName fra gruppen.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username fjernet noen fra gruppen.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username endret kanalnavnet til $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username endret kanalnavnet.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username endret kanalikonet.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username startet en samtale.';
  }

  @override
  String get systemCallJoinTheCall => 'Bli med i samtalen';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username startet en samtale som varte i $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Du gikk glipp av en samtale fra $username som varte i $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Du gikk glipp av en samtale fra $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'noen sekunder';

  @override
  String get systemCallDurationMinute => 'ett minutt';

  @override
  String get systemCallDurationOneYear => '1 år';

  @override
  String get systemCallDurationOneMonth => '1 måned';

  @override
  String get systemCallDurationOneWeek => '1 uke';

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
    return '$count uker';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dager';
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
    return 'Oppdater $productName for å se denne meldingen.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Bekreftelse av taletilkobling';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du er allerede koblet til denne stemmekanalen fra $count andre enheter. Hva vil du gjøre?',
      one:
          'Du er allerede koblet til denne stemmekanalen fra én annen enhet. Hva vil du gjøre?',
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
  String get voiceConnectionConfirmSwitch => 'Bytt til denne enheten';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Bare bli med (behold andre tilkoblinger)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Ikke gjør noe, jeg vil ikke bli med';

  @override
  String get voiceJoinFailedTitle => 'Kunne ikke bli med i tale';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Kunne ikke koble fra de andre enhetene dine. Prøv igjen om et øyeblikk.';

  @override
  String get voiceChannelJoin => 'Bli med i talekanal';

  @override
  String get voiceCallJoin => 'Bli med i samtalen';

  @override
  String get voiceChannelJoinConnect => 'Koble til tale';

  @override
  String get voiceChannelNoConnectPermission =>
      'Du har ikke tillatelse til å bli med i denne talekanalen';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Innhold fra mikrofon, kamera og skjermdeling er ende-til-ende-kryptert.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Innhold fra mikrofon, kamera og skjermdeling er ende-til-ende-kryptert.';

  @override
  String get voiceChannelE2eeBroken =>
      'Ende-til-ende-kryptering er utilgjengelig fordi en deltaker som ikke støttes, er i denne talekanalen.';

  @override
  String get voiceCallE2eeBroken =>
      'Ende-til-ende-kryptering er utilgjengelig fordi en deltaker som ikke støttes, er med i samtalen.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Denne klienten må oppdateres før du blir med i denne krypterte samtalen.';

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
      'Kunne ikke starte mikrofonen din. Du er fortsatt i samtalen.';

  @override
  String get voiceChannelStatusConnecting => 'Kobler til …';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobil enhet';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Datamaskin';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Fellesskapet dempet';

  @override
  String get voiceParticipantTooltipMuted => 'Dempet';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Fellesskapet døvet';

  @override
  String get voiceParticipantTooltipDeafened => 'Lyden er slått av';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Tilkobling: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deltakere',
      one: '1 deltaker',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Forlat';

  @override
  String get voiceControlMute => 'Dempe';

  @override
  String get voiceControlUnmute => 'Slå på lyden';

  @override
  String get voiceControlDeafen => 'Slå av lyden';

  @override
  String get voiceControlUndeafen => 'Slå på lyden';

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
  String get voiceControlFlipCamera => 'Bytt kamera';

  @override
  String get voiceControlScreenShare => 'Skjermdeling';

  @override
  String get voiceScreenShareNotificationText => 'Deler skjermen din.';

  @override
  String get voiceControlDisconnect => 'Koble fra';

  @override
  String get voiceInChat => 'I talechat';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Tilkobling mislyktes';

  @override
  String get voiceConnectionRetry => 'Prøv igjen';

  @override
  String get voiceConnectionDismiss => 'Lukk';

  @override
  String get voiceCallControlsSheetLabel => 'Kontroller for taleanrop';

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
  String get voiceConnectionDisconnected => 'Frakoblet';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Måler forsinkelse …';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Gå til $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Endre størrelse på sidefelt';

  @override
  String get voiceConnectionTitle => 'Taletilkobling';

  @override
  String get voiceConnectionAdvancedStats => 'Avansert';

  @override
  String get voiceShowCallAvatars => 'Vis anropsavatarer';

  @override
  String get voiceShowConnectionId => 'Vis tilkoblings-ID';

  @override
  String get voiceAudioProcessing => 'Lydbehandling';

  @override
  String get voiceConnectionSessionSection => 'Økt';

  @override
  String get voiceConnectionDurationLabel => 'Varighet';

  @override
  String get voiceConnectionParticipantsLabel => 'Deltakere';

  @override
  String get voiceConnectionNetworkSection => 'Nettverk';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Sending';

  @override
  String get voiceConnectionReceiveLabel => 'Motta';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes m $seconds s';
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
  String get userAreaMuteMicrophone => 'Demp mikrofonen';

  @override
  String get userAreaUnmuteMicrophone => 'Slå på mikrofonen';

  @override
  String get userAreaUserSettings => 'Brukerinnstillinger';

  @override
  String get voiceParticipantMenuViewProfile => 'Vis profil';

  @override
  String get voiceParticipantMenuReport => 'Rapporter';

  @override
  String get voiceParticipantMenuFocus => 'Fokuser på denne personen';

  @override
  String get voiceParticipantMenuUnfocus => 'Fjern fokus';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Demp mikrofonen i fellesskapet';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Slå av lyden i fellesskapet';

  @override
  String get voiceParticipantMenuUserVolume => 'Brukervolum';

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
  String get voiceParticipantMenuStreamVolume => 'Strømmevolum';

  @override
  String get voiceParticipantMenuStopStreaming => 'Stopp strømming';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Vis';

  @override
  String get voiceCallViewModeGrid => 'Rutenett';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Taleinnstillinger';

  @override
  String get voicePanelUseEarpieceLabel => 'Bruk øreplugg';

  @override
  String get voiceOutputRouteSpeaker => 'Høyttaler';

  @override
  String get voiceOutputRouteEarpiece => 'Øreplugg';

  @override
  String get voiceOutputRouteHeadset => 'Hodetelefoner';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Endre lydutgang';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Vis kun video';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Vis kun deltakere som har kameraet på.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Vis mitt eget kamera';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioriter talere';

  @override
  String get voiceTextChatShow => 'Vis chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uleste meldinger',
      one: 'én ulest melding',
    );
    return 'Vis chat med $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Kameratillatelse kreves for video.';

  @override
  String get voiceMicPermissionRequired =>
      'Gi tilgang til mikrofonen for å slå på lyden i dette anropet.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Kunne ikke starte skjermdeling. Prøv igjen.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Tillatelse til skjermdeling ble nektet.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Skjermdeling er ikke tilgjengelig på denne enheten.';

  @override
  String get voiceWatchStream => 'Se på strømmen';

  @override
  String get voiceStopWatching => 'Slutt å se';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Slutt å se på gjeldende strøm';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Fullskjerm';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Avslutt fullskjerm';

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
  String get voiceOwnScreenShareSubtitle =>
      'Strømmen din er live for deltakerne.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video fra noen du har blokkert';

  @override
  String get voiceLiveBadge => 'Direkte';

  @override
  String get dmVoiceViewCall => 'Vis samtale';

  @override
  String get dmVoiceCallFullScreen => 'Fullskjerm';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Åpne anrop i fullskjerm';

  @override
  String get dmVoiceStripStatusConnecting => 'Kobler til …';

  @override
  String get dmVoiceStripStatusInCall => 'I samtale';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Taleanrop';

  @override
  String get dmVoiceCallBarConnecting => 'Kobler til …';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direkteanrop';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Gruppekall';

  @override
  String get dmVoiceCallBarIssueFallback => 'Taleproblem';

  @override
  String get dmVoiceFullscreenTitle => 'Tale';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Tale tilkoblet';

  @override
  String get notificationsPageTitle => 'Varsler';

  @override
  String get notificationsFilterUnreads => 'Uleste';

  @override
  String get notificationsFilterMentions => 'Omtaler';

  @override
  String get notificationsBookmarksTooltip => 'Lagrede meldinger';

  @override
  String get notificationsMentionFilterTooltip => 'Filtrer omtaler';

  @override
  String get notificationsMentionFiltersTitle => 'Nevnelsesfiltre';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Inkluder @alle og @her nevnelser';

  @override
  String get notificationsMentionIncludeRoles =>
      'Inkluder rolletilbakemeldinger';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Inkluder alle fellesskapsomtaler';

  @override
  String get notificationsNoUnreadTitle => 'Ingen uleste meldinger';

  @override
  String get notificationsNoUnreadBody => 'Du har sett alt.';

  @override
  String get notificationsNoMentionsTitle => 'Ingen nylige omtaler';

  @override
  String get notificationsNoMentionsBody =>
      'Alle @nevnelser av deg vil vises her i 7 dager.';

  @override
  String get notificationsMentionsEndTitle => 'Du har nådd slutten';

  @override
  String get notificationsMentionsEndBody =>
      'Du har sett alle dine nylige nevnelser. Ikke bekymre deg, flere vil dukke opp her snart.';

  @override
  String get notificationsJump => 'Gå til';

  @override
  String get notificationsRemoveMentionTooltip => 'Fjern omtale';

  @override
  String get notificationsViewAllUnread => 'Vis alle uleste';

  @override
  String get notificationsMarkAsRead => 'Merk som lest';

  @override
  String get notificationsExpand => 'Vis mer';

  @override
  String get notificationsCollapse => 'Skjul';

  @override
  String get notificationsMessageUnavailable =>
      'Denne meldingen kunne ikke lastes inn.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author nevnte deg i $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author svarte deg i $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author nevnte deg:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author svarte deg:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Send et svar';

  @override
  String get notificationsRecentActivity => 'Nylig aktivitet';

  @override
  String get notificationsRemoveNotification => 'Fjern varsel';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining tegn igjen';
  }

  @override
  String get characterCounterTooLong => 'Meldingen er for lang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Meldinger kan være på opptil $maxLengthString tegn. Gjør denne meldingen kortere for å sende den.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining tegn igjen. Skaff deg $productName for å skrive opptil $premiumMaxLength tegn.';
  }

  @override
  String get chatMessageFailedToSend => 'Kunne ikke sende melding';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Kunne ikke sende melding. Trykk for alternativer.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Meldingen din kunne ikke leveres. Dette er vanligvis fordi du ikke deler et fellesskap med mottakeren, eller mottakeren bare godtar direkte meldinger fra venner. Du må kanskje også justere dine egne personverninnstillinger for direkte meldinger i $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Meldingen din kunne ikke leveres. Du må fullføre registreringen av kontoen din for å sende direktemeldinger.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Meldingen din kunne ikke leveres. Du må fullføre registreringen av kontoen din for å sende meldinger.';

  @override
  String get chatSendFailureContentBlocked =>
      'Meldingen din kunne ikke leveres fordi den ble flagget av sikkerhetssystemene våre. Hvis du mener dette er en feil, kan du kontakte kundestøtte.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Meldingen din kunne ikke leveres fordi den ble flagget av sikkerhetssystemene våre. Hvis du mener dette er en feil, kan du kontakte administratorene av denne instansen.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Meldingen din kunne ikke leveres fordi den inneholder modne emoji eller klistremerker som ikke er tillatt i denne konteksten.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Bare du kan se denne meldingen.';

  @override
  String get chatClientSystemDismiss => 'Lukk';

  @override
  String get privacyDashboardCommunicationSection => 'Kommunikasjon';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profilsynlighet';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Venner og direktemeldinger';

  @override
  String get privacyDashboardActivitySharingSection => 'Aktivitetsdeling';

  @override
  String get privacyDashboardSensitiveContentSection => 'Sensitivt innhold';

  @override
  String get privacyDashboardDataExportSection => 'Dataeksport';

  @override
  String get privacyDashboardDataDeletionSection => 'Sletting av data';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Hvem kan se hele profilen din';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Venner og alle fellesskap';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Hele profilen din er synlig for venner og alle i fellesskapene dine';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Kun venner og små fellesskap';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Hele profilen din er synlig for venner og medlemmer av fellesskapene dine med 200 eller færre medlemmer';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Kun venner';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Hele profilen din er bare synlig for vennene dine';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Venneforespørsler';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Alle';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Venners venner';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Fellesskapsmedlemmer';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Direktemeldinger';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Tillat direktemeldinger fra fellesskapsmedlemmer';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Tillat direktemeldinger fra boter i fellesskap';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Innkommende anrop';

  @override
  String get privacyDashboardAllowedCallers => 'Hvem som kan ringe';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokker alle innkommende samtaler';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Tillat kun venner å ringe deg (anbefalt)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Tillat venner pluss andre grupper du velger';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Tillat at hvem som helst kan ringe deg, selv fremmede';

  @override
  String get privacyDashboardAdditionalGroups => 'Ekstra grupper';

  @override
  String get privacyDashboardRingBehavior => 'Ringeadferd';

  @override
  String get privacyDashboardSilentCalls => 'Stille anrop fra alle';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Hvem kan legge deg til i gruppechatter';

  @override
  String get privacyDashboardAllowedInvites => 'Tillatte invitasjoner';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Ikke la noen legge deg til i gruppechatter uten å spørre';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Tillat kun venner å legge deg til uten å spørre (anbefalt)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Tillat venner pluss flere grupper å legge deg til';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Tillat at hvem som helst kan legge deg til i gruppechatter uten å spørre';

  @override
  String get privacyDashboardVoiceActivityTitle => 'Taleaktivitet i «Aktiv nå»';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Del taleaktiviteten din med venner';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Dele taleaktivitet med alle venner?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Slutte å dele taleaktivitet med alle venner?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Du er i ferd med å begynne å dele taleaktiviteten din med alle vennene dine, også fremtidige venner. Dette sender en oppdatering til alle sammen og kan først endres igjen om 24 timer.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Du er i ferd med å slutte å dele taleaktiviteten din med alle vennene dine, også fremtidige venner. Dette sender en oppdatering til alle sammen og kan først endres igjen om 24 timer.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ja, del med alle venner';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'Ja, slutt å dele';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Tilgjengelig igjen om $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Deling av taleaktivitet oppdatert';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Kunne ikke oppdatere deling av taleaktivitet akkurat nå';

  @override
  String get privacyDashboardDataExportDesc =>
      'Opprett et nedlastbart arkiv med kontodataene dine, inkludert meldinger og vedleggs-URL-er. De fleste vil ha med alt, men du kan begrense omfanget nedenfor.';

  @override
  String get privacyDashboardExportMyData => 'Eksporter dataene mine';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Fjern permanent meldinger du har sendt i direktemeldingssamtaler, gruppechatter og fellesskap. Jobben kjører i bakgrunnen, og du får en direktemelding når den er ferdig.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Slett meldingene mine';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Tillat direktemeldinger fra fellesskapsmedlemmer?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokker direktemeldinger fra fellesskapsmedlemmer?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Tillat at boter sender deg direktemeldinger?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blokkere direktemeldinger fra boter?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Vil du også tillate direktemeldinger fra medlemmer av dine eksisterende fellesskap?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Vil du også blokkere direktemeldinger fra medlemmer av dine eksisterende fellesskap?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Vil du også la boter fra dine eksisterende fellesskap sende deg direktemeldinger?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Vil du også blokkere roboter fra dine eksisterende fellesskap?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Du kan også endre denne innstillingen per fellesskap ved å trykke lenge på fellesskapsnavnet og velge Personverninnstillinger.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Tillat for alle fellesskap';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'Blokker for alle fellesskap';

  @override
  String get privacyDashboardDmConfirmSkip => 'Hopp over dette trinnet';

  @override
  String get privacyDashboardDataRequestGoBack => 'Gå tilbake';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Eksporter dataene mine';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Slett meldingene mine';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Vi behandler dette så snart som mulig. Du får en e-post når arkivet ditt er klart.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Vi behandler dette så snart som mulig. Du får en direktemelding fra oss når det er ferdig.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Hva som skal inkluderes';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Alt';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Eksporter alle meldinger du har sendt, pluss alle kontoinnstillingene dine, medlemskap og metadata.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Egendefinert utvalg';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Velg hvilke samtaletyper, fellesskap og tidsperiode som skal inkluderes i arkivet.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Velg hva som skal inkluderes';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Velg hvilke typer samtaler du vil rydde opp i.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Bare steder jeg ikke lenger har tilgang til';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Slett kun meldinger fra fellesskap og gruppechatter du har forlatt eller blitt fjernet fra.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Hvilke samtaler';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Velg hvilke typer samtaler du vil inkludere.';

  @override
  String get privacyDashboardDataRequestKindDms =>
      'Åpne direktemeldingssamtaler';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Lukkede direktemeldingssamtaler';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Gruppechatter';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Fellesskap';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Hvilke fellesskap';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Fellesskapsfilter';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Inkluder alle unntatt valgte';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Kun de valgte';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Du er ikke med i noen fellesskap for øyeblikket.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Tidsperiode';

  @override
  String get privacyDashboardDataRequestDateMode => 'Tidsperiode';

  @override
  String get privacyDashboardDataRequestAllTime => 'Hele perioden';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Egendefinert datointervall';

  @override
  String get privacyDashboardDataRequestStartDate => 'Startdato';

  @override
  String get privacyDashboardDataRequestEndDate => 'Sluttdato';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'La et felt stå tomt for å la den tilsvarende enden av tidsintervallet være ubegrenset.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Velg minst én samtaletype som skal inkluderes.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Startdato må være tidligere enn sluttdato.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Se gjennom og bekreft';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Vi lager et nedlastbart arkiv med alle meldingene du har sendt, og sender deg en e-post når det er klart. Nedlastingslenken i e-posten utløper etter 7 dager.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Vi lager et nedlastbart arkiv som samsvarer med filtrene nedenfor, og sender deg en e-post når det er klart. Nedlastingslenken i e-posten utløper etter 7 dager.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Slett meldingene som samsvarer med filtrene nedenfor, permanent. Dette kan ikke angres.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Når dette starter, kan slettede data ikke gjenopprettes. Vi sender deg en direktemelding når det er ferdig.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Be om eksport';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Slett meldinger';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Omfang';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Samtaler';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Fellesskap';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Tidsperiode';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Ingen';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Fra $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Til $end';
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
      other: '$count fellesskap',
      one: '$count fellesskap',
    );
    return 'Alle unntatt $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fellesskap',
      one: '$count fellesskap',
    );
    return 'Kun $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Åpne direktemeldinger';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Lukkede direktemeldingssamtaler';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Direktemeldingssamtaler (åpne og lukkede)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Gruppechatter';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Fellesskap';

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
      one: '$minutes minutt',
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
      one: '$minutes minutt',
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
      'Kunne ikke laste personverninnstillinger';

  @override
  String get privacyDashboardRetry => 'Prøv igjen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Kunne ikke lagre innstillinger for sensitivt innhold.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Kunne ikke fullføre forespørselen.';

  @override
  String get chatMessageDeleteFailed => 'Sletting mislyktes';

  @override
  String get chatMessageAddReaction => 'Legg til reaksjon';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dobbelttrykk på en melding for å';

  @override
  String get doubleTapEditHint =>
      'Dobbelttrykk på din egen melding for å redigere den';

  @override
  String get doubleTapReactionEdit => 'Rediger';

  @override
  String get doubleTapReactionEditTitle => 'Rediger standard';

  @override
  String get doubleTapReactionEditSubtitle => 'Velg emoji for dobbelttrykk';

  @override
  String get messagesMediaGesturesSectionTitle => 'Bevegelser';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Still inn dobbelttrykk og sveip på meldinger.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reaksjonsemoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Brukes når dobbelttrykk er satt til å legge til en reaksjon.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Handling ved dobbelttrykk';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Legg til reaksjon';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Legger til standardemojien for dobbelttrykk som en reaksjon.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Rediger melding';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Åpner redigering for meldinger du har sendt. Andre meldinger påvirkes ikke.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Ingenting';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dobbelttrykk er slått av.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Sveip fra høyre mot venstre';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Sveip for å svare';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Sveip en melding for å svare, og hold for å redigere dine egne meldinger.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Vis kanaldetaljer';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Sveip en melding eller trykk på kanaloverskriften for å åpne kanaldetaljer i et sidepanel.';

  @override
  String get chatMessageEdit => 'Rediger melding';

  @override
  String get chatMessageReply => 'Svar';

  @override
  String get notificationReplyPlaceholder => 'Melding';

  @override
  String get notificationReplyFailed => 'Kunne ikke sende svar';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Meldinger';

  @override
  String get notificationChannelDirectMessages => 'Direktemeldinger';

  @override
  String get notificationChannelForumPosts => 'Nye foruminnlegg';

  @override
  String get notificationChannelMessagesSilent => 'Meldinger uten lyd';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Direktemeldinger uten lyd';

  @override
  String get notificationChannelDescription => 'Meldinger og varsler';

  @override
  String get notificationNewMessageFallback => 'Ny melding';

  @override
  String get notificationLocalUserName => 'Meg';

  @override
  String get notificationGroupDmTitle => 'Gruppemelding';

  @override
  String get notificationUnknownSender => 'Ukjent';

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
  String get forwardMessageTitle => 'Videresend melding';

  @override
  String get forwardSearchHint => 'Søk i kanaler eller direktemeldinger';

  @override
  String get forwardDirectMessagesSection => 'Direktemeldinger';

  @override
  String get forwardCommentHint => 'Legg til en kommentar (valgfritt)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Send ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Ingen kanaler funnet';

  @override
  String get forwardSuccessToast => 'Melding videresendt';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Kommentarer er utilgjengelige fordi en valgt kanal har sakte modus aktivert.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Venter på at sakte modus skal utløpe i én eller flere valgte kanaler.';

  @override
  String get slowmodeRateLimitedTitle => 'Sakte modus er aktiv';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Saktemodus er på – vent $duration før du sender en ny melding.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Direkte opplasting er deaktivert under sakte modus.';

  @override
  String get shareMediaTitle => 'Del til';

  @override
  String get shareMediaMessageHint => 'Legg til en valgfri melding…';

  @override
  String get shareMediaSendButton => 'Send';

  @override
  String get shareMediaSuccessToast => 'Medier delt';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Delt til $count destinasjoner';
  }

  @override
  String get shareMediaFailedToast => 'Kunne ikke dele media';

  @override
  String get forwardDestinationNoSendPermission =>
      'Du kan ikke sende meldinger her';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Du kan ikke legge inn lenker her';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Du kan ikke laste opp filer her';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Sending av meldinger er deaktivert i dette fellesskapet';

  @override
  String get forwardDestinationTimedOut =>
      'Du er utestengt i dette fellesskapet';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Sakte modus – vent $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopier melding';

  @override
  String get chatMessageCopyEmbedText => 'Kopier innbyggingstekst';

  @override
  String get chatMessageTranslate => 'Oversett';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Oversatt fra $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Se original';

  @override
  String get chatMessageSeeTranslation => 'Se oversettelse';

  @override
  String get chatMessageTranslating => 'Oversetter…';

  @override
  String get chatMessageTranslateFailed =>
      'Kunne ikke oversette denne meldingen.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Oversettelse er ikke tilgjengelig på denne enheten.';

  @override
  String get chatMessageSpeak => 'Les opp melding';

  @override
  String get chatMessageStopSpeaking => 'Stopp opplesningen';

  @override
  String get chatMessagePin => 'Fest melding';

  @override
  String get chatMessageUnpin => 'Løsne melding';

  @override
  String get chatMessageUnpinIt => 'Løsne den';

  @override
  String get chatMessageBookmark => 'Lagre melding';

  @override
  String get chatMessageRemoveBookmark => 'Fjern fra lagrede meldinger';

  @override
  String get chatMessageMarkAsUnread => 'Merk som ulest';

  @override
  String get chatMessageCopyMessageLink => 'Kopier meldingslenke';

  @override
  String get chatMessageOpenLink => 'Åpne lenke';

  @override
  String get chatMessageCopyLink => 'Kopier lenke';

  @override
  String get chatMessageCopyMessageId => 'Kopier meldings-ID';

  @override
  String get chatMessageViewReactions => 'Se reaksjoner';

  @override
  String get chatMessageRemoveAllReactions => 'Fjern alle reaksjoner';

  @override
  String get chatMessageDebug => 'Feilsøk melding';

  @override
  String get messageAlertNote => 'Notat';

  @override
  String get messageAlertTip => 'Tips';

  @override
  String get messageAlertImportant => 'Viktig';

  @override
  String get messageAlertWarning => 'Advarsel';

  @override
  String get messageAlertCaution => 'Forsiktig';

  @override
  String get chatMessageDebugSheetTitle => 'Feilsøk melding';

  @override
  String get chatMessageDebugCopyJson => 'Kopier JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Meldingens JSON kopiert til utklippstavlen';

  @override
  String get chatReactionsSheetTitle => 'Reaksjoner';

  @override
  String get chatReactionsSheetEmpty => 'Ingen har reagert med dette ennå.';

  @override
  String get chatReactionAddFailed => 'Kunne ikke legge til reaksjon';

  @override
  String get chatReactionRemoveFailed => 'Kunne ikke fjerne reaksjon';

  @override
  String get chatMessageReport => 'Rapporter melding';

  @override
  String get reportFlowTitleMessage => 'Rapporter melding';

  @override
  String get reportFlowTitleUserProfile => 'Rapporter profil';

  @override
  String get reportFlowTitleCommunity => 'Rapporter fellesskap';

  @override
  String get reportFlowSummaryTitle => 'Se over rapporten din';

  @override
  String get reportFlowSummarySubtitle =>
      'Sjekk at dette ser riktig ut før du sender det.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Rapporter kun det du ærlig mener bryter reglene. Misbruk av rapporter går mot våre $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink =>
      'retningslinjer for fellesskapet';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Rapporter kun det du ærlig tror bryter reglene, og ikke send samme rapport to ganger.';

  @override
  String get reportFlowSelectedMessage => 'Meldingen du rapporterer';

  @override
  String get reportFlowSelectedPerson => 'Personen du rapporterer';

  @override
  String get reportFlowSelectedCommunity => 'Fellesskapet du rapporterer';

  @override
  String get reportFlowReportCategory => 'Dine svar';

  @override
  String get reportFlowSubmit => 'Send rapport';

  @override
  String get reportFlowBack => 'Tilbake';

  @override
  String get reportFlowNext => 'Neste';

  @override
  String get reportFlowDone => 'Ferdig';

  @override
  String get reportFlowThankYouTitle => 'Rapport sendt';

  @override
  String get reportFlowThankYouNoReportTitle => 'Takk for at du flagget dette';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Sikkerhetsteamet hos $productName vil gjennomgå rapporten din. Vi vil ikke avsløre at den kom fra deg.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratorene av denne instansen går gjennom rapporten din. Vi avslører ikke at den kom fra deg.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Takk for at du ga oss beskjed. Dette bryter ikke reglene våre alene, så vi sendte ingen rapport. Hvis det retter seg mot noen eller bruker skjellsord, rapporter det igjen og velg «Støtende eller skadelig innhold».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Takk for at du ga oss beskjed. Dette bryter ikke reglene våre alene, så vi sendte ingen rapport.';

  @override
  String get reportFlowMoreYouCanDo => 'Dine alternativer';

  @override
  String reportFlowBlockName(String name) {
    return 'Blokker $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Skjuler meldingene deres og stopper dem fra å sende deg meldinger';

  @override
  String get reportFlowBlockButton => 'Blokker';

  @override
  String get reportFlowBlockedButton => 'Blokkert';

  @override
  String get reportFlowUrgentBanner =>
      'Hvis noen er i umiddelbar fare, kontakt de lokale nødetatene først.';

  @override
  String get reportFlowLoadFailed => 'Kunne ikke laste inn rapportskjemaet.';

  @override
  String get reportFlowTryAgain => 'Prøv igjen';

  @override
  String get reportFlowOutdated => 'Rapportskjemaet er endret. Start på nytt.';

  @override
  String get reportFlowAlreadyReported =>
      'Du har allerede rapportert denne meldingen.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Du har allerede rapportert denne profilen i dag.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Du har allerede rapportert dette fellesskapet.';

  @override
  String get reportFlowRateLimited =>
      'Du sender rapporter for fort. Prøv igjen senere.';

  @override
  String get reportFlowSubmitFailed =>
      'Rapporten din ble ikke sendt. Prøv igjen.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Fullfør registreringen av kontoen din og bekreft e-postadressen din for å sende rapporter.';

  @override
  String get chatMessageSuppressEmbeds => 'Skjul innebygd innhold';

  @override
  String get chatMessageUnsuppressEmbeds => 'Vis innebygd innhold';

  @override
  String get chatMessageDelete => 'Slett melding';

  @override
  String get chatMessageDeleteConfirmTitle => 'Slett melding';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Er du sikker på at du vil slette denne meldingen?';

  @override
  String get chatMessageDeleteAttachment => 'Slett vedlegg';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Er du sikker på at du vil slette dette vedlegget?';

  @override
  String get chatMessageEditAttachmentAltText => 'Rediger alt-tekst';

  @override
  String get chatMessageMore => 'Mer';

  @override
  String get chatEditingMessage => 'Redigerer melding';

  @override
  String get chatReplyOriginalDeleted => 'Opprinnelig melding ble slettet';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Klarte ikke å laste inn originalmeldingen';

  @override
  String get chatReplyAttachedMedia => 'Meldingen inneholder vedlagte medier';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokkerte meldinger',
      one: '1 blokkert melding',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potensielle spam-meldinger',
      one: '1 potensiell spam-melding',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Svar skjult fordi den opprinnelige forfatteren er blokkert.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Svar skjult fordi den opprinnelige forfatteren er merket som spammer.';

  @override
  String get devMarkAsSpamLocally => 'Merk som spam lokalt';

  @override
  String get devIgnoreSpamFlag => 'Ignorer spamflagg';

  @override
  String get chatMessagesLoadError => 'Kunne ikke laste meldinger.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Meldinger kunne ikke lastes inn';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Overstyre innstillingen for omtaler?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname foretrekker å bli @omtalt i svar. Vil du sende uten omtalen likevel?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname foretrekker svar uten en @omtale. Vil du sende med omtalen likevel?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignorer innstilling';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klikk for å deaktivere varsling av brukeren du svarer til.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klikk for å aktivere varsling av brukeren du svarer til.';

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
  String get chatReplyMentionAccessibilityLabel => 'Nevn brukeren som svarer';

  @override
  String get chatReplyMentionOn => 'PÅ';

  @override
  String get chatReplyMentionOff => 'AV';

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
  String get chatReplyCancel => 'Avbryt svar';

  @override
  String get chatEditMessageHint => 'Rediger melding';

  @override
  String get chatEditNoChanges => 'Ingen endringer å lagre';

  @override
  String get chatEditFailed => 'Meldingen din ble ikke oppdatert';

  @override
  String get chatEditFailedEditAgain => 'Rediger igjen';

  @override
  String get chatChannelNotReady =>
      'Denne kanalen er ikke klar ennå. Prøv igjen om et øyeblikk.';

  @override
  String get chatMessageEdited => '(redigert)';

  @override
  String get chatMessageSilent => 'Dette var en @silent-melding.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'I dag kl. $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'I går kl. $time';
  }

  @override
  String get mediaViewerImagePreview => 'Forhåndsvisning av bilde';

  @override
  String get mediaViewerClose => 'Lukk mediefremviser';

  @override
  String get mediaViewerOpenInBrowser => 'Åpne i nettleser';

  @override
  String get mediaViewerOptions => 'Alternativer for medier';

  @override
  String get mediaViewerCopyLink => 'Kopier lenke';

  @override
  String get mediaViewerForward => 'Videresend';

  @override
  String get mediaViewerZoomIn => 'Zoom inn';

  @override
  String get mediaViewerZoomOut => 'Zoom ut';

  @override
  String get mediaViewerPreviousAttachment => 'Forrige vedlegg';

  @override
  String get mediaViewerNextAttachment => 'Neste vedlegg';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Vedlegg $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Lukk';

  @override
  String get videoPlayerPlay => 'Spill av';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerVolume => 'Volum';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Avspillingshastighet ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Fullskjerm';

  @override
  String get chatAttachmentVideoToggleControls => 'Vis/skjul videokontroller';

  @override
  String get chatAttachmentVideoMute => ' Demp video';

  @override
  String get chatAttachmentVideoUnmute => 'Fjern demping av video';

  @override
  String get chatAttachmentVideoPlay => 'Spill av video';

  @override
  String get chatAttachmentVideoPause => 'Sett video på pause';

  @override
  String get chatAttachmentVideoProgress => 'Videofremdrift';

  @override
  String get chatVideoPlaybackFailed => 'Kunne ikke spille av denne videoen.';

  @override
  String get chatImageCouldNotLoad => 'Kunne ikke laste inn dette bildet.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Varsle brukere med denne rollen som har tillatelse til å se denne kanalen.';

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
  String get composerAutocompleteStickersHeading => 'Klistremerker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojier';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-er';

  @override
  String get composerAutocompleteNoGifs => 'Ingen GIF-er funnet';

  @override
  String get composerCommandShrugDescription =>
      'Legger til ¯\\_(ツ)_/¯ i meldingen din.';

  @override
  String get composerCommandTableflipDescription =>
      'Legger til (╯°□°)╯︵ ┻━┻ i meldingen din.';

  @override
  String get composerCommandUnflipDescription =>
      'Legger til ┬─┬ ノ( ゜-゜ノ) i meldingen din.';

  @override
  String get composerCommandMeDescription =>
      'Send en handlingsmelding (vises i kursiv).';

  @override
  String get composerCommandSpoilerDescription =>
      'Send en spoilermelding (pakkes inn i spoilertagger).';

  @override
  String get composerCommandTtsDescription => 'Send en tekst-til-tale-melding.';

  @override
  String get composerCommandNickDescription =>
      'Endre kallenavnet ditt i dette fellesskapet.';

  @override
  String get composerCommandKickDescription =>
      'Fjern et medlem fra dette fellesskapet.';

  @override
  String get composerCommandBanDescription =>
      'Utesteng et medlem fra dette fellesskapet.';

  @override
  String get composerCommandMsgDescription =>
      'Send en direktemelding til en bruker.';

  @override
  String get composerCommandSavedDescription => 'Send et lagret medieelement.';

  @override
  String get composerCommandStickerDescription => 'Send et klistremerke.';

  @override
  String get composerCommandGifDescription => 'Søk etter og send en GIF.';

  @override
  String get composerCommandMemberOption =>
      'Medlemmet handlingen skal utføres på.';

  @override
  String get composerCommandReasonOption => 'Årsak (valgfritt).';

  @override
  String get composerCommandMessageOption => 'Meldingen som skal sendes.';

  @override
  String get composerCommandQueryOption => 'Hva du vil søke etter.';

  @override
  String get composerCommandNicknameOption =>
      'Det nye kallenavnet ditt, eller la det stå tomt for å tilbakestille det.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Hvor mye av medlemmets nylige meldingshistorikk som skal slettes.';

  @override
  String get composerCommandDeleteMessagesNone => 'Ikke slett noen';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Forrige $count dager';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Siste 24 timer';

  @override
  String get composerCommandOptionRequired =>
      'Dette alternativet er påkrevd. Vennligst oppgi en verdi.';

  @override
  String get composerCommandClear => 'Fjern kommando';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Du endret kallenavnet ditt i dette fellesskapet fra **$previousNickname** til **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Ukjent bruker';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Kunne ikke sende melding til **$username**. Personen kan ha deaktivert direktemeldinger, eller du kan være blokkert.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count mer';
  }

  @override
  String get addGuildModalTitle => 'Legg til et fellesskap';

  @override
  String get addGuildModalLandingDescription =>
      'Opprett et nytt fellesskap eller bli med i et eksisterende.';

  @override
  String get addGuildCreateCommunity => 'Opprett fellesskap';

  @override
  String get addGuildJoinCommunity => 'Bli med i fellesskapet';

  @override
  String get addGuildImportDiscordTemplate => 'Importer Discord-mal';

  @override
  String get addGuildJoinTitle => 'Bli med i et fellesskap';

  @override
  String get addGuildJoinDescription =>
      'Skriv inn invitasjonslenken for å bli med i et fellesskap.';

  @override
  String get addGuildInviteLinkLabel => 'Invitasjonslenke';

  @override
  String get addGuildJoinSubmit => 'Bli med i fellesskapet';

  @override
  String get addGuildInviteInvalid =>
      'Denne invitasjonen er ugyldig eller har utløpt.';

  @override
  String get addGuildCreateTitle => 'Opprett et fellesskap';

  @override
  String get addGuildCreateDescription =>
      'Opprett et fellesskap der du og vennene dine kan chatte.';

  @override
  String get addGuildCreateNameLabel => 'Fellesskapsnavn';

  @override
  String get addGuildCreateSubmit => 'Opprett fellesskap';

  @override
  String get addGuildCreateFailed =>
      'Kunne ikke opprette fellesskap. Prøv igjen.';

  @override
  String get addGuildCreateClaimTitle =>
      'Fullfør registreringen av kontoen din';

  @override
  String get addGuildCreateClaimDescription =>
      'Du må fullføre registreringen av kontoen din før du kan opprette et fellesskap.';

  @override
  String get addGuildCreateVerifyTitle => 'Bekreft e-posten din';

  @override
  String get addGuildCreateVerifyDescription =>
      'Du må bekrefte e-postadressen din før du kan opprette et fellesskap.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animerte ikoner støttes ikke når du oppretter et nytt fellesskap. Bruk et statisk bilde.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Ved å opprette et fellesskap godtar du å følge og opprettholde ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName retningslinjer for fellesskapet';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Denne instansen er et enkelt fellesskap, så ekstra fellesskap kan ikke opprettes.';

  @override
  String get addGuildCreateChangeIcon => 'Endre ikon';

  @override
  String get addGuildCreateIconLabel => 'Fellesskapsikon';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks 10 MB. Anbefalt: 512×512 piksler';

  @override
  String get addGuildImportDescription =>
      'Lim inn en Discord-mal-URL for å importere strukturen til et nytt fellesskap.';

  @override
  String get addGuildImportUrlLabel => 'Mal-URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Skriv inn en gyldig Discord-mal-URL eller kode.';

  @override
  String get addGuildImportFetchFailed =>
      'Kunne ikke hente malen for fellesskapet. Malen finnes kanskje ikke, eller den eksterne tjenesten er utilgjengelig.';

  @override
  String get addGuildImportInvalidResponse =>
      'Dette ser ikke ut som et gyldig malrespons.';

  @override
  String get addGuildImportTemplateLabel => 'Mal';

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
      'Fellesskapmal-dataene er ugyldige eller feilformaterte.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Fjern alle reaksjoner';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Er du sikker på at du vil fjerne alle reaksjoner fra denne meldingen?';

  @override
  String get chatMessagePinConfirm => 'Fest';

  @override
  String get chatMessagePinConfirmDescription =>
      'Fest denne meldingen til kanalen så alle kan se den.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Løsne melding';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Sende denne festede meldingen tilbake i tid?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username festet $messageLink til denne kanalen. Se $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'en melding';

  @override
  String get systemPinMessageAllPinsLink => 'alle festede meldinger';

  @override
  String get channelPinsEmptyTitle => 'Ingen festede meldinger';

  @override
  String get channelPinsEmptyDescription => 'Festede meldinger vises her.';

  @override
  String get channelDetailsFallbackTitle => 'Detaljer';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Gruppedm · $count medlemmer';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Vil du avslutte samtalen med $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Forlat $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanalinnstillinger';

  @override
  String get channelDetailsGroupSettingsTitle => 'Gruppeinnstillinger';

  @override
  String get channelDetailsDmSettingsTitle =>
      'Innstillinger for direktemeldinger';

  @override
  String get channelDetailsInvitePeople => 'Inviter folk';

  @override
  String get channelDetailsCopyLink => 'Kopier lenke';

  @override
  String get channelMenuCopyChannelLink => 'Kopier kanallenke';

  @override
  String get channelMenuCopyRedirectLink => 'Kopier videresendingslenke';

  @override
  String get channelDetailsAddFriendsToGroup => 'Legg til venner i gruppen';

  @override
  String get channelDetailsGroupInvites => 'Gruppeinvitasjoner';

  @override
  String get channelDetailsEditChannel => 'Rediger kanal';

  @override
  String get channelDetailsDeleteChannel => 'Slett kanal';

  @override
  String get channelSettingsEditCategory => 'Rediger kategori';

  @override
  String get channelSettingsTabOverview => 'Oversikt';

  @override
  String get channelSettingsTabPermissions => 'Tillatelser';

  @override
  String get channelSettingsTabInvites => 'Invitasjoner';

  @override
  String get channelSettingsTabWebhooks => 'Webhooker';

  @override
  String get channelSettingsDeleteChannel => 'Slett kanal';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Er du sikker på at du vil slette $channelName? Dette kan ikke angres.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Er du sikker på at du vil slette $categoryName? Dette kan ikke angres.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Slett kategori';

  @override
  String get channelSettingsChannelUpdated => 'Kanalen er oppdatert';

  @override
  String get channelSettingsChannelName => 'Kanalnavn';

  @override
  String get channelSettingsCategoryName => 'Kategorinavn';

  @override
  String get channelSettingsMyCategory => 'Min kategori';

  @override
  String get categoryExpandCategory => 'Utvid kategori';

  @override
  String get categoryCollapseCategory => 'Skjul kategori';

  @override
  String get categoryExpandAllCategories => 'Vis alle kategorier';

  @override
  String get categoryCollapseAllCategories => 'Skjul alle kategorier';

  @override
  String get categoryMuteCategory => 'Demp kategori';

  @override
  String get categoryUnmuteCategory => 'Opphev demping av kategori';

  @override
  String get categoryCopyCategoryId => 'Kopier kategori-ID';

  @override
  String get categoryIdCopied => 'Kategori-ID kopiert';

  @override
  String get channelSettingsChannelNamePlaceholder => 'generelt';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://eksempel.no';

  @override
  String get channelSettingsTopic => 'Tema';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Legg til et tema i denne kanalen';

  @override
  String get channelSettingsInsertEmoji => 'Sett inn emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanaltemaet er for langt.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Kort ned emnet og prøv igjen.';

  @override
  String get channelSettingsSlowmode => 'Sakte modus';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Ventetid mellom meldinger. «$bypassSlowmodePermissionLabel» kan omgå dette.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Av';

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
    return '$oneMinute minutt';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour time';
  }

  @override
  String get channelSettingsVoiceQuality => 'Talekvalitet';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Høyere bithastighet = bedre kvalitet og høyere båndbreddebruk.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Deltakergrense';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maksimalt antall medlemmer som kan bli med samtidig. 0 betyr ubegrenset.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deltakere',
      one: '1 deltaker',
      zero: '∞ Ingen grense',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Tilkoblingsgrense';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maksimalt antall aktive tilkoblinger ett medlem kan ha i denne kanalen.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tilkoblinger',
      one: '1 tilkobling',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Taleregion';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Velg en stemmeregion for denne kanalen. Automatisk bruker nærmeste region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatisk';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Kunne ikke laste inn taleregioner';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Prøv igjen om en liten stund.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Skriv over innstillingen for $scopeLevel-nivå for denne kanalen. Voksent innhold vises bak en port før inngang.';
  }

  @override
  String get channelSettingsMatureContentInherit =>
      'Følg overordnet innstilling';

  @override
  String get channelSettingsMatureContentOn => 'På';

  @override
  String get channelSettingsMatureContentOff => 'Av';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Merker denne kanalen for voksent innhold.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'La denne kanalen være uten aldersgrense for modent innhold.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Arvet fra $inheritedSourceLabel: på';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Arvet fra $inheritedSourceLabel: av';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategori';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Fellesskap';

  @override
  String get channelSettingsContentWarningToggle =>
      'Vis en innholdsadvarsel i denne kanalen';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Slår på en samtykkeprompt før du går inn i denne kanalen.';

  @override
  String get channelSettingsContentWarningText => 'Egendefinert advarselstekst';

  @override
  String get channelSettingsContentWarningDefault =>
      'Dette inneholder sensitivt innhold.';

  @override
  String get channelSettingsUnknownRole => 'Ukjent rolle';

  @override
  String get channelSettingsUnknownUser => 'Ukjent bruker';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Egendefinerte tilgangstillatelser';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Rediger tilgang for $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Tilbake til overstyringer';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Konfigurer grunntilgang for denne kanalen';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Konfigurer egendefinerte tilgangstillatelser for denne rollen';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Konfigurer egendefinerte tilgangstillatelser for dette medlemmet';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Søk i tillatelser …';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanaltilgang oppdatert';

  @override
  String get channelSettingsPermissionsTitle => 'Tilgangskontroll';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Denne kanalen er synkronisert med overordnet kategori ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Denne kanalen er ikke synkronisert med overordnet kategori ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synkroniser med kategori';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanalen er synkronisert med overordnet kategori';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Legg til egendefinert tilgangstillatelse';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Søk etter roller eller medlemmer …';

  @override
  String get channelSettingsDeleteInvite => 'Slett invitasjon';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Slette denne invitasjonen? Kan ikke angres.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopier invitasjonskode';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopier invitasjonslenke';

  @override
  String get channelSettingsWebhookCreated => 'Webhook opprettet';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Kunne ikke opprette webhook';

  @override
  String get channelSettingsCreateWebhook => 'Opprett webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Administrer invitasjonslenker for denne kanalen.';

  @override
  String get channelSettingsInvitesCreate => 'Opprett invitasjon';

  @override
  String get channelSettingsInvitesEmpty => 'Ingen invitasjonslenker';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Denne kanalen har ingen invitasjonslenker ennå. Opprett en for å invitere folk til denne kanalen.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Det oppsto en feil under lasting av invitasjonslenkene for denne kanalen. Prøv igjen.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Administrer innkommende webhooker som kan legge ut meldinger i denne kanalen.';

  @override
  String get channelSettingsWebhooksEmpty => 'Ingen webhooker';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Det er ingen webhooker konfigurert for denne kanalen. Opprett en webhook for å la eksterne apper legge ut meldinger.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Denne kanalen støtter ikke webhooker.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Du trenger tillatelsen «$permission» for å se og redigere webhooks for denne kanalen.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Kunne ikke laste inn webhooker';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Det oppsto en feil under lasting av webhookene for denne kanalen. Prøv igjen.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Opprettet av $creator den $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Last opp bilde';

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
  String get channelSettingsWebhooksCopyUrl => 'Kopier webhook-URL';

  @override
  String get channelSettingsWebhooksDelete => 'Slett webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Kunne ikke slette denne webhooken';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Slett denne webhooken? Kan ikke angres.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Prøv igjen om en liten stund.';

  @override
  String get channelMenuOpenChat => 'Åpne chat';

  @override
  String get channelMenuDuplicateChannel => 'Dupliser kanal';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Den nye kanalen får de samme tillatelsene som $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Den nye talekanalen får de samme tillatelsene, brukergrensen og bithastigheten som $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Flytt til kategori';

  @override
  String get channelMenuNoCategory => 'Ingen kategori';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorien er full';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Denne kategorien inneholder allerede maksimalt $maxChannelsPerCategory kanaler.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Tilbakestill samtykkestatus for voksent innhold';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Slette meldingene dine i denne kanalen?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Dette vil slette alle meldingene du har sendt i denne kanalen permanent. Dette kan ikke angres.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Slett meldingene mine';

  @override
  String get channelMenuDeletedYourMessages => 'Slettet meldingene dine';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Kunne ikke slette meldingene dine';

  @override
  String get channelDetailsSystemMessage => 'Systemmelding';

  @override
  String get channelDetailsTextChannel => 'Tekstkanal';

  @override
  String get channelDetailsVoiceChannel => 'Talekanal';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Koble til kanal';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation => 'Dempet samtale';

  @override
  String get channelDetailsUnmutedConversation => 'Samtale demutet';

  @override
  String get channelDetailsMutedChannel => 'Kanal dempet';

  @override
  String get channelDetailsUnmutedChannel => 'Kanalen ble dempet';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Varslingsinnstillinger oppdatert';

  @override
  String get channelDetailsTabMembers => 'Medlemmer';

  @override
  String get channelDetailsTabPins => 'Festede meldinger';

  @override
  String get channelDetailsActionMute => 'Demp';

  @override
  String get channelDetailsActionUnmute => 'Slå på lyd';

  @override
  String get channelDetailsActionSearch => 'Søk';

  @override
  String get channelDetailsActionMore => 'Mer';

  @override
  String get channelDetailsMembersEmptyTitle => 'Ingen medlemmer å vise';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Medlemmer vil vises her når fellesskapsdataene er lastet.';

  @override
  String get memberListPermissionDeniedTitle => 'Du kan ikke se medlemmer';

  @override
  String get memberListPermissionDeniedBody =>
      'Du kan ikke se medlemmene i denne kanalen i dette fellesskapet';

  @override
  String get memberListUnavailableTitle => 'Medlemsliste utilgjengelig';

  @override
  String get memberListUnavailableBody =>
      'Medlemslister er midlertidig utilgjengelige i dette fellesskapet';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Kunne ikke laste inn festede meldinger';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Medlemmer med \"Fest meldinger\"-tillatelsen kan feste meldinger som alle kan se.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Du kan feste meldinger i denne samtalen som alle kan se.';

  @override
  String get channelDetailsPinsEndReached => 'Du har nådd slutten';

  @override
  String get channelHeaderPinnedMessages => 'Festede meldinger';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Festede meldinger, uleste';

  @override
  String get channelHeaderMemberList => 'Medlemsliste';

  @override
  String get channelHeaderInbox => 'Innboks';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Varslingsinnstillinger, dempet';

  @override
  String get channelHeaderOpenDetails => 'Åpne kanaldetaljer';

  @override
  String get channelDetailsSearchTitle => 'Søk';

  @override
  String get channelDetailsSearchHint => 'Søk i meldinger';

  @override
  String get channelDetailsSearchFilterFrom => 'Fra';

  @override
  String get channelDetailsSearchFilterHas => 'Har';

  @override
  String get channelDetailsSearchFilterIn => 'I';

  @override
  String get channelDetailsSearchFilterMentions => 'Omtaler';

  @override
  String get channelDetailsSearchFilterMore => 'Mer';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktiv';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanaler';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count brukere';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Bruker';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtrer etter kanal';

  @override
  String get channelDetailsSearchChannelsHint => 'Søk i kanaler';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Ingen kanaler funnet';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Festet';

  @override
  String get channelDetailsSearchPinnedTrue => 'Kun festet';

  @override
  String get channelDetailsSearchPinnedFalse => 'Ekskluder festet';

  @override
  String get channelDetailsSearchClearFilter => 'Tøm';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Forfattertype';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Dato';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Datomodus';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Velg en dato';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Link-vertsnavn';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Filnavn inneholder';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Filtype';

  @override
  String get channelDetailsSearchContentPoll => 'Avstemning';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Meldinger med en avstemning';

  @override
  String get channelDetailsSearchContentForward => 'Videresend';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Videresendte meldinger';

  @override
  String get channelDetailsSearchFilterSort => 'Sorter';

  @override
  String get channelHeaderSearchFiltersTitle => 'Søkefiltre';

  @override
  String get channelHeaderSearchRecentTitle => 'Nylige søk';

  @override
  String get channelHeaderSearchUsersTitle => 'Brukere';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanaler';

  @override
  String get channelHeaderSearchValuesTitle => 'Verdier';

  @override
  String get channelHeaderSearchDatesTitle => 'Datoer';

  @override
  String get channelHeaderSearchDefaultBadge => 'Standard';

  @override
  String get channelHeaderSearchClearHistory => 'Tøm';

  @override
  String get channelSearchRemoveRecent => 'Fjern fra nylige søk';

  @override
  String get channelSearchFiltersButton => 'Filtre';

  @override
  String get channelSearchFilterMenuTitle => 'Filtrer resultater';

  @override
  String get channelSearchFilterFromLabel => 'Fra en bestemt person';

  @override
  String get channelSearchFilterMentionsLabel => 'Nevner en bestemt person';

  @override
  String get channelSearchFilterHasLabel =>
      'Har en lenke, fil eller innbygging';

  @override
  String get channelSearchFilterInLabel => 'I en bestemt kanal';

  @override
  String get channelSearchFilterDuringLabel => 'Sendt på en dato';

  @override
  String get channelSearchFilterBeforeLabel => 'Sendt før en dato';

  @override
  String get channelSearchFilterAfterLabel => 'Sendt etter en dato';

  @override
  String get channelSearchFilterPinnedLabel => 'Festet eller ikke festet';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Etter forfattertype';

  @override
  String get channelSearchDateToday => 'I dag';

  @override
  String get channelSearchDateYesterday => 'I går';

  @override
  String get channelSearchTabMessages => 'Meldinger';

  @override
  String get channelSearchTabImages => 'Bilder';

  @override
  String get channelSearchTabPins => 'Festede meldinger';

  @override
  String get channelSearchTabLinks => 'Lenker';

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
  String get channelHeaderSearchFilterDescFrom => 'en bruker';

  @override
  String get channelHeaderSearchFilterDescMentions => 'en bruker';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'lenke, innbygg, bilde, video, lyd, fil, klistremerke, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'en dato eller et datointervall';

  @override
  String get channelHeaderSearchFilterDescOn =>
      'en dato eller et datointervall';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'en dato eller et datointervall';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'en dato eller et datointervall';

  @override
  String get channelHeaderSearchFilterDescIn => 'en kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'sant eller usant';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'bruker, bot eller webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'et vertsnavn, f.eks. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'del av et vedleggs filnavn';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'en filendelse, f.eks. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'tidsstempel eller relevans';

  @override
  String get channelHeaderSearchFilterDescOrder => 'stigende eller synkende';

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
  String get channelDetailsSearchFilterByUser => 'Filtrer etter bruker';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtrer etter innhold';

  @override
  String get channelDetailsSearchSortBy => 'Sorter resultater etter';

  @override
  String get channelDetailsSearchIn => 'Søk i';

  @override
  String get channelDetailsSearchEmptyTitle => 'Søk i denne samtalen';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Skriv inn tekst, en forfatter eller et innholdsfilter for å finne meldinger.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Meldinger indekseres';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Prøv igjen om litt når søket er ferdig med å indeksere dette omfanget.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Ingen resultater';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Prøv andre søkeord eller filtre.';

  @override
  String get channelDetailsMembersOnline => 'Pålogget';

  @override
  String get channelDetailsMembersOffline => 'Frakoblet';

  @override
  String get channelDetailsMemberYou => 'Du';

  @override
  String get channelDetailsSearchUsersHint => 'Søk etter brukere';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Skriv for å søke etter medlemmer';

  @override
  String get channelDetailsSearchUsersEmpty => 'Ingen brukere funnet';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Ingen brukere tilgjengelige';

  @override
  String get channelDetailsDone => 'Ferdig';

  @override
  String get channelDetailsHasFilterPrompt => 'Vis meldinger som inneholder:';

  @override
  String get channelDetailsRetry => 'Prøv igjen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Festet melding';

  @override
  String get channelDetailsSearchResultTitle => 'Søkeresultat';

  @override
  String get channelDetailsJumpToMessage => 'Gå til melding';

  @override
  String get channelDetailsUnpinMessage => 'Løsne melding';

  @override
  String get channelDetailsCopyMessageLink => 'Kopier meldingslenke';

  @override
  String get channelDetailsCopyMessageId => 'Kopier meldings-ID';

  @override
  String get channelDetailsMessageUnpinned => 'Melding løsnet';

  @override
  String get channelDetailsSearchScopeCurrentCommunity =>
      'Gjeldende fellesskap';

  @override
  String get channelDetailsSearchScopeCurrentDm =>
      'Gjeldende direktemeldingssamtale';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Alle fellesskap';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Bare alle direktemeldingssamtaler';

  @override
  String get channelDetailsSearchScopeAllDms => 'Alle direktemeldingssamtaler';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Bare åpne direktemeldingssamtaler';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Åpne direktemeldingssamtaler';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Alle direktemeldingssamtaler + fellesskap';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Åpne direktemeldingssamtaler + fellesskap';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Søk kun i dette fellesskapet';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Søk bare i denne direktemeldingssamtalen';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'På tvers av alle fellesskap du er med i';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Bare i alle direktemeldingssamtaler du noen gang har deltatt i';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'I alle direktemeldingssamtaler du noen gang har deltatt i';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'I alle åpne direktemeldinger du har for øyeblikket';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'I alle åpne DM-er du har for øyeblikket';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'På tvers av alle direktemeldinger du noensinne har vært i + alle fellesskap du for øyeblikket er i';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'I alle direkte meldinger du har åpne + alle fellesskap du er medlem av';

  @override
  String get channelDetailsSearchSortNewest => 'Nyeste først';

  @override
  String get channelDetailsSearchSortOldest => 'Eldste først';

  @override
  String get channelDetailsSearchSortRelevance => 'Mest relevant';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Vis nyeste meldinger først';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Vis eldste meldinger først';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Vis de mest relevante meldingene først';

  @override
  String get channelDetailsSearchContentImage => 'Bildeopplasting';

  @override
  String get channelDetailsSearchContentVideo => 'Videoopplasting';

  @override
  String get channelDetailsSearchContentAudio => 'Lydopplasting';

  @override
  String get channelDetailsSearchContentFile => 'Filopplasting';

  @override
  String get channelDetailsSearchContentLink => 'Lenke';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Forhåndsvisning av lenke eller innebygd innhold';

  @override
  String get channelDetailsSearchContentSticker => 'Klistremerke';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Kun opplastede bildefiler';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Kun opplastede videofiler';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Kun opplastede lydfiler';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Et hvilket som helst opplastet vedlegg';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL skrevet inn i meldingsteksten';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Hentede forhåndsvisninger og innebygd innhold, ikke opplastinger';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Klistremerke lagt til meldingen';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typer';
  }

  @override
  String get personalNotesTitle => 'Personlige notater';

  @override
  String get personalNotesSubtitle =>
      'Din private plass for tanker og påminnelser';

  @override
  String groupDmWelcome(String displayName) {
    return 'Velkommen til $displayName. Legg til venner for å få gruppen i gang.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Rediger gruppe';

  @override
  String get groupDmWelcomeAddFriends => 'Legg til venner i gruppen';

  @override
  String get dmGroupInvites => 'Invitasjoner';

  @override
  String get groupDmEditTitle => 'Rediger gruppe';

  @override
  String get groupDmGroupName => 'Gruppenavn';

  @override
  String get groupDmMyGroup => 'Min gruppe';

  @override
  String get groupDmGroupNameMaxLength =>
      'Gruppenavnet kan ikke overstige 100 tegn';

  @override
  String get groupDmGroupIcon => 'Gruppeikon';

  @override
  String get groupDmUploadIcon => 'Last opp ikon';

  @override
  String get groupDmChangeIcon => 'Endre ikon';

  @override
  String get groupDmRemoveIcon => 'Fjern ikon';

  @override
  String get groupDmUpdated => 'Gruppe oppdatert';

  @override
  String get groupDmUpdateFailed => 'Kunne ikke oppdatere gruppen. Prøv igjen.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animerte ikoner støttes ikke. Bruk et statisk bilde.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animerte ikoner støttes ikke';

  @override
  String get groupDmIconFileTooLargeTitle => 'Ikonfilen er for stor';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Filen er for stor. Velg en fil som er mindre enn $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Ikonformatet støttes ikke';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Filtypen støttes ikke.';

  @override
  String get groupDmInvalidImage => 'Ugyldig bilde';

  @override
  String get groupDmInvalidImageBody => 'Bildet er ugyldig. Prøv et annet.';

  @override
  String get groupDmAddFriends => 'Legg til';

  @override
  String get groupDmOrSendInvite => 'eller send en invitasjon til en venn:';

  @override
  String get groupDmGenerateInviteLink => 'Generer invitasjonslenke';

  @override
  String get groupDmCreateInvite => 'Opprett';

  @override
  String get groupDmInviteExpires24Hours =>
      'Invitasjonen din utløper om 24 timer';

  @override
  String get groupDmAddFriendFailed =>
      'Kunne ikke legge til denne vennen i gruppen. Prøv igjen.';

  @override
  String get groupDmGroupFull =>
      'Denne gruppen er full. Fjern noen før du legger til flere.';

  @override
  String get groupDmRateLimited => 'Du er for rask. Vent litt og prøv igjen.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Kunne ikke generere en invitasjonslenke. Prøv igjen.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Kunne ikke opprette en invitasjonslenke. Prøv igjen.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Du har ikke tillatelse til å opprette en invitasjon i denne kanalen.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Dette fellesskapet har nådd invitasjonsgrensen.';

  @override
  String get groupDmCopyInviteFailed => 'Kunne ikke kopiere invitasjonslenke';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Bare gruppeeieren kan administrere invitasjoner.';

  @override
  String get groupDmNoInvitesCreated => 'Ingen invitasjoner opprettet';

  @override
  String get groupDmLoadingInvites => 'Laster inn invitasjoner …';

  @override
  String get groupDmInvitesLoadFailed =>
      'Kunne ikke laste inn invitasjoner. Prøv igjen.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Trekke tilbake denne invitasjonen? Kan ikke angres.';

  @override
  String get groupDmInviteRevoked => 'Invitasjon trukket tilbake';

  @override
  String get groupDmRemoveFromGroup => 'Fjern fra gruppe';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Fjerne $userName fra gruppen?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Fjern';

  @override
  String get groupDmRemovedFromGroup => 'Fjernet fra gruppen';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName er fortsatt i gruppen. Prøv igjen om litt.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Opprettet av $name. Utløper om $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Dette er starten på $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Send deg selv en melding';

  @override
  String channelComposerHint(String channelName) {
    return 'Send melding til #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Send melding til @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Send melding til $groupName';
  }

  @override
  String get groupDmComposerHint => 'Meldingsgruppe';

  @override
  String get composerHint => 'Melding';

  @override
  String get composerOpenExpressionPicker => 'Åpne uttrykksvelger';

  @override
  String get composerShowKeyboard => 'Vis tastatur';

  @override
  String get composerCloseAttachmentPanel => 'Lukk vedleggsvelger';

  @override
  String get composerSendMessage => 'Send melding';

  @override
  String get chatAttachmentPanelPhotos => 'Bilder';

  @override
  String get chatAttachmentPanelFiles => 'Filer';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Tilgang til bildebiblioteket kreves';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Tillat tilgang til bildebiblioteket for å bla gjennom og legge ved nylige bilder og videoer.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Åpne innstillinger';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Bare bilder og videoer du har valgt å dele, vises her.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Administrer';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', sender';

  @override
  String get messageAccessibilityFailedSuffix => ', sendt feil';

  @override
  String get messageAccessibilityAttachmentSummary => 'en vedlegg';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count vedlegg';
  }

  @override
  String get messageAccessibilityImageSummary => 'et bilde';

  @override
  String get messageAccessibilityVideoSummary => 'en video';

  @override
  String get messageAccessibilityAudioSummary => 'en lydfil';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'klistremerke $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'fil $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'en vedlegg med spoilere';

  @override
  String get messageAccessibilityEmbedSummary => 'en embedding';

  @override
  String get messageAccessibilityEmptySummary => 'en melding';

  @override
  String get personalNotesPrivateSpace => 'Din private plass';

  @override
  String get purgePersonalNotes => 'Slett personlige notater';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Dette vil permanent slette hver melding og vedlegg i dine personlige notater. Dette kan ikke angres.';

  @override
  String get purgePersonalNotesConfirmButton => 'Tøm';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Slettet $count meldinger fra personlige notater';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Personlige notater var allerede tomme';

  @override
  String get purgePersonalNotesFailed => 'Kunne ikke tømme personlige notater';

  @override
  String get userSettingsGroupYourAccount => 'Din konto';

  @override
  String get userSettingsGroupBilling => 'Fakturering';

  @override
  String get userSettingsGroupApplication => 'App';

  @override
  String get userSettingsGroupDeveloper => 'Utvikler';

  @override
  String get userSettingsGroupStaffOnly => 'Kun for ansatte';

  @override
  String get userSettingsSearchPlaceholder => 'Søk i innstillinger ...';

  @override
  String get userSettingsSearchClear => 'Tøm søk';

  @override
  String get userSettingsSearchNoResults => 'Ingen innstillinger funnet';

  @override
  String get userSettingsCopyLinkToSection => 'Kopier lenke til seksjonen';

  @override
  String get userSettingsCopyLinkToPage => 'Kopier lenke til side';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Side for $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sikkerhet og innlogging';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Gaver';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Fullfør registreringen av kontoen din';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Gjør krav på kontoen din for å løse inn eller administrere Plutonium-gavekoder.';

  @override
  String get giftSettingsRedeemTitle => 'Løs inn en gave';

  @override
  String get giftSettingsRedeemDescription =>
      'Skriv inn en gavekode for å løse inn Plutonium for kontoen din.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Skriv inn gavekode …';

  @override
  String get giftSettingsRedeemButton => 'Løs inn';

  @override
  String get giftSettingsRedeemSuccess =>
      'Gaven ble løst inn. Nyt Plutoniumet ditt.';

  @override
  String get giftSettingsPurchasedTitle => 'Kjøpte gaver';

  @override
  String get giftSettingsPurchasedDescription =>
      'Administrer dine kjøpte Plutonium-gavekoder. Del gave-URL-en med noen spesiell, eller løs den inn selv!';

  @override
  String get giftSettingsEmptyTitle => 'Ingen gaver ennå';

  @override
  String get giftSettingsEmptyDescription =>
      'Kjøp en Plutonium-gave fra Plutonium-fanen for å dele med venner.';

  @override
  String get giftSettingsGoToPlutonium => 'Gå til Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Kunne ikke laste inn gavebeholdning';

  @override
  String get giftSettingsLoadFailedDescription => 'Prøv igjen senere.';

  @override
  String get giftSettingsTryAgain => 'Prøv igjen';

  @override
  String get giftSettingsGiftUrl => 'Gave-URL';

  @override
  String get giftSettingsCopy => 'Kopier';

  @override
  String get giftSettingsCopied => 'Kopiert';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Kjøpt $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Innløst $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Løst inn av $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Denne gaven er innløst';

  @override
  String get giftSettingsRedeemForYourself => 'Løs inn på egen konto';

  @override
  String get giftSettingsShareWithFriend => 'Del med en venn';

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
  String get premiumMonthly => 'Månedlig';

  @override
  String get premiumYearly => 'Årlig';

  @override
  String get premiumBuyGift => 'Kjøp gave';

  @override
  String get premiumScrollPrompt =>
      'Rull ned for å se alle fordelene som følger med Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratis vs. Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftBannerOne => 'Du har en ny gavekode som venter på deg!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Du har $count nye gavekoder som venter på deg!';
  }

  @override
  String get premiumViewGifts => 'Se gaver';

  @override
  String get premiumReadyToUpgrade => 'Klar for å oppgradere?';

  @override
  String get premiumReadyToBuyGift => 'Klar til å kjøpe en gave?';

  @override
  String get premiumManageSubscription => 'Administrer abonnement';

  @override
  String get premiumRedeemGiftCode => 'Løs inn gavekode';

  @override
  String get premiumGiftBadge => 'Gave';

  @override
  String get premiumCancelSubscriptionTitle => 'Si opp abonnementet?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Du beholder fordelene dine frem til neste fornyelsesdato, og har deretter en respittperiode på 3 dager til å abonnere på nytt og beholde abonnementshistorikken din.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Si opp abonnement';

  @override
  String get premiumPurchaseHistoryTitle => 'Kjøpshistorikk';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Dine siste fakturaer. For å endre betalingsmåten for abonnementet ditt, legg til eller velg en i faktureringsportalen og sett den som standard.';

  @override
  String get premiumManagePaymentMethods => 'Administrer betalingsmåter';

  @override
  String get premiumSelfServeRefundButton => 'Refunder siste kjøp';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ved å kjøpe godtar du <terms>vilkårene for bruk</terms> og <privacy>personvernreglene</privacy>.',
      'terms': 'Ved å kjøpe godtar du <terms>vilkårene for bruk</terms>.',
      'other': 'Ved å kjøpe godtar du <privacy>personvernreglene</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ved å kjøpe godtok du <terms>vilkårene for bruk</terms> og <privacy>personvernreglene</privacy>.',
      'terms': 'Ved å kjøpe godtok du <terms>vilkårene for bruk</terms>.',
      'other': 'Ved å kjøpe godtok du <privacy>personvernreglene</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Vilkår for bruk</terms> og <privacy>Personvernregler</privacy>',
      'terms': '<terms>Vilkår for bruk</terms>',
      'other': '<privacy>Personvernregler</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktiv til $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Avsluttes ved periodens slutt';

  @override
  String premiumCancelsOn(String date) {
    return 'Avbestilles den $date. Fordelene forblir aktive frem til da.';
  }

  @override
  String get premiumReactivateSubscription => 'Reaktiver';

  @override
  String premiumGiftedUntil(String date) {
    return 'Gitt til $date. Fornyes ikke automatisk.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Gaven din er utløpt. Abonner for å beholde Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Du blir belastet nå. Din gjenværende gaveperiode legges til etter betalingsperioden din, slik at ingenting går tapt.';

  @override
  String get premiumComparisonFeatureColumn => 'Funksjon';

  @override
  String get premiumDisclaimerRefund =>
      'Selvbetjent refusjon er tilgjengelig innen 3 dager etter betaling, én gang hver 30. dag. Refusjon av et abonnement kansellerer det. Kjøpere i EU/EØS fraskriver seg den 14-dagers angreretten ved utsjekk for å få umiddelbar tilgang til innhold. Bruk refusjonsknappen i appen i stedet for en tilbakeføring. Tilbakeføringer kan permanent begrense kontoen din. Stripe håndterer betaling sikkert. Vi ser aldri hele kortnummeret ditt.';

  @override
  String get premiumTermsOfService => 'Vilkår for bruk';

  @override
  String get premiumPrivacyPolicy => 'Personvernregler';

  @override
  String get premiumCheckoutStartFailedTitle => 'Kunne ikke starte betaling';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Noe gikk galt da betalingsprosessen skulle startes. Prøv igjen om et øyeblikk.';

  @override
  String get premiumPlanUnavailable =>
      'Dette abonnementet er ikke tilgjengelig. Kontakt kundestøtte.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Dette abonnementet er ikke tilgjengelig. Kontakt administratorene av denne instansen.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Prisene i denne versjonen av appen er litt høyere fordi $percent av hver betaling går til kostnadene ved å distribuere den.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Fullfør betaling';

  @override
  String get premiumCompletePaymentBody =>
      'Du navigerer nå til Stripe for å fullføre betalingen. Gå tilbake til Fluxer når du er ferdig.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Velg betalingsmåte';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Betal med Pix automático for å godkjenne gjentakende belastninger direkte fra din brasilianske bank. Eller velg bruk kort for å legge inn et kredittkort på Stripes neste skjerm.';

  @override
  String get premiumUsePix => 'Bruk Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Betal med UPI for å sette opp en RBI-kompatibel e-mandat fra din indiske bank. Eller velg bruk kort for å legge inn et kredittkort på Stripes neste skjerm.';

  @override
  String get premiumUseUpi => 'Bruk UPI';

  @override
  String get premiumUseCard => 'Bruk kort';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Kunne ikke åpne faktureringsportalen';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Noe gikk galt under åpningen av faktureringsportalen. Prøv igjen om et øyeblikk.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Du er allerede Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary inkluderer allerede permanent tilgang, så et gjentakende abonnement er ikke nødvendig. Du kan fortsatt kjøpe gaver til andre.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonnementet finnes allerede';

  @override
  String get premiumExistingSubscriptionBody =>
      'Vi fant et eksisterende Fluxer Plutonium-abonnement for denne kontoen. Administrer det i den sikre faktureringsportalen for å oppdatere betalingsdetaljer eller sjekke fornyelsesstatus. Hvis du nettopp betalte, vent et minutt og lukk denne siden på nytt.';

  @override
  String get premiumPurchasesDisabledTitle => 'Kjøp er ikke tilgjengelig';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Kjøp er deaktivert for denne kontoen. Kontakt $supportEmail hvis dette ser feil ut.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Kjøp er deaktivert for denne kontoen. Kontakt administratorene av denne instansen hvis dette ser feil ut.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Gjør krav på kontoen din for å kjøpe Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Du må bekrefte e-posten din før du kan kjøpe Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Fellesskap';

  @override
  String get premiumPerkMessageCharacterLimit => 'Tegngrense for meldinger';

  @override
  String get premiumPerkFileUploadSize => 'Filopplastingsstørrelse';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Bruk animerte emojier';

  @override
  String get premiumPerkVideoQuality => 'Videokvalitet';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animerte avatarer og profilbannere';

  @override
  String get premiumPerkEarlyAccess => 'Tidlig tilgang til nye funksjoner';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Opptil 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly eller $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'eller';

  @override
  String get storePlutoniumManageHeading => 'Abonnementet ditt';

  @override
  String get storePlutoniumCompareProfile =>
      'En egen profil for hvert fellesskap';

  @override
  String get storePlutoniumCompareBadge => 'Abonnentmerke på profilen din';

  @override
  String get storePlutoniumCompareBackgrounds => 'Videobakgrunner du kan lagre';

  @override
  String get storePlutoniumCompareCommunities => 'Fellesskap du kan bli med i';

  @override
  String get storePlutoniumCompareCharacters => 'Tegn i én melding';

  @override
  String get storePlutoniumCompareUpload => 'Største fil du kan laste opp';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Bruk animerte emojier i meldinger';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Bruk egendefinerte emojier og klistremerker i ethvert fellesskap';

  @override
  String get storePlutoniumCompareAvatar => 'Animert avatar og profilbanner';

  @override
  String get storePlutoniumCompareThemes => 'Egendefinerte temaer for appen';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Lær mer om Visionary.';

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
      'Egendefinerte emojier og klistremerker i alle chatter';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animert profil, merke og valgfritt firesifret nummer';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'En egen profil for hvert fellesskap';

  @override
  String get storePlutoniumHighlightsMore => 'Og mer';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Fornyes automatisk via Google Play til du sier opp.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Fornyes automatisk via App Store til du sier opp.';

  @override
  String get storePlutoniumAppleEula => 'Apples standard bruksvilkår (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Gjenopprett kjøp';

  @override
  String get storePlutoniumRestoreDone =>
      'Plutonium-abonnementet ditt er gjenopprettet.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Det finnes ikke noe Plutonium-abonnement å gjenopprette for denne Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Kunne ikke gjenopprette kjøp. Prøv igjen om litt.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Du har allerede et Fluxer Plutonium-abonnement.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account på denne enheten betaler allerede for Plutonium på en annen Fluxer-konto.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium ble ikke lagt til';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store bekreftet kjøpet ditt, men Plutonium kunne ikke legges til på denne kontoen. Trykk på «Gjenopprett kjøp» for å prøve igjen, eller kontakt brukerstøtten hvis det fortsatt ikke fungerer.';

  @override
  String get storePlutoniumWaiting =>
      'Kjøpet er mottatt. Plutonium vises her når det er aktivert.';

  @override
  String get storePlutoniumApprovalPending =>
      'Kjøpet ditt venter på godkjenning. Plutonium legges til på kontoen din når det er godkjent.';

  @override
  String get storePlutoniumLoadFailed =>
      'Kunne ikke laste inn Plutonium-abonnementer. Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get storePlutoniumRetry => 'Prøv igjen';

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
      'Visionary inkluderer allerede permanent tilgang, så et gjentakende abonnement er ikke nødvendig.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Personverndashbord';

  @override
  String get userSettingsNavAuthorizedApps => 'Autoriserte apper';

  @override
  String get userSettingsNavBlockedUsers => 'Blokkerte brukere';

  @override
  String get userSettingsNavLinkedDevices => 'Tilkoblede enheter';

  @override
  String get userSettingsNavConnections => 'Tilkoblinger';

  @override
  String get userSettingsNavLookAndFeel => 'Utseende';

  @override
  String get userSettingsNavAccessibility => 'Tilgjengelighet';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Lyd og video';

  @override
  String get userSettingsNavShortcuts => 'Snarveier';

  @override
  String get audioAndVideoAudioSectionTitle => 'Lyd';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Konfigurer mikrofonen, høyttalerne og stemmebehandlingen din.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Konfigurer kameraet og skjermdelingskvaliteten din.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Oppførsel under samtale';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Vis bekreftelsesvarsler under tale- og videosamtaler.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Inndataenhet';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Utdataenhet';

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
  String get audioAndVideoUseSpeakerLabel => 'Bruk høyttaler';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Når den er av, spilles lyden av gjennom ørepluggen eller tilkoblede hodetelefoner.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Inndatavolum';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Utgangsvolum';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Talebehandling';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Tale i fokus';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Anbefalt. Renser mikrofonlyden for tydelig tale.';

  @override
  String get audioAndVideoDirectInputLabel => 'Direkte inndata';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sender lyden din uendret. Best hvis du bruker ekstern lydprogramvare.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Egendefinert';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Juster hver innstilling selv: støydemping, ekkodemping og forsterkning.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Støyreduksjon';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Ingen';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Ekkodemping';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatisk forsterkningskontroll';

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
  String get audioAndVideoMicTestStopLabel => 'Stopp mikrofontest';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Speil kamera';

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
      'Skjermdelingskvalitet';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Bildefrekvens';

  @override
  String get audioAndVideoFrameRate15Label => '15 bilder/sek';

  @override
  String get audioAndVideoFrameRate30Label => '30 bilder/sek';

  @override
  String get audioAndVideoFrameRate60Label => '60 bilder/sek';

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
      'Ikke spør når jeg skjuler kameraet mitt';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Ikke spør når du skjuler skjermdelingen min';

  @override
  String get userSettingsNavNotifications => 'Varsler';

  @override
  String get notificationsGeneralSectionTitle => 'Generelt';

  @override
  String get notificationsEnableNotificationsLabel => 'Slå på varsler';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Få varsler når du mottar meldinger. Du må kanskje tillate varsler for $productName i enhetsinnstillingene dine. Åpne varslingsinnstillingene fra menyen til et fellesskap for å justere varsler for hver kanal og hvert fellesskap.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Aktiver skrivebordsvarsler';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Bruker varslingssenteret i operativsystemet. For innstillinger per kanal eller fellesskap kan du høyreklikke på et fellesskapsikon og åpne varslingsinnstillingene.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Inaktivitetstid før push-varsler';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName unngår å sende push-varsler til mobilenhetene dine når du bruker datamaskinen. Velg hvor lenge du må være inaktiv på datamaskinen før du mottar push-varsler.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minutt';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minutter';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Innstilling for omtaler';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Innstilling for omtaler i svar';

  @override
  String get notificationsMentionNoPreferenceName => 'Ingen preferanse';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Foretrekk @omtale';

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
      'Foretrekk ingen @omtale';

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
  String get notificationsTtsSectionTitle => 'Tekst-til-tale-varsler';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Aktiver opplesing av /tts-meldinger';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'La /tts lese meldingen din høyt. Hvis du deaktiverer innstillingen, blir disse kommandoene vanlig tekst.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Juster avspillingshastighet i ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Tilgjengelighet';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatisk opplesing av meldinger';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Konverterer innkommende innhold til tale, uavhengig av om det kom fra /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Alle kanaler';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Få alle innkommende meldinger lest opp, uansett hvilken kanal som er åpen.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Kun aktiv kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Leser bare opp meldinger i kanalen du ser på. Opplesningen følger deg når du bytter kanal.';

  @override
  String get notificationsTtsModeNeverName => 'Aldri automatisk';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Forbli stille med mindre noen kjører /tts manuelt.';

  @override
  String get notificationsTtsModeAriaLabel => 'Les opp alle meldinger';

  @override
  String get notificationsSoundsSectionTitle => 'Lyder';

  @override
  String get notificationsMasterVolumeLabel => 'Hovedvolum';

  @override
  String get notificationsMasterVolumeDescription =>
      'Angir nivået for alle lydeffekter. Overstyringer per lyd ignorerer dette.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Tilbakestill til standardvolum';

  @override
  String get notificationsDisableAllSoundsLabel => 'Deaktiver alle varsellyder';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'De nåværende innstillingene for varsellyder beholdes.';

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
  String get notificationsPreviewSound => 'Spill av lydprøve';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volum per lyd';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Angi egendefinerte volumer for individuelle lyder. Lyder uten en overstyring følger hovedvolumet.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktive tilpassede voluminnstillinger for lyder: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Følger hovedinnstilling • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Tilbakestill $label til hovedvolum';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Tilbakestill alle overstyringer';

  @override
  String notificationsMuteSound(String label) {
    return 'Slå av lyden for $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Slå på lyden for $label';
  }

  @override
  String get notificationsSoundMessage => 'Varsler for fellesskapsmeldinger';

  @override
  String get notificationsSoundDirectMessage => 'Varsler for direktemeldinger';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Varsler om meldinger i nåværende kanal';

  @override
  String get notificationsSoundMute => 'Mikrofonen dempet';

  @override
  String get notificationsSoundUnmute => 'Mikrofonen slått på';

  @override
  String get notificationsSoundDeaf => 'Lyden slått av';

  @override
  String get notificationsSoundUndeaf => 'Lyden slått på';

  @override
  String get notificationsSoundUserJoin => 'Bruker blir med i kanalen';

  @override
  String get notificationsSoundUserLeave => 'Bruker forlater kanalen';

  @override
  String get notificationsSoundUserMove => 'Bruker flyttet kanal';

  @override
  String get notificationsSoundViewerJoin => 'Seer blir med i strømmen';

  @override
  String get notificationsSoundViewerLeave => 'Seer forlater strømmen';

  @override
  String get notificationsSoundVoiceDisconnect => 'Taletilkobling brutt';

  @override
  String get notificationsSoundIncomingRing => 'Innkommende anrop';

  @override
  String get notificationsSoundCameraOn => 'Kamera på';

  @override
  String get notificationsSoundCameraOff => 'Kamera av';

  @override
  String get notificationsSoundScreenShareStart => 'Start av skjermdeling';

  @override
  String get notificationsSoundScreenShareStop => 'Stopp av skjermdeling';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Kunne ikke oppdatere tidspunkt for push-varsler. Prøv igjen.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Kunne ikke oppdatere varslingsinnstilling. Prøv igjen.';

  @override
  String get notificationsPermissionDeniedTitle => 'Varsler blokkert';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Kunne ikke aktivere varsler. Tillat varslingstillatelse for å fortsette.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Push-leverandør';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributør';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Ikke valgt';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Velg distributør';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Endre push-distributør';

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
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push-relé';

  @override
  String get notificationsPushDeliveryRelayInUse => 'I bruk';

  @override
  String get notificationsPushDeliveryRelayOff => 'Av';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Ikke i bruk';

  @override
  String get notificationsPushRelaySectionTitle => 'Relé for push-varsler';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider leverer bare push-varsler via sin egen tjeneste, så varsler til denne enheten går gjennom Fluxer-reléet.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Bruk Fluxers push-relé';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Hvis du slår av dette, fjernes enhetens push-registrering, og enheten slutter å motta push-varsler.';

  @override
  String get pushRelayConsentTitle => 'Relé for push-varsler';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider leverer bare push-varsler via sin egen tjeneste, så varsler til denne enheten går gjennom Fluxer-reléet.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Godta ';

  @override
  String get pushRelayConsentNoticeLink =>
      'personvernerklæringen for push-reléet';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' for å slå på push-varsler på denne enheten. Du trenger bare å godta én gang per enhet.';

  @override
  String get pushRelayConsentAgree => 'Godta og fortsett';

  @override
  String get pushRelayConsentDecline => 'Ikke nå';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Språk og tid';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Grensesnittspråk';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Velg språket som brukes i hele appen';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Tidsformat';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Velg hvordan klokkeslett vises i appen';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Valg av tidsformat';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatisk';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-timers';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-timers';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Tidsformat for appens språk: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Systemets tidsformat: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Bruk systemets regionale innstillinger for tidsformat';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Kunne ikke oppdatere tidsformat';

  @override
  String get userSettingsNavDefaultApps => 'Standardapper';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Nettleser';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Velg hvilken nettleser som åpnes når du trykker på en lenke.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Hvis en app er installert for et nettsted, vil lenker åpnes i den appen først.';

  @override
  String get defaultAppsWebBrowserInApp => 'Nettleser i appen';

  @override
  String get defaultAppsWebBrowserExternal => 'Ekstern nettleser';

  @override
  String get userSettingsNavAppIcon => 'Appikon';

  @override
  String get appIconSectionTitle => 'Appikon';

  @override
  String get appIconSectionDescription =>
      'Velg hvilket ikon som vises på startskjermen din.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Velg hvilket ikon som vises på startskjermen din. Appen starter på nytt når du bytter ikon.';

  @override
  String get appIconAndroidChangeTitle => 'Bytte appikon?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer starter på nytt for å bruke det nye ikonet på startskjermen.';

  @override
  String get appIconAndroidChangeConfirm => 'Endre ikon';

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
  String get appIconOptionChromaticAberration => 'Kromatisk aberrasjon';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistisk';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalistisk i gråtoner';

  @override
  String get appIconUnsupported =>
      'Det er ikke mulig å endre appikonet på denne enheten.';

  @override
  String get userSettingsNavAdvanced => 'Avansert';

  @override
  String get advancedPerformanceReportingTitle => 'Ytelsesrapportering';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Hjelp Fluxer med å rette feil i denne appen ved å dele krasj- og ytelsesdata. Dette er av som standard.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Send krasj- og ytelsesrapporter';

  @override
  String get advancedCrashReportingDescription =>
      'Rapportene går til Fluxers feilsporing, også når du er logget inn på en annen instans. De er knyttet til en tilfeldig ID for denne installasjonen og inneholder ikke konto-ID-en din, instansnavn eller meldingsinnhold.';

  @override
  String get observabilityReportingConsentTitle =>
      'Hjelp oss med å rette krasj';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer ble avsluttet uventet. Å sende en krasjrapport hjelper oss å finne og rette problemet raskere.';

  @override
  String get observabilityReportingConsentBody =>
      'Rapportene inneholder krasjlogger, feil, ytelsesdata, tidsbruk for nettverksforespørsler og skjermene og trykkene som førte frem til et problem, knyttet til en tilfeldig ID for denne installasjonen. De inneholder aldri meldingsinnhold, og de sendes bare til Fluxers egen feilsporing. Du kan slå dette av når som helst.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'For å slå det på senere, gå til Innstillinger → Avansert → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Send krasjrapporter';

  @override
  String get observabilityReportingConsentDecline => 'Ikke spør igjen';

  @override
  String get observabilityReportingConsentNotNow => 'Ikke nå';

  @override
  String get advancedSettingsConfigure => 'Konfigurer';

  @override
  String get advancedSettingsCategoryPrivacy => 'Personvern';

  @override
  String get advancedSettingsCategoryAppearance => 'Utseende';

  @override
  String get advancedSettingsCategoryAccessibility => 'Tilgjengelighet';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Medier';

  @override
  String get advancedSettingsCategoryVoice => 'Tale';

  @override
  String get advancedSettingsCategoryDeveloper => 'Utvikler';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Aktiver tekstmarkering';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Tillat markering av tekst i appen';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Aktiver miniatyrbilder ved spoling i video';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatyrbilde eller oppdatert videobilde mens du spoler';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptisk tilbakemelding';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Vibrasjonsfeedback for trykk og handlinger. Synkroniseres ikke på tvers av enheter.';

  @override
  String get advancedSettingShowNekoLabel => 'Vis Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-katt som jager musepekeren din';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Vis Neko på chatteinndataen din';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Zoom-animasjon ved oppstart';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Skaler ut logoen når du forlater startskjermen';

  @override
  String get advancedSettingSplashQuotesLabel => 'Sitater på oppstartsskjermen';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Vis et tilfeldig sitat på oppstartsskjermen. Synkroniseres ikke mellom enheter.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Tastaturtips';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Tastatursnarveier i verktøytips';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Atferd ved deltakelse i talekanal';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Bekreftelse eller dobbeltklikk for å bli med i talekanaler i fellesskap';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Krev dobbeltklikk for å bli med i talekanaler';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Bekreft før du blir med i talekanaler';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Send GIF-er automatisk når de er valgt';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Send GIF-er automatisk fra velgeren uten bekreftelse';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medieknapper';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Tilpass hvilke knapper og indikatorer som vises på medievedlegg og innebygde elementer';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Last opp vedlegg før du sender';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Begynn å laste opp vedlegg så snart de legges til i meldingsfeltet';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Fjern sporingsparametere fra URL-er';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Fjern automatisk sporingsparametere fra URL-er i meldinger du sender';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Stol på alle eksterne lenker';

  @override
  String get advancedSettingSearchEnginesLabel => 'Søkemotorer';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Konfigurer søkemotorer som brukes for markert tekst';

  @override
  String get advancedSettingTranslatorsLabel => 'Oversettere';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfigurer oversettelsestjenester som brukes for markert tekst';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Omvendt bildesøk';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Leverandører for omvendt bildesøk';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Handlingsfelt for meldinger';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Tilpass handlingsfeltet som vises når du holder musepekeren over meldinger';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Autofullføring av uttrykk';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Velg hva som vises når du skriver et kolon i meldingsfeltet';

  @override
  String get advancedSettingInputButtonsLabel => 'Knapper i meldingsfeltet';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Velg hvilke knapper som skal vises i meldingsfeltet';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Rull til bunnen når du sender en melding';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Velg hvordan chatten ruller etter at du har sendt en melding';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Hopp over bekreftelse for «Merk alle som lest»';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Merk alle uleste kanaler i innboksen som lest umiddelbart, uten å be om bekreftelse';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Skjul dempede kanaler som standard';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Skjul dempede kanaler i sidefeltene til fellesskap';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Vis GIF-indikator';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Vis indikator for utløp av vedlegg';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Vis sletteknapp';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Vis nedlastingsknapp';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Vis knapp for å skjule innebygd innhold';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Vis handlingsfelt for meldinger';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'Vis kun mer-knappen';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Vis hurtigreaksjoner';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Aktiver Shift for å utvide';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Vis standardemojier i autofullføring av uttrykk';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Vis egendefinerte emojier i autofullføring av uttrykk';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Vis klistremerker i autofullføring av uttrykk';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Vis GIF-knapp';

  @override
  String get advancedSettingShowStickersButtonLabel => 'Vis klistremerkeknapp';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Vis emojiknapp';

  @override
  String get advancedSettingShowSendButtonLabel => 'Vis send-knapp';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Vis varsler om nye enheter';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Spør om nye lydenheter';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Volumkontroller for tilkobling';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Vis skyveknapper for deltakervolum per enhet i talemenyer';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Innstillinger for forhåndsvisning av skjermdeling';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Innstillinger for forhåndsvisning, egne vinduer og strømmeminiatyrbilder';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Skjermdelingskodek';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videokodek for skjermdeling';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatisk (anbefalt)';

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
      'Sett forhåndsvisningen av skjermdelingen min på pause i bakgrunnen';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Skjul miniatyrbildet av strømmen min';

  @override
  String get advancedSettingDeveloperModeLabel => 'Aktiver utviklermodus';

  @override
  String get advancedSettingDeveloperModeDescription => 'Aktiver utviklermodus';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Standard søkemotor';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Velg hvilken søkemotor som skal brukes som standard når du søker etter markert tekst.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Innebygde søkemotorer';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Aktiver eller deaktiver innebygde søkemotorer. Aktiverte søkemotorer vises i kontekstmenyen for meldinger når tekst er markert.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Egendefinerte søkemotorer';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Legg til dine egne søkemotorer med et egendefinert URL-mønster. Bruk «$query» som plassholder for søketeksten.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Legg til søkemotor';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aktiver minst én søkemotor nedenfor.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Fjern søkemotor';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Standard oversetter';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Velg hvilken oversetter som skal brukes som standard når du oversetter markert tekst.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Innebygde oversettere';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Aktiver eller deaktiver innebygde oversettere. Aktiverte oversettere vises i kontekstmenyen for meldinger når tekst er markert.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Egendefinerte oversettere';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Legg til dine egne oversettere med et egendefinert URL-mønster. Bruk «$query» som plassholder for teksten som skal oversettes.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Legg til oversetter';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aktiver minst én oversetter nedenfor.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Fjern oversetter';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Standard omvendt bildesøk';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Velg hvilken tjeneste for omvendt bildesøk som skal brukes som standard når du søker etter et bilde.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Innebygd omvendt bildesøk';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Slå innebygde leverandører av omvendt bildesøk av eller på. Aktiverte leverandører vises i alternativene for bilder.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Egendefinert omvendt bildesøk';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Legg til dine egne leverandører for omvendt bildesøk med et egendefinert URL-mønster. Bruk «$url» som plassholder for bilde-URL-en.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Legg til omvendt bildesøk';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Søk med $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Oversett med $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aktiver minst én leverandør for omvendt bildesøk nedenfor.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Fjern omvendt bildesøk';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Legg til søkemotor';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Rediger søkemotor';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Legg til oversettelsesleverandør';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Rediger oversettelsesleverandør';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Legg til søkemotor for omvendt bildesøk';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Rediger søkemotor for omvendt bildesøk';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Navn';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-mønster';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Min søkemotor';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Min oversetter';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Mitt omvendte bildesøk';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Bruk \'$query\' der søketeksten skal settes inn.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Bruk «$query» der teksten som skal oversettes skal settes inn.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Bruk \'$url\' der bilde-URL-en skal settes inn.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Navn er påkrevd.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-mønster er påkrevd.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Mønster for URL må inneholde \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-mønsteret må inneholde plassholderen «$url».';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL-mønsteret må være en gyldig URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Legg til';

  @override
  String get advancedSettingEditSearchProviderAction => 'Rediger';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Fjern';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Er du sikker på at du vil fjerne $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Apper';

  @override
  String get userSettingsNavAppLogs => 'App-logger';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Personvernregler for Fluxer-appen';

  @override
  String get userSettingsTitle => 'Innstillinger';

  @override
  String get userSettingsCopyAppInfo => 'Kopier appinfo';

  @override
  String get userSettingsNavDeveloperTools => 'Utviklerverktøy';

  @override
  String get userSettingsNavLimitsConfig => 'Grensekonfigurasjon';

  @override
  String get userSettingsNavFeatureFlags => 'Funksjonsflagg';

  @override
  String get userSettingsNavHelp => 'Hjelp og brukerstøtte';

  @override
  String get userSettingsNavWhatsNew => 'Nyheter';

  @override
  String get userSettingsJoinFluxerLabs => 'Bli med i Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Gi tilbakemelding';

  @override
  String get userSettingsNavAppLicenses => 'App-lisenser';

  @override
  String get userSettingsAppLicensesDescription =>
      'Åpen kildekode-programvare som brukes av denne appen. Denne appen er bygget med Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Kunne ikke laste inn app-lisenser.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisenser',
      one: '1 lisens',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Logg ut';

  @override
  String get userSettingsLogOutConfirmTitle => 'Logge ut?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Du kan logge på igjen når som helst.';

  @override
  String get quickSwitcherTabSearch => 'Søk';

  @override
  String get quickSwitcherTabFriends => 'Venner';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Søk etter kanaler, personer eller fellesskap';

  @override
  String get quickSwitcherSearchFriends => 'Søk etter venner';

  @override
  String get quickSwitcherNoMatchesFound => 'Ingen treff';

  @override
  String get quickSwitcherEmptyHint =>
      'Prøv et annet navn, eller bruk prefiksene @ / # / ! / * for å filtrere resultater.';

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
  String get quickSwitcherSectionCommunities => 'Fellesskap';

  @override
  String get quickSwitcherHomeLabel => 'Hjem';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Direktemeldinger';

  @override
  String get quickSwitcherUserSettingsLabel => 'Brukerinnstillinger';

  @override
  String get quickSwitcherNotificationsLabel => 'Varsler';

  @override
  String get quickSwitcherBookmarksLabel => 'Lagrede meldinger';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Fjern fra lagrede meldinger';

  @override
  String get savedMessagesAddedToast => 'Lagt til i lagrede meldinger';

  @override
  String get savedMessagesRemovedToast => 'Fjernet fra lagrede meldinger';

  @override
  String get quickSwitcherMentionsLabel => 'Omtaler';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Ingen venner ennå';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Legg til en venn for å komme i gang.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Ingen venner samsvarer med søket';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Prøv et annet navn.';

  @override
  String get uiClose => 'Lukk';

  @override
  String get chatJumpToBottom => 'Hopp til bunnen';

  @override
  String get chatUnreadDividerNew => 'Ny';

  @override
  String get uiConfirm => 'Bekreft';

  @override
  String get uiUnderstood => 'Forstått';

  @override
  String get uiLoading => 'Laster inn';

  @override
  String get uiSearch => 'Søk';

  @override
  String get uiStartCall => 'Start samtale';

  @override
  String get uiStartVideoCall => 'Start videosamtale';

  @override
  String get uiPlay => 'Spill av';

  @override
  String get uiPause => 'Pause';

  @override
  String get uiDownload => 'Last ned';

  @override
  String get uiMoreActions => 'Flere handlinger';

  @override
  String get uiUnsavedChanges => 'Ulagrede endringer';

  @override
  String get uiReset => 'Tilbakestill';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Åpne fargevelger';

  @override
  String get uiSelectPlaceholder => 'Velg';

  @override
  String get uiSearchPlaceholder => 'Søk';

  @override
  String get uiNoOptionsFound => 'Ingen alternativer funnet';

  @override
  String get uiDismissNotification => 'Lukk varsel';

  @override
  String get uiColorPickerTitle => 'Fargevelger';

  @override
  String get mentionConfirmTitle => 'Nevne alle?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Dette vil varsle $count medlemmer. Fortsette?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Dette vil varsle $count online medlemmer. Fortsette?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Dette vil varsle $count medlemmer med rollen $roleName. Fortsette?';
  }

  @override
  String get mentionConfirmButton => 'Omtal';

  @override
  String get composerEmojiUnavailable => 'Du kan ikke bruke den emojien her.';

  @override
  String get instanceUrlLabel => 'Instans-URL';

  @override
  String get instanceUrlPlaceholder =>
      'Skriv inn instans-URL (f.eks. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Bruk fluxer.com for den offisielle instansen, eller den nøyaktige URL-en til en selvhostet instans.';

  @override
  String get resetToDefaultInstance => 'Tilbakestill til Fluxer';

  @override
  String get instanceConnect => 'Koble til';

  @override
  String get instanceConnecting => 'Kobler til …';

  @override
  String get instanceConnectFailed => 'Kunne ikke koble til instans';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Kunne ikke koble til $domain. Prøv igjen.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Kunne ikke lese konfigurasjonen til denne instansen. Sjekk adressen og prøv igjen.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Denne instansen er for gammel for denne appen. Be den som driver $domain, om å oppdatere Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain kjører en nyere versjon av Fluxer enn denne appen. Oppdater appen og prøv igjen.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain bruker ikke en sikker tilkobling (https). Fluxer kobler bare til over http for instanser på ditt lokale nettverk.';
  }

  @override
  String get instanceCompatibilityTitle => 'Kan ikke bruke denne instansen';

  @override
  String get instanceCompatibilityRetry => 'Prøv igjen';

  @override
  String get instanceCompatibilityUpdateApp => 'Oppdater appen';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Sjekk statussiden for oppdateringer.';

  @override
  String get instanceCompatibilityStatusPageLink => 'statusside';

  @override
  String get recentInstances => 'Nylige instanser';

  @override
  String removeRecentInstance(String domain) {
    return 'Fjern $domain fra nylige instanser';
  }

  @override
  String get instanceSheetTitle => 'Koble til instans';

  @override
  String get changeInstance => 'Endre';

  @override
  String get instanceConnectionRequired =>
      'Koble til instansen for å logge inn';

  @override
  String get guildNavbarDirectMessages => 'Direktemeldinger';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Utforsk fellesskap';

  @override
  String get discoveryExplore => 'Utforsk';

  @override
  String get discoveryExplorePublicCommunities => 'Utforsk offentlige samfunn';

  @override
  String get discoveryListingSubheading =>
      'Vil du liste samfunnet ditt her? Søk hvis du oppfyller kravene i samfunnets innstillinger > Utforsk.';

  @override
  String get discoverySearchCommunities => 'Søk i fellesskap';

  @override
  String get discoveryFilterByLanguage => 'Filtrer etter språk';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Alle språk';

  @override
  String get discoveryAllCategories => 'Alle';

  @override
  String get discoveryCategoryGaming => 'Spill';

  @override
  String get discoveryCategoryMusic => 'Musikk';

  @override
  String get discoveryCategoryEntertainment => 'Underholdning';

  @override
  String get discoveryCategoryEducation => 'Utdanning';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Vitenskap og teknologi';

  @override
  String get discoveryCategoryContentCreator => 'Innholdsskaper';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime og manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmer og TV';

  @override
  String get discoveryCategoryOther => 'Annet';

  @override
  String get discoveryNoCommunitiesMatch => 'Ingen fellesskap samsvarer.';

  @override
  String get discoveryJoinCommunity => 'Bli med i fellesskapet';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Tilkoblet';

  @override
  String discoveryOnlineCount(String count) {
    return '$count pålogget';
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
  String get discoveryCommunities => 'Fellesskap';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Kunne ikke bli med i dette fellesskapet';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Noe gikk galt. Prøv igjen om et øyeblikk.';

  @override
  String get discoveryJoinErrorFullTitle => 'Dette fellesskapet er fullt';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Dette fellesskapet har nådd medlemsgrensen sin, så du kan ikke bli med akkurat nå.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Du har nådd grensen for antall fellesskap';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Du er med i maksimalt antall fellesskap. Forlat ett og prøv igjen.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Du kan ikke bli med i dette fellesskapet';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Du har blitt utestengt fra dette fellesskapet.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Dette fellesskapet er ikke lenger tilgjengelig';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Det kan ha blitt fjernet fra Utforsk eller stengt for nye medlemmer. Oppdater siden, så vises det ikke lenger.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Du er for rask';

  @override
  String get discoveryJoinErrorRateLimitMessage => 'Vent litt og prøv igjen.';

  @override
  String get guildNavbarAddCommunity => 'Legg til et fellesskap';

  @override
  String get guildNavbarHelp => 'Hjelp';

  @override
  String get scrollIndicatorNew => 'Ny';

  @override
  String get scrollIndicatorNewMessages => 'Nye meldinger';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Skjul $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'valgt';

  @override
  String get guildNavbarGuildUnread => 'ulest';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varsler',
      one: '1 varsel',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'dempet';

  @override
  String get authShowPassword => 'Vis passord';

  @override
  String get authHidePassword => 'Skjul passord';

  @override
  String get authCheckStillWorking => 'Fortsatt i gang…';

  @override
  String get authVerificationFailed =>
      'Kunne ikke fullføre bekreftelsen. Prøv igjen.';

  @override
  String get chatLoadingMessages => 'Laster meldinger';

  @override
  String get friendsMessageFriend => 'Melding';

  @override
  String get friendsFriendActions => 'Vennshandlinger';

  @override
  String get friendsAcceptRequest => 'Godta venneforespørsel';

  @override
  String get friendsDeclineRequest => 'Avslå venneforespørsel';

  @override
  String get friendsCancelRequest => 'Trekk tilbake venneforespørsel';

  @override
  String get friendsOpenInbox => 'Innboks';

  @override
  String get friendsPageTitle => 'Mine venner';

  @override
  String get friendsActiveNowTitle => 'Aktiv nå';

  @override
  String get friendsActiveNowEmptyTitle => 'Det er stille for øyeblikket ...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Når venner er aktive i talekanaler, vises aktiviteten deres her.';

  @override
  String get friendsTabOnline => 'Pålogget';

  @override
  String get friendsTabAll => 'Alle';

  @override
  String get friendsTabPending => 'Ventende';

  @override
  String get friendsTabBlocked => 'Blokkert';

  @override
  String get friendsSearchOnline => 'Søk blant påloggede venner';

  @override
  String get friendsSearchAll => 'Søk etter venner';

  @override
  String get friendsSearchPending => 'Søk i ventende forespørsler';

  @override
  String get friendsSearchBlocked => 'Søk i blokkerte brukere';

  @override
  String get friendsEmptySearchTitle => 'Ingen venner samsvarer med søket';

  @override
  String get friendsEmptySearchBody =>
      'Prøv et annet navn eller sjekk stavemåten.';

  @override
  String get friendsEmptyOnlineTitle => 'Ingen venner pålogget';

  @override
  String get friendsEmptyOnlineBody => 'Når de er pålogget, vises de her.';

  @override
  String get friendsEmptyAllTitle => 'Ingen venner ennå';

  @override
  String get friendsEmptyAllBody => 'Der vi skal, trenger vi flere venner.';

  @override
  String get friendsEmptyPendingTitle => 'Ingen ventende forespørsler';

  @override
  String get friendsEmptyPendingBody => 'Ventende venneforespørsler vises her.';

  @override
  String get friendsEmptyBlockedBody => 'Du har ikke blokkert noen.';

  @override
  String get friendsOutgoingStatus => 'Utgående venneforespørsel';

  @override
  String get friendsBlockedStatus => 'Blokkert';

  @override
  String get profileRemoveFriend => 'Fjern venn';

  @override
  String get profileUnblockUser => 'Opphev blokkering av bruker';

  @override
  String get profileAcceptFriendRequest => 'Godta venneforespørsel';

  @override
  String get profileCancelFriendRequest => 'Trekk tilbake venneforespørsel';

  @override
  String get profileSendFriendRequest => 'Legg til venn';

  @override
  String get accountOverflowMenu => 'Kontonalternativer';

  @override
  String get navHome => 'Hjem';

  @override
  String get navNotifications => 'Varsler';

  @override
  String get navYou => 'Du';

  @override
  String get guildFolderSettingsTitle => 'Mappeinnstillinger';

  @override
  String get guildFolderNameLabel => 'Mappenavn';

  @override
  String get guildFolderColorLabel => 'Mappefarge';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Vis ikon når mappen er sammenfoldet';

  @override
  String get guildFolderIconLabel => 'Mappeikon';

  @override
  String get guildFolderDelete => 'Slett mappe';

  @override
  String get guildFolderIconFolder => 'Mappe';

  @override
  String get guildFolderIconStar => 'Stjerne';

  @override
  String get guildFolderIconHeart => 'Hjerte';

  @override
  String get guildFolderIconBookmark => 'Bokmerke';

  @override
  String get guildFolderIconGameController => 'Spillkontroller';

  @override
  String get guildFolderIconShield => 'Skjold';

  @override
  String get guildFolderIconMusicNote => 'Note';

  @override
  String get guildFolderMarkAsRead => 'Merk mappe som lest';

  @override
  String get guildBulkMuteCommunities => 'Demp fellesskap';

  @override
  String get guildBulkUnmuteCommunities => 'Opphev demping av fellesskap';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Varslingsinnstillinger for fellesskap';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Personverninnstillinger for fellesskapet';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Tillat @everyone og @here';

  @override
  String get guildBulkAllowRoleMentions => 'Tillat rolleomtaler';

  @override
  String get guildBulkEnableMobilePush => 'Slå på push-varsler på mobil';

  @override
  String get guildBulkDisableMobilePush => 'Deaktiver push-varsler på mobil';

  @override
  String get guildBulkAllowDirectMessages => 'Tillat direktemeldinger';

  @override
  String get guildBulkBlockDirectMessages => 'Blokker direktemeldinger';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Tillat direktemeldinger fra boter';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blokker direktemeldinger fra boter';

  @override
  String get guildNavbarGroupDm => 'Gruppechat';

  @override
  String get guildNavbarCreateChannel => 'Opprett kanal';

  @override
  String get guildNavbarChannelType => 'Kanaltype';

  @override
  String get guildNavbarTextChannel => 'Tekstkanal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Send meldinger, bilder, GIF-er og emojier';

  @override
  String get guildNavbarVoiceChannel => 'Talekanal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Vær sammen med tale, video og skjermdeling';

  @override
  String get guildNavbarLinkChannel => 'Lenkekanal';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Rask tilgang til et eksternt nettsted eller en ressurs';

  @override
  String get guildNavbarNameLabel => 'Navn';

  @override
  String get guildNavbarNewChannelHint => 'ny-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://eksempel.no';

  @override
  String get guildNavbarChannelTypeSelection => 'Valg av kanaltype';

  @override
  String get guildNavbarPrivateChannel => 'Privat kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Kun utvalgte medlemmer og roller vil kunne se denne kanalen.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Legg til medlemmer eller roller';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Søk etter medlemmer eller roller';

  @override
  String get guildNavbarCreateCategory => 'Opprett kategori';

  @override
  String get guildNavbarNewCategoryHint => 'Ny kategori';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Inviter venner til $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Mottakerne vil bli sendt til #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Søk etter venner';

  @override
  String get guildNavbarNoFriendsYet => 'Ingen venner ennå';

  @override
  String get guildNavbarNoResults => 'Ingen resultater';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Eller send en invitasjonslenke til en venn:';

  @override
  String get guildNavbarInviteLink => 'Invitasjonslenke';

  @override
  String get guildNavbarCopy => 'Kopier';

  @override
  String get guildNavbarCopied => 'Kopiert!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Invitasjonslenken din utløper om 7 dager.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Denne invitasjonslenken utløper aldri.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Invitasjonslenken din utløper om $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Rediger invitasjonslenke';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Innstillinger for invitasjonslenke';

  @override
  String get guildNavbarExpireAfter => 'Utløper etter';

  @override
  String get guildNavbarMaxUses => 'Maksimalt antall bruk';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Gi midlertidig medlemskap';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Medlemmer vil bli fjernet når de logger av, med mindre en rolle er tildelt';

  @override
  String get guildNavbarCreateNewLink => 'Opprett ny lenke';

  @override
  String get guildNavbarSent => 'Sendt';

  @override
  String get guildNavbarInvite => 'Inviter';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Forlat fellesskap';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Er du sikker på at du vil forlate dette fellesskapet? Du vil ikke lenger kunne se noen meldinger.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Forlat fellesskap';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Slette meldingene dine i dette fellesskapet?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Slett permanent alle meldinger du har sendt her, i alle kanaler. Kan ikke angres.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Slett meldingene mine';

  @override
  String get guildNavbarDeletedYourMessages => 'Slettet meldingene dine';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Kunne ikke slette meldingene dine';

  @override
  String get guildNavbarRemoveOverride => 'Fjern egendefinert innstilling';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Dempet til $formattedDate';
  }

  @override
  String get channelMutedHint => 'Dempet';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Kun tilgjengelig for $productName-ansatte';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Invitasjoner er for øyeblikket satt på pause i dette fellesskapet';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Invitasjoner er satt på pause etter et mistenkt raid';

  @override
  String get guildNavbarDurationNever => 'aldri';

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
  String get guildNavbarDuration7Days => '7 dager';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekunder';
  }

  @override
  String get guildNavbarNever => 'Aldri';

  @override
  String get guildNavbarNoLimit => 'Ingen grense';

  @override
  String get guildNavbarOneUse => '1 gang';

  @override
  String guildNavbarUses(int count) {
    return '$count bruk';
  }

  @override
  String get guildMenuMarkAsRead => 'Merk som lest';

  @override
  String get guildMenuInviteMembers => 'Inviter medlemmer';

  @override
  String get guildMenuCommunitySettings => 'Fellesskapsinnstillinger';

  @override
  String get guildMenuEditCommunityProfile => 'Rediger fellesskapsprofil';

  @override
  String get guildMenuUnmuteCommunity => 'Opphev demping av fellesskap';

  @override
  String get guildMenuMuteCommunity => 'Demp fellesskap';

  @override
  String get guildMenuHideMutedChannels => 'Skjul dempede kanaler';

  @override
  String get guildMenuDebugCommunity => 'Feilsøk fellesskap';

  @override
  String get guildMenuCopyCommunityId => 'Kopier fellesskaps-ID';

  @override
  String get guildMenuReportCommunity => 'Rapporter fellesskap';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Til $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Generelt';

  @override
  String get guildMenuSettingsRoles => 'Roller og tillatelser';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Klistremerker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sikkerhet og moderering';

  @override
  String get guildMenuSettingsActivityLog => 'Aktivitetslogg';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooker';

  @override
  String get guildMenuSettingsDiscovery => 'Utforsk';

  @override
  String get guildMenuSettingsMembers => 'Medlemmer';

  @override
  String get guildMenuSettingsInviteLinks => 'Invitasjoner';

  @override
  String get guildMenuSettingsBans => 'Utestengelser';

  @override
  String get guildMenuSettingsChannels => 'Kanaler';

  @override
  String get guildSettingsNoPermission =>
      'Du har ikke tillatelse til å se denne innstillingsfanen.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikon';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Navn';

  @override
  String get guildSettingsOverviewNameHint => 'Mitt fantastiske fellesskap';

  @override
  String get guildSettingsCreateRole => 'Opprett rolle';

  @override
  String get guildSettingsRolesListTitle => 'Roller';

  @override
  String get guildSettingsRolesNewRole => 'Ny rolle';

  @override
  String get guildSettingsRolesDeleteRole => 'Slett rolle';

  @override
  String get guildSettingsRolesBackToRoles => 'Tilbake til roller';

  @override
  String get guildSettingsBackToSettings => 'Tilbake til innstillinger';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Rediger «$name»';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Konfigurer rolleinnstillinger og tillatelser';

  @override
  String get guildSettingsRolesDisplaySection => 'Visning';

  @override
  String get guildSettingsRolesRoleName => 'Rollenavn';

  @override
  String get guildSettingsRolesRoleColor => 'Rollefarge';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Skriv inn en farge (hex, rgb(), hsl() eller navn) eller bruk fargevelgeren.';

  @override
  String get guildSettingsRolesShowSeparately => 'Vis denne rollen separat';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Viser medlemmer med denne rollen i en egen seksjon i medlemslisten.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Tillat omtaler for denne rollen';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Brukere med tillatelsen «$permission» kan alltid nevne roller, uavhengig av denne innstillingen.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rolleikon';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Last opp et bilde eller velg en emoji. Ved navnet til et medlem vises ikonet til medlemmets høyeste rolle med et ikon.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Minst $minimumSize, opptil $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Last opp rolleikon';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Gjeldende rolleikon, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Gjeldende rolleikon, opplastet bilde';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Velg emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Last opp bilde';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Fjern ikon';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animerte ikoner støttes ikke. Bruk et statisk bilde.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Denne filtypen støttes ikke. Støttede typer er $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Bildet kunne ikke lastes inn. Prøv et annet.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Slik vises meldinger';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rolleikon, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Beskjær rolleikon';

  @override
  String get roleIconCropSave => 'Lagre ikon';

  @override
  String get roleIconCropSkip => 'Hopp over beskjæring';

  @override
  String get roleIconCropFailed => 'Kunne ikke beskjære ikonet. Prøv igjen.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Dra for å flytte rolleikonet og bruk rullehjulet eller klyp for å zoome. Anbefalt minimumsstørrelse er $minimumWidth×$minimumHeight piksler.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Bruk denne knappen for å fjerne alle tillatelser raskt.';

  @override
  String get guildSettingsRolesClearPermissions => 'Fjern tillatelser';

  @override
  String get guildSettingsRolesPermissionsSection => 'Tillatelser';

  @override
  String get guildSettingsRolesSearchPermissions => 'Søk i tillatelser';

  @override
  String get guildSettingsRolesDenseLayout => 'Kompakt visning';

  @override
  String get guildSettingsRolesComfyLayout => 'Komfortabelt oppsett';

  @override
  String get guildSettingsRolesSingleColumn => 'Enkel kolonne';

  @override
  String get guildSettingsRolesTwoColumns => 'To kolonner';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Ingen tillatelser funnet';

  @override
  String get guildSettingsRolesHoistOrder => 'Rekkefølge på rollegrupper';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Tilbakestill til standard';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Dra roller for å tilpasse rekkefølgen de vises i på medlemslisten.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Ingen roller vises separat. Aktiver «Vis denne rollen separat» for en rolle for å se den her.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Du trenger tillatelsen «$permission» for å redigere disse tillatelsene';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Du kan ikke redigere en rolle som er på samme nivå som eller høyere enn din høyeste rolle';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Du kan ikke gi en tillatelse du ikke har';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Du kan ikke fjerne denne tillatelsen fordi den da fjernes fra deg selv';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roller er oppdatert';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rolle opprettet';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rollen er slettet';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Rekkefølgen på rollegruppene er tilbakestilt til standard';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rollenavn er påkrevd';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Gi rollen et navn før du lagrer.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Kunne ikke opprette rolle';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Kunne ikke oppdatere roller';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Kunne ikke slette rolle';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '«$name» kunne ikke slettes. Prøv igjen.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Kunne ikke tilbakestille rekkefølgen på rollegruppene';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Prøv igjen om en liten stund.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Er du sikker på at du vil slette $name-rollen? Alle medlemmer med denne rollen vil ikke lenger ha den.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Hele fellesskapet';

  @override
  String get permissionCategoryMessagesMedia => 'Meldinger og medier';

  @override
  String get permissionCategoryModeration => 'Moderering';

  @override
  String get permissionCategoryChannelAccess => 'Kanaltilgang';

  @override
  String get permissionCategoryChannelManagement => 'Kanaladministrasjon';

  @override
  String get permissionCategoryAudioVideo => 'Lyd og video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Gir alle tillatelser og omgår kanalbegrensninger. Svært sensitivt.';

  @override
  String get permissionViewActivityLog => 'Se aktivitetslogg';

  @override
  String get permissionViewActivityLogDescription =>
      'Les fellesskapets aktivitetslogg over endringer og modereringshandlinger.';

  @override
  String get permissionManageCommunity => 'Administrer fellesskap';

  @override
  String get permissionManageCommunityDescription =>
      'Rediger globale innstillinger som navn, beskrivelse og ikon.';

  @override
  String get permissionManageRoles => 'Administrer roller';

  @override
  String get permissionManageRolesDescription =>
      'Opprett, rediger eller slett roller under din høyeste rolle. Tillater også redigering av egendefinerte kanaltillatelser.';

  @override
  String get permissionManageChannels => 'Administrer kanaler';

  @override
  String get permissionManageChannel => 'Administrer kanal';

  @override
  String get permissionManageChannelDescription =>
      'Gi nytt navn til og rediger innstillingene for denne kanalen.';

  @override
  String get permissionManagePermissions => 'Administrer tillatelser';

  @override
  String get permissionManagePermissionsDescription =>
      'Rediger egendefinerte tilgangstillatelser for roller og medlemmer i denne kanalen.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Opprett, rediger eller slett webhooker for denne kanalen.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Se medlemslisten for denne kanalen.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Administrer invitasjonslenker for denne kanalen.';

  @override
  String get permissionOverwriteDeny => 'Nekt';

  @override
  String get permissionOverwriteInherit => 'Nøytral (arv tillatelser)';

  @override
  String get permissionOverwriteAllow => 'Tillat';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Bruk disse knappene for å angi alle tillatelser raskt.';

  @override
  String get permissionManageChannelsDescription =>
      'Opprett, rediger eller slett kanaler og kategorier.';

  @override
  String get permissionKickMembers => 'Fjern medlemmer fra fellesskapet';

  @override
  String get permissionBanMembers => 'Utesteng medlemmer';

  @override
  String get permissionCreateInviteLinks => 'Opprett invitasjonslenker';

  @override
  String get permissionChangeOwnNickname => 'Endre eget kallenavn';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Oppdater ditt eget kallenavn.';

  @override
  String get permissionManageNicknames => 'Administrer kallenavn';

  @override
  String get permissionManageNicknamesDescription =>
      'Endre andre medlemmers kallenavn.';

  @override
  String get permissionCreateEmojiStickers =>
      'Opprett emojier og klistremerker';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Last opp nye emojier og klistremerker, og administrer dine egne kreasjoner.';

  @override
  String get permissionManageEmojiStickers =>
      'Administrer emojier og klistremerker';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Rediger eller slett emojier og klistremerker som er laget av andre medlemmer.';

  @override
  String get permissionManageWebhooks => 'Administrer webhooker';

  @override
  String get permissionManageWebhooksDescription =>
      'Opprett, rediger eller slett webhooker.';

  @override
  String get permissionSendMessages => 'Send meldinger';

  @override
  String get permissionSendTtsMessages => 'Send tekst-til-tale-meldinger';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Send tekst-til-tale-meldinger.';

  @override
  String get permissionManageMessages => 'Administrer meldinger';

  @override
  String get permissionManageMessagesDescription =>
      'Slett andre medlemmers meldinger. Festing kontrolleres separat.';

  @override
  String get permissionPinMessages => 'Fest meldinger';

  @override
  String get permissionEmbedLinks => 'Bygg inn lenker';

  @override
  String get permissionAttachFiles => 'Legg ved filer';

  @override
  String get permissionMentionEveryone => 'Bruk @everyone/@here og @rolle';

  @override
  String get permissionMentionEveryoneDescription =>
      'Omtal alle eller en hvilken som helst rolle (selv om rollen ikke tillater omtaler fra alle).';

  @override
  String get permissionUseExternalEmoji => 'Bruk eksterne emojier';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Bruk emojier fra andre fellesskap.';

  @override
  String get permissionUseExternalStickers => 'Bruk eksterne klistremerker';

  @override
  String get permissionAddReactions => 'Legg til reaksjoner';

  @override
  String get permissionAddReactionsDescription =>
      'Legg til nye reaksjoner på meldinger.';

  @override
  String get permissionBypassSlowmode => 'Omgå sakte modus';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignorer grenser for hvor raskt meldinger kan sendes i hver kanal.';

  @override
  String get permissionTimeOutMembers => 'Gi medlemmer timeout';

  @override
  String get permissionTimeOutMembersDescription =>
      'Hindre medlemmer i å sende meldinger, reagere og bli med i talekanaler i en viss periode.';

  @override
  String get permissionViewChannel => 'Se kanal';

  @override
  String get permissionViewChannelMembers => 'Se kanalmedlemmer';

  @override
  String get permissionViewChannelMembersDescription =>
      'Se medlemslisten for kanaler i dette fellesskapet.';

  @override
  String get permissionConnect => 'Koble til';

  @override
  String get permissionSpeak => 'Snakk';

  @override
  String get permissionStreamVideo => 'Strøm video';

  @override
  String get permissionUseVoiceActivity => 'Bruk stemmeaktivering';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Uten denne tillatelsen må «Trykk for å snakke» brukes.';

  @override
  String get permissionPrioritySpeaker => 'Prioritert taler';

  @override
  String get permissionMuteMembers => 'Demp medlemmer';

  @override
  String get permissionDeafenMembers => 'Slå av lyden for medlemmer';

  @override
  String get permissionMoveMembers => 'Flytt medlemmer';

  @override
  String get permissionMoveMembersDescription =>
      'Dra medlemmer mellom kanaler de har tilgang til.';

  @override
  String get permissionSetVoiceRegion => 'Angi taleregion';

  @override
  String get permissionManageThreads => 'Administrer tråder';

  @override
  String get permissionManageThreadsDescription =>
      'Gi nytt navn til, arkiver, lås og slett tråder, still inn sakte modus for dem og se private tråder.';

  @override
  String get permissionCreatePublicThreads => 'Opprett offentlige tråder';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Start tråder som er synlige for alle som kan se kanalen.';

  @override
  String get permissionCreatePrivateThreads => 'Opprett private tråder';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Start tråder som bare er for inviterte.';

  @override
  String get permissionSendMessagesInThreads => 'Send meldinger i tråder';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Send meldinger i tråder og foruminnlegg.';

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
  String get threadErrorArchived => 'Denne tråden er arkivert.';

  @override
  String get threadErrorLocked =>
      'Denne tråden er låst. Bare moderatorer kan skrive i den eller åpne den igjen.';

  @override
  String get threadErrorAlreadyCreated =>
      'Det finnes allerede en tråd for denne meldingen.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Dette fellesskapet har nådd grensen for aktive tråder.';

  @override
  String get threadErrorMaxMembers => 'Denne tråden har nådd medlemsgrensen.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Bare ett innlegg kan festes i dette forumet.';

  @override
  String get threadErrorMaxForumTags => 'Et forum kan ha maks 20 tagger.';

  @override
  String get threadErrorTagNamesUnique => 'Taggnavn må være unike.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Legg til en tagg som alle kan bruke, før du krever tagger.';

  @override
  String get threadErrorTagRequired =>
      'Velg minst én tagg for dette innlegget.';

  @override
  String get threadErrorUnknownTag =>
      'En av de valgte taggene finnes ikke lenger.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Disse varslingsinnstillingene er ikke gyldige for en tråd.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Innleggene indekseres fortsatt. Prøv igjen om litt.';

  @override
  String get threadErrorInvalidChannelType =>
      'Denne handlingen er ikke tilgjengelig i denne kanalen.';

  @override
  String get threadCreate => 'Opprett tråd';

  @override
  String get threadName => 'Trådenavn';

  @override
  String get threadNameRequired => 'Gi tråden et navn.';

  @override
  String get threadNewThreadPlaceholder => 'Ny tråd';

  @override
  String get threadPrivate => 'Privat tråd';

  @override
  String get threadPrivateDescription =>
      'Kun personer du inviterer og moderatorer kan se denne tråden.';

  @override
  String get threadStarterMessage => 'Melding';

  @override
  String get threadStarterMessagePlaceholder =>
      'Skriv en melding for å starte samtalen!';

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
  String get threadBrowserTitle => 'Tråder';

  @override
  String get threadBrowserActive => 'Aktive';

  @override
  String get threadBrowserArchived => 'Lukket';

  @override
  String get threadBrowserJoined => 'Deltar i';

  @override
  String get threadBrowserOtherActive => 'Andre aktive tråder';

  @override
  String get threadBrowserPublic => 'Offentlige tråder';

  @override
  String get threadBrowserPrivate => 'Private tråder';

  @override
  String get threadBrowserEmpty =>
      'Det finnes ingen tråder. Hold samtalen samlet i en tråd, en midlertidig tekstkanal.';

  @override
  String get threadBrowserArchivedEmpty => 'Det finnes ingen lukkede tråder.';

  @override
  String get threadBrowserLoadMore => 'Last inn mer';

  @override
  String get threadBrowserSearch => 'Søk i tråder';

  @override
  String get threadBrowserSearchEmpty => 'Ingen tråder samsvarer';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Prøv et annet navn eller se i den andre fanen.';

  @override
  String get threadBrowserSearchFailed =>
      'Kunne ikke søke i tråder. Prøv igjen senere.';

  @override
  String get threadBrowserSearchIndexing =>
      'Søket gjøres klart for dette fellesskapet. Prøver igjen snart …';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldinger',
      one: '1 melding',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Noen av de nevnte rollene ble ikke lagt til i denne tråden.';

  @override
  String get threadMembers => 'Trådmedlemmer';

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
  String get threadMembersEmpty => 'Ingen har blitt med i denne tråden ennå.';

  @override
  String threadRemoveMember(String name) {
    return 'Fjern $name fra tråden';
  }

  @override
  String get threadJoin => 'Bli med i tråden';

  @override
  String get threadLeave => 'Forlat tråd';

  @override
  String get threadJoinNotice =>
      'Bli med i denne tråden for å følge den i kanallisten din og motta varsler.';

  @override
  String get threadArchivedNotice =>
      'Denne tråden er lukket. Hvis du sender en melding, åpnes den igjen.';

  @override
  String get threadLockedNotice =>
      'Denne tråden er låst. Kun moderatorer kan sende meldinger.';

  @override
  String get threadArchive => 'Lukk tråd';

  @override
  String get threadUnarchive => 'Åpne tråden igjen';

  @override
  String get threadLock => 'Lås tråd';

  @override
  String get threadUnlock => 'Lås opp tråd';

  @override
  String get threadDelete => 'Slett tråd';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Er du sikker på at du vil slette $threadName? Dette kan ikke angres.';
  }

  @override
  String get threadDeleted => 'Tråd slettet';

  @override
  String get threadMarkAsRead => 'Merk som lest';

  @override
  String get threadMute => 'Demp tråd';

  @override
  String get threadUnmute => 'Opphev demping av tråd';

  @override
  String get threadMuted => 'Tråden er dempet';

  @override
  String get threadUnmuted => 'Tråden er ikke lenger dempet';

  @override
  String get threadNotificationSettings => 'Varslingsinnstillinger';

  @override
  String get threadNotificationParentDefault => 'Bruk kanalens standard';

  @override
  String get threadCopyLink => 'Kopier lenke';

  @override
  String get threadCopyId => 'Kopier tråd-ID';

  @override
  String get threadMoreOptions => 'Flere alternativer';

  @override
  String get threadSettings => 'Trådinnstillinger';

  @override
  String get threadSettingsSaved => 'Trådinnstillingene er lagret';

  @override
  String get threadAutoArchive => 'Skjul etter inaktivitet';

  @override
  String get threadAutoArchiveDescription =>
      'Tråden vises ikke lenger i kanallisten etter så lang tid uten aktivitet.';

  @override
  String get threadDefaultAutoArchive => 'Skjul som standard etter inaktivitet';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nye tråder vises ikke lenger i kanallisten etter så lang tid uten aktivitet.';

  @override
  String get threadDefaultSlowmode => 'Standard sakte modus for tråder';

  @override
  String get threadAutoArchiveOneHour => '1 time';

  @override
  String get threadAutoArchiveOneDay => '24 timer';

  @override
  String get threadAutoArchiveThreeDays => '3 dager';

  @override
  String get threadAutoArchiveOneWeek => '1 uke';

  @override
  String get threadInvitable => 'Tillat alle å invitere';

  @override
  String get threadInvitableDescription =>
      'Medlemmer av denne private tråden kan legge til andre.';

  @override
  String threadStartedBy(String name) {
    return 'Startet av $name';
  }

  @override
  String get threadStarterDeleted => 'Opprinnelig melding ble slettet.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username startet en tråd: $threadLink. Se $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'alle tråder';

  @override
  String get systemThreadCreatedThreadFallback => 'en tråd';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username startet en tråd.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Ingen egendefinerte emojier ennå.';

  @override
  String get guildSettingsStickersEmpty =>
      'Ingen egendefinerte klistremerker ennå.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Medlemsverifisering';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Velg hva medlemmer må ha før de kan legge ut innlegg eller sende direktemeldinger til fellesskapsmedlemmer.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Medlemmer med roller kan omgå disse kontrollene. For offentlige fellesskap anbefaler vi å aktivere verifisering.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Fellesskap som er oppført i Utforsk, må kreve minst bekreftet e-postadresse. Du kan ikke velge «Ingen» mens fellesskapet ditt er oppført i Utforsk.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Voksent innhold og innholdsadvarsler';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfigurer merking av modent innhold og valgfrie innholdsadvarsler for medlemmer.';

  @override
  String get guildSettingsModerationMatureToggle => 'Voksent innhold';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Merk dette fellesskapet som inneholdende modent innhold.';

  @override
  String get guildSettingsVerificationNone => 'Ingen';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Ingen verifisering er nødvendig.';

  @override
  String get guildSettingsVerificationLow => 'Lav';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Krever en bekreftet e-postadresse.';

  @override
  String get guildSettingsVerificationMedium => 'Middels';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Krever en bekreftet e-postadresse, og en konto som er minst 5 minutter gammel.';

  @override
  String get guildSettingsVerificationHigh => 'Høy';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Krever alt under «Middels», i tillegg til minst 10 minutters medlemskap i fellesskapet.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Spor moderatorhandlinger i fellesskapet.';

  @override
  String get guildSettingsAuditLogEmpty => 'Ingen logger ennå';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Modereringshandlinger og endringer i fellesskapet vises her.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Alle brukere';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Alle handlinger';

  @override
  String get guildSettingsAuditLogNoReason => 'Ingen grunn ble oppgitt.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Ukjent bruker';

  @override
  String get guildSettingsAuditLogReason => 'Årsak';

  @override
  String get guildSettingsAuditLogSomeone => 'noen';

  @override
  String get guildSettingsAuditLogSomething => 'noe';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'ukjent enhet';

  @override
  String get guildSettingsAuditLogNothing => 'ingenting';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Ukjent mål';

  @override
  String get auditLogActionGuildUpdate => 'Fellesskap oppdatert';

  @override
  String get auditLogActionChannelCreate => 'Kanal opprettet';

  @override
  String get auditLogActionChannelUpdate => 'Kanalen er oppdatert';

  @override
  String get auditLogActionChannelDelete => 'Kanalen er slettet';

  @override
  String get auditLogActionThreadCreate => 'Tråd opprettet';

  @override
  String get auditLogActionThreadUpdate => 'Tråd oppdatert';

  @override
  String get auditLogActionThreadDelete => 'Tråd slettet';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanaloverstyring lagt til';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanaloverstyring oppdatert';

  @override
  String get auditLogActionChannelOverwriteDelete => 'Kanaloverstyring fjernet';

  @override
  String get auditLogActionMemberKick => 'Medlem fjernet fra fellesskapet';

  @override
  String get auditLogActionMemberPrune => 'Medlemmer fjernet';

  @override
  String get auditLogActionMemberBanAdd => 'Medlem utestengt';

  @override
  String get auditLogActionMemberBanRemove => 'Utestengelse av medlem opphevet';

  @override
  String get auditLogActionMemberUpdate => 'Medlem oppdatert';

  @override
  String get auditLogActionMemberRoleUpdate => 'Medlemsroller oppdatert';

  @override
  String get auditLogActionMemberMove => 'Medlem flyttet';

  @override
  String get auditLogActionMemberDisconnect => 'Medlem koblet fra';

  @override
  String get auditLogActionBotAdd => 'Bot lagt til';

  @override
  String get auditLogActionRoleCreate => 'Rolle opprettet';

  @override
  String get auditLogActionRoleUpdate => 'Rolle oppdatert';

  @override
  String get auditLogActionRoleDelete => 'Rolle slettet';

  @override
  String get auditLogActionInviteCreate => 'Invitasjon opprettet';

  @override
  String get auditLogActionInviteUpdate => 'Invitasjon oppdatert';

  @override
  String get auditLogActionInviteDelete => 'Invitasjon slettet';

  @override
  String get auditLogActionWebhookCreate => 'Webhook opprettet';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook oppdatert';

  @override
  String get auditLogActionWebhookDelete => 'Webhook slettet';

  @override
  String get auditLogActionEmojiCreate => 'Emoji opprettet';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji oppdatert';

  @override
  String get auditLogActionEmojiDelete => 'Emoji slettet';

  @override
  String get auditLogActionStickerCreate => 'Klistremerke opprettet';

  @override
  String get auditLogActionStickerUpdate => 'Klistremerke oppdatert';

  @override
  String get auditLogActionStickerDelete => 'Klistremerke slettet';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Melding slettet';

  @override
  String get auditLogActionMessageBulkDelete => 'Meldinger slettet';

  @override
  String get auditLogActionMessagePin => 'Melding festet';

  @override
  String get auditLogActionMessageUnpin => 'Melding løsnet';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor oppdaterte fellesskapsinnstillingene.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor opprettet kanalen $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor oppdaterte kanalen $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor slettet kanalen $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor startet tråden $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor oppdaterte tråden $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor slettet tråden $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor la til kanaltillatelser for $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor la til kanaltillatelser for $target i $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor oppdaterte kanaltillatelser for $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor oppdaterte kanaltillatelser for $target i $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor fjernet kanaltillatelser for $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor fjernet kanaltillatelser for $target i $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor sparket $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor utestengte $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor opphevet utestengelsen av $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor oppdaterte $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor oppdaterte roller for $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor fjernet inaktive medlemmer.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor fjernet medlemmer inaktive i $days dager.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor flyttet $target til en annen talekanal.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor flyttet $target til $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor koblet $target fra tale.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor la til boten $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor opprettet rollen $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor oppdaterte rollen $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor slettet rollen $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor opprettet invitasjonen $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor opprettet invitasjonen $target for $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor oppdaterte invitasjonen $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor oppdaterte invitasjonen $target for $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor slettet invitasjonen $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor slettet invitasjonen $target for $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor opprettet webhooken $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor oppdaterte webhooken $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor slettet webhooken $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor la til emojien $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor oppdaterte emojien $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor slettet emojien $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor la til klistremerket $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor oppdaterte klistremerket $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor slettet klistremerket $target.';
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
    return '$actor slettet en melding.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor slettet en melding i $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor slettet flere meldinger.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor slettet $count meldinger.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor slettet flere meldinger i $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor slettet $count meldinger i $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor festet en melding.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor festet en melding i $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor løsnet en melding.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor løsnet en melding i $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor utførte en revisjonshandling på $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Oppdaterte $field fra $oldValue til $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Satte $field til $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Fjernet $field (var $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Oppdaterte $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Endret navnet på fellesskapet til $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Oppdaterte fellesskapsikonet.';

  @override
  String get auditLogChangePausedInvites => 'Satte invitasjoner på pause.';

  @override
  String get auditLogChangeResumedInvites => 'Gjenopptok invitasjoner.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Slo på det løsrevne banneret.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Slo av det løsrevne banneret.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Tillot fleksible navn på tekstkanaler.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Sluttet å tillate fleksible navn på tekstkanaler.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Skjulte kronen til eieren av fellesskapet.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Sluttet å skjule kronen til eieren av fellesskapet.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Tillot andre å klone emojiene til dette fellesskapet.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Sluttet å tillate andre å klone emojiene til dette fellesskapet.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Tillot andre å klone klistremerkene til dette fellesskapet.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Sluttet å tillate andre å klone klistremerkene til dette fellesskapet.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Endret navnet på kanalen til $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Fjernet emnet.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Oppdaterte emnet til $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Aktiverte modent innhold.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Deaktiverte modent innhold.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Satte kallenavn til $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Fjernet kallenavn $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Dempet medlemmet.';

  @override
  String get auditLogChangeUnmutedMember => 'Opphevet demping av medlemmet.';

  @override
  String get auditLogChangeDeafenedMember => 'Deafened medlemmet.';

  @override
  String get auditLogChangeUndeafenedMember => 'Undeafened medlemmet.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'La til $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Fjernet $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Satte rolleikonet til $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Endret rolleikonet fra $oldEmoji til $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Fjernet rolleikonet';

  @override
  String get auditLogChangeRoleIconSet => 'Satte et egendefinert rolleikon';

  @override
  String get auditLogChangeRoleIconChanged => 'Endret egendefinert rolleikon';

  @override
  String get auditLogChangeRoleIconRemoved => 'Fjernet egendefinert rolleikon';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Melding: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Inviterte av $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slettet $count meldinger.',
      one: 'Slettet $count melding.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fjernet $count medlemmer.',
      one: 'Fjernet $count medlem.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Denne invitasjonen utløper aldri.';

  @override
  String get auditLogOptionTemporaryMembership => 'Gir midlertidig medlemskap.';

  @override
  String get auditLogOptionPermanentMembership => 'Gir permanent medlemskap.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Se og administrer alle webhooker som er konfigurert i fellesskapet ditt.';

  @override
  String get guildSettingsWebhooksEmpty => 'Ingen webhooker';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Dette fellesskapet har ingen webhooks ennå. Gå til $channelSettingsPath for å opprette en.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Du trenger tillatelsen «$permission» for å se og redigere webhooker for dette fellesskapet.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Kunne ikke laste inn webhooker';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Det oppsto en feil under lasting av webhookene. Prøv igjen.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooker oppdatert';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Kunne ikke oppdatere webhooker';

  @override
  String get guildSettingsUnknownChannel => 'Ukjent kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL-en er kopiert til utklippstavlen';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Vis fellesskapet ditt i Utforsk, slik at andre kan finne og bli med.';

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
    return 'Fellesskapet ditt må ha minst $_temp0 før det kan oppføres i Utforsk.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Ventende';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Godkjent';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Avvist';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Fjernet';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Årsak: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Fellesskapet ditt er oppført i Utforsk. Du kan oppdatere oppføringsdetaljene nedenfor eller trekke tilbake oppføringen for å fjerne den.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Søknaden din venter på gjennomgang. Du kan fortsatt oppdatere oppføringsdetaljene eller trekke tilbake søknaden.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Velg kategorien som best beskriver fellesskapet ditt. Du kan endre dette når som helst.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Hovedspråk';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Språket de fleste i fellesskapet ditt snakker. Det brukes til å filtrere resultater i Utforsk.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Beskrivelse';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Beskriv hva fellesskapet ditt handler om';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'En beskrivelse er påkrevd.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Beskrivelsen må være minst $minLength tegn.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Beskrivelsen kan ikke være lenger enn $maxLength tegn.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Egendefinerte tagger';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Opptil $maxTags tagger hjelper folk med å finne fellesskapet ditt. De vises når folk søker i Utforsk.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Legg til en tagg og trykk på Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Legg til';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Fjern taggen $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Kunne ikke legge til tagg';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tagger må være mellom 2 og $maxLength tegn og alfanumeriske.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Du kan bare legge til opptil $maxTags tagger.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Bruk';

  @override
  String get guildSettingsDiscoverySave => 'Lagre';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Trekk tilbake';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Søknad til Utforsk sendt';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Oppføring i Utforsk oppdatert';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Søknad til Utforsk trukket tilbake';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Kunne ikke trekke tilbake søknaden';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Prøv igjen om en liten stund.';

  @override
  String get guildSettingsMembersSearchHint => 'Søk etter brukernavn eller ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count medlemmer';
  }

  @override
  String get guildMembersRecentTitle => 'Nye medlemmer';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Viser $displayedCount av $totalCount medlemmer totalt';
  }

  @override
  String get guildMembersSort => 'Sorter';

  @override
  String get guildSettingsMembersSortNewest => 'Nyeste først';

  @override
  String get guildMembersSortOldest => 'Eldste først';

  @override
  String get guildMembersColumnName => 'Navn';

  @override
  String get guildMembersColumnMemberSince => 'Medlem siden';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Ble med i $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Hvordan medlemmet ble med';

  @override
  String get guildMembersColumnRoles => 'Roller';

  @override
  String get guildMembersFilterMemberSince =>
      'Filtrer etter når medlemmer ble med';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtrer etter dato for kontoopprettelse';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filtrer etter hvordan medlemmer ble med';

  @override
  String get guildMembersFilterRoles => 'Filtrer etter roller';

  @override
  String get guildMembersFilterAll => 'Alle';

  @override
  String get guildMembersFilterPast1Hour => 'Siste time';

  @override
  String get guildMembersFilterPast24Hours => 'Siste 24 timer';

  @override
  String get guildMembersFilterPast7Days => 'Siste 7 dager';

  @override
  String get guildMembersFilterPast2Weeks => 'Siste 2 uker';

  @override
  String get guildMembersFilterPast3Weeks => 'Siste 3 uker';

  @override
  String get guildMembersFilterPast4Weeks => 'Siste 4 uker';

  @override
  String get guildMembersFilterPast3Months => 'Siste 3 måneder';

  @override
  String get guildMembersFilterCustomRange => 'Egendefinert datointervall …';

  @override
  String get guildMembersDateRangeTitle => 'Egendefinert datointervall';

  @override
  String get guildMembersDateAfter => 'Etter dato';

  @override
  String get guildMembersDateBefore => 'Før dato';

  @override
  String get guildMembersClearAll => 'Fjern alle';

  @override
  String get guildMembersRowsPerPage => 'Rader per side';

  @override
  String get guildMembersEmptySearch => 'Ingen samsvarer med søket.';

  @override
  String get guildMembersLoadError =>
      'Noe gikk galt under innlastingen av medlemmer. Prøv igjen senere.';

  @override
  String get guildMembersIndexing => 'Indekserer medlemmer…';

  @override
  String get guildMembersJoinSourceCreator => 'Fellesskapets skaper';

  @override
  String get guildMembersJoinSourceInvite => 'Inviter';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Inviter ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Inviterte av $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Egendefinert URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Botinvitasjon';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Plattformadministrator';

  @override
  String get guildMembersJoinSourceDiscovery => 'Utforsk';

  @override
  String get guildMembersJoinMethodUnknown => 'Ukjent';

  @override
  String get guildMembersCommunityOwner => 'Fellesskapets eier';

  @override
  String get guildMembersViewAllRoles => 'Se alle roller';

  @override
  String get guildMembersJoinedJustNow => 'Akkurat nå';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter siden',
      one: '1 minutt siden',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger siden',
      one: '1 time siden',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Medlemmer';

  @override
  String get guildSettingsInvitesTitle => 'Invitasjoner';

  @override
  String get guildSettingsInvitesDescription =>
      'Se alle invitasjoner for dette fellesskapet. Gå til en kanal og bruk invitasjonsknappen for å opprette en ny invitasjon.';

  @override
  String get guildSettingsInvitesEmpty => 'Ingen invitasjonslenker';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Dette fellesskapet har ingen invitasjonslenker ennå. Gå til en kanal og opprett en invitasjon for å invitere folk.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Kunne ikke laste inn invitasjoner';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Det oppsto en feil under lasting av invitasjonene. Prøv igjen.';

  @override
  String get guildSettingsInvitesTryAgain => 'Prøv igjen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Vis opprettelsesdato i stedet for utløpsdato';

  @override
  String get guildSettingsInvitesPauseInvites => 'Sett invitasjoner på pause';

  @override
  String get guildSettingsInvitesEnableInvites => 'Aktiver invitasjoner';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Sett invitasjoner for dette fellesskapet på pause';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Aktiver invitasjoner for dette fellesskapet';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Vil du sette invitasjoner på pause? Nye brukere kan ikke bli med via invitasjonslenker før du aktiverer dem igjen. Eksisterende medlemmer blir ikke påvirket.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Aktivere invitasjoner? Brukere kan bli med i dette fellesskapet via invitasjonslenker igjen.';

  @override
  String get guildSettingsInvitesPause => 'Sett på pause';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Invitasjoner er satt på pause for dette fellesskapet.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Invitasjoner er satt på pause fordi $productName oppdaget et potensielt raid. Nye brukere kan ikke bli med akkurat nå.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Invitert av:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kode:';

  @override
  String get guildSettingsInvitesLabelUses => 'Antall bruk:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Opprettet:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Utløper:';

  @override
  String get guildSettingsInvitesUnknown => 'Ukjent';

  @override
  String get guildSettingsInvitesNoCategory => 'Ingen kategori';

  @override
  String get guildSettingsInvitesExpired => 'Utløpt';

  @override
  String get guildSettingsInvitesNever => 'Aldri';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopier invitasjonslenke';

  @override
  String get guildSettingsInvitesRevoke => 'Trekk tilbake invitasjon';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Kunne ikke tilbakekalle invitasjon';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Lenken kan fortsatt fungere. Prøv igjen om et øyeblikk.';

  @override
  String get guildSettingsBansDescription =>
      'Vis og administrer utestengte brukere.';

  @override
  String get guildSettingsBansSearchHint => 'Søk i utestengelser';

  @override
  String get guildSettingsBansEmpty => 'Ingen utestengte brukere.';

  @override
  String get guildSettingsBanExpiresLabel => 'Utløper';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Ingen utestengelser samsvarer med søket ditt.';

  @override
  String get guildSettingsBanDetailsTitle => 'Detaljer om utestengelse';

  @override
  String get guildSettingsBanViewDetails => 'Vis detaljer';

  @override
  String get guildSettingsBannedOn => 'Utestengt den';

  @override
  String get guildSettingsBannedBy => 'Utestengt av';

  @override
  String get guildSettingsRevokeBanTitle => 'Opphev utestengelse';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Er du sikker på at du vil fjerne utestengelsen for $displayName? De vil kunne bli med i fellesskapet igjen.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Fjernet utestengelse for $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Fellesskapsinnstillinger';

  @override
  String get guildSettingsDeleteCommunity => 'Slett fellesskap';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Er du sikker på at du vil slette dette fellesskapet? Denne handlingen kan ikke angres. Alle kanaler, meldinger og innstillinger blir slettet permanent.';

  @override
  String get guildSettingsCommunityDeleted => 'Fellesskap slettet';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Kunne ikke slette dette fellesskapet';

  @override
  String get guildSettingsCategoryExpressions => 'Uttrykk';

  @override
  String get guildSettingsCategoryCommunity => 'Fellesskap';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrasjoner';

  @override
  String get guildSettingsCategoryPeople => 'Personer';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Merkevarebygging';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Oppdater ikonet, navnet, banneret og invitasjonsbakgrunnen din';

  @override
  String get guildSettingsOverviewBannerUpload => 'Last opp banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Innstillinger for inaktivitet';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Konfigurer AFK-kanal og tidsavbrudd';

  @override
  String get guildSettingsOverviewSystemTitle => 'System og velkomst';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Velg destinasjon for system- og velkomstmeldinger';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Standardvarsler';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Fellesskap med over 250 personer må bruke innstillingen «Kun omtaler». Den opprinnelige innstillingen din blir bevart og gjenopprettes hvis fellesskapet får færre enn 250 medlemmer.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Tillat fleksible tekstkanalnavn';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Skjul fellesskapets eierkrone';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Løsrevet banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Viser banneret i sin egen seksjon under fellesskapets topptekst.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Last opp ikon';

  @override
  String get guildSettingsOverviewRemoveImage => 'Fjern';

  @override
  String get guildSettingsOverviewSplashTitle => 'Invitasjonsbakgrunn';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Bakgrunn for innebygde invitasjoner';

  @override
  String get guildSettingsOverviewUploadBackground => 'Last opp bakgrunn';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Ingen fellesskapsbanner';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Ingen invitasjonsbakgrunn';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Forhåndsvisning';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Se hvordan invitasjonen din ser ut for besøkende.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'Tekstkanalnavn';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'Fellesskapets eierkrone';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Konfigurer om kroneikonet vises ved siden av fellesskapets eier';

  @override
  String get guildSettingsSplashCardAlignment => 'Kortplassering';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Midtstill';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Venstre';

  @override
  String get guildSettingsSplashAlignmentRight => 'Høyre';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Gjelder bare på brede skjermer.';

  @override
  String get permissionReadMessageHistory => 'Les meldingshistorikk';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Endre hva brukere uten \"$permission\" kan se';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Bruk en dedikert modal for å angi en dato for meldingshistorikkgrense for medlemmer som ikke har $permission-tillatelsen.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Åpne innstillinger for grensen for meldingshistorikk';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Grense for meldingshistorikk';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Aktiver grense for meldingshistorikk';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Grensedato';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Medlemmer uten Les meldingshistorikk kan se meldinger sendt etter denne datoen.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Grensen for meldingshistorikk er oppdatert';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Tillat store bokstaver og mellomrom i tekstkanalnavn. Når dette er av, kan navn bare inneholde små bokstaver, bindestreker og understreker.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Skjuler kroneikonet ved siden av fellesskapets eier på alle flater.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animerte ikoner krever fellesskapsfunksjonen Animerte ikoner.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animerte bannere krever fellesskapsfunksjonen Animerte bannere.';

  @override
  String get guildSettingsAfkChannel => 'Kanal for AFK/inaktive brukere';

  @override
  String get guildSettingsAfkChannelHint =>
      'Flytt medlemmer til denne kanalen når de er AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Ingen AFK-kanal';

  @override
  String get guildSettingsAfkTimeout => 'AFK-tidsavbrudd';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minutt';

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
  String get guildSettingsSystemChannel => 'Målkanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Velkomst- og systemmeldinger vil vises her.';

  @override
  String get guildSettingsNoSystemChannel => 'Ingen systemkanal';

  @override
  String get guildSettingsHideJoinMessages =>
      'Skjul meldinger om nye medlemmer';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Skjuler meldinger om at noen har blitt med i den valgte kanalen.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Standard varslingsinnstillinger';

  @override
  String get guildSettingsNotificationsAll => 'Alle meldinger';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Varsle om alle meldinger';

  @override
  String get guildSettingsNotificationsMentions => 'Kun omtaler';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Varsle kun om nevnelser';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks 10 MB. Minimum: 960×540 piksler (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks 10 MB. Minimum: 960×540 piksler (16:9). Vises i invitasjons-embeds i chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Innholdsfiltrering';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Skann meldinger automatisk for eksplisitt innhold i kanaler som ikke er merket for vokseninnhold.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Fellesskap som er oppført i Utforsk, må skanne meldinger fra alle medlemmer. Du kan ikke endre denne innstillingen mens fellesskapet ditt er oppført i Utforsk.';

  @override
  String get guildSettingsContentFilterOff => 'Av';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'La fellesskapet moderere seg selv';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Filtrer medlemmer uten roller';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Anbefalt for de fleste fellesskap';

  @override
  String get guildSettingsContentFilterAll => 'Filtrer alle';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maksimal beskyttelse for familievennlige områder';

  @override
  String get guildSettingsContentWarningToggle => 'Vis en innholdsadvarsel';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Slår på en samtykkeprompt før du går inn i en kanal.';

  @override
  String get guildSettingsContentWarningText => 'Egendefinert advarselstekst';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Dette inneholder sensitivt innhold.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-krav';

  @override
  String get guildSettingsModeration2faDescription =>
      'Krev totrinnsbekreftelse for moderatorer før de kan utestenge, sparke, sette i timeout eller fjerne meldinger.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Krev 2FA for modereringshandlinger';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Aktiver 2FA på kontoen din for å endre denne innstillingen';

  @override
  String get guildSettingsEmojiSearchHint => 'Søk etter emojier';

  @override
  String get guildSettingsEmojiUploadTitle => 'Last opp emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emojiplasser';

  @override
  String get guildSettingsEmojiDropZone => 'Dra og slipp emojifiler her';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Kunne ikke laste inn emojier. Prøv igjen senere.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Ingen emojier samsvarer med søket ditt.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Du har nådd maksimalt antall emojier. Slett noen eksisterende emojier for å få plass.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Navn på emojier må ha minst 2 tegn og kan bruke bokstaver, tall og understreker. Emojier må være mindre enn $maxSize. Statiske bilder skaleres til 128x128 piksler og komprimeres automatisk. Animerte emojier og SVG-er må være innenfor størrelsesgrensen før opplasting.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Noen emojier kunne ikke legges til';

  @override
  String get guildSettingsEmojiRenameTitle => 'Gi nytt navn til emojien';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 tegn, bokstaver, tall, understreker.';

  @override
  String get guildSettingsEmojiColumnName => 'Navn';

  @override
  String get guildSettingsEmojiColumnUploader => 'Lastet opp av';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Slett emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Slett :$name:? Kan ikke angres.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Slett denne emojien fra lagring og CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Emojinavnet må være minst 2 tegn langt';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Emojinavnet kan være høyst 32 tegn langt';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Ugyldig emojinavn';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Kunne ikke gi nytt navn til denne emojien';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Kunne ikke slette denne emojien';

  @override
  String get guildSettingsCloneEmojiTitle => 'Tillat andre å klone emojier';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Når aktivert, kan medlemmer av andre fellesskap bruke snarveien \"Klon\" med ett klikk i appen på dine egendefinerte emojier. Dette hindrer dem ikke i å lagre bildet og laste det opp selv.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Tillat andre å klone klistremerkene dine';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Når denne er aktivert, kan medlemmer av andre fellesskap bruke snarveien \"Klon\" med ett klikk i appen på dine egendefinerte klistremerker. Dette forhindrer dem ikke i å lagre bildet og laste det opp selv.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Kun medlemmer med $permission-tillatelsen kan endre dette.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Kunne ikke oppdatere emojikloning';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Kunne ikke oppdatere kloning av klistremerker';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Animerte emojier ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animerte emojier ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Søk etter klistremerker';

  @override
  String get guildSettingsStickerSlotsTitle => 'Klistremerkeplasser';

  @override
  String get guildSettingsStickerUploadTitle => 'Last opp klistremerke';

  @override
  String get guildSettingsStickerDropZone =>
      'Dra og slipp en klistremerkefil her (én om gangen)';

  @override
  String get guildSettingsStickerDensity => 'Klistremerketetthet';

  @override
  String get guildSettingsStickerDensityCozy => 'Romslig';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Kunne ikke laste inn klistremerker';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Det oppsto en feil under lasting av klistremerkene. Prøv igjen.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Ingen klistremerker samsvarer med søket ditt.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Du har nådd maksimalt antall klistremerker. Slett noen eksisterende klistremerker for å få plass.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Klistremerker lagres i 320x320 piksler og må være mindre enn $maxSize. Statiske bilder skaleres og komprimeres automatisk. Animerte klistremerker og SVG-er må allerede være innenfor grensen.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Legg til klistremerke';

  @override
  String get guildSettingsStickerEditTitle => 'Rediger klistremerke';

  @override
  String get guildSettingsStickerNameLabel => 'Navn';

  @override
  String get guildSettingsStickerNameHint => 'Mitt flotte klistremerke';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Beskrivelse';

  @override
  String get guildSettingsStickerDescriptionHint => 'Beskriv klistremerket';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Etiketter ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Legg til en tagg';

  @override
  String get guildSettingsStickerTagAdd => 'Legg til';

  @override
  String get guildSettingsStickerNameRequired => 'Navn er påkrevd';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Navnet må være på minst 2 tegn';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Navnet kan ikke være lenger enn 30 tegn';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Beskrivelsen må være på 500 tegn eller mindre';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Kunne ikke opprette dette klistremerket';

  @override
  String get guildSettingsStickerDeleteTitle => 'Slett klistremerke';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Slett «$name»? Kan ikke angres.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Slett dette klistremerket fra lagring og CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Kunne ikke slette dette klistremerket';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'For å opprette en webhook, åpne $channelSettingsPath. Du kan fortsatt redigere og organisere alle eksisterende webhooks her.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Utestengte brukere';

  @override
  String get guildSettingsInvitesTableInviter => 'Invitert av';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Kode';

  @override
  String get guildSettingsInvitesTableUses => 'Antall bruk';

  @override
  String get guildSettingsInvitesTableCreated => 'Opprettet';

  @override
  String get guildSettingsInvitesTableExpires => 'Utløper';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtrer etter bruker';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtrer etter handling';

  @override
  String get createDm => 'Opprett direktemeldingssamtale';

  @override
  String get createGroupDm => 'Opprett gruppechat';

  @override
  String get createDmNewMessage => 'Ny melding';

  @override
  String get createDmSelectFriends => 'Velg venner';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Velg venner å sende melding til.';

  @override
  String get createDmSearchFriends => 'Søk etter venner';

  @override
  String get createDmNoFriendsFound => 'Ingen venner funnet';

  @override
  String get createDmNoFriendsYet => 'Du har ingen venner ennå';

  @override
  String get createDmClaimToStartDms =>
      'Fullfør registreringen av kontoen din for å starte direktemeldingssamtaler.';

  @override
  String get createDmVerifyToStartDms =>
      'Bekreft e-postadressen din for å starte direktemeldingssamtaler.';

  @override
  String get createDmVerifyYourEmail => 'Bekreft e-posten din';

  @override
  String get createDmNewGroup => 'Ny gruppe';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Opprett en ny gruppe med $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Bekreft ny gruppe';

  @override
  String get createDmCreateNewGroup => 'Opprett ny gruppe';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Fjern $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Du har allerede en gruppe med disse brukerne. Vil du virkelig opprette en ny? Det er også greit!';

  @override
  String get createDmNoActivityYet => 'Ingen aktivitet ennå';

  @override
  String get createDmSomeUsersCantBeAdded => 'Noen brukere kan ikke legges til';

  @override
  String get createDmCreateWithoutThem => 'Opprett uten dem';

  @override
  String get createDmUnaddableIntro =>
      'Disse personene kan ikke legges til i denne gruppechatten:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Opprett gruppemeldingen med de resterende $count mottakerne og hopp over de andre?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Ingen flere mottakere å opprette en gruppechat med.';

  @override
  String get createDmUnaddableUserNotFound => 'Brukeren ble ikke funnet';

  @override
  String get createDmUnaddableBlocked =>
      'Du kan ikke sende melding til denne brukeren';

  @override
  String get createDmUnaddableNotFriends => 'Ikke på vennelisten din';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Tillater ikke å bli lagt til i gruppechatter';

  @override
  String get dmListMessagesTitle => 'Meldinger';

  @override
  String get dmListDirectMessagesTitle => 'Direktemeldinger';

  @override
  String get dmListFriendsButton => 'Venner';

  @override
  String get keybindsSearchShortcuts => 'Søk etter snarveier';

  @override
  String get keybindSectionDefaults => 'Standard';

  @override
  String get keybindSectionMessages => 'Meldinger';

  @override
  String get keybindSectionNavigation => 'Navigasjon';

  @override
  String get keybindSectionDragAndDrop => 'Dra og slipp';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Tale og video';

  @override
  String get keybindSectionMisc => 'Diverse';

  @override
  String get keybindActionShowShortcutsList =>
      'Vis liste over tastatursnarveier';

  @override
  String get keybindActionCopyText => 'Kopier tekst';

  @override
  String get keybindActionMarkUnread => 'Merk som ulest';

  @override
  String get keybindActionFocusTextarea => 'Fokuser tekstfelt';

  @override
  String get keybindActionSwitchCommunities => 'Bytt mellom fellesskap';

  @override
  String get keybindActionSwitchChannels => 'Bytt mellom kanaler';

  @override
  String get keybindActionHistoryBack => 'Gå tilbake i kanalhistorikken';

  @override
  String get keybindActionHistoryForward => 'Gå fremover i kanalhistorikken';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Hopp mellom kanaler med uleste meldinger';

  @override
  String get keybindActionJumpMentionChannels =>
      'Hopp mellom kanaler med uleste meldinger og omtaler';

  @override
  String get keybindActionJumpCurrentCall => 'Gå til den pågående samtalen';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Veksle mellom siste fellesskap og direktemeldinger';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Bytt til forrige fellesskap eller direktemeldinger';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Bytt til neste fellesskap eller direktemeldinger';

  @override
  String get keybindActionGoToDms => 'Gå til direktemeldinger';

  @override
  String get keybindActionGoToFirstCommunity => 'Gå til første fellesskap';

  @override
  String get keybindActionGoToSecondCommunity => 'Gå til andre fellesskap';

  @override
  String get keybindActionGoToThirdCommunity => 'Gå til tredje fellesskap';

  @override
  String get keybindActionGoToFourthCommunity => 'Gå til fjerde fellesskap';

  @override
  String get keybindActionGoToFifthCommunity => 'Gå til femte fellesskap';

  @override
  String get keybindActionGoToSixthCommunity => 'Gå til sjette fellesskap';

  @override
  String get keybindActionGoToSeventhCommunity => 'Gå til sjuende fellesskap';

  @override
  String get keybindActionGoToEighthCommunity => 'Gå til åttende fellesskap';

  @override
  String get keybindActionToggleQuickSwitcher => 'Vis/skjul hurtigbytter';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Opprett eller bli med i et fellesskap';

  @override
  String get keybindActionStartDragAndDrop => 'Start dra-og-slipp';

  @override
  String get keybindActionMove => 'Flytt';

  @override
  String get keybindActionDropItem => 'Slipp element';

  @override
  String get keybindActionCancel => 'Avbryt';

  @override
  String get keybindActionMarkCommunityRead => 'Merk fellesskap som lest';

  @override
  String get keybindActionMarkChannelRead => 'Merk kanal som lest';

  @override
  String get keybindActionStartGroupDm => 'Start en gruppechat';

  @override
  String get keybindActionTogglePinnedMessages => 'Vis/skjul festede meldinger';

  @override
  String get keybindActionToggleInbox => 'Vis/skjul innboksen';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Merk øverste innbokskanal som lest';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Merk alle innbokskanaler som lest';

  @override
  String get keybindActionToggleMemberList =>
      'Vis/skjul medlemsliste eller talechat';

  @override
  String get keybindActionToggleEmojiPicker => 'Vis/skjul emojivelgeren';

  @override
  String get keybindActionToggleGifPicker => 'Vis/skjul GIF-velgeren';

  @override
  String get keybindActionToggleStickerPicker =>
      'Vis/skjul klistremerkevelgeren';

  @override
  String get keybindActionScrollChatUp => 'Rull opp i chatten';

  @override
  String get keybindActionScrollChatDown => 'Rull ned i chatten';

  @override
  String get keybindActionJumpOldestUnread =>
      'Gå til den eldste uleste meldingen';

  @override
  String get keybindActionFocusComposer => 'Fokuser tekstfeltet';

  @override
  String get keybindActionUploadFile => 'Last opp en fil';

  @override
  String get keybindActionCopyChannelLink => 'Kopier kanallenke';

  @override
  String get keybindActionSendVoiceMessage => 'Send talemelding';

  @override
  String get keybindActionAnswerCall => 'Svar på det innkommende anropet';

  @override
  String get keybindActionDeclineCall => 'Avslå innkommende anrop';

  @override
  String get keybindActionStartDmCall =>
      'Start et anrop i en direktemeldingssamtale eller gruppechat';

  @override
  String get keybindActionToggleSoundboard => 'Vis/skjul soundboardet';

  @override
  String get keybindActionToggleCompactCallView =>
      'Utvid eller skjul kompakt samtalevisning';

  @override
  String get keybindActionPushToTalkPriority =>
      'Trykk for å snakke (prioritet)';

  @override
  String get keybindActionVoiceActivityPriority => 'Taleaktivitet (prioritet)';

  @override
  String get keybindActionOpenHelp => 'Åpne hjelp';

  @override
  String get keybindActionSearchMessages => 'Søk i meldinger';

  @override
  String get keybindActionOpenContextMenu => 'Åpne hurtigmenyen';

  @override
  String get keybindActionOpenSettings => 'Åpne innstillingene dine';

  @override
  String get keybindActionOpenThemeStudio => 'Åpne temastudio i et eget vindu';

  @override
  String get keybindActionZoomIn => 'Zoom inn';

  @override
  String get keybindActionZoomOut => 'Zoom ut';

  @override
  String get keybindActionZoomReset => 'Tilbakestill zoom';

  @override
  String get clipboardPasteFailed =>
      'Kunne ikke lime inn. Utklippstavlen var tom eller blokkert for denne appen.';

  @override
  String get homeQuickActionDms => 'Direktemeldinger';

  @override
  String get assistantNeedsLogin => 'Åpne Fluxer og logg på først.';

  @override
  String get assistantNotInVoice => 'Du er ikke i en samtale.';

  @override
  String get assistantNotFound => 'Fluxer fant ikke det.';

  @override
  String get assistantDmsDisabled =>
      'Direktemeldinger er deaktivert på denne instansen.';

  @override
  String get assistantFailed => 'Fluxer kunne ikke fullføre dette.';

  @override
  String get assistantOkMuted => 'Mikrofonen er dempet.';

  @override
  String get assistantOkUnmuted => 'Mikrofonen er på.';

  @override
  String get assistantOkLeftVoice => 'Forlot talekanalen.';

  @override
  String get assistantOkJoinedVoice => 'Kobler til talekanalen.';

  @override
  String get assistantOkStartedCall => 'Starter samtalen.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status satt til $status.';
  }

  @override
  String get assistantOkOpened => 'Åpner Fluxer.';

  @override
  String get assistantOkMessageSent => 'Melding sendt.';

  @override
  String get assistantOkCustomStatusSet => 'Egendefinert status oppdatert.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Egendefinert status er fjernet.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kunngjøringskanal';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Publiser oppdateringer som andre fellesskap kan følge i sine egne kanaler';

  @override
  String get channelDetailsAnnouncementChannel => 'Kunngjøringskanal';

  @override
  String get channelSettingsAnnouncementChannel => 'Kunngjøringskanal';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Lar andre fellesskap følge denne kanalen og få kopier av det du publiserer.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Slutte å være en kunngjøringskanal?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanaler følger denne kanalen. Hvis du konverterer den til en tekstkanal, slutter de kanalene å følge den.',
      one:
          '1 kanal følger denne kanalen. Hvis du konverterer den til en tekstkanal, slutter den kanalen å følge den.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Hvis du konverterer denne kanalen til en tekstkanal, slutter alle kanaler som følger den, å følge den.';

  @override
  String get channelSettingsConvertChannel => 'Konverter';

  @override
  String get channelSettingsConvertFailed =>
      'Kunne ikke konvertere denne kanalen';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Andre kanaler følger fortsatt denne kanalen. Fjern dem før du konverterer den.';

  @override
  String get channelMenuFollow => 'Følg kanal';

  @override
  String get channelFollowTitle => 'Følg denne kanalen';

  @override
  String get channelFollowBody =>
      'Velg hvor publiserte meldinger skal sendes. Du kan når som helst slutte å følge i Fellesskapsinnstillinger → Webhooker.';

  @override
  String get channelFollowCommunity => 'Fellesskap';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Dette er en aldersbegrenset kanal. Oppdateringer kan bare sendes til aldersbegrensede kanaler.';

  @override
  String get channelFollowContentWarning =>
      'Denne kanalen har en innholdsadvarsel. Oppdateringer kan bare sendes til kanaler med en innholdsadvarsel eller aldersbegrensning.';

  @override
  String get channelFollowHiddenHint =>
      'Fellesskap og kanaler der du ikke kan administrere webhooks, er skjult.';

  @override
  String get channelFollowEmpty =>
      'Du kan ikke administrere webhooks i noe fellesskap. Be en administrator om å følge denne kanalen.';

  @override
  String get channelFollowSubmit => 'Følg';

  @override
  String get channelFollowFailed => 'Kunne ikke følge denne kanalen.';

  @override
  String get channelFollowSuccessTitle => 'Oppdateringer er på vei!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Meldinger publisert i $sourceName vil vises i #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Forstått!';

  @override
  String get channelFollowBarrier =>
      'Følg denne kanalen for å få disse kunngjøringene i en kanal du velger.';

  @override
  String get channelHeaderFollow => 'Følg kanal';

  @override
  String get chatMessagePublish => 'Publiser';

  @override
  String get chatMessagePublished => 'Publisert';

  @override
  String get chatMessagePublishConfirmTitle => 'Publiser melding?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Dette sender en kopi til hver kanal som følger denne.';

  @override
  String get chatMessagePublishedToast => 'Melding publisert';

  @override
  String get chatMessageAlreadyPublished =>
      'Denne meldingen er allerede publisert.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Kunne ikke publisere denne meldingen';

  @override
  String get chatMessagePublishFailedBody =>
      'Noe gikk galt. Prøv igjen om et øyeblikk.';

  @override
  String get chatMessagePublishLimitTitle => 'Ta det litt roligere';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Du kan publisere igjen om $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Du publiserer for raskt. Prøv igjen om et øyeblikk.';

  @override
  String get chatMessageDeletePublished =>
      'Dette fjerner også kopiene som ble sendt til kanaler som følger denne.';

  @override
  String get chatMessageEditPublishedTitle => 'Rediger publisert melding?';

  @override
  String get chatMessageEditPublishedBody =>
      'Dette oppdaterer kopiene som ble sendt til kanaler som følger denne.';

  @override
  String get chatMessageEditPublishedSave => 'Lagre';

  @override
  String get chatMessageEditLimitTitle => 'Ta det litt roligere';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Du kan redigere denne publiserte meldingen igjen om $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Du redigerer denne publiserte meldingen for raskt. Prøv igjen om et øyeblikk.';

  @override
  String get chatMessageOriginalDeleted => '[Opprinnelig melding slettet]';

  @override
  String get userTagCommunity => 'Fellesskap';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username fikk denne kanalen til å følge $source. Meldinger som publiseres der, vises her.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username fikk denne kanalen til å følge $source.';
  }

  @override
  String get publishNudgeNotSent => 'Ikke sendt til følgere ennå.';

  @override
  String get publishNudgeHideForever => 'Ikke vis igjen';

  @override
  String get publishNudgeDismiss => 'Lukk';

  @override
  String get channelSettingsFollowedChannels => 'Fulgte kanaler';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Kunngjøringskanaler denne kanalen følger. Slutt å følge for å ikke lenger motta kopier.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kunngjøringskanaler som følges av kanaler i dette fellesskapet.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Fra $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Oppdateringer er satt på pause fordi kildekanalen ikke lenger er tilgjengelig.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Slutte å følge $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Denne kanalen vil slutte å motta kopier fra den kunngjøringskanalen.';

  @override
  String get channelSettingsUnfollow => 'Slutt å følge';

  @override
  String get crosspostCommunityTitle => 'Fellesskap';

  @override
  String get crosspostGoToCommunity => 'Gå til fellesskap';

  @override
  String get crosspostJoinCommunity => 'Bli med i fellesskapet';

  @override
  String get crosspostSourceFailed =>
      'Kunne ikke laste inn dette fellesskapet. Prøv igjen om et øyeblikk.';

  @override
  String crosspostMembers(int count) {
    return '$count medlemmer';
  }

  @override
  String crosspostOnline(int count) {
    return '$count pålogget';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter',
      one: '1 minutt',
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
  String get channelUnsupportedTitle => 'Kanaltypen støttes ikke';

  @override
  String get channelUnsupportedBody =>
      'Denne versjonen av appen støtter ikke denne kanaltypen.';

  @override
  String get channelDetailsUnsupportedChannel => 'Kanalen støttes ikke';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Innlegg organisert etter emne og tagger';

  @override
  String get forumChannelTypeMedia => 'Medier';

  @override
  String get forumChannelTypeMediaDescription =>
      'Innlegg bygget rundt bilder og videoer';

  @override
  String get forumNewPost => 'Nytt innlegg';

  @override
  String get forumNewMediaPost => 'Nytt medieinnlegg';

  @override
  String get forumSearchPosts => 'Søk i innlegg';

  @override
  String get forumViewOptions => 'Sortering og visning';

  @override
  String get forumSearchIndexing =>
      'Søket klargjøres fortsatt for dette fellesskapet. Innlegg vises her så snart det er klart.';

  @override
  String get forumNoPosts => 'Det er ingen innlegg ennå';

  @override
  String get forumNoPostsHint => 'Vær den første til å starte en samtale her.';

  @override
  String get forumNoSearchResults => 'Ingen innlegg samsvarer med søket ditt';

  @override
  String get forumNoSearchResultsHint =>
      'Prøv andre ord eller fjern taggfilteret.';

  @override
  String get forumCreateFirstPost => 'Opprett det første innlegget';

  @override
  String get forumOlderPosts => 'Eldre innlegg';

  @override
  String get forumPostsLoadFailed => 'Kunne ikke laste innlegg.';

  @override
  String get forumRetry => 'Prøv igjen';

  @override
  String get forumPostPinned => 'Festet';

  @override
  String get forumPostLocked => 'Låst';

  @override
  String get forumPostArchived => 'Arkivert';

  @override
  String get forumPostNewBadge => 'Ny';

  @override
  String get forumPostStarterDeleted =>
      'Den opprinnelige meldingen ble slettet.';

  @override
  String get forumPostBlockedAuthor => 'Innlegg fra noen du har blokkert';

  @override
  String get threadBlockedAuthor => 'Tråd fra noen du har blokkert';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nye meldinger',
      one: '$count ny melding',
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
  String get forumPostReact => 'Legg til standardreaksjonen';

  @override
  String get forumOpenPost => 'Åpne innlegg';

  @override
  String get forumEditTags => 'Rediger tagger';

  @override
  String get forumSaveTags => 'Lagre tagger';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Velg opptil $count tagger.',
      one: 'Velg opptil 1 tagg.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Fest innlegg';

  @override
  String get forumUnpinPost => 'Fjern festing av innlegg';

  @override
  String get forumMarkPostRead => 'Merk som lest';

  @override
  String get forumReportPost => 'Rapporter innlegg';

  @override
  String get forumCopyPostLink => 'Kopier lenke';

  @override
  String get forumPostGuidelines => 'Innleggsretningslinjer';

  @override
  String get forumGuidelinesPlaceholder =>
      'Fortell folk hva de skal legge ut her, og hvordan.';

  @override
  String get forumPostTitle => 'Tittel';

  @override
  String get forumPostMessage => 'Melding';

  @override
  String get forumPostMessagePlaceholder =>
      'Skriv den første meldingen i innlegget ditt';

  @override
  String get forumPostMediaPlaceholder => 'Legg til en bildetekst';

  @override
  String get forumPostTags => 'Tagger';

  @override
  String get forumPostTagsRequired => 'Tagger (påkrevd)';

  @override
  String get forumPostAddMedia => 'Legg til medier';

  @override
  String get forumPostAddFile => 'Legg til fil';

  @override
  String get forumPostRemoveAttachment => 'Fjern vedlegg';

  @override
  String get forumPostSubmit => 'Publiser';

  @override
  String get forumPostTitleRequired => 'Gi innlegget ditt en tittel.';

  @override
  String get forumPostMediaRequired =>
      'Legg til minst ett bilde eller én video for å legge ut her.';

  @override
  String get forumPostContentRequired =>
      'Skriv en melding eller legg til en fil.';

  @override
  String get forumSortLatestActivity => 'Nylig aktivitet';

  @override
  String get forumSortCreationTime => 'Publiseringsdato';

  @override
  String get forumLayoutList => 'Listevisning';

  @override
  String get forumLayoutGallery => 'Gallerivisning';

  @override
  String get forumNewPostsUnread => 'Vis nye innlegg som ulest';

  @override
  String get forumNewPostsUnreadDescription =>
      'Merk denne kanalen som ulest når noen oppretter et innlegg.';

  @override
  String get forumPostSlowmode => 'Sakte modus for innlegg';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Ventetid mellom hvert nye innlegg. «$bypassSlowmodePermissionLabel» kan omgå den.';
  }

  @override
  String get forumMessageSlowmode => 'Sakte modus for meldinger i innlegg';

  @override
  String get forumMessageSlowmodeDescription =>
      'Sakte modus som gjelder meldinger i nye innlegg.';

  @override
  String get forumDefaultAutoArchive => 'Skjul etter inaktivitet';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nye innlegg arkiveres etter så lang tid uten aktivitet.';

  @override
  String get forumDefaultReaction => 'Standardreaksjon';

  @override
  String get forumSetDefaultReaction => 'Velg en emoji';

  @override
  String get forumChangeDefaultReaction => 'Endre';

  @override
  String get forumRemoveDefaultReaction => 'Fjern';

  @override
  String get forumDefaultSortOrder => 'Standard sortering';

  @override
  String get forumDefaultLayout => 'Standardoppsett';

  @override
  String get forumTagMatchSetting => 'Taggfilter';

  @override
  String get forumTagMatchSome => 'Samsvar med hvilken som helst valgt tagg';

  @override
  String get forumTagMatchAll => 'Samsvar med alle valgte tagger';

  @override
  String get forumRequireTag => 'Krev tagger';

  @override
  String get forumRequireTagDescription =>
      'Folk må velge minst én tagg når de oppretter et innlegg.';

  @override
  String get forumHideMediaDownloads =>
      'Skjul nedlastingsalternativer for medier';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Skjul nedlasting, åpne i nettleser og kopier lenke for bilder og videoer i innlegg.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tagger ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tagger hjelper folk å finne og filtrere innlegg. Bare moderatorer kan bruke modererte tagger.';

  @override
  String get forumCreateTag => 'Opprett tagg';

  @override
  String get forumEditTag => 'Rediger tagg';

  @override
  String get forumSaveTag => 'Lagre tagg';

  @override
  String get forumDeleteTag => 'Slett tagg';

  @override
  String get forumTagName => 'Taggnavn';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Fjern emoji';

  @override
  String get forumTagModerated => 'Bare moderatorer kan bruke den';

  @override
  String get forumTagModeratedDescription =>
      'Bare medlemmer som kan administrere tråder, kan legge til eller fjerne denne taggen.';

  @override
  String get forumTagModeratedBadge => 'Moderert';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kan legge ut igjen om $seconds sekunder.',
      one: 'Du kan legge ut igjen om 1 sekund.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Starte i P2P-modus?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Lyd og video går direkte mellom deltakerne, med lavere forsinkelse. Andre deltakere kan se IP-adressen din. Opptil $maxParticipants personer kan delta. Den som ikke kan koble til direkte, kan ikke delta før noen bytter til et standardanrop.';
  }

  @override
  String get voiceP2pStartConfirm => 'Start i P2P-modus';

  @override
  String get voiceP2pStartStandard => 'Start standardanrop';

  @override
  String get voiceP2pJoinTitle => 'Bli med i et P2P-anrop?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Dette anropet kobler deltakerne direkte sammen. Andre deltakere kan se IP-adressen din. Opptil $maxParticipants personer kan delta. Hvis du ikke kan koble til direkte, kan du ikke delta før noen bytter til et standardanrop.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Denne kanalen tillater bare P2P-anrop. Deltakerne kobler til direkte og kan se IP-adressen din. Opptil $maxParticipants personer kan delta. Hvis du ikke kan koble til direkte, kan du ikke delta.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Bli med';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Ikke spør igjen, godta alltid';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Godta alltid å bli med i P2P-anrop';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Bli med i P2P-anrop uten å bli spurt. Andre deltakere kan se IP-adressen din.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Direkte tilkobling. Medier er kryptert mellom deltakerne.';

  @override
  String get voiceP2pSwitchToStandard => 'Bytt til standardanrop';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Alle i anropet flyttes til et standardanrop via serveren.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Kunne ikke opprette en direkte tilkobling. Forlat anropet eller flytt alle til et standardanrop.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-anrop er utilgjengelige akkurat nå.';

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
      'Dette er et P2P-anrop, og du må godta for å bli med.';

  @override
  String get voiceChannelFullError => 'Dette anropet er fullt.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Skjermdeling fra denne enheten er ikke tilgjengelig i P2P-anrop.';

  @override
  String get channelMenuJoinP2p => 'Start P2P-anrop';

  @override
  String get channelSettingsRtcP2pLabel => 'Kun P2P-anrop';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Deltakerne kobler til direkte og kan se hverandres IP-adresser. Alle må godta før de blir med. Opptil $maxParticipants personer kan delta.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Kan ikke koble direkte til $name';
  }

  @override
  String get favoritesRenameCategory => 'Gi kategori nytt navn';

  @override
  String get friendAcceptFailedTitle => 'Kunne ikke godta venneforespørsel';

  @override
  String get friendAcceptUnavailable =>
      'Den venneforespørselen er ikke lenger tilgjengelig. Oppdater og prøv igjen.';

  @override
  String get friendAcceptClaimToAccept =>
      'Fullfør registreringen for å godta venneforespørsler.';

  @override
  String get friendAcceptFailedMessage =>
      'Kunne ikke godta venneforespørselen. Prøv igjen.';

  @override
  String get friendCancelFailedTitle =>
      'Kunne ikke trekke tilbake venneforespørselen';

  @override
  String get friendIgnoreFailedTitle => 'Kunne ikke ignorere venneforespørsel';

  @override
  String get friendIgnoreFailedMessage =>
      'Kunne ikke ignorere venneforespørselen. Prøv igjen.';

  @override
  String get friendRemoveFailedTitle => 'Kunne ikke fjerne venn';

  @override
  String get friendRemoveFailedMessage =>
      'Kunne ikke fjerne denne vennen. Prøv igjen.';

  @override
  String get userBlockFailedTitle => 'Kunne ikke blokkere bruker';

  @override
  String get userBlockSystemAccount => 'Denne kontoen kan ikke blokkeres.';

  @override
  String get userBlockFailedMessage =>
      'Kunne ikke blokkere denne brukeren. Prøv igjen.';

  @override
  String get userUnblockFailedTitle =>
      'Kunne ikke oppheve blokkering av bruker';

  @override
  String get userUnblockFailedMessage =>
      'Kunne ikke oppheve blokkeringen av denne brukeren. Prøv igjen.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Trekke tilbake venneforespørselen til $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Noe gikk galt';

  @override
  String get errorUnexpectedTryAgain =>
      'Det oppstod en uventet feil. Prøv igjen.';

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
  String get errorMessagingPausedTitle => 'Meldinger er satt på pause';

  @override
  String get errorMessagingPausedMessage =>
      'Meldinger er satt på pause for kontoen din. Sjekk e-posten din for et raskt steg så du kan fortsette.';

  @override
  String get errorFeatureDisabledTitle =>
      'Funksjonen er midlertidig deaktivert';

  @override
  String get errorFeatureDisabledMessage =>
      'Denne funksjonen er satt på pause. Prøv igjen senere.';

  @override
  String get dmErrorStartConversationTitle =>
      'Kunne ikke starte denne samtalen';

  @override
  String get dmErrorCannotMessageMessage =>
      'De godtar kanskje ikke meldinger fra deg, eller dere deler ikke lenger et fellesskap.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Denne brukeren finnes ikke lenger. Oppdater og prøv igjen.';

  @override
  String get dmErrorClaimMessage =>
      'Du må fullføre registreringen av kontoen din før du kan starte en direktemelding.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Du må bekrefte e-postadressen din før du kan starte en direktemelding.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Denne gruppen har for mange personer';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Du har lagt til flere personer enn en gruppechat tillater. Fjern noen og prøv igjen.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Du har nådd grensen for gruppechatter';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Du eller noen du legger til, har allerede maksimalt antall åpne gruppechatter. Forlat én og prøv igjen.';

  @override
  String get groupDmAddFailedTitle => 'Kunne ikke legge til i gruppe';

  @override
  String get groupDmInviteFailedTitle => 'Kunne ikke opprette invitasjonslenke';

  @override
  String get dmCloseFailedTitle => 'Kunne ikke lukke DM';

  @override
  String get groupDmLeaveFailedTitle => 'Kunne ikke forlate gruppen';

  @override
  String get inviteJoinFailedTitle => 'Kunne ikke bli med i fellesskapet';

  @override
  String get inviteErrorPausedMessage =>
      'Administratorer har satt invitasjoner på pause – du kan ikke bli med akkurat nå.';

  @override
  String get inviteErrorAtCapacityTitle => 'Fellesskapet er fullt';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Dette fellesskapet har nådd medlemsgrensen og tar ikke imot nye medlemmer for øyeblikket.';

  @override
  String get inviteErrorPresenceTitle => 'Gateway-tilkobling er påkrevd';

  @override
  String get inviteErrorPresenceMessage =>
      'Midlertidige invitasjoner krever en aktiv tilkobling. Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get inviteErrorBannedTitle => 'Du er utestengt';

  @override
  String get inviteErrorBannedMessage =>
      'Du er utestengt fra dette fellesskapet og kan ikke bli med.';

  @override
  String get inviteErrorIpBannedTitle => 'IP-adressen din er utestengt';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP-adressen din er utestengt fra dette fellesskapet, og du kan ikke bli med.';

  @override
  String get inviteErrorClaimTitle => 'Kontoverifisering kreves';

  @override
  String get inviteErrorClaimMessage =>
      'Legg til en e-postadresse og et passord på kontoen din først.';

  @override
  String get leaveCommunityFailedTitle => 'Kunne ikke forlate fellesskapet';

  @override
  String get leaveCommunityFailedMessage =>
      'Kunne ikke forlate fellesskapet akkurat nå. Prøv igjen om et øyeblikk.';

  @override
  String get chatSendFailedTitle => 'Meldingen din ble ikke sendt';

  @override
  String get chatSendFailedMessage => 'Prøv å sende meldingen din på nytt.';

  @override
  String get chatSendTooQuickTitle => 'Du sender meldinger for raskt';

  @override
  String get chatRateLimitedMessage =>
      'Ta det litt roligere – vent et øyeblikk før du prøver igjen.';

  @override
  String get chatMatureContentTitle => 'Voksent innhold er ikke tillatt';

  @override
  String get chatMatureContentGuildMessage =>
      'Denne kanalen er ikke merket for voksent innhold. Voksent innhold kan kun sendes i kanaler som er merket for voksent innhold. Be en moderator om å oppdatere denne kanalen om det er aktuelt.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Du eller personen du sender meldinger til har valgt å blokkere sensitive medier i direktemeldinger. Hver av dere kan endre dette i $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Denne gruppen er ikke merket for voksent innhold. Gruppeeieren kan slå på Voksent innhold i gruppeinnstillingene hvis alle i gruppen er 18 år eller eldre.';

  @override
  String get chatFileTooLargeTitle => 'Filstørrelsen er for stor';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Én eller flere filer du prøver å laste opp, overskrider den maksimale størrelsesgrensen på $maxSize per fil.';
  }

  @override
  String get chatHeavyTitle => 'Oi, dette var mye';

  @override
  String get chatReactionsHeavyMessage =>
      'Dette er en tung melding. Noen reaksjoner må fjernes før du kan legge til flere.';

  @override
  String get chatReactionTimedOut =>
      'Du kan ikke legge til nye reaksjoner mens du har timeout.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '$count fil',
    );
    return 'Du kan bare laste opp $_temp0 om gangen. Prøv igjen med færre filer.';
  }

  @override
  String get chatEditTooQuickTitle => 'Du redigerer meldinger for raskt';

  @override
  String get chatEditFailedMessage => 'Prøv å redigere meldingen din på nytt.';

  @override
  String get chatDeleteTooQuickTitle => 'Du sletter meldinger for raskt';

  @override
  String get chatDeleteTooQuickMessage =>
      'Vent litt før du sletter flere meldinger.';

  @override
  String get chatDeleteFailedTitle => 'Meldingen ble ikke slettet';

  @override
  String get chatDeleteFailedMessage => 'Prøv å slette meldingen på nytt.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Kunne ikke slette vedlegget';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Prøv å slette vedlegget på nytt.';

  @override
  String get chatAltTextFailedTitle => 'Kunne ikke oppdatere alt-tekst';

  @override
  String get chatAltTextUnknownMessage => 'Denne meldingen finnes ikke lenger.';

  @override
  String get chatAltTextNoPermission => 'Du kan ikke redigere denne meldingen.';

  @override
  String get chatAltTextUnavailable =>
      'Redigering er midlertidig utilgjengelig. Prøv igjen senere.';

  @override
  String get chatAltTextFailedMessage =>
      'Kunne ikke oppdatere alt-teksten. Prøv igjen.';

  @override
  String get chatPinFailedTitle => 'Kunne ikke feste melding';

  @override
  String get chatUnpinFailedTitle => 'Kunne ikke fjerne festing av melding';

  @override
  String get chatPinFailedMessage => 'Noe gikk galt. Prøv igjen senere.';

  @override
  String get chatPinBlockedMessage =>
      'Du kan ikke samhandle med denne brukeren akkurat nå.';

  @override
  String get bookmarkLimitTitle => 'Grensen for lagrede meldinger er nådd';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagrede meldinger',
      one: '$count lagret melding',
    );
    return 'Du har $_temp0. Fjern én for å legge til en ny.';
  }

  @override
  String get errorContentBlockedTitle => 'Innhold blokkert';

  @override
  String get errorContentBlockedMessage =>
      'Handlingen din kunne ikke fullføres fordi den ble flagget av sikkerhetssystemene våre. Hvis du mener dette er en feil, kan du kontakte kundestøtte.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Handlingen din kunne ikke fullføres fordi den ble flagget av sikkerhetssystemene våre. Hvis du mener dette er en feil, kan du kontakte administratorene av denne instansen.';

  @override
  String get channelDeletedToast => 'Kanalen er slettet';

  @override
  String get categoryDeletedToast => 'Kategori slettet';

  @override
  String get channelDeleteNoPermissionTitle => 'Du kan ikke slette dette';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Du har ikke tillatelse til å slette denne kanalen.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Du har ikke tillatelse til å slette denne kategorien.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Allerede slettet';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Denne kanalen finnes ikke lenger. Den kan ha blitt slettet allerede.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Denne kategorien finnes ikke lenger. Den kan ha blitt slettet allerede.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Kunne ikke slette denne kanalen';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Kunne ikke slette denne kategorien';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kunne ikke oppdatere kanaltillatelser';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kunne ikke lagre kanalinnstillinger';

  @override
  String get emojiSlotsFullTitle => 'Ingen ledige emojiplasser';

  @override
  String get stickerSlotsFullTitle => 'Ingen ledige klistremerkeplasser';

  @override
  String get emojiSomeFailedMessage =>
      'Gå gjennom disse filene og prøv igjen med mindre eller enklere bilder.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emojinavn kan bare inneholde bokstaver, tall og understreker.';

  @override
  String get emojiErrorGoneTitle => 'Denne emojien finnes ikke lenger';

  @override
  String get emojiRenameGoneMessage =>
      'Den kan ha blitt slettet. Navnet ble tilbakestilt til det det var før.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Du kan ikke gi denne emojien nytt navn';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Du har ikke tillatelse til å endre navn på denne emojien. Navnet ble tilbakestilt til det opprinnelige.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Vent litt, og prøv å endre navn på nytt.';

  @override
  String get emojiRenameFailedMessage =>
      'Navnet ble tilbakestilt til det det var før. Prøv igjen om en liten stund.';

  @override
  String get emojiDeleteGoneMessage =>
      'Det ser ut som den allerede er slettet.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Du kan ikke slette denne emojien';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Du har ikke tillatelse til å slette denne emojien.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Vent litt og prøv å slette på nytt.';

  @override
  String get stickerTooLargeTitle => 'Klistremerket er for stort';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Opplastingstjenesten avviste dette klistremerket fordi det var større enn $maxSize. Prøv en mindre fil, et enklere bilde eller en kortere animasjon.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Noe gikk galt under klargjøringen av dette klistremerket. Prøv en annen fil, eller prøv igjen om en liten stund.';

  @override
  String get stickerUpdateFailedTitle =>
      'Kunne ikke oppdatere dette klistremerket';

  @override
  String get moderationTimeoutFailed =>
      'Kunne ikke sette medlemmet i timeout. Prøv igjen.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Kunne ikke fjerne timeouten. Prøv igjen.';

  @override
  String get moderationKickFailed =>
      'Kunne ikke fjerne medlemmet fra fellesskapet. Prøv igjen.';

  @override
  String get moderationBanFailed =>
      'Kunne ikke utestenge medlemmet. Prøv igjen.';

  @override
  String get transferOwnershipFailedTitle => 'Kunne ikke overføre eierskap';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Eierskapet kunne ikke overføres til $username akkurat nå.';
  }

  @override
  String get revokeBanFailedTitle => 'Kunne ikke oppheve utestengelsen';

  @override
  String get voiceModerationNoPermissionTitle => 'Du kan ikke gjøre det';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Du har ikke tillatelse til å gjøre dette med dette medlemmet.';

  @override
  String get voiceModerationLeftTitle => 'De forlot anropet';

  @override
  String get voiceModerationLeftMessage =>
      'Dette medlemmet er ikke lenger koblet til tale.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Medlem ikke funnet';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Dette medlemmet er ikke lenger i fellesskapet. Oppdater og prøv igjen.';

  @override
  String get voiceJoinTimedOut => 'Du kan ikke bli med mens du har timeout.';

  @override
  String get voiceJoinClaimAccount =>
      'Fullfør registreringen av kontoen din for å bli med i denne talekanalen.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Fullfør registreringen av kontoen din for å starte eller bli med i 1:1-anrop.';

  @override
  String get voiceJoinUserLimit =>
      'Denne talekanalen har nådd brukergrensen sin. Prøv igjen senere eller bli med i en annen kanal.';

  @override
  String get voiceJoinConnectionLimit =>
      'Du har nådd tilkoblingsgrensen for denne talekanalen.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Denne talekanalen er ikke lenger tilgjengelig.';

  @override
  String get avatarUploadFailedTitle => 'Kunne ikke laste opp avatar';

  @override
  String get bannerUploadFailedTitle => 'Kunne ikke laste opp banner';

  @override
  String get animatedImageUseStatic => 'Last opp et statisk bilde i stedet.';

  @override
  String get passkeyDeleteFailedTitle => 'Kunne ikke slette passnøkkel';

  @override
  String get premiumPaymentsUnavailableTitle => 'Betaling er ikke tilgjengelig';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Betaling er midlertidig utilgjengelig. Prøv igjen om et øyeblikk.';

  @override
  String get premiumNoSubscriptionTitle => 'Ingen aktive abonnementer';

  @override
  String get premiumNoSubscriptionMessage =>
      'Vi fant ikke noe aktivt abonnement på denne kontoen. Oppdater og prøv igjen.';

  @override
  String get premiumAlreadyCancelingTitle => 'Allerede satt til å avsluttes';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Abonnementet ditt er allerede satt til å avsluttes ved slutten av faktureringsperioden.';

  @override
  String get premiumNotCancelingTitle =>
      'Abonnementet er ikke planlagt avsluttet';

  @override
  String get premiumNotCancelingMessage =>
      'Abonnementet ditt er ikke satt til å avsluttes, så det er ingenting å reaktivere.';

  @override
  String get premiumCancelFailedTitle => 'Kunne ikke si opp abonnementet ditt';

  @override
  String get premiumCancelFailedMessage =>
      'Noe gikk galt da abonnementet ditt skulle sies opp. Prøv igjen om et øyeblikk.';

  @override
  String get premiumReactivateFailedTitle =>
      'Kunne ikke gjenaktivere abonnementet ditt';

  @override
  String get premiumReactivateFailedMessage =>
      'Noe gikk galt under reaktivering av abonnementet ditt. Prøv igjen om en liten stund.';

  @override
  String get premiumRefundConfirmTitle => 'Refundere det siste kjøpet ditt?';

  @override
  String get premiumRefundConfirmBody =>
      'Dette refunderer den siste fakturaen din og sier opp eventuelle tilknyttede abonnementer. Du kan ikke bruke selvbetjent refusjon igjen før om 30 dager.';

  @override
  String get premiumRefundConfirm => 'Refunder kjøp';

  @override
  String get premiumRefundIssuedToast =>
      'Refusjon utstedt. Kan ta noen virkedager før den vises.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Utenfor refusjonsperioden';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Det siste kjøpet ditt er ikke lenger innenfor refusjonsperioden. Kontakt kundestøtte ved faktureringsproblemer.';

  @override
  String get premiumRefundCooldownTitle => 'Du har nylig fått refusjon';

  @override
  String get premiumRefundCooldownMessage =>
      'Du har allerede brukt en selvbetjent refusjon nylig. Du kan be om refusjon igjen når ventetiden er over.';

  @override
  String get premiumRefundNothingTitle => 'Ingenting å refundere';

  @override
  String get premiumRefundNothingMessage =>
      'Vi kunne ikke finne et nylig kjøp å refundere på denne kontoen.';

  @override
  String get premiumRefundFailedTitle => 'Kunne ikke refundere dette kjøpet';

  @override
  String get premiumRefundFailedMessage =>
      'Det oppsto en feil under refusjonen. Kontakt kundestøtte hvis dette fortsetter å skje.';

  @override
  String get premiumVerifyEmailTitle => 'Bekreft e-postadressen din først';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Du må bekrefte e-postadressen din før du kan kjøpe $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Kjøp er ikke tilgjengelig';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Kjøp er blokkert for denne kontoen. Kontakt $supportEmail hvis du trenger hjelp.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Kjøp er blokkert for denne kontoen.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Får ikke kontakt med $domain. Sjekk internettforbindelsen din og prøv igjen.';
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
