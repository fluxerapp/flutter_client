// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class FluxerLocalizationsLt extends FluxerLocalizations {
  FluxerLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get chatJumpToPresent => 'Pereiti į dabartį';

  @override
  String get chatViewingOlderMessages => 'Peržiūrite senesnes žinutes';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Pereiti prie pirmos neperskaitytos žinutės';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Pažymėti kaip perskaitytą';

  @override
  String get chatNewMessagesBarMarkRead => 'Pažymėti kaip perskaitytą';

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

    return '$unreadCountString+ naujų žinučių nuo $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount naujų žinučių',
      many: '$unreadCount naujos žinutės',
      few: '$unreadCount naujos žinutės',
      one: '$unreadCount nauja žinutė',
    );
    return '$_temp0 nuo $compactTime';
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

    return '$unreadCountString+ naujų nuo $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount naujų',
      many: '$unreadCount naujos',
      few: '$unreadCount naujos',
      one: '$unreadCount nauja',
    );
    return '$_temp0 nuo $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Sistemoje kilo problemų.\nNetrukus turėtų būti ištaisyta!';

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
  String get gatewayReconnectingToast => 'Jungiamasi iš naujo…';

  @override
  String get gatewayReconnectTryAgain => 'Bandyti dar kartą';

  @override
  String get gatewayConnectedToast => 'Prijungta';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Esate neprisijungę prie interneto. Fluxer vėl prisijungs, kai ryšys atsiras.';

  @override
  String get sessionExpiredToast =>
      'Sesijos laikas pasibaigė. Prašome prisijungti iš naujo.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Jūsų paskyra bus ištrinta $date. Jei prisijungsite iki tol, ištrynimas bus atšauktas.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Suplanuotas jūsų paskyros ištrynimas. Jei prisijungsite iki ištrynimo datos, jis bus atšauktas.';

  @override
  String get accountDeletionImmediateNotice =>
      'Jūsų paskyra trinama dabar. Jei paskyroje nurodytas el. pašto adresas, atsiųsime el. laišką, kai tai bus baigta.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Jūsų paskyra trinama dabar.';

  @override
  String get accountDisabledNotice =>
      'Jūsų paskyra išjungta. Kai norėsite ja naudotis, tiesiog vėl prisijunkite.';

  @override
  String splashStartupFailed(String error) {
    return 'Nepavyko paleisti: $error';
  }

  @override
  String get retry => 'Bandykite dar kartą';

  @override
  String get splashConnectionLost => 'Ryšys nutrūko';

  @override
  String get splashViewOnStatusPage => 'Peržiūrėti būsenos puslapyje';

  @override
  String get splashConnectionIssuesPrompt => 'Ryšio problemos?';

  @override
  String get splashStatusPageLink => 'Būsenos puslapis';

  @override
  String get splashReadIncident => 'Skaityti apie incidentą';

  @override
  String get splashIncidentHistory => 'Incidentų istorija';

  @override
  String get nagbarLearnMore => 'Sužinoti daugiau';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Techninė priežiūra numatyta $localizedTime. Numatoma trukmė: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Vyksta techninė priežiūra. Numatoma trukmė: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Techninė priežiūra baigta.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Sveiki, $displayName, užregistruokite paskyrą, kad neprarastumėte prieigos.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Sveiki, $displayName, patvirtinkite savo el. pašto adresą.';
  }

  @override
  String get verificationResendEmail => 'Iš naujo siųsti el. laišką';

  @override
  String get verificationEmailSent =>
      'Patvirtinimo el. laiškas išsiųstas. Patikrinkite gautuosius.';

  @override
  String get verificationEmailRateLimited =>
      'Išsiuntėte per daug patvirtinimo el. laiškų. Palaukite ir bandykite dar kartą.';

  @override
  String get nagbarOpenSettings => 'Atidaryti nustatymus';

  @override
  String get systemPermissionSettingsTitle => 'Įgalinti leidimą';

  @override
  String get systemPermissionSettingsOpenSettings => 'Atidaryti nustatymus';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName neturi prieigos prie jūsų mikrofono. Galite jį įjungti savo įrenginio privatumo nustatymuose.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName neturi prieigos prie jūsų kameros. Galite ją įjungti savo įrenginio privatumo nustatymuose.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName neturi prieigos prie jūsų nuotraukų bibliotekos. Galite ją įjungti įrenginio privatumo nustatymuose.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName neturi leidimo siųsti pranešimų. Galite jį įjungti savo įrenginio nustatymuose.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Jūsų prenumerata nebuvo atnaujinta, bet vis dar turite prieigą prie $productName privalumų iki $graceDate. Imkitės veiksmų dabar, kitaip prarasite visus privalumus.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Jūsų „$productName“ prenumeratos nepavyko pratęsti. „$productName“ privalumus išsaugosite iki $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Jūsų „$productName“ prenumerata baigėsi. Atnaujinkite dabar, kad išsaugotumėte privalumus.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Jūsų „$productName“ prenumerata baigėsi.';
  }

  @override
  String get nagbarManageSubscription => 'Tvarkyti prenumeratą';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Sveiki atvykę į $productFullName. Naršykite savo $productName privalumus ir tvarkykite savo prenumeratą.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Peržiūrėkite „$productName“ funkcijas';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Jūsų dovanų saugykloje laukia naujas dovanos kodas.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Jūsų dovanų saugykloje laukia $count nauji dovanų kodai.';
  }

  @override
  String get nagbarViewGiftInventory => 'Peržiūrėti dovanų inventorių';

  @override
  String get nagbarVisionaryMfa =>
      'Įjunkite dviejų veiksnių autentifikavimą, kad apsaugotumėte savo „Visionary“ paskyrą.';

  @override
  String get nagbarEnableMfa => 'Įjungti 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Įjunkite pranešimus, kad nepraleistumėte žinučių ir paminėjimų.';

  @override
  String get nagbarEnableNotifications => 'Įjungti pranešimus';

  @override
  String get email => 'El. paštas';

  @override
  String get emailInvalid => 'Įveskite tinkamą el. pašto adresą.';

  @override
  String get password => 'Slaptažodis';

  @override
  String get forgotPassword => 'Pamiršote slaptažodį?';

  @override
  String get logIn => 'Prisijungti';

  @override
  String get logInWithPasskey => 'Prisijungti naudojant slaptažidinį';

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
          'Prisijungdami sutinkate su <terms>Paslaugų teikimo sąlygomis</terms> ir <privacy>Privatumo politika</privacy>.',
      'terms':
          'Prisijungdami sutinkate su <terms>Paslaugų teikimo sąlygomis</terms>.',
      'other':
          'Prisijungdami sutinkate su <privacy>Privatumo politika</privacy>.',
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
    return 'Tęsti su $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Prisijunkite naudodami savo organizacijos vieningo prisijungimo (SSO) teikėją.';

  @override
  String get failedToStartSso => 'Nepavyko paleisti SSO';

  @override
  String get ssoCancelled => 'SSO prisijungimas buvo atšauktas';

  @override
  String preferSso(String provider) {
    return 'Pageidaujate naudoti SSO? Tęskite su $provider.';
  }

  @override
  String get needAccountPrompt => 'Neturite paskyros? ';

  @override
  String get register => 'Registruotis';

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
  String get orDivider => 'ARBA';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get ipAuthCheckEmail => 'Patikrinkite savo el. paštą';

  @override
  String ipAuthDescription(String email) {
    return 'Atsiųsime el. laišką šiam prisijungimui autorizuoti. Prašome atidaryti savo pašto dėžutę adresu $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Ryšys nutrūko';

  @override
  String get ipAuthConnectionLostDescription =>
      'Praradome ryšį laukdami autorizacijos. Prašome bandyti dar kartą.';

  @override
  String get ipAuthLinkExpired => 'Prisijungimo nuoroda baigėsi';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ši autorizacijos nuoroda baigėsi. Prašome prisijungti dar kartą.';

  @override
  String get ipAuthResendEmail => 'Iš naujo siųsti el. laišką';

  @override
  String get ipAuthResent => 'Išsiųsta iš naujo';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Atgal';

  @override
  String get next => 'Kitas';

  @override
  String get create => 'Sukurti';

  @override
  String get mfaTitle => 'Dviejų veiksnių autentifikavimas';

  @override
  String get mfaChooseMethod => 'Pasirinkite patvirtinimo metodą';

  @override
  String get mfaMethodTotp => 'Autentifikavimo programėlė';

  @override
  String get mfaMethodWebauthn => 'Saugos raktas / prieigos raktas';

  @override
  String get mfaTotpDescription =>
      'Įveskite 6 skaitmenų kodą iš savo autentifikavimo programėlės arba vieną iš atsarginių kodų.';

  @override
  String get mfaCodeLabel => 'Kodas';

  @override
  String get mfaTryAnotherMethod => 'Pabandykite kitą metodą';

  @override
  String get mfaPasskeyUnavailable =>
      'Šios instancijos prieigos raktai šioje programėlėje neveikia, o jūsų paskyra neturi kito patvirtinimo būdo. Prisijunkite žiniatinklyje.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Vietoj to naudokite saugos raktą / prieigos raktą';

  @override
  String get mfaUseBackupCode => 'Naudoti atsarginį kodą';

  @override
  String get mfaUseAuthenticatorCode =>
      'Naudoti kodą iš autentifikavimo programėlės';

  @override
  String get accountSelectorTitle => 'Pasirinkite paskyrą';

  @override
  String get accountSelectorDescription =>
      'Pasirinkite paskyrą, kad tęstumėte, arba pridėkite kitą.';

  @override
  String get accountAdd => 'Pridėti paskyrą';

  @override
  String get accountRemoveDescription =>
      'Tai pašalins išsaugotą šios paskyros seansą.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Atsijungti nuo $identifier?';
  }

  @override
  String get accountExpired => 'Baigėsi';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Jūsų $name seanso galiojimas baigėsi. Prisijunkite iš naujo.';
  }

  @override
  String get accountManageTitle => 'Tvarkyti paskyras';

  @override
  String get accountSwitchFailed =>
      'Nepavyko perjungti paskyrų. Bandykite dar kartą.';

  @override
  String get profileTabMenuSwitchAccounts => 'Keisti paskyras';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Nustatyti būseną';

  @override
  String get statusOnlineStatusSection => 'Prisijungimo būsena';

  @override
  String get statusOnline => 'Prisijungęs';

  @override
  String get statusIdle => 'Neaktyvus';

  @override
  String get statusDnd => 'Netrukdyti';

  @override
  String get statusInvisible => 'Nematomas';

  @override
  String get statusOffline => 'Neprisijungęs';

  @override
  String get statusUntilIChangeIt => 'Kol pats nepakeisiu';

  @override
  String get statusDontClear => 'Neišvalyti';

  @override
  String get statusFor10Seconds => '10 sekundžių';

  @override
  String get statusClearAfter10Seconds => '10 sekundžių';

  @override
  String get statusClearAfter15Minutes => '15 minučių';

  @override
  String get statusClearAfter30Minutes => '30 minučių';

  @override
  String get statusClearAfter1Hour => '1 valanda';

  @override
  String get statusClearAfter3Hours => '3 valandos';

  @override
  String get statusClearAfter4Hours => '4 valandos';

  @override
  String get statusClearAfter8Hours => '8 valandos';

  @override
  String get statusClearAfter24Hours => '24 valandos';

  @override
  String get statusClearAfter3Days => '3 dienos';

  @override
  String get statusDndDescription => 'Pranešimų darbalaukyje negausite';

  @override
  String get statusInvisibleDescription => 'Atrodysite neprisijungę';

  @override
  String get customStatusSetTitle => 'Nustatyti pasirinktinę būseną';

  @override
  String get customStatusCurrentHint => 'Pasirinktinė būsena';

  @override
  String get customStatusClear => 'Išvalyti pasirinktinę būseną';

  @override
  String get customStatusPlaceholder => 'Kas naujo?';

  @override
  String get customStatusChooseEmoji => 'Pasirinkite jaustuką';

  @override
  String get customStatusClearAfter => 'Išvalyti po';

  @override
  String get customStatusSave => 'Išsaugoti';

  @override
  String get accountActive => 'Aktyvi paskyra';

  @override
  String get signOut => 'Atsijungti';

  @override
  String get suspendedTemporaryTitle => 'Paskyra sustabdyta';

  @override
  String get suspendedBannedTitle => 'Paskyra visam laikui sustabdyta';

  @override
  String get suspendedClosedTitle => 'Paskyra uždaryta';

  @override
  String get suspendedWhatHappened => 'Kas nutiko';

  @override
  String get suspendedWhy => 'Kodėl';

  @override
  String get suspendedHowWeDecided => 'Kaip priėmėme sprendimą';

  @override
  String get suspendedHowToAppeal => 'Kaip apskųsti sprendimą';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Mūsų komandos pastaba: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Sprendimo ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Taisyklė: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jei manote, kad suklydome, parašykite el. laišką adresu $email ir nurodykite savo naudotojo vardą.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jei manote, kad suklydome, parašykite el. laišką adresu $email iki $deadline. Nurodykite sprendimo ID ir savo naudotojo vardą. Skundai nemokami, ir kiekvieną jų peržiūri žmogus.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jei manote, kad suklydome, parašykite el. laišką adresu $email iki $deadline. Jei galite, rašykite iš paskyroje nurodyto el. pašto adreso ir nurodykite sprendimo ID. Skundai nemokami, ir kiekvieną jų peržiūri žmogus.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Norėdami paprašyti ištrinti jūsų paskyrą ir duomenis, parašykite el. laišką adresu $email iš paskyroje nurodyto adreso.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Norėdami paprašyti ištrinti jūsų paskyrą ir duomenis, parašykite el. laišką adresu $email ir nurodykite savo naudotojo vardą.';
  }

  @override
  String get suspendedBackToLogin => 'Atgal į prisijungimą';

  @override
  String get forgotPasswordTitle => 'Pamiršote slaptažodį?';

  @override
  String get forgotPasswordDescription =>
      'Įveskite savo el. pašto adresą ir atsiųsime jums nuorodą slaptažodžiui nustatyti iš naujo.';

  @override
  String get forgotPasswordSubmit => 'Siųsti atkūrimo nuorodą';

  @override
  String get forgotPasswordSentTitle => 'Patikrinkite savo el. paštą';

  @override
  String get forgotPasswordSentDescription =>
      'Atsiųsime slaptažodžio atkūrimo instrukcijas jūsų el. pašto adresu. Patikrinkite gautuosius ir sekite nuorodą, kad atkurtumėte slaptažodį.';

  @override
  String get forgotPasswordBackToLogin => 'Grįžti į prisijungimą';

  @override
  String get resetPasswordTitle => 'Nustatyti naują slaptažodį';

  @override
  String get resetPasswordDescription =>
      'Įveskite savo naują slaptažodį žemiau, kad užbaigtumėte atkūrimo procesą.';

  @override
  String get resetPasswordNewPassword => 'Naujas slaptažodis';

  @override
  String get resetPasswordConfirm => 'Patvirtinkite naują slaptažodį';

  @override
  String get resetPasswordSubmit => 'Atkurti slaptažodį';

  @override
  String get resetPasswordMismatch => 'Slaptažodžiai nesutampa.';

  @override
  String get recoverAccountTitle => 'Atkurti paskyrą';

  @override
  String get recoverAccountDescription =>
      'Įveskite savo vartotojo vardą ir atkūrimo rinkinio atkūrimo raktą, tada pasirinkite naują slaptažodį.';

  @override
  String get recoverAccountNoKit =>
      'Nėra atkūrimo rinkinio? Paprašykite šio serverio administratoriaus slaptažodžio nustatymo iš naujo nuorodos.';

  @override
  String get recoveryKitTitle => 'Tavo atkūrimo rinkinys';

  @override
  String get recoveryKitCreatedDescription =>
      'Jei pamiršite slaptažodį, šis rinkinys yra vienintelis būdas grįžti į paskyrą. Laikykite jį saugioje vietoje, pavyzdžiui, slaptažodžių tvarkyklėje arba atspausdintą kopiją.';

  @override
  String get recoveryKitReplacedDescription =>
      'Jūsų senasis atkūrimo rinkinys nebeveikia. Šį naująjį laikykite saugioje vietoje.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Jūsų slaptažodis nustatytas iš naujo. Jūsų senasis atkūrimo rinkinys nebeveikia. Laikykite šį naująjį saugioje vietoje.';

  @override
  String get recoveryKitWarning =>
      'Kiekvienas, turintis šį raktą, gali atstatyti jūsų slaptažodį. Niekada juo nesidalinkite.';

  @override
  String get recoveryKitKeyLabel => 'Pagalbos raktas';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName atkūrimo rinkinys';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Laikykite šį puslapį saugioje vietoje. Jei pamiršite slaptažodį, galėsite jį naudoti, kad vėl prisijungtumėte prie savo paskyros. Bet kas, turintis šį atkūrimo raktą, gali pakeisti jūsų slaptažodį, todėl niekada juo nesidalinkite.';

  @override
  String get recoveryKitInstanceLabel => 'Instancija';

  @override
  String get recoveryKitCreatedAtLabel => 'Sukurta';

  @override
  String get recoveryKitQrCaption =>
      'Nuskaitykite, kad atidarytumėte atkūrimo puslapį su užpildyta jūsų informacija.';

  @override
  String get recoveryKitStepsTitle => 'Kaip atkurti paskyrą';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Eikite į $recoverUrl arba nuskaitykite QR kodą.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Įveskite savo vartotojo vardą ir šį atkūrimo raktą.';

  @override
  String get recoveryKitStepPassword =>
      'Pasirinkite naują slaptažodį. Gausite naują atkūrimo rinkinį, o šis nustos veikti.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Dviejų veiksnių autentifikavimo atsarginiai kodai';

  @override
  String get recoveryKitBackupCodesNote =>
      'Kiekvienas kodas veikia vieną kartą, pakeisdamas jūsų autentifikavimo programėlę.';

  @override
  String get recoveryKitBackupCodesFailed => 'Nepavyko įkelti atsarginių kodų.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Įtraukti mano dviejų veiksnių autentifikavimo atsarginius kodus į išsaugotą vaizdą';

  @override
  String get recoveryKitCopy => 'Kopijuoti';

  @override
  String get recoveryKitCopied => 'Atkūrimo raktas nukopijuotas';

  @override
  String get recoveryKitSaveImage => 'Išsaugoti vaizdą';

  @override
  String get recoveryKitSaved => 'Atkūrimo rinkinys išsaugotas';

  @override
  String get recoveryKitSavedToPhotos =>
      'Atkūrimo rinkinys išsaugotas nuotraukose';

  @override
  String get recoveryKitSaveFailed =>
      'Nepavyko išsaugoti atkūrimo rinkinio. Bandyk dar kartą arba nukopijuok raktą.';

  @override
  String get recoveryKitAcknowledge =>
      'Atsidėjau savo atkūrimo rinkinį saugioje vietoje';

  @override
  String get recoveryKitCreateFailed =>
      'Nepavyko sukurti jūsų atkūrimo rinkinio. Vėliau galėsite jį sukurti paskyros nustatymuose.';

  @override
  String get recoveryKitSectionTitle => 'Atsarginių kopijų rinkinys';

  @override
  String get recoveryKitSectionDescription =>
      'Leidžia atkurti slaptažodį, jei jį pamiršite.';

  @override
  String get recoveryKitNone => 'Dar neturite atkūrimo rinkinio';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Sukurtas $time';
  }

  @override
  String get recoveryKitCreate => 'Sukurti atkūrimo rinkinį';

  @override
  String get recoveryKitCreateNew => 'Sukurti naują rinkinį';

  @override
  String get recoveryKitReplaceTitle => 'Sukurti naują atkūrimo rinkinį?';

  @override
  String get recoveryKitReplaceDescription =>
      'Jūsų dabartinis rinkinys nustos veikti, kai tik bus sukurtas naujas.';

  @override
  String get recoveryKitReminderTitle => 'Saugoti atkūrimo rinkinį';

  @override
  String get recoveryKitReminderBody =>
      'Jūsų paskyroje nėra el. pašto adreso. Jei pamiršite slaptažodį, atsigavimo rinkinys yra vienintelis būdas grįžti. Tai užtruks tik minutę.';

  @override
  String get registerUsernameSignInHint =>
      'Prisijunkite naudodami šį vartotojo vardą. Pasirinkite tokį, kurį atsiminsite.';

  @override
  String get registerUsernameTaken => 'Šis vartotojo vardas jau užimtas';

  @override
  String get registerUsernameAvailable => 'Šis vartotojo vardas yra laisvas';

  @override
  String get claimAccountUsernameDescription =>
      'Prisijunkite prie savo paskyros pasirinkdami vartotojo vardą ir slaptažodį. Jais prisijungsite, todėl pasirinkite tokius, kuriuos atsiminsite.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Jūsų paskyra dar nepaprašyta. Be vartotojo vardo ir slaptažodžio negalėsite prisijungti iš kitų įrenginių ir galite prarasti prieigą prie savo paskyros. Paprašykite savo paskyros dabar, kad ją apsaugotumėte.';

  @override
  String get registerTitle => 'Sukurti paskyrą';

  @override
  String get registerDisplayName => 'Rodomasis vardas (pasirinktinai)';

  @override
  String get registerDisplayNameHint => 'Kaip jus vadinti?';

  @override
  String get registerUsername => 'Naudotojo vardas (pasirinktinai)';

  @override
  String get registerUsernameHint =>
      'Palikite tuščią, kad būtų sugeneruotas atsitiktinis naudotojo vardas';

  @override
  String get registerUsernameTagHint =>
      'Bus automatiškai pridėtas 4 skaitmenų žyma, kad būtų užtikrintas unikalumas';

  @override
  String get registerDateOfBirth => 'Gimimo data';

  @override
  String get registerDateOfBirthDone => 'Atlikta';

  @override
  String get registerDateOfBirthNotSet => 'Nenustatyta';

  @override
  String get registerMonth => 'Mėnuo';

  @override
  String get registerDay => 'Diena';

  @override
  String get registerYear => 'Metai';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Sutinku su <terms>Paslaugų teikimo sąlygomis</terms> ir <privacy>Privatumo politika</privacy>',
      'terms': 'Sutinku su <terms>Paslaugų teikimo sąlygomis</terms>',
      'other': 'Sutinku su <privacy>Privatumo politika</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Sutinku, kad ši instancija netoleruoja nepriimtino turinio ar piktnaudžiaujančių naudotojų ir kad jos administratoriai gali pašalinti šias taisykles pažeidžiantį turinį ir paskyras.';

  @override
  String get registerConfirmPassword => 'Patvirtinti slaptažodį';

  @override
  String get registerSubmit => 'Sukurti paskyrą';

  @override
  String get registerHaveAccount => 'Jau turite paskyrą? ';

  @override
  String get registerPendingApproval =>
      'Jūsų paskyros užklausa laukia patvirtinimo. Prisijungti galėsite, kai administratorius ją patvirtins.';

  @override
  String get registerClosed =>
      'Registracija šiuo metu uždaryta. Norėdami sukurti paskyrą, naudokite administratoriaus suteiktą registracijos nuorodą.';

  @override
  String get passkeyNoCredentials =>
      'Nerasta jokių „passkey“ šiai programai. Vietoj to prisijunkite el. paštu ir slaptažodžiu.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Šiame įrenginyje nėra šios paskyros prieigos rakto. Naudokite įrenginį arba slaptažodžių tvarkyklę, kurioje jį išsaugojote.';

  @override
  String get passkeyDeviceNotSupported => 'Šis įrenginys nepalaiko „passkey“.';

  @override
  String get passkeyDomainNotAssociated =>
      '„Passkey“ nėra sukonfigūruoti šiai programai. Vietoj to prisijunkite el. paštu ir slaptažodžiu.';

  @override
  String get passkeyTimeout =>
      '„Passkey“ autentifikavimas baigėsi. Prašome bandyti dar kartą.';

  @override
  String get passkeyFailed =>
      'Nepavyko autentifikuoti naudojant slaptafaktą. Pabandykite dar kartą.';

  @override
  String get errorUnableToCreateAccount =>
      'Nepavyksta sukurti paskyros. Pabandykite dar kartą.';

  @override
  String get errorUnableToSignIn =>
      'Šiuo metu nepavyksta prisijungti. Pabandykite dar kartą.';

  @override
  String get errorServiceUnavailable =>
      'Ši instancija laikinai nepasiekiama. Pabandykite dar kartą po akimirkos.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Neteisingas el. paštas arba slaptažodis.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Neteisingas naudotojo vardas arba slaptažodis.';

  @override
  String get errorUnableToSendResetLink =>
      'Nepavyksta išsiųsti atstatymo nuorodos. Pabandykite dar kartą.';

  @override
  String get errorUnableToResetPassword =>
      'Nepavyksta atstatyti slaptažodžio. Pabandykite dar kartą.';

  @override
  String get embedInviteJoin => 'Prisijungti prie bendruomenės';

  @override
  String get embedInviteGoTo => 'Eiti į bendruomenę';

  @override
  String embedInviteOnline(String count) {
    return '$count prisijungę';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount narių',
      many: '$formattedCount nario',
      few: '$formattedCount nariai',
      one: '$formattedCount narys',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Nežinomas kvietimas';

  @override
  String get embedInviteUnknownSubtitle =>
      'Pabandykite paprašyti naujo kvietimo.';

  @override
  String get embedInviteUnavailable => 'Kvietimas nepasiekiamas';

  @override
  String get embedInviteJoinGroup => 'Prisijungti prie grupės';

  @override
  String get embedInviteAlreadyJoined => 'Jau prisijungta';

  @override
  String get embedInviteDisabled => 'Kvietimai išjungti';

  @override
  String get embedInvitePaused => 'Kvietimai šiai bendruomenei pristabdyti.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName aptiko galimą ataką, todėl nauji naudotojai šiuo metu negali prisijungti.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ši bendruomenė pristabdė kvietimus. Galite bandyti dar kartą vėliau.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName aptiko galimą ataką šioje bendruomenėje. Kvietimai pristabdyti, todėl nauji naudotojai šiuo metu negali prisijungti.';
  }

  @override
  String get inviteAcceptTitle => 'Jus pakvietė prisijungti';

  @override
  String get inviteAcceptJoinButton => 'Prisijungti prie bendruomenės';

  @override
  String get inviteAcceptGoToButton => 'Eiti į bendruomenę';

  @override
  String get inviteAcceptInvitesPaused => 'Kvietimai pristabdyti';

  @override
  String get inviteAcceptNotFoundTitle => 'Kvietimas negalioja';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Šis kvietimas gali būti pasibaigęs arba negaliojantis.';

  @override
  String get invalidDeepLinkTitle => 'Nepavyko atidaryti nuorodos';

  @override
  String get invalidDeepLinkDescription =>
      'Ši nuoroda gali būti neveikianti, prieinama tik naršyklėje arba jūs galite neturėti prieigos prie jos. Patikrinkite nuorodą ir bandykite dar kartą.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Eiti į pradžią';

  @override
  String get inviteAcceptJoinGroupButton => 'Prisijungti prie grupės';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Jūs buvote pakviestas prisijungti prie grupės DM per $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'kažkas';

  @override
  String get mentionUnknownChannel => 'nežinomas-kanalas';

  @override
  String get channelAccessDeniedTitle => 'Prieiga prie kanalo uždrausta';

  @override
  String get channelAccessDeniedDescription =>
      'Neturite prieigos prie kanalo, kuriame buvo išsiųsta ši žinutė.';

  @override
  String get messageJumpLinkNoAccess => 'Nėra prieigos';

  @override
  String get okay => 'Gerai';

  @override
  String get embedThemeTitle => 'Bendrinama tema';

  @override
  String get embedThemeWebOnly =>
      'Temas galima importuoti tik žiniatinklyje arba kompiuteryje.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (visam laikui $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dienų $productName',
      one: '1 diena $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count savaitės $productName',
      one: '1 savaitė $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mėnesių $productName',
      one: '1 mėnuo $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metai $productName',
      one: '1 metai $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Nuo $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Spustelėkite, kad atsiimtumėte dovaną!';

  @override
  String get embedGiftAlreadyRedeemed => 'Jau išpirkta';

  @override
  String get embedGiftClaimAccountHelp =>
      'Užregistruokite paskyrą, kad atsiimtumėte šią dovaną.';

  @override
  String get embedGiftClaim => 'Atsiimti dovaną';

  @override
  String get embedGiftClaimAccount =>
      'Norėdami išpirkti, užregistruokite paskyrą';

  @override
  String get embedGiftUnknownTitle => 'Nežinoma dovana';

  @override
  String get embedGiftUnknownSubtitle =>
      'Šis dovanos kodas neteisingas arba jau panaudotas.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Gaukite savo dovaną, kad suaktyvintumėte „$productName“ prenumeratą!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ši dovana jau atsiimta.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Šios dovanos negalima atsiimti iOS programėlėje. Ją galite atsiimti kompiuterio programėlėje.';

  @override
  String get giftAcceptMaybeLater => 'Galbūt vėliau';

  @override
  String get giftRedeemedToast => 'Dovana išpirkta!';

  @override
  String get giftRedeemInvalidTitle => 'Neteisingas dovanos kodas';

  @override
  String get giftRedeemInvalidMessage =>
      'Šis kodas neteisingas arba jau panaudotas.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Dovana jau išpirkta';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Šis kodas jau buvo panaudotas.';

  @override
  String get giftRedeemNotFoundTitle => 'Dovanos nerasta';

  @override
  String get giftRedeemNotFoundMessage => 'Šio kodo nėra.';

  @override
  String get giftRedeemFailedTitle => 'Nepavyko panaudoti dovanos';

  @override
  String get giftRedeemFailedMessage =>
      'Nepavyko išpirkti šios dovanos. Bandykite dar kartą.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Nepavyksta panaudoti šios dovanos';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      '„Visionary“ paskyros negali išpirkti „Plutonium“ dovanų. Vietoj to nukopijuokite nuorodą, kad pasidalintumėte ją su draugu.';

  @override
  String get giftCopyLink => 'Kopijuoti dovanos nuorodą';

  @override
  String get privacySettings => 'Privatumo nustatymai';

  @override
  String get privacyDirectMessages => 'Tiesioginės žinutės';

  @override
  String get privacyDirectMessagesDescription =>
      'Leisti tiesiogines žinutes iš kitų šios bendruomenės narių';

  @override
  String get privacyBotDirectMessages => 'Boto tiesioginės žinutės';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Leisti botams iš šios bendruomenės siųsti jums tiesiogines žinutes';

  @override
  String get privacyMutualDmsDisabled =>
      'Bendruomenės administratoriai išjungė tiesioginių žinučių gavimą tik iš abipusių narių šioje bendruomenėje.';

  @override
  String get communityDebug => 'Bendruomenės derinimas';

  @override
  String get copiedToClipboard => 'Nukopijuota į iškarpinę';

  @override
  String get notificationSettings => 'Pranešimų nustatymai';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Nutildyti „$guildName“';
  }

  @override
  String get notificationMuteDescription =>
      'Bendruomenės nutildymas neleidžia rodyti neskaitytų indikatorių ir pranešimų, nebent esate paminėtas';

  @override
  String get notificationCommunitySettings =>
      'Bendruomenės pranešimų nustatymai';

  @override
  String get notificationAllMessages => 'Visos žinutės';

  @override
  String get notificationOnlyMentions => 'Tik paminėjimai';

  @override
  String get notificationNothing => 'Nieko';

  @override
  String get notificationSuppressEveryone =>
      'Slėpti @everyone ir @here paminėjimus';

  @override
  String get notificationSuppressRoles =>
      'Slopinti visus vaidmenų @paminėjimus';

  @override
  String get notificationMobilePush => 'Mobiliųjų įrenginių pranešimai';

  @override
  String get notificationOverrides => 'Pranešimų perrašymai';

  @override
  String get notificationSelectChannel => 'Pasirinkite kanalą arba kategoriją';

  @override
  String get notificationOnlyAtMentions => 'Tik @paminėjimai';

  @override
  String get notificationMuteChannel => 'Nutildyti kanalą';

  @override
  String get notificationUnmuteChannel => 'Įjungti kanalo garsą';

  @override
  String get notificationUseCategoryDefault =>
      'Naudoti kategorijos numatytuosius nustatymus';

  @override
  String get notificationUseCommunityDefault =>
      'Naudoti bendruomenės numatytuosius nustatymus';

  @override
  String get notificationNoCategory => 'Be kategorijos';

  @override
  String get dmMarkAsRead => 'Pažymėti kaip perskaitytą';

  @override
  String get dmMuteConversation => 'Nutildyti DM pokalbį';

  @override
  String get dmUnmuteConversation => 'Įjungti DM pokalbio garsą';

  @override
  String get dmPinDm => 'Prisegti DM';

  @override
  String get dmUnpinDm => 'Atsegti DM';

  @override
  String get dmAlwaysShowInSidebar => 'Visada rodyti šoninėje juostoje';

  @override
  String get dmRemoveFromAlwaysShown => 'Pašalinti iš visada rodomų';

  @override
  String get dmCloseDm => 'Uždaryti tiesioginį pokalbį';

  @override
  String get dmCloseDmConfirmTitle => 'Uždaryti tiesioginį pokalbį';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Ar tikrai norite uždaryti savo DM su $username? Visada galėsite jį atidaryti vėliau.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Ištrinti savo žinutes šiame pokalbyje?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Tai visam laikui ištrins visas žinutes, kurias kada nors išsiuntėte šiame pokalbyje. Šio veiksmo anuliuoti negalima.';

  @override
  String get dmCopyChannelId => 'Kopijuoti kanalo ID';

  @override
  String get dmChannelIdCopied => 'Kanalo ID nukopijuotas';

  @override
  String get dmCopyUserId => 'Kopijuoti naudotojo ID';

  @override
  String get dmUserIdCopied => 'Naudotojo ID nukopijuotas';

  @override
  String get dmViewProfile => 'Peržiūrėti profilį';

  @override
  String get dmVoiceCall => 'Pradėti balso skambutį';

  @override
  String get incomingVoiceCallTitle => 'Gaunamas balso skambutis';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Priimti';

  @override
  String get incomingVoiceCallDecline => 'Atmesti';

  @override
  String get incomingVoiceCallLabel => 'Gaunamas skambutis';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignoruoti';

  @override
  String get directVoiceCallNotEligible =>
      'Šio skambučio šiuo metu negalima pradėti. Pabandykite dar kartą po akimirkos.';

  @override
  String get voiceJoinCallFailed =>
      'Nepavyko prisijungti prie šio skambučio. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nepavyko prisijungti prie šio skambučio. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nepavyko atnaujinti šio skambučio serveryje. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get dmAddNote => 'Pridėti pastabą';

  @override
  String get dmEditGroup => 'Redaguoti grupę';

  @override
  String get dmInviteToCommunity => 'Kviesti į bendruomenę';

  @override
  String get dmBlock => 'Blokuoti';

  @override
  String get dmLeaveGroup => 'Palikti grupę';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Išsiųstas kvietimas prisijungti prie bendruomenės „$communityName“';
  }

  @override
  String get dmInviteSendFailed =>
      'Nepavyko išsiųsti kvietimo. Bandykite dar kartą.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count narių',
      many: '$count nario',
      few: '$count nariai',
      one: '$count narys',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => '15 minučių';

  @override
  String get dmMuteFor30Min => '30 minučių';

  @override
  String get dmMuteFor1Hour => '1 valandą';

  @override
  String get dmMuteFor3Hours => '3 valandas';

  @override
  String get dmMuteFor4Hours => '4 valandas';

  @override
  String get dmMuteFor8Hours => '8 valandas';

  @override
  String get dmMuteFor24Hours => '24 valandas';

  @override
  String get dmMuteFor3Days => '3 dienas';

  @override
  String get dmMuteForever => 'Kol vėl įjungsiu';

  @override
  String get dmPinGroupDm => 'Prisegti grupės DM';

  @override
  String get dmUnpinGroupDm => 'Atsegti grupės DM';

  @override
  String get dmUnnamedGroup => 'Grupė be pavadinimo';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName grupė';
  }

  @override
  String get dmChangeFriendNickname => 'Pakeisti draugo slapyvardį';

  @override
  String get dmRemoveFriend => 'Pašalinti draugą';

  @override
  String get dmAddFriend => 'Pridėti draugą';

  @override
  String get dmAcceptFriendRequest => 'Priimti draugystės užklausą';

  @override
  String get dmIgnoreFriendRequest => 'Nepaisyti draugystės užklausos';

  @override
  String get dmFriendRequestSent => 'Draugystės užklausa išsiųsta';

  @override
  String get dmUnblock => 'Atblokuoti';

  @override
  String get dmDebugUser => 'Derinti naudotoją';

  @override
  String get dmDebugChannel => 'Derinti kanalą';

  @override
  String get dmDebugCategory => 'Derinimo kategorija';

  @override
  String get dmPinned => 'Prisegtas DM';

  @override
  String get dmUnpinned => 'DM atsegtas';

  @override
  String get dmMuted => 'Nutildytas DM';

  @override
  String get dmUnmuted => 'Nutilimas DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Pašalinti draugą';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Ar tikrai norite pašalinti $username kaip draugą?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blokuoti naudotoją';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Ar tikrai norite blokuoti $username? Jis negalės jums rašyti žinučių ar siųsti draugystės užklausų.';
  }

  @override
  String get dmFriendRequestSentToast => 'Draugystės užklausa išsiųsta';

  @override
  String get dmAddFriends => 'Pridėti draugų';

  @override
  String get addFriendSheetTitle => 'Pridėti draugą';

  @override
  String get addFriendUsernameLabel => 'Draugo naudotojo vardas';

  @override
  String get addFriendSendRequest => 'Siųsti užklausą';

  @override
  String get addFriendNoUserFound => 'Naudotojo tokiu vardu nerasta.';

  @override
  String get addFriendInvalidUsername =>
      'Įveskite galiojantį vartotojo vardą (Vartotojo vardas#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Draugystės užklausa išsiųsta';

  @override
  String get addFriendClaimTitle => 'Užregistruokite paskyrą';

  @override
  String get addFriendClaimDescription =>
      'Norėdami siųsti draugystės užklausas, užregistruokite paskyrą.';

  @override
  String get addFriendVerifyTitle => 'Patvirtinkite savo el. paštą';

  @override
  String get addFriendVerifyDescription =>
      'Prieš siųsdami draugystės užklausas turite patvirtinti savo el. pašto adresą.';

  @override
  String get addFriendVerifyEmail => 'Patvirtinti el. paštą';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Gaunamos draugystės užklausos ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Išsiųstos draugystės užklausos ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Gauta draugystės užklausa';

  @override
  String get addFriendOutgoingStatus => 'Draugystės užklausa išsiųsta';

  @override
  String get addFriendViewProfile => 'Peržiūrėti profilį';

  @override
  String get addFriendAccept => 'Priimti';

  @override
  String get addFriendIgnore => 'Ignoruoti';

  @override
  String get addFriendAcceptTitle => 'Priimti draugystės užklausą';

  @override
  String get addFriendIgnoreTitle => 'Nepaisyti draugystės užklausos';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Priimti draugystės užklausą iš $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Nepaisyti $displayName draugystės užklausos?';
  }

  @override
  String get addFriendCancelRequest => 'Atšaukti užklausą';

  @override
  String get addFriendCancelRequestFailed =>
      'Nepavyko atšaukti draugystės užklausos. Bandykite dar kartą.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Šiuo metu jie nepriima draugystės užklausų.';

  @override
  String get addFriendUnblockFirst =>
      'Pirmiausia atblokuokite juos, kad galėtumėte išsiųsti draugystės užklausą.';

  @override
  String get addFriendCannotSendToSelf =>
      'Negalite siųsti draugystės užklausos sau.';

  @override
  String get addFriendAlreadyFriends =>
      'Jūs jau draugaujate su šiuo naudotoju.';

  @override
  String get addFriendClaimToSend =>
      'Užbaikite registraciją, kad galėtumėte siųsti draugystės užklausas.';

  @override
  String get addFriendVerifyToSend =>
      'Prieš siųsdami draugystės užklausas, patvirtinkite savo el. pašto adresą.';

  @override
  String get addFriendFriendsListFull =>
      'Jūsų arba to naudotojo draugų sąrašas pilnas. Pašalinkite ką nors ir bandykite dar kartą.';

  @override
  String get addFriendSendFailedTitle =>
      'Nepavyko išsiųsti draugystės užklausos';

  @override
  String get addFriendSendFailedMessage =>
      'Nepavyko išsiųsti draugystės užklausos. Bandykite dar kartą.';

  @override
  String get userTagBot => 'BOTAS';

  @override
  String get userTagSystem => 'Sistema';

  @override
  String get userTagOp => 'AUT';

  @override
  String get emojiSearchPlaceholder => 'Raskite savo svajonių jaustuką';

  @override
  String get emojiSearchEmpty => 'Nėra jaustukų, atitinkančių jūsų paiešką';

  @override
  String get emojiAutocompleteDefaultLabel => 'Numatytasis jaustukas';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Tai numatytasis „$productName\" jaustukas.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Ši piktograma yra iš šios bendruomenės. Galite ja naudotis visur.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Tai pasirinktinis jaustukas iš bendruomenės.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Tai pasirinktinis jaustukas iš bendruomenės. Norėdami naudoti šį jaustuką, paprašykite autoriaus pakvietimo.';

  @override
  String get emojiInfoFromHeader => 'Šią emodži paimta iš';

  @override
  String get emojiInfoDiscoverableCommunity => 'Įtraukta į skiltį „Naršyti“';

  @override
  String get emojiInfoPrivateCommunity => 'Privati bendruomenė';

  @override
  String get emojiInfoVerifiedCommunity => 'Patvirtinta bendruomenė';

  @override
  String get emojiFrequentlyUsed => 'Dažnai naudojami';

  @override
  String get emojiTabGifs => 'GIF\'ai';

  @override
  String get emojiTabStickers => 'Lipdukai';

  @override
  String get emojiTabEmojis => 'Jaustukai';

  @override
  String get gifPickerSearch => 'Ieškoti GIF';

  @override
  String get gifPickerSearchKlipy => 'Ieškoti Klipy';

  @override
  String get gifPickerSearchTenor => 'Ieškoti Tenor';

  @override
  String get gifPickerFavorites => 'Mėgstamiausi';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Kol kas nėra mėgstamiausių GIF';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Populiarūs GIF';

  @override
  String get gifPickerNoResultsTitle => 'Nėra paieškos rezultatų';

  @override
  String get gifPickerNoResultsDescription => 'Bandyti kitą paieškos terminą';

  @override
  String get gifPickerLoadFailedTitle => 'Nepavyko įkelti GIF';

  @override
  String get gifPickerLoadFailedBody =>
      'Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get emojiCategoryPeople => 'Žmonės';

  @override
  String get emojiCategoryNature => 'Gamta';

  @override
  String get emojiCategoryFood => 'Maistas ir gėrimai';

  @override
  String get emojiCategoryActivity => 'Veiklos';

  @override
  String get emojiCategoryTravel => 'Kelionės ir vietos';

  @override
  String get emojiCategoryObjects => 'Objektai';

  @override
  String get emojiCategorySymbols => 'Simboliai';

  @override
  String get emojiCategoryFlags => 'Vėliavos';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Atrakinkite $emojiCount iš $communityCount su Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Daugiau nerodyti';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasirinktiniai jaustukai',
      one: '1 pasirinktinis jaustukas',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bendruomenės',
      one: '1 bendruomenė',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Raskite tobulą lipduką';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Nėra prieinamų lipdukų';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Prisijunkite prie bendruomenės su lipdukais, kad galėtumėte juos naudoti čia.';

  @override
  String get stickerPickerEmptyHereTitle => 'Nėra prieinamų lipdukų';

  @override
  String get stickerPickerEmptyHereBody =>
      'Šiame pokalbyje lipdukų naudoti negalima.';

  @override
  String get stickerPickerNoResultsTitle => 'Lipdukų nerasta';

  @override
  String get stickerPickerNoResultsBody => 'Pabandykite kitą paieškos žodį.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Atrakinkite $stickerCount iš $communityCount su Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lipdukų',
      many: '$count lipduko',
      few: '$count lipdukus',
      one: '$count lipduką',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Įspėjimas apie išorinę nuorodą';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Ketinate palikti „$productName“';
  }

  @override
  String get externalLinkWarningDescription =>
      'Išoriniai saitai gali būti pavojingi. Būkite atsargūs.';

  @override
  String get externalLinkWarningDestinationUrl => 'Paskirties URL:';

  @override
  String get externalLinksSectionTitle => 'Išoriniai saitai';

  @override
  String get externalLinksSectionDescription =>
      'Konfigūruokite, kaip elgtis su išorinių saitų įspėjimais.';

  @override
  String get externalLinkWarningTrustPrefix => 'Visada pasitikėti ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — kitą kartą praleisti šį įspėjimą';

  @override
  String get externalLinkVisitSite => 'Apsilankyti svetainėje';

  @override
  String get externalLinkTrustAllLabel =>
      'Pasitikėti visomis išorinėmis nuorodomis';

  @override
  String get externalLinkStripTrackingLabel =>
      'Pašalinti sekimo parametrus iš URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automatiškai pašalinti sekimo parametrus (pvz., utm_source, fbclid, gclid) iš URL nuorodų jūsų siunčiamose žinutėse. Išvalo nuorodą prieš jai pasiekiant kitus.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Pasitikėti visomis išorinėmis nuorodomis?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Visos išorinės nuorodos bus laikomos patikimomis ir įspėjimas nebebus rodomas nė vienam domenui. Esami patikimi domenai bus pakeisti. Tai mažiau saugu.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Pasitikėti visais';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Nebepasitikėti visomis nuorodomis?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Išorinių nuorodų įspėjimai vėl bus rodomi. Patikimus domenus reikės pridėti atskirai.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Išjungti „Pasitikėti visais“';

  @override
  String get externalLinkTrustedAllDescription =>
      'Visos išorinės nuorodos yra patikimos. Įspėjimai nebus rodomi.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Jūs turite $count patikimų domenų. Pridėkite daugiau pažymėdami langelį lankydamiesi išorinėse nuorodose.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Kai įjungta, nebus rodomi jokie išorinių nuorodų įspėjimai. Tai mažiau saugu.';

  @override
  String get imageFileTooLarge =>
      'Vaizdo failas yra per didelis. Pasirinkite failą, mažesnį nei 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animuoti avatarai reikalauja Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animuoti baneriai reikalauja Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animuoti AVIF nepalaikomi';

  @override
  String get animatedAvifNotSupportedBody =>
      'Animuotų AVIF failų karpymas ir sukimas dar nepalaikomas. Jei tęsite, jis bus įkeltas originalo forma.';

  @override
  String get uploadAsIs => 'Įkelti kaip yra';

  @override
  String get croppingAnimatedNotSupported =>
      'Animuotų vaizdų karpymas dar nepalaikomas. Bus naudojamas originalus įkeltas failas.';

  @override
  String get cropAvatar => 'Apkarpyti avatarą';

  @override
  String get cropBanner => 'Apkarpyti reklamjuostę';

  @override
  String get skip => 'Praleisti';

  @override
  String get crop => 'Apkarpyti';

  @override
  String get cropTouchHint =>
      'Suimkite pirštais, kad priartintumėte, vilkite, kad perkeltumėte';

  @override
  String get cropMouseHint =>
      'Vilkite kampus, kad pakeistumėte dydį, vilkite viduje, kad perkeltumėte';

  @override
  String get changeYourFluxerTag => 'Pakeisti naudotojo vardą';

  @override
  String get fluxerTagDescriptionBase =>
      'Naudotojo vardą gali sudaryti tik raidės (a-z, A-Z), skaičiai (0-9) ir apatiniai brūkšniai. Naudotojų varduose didžiosios ir mažosios raidės neskiriamos.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Vartotojo varduose gali būti tik raidės (a-z, A-Z), skaičiai (0-9) ir apatiniai brūkšneliai. Vartotojo vardai neatmeta didžiųjų ir mažųjų raidžių skirtumo. Galite pasirinkti bet kurį galimą 4 skaitmenų žymą nuo #0000 iki #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Vartotojo varduose gali būti tik raidės (a-z, A-Z), skaičiai (0-9) ir apatiniai brūkšneliai. Vartotojo vardai neatmeta didžiųjų ir mažųjų raidžių skirtumo. Galite pasirinkti bet kurį galimą 4 skaitmenų žymą nuo #0001 iki #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Nuo $min iki $max simbolių';
  }

  @override
  String get validationAllowedChars =>
      'Tik raidės (a-z, A-Z), skaitmenys (0-9) ir apatiniai brūkšniai (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Naudotojo vardas jau užimtas';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Vartotojo vardas $username#$discriminator jau užimtas. Tęsiant jūsų diskriminatorius bus automatiškai perskirstytas.';
  }

  @override
  String get customTagIsTemporary => 'Pasirinktinė žyma yra laikina';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Jūsų pasirinktinė 4 skaitmenų žyma yra prieinama tik tol, kol aktyvi jūsų Plutonium prenumerata. Kai jūsų prenumerata baigsis $date, jūsų žyma po 3 dienų malonės periodo grįš prie atsitiktinai priskirto numerio.';
  }

  @override
  String get customTagTemporaryBody =>
      'Jūsų pasirinktinė 4 skaitmenų žyma yra prieinama tik tol, kol aktyvi jūsų Plutonium prenumerata. Kai jūsų prenumerata baigsis, jūsų žyma po 3 dienų malonės periodo grįš prie atsitiktinai priskirto numerio.';

  @override
  String get iUnderstandContinue => 'Suprantu, tęsti';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jei išsaugosite šį Vartotojo vardas, jūsų pasirinktinė 4 skaitmenų žyma grįš prie atsitiktinio numerio pasibaigus jūsų Plutonium prenumeratai. Jei jūsų prenumerata nebus atnaujinta, turėsite 3 dienų malonės periodą prieš žymos pakeitimą.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Jūsų pasirinktinė 4 skaitmenų žyma (#$discriminator) yra aktyvi, kol aktyvi jūsų Plutonium prenumerata. Jei jūsų prenumerata baigsis arba nebus atnaujinta po 3 dienų malonės periodo, jūsų žyma grįš prie atsitiktinio numerio.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Pritaikykite savo 4 skaitmenų žymą arba išlaikykite ją keisdami vartotojo vardą';

  @override
  String get fluxerTagUpdated => 'Naudotojo vardas atnaujintas';

  @override
  String get fluxerTagUpdateFailed =>
      'Nepavyko atnaujinti Vartotojo vardas. Pabandykite dar kartą.';

  @override
  String get continueAction => 'Tęsti';

  @override
  String get profileCustomizationTitle => 'Profilio tinkinimas';

  @override
  String get profileCustomizationDescription =>
      'Redaguokite profilio išvaizdą ir matykite tiesioginę peržiūrą';

  @override
  String get usernameLabel => 'Naudotojo vardas';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Užregistruokite paskyrą, kad galėtumėte pakeisti naudotojo vardą';

  @override
  String get changeFluxerTag => 'Keisti naudotojo vardą';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Tinkinkite savo 4 skaitmenų žymą (#$discriminator) su Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Pakeiskite savo vartotojo vardą ir 4 skaitmenų žymą';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Jūsų pasirinktinė žyma (#$discriminator) yra susieta su jūsų Plutonium prenumerata ir grįš prie atsitiktinės žymos, jei ji baigsis.';
  }

  @override
  String get displayNameLabel => 'Rodomasis vardas';

  @override
  String get pronounsLabel => 'Įvardžiai';

  @override
  String get avatarLabel => 'Avataras';

  @override
  String get changeAvatar => 'Keisti avatarą';

  @override
  String get removeAvatar => 'Pašalinti avatarą';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Daugiausiai 10MB. Rekomenduojama: 512×512px';

  @override
  String get bannerLabel => 'Reklamjuostė';

  @override
  String get changeBanner => 'Keisti reklamjuostę';

  @override
  String get removeBanner => 'Pašalinti reklamjuostę';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Daugiausiai 10MB. Minimalus: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Akcento spalva';

  @override
  String get accentColorDescription =>
      'Tinkina profilio kraštinės ir reklamjuostės spalvą';

  @override
  String get aboutMeLabel => 'Apie mane';

  @override
  String get aboutMeHelperText =>
      'Galite naudoti nuorodas, jaustukus ir „Markdown“ formatavimą.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Jaustukai';

  @override
  String get profileBadgesSettingsTitle => 'Ženkleliai';

  @override
  String get profileBadgesSettingsDescription =>
      'Pasirinkite, kuriuos ženklelius kiti mato jūsų profilyje.';

  @override
  String get profileBadgesSettingsEmpty => 'Kol kas neturite ženklelių.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Nepavyko įkelti jūsų ženklelių.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Rodyti $badgeLabel jūsų profilyje';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Rodyti visus ženklelius';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dar +$count ženklelių, rodyti visus',
      many: 'Dar +$count ženklelio, rodyti visus',
      few: 'Dar +$count ženkleliai, rodyti visus',
      one: 'Dar +$count ženklelis, rodyti visus',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Rodoma tik tada, kai jūsų „Visionary“ ženklelis matomas ir nerodomas kaip prenumerata.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium ženkliuko privatumas';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Valdykite, kaip jūsų Plutonium ženkliukas rodomas kitiems';

  @override
  String get hidePlutoniumBadgeLabel => 'Visai paslėpti Plutonium ženkliuką';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Visiškai paslėpkite savo Plutonium ženkliuką nuo kitų vartotojų';

  @override
  String get hidePlutoniumPurchaseDate => 'Paslėpti Plutonium pirkimo datą';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Paslėpti Plutonium pirkimo datą ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Pašalinkite savo Plutonium pirkimo datą iš ženkliuko';

  @override
  String get maskVisionaryAsSubscription =>
      'Rodyti „Visionary“ kaip prenumeratą';

  @override
  String get maskVisionaryDescription =>
      'Rodyti „Visionary“ kaip įprastą prenumeratą';

  @override
  String get hideVisionaryIdBadge => 'Slėpti Visionary ID ženklelį';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Paslėpti Visionary ID ženkliuką (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Pašalinti Visionary ID ženklelį';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass nuo $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Rodyti ženklelį mano profilyje';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Slėpti, kada gavote $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Slėpti, kiek turite Operator Pass leidimų';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Daugiausiai 10MB. Rekomenduojama: 512×512px. Animaciniams avatarams (GIF) reikia Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Tinkinkite savo profilį su statiniu arba animuotu banerio paveikslėliu, kad jis išsiskirtų.';

  @override
  String get getPlutonium => 'Gauti Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Šioje programėlės versijoje Plutonium įsigyti negalima.';

  @override
  String get profilePreviewLabel => 'Peržiūra';

  @override
  String get profilePreviewMessage => 'Žinutė';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName narys nuo';
  }

  @override
  String get unclaimedAccountTitle => 'Neužregistruota paskyra';

  @override
  String get unclaimedAccountDescription =>
      'Jūsų paskyra dar nepareikalauta. Be el. pašto ir slaptažodžio galite prarasti prieigą. Pareikalaukite savo paskyros dabar, kad ją apsaugotumėte.';

  @override
  String get claimAccount => 'Užregistruoti paskyrą';

  @override
  String get profileTypeLabel => 'Profilio tipas';

  @override
  String get profileTypeGlobal => 'Visuotinis profilis';

  @override
  String get profileTypeGuildDescription =>
      'Redaguojate savo profilio nustatymus šiai bendruomenei. Šis profilis bus matomas tik šioje bendruomenėje ir pakeis jūsų visuotinį profilį.';

  @override
  String get communityNicknameLabel => 'Bendruomenės slapyvardis';

  @override
  String get perGuildPremiumUpsellText =>
      'Norint tinkinti reklamjuostę, akcento spalvą ir skiltį „Apie mane“ atskiroms bendruomenėms, reikalinga Plutonium prenumerata. Bendruomenės slapyvardis, avataras ir įvardžiai nemokami visiems. Animuotiems avatarams reikalinga Plutonium prenumerata.';

  @override
  String get avatarModeInherit => 'Naudoti visuotinį profilį';

  @override
  String get avatarModeCustom => 'Naudoti pasirinktinį paveikslėlį';

  @override
  String get avatarModeUnset => 'Nerodyti';

  @override
  String get profileSavedToast => 'Profilis atnaujintas';

  @override
  String get sudoTitle => 'Patvirtinkite savo tapatybę';

  @override
  String get sudoDescription =>
      'Šis veiksmas reikalauja patvirtinimo, kad būtų galima tęsti.';

  @override
  String get sudoAuthenticatorCode => 'Autentifikatoriaus kodas';

  @override
  String get sudoMethodPassword => 'Slaptažodis';

  @override
  String get sudoMethodTotp => 'Autentifikatorius';

  @override
  String get sudoVerificationFailed =>
      'Patvirtinimas nepavyko. Bandykite dar kartą.';

  @override
  String get sudoWrongPassword =>
      'Slaptažodis neteisingas. Bandykite dar kartą.';

  @override
  String get sudoEmailCodeSend => 'Atsiųsti kodą el. paštu';

  @override
  String get sudoEmailCodeSent =>
      'Atsiuntėme 6 skaitmenų kodą į jūsų el. pašto adresą.';

  @override
  String get sudoEmailCodeLabel => 'Kodas iš el. laiško';

  @override
  String get sudoEmailCodeResend => 'Siųsti naują kodą';

  @override
  String get sudoSsoReauthHint =>
      'Prisijunkite dar kartą, kad patvirtintumėte, jog tai jūs.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Prisijunkite dar kartą';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Prisijungti per $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Prisijungei prie kitos paskyros. Prisijunk paskyra, kurią naudoji čia.';

  @override
  String get sudoPasskeyUnavailable =>
      'Šios instancijos prieigos raktai šioje programėlėje neveikia. Naudokite autentifikavimo programėlę ar atsarginį kodą arba patvirtinkite žiniatinklyje.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Paskyra';

  @override
  String get securityAccountDescription =>
      'Tvarkykite savo el. paštą, slaptažodį ir paskyros nustatymus';

  @override
  String get securitySectionTitle => 'Sauga';

  @override
  String get securitySectionDescription =>
      'Apsaugokite savo paskyrą dviejų veiksnių autentifikavimu ir slaptažodžių tvarkytuvais';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Apsaugokite savo paskyrą dviejų veiksnių autentifikavimu';

  @override
  String get securityLoginEmailSectionTitle => 'El. pašto nustatymai';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Tvarkykite el. pašto adresą, kurį naudojate prisijungdami prie $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'El. pašto adresas';

  @override
  String get securityLoginNoEmailSet => 'El. pašto adresas nenustatytas';

  @override
  String get securityLoginChangeEmail => 'Keisti el. paštą';

  @override
  String get securityLoginAddEmail => 'Pridėti el. paštą';

  @override
  String get securityLoginReveal => 'Atskleisti';

  @override
  String get securityLoginHide => 'Slėpti';

  @override
  String get securityLoginPasswordSectionTitle => 'Slaptažodis';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Pakeiskite savo slaptažodį, kad jūsų paskyra būtų saugi';

  @override
  String get securityLoginCurrentPasswordLabel => 'Dabartinis slaptažodis';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Paskutinį kartą pakeista: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Paskutinį kartą pakeista: Niekada';

  @override
  String get securityLoginNoPasswordSet => 'Slaptažodis nenustatytas';

  @override
  String get securityLoginChangePassword => 'Keisti slaptažodį';

  @override
  String get securityLoginSetPassword => 'Nustatyti slaptažodį';

  @override
  String get passwordChangeTitle => 'Keisti slaptažodį';

  @override
  String get passwordChangeIntroDescription =>
      'Prieš keičiant slaptažodį, atsiųsime patvirtinimo kodą į jūsų el. pašto adresą, kad patvirtintume jūsų tapatybę.';

  @override
  String get passwordChangeStart => 'Pradėti';

  @override
  String get passwordChangeVerifyTitle => 'Patvirtinkite savo el. paštą';

  @override
  String get passwordChangeVerifyDescription =>
      'Įveskite patvirtinimo kodą, išsiųstą į jūsų el. pašto adresą.';

  @override
  String get passwordChangeVerificationCode => 'Patvirtinimo kodas';

  @override
  String get passwordChangeVerify => 'Patvirtinti';

  @override
  String get passwordChangeNewPasswordTitle => 'Nustatyti naują slaptažodį';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Įveskite savo naują slaptažodį žemiau.';

  @override
  String get passwordChangeNewPassword => 'Naujas slaptažodis';

  @override
  String get passwordChangeConfirmPassword => 'Patvirtinkite naują slaptažodį';

  @override
  String get passwordChangeSubmit => 'Keisti slaptažodį';

  @override
  String get passwordChangeSuccess => 'Slaptažodis pakeistas';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Slaptažodžiai nesutampa';

  @override
  String get passwordChangeInvalidCode => 'Neteisingas arba pasibaigęs kodas';

  @override
  String get emailChangeTitle => 'Keisti el. paštą';

  @override
  String get emailChangeIntroDescription =>
      'Prieš keičiant el. pašto adresą, atsiųsime patvirtinimo kodus jūsų tapatybei patikrinti.';

  @override
  String get emailChangeStart => 'Pradėti';

  @override
  String get emailChangeVerifyOriginalTitle =>
      'Patvirtinti dabartinį el. paštą';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Įveskite patvirtinimo kodą, išsiųstą į jūsų dabartinį el. pašto adresą.';

  @override
  String get emailChangeNewEmailTitle => 'Įveskite naują el. pašto adresą';

  @override
  String get emailChangeNewEmailDescription =>
      'Įveskite naują el. pašto adresą, kurį norėtumėte naudoti.';

  @override
  String get emailChangeNewEmailLabel => 'Naujas el. paštas';

  @override
  String get emailChangeNewEmailSubmit => 'Siųsti patvirtinimo kodą';

  @override
  String get emailChangeVerifyNewTitle => 'Patvirtinti naują el. paštą';

  @override
  String get emailChangeVerifyNewDescription =>
      'Įveskite patvirtinimo kodą, išsiųstą į jūsų naują el. pašto adresą.';

  @override
  String get emailChangeSuccess => 'El. paštas pakeistas';

  @override
  String get emailChangeInvalidCode => 'Neteisingas arba pasibaigęs kodas';

  @override
  String get resend => 'Siųsti iš naujo';

  @override
  String resendCountdown(int seconds) {
    return 'Siųsti iš naujo (${seconds}s)';
  }

  @override
  String get verificationCode => 'Patvirtinimo kodas';

  @override
  String get verify => 'Patvirtinti';

  @override
  String get enable => 'Įjungti';

  @override
  String get disable => 'Išjungti';

  @override
  String get delete => 'Panaikinti';

  @override
  String get save => 'Išsaugoti';

  @override
  String get securityTfaSectionTitle => 'Dviejų veiksnių autentifikavimas';

  @override
  String get securityTfaSectionDescription =>
      'Pridėkite papildomą saugumo lygį savo paskyrai';

  @override
  String get securityTfaAuthenticatorApp => 'Autentifikavimo programa';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Dviejų veiksnių autentifikavimas įjungtas';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Naudokite autentifikavimo programėlę dviejų veiksnių autentifikavimo kodams generuoti';

  @override
  String get securityTfaBackupCodes => 'Atsarginiai kodai';

  @override
  String get securityTfaBackupCodesDescription =>
      'Peržiūrėkite ir tvarkykite atsarginius paskyros atkūrimo kodus';

  @override
  String get securityTfaViewCodes => 'Peržiūrėti kodus';

  @override
  String get securityPasskeysSectionTitle => 'Prieigos raktai';

  @override
  String get securityPasskeysSectionDescription =>
      'Naudokite passkeys prisijungimui be slaptažodžio ir dviejų veiksnių autentifikacijai';

  @override
  String get securityPasskeysRegistered => 'Registruoti prieigos raktai';

  @override
  String get securityPasskeysNone => 'Nėra užregistruotų passkeys';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passkeys',
      one: 'passkey',
    );
    return '$_temp0 užregistruota ($count) (daugiausia 10)';
  }

  @override
  String get securityPasskeysAdd => 'Pridėti prieigos raktą';

  @override
  String securityPasskeysAdded(String date) {
    return 'Pridėta: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Paskutinį kartą naudota: $date';
  }

  @override
  String get securityPasskeysRename => 'Pervadinti';

  @override
  String get securityPasskeysDeleteTitle => 'Ištrinti prieigos raktą';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Ar tikrai norite panaikinti passkey „$name“?';
  }

  @override
  String get securityPasskeyNameTitle => 'Pavadinkite prieigos raktą';

  @override
  String get securityPasskeyNameLabel => 'Prieigos rakto pavadinimas';

  @override
  String get securityPasskeyNameHint =>
      'pvz., YubiKey, iPhone, darbinis kompiuteris';

  @override
  String get securityClaimTitle => 'Saugos funkcijos';

  @override
  String get securityClaimDescription =>
      'Užregistruokite paskyrą, kad galėtumėte naudotis saugos funkcijomis, pvz., dviejų veiksnių autentifikavimu ir prieigos raktais.';

  @override
  String get securityVerifyEmailRequired =>
      'Turite patvirtinti savo el. pašto adresą, kad galėtumėte nustatyti dviejų veiksnių autentifikavimą arba slaptažodžių raktus.';

  @override
  String get totpEnableTitle => 'Nustatyti autentifikavimo programėlę';

  @override
  String get totpEnableDescription =>
      'Nuskaitykite QR kodą savo autentifikavimo programėle, kad sukurtumėte kodus dviejų veiksnių autentifikavimui.';

  @override
  String get totpEnableCodeLabel => 'Kodas';

  @override
  String get totpEnableCodeHint =>
      'Įveskite 6 skaitmenų kodą iš savo autentifikavimo programėlės';

  @override
  String get totpEnableSuccess => 'Dviejų veiksnių autentifikavimas įjungtas';

  @override
  String get totpDisableTitle => 'Pašalinti autentifikavimo programėlę';

  @override
  String get totpDisableDescription =>
      'Įveskite 6 skaitmenų kodą iš savo autentifikavimo programėlės, kad išjungtumėte dviejų veiksnių autentifikavimą.';

  @override
  String get totpDisableSuccess => 'Dviejų veiksnių autentifikavimas išjungtas';

  @override
  String get backupCodesTitle => 'Atsarginiai kodai';

  @override
  String get backupCodesWarning =>
      'Jei prarasite prieigą prie savo autentifikavimo programėlės ir neturėsite šių kodų, jūsų paskyra bus visam laikui užblokuota. Atsisiųskite arba nukopijuokite juos dabar ir saugiai laikykite.';

  @override
  String get backupCodesCopy => 'Kopijuoti';

  @override
  String get backupCodesCopied => 'Atsarginiai kodai nukopijuoti į iškarpinę';

  @override
  String get backupCodesAcknowledge =>
      'Atsisiunčiau arba nukopijavau savo atsarginius kodus ir saugiai juos laikau.';

  @override
  String get backupCodesDone => 'Atlikta';

  @override
  String get dangerZoneSectionTitle => 'Pavojinga zona';

  @override
  String get dangerZoneSectionDescription =>
      'Neatšaukiami ir destruktyvūs veiksmai';

  @override
  String get dangerZoneDisableTitle => 'Išjungti paskyrą';

  @override
  String get dangerZoneDisableDescription =>
      'Laikinai išjungti paskyrą. Vėliau galėsite ją vėl suaktyvinti prisijungę.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Ištrinkite savo paskyrą ir asmens duomenis. Taip pat galite ištrinti savo žinutes.';

  @override
  String get dangerZoneDeleteIntro =>
      'Jūsų paskyra, profilis ir asmens duomenys ištrinami. Žinutės, kurių neištrinsite, liks ten, kur jas išsiuntėte, be jūsų vardo ar profilio.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Taip pat ištrinti mano žinutes';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Kartu su paskyra ištrinamos visos žinutės, kurias išsiuntėte DM, grupės DM ir bendruomenėse.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Jei norite išsaugoti savo duomenų kopiją, pirmiausia paprašykite eksporto skiltyje $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Ištrinti po 14 dienų';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Ištrynimą galite atšaukti prisijungę per šias 14 dienų.';

  @override
  String get dangerZoneDeleteSchedule => 'Suplanuoti ištrynimą';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Jūsų paskyra ištrinama pasibaigus šios instancijos laukimo laikotarpiui. Jei prisijungsite iki tol, ištrynimas bus atšauktas.';

  @override
  String get dangerZoneDeleteNow => 'Ištrinti dabar';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Ištrinti paskyrą dabar?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Jūsų paskyra ištrinama iš karto ir jos atkurti nebus galima.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Jūsų Plutonium prenumeratą apmokestina Apple. Ištrynus paskyrą, ji neatšaukiama, todėl pirmiausia ją atšaukite App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Jūsų Plutonium prenumeratą apmokestina Google Play. Ištrynus paskyrą, ji neatšaukiama, todėl pirmiausia ją atšaukite Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Išjungus paskyrą, būsite atsijungę iš visų sesijų. Bet kuriuo metu galėsite vėl aktyvuoti paskyrą prisijungę.';

  @override
  String get dangerZoneDeleteTitle => 'Ištrinti paskyrą';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Negalima ištrinti paskyros';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Esate šių bendruomenių savininkas. Prieš ištrindami paskyrą, kiekvieną jų ištrinkite arba perduokite kitam nariui.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Bakstelėkite bendruomenę, kad atidarytumėte jos nustatymus. „Ištrinti bendruomenę“ yra apačioje. Norėdami ją perduoti, atidarykite „Nariai“, bakstelėkite narį, jo profilyje bakstelėkite tris taškus ir pasirinkite „Perduoti nuosavybę“.';

  @override
  String get claimAccountTitle => 'Užregistruokite paskyrą';

  @override
  String get claimAccountDescription =>
      'Užregistruokite paskyrą pridėdami el. pašto adresą ir slaptažodį. Prieš baigiant atsiųsime patvirtinimo kodą jūsų el. pašto adresui patvirtinti.';

  @override
  String get claimAccountEmailLabel => 'El. paštas';

  @override
  String get claimAccountPasswordLabel => 'Slaptažodis';

  @override
  String get claimAccountSendCode => 'Siųsti kodą';

  @override
  String get claimAccountVerifyDescription =>
      'Įveskite kodą, kurį išsiuntėme jūsų el. paštu, kad jį patvirtintumėte. Jūsų slaptažodis bus nustatytas, kai kodas bus patvirtintas.';

  @override
  String get claimAccountSuccess => 'Paskyra sėkmingai užregistruota';

  @override
  String get genericError => 'Įvyko klaida';

  @override
  String get networkErrorMessage =>
      'Panašu, kad kilo problemų. Pabandykite dar kartą.';

  @override
  String get invalidCode => 'Neteisingas kodas';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count metus',
      one: 'prieš 1 metus',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count mėnesius',
      one: 'prieš 1 mėnesį',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count dienas',
      one: 'prieš 1 dieną',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count valandas',
      one: 'prieš 1 valandą',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count minutes',
      one: 'prieš 1 minutę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count savaites',
      one: 'prieš 1 savaitę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'po $count minučių',
      one: 'po 1 minutės',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'po $count valandų',
      one: 'po 1 valandos',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'po $count dienų',
      one: 'po 1 dienos',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'po $count savaičių',
      one: 'po savaitės',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'po $count mėnesių',
      one: 'po 1 mėnesio',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'po $count metų',
      one: 'po 1 metų',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'Ką tik';

  @override
  String get authorizedAppsTitle => 'Įgaliotosios programos';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Šioms programoms buvo suteikta prieiga prie jūsų $productName paskyros.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Nėra įgaliotųjų programų';

  @override
  String get authorizedAppsEmptyDescription =>
      'Dar nesuteikėte jokiai programai prieigos prie savo paskyros.';

  @override
  String get authorizedAppsLoadError => 'Nepavyko įkelti įgaliotųjų programų';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Įgaliota $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Suteikti leidimai';

  @override
  String get authorizedAppsRevoke => 'Atšaukti';

  @override
  String get authorizedAppsRevokeTitle => 'Atšaukti programos prieigą';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Ar tikrai norite atšaukti $appName prieigą? Ši programa nebeturės prieigos prie jūsų paskyros.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Pasiekti pagrindinę profilio informaciją (naudotojo vardą, avatarą ir kt.)';

  @override
  String get authorizedAppsScopeEmail => 'Peržiūrėti el. pašto adresą';

  @override
  String get authorizedAppsScopeGuilds =>
      'Peržiūrėkite bendruomenes, kurių esate narys';

  @override
  String get authorizedAppsScopeConnections => 'Peržiūrėti susietas paskyras';

  @override
  String get authorizedAppsScopeBot =>
      'Pridėti botą į bendruomenę su prašomais leidimais';

  @override
  String get authorizedAppsScopeAdmin =>
      'Pasiekti administracinius galinius taškus';

  @override
  String get applicationsTitle => 'Programos';

  @override
  String get applicationsCreate => 'Sukurti programą';

  @override
  String get applicationsCreateSubmit => 'Sukurti';

  @override
  String get applicationsCreateClaimTooltip =>
      'Norėdami kurti programas, užregistruokite paskyrą.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Skaityti dokumentaciją ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nepavyko įkelti programų';

  @override
  String get applicationsLoadErrorDescription =>
      'Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get applicationsEmptyTitle => 'Dar nėra programų';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Sukurkite pirmąją programą, kad pradėtumėte naudotis $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Sukurta $date';
  }

  @override
  String get applicationsName => 'Programos pavadinimas';

  @override
  String get applicationsNameHint => 'Mano programa';

  @override
  String get applicationsNameRequired => 'Reikalingas programos pavadinimas';

  @override
  String get applicationsBackToList => 'Grįžti į sąrašą';

  @override
  String get applicationsDetailLoadError => 'Nepavyko įkelti šios programos';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Bandyti dar kartą arba grįžti į programų sąrašą.';

  @override
  String get applicationsId => 'Programos ID';

  @override
  String get applicationsCopyId => 'Kopijuoti ID';

  @override
  String get applicationsSecretsTitle => 'Paslaptys ir prieigos raktai';

  @override
  String get applicationsSecretsDescription =>
      'Saugokite juos. Sugeneravus iš naujo, esamos integracijos nutrūks.';

  @override
  String get applicationsClientSecret => 'Kliento paslaptis';

  @override
  String get applicationsBotToken => 'Boto prieigos raktas';

  @override
  String get applicationsRegenerate => 'Generuoti iš naujo';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Iš naujo generuoti kliento paslaptį?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Iš naujo sugeneruoti boto prieigos raktą?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Sugeneravus iš naujo, dabartinė paslaptis taps negaliojanti. Atnaujinkite visą kodą, kuriame naudojama sena reikšmė.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Sugeneravus iš naujo, dabartinis prieigos raktas taps nebegaliojantis. Atnaujinkite visą kodą, kuriame naudojama sena reikšmė.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Kliento paslaptis sugeneruota iš naujo. Atnaujinkite visą kodą, kuriame naudojama senoji paslaptis.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Boto prieigos raktas iš naujo sugeneruotas. Atnaujinkite visą kodą, kuriame naudojamas senas raktas.';

  @override
  String get applicationsRegenerateFailed =>
      'Nepavyko iš naujo sugeneruoti paslapties';

  @override
  String get applicationsInfoTitle => 'Programos informacija';

  @override
  String get applicationsInfoDescription =>
      'Pagrindiniai nustatymai ir leidžiami nukreipimo URI.';

  @override
  String get applicationsPublicBot => 'Viešasis botas';

  @override
  String get applicationsPublicBotDescription =>
      'Leisti bet kam pakviesti šį botą į savo bendruomenes.';

  @override
  String get applicationsRequireCodeGrant =>
      'Reikalauti „OAuth2“ kodo suteikimo';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Kviečiant šį botą, reikalingas nukreipimo URI ir autorizacijos kodas.';

  @override
  String get applicationsRedirectUris => 'Nukreipimo URI';

  @override
  String get applicationsAddRedirect => 'Pridėti nukreipimą';

  @override
  String get applicationsDeleteRedirect => 'Ištrinti nukreipimo URI';

  @override
  String get applicationsBotProfileTitle => 'Boto profilis';

  @override
  String get applicationsBotProfileDescription =>
      'Jūsų boto avataras, žyma ir išsami profilio informacija.';

  @override
  String get applicationsBotAvatar => 'Boto avataras';

  @override
  String get applicationsUsernameRequired => 'Reikalingas naudotojo vardas';

  @override
  String get applicationsUsernameTooLong =>
      'Naudotojo vardas turi būti ne ilgesnis nei 32 simboliai';

  @override
  String get applicationsUsernameInvalid =>
      'Naudotojo vardą gali sudaryti tik raidės, skaičiai ir apatiniai brūkšniai';

  @override
  String get applicationsBotUsername => 'Boto naudotojo vardas';

  @override
  String get applicationsDiscriminator => 'Diskriminatorius';

  @override
  String get applicationsBotBio => 'Boto biografija';

  @override
  String get applicationsBotBioHint =>
      'Naudingas botas, kuris daro nuostabius dalykus!';

  @override
  String get applicationsNoBotBanner => 'Nėra boto reklamjuostės';

  @override
  String get applicationsFriendlyBot => 'Draugiškas botas';

  @override
  String get applicationsFriendlyBotDescription =>
      'Leisti naudotojams siųsti šiam botui draugystės užklausas, kurias reikės patvirtinti rankiniu būdu.';

  @override
  String get applicationsManualFriendApproval =>
      'Reikalauti rankinio draugystės patvirtinimo';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Šiam botui siunčiamos draugystės užklausos turi būti patvirtintos rankiniu būdu.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URL kūrimo priemonė';

  @override
  String get applicationsOauthBuilderDescription =>
      'Sukurkite autorizavimo URL su sritimis ir leidimais.';

  @override
  String get applicationsScopes => 'Leidimų sritys';

  @override
  String get applicationsRedirectUri => 'Nukreipimo URI';

  @override
  String get applicationsSelectRedirectUri => 'Pasirinkite nukreipimo URI';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Nukreipimo URI yra privalomas, nes šiam botui reikalingas OAuth2 kodo suteikimas.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Nukreipimo URI būtinas, kai naudojama ne tik boto leidimų sritis.';

  @override
  String get applicationsBotPermissions => 'boto leidimai';

  @override
  String get applicationsAuthorizeUrl => 'Autorizavimo URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Pasirinkite leidimų sritis (ir nukreipimo URI, jei reikia)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopijuoti autorizavimo URL';

  @override
  String get applicationsCopiedUrl => 'URL nukopijuotas į iškarpinę';

  @override
  String get applicationsDangerTitle => 'Pavojinga zona';

  @override
  String get applicationsDangerSubtitle =>
      'To negalima anuliuoti. Pašalinus programą, taip pat ištrinamas ir jos botas.';

  @override
  String get applicationsDangerHelper =>
      'Ištrynus programą, ji ir jos prisijungimo duomenys bus visam laikui pašalinti.';

  @override
  String get applicationsDelete => 'Ištrinti programą';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Ar tikrai norite ištrinti $name? Šio veiksmo anuliuoti negalima. Visi susiję duomenys, įskaitant boto naudotoją, bus ištrinti visam laikui.';
  }

  @override
  String get applicationsDeleteFailed => 'Nepavyko ištrinti programos';

  @override
  String get applicationsUpdated => 'Programa sėkmingai atnaujinta';

  @override
  String get applicationsNoChanges => 'Nėra išsaugotinų pakeitimų';

  @override
  String get applicationsSearchBots => 'Programos ir botai';

  @override
  String get applicationsSearchBotsDescription =>
      'Kurkite ir tvarkykite savo paskyros programas ir botus';

  @override
  String get applicationsSearchInfoDescription =>
      'Redaguoti pagrindinius programos nustatymus ir nukreipimo URI';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Redaguoti boto avatarą, žymą, biografiją, reklamjuostę ir draugystės užklausų elgseną';

  @override
  String get applicationsSearchOauthDescription =>
      'Sukurti autorizavimo URL su aprėptimis, nukreipimais ir boto leidimais';

  @override
  String get applicationsSearchSecretsDescription =>
      'Peržiūrėti ir iš naujo sugeneruoti kliento paslaptis ir boto prieigos raktus';

  @override
  String get applicationsSearchBotsKeyword => 'Botai';

  @override
  String get applicationsSearchDocumentation => 'Dokumentacija';

  @override
  String get blockedUsersTitle => 'Užblokuoti naudotojai';

  @override
  String get blockedUsersDescription =>
      'Užblokuoti naudotojai negali siųsti jums draugystės užklausų ar tiesiogiai rašyti žinučių.';

  @override
  String get blockedUsersEmptyTitle => 'Nėra užblokuotų naudotojų';

  @override
  String get blockedUsersEmptyDescription => 'Dar nieko neužblokavote.';

  @override
  String get blockedUsersLoadError => 'Nepavyko įkelti užblokuotų vartotojų';

  @override
  String get blockedUsersUnblock => 'Atblokuoti';

  @override
  String get blockedUsersUnblockTitle => 'Atblokuoti naudotoją';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Ar tikrai norite atblokuoti $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopijuoti naudotojo vardą';

  @override
  String get blockedUsersCopyId => 'Kopijuoti naudotojo ID';

  @override
  String get userProfileLoadError => 'Nepavyko įkelti profilio';

  @override
  String get userProfileLoading => 'Įkeliamas profilis';

  @override
  String get userProfileRetry => 'Bandyti dar kartą';

  @override
  String get userProfileMessage => 'Žinutė';

  @override
  String get userProfileVoiceCall => 'Balso skambutis';

  @override
  String get userProfileVideoCall => 'Vaizdo skambutis';

  @override
  String get userProfileEditProfile => 'Redaguoti profilį';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName darbuotojas';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName bendruomenės komanda';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '„$productName“ partneris';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName klaidų medžiotojas';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName prenumeratorius nuo $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName vizionierius';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Visionary nuo $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Bendri draugai ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Bendros bendruomenės ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Bendri draugai';

  @override
  String get userProfileMutualCommunitiesTitle => 'Bendros bendruomenės';

  @override
  String get userProfileNoMutualFriends => 'Bendrų draugų nerasta.';

  @override
  String get userProfileNoMutualCommunities => 'Bendrų bendruomenių nerasta.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Slapyvardis: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Atidaryti DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Jūs užblokavote $username. Negalėsite siųsti žinučių, nebent juos atblokuosite.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Atblokuoti';

  @override
  String get userProfileOpenDm => 'Atidaryti DM';

  @override
  String get userProfileNoteTitle => 'Pastaba';

  @override
  String get userProfileNoteVisibility => '(matoma tik jums)';

  @override
  String get userProfileNoteSave => 'Išsaugoti';

  @override
  String get userProfileNoteDelete => 'Ištrinti';

  @override
  String get userProfileMemberSince => 'Narys nuo';

  @override
  String get userProfileAboutMe => 'Apie mane';

  @override
  String get userProfileRoles => 'Vaidmenys';

  @override
  String get memberRoleAdd => 'Pridėti vaidmenį';

  @override
  String memberRoleRemove(String roleName) {
    return 'Pašalinti vaidmenį „$roleName“';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Šis naudotojas neturi vaidmenų šioje bendruomenėje.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Dar nėra vaidmenų. Pridėkite vaidmenų čia: $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Nėra vaidmenų';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Šiuo metu šioje bendruomenėje nėra vaidmenų, kuriuos būtų galima priskirti, tačiau naują vaidmenį galite sukurti čia: $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Bendruomenės nustatymai';

  @override
  String get guildSettingsRolesTab => 'Vaidmenys';

  @override
  String get memberRolesConfirmOk => 'Gerai';

  @override
  String get userProfileLocalTime => 'Vietinis laikas';

  @override
  String get profileLocalTimeSettingsTitle => 'Profilio vietinis laikas';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Nustatykite laiko juostą vieną kartą, kad $productName galėtų atnaujinti jūsų UTC poslinkį pasikeitus vasaros laikui. Kiti žmonės mato tik jūsų UTC poslinkį, o ne tikslų laiko juostos identifikatorių.';
  }

  @override
  String get profileLocalTimeEditButton => 'Redaguoti profilio vietinį laiką';

  @override
  String get profileLocalTimeTimezoneLabel => 'Laiko juosta';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Pasirinkite laiko zoną, kurią $productName naudoja apskaičiuodama jūsų UTC poslinkį, kad būtų rodomas vietinis profilio laikas.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Ieškoti laiko juostų';

  @override
  String get profileLocalTimeNotSet => 'Nenustatyta';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Kiti žmonės mato tik jūsų dabartinį UTC poslinkį, kai nusprendžiate dalytis profilio vietiniu laiku. Jie nemato tikslaus jūsų laiko juostos identifikatoriaus, pavyzdžiui, $timezoneIdentifierExample. $productName šį identifikatorių saugo tik tam, kad poslinkis būtų automatiškai atnaujintas pasikeitus vasaros laikui.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Visi';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Leisti visiems, kurie gali matyti visą jūsų profilį, matyti jūsų vietos laiką';

  @override
  String get profileLocalTimePrivacyFriends => 'Draugai';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Leisti draugams matyti jūsų profilio vietinį laiką';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Bendruomenės nariai';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Leisti bendruomenių, kuriose esate, nariams matyti jūsų profilio vietinį laiką';

  @override
  String get userProfileSameTimeAsYou => 'Toks pat laikas kaip ir jūsų';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration vėliau nei pas jus';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration anksčiau nei pas jus';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours valandos',
      one: '1 valanda',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutės',
      one: '1 minutė',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours valandų',
      one: '1 valanda',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minučių',
      few: '$minutes minutės',
      one: '$minutes minutė',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopijuoti naudotojo vardą';

  @override
  String get userProfileCopyUserId => 'Kopijuoti naudotojo ID';

  @override
  String get userProfileViewMainProfile => 'Peržiūrėti pagrindinį profilį';

  @override
  String get userProfileViewCommunityProfile =>
      'Peržiūrėti bendruomenės profilį';

  @override
  String get userProfileBlockUser => 'Blokuoti naudotoją';

  @override
  String get userProfileUnblockUser => 'Atblokuoti naudotoją';

  @override
  String get userProfileRemoveFriend => 'Pašalinti draugą';

  @override
  String get userProfileBlockConfirmTitle => 'Blokuoti naudotoją';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Ar tikrai norite užblokuoti $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Atblokuoti naudotoją';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Ar tikrai norite atblokuoti $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Pašalinti draugą';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Ar tikrai norite pašalinti $username iš draugų?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nepavyko išsaugoti pastabos';

  @override
  String get userProfileChangeNickname => 'Keisti slapyvardį';

  @override
  String get userProfileKick => 'Išmesti';

  @override
  String get userProfileBan => 'Užblokuoti';

  @override
  String get userProfileTimeout => 'Laikinai apriboti';

  @override
  String get userProfileRemoveTimeout => 'Pašalinti laikinąjį apribojimą';

  @override
  String get userProfileTransferOwnership => 'Perduoti nuosavybę';

  @override
  String get userProfileReportMessage => 'Pranešti apie žinutę';

  @override
  String get userProfileReportUserProfile => 'Pranešti apie profilį';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Išmesti $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Ar tikrai norite išmesti $username? Jie gali prisijungti iš naujo su nauju kvietimu.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle =>
      'Panaikinti pranešimų siuntimo apribojimą?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Panaikinus pranešimų siuntimo apribojimą, $username vėl galės siųsti žinutes, reaguoti ir prisijungti prie balso kanalų.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Perleisti nuosavybę?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Perleisti šios bendruomenės nuosavybę $username? Tai negrįžtama ir jūs prarasite visus savininko privilegijas.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Uždrausti $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Užblokavimo trukmė';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Pasirinktinė trukmė (sekundėmis)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Bet kokia reikšmė nuo $min iki $max sekundžių';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Ištrinti žinučių istoriją';

  @override
  String get userProfileBanDeleteNone => 'Neištrinti jokių';

  @override
  String get userProfileBanDelete24h => 'Paskutinės 24 valandos';

  @override
  String get userProfileBanDelete7d => 'Paskutinės 7 dienos';

  @override
  String get userProfileBanReasonLabel => 'Priežastis (pasirinktinai)';

  @override
  String get userProfileBanReasonHint => 'Įveskite užblokavimo priežastį';

  @override
  String get userProfileBanSubmit => 'Užblokuoti narį';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Apriboti $username pranešimų siuntimą';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Laikino apribojimo trukmė';

  @override
  String get userProfileTimeoutSubmit => 'Apriboti nario pranešimų siuntimą';

  @override
  String get userProfileNicknameLabel => 'Slapyvardis';

  @override
  String get userProfileNicknameHint => 'Įveskite slapyvardį';

  @override
  String get userProfileNicknameSave => 'Išsaugoti';

  @override
  String userProfileKickSuccess(String username) {
    return 'Pašalintas $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Uždraustas $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Apribotas $username pranešimų siuntimas';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Panaikintas apribojimas $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Slapyvardis atnaujintas';

  @override
  String get userProfileTransferSuccess => 'Nuosavybė perduota';

  @override
  String get durationPermanent => 'Visam laikui';

  @override
  String get duration60Seconds => '60 sekundžių';

  @override
  String get duration5Minutes => '5 minutės';

  @override
  String get duration10Minutes => '10 minučių';

  @override
  String get duration1Hour => '1 valanda';

  @override
  String get duration12Hours => '12 valandų';

  @override
  String get duration1Day => '1 diena';

  @override
  String get duration3Days => '3 dienos';

  @override
  String get duration5Days => '5 dienos';

  @override
  String get duration1Week => '1 savaitė';

  @override
  String get duration2Weeks => '2 savaitės';

  @override
  String get duration1Month => '1 mėnuo';

  @override
  String get durationCustom => 'Pasirinktinis…';

  @override
  String typingIndicatorOne(String name) {
    return 'Rašo $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Rašo $name1 ir $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Rašo $name1, $name2 ir $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'Keli žmonės rašo...';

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
      'Keletas entuziastingų rašytojų ruošiasi...';

  @override
  String get typingIndicatorSymphony =>
      'Prasidėjo klavišų daužymo simfonija...';

  @override
  String get typingIndicatorFiesta => 'Čia vyksta tikra rašymo fiesta!';

  @override
  String get typingIndicatorApocalypse => 'Oho, rašymo apokalipsė';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Džiugu, kad esate čia, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Sveiki, $username! Jauskitės kaip namie.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Sveiki, $username! Malonu, kad prisijungėte.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Sveiki, $username! Prisijunkite, kai būsite pasiruošę.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Sveiki, $username, smagu jus čia matyti!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Sveiki, $username! Tikimės, kad jums patiks.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return '$username, sveiki prisijungę!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Džiugu, kad prisijungėte, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Sveiki atvykę, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Sveiki, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Sveiki, $username! Džiaugiamės, kad prisijungėte.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Sveiki, $username! Tikimės, kad jums čia patiks.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Sveiki, $username! Jūsų kitas pokalbis prasideda čia.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Sveiki, $username. Džiaugiamės, kad esate čia.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Malonu matyti, $username! Sveiki atvykę.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Sveiki atvykę, $username! Smagu, kad esate su mumis.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Sveiki atvykę, $username! Pradėkime.';
  }

  @override
  String get relativeTimeShortNow => 'dabar';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min.',
      one: '1 min.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count val.',
      one: '1 val.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d.',
      one: '1 d.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mėn.',
      one: '1 mėn.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}m',
      one: '1m',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Mano įrenginiai';

  @override
  String get linkedDevicesDescription =>
      'Peržiūrėkite visus įrenginius, kurie šiuo metu yra prisijungę prie jūsų paskyros. Atšaukite visus seansus, kurių neatpažįstate.';

  @override
  String get linkedDevicesCurrentDevice => 'Šis įrenginys';

  @override
  String get linkedDevicesOtherDevices => 'Kiti įrenginiai';

  @override
  String get linkedDevicesEnterSelection => 'Įjungti pasirinkimo režimą';

  @override
  String get linkedDevicesExitSelection => 'Išjungti pasirinkimo režimą';

  @override
  String get linkedDevicesSelectAll => 'Pažymėti viską';

  @override
  String get linkedDevicesClearSelection => 'Išvalyti pasirinkimą';

  @override
  String get linkedDevicesRevokeTooltip => 'Atšaukti įrenginio prieigą';

  @override
  String get linkedDevicesSignOutAll => 'Atsijungti nuo visų kitų įrenginių';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atsijungti nuo $count įrenginių',
      one: 'Atsijungti nuo 1 įrenginio',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atsijungti nuo $count įrenginių',
      one: 'Atsijungti nuo 1 įrenginio',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Atsijungti nuo visų kitų įrenginių';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tai atjungtų pasirinktus įrenginius nuo jūsų paskyros. Jums reikės vėl prisijungti prie tų įrenginių.',
      one:
          'Tai atjungtų pasirinktą įrenginį nuo jūsų paskyros. Jums reikės vėl prisijungti prie to įrenginio.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Tai atjungtų pasirinktus įrenginius nuo jūsų paskyros. Jums reikės vėl prisijungti prie tų įrenginių.';

  @override
  String get linkedDevicesSignOutConfirm => 'Tęsti';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Jums reikės vėl prisijungti prie visų atjungtų įrenginių';

  @override
  String get linkedDevicesLoadErrorTitle => 'Tinklo klaida';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Kyla problemų jungiantis prie laiko-erdvės kontinuumo. Patikrinkite savo ryšį ir bandykite dar kartą.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Įrenginiai atjungti',
      one: 'Įrenginys atjungtas',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nepavyko atsijungti. Bandykite dar kartą.';

  @override
  String get linkedDevicesUnknownOs => 'Nežinoma OS';

  @override
  String get linkedDevicesUnknownPlatform => 'Nežinoma platforma';

  @override
  String get linkedDevicesViewDetails => 'Peržiūrėti išsamią informaciją';

  @override
  String get linkedDevicesDetailsTitle => 'Įrenginio informacija';

  @override
  String get linkedDevicesDetailsDevice => 'Įrenginys';

  @override
  String get linkedDevicesDetailsClient => 'Klientas';

  @override
  String get linkedDevicesDetailsLocation => 'Vieta';

  @override
  String get linkedDevicesDetailsIp => 'IP adresas';

  @override
  String get linkedDevicesDetailsLastUsed => 'Paskutinį kartą naudotas';

  @override
  String get linkedDevicesCurrentSession => 'Dabartinis seansas';

  @override
  String get linkedDevicesUnknown => 'Nežinoma';

  @override
  String get slowmodeStatusEnabled => 'Lėtasis režimas įjungtas';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Lėtasis režimas aktyvus ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Nustatytas lėtasis režimas – $durationLabel, bet jums jis netaikomas.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Nustatytas lėtasis režimas – $durationLabel. Palaukite prieš siųsdami kitą žinutę.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Šiame kanale nustatytas lėtasis režimas – $durationLabel.';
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
      'Negalite siųsti žinučių šiame kanale.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Sistemos pranešimai iš „$productName“ darbuotojų. Čia negalite atsakyti.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Šioje bendruomenėje žinučių siuntimas laikinai pristabdytas.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Jums taikomas laikinas apribojimas. Žinučių siuntimas, reakcijos ir balso funkcijos pristabdytos, kol apribojimas baigsis.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Kad galėtumėte siųsti žinutes šioje bendruomenėje, turite užregistruoti savo paskyrą.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Kad galėtumėte siųsti žinutes šioje bendruomenėje, turite patvirtinti savo el. pašto adresą.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Jūsų paskyra per nauja, kad galėtų siųsti žinutes šioje bendruomenėje.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Dar nepakankamai ilgai esate šios bendruomenės narys, kad galėtumėte siųsti žinutes.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Patvirtinti el. paštą';

  @override
  String get accountLimitedNotice =>
      'Žinučių siuntimas jūsų paskyroje pristabdytas. Peržiūrėkite el. paštą: tęsti galėsite atlikę vieną greitą žingsnį.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Mano SMS nebuvo pristatyta';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Parašykite adresu $supportEmail, ir mūsų komandos narys peržiūrės jūsų paskyrą. Taip pat galite atsakyti į mūsų atsiųstą el. laišką.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Šalis, kurioje esate';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopijuoti duomenis';

  @override
  String get messagingPausedHelpEmailSupport => 'Rašyti pagalbai';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Paskyros ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Naudotojo vardas: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Paskyra sukurta: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Šalis: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Šie failai yra per dideli, kad juos būtų galima išsiųsti kartu';

  @override
  String get chatAttachmentDropToUpload => 'Nukreipkite failus, kad įkeltumėte';

  @override
  String get chatAttachmentDropToSend =>
      'Nukreipkite failus, kad išsiųstumėte dabar';

  @override
  String get voiceMessageTitle => 'Balso žinutė';

  @override
  String get voiceMessageHoldHint =>
      'Laikykite, kad įrašytumėte. Vilkite į šiukšlinę, kad ištrintumėte, slinkite aukštyn, kad užfiksuotumėte, arba atleiskite, kad išsiųstumėte.';

  @override
  String get voiceMessageDiscard => 'Atmesti balso žinutę';

  @override
  String get voiceMessageSend => 'Siųsti balso žinutę';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nepavyko pradėti įrašymo. Leiskite prieigą prie mikrofono.';

  @override
  String get voiceMessageMicInUse =>
      'Išeikite iš balso skambučio, kad įrašytumėte balso pranešimą.';

  @override
  String get voiceMessageRecordingFailed =>
      'Įrašyti nepavyko. Bandykite dar kartą.';

  @override
  String get voiceMessageSendFailed =>
      'Nepavyko išsiųsti balso žinutės. Bandykite dar kartą.';

  @override
  String get voiceMessagePlay => 'Leisti';

  @override
  String get voiceMessagePause => 'Pristabdyti';

  @override
  String get voiceMessageSeekForward => 'Pirmyn';

  @override
  String get voiceMessageSeekBackward => 'Atšaukti';

  @override
  String get chatAttachmentEditTitle => 'Redaguoti priedą';

  @override
  String get chatAttachmentFilenameLabel => 'Failo pavadinimas';

  @override
  String get chatAttachmentDescriptionLabel => 'Aprašymas';

  @override
  String get chatAttachmentDescriptionHint =>
      'Pasirenkamas alternatyvus tekstas';

  @override
  String get chatAttachmentSpoilerLabel => 'Pažymėti kaip spoilerį';

  @override
  String get chatAttachmentRemove => 'Pašalinti priedą';

  @override
  String get chatAttachmentDownload => 'Atsisiųsti';

  @override
  String get chatAttachmentDownloadedToast => 'Įrašyta į nuotraukas';

  @override
  String get chatAttachmentDownloadFailedToast => 'Nepavyko atsisiųsti priedo';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'Kad išsaugotų šį priedą, $productName reikia prieigos prie jūsų nuotraukų bibliotekos.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Priedo galiojimas baigėsi';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rodyti ($count eilutės)',
      one: 'Rodyti ($count eilutė)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suskleisti ($count eilutės)',
      one: 'Suskleisti ($count eilutė)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rodyti ($count eilutės)',
      one: 'Rodyti ($count eilutė)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eilutės',
      one: '$count eilutė',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (likusios $count eilutės)',
      one: '... (likusi $count eilutė)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (liko $count eilučių)',
      one: '... (liko $count eilutė)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Peržiūrėti visą failą';

  @override
  String get chatTextualPreviewChangeLanguage => 'Keisti kalbą';

  @override
  String get chatTextualPreviewSearchLanguage => 'Ieškoti kalbos…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Sintaksės paryškinimas';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Nieko nerasta';

  @override
  String get chatTextualPreviewMoreOptions => 'Daugiau parinkčių';

  @override
  String get chatTextualPreviewWrapText => 'Perkelti tekstą į kitą eilutę';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Failas per didelis, kad būtų rodoma peržiūra (limitas $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Nepavyko įkelti peržiūros.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Paprastas tekstas';

  @override
  String get chatTextualPreviewCopy => 'Kopijuoti';

  @override
  String get chatAttachmentSourceGallery => 'Galerija';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Naršyti failus';

  @override
  String get chatAttachmentSpoiler => 'Spoileris';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILERIS';

  @override
  String get chatMediaSpoilerRevealLabel => 'Atskleisti spoilerį';

  @override
  String get matureMediaRevealButton => 'Atskleisti';

  @override
  String get matureMediaRevealLabel => 'Rodyti jautrią mediją';

  @override
  String get matureMediaAppLockedLabel =>
      'Jautri medija iPhone ir iPad įrenginiuose paslėpta.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Jautri medija jūsų paskyrai paslėpta.';

  @override
  String get matureContentTitle => 'Brandus turinys';

  @override
  String get matureCommunityTitle => 'Brandaus turinio bendruomenė';

  @override
  String get matureCategoryTitle => 'Brandaus turinio kategorija';

  @override
  String get matureChannelTitle => 'Brandaus turinio kanalas';

  @override
  String get communityContentWarningTitle => 'Bendruomenės turinio įspėjimas';

  @override
  String get categoryContentWarningTitle => 'Kategorijos turinio įspėjimas';

  @override
  String get channelContentWarningTitle => 'Kanalo turinio įspėjimas';

  @override
  String get defaultContentWarningBody => 'Čia yra jautraus turinio.';

  @override
  String get matureCommunityBody =>
      'Ši bendruomenė pažymėta kaip skirta brandžiam turiniui ir joje gali būti medžiagos, kuri kai kuriems naudotojams gali būti netinkama.';

  @override
  String get matureCategoryBody =>
      'Ši kategorija pažymėta kaip skirta brandžiam turiniui ir joje gali būti medžiagos, kuri kai kuriems naudotojams gali būti netinkama.';

  @override
  String get matureChannelBody =>
      'Šis kanalas pažymėtas kaip skirtas brandžiam turiniui ir jame gali būti medžiagos, kuri kai kuriems naudotojams gali būti netinkama.';

  @override
  String get matureVoiceChannelBody =>
      'Šis balso kanalas pažymėtas kaip skirtas suaugusiesiems ir jame gali būti turinio, kuris kai kuriems naudotojams gali būti netinkamas.';

  @override
  String get matureLinkChannelBody =>
      'Šis nuorodų kanalas pažymėtas kaip skirtas brandžiam turiniui ir gali atverti medžiagą, kuri kai kuriems naudotojams gali būti netinkama.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ši brandaus turinio bendruomenė nepasiekiama jūsų paskyrai.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ši brandaus turinio kategorija nepasiekiama jūsų paskyrai.';

  @override
  String get matureChannelUnavailableBody =>
      'Šis brandaus turinio kanalas nepasiekiamas jūsų paskyrai.';

  @override
  String get matureContentAppLockedBody =>
      '18+ turinys iPhone ir iPad įrenginiuose išjungtas. Norėdami čia peržiūrėti 18+ pažymėtas bendruomenes ir kanalus, atidarykite Fluxer žiniatinklyje arba kompiuteryje, nustatymuose eikite į „Privatumas“ ir įjunkite „Leisti 18+ turinį iPhone ir iPad įrenginiuose“.';

  @override
  String get matureMessageHiddenPreview => 'Žinutė 18+ kanale';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer šiai paskyrai nepasiekiamas';

  @override
  String get ageRangeUnderMinimumBody =>
      'Jūsų Apple Account bendrinamas amžiaus intervalas yra mažesnis nei 13 metų. Fluxer skirtas tik 13 metų ir vyresniems asmenims.';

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
  String get matureContentProceedButton => 'Tęsti';

  @override
  String get matureContentUnderstandButton => 'Supratau';

  @override
  String get matureContentOpenLinkButton => 'Atidaryti nuorodą';

  @override
  String get sensitiveContentFriendDmLabel => 'Tiesioginės žinutės iš draugų';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Tiesioginės žinutės iš kitų';

  @override
  String get sensitiveContentGuildLabel => 'Žinutės bendruomenės kanaluose';

  @override
  String get sensitiveContentFilterShow => 'Rodyti';

  @override
  String get sensitiveContentFilterBlur => 'Sulieti';

  @override
  String get sensitiveContentFilterBlock => 'Blokuoti';

  @override
  String get sensitiveContentResetButton => 'Atkurti';

  @override
  String get sensitiveContentSaveButton => 'Išsaugoti';

  @override
  String get sensitiveContentAppLockedHint =>
      'Norėdami čia pasirinkti „Rodyti“, atidarykite Fluxer žiniatinklyje arba kompiuteryje, nustatymuose eikite į „Privatumas“ ir įjunkite „Leisti 18+ turinį iPhone ir iPad įrenginiuose“.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failai',
      one: '1 failas',
    );
    return 'Įkeliama $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Baigiasi $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Baigiasi tarp $start ir $end';
  }

  @override
  String get connectionsTitle => 'Ryšiai';

  @override
  String connectionsDescription(String productName) {
    return 'Susiekite išorinius paskyras ir domenus su savo $productName profiliu. Patvirtinti ryšiai bus rodomi jūsų profilyje, kad kiti galėtų juos matyti.';
  }

  @override
  String get connectionsEmptyTitle => 'Kol kas nėra ryšių';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Susiekite savo „Bluesky“ paskyrą arba patvirtinkite domenų nuosavybę, kad juos rodytumėte savo profilyje.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Patvirtinkite domenų nuosavybę, kad juos rodytumėte savo profilyje.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domenas';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Pridėti „Bluesky“ ryšį';

  @override
  String get connectionsAddDomainAriaLabel => 'Pridėti domeno ryšį';

  @override
  String get connectionEdit => 'Redaguoti';

  @override
  String get connectionRemove => 'Pašalinti';

  @override
  String get connectionVerifiedLabel => 'Šis ryšys patvirtintas.';

  @override
  String get connectionUnverifiedLabel => 'Šis ryšys nepatvirtintas.';

  @override
  String get connectionAddTitle => 'Pridėti ryšį';

  @override
  String get connectionTypeLabel => 'Ryšio tipas';

  @override
  String get connectionHandleLabel => 'Pseudonimas';

  @override
  String get connectionDomainLabel => 'Domenas';

  @override
  String get connectionHandlePlaceholder => 'naudotojovardas.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Jau turite šį ryšį.';

  @override
  String get connectionConnectBluesky => 'Prisijungti su Bluesky';

  @override
  String get connectionContinue => 'Tęsti';

  @override
  String get connectionVerifyTitle => 'Patvirtinti ryšį';

  @override
  String get connectionVerifyInstructions =>
      'Naudokite žemiau pateiktą įrašą, kad įrodytumėte domeno nuosavybę.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT įrašas';

  @override
  String get connectionDnsHostLabel => 'Įrašo pavadinimas';

  @override
  String get connectionDnsValueLabel => 'Reikšmė';

  @override
  String get connectionCopyHost => 'Kopijuoti pagrindinį kompiuterį';

  @override
  String get connectionCopyValue => 'Kopijuoti reikšmę';

  @override
  String get connectionCopied => 'Nukopijuota!';

  @override
  String get connectionTokenFileTitle => 'Pateikti prieigos rakto failą';

  @override
  String get connectionTokenFileDescription =>
      'Atsisiųskite **fluxer-verification** ir įdėkite jį į savo **.well-known** aplanką, kad galėtume patvirtinti domeną.';

  @override
  String get connectionTokenFileDownload => 'Atsisiųsti fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Failas turi patvirtinimo žetoną, kurį mes gausime iš **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Įrašyti fluxer-verification';

  @override
  String get connectionVerifyButton => 'Patvirtinti';

  @override
  String get connectionBack => 'Atgal';

  @override
  String get connectionEditTitle => 'Redaguoti ryšį';

  @override
  String get connectionEditDescription =>
      'Pasirinkite, kas gali matyti šį ryšį jūsų profilyje.';

  @override
  String get connectionVisibilityEveryone => 'Visi';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Leisti visiems matyti šį ryšį jūsų profilyje';

  @override
  String get connectionVisibilityFriends => 'Draugai';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Leisti draugams matyti šį ryšį';

  @override
  String get connectionVisibilityCommunityMembers => 'Bendruomenės nariai';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Leisti bendruomenių, kuriose esate, nariams matyti šį ryšį';

  @override
  String get connectionRemoveTitle => 'Pašalinti ryšį';

  @override
  String get connectionRemoveDescription =>
      'Ar tikrai norite pašalinti šią jungtį? Šio veiksmo negalima atšaukti.';

  @override
  String get connectionRemoveConfirm => 'Pašalinti';

  @override
  String get connectionsLoadError => 'Nepavyko įkelti jungčių';

  @override
  String get connectionsReorderError => 'Nepavyko atnaujinti tvarkos';

  @override
  String get connectionInitiateFailed =>
      'Nepavyko pradėti patvirtinimo. Pabandykite dar kartą.';

  @override
  String get connectionVerifyFailed =>
      'Nepavyko patvirtinti. Patikrinkite savo DNS įrašą ir pabandykite dar kartą.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nepavyko pradėti Bluesky autorizacijos.';

  @override
  String get connectionUpdateFailed => 'Nepavyko atnaujinti jungties';

  @override
  String get connectionRemoveFailed => 'Nepavyko pašalinti jungties';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verification įrašytas';

  @override
  String get connectionTokenSaveFailedToast => 'Nepavyko įrašyti failo';

  @override
  String get connectionEnterHandle => 'Įveskite „Bluesky“ vardą.';

  @override
  String get connectionEnterDomain => 'Įveskite domeną.';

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
      'Pasirinkite sistemos, tamsią, anglies arba šviesią išvaizdą.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Didelis dinaminis diapazonas';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Valdykite, kaip HDR vaizdai rodomi HDR palaikančiuose monitoriuose.';

  @override
  String get lookAndFeelHdrFullName => 'Visas dinaminis diapazonas';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Rodyti HDR vaizdus visu ryškumu ir spalvų diapazonu.';

  @override
  String get lookAndFeelHdrStandardName => 'Standartinis diapazonas';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Tonuoti HDR vaizdus į standartinį diapazoną, sumažinant didžiausią ryškumą.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Didelio dinaminio diapazono ekrano režimas';

  @override
  String get lookAndFeelThemeDark => 'Tamsioji tema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tamsioji (sena) tema';

  @override
  String get lookAndFeelThemeCoal => 'Anglies tema';

  @override
  String get lookAndFeelThemeLight => 'Šviesi tema';

  @override
  String get lookAndFeelThemeSystem => 'Sistemos tema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Sinchronizuoti temą visuose įrenginiuose';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Kai įjungta, temos pakeitimai bus sinchronizuojami su visais jūsų įrenginiais. Kai išjungta, šis įrenginys naudos savo temos nustatymą.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Sistemos tema automatiškai išjungia sinchronizavimą, kad būtų galima stebėti jūsų sistemos nuostatas šiame įrenginyje.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nepavyko sinchronizuoti temos su jūsų paskyra. Pabandykite dar kartą.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Temos spalvos';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Tinkinkite atskiras temos spalvas šiame įrenginyje.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Redaguojama: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Sinchronizavimas su Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Naudoti spalvas iš Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Kai įjungta, Theme Studio spalvų pakeitimai kompiuteryje taikomi ir šiame įrenginyje. Kai išjungta, šis įrenginys naudoja savo spalvas.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Siųsti spalvų pakeitimus į Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Kai įjungta, čia pakeistos spalvos sinchronizuojamos su Theme Studio kituose jūsų įrenginiuose. Kai išjungta, Theme Studio kompiuteryje naudoja savo spalvas.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Theme Studio spalvų pakeitimai kompiuteryje nebus taikomi šiame įrenginyje.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Pagrindinės spalvos';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jei nustatėte pokalbio foną, šios spalvos nematysite.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Atkurti visas spalvas: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Atkurti temos spalvas?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Bus pašalinti jūsų pasirinktiniai spalvų pakeitimai temai $mode šiame įrenginyje.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons =>
      'Prekės ženklas ir mygtukai';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Pokalbiai ir žinutės';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Šoninės juostos ir navigacija';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekstas';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Antraštės';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Būsena';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Įterptiniai elementai ir paminėjimai';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Akcentai ir įspėjimai';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Paviršiai ir valdikliai';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Pokalbių šrifto dydis';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Koreguoti šrifto dydį pokalbių srityje.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Pokalbių šrifto dydis';

  @override
  String get lookAndFeelAppZoomTitle => 'Programėlės mastelio lygis';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Koreguoti programėlės mastelio lygį.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Pokalbio fonas';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Pasirinkite pokalbio foną. Jis liks šiame įrenginyje.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Šis nustatymas lieka šiame įrenginyje';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Pokalbio fono paveikslėlis išsaugotas tik šiame įrenginyje ir nesinchronizuojamas su kitais įrenginiais.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Numatytasis';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Pasirinktinis vaizdas';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Žvaigždžių laukas';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Spalva $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradientas $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Pritemdinti fono paveikslėlį';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nepavyko nustatyti šio vaizdo kaip jūsų fono paveikslėlio.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Žinutės';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Pasirinkite, kaip žinutės rodomos pokalbių kanaluose.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Tarpas tarp žinučių grupių';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Žinučių rodymo režimas';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Patogus';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Erdvus išdėstymas, kuriame žinutės aiškiai atskirtos viena nuo kitos.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Tankus';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Padidina matomų žinučių skaičių paliekant minimalius tarpus.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Slėpti naudotojų avatarus';

  @override
  String get lookAndFeelInterfaceTitle => 'Sąsaja';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Tinkinti sąsajos elementus ir veikimą.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Kanalų sąrašo rašymo indikatoriai';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Pasirinkite, kaip rašymo indikatoriai rodomi kanalo sąraše, kai kas nors rašo kanale.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Rašymo indikatorius + avatarai';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Rodyti rašymo indikatorių su naudotojų avatarais kanalų sąraše';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Tik rašymo indikatorius';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Rodyti tik rašymo indikatorių be avatarų';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Paslėpta';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Nerodyti rašymo indikatorių kanalų sąraše';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Rodyti rašymą pasirinktame kanale';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Kai išjungta (numatyta), rašymo indikatoriai nebus rodomi kanale, kurį šiuo metu žiūrite.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'bendras';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Klaviatūros patarimai';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Valdykite, ar klaviatūros sparčiųjų klavišų užuominos rodomos įrankių patarimuose.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Slėpti klaviatūros užuominas įrankių patarimuose';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Kai įjungta, sparčiųjų klavišų ženkleliai paslėpti įrankių patarimų iššokančiuose languose.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Bendruomenės šoninė juosta';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfigūruokite, kaip bendruomenės šoninė juosta rodo tiesioginius pranešimus.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count bendruomenės laikinai nepasiekiamos dėl srauto kondensatoriaus gedimo.',
      one:
          '1 bendruomenė laikinai nepasiekiama dėl srauto kondensatoriaus gedimo.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Bendruomenė laikinai nepasiekiama';

  @override
  String get guildUnavailableDescription => 'Kažkas nepavyko. Jau taisome.';

  @override
  String get guildNotFoundTitle => 'Tai ne ta bendruomenė, kurios ieškote.';

  @override
  String get guildNotFoundDescription =>
      'Bendruomenė, kurios ieškote, galėjo būti ištrinta arba neturite prieigos prie jos.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName šiuo metu prieinama tik $productName darbuotojams';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'laikinai nepasiekiama';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Suskleisti DM į aplanką';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Kai įjungta, neskaityti DM bendruomenės šoninėje juostoje suskleidžiami į aplanką „$productName“ mygtuke. Spustelėkite „$productName“ mygtuką, kai esate DM puslapyje, kad išskleistumėte arba suskleistumėte aplanką.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Atidaryti bendruomenes paskutiniame kanale';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Bakstelėjus bendruomenę, iš karto atidaromas paskutinis jūsų joje žiūrėtas kanalas. Perbraukite į dešinę, kad pamatytumėte jos kanalų sąrašą.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalų sąrašas';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Valdykite, kaip nutildytų kanalų neskaitytų pranešimų indikatorius veikia kanalų sąrašuose.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Rodyti neperskaitytų pranešimų indikatorių nutildytuose kanaluose';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Kai įjungta, nutildytuose kanaluose kairėje pusėje rodomas išblukęs neskaitytų pranešimų indikatorius. Paminėjimai vis tiek rodomi nepriklausomai nuo šio nustatymo.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktyvūs dabar';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Valdykite, kaip „Dabar aktyvūs“ rodomi visoje programėlėje.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Rodyti, kas dabar aktyvus, pagrindiniame ekrane';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Rodyti „Aktyvūs dabar“ pagrindiniame ekrane, kad matytumėte draugus, kurie aktyvūs balso pokalbiuose. Matysite peržiūrą, kanalo kontekstą, kas jau ten yra, ir greitą būdą prisijungti.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Valdykite mėgstamiausių matomumą visoje programėlėje.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Kai įjungta, galite pažymėti kanalus kaip mėgstamiausius ir jie bus rodomi „Mėgstamiausių“ skiltyje. Kai išjungta, visi su mėgstamiausiais susiję UI elementai (mygtukai, meniu elementai) bus paslėpti. Jūsų esami mėgstamiausi bus išsaugoti.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Pažymėkite kanalus iš pokalbių antraštės, kad jie būtų čia.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Jūsų asmeninė erdvė, skirta greitai pasiekti mėgstamus kanalus, tiesiogines žinutes ir grupes. Paspauskite žvaigždutę prie bet kurio kanalo, kad jį čia pridėtumėte.';

  @override
  String get favoritesWelcomeTip => 'Netinka? Išjunkite bet kada.';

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
  String get favoritesCreateCategory => 'Sukurti kategoriją';

  @override
  String get favoritesCategoryNameLabel => 'Kategorijos pavadinimas';

  @override
  String get favoritesHideMutedChannels => 'Slėpti nutildytus kanalus';

  @override
  String get favoritesShowMutedChannels => 'Rodyti nutildytus kanalus';

  @override
  String get favoritesSetNickname => 'Nustatyti slapyvardį';

  @override
  String get favoritesNicknameLabel => 'Slapyvardis';

  @override
  String get favoritesSaveNickname => 'Išsaugoti slapyvardį';

  @override
  String get favoritesMoveToCategory => 'Perkelti į kategoriją';

  @override
  String get favoritesUncategorized => 'Nekategorizuota';

  @override
  String get favoritesOtherCategory => 'Kita';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Tai paslėps visus su parankiniais susijusius UI elementus, įskaitant mygtukus ir meniu elementus. Jūsų esami parankiniai bus išsaugoti ir bet kada galėsite juos vėl įjungti skiltyje Nustatymai > Išplėstiniai > Išvaizda.';

  @override
  String get favoritesDirectMessageSubtitle => 'Tiesioginė žinutė';

  @override
  String get messagesMediaDisplayGroupTitle => 'Rodymas';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Valdykite, kaip rodomi pranešimai, medija ir kitas turinys.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medija';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Tinkinkite medijos dydžio nuostatas ir mygtukus.';

  @override
  String get messagesMediaInputGroupTitle => 'Įvestis';

  @override
  String get messagesMediaInputGroupDescription =>
      'Tinkinkite pranešimų įvesties nuostatas.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Šoninė juosta';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfigūruokite, kaip rodoma bendruomenės šoninė juosta.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Slėpti nutildytus kanalus pagal numatytuosius nustatymus';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automatiškai slėpti nutildytus kanalus šoninėje juostoje, kai prisijungiate prie naujų bendruomenių';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Slėpti nutildytus kanalus pagal numatytuosius nustatymus?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Naujose bendruomenėse, prie kurių prisijungsite, nutildyti kanalai bus automatiškai paslėpti. Ar norėtumėte šį nustatymą pritaikyti ir visoms esamoms bendruomenėms?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Nebeslėpti nutildytų kanalų pagal numatytuosius nustatymus?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Naujose bendruomenėse, prie kurių prisijungsite, nutildyti kanalai nebebus automatiškai slepiami. Ar norėtumėte rodyti nutildytus kanalus ir visose esamose bendruomenėse?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Taikyti visoms bendruomenėms';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Rodyti visose bendruomenėse';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Tik naujos bendruomenės';

  @override
  String get messagesMediaDisplaySectionTitle => 'Medijos rodymas';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Valdykite, kaip rodomi vaizdai, vaizdo įrašai ir kita medija. Visa medija yra pakeisto dydžio ir konvertuojama. Ypač dideli failai, kurių negalima suspausti į peržiūrą, nebus įterpti, nepaisant šių nuostatų.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Kai skelbiami kaip nuorodos į pokalbį';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Kai įkeliama tiesiai į $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Nuorodų peržiūros';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Valdykite, kaip svetainių nuorodos yra peržiūrimos pokalbyje';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Rodyti įterptuosius elementus ir svetainių nuorodų peržiūras';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakcijos';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfigūruoti jaustukų reakcijas į žinutes';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Rodyti jaustukų reakcijas prie žinučių';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Paslėptas turinys';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Valdyti, kaip rodomas paskelbtas turinys';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Rodyti paskelbtą turinį';

  @override
  String get messagesMediaSpoilersOnClickName => 'Spustelėjus';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Rodyti paslėptą turinį paspaudus';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Kanaluose, kuriuos moderuoju';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Visada rodyti paskelbtą turinį kanaluose, kuriuose turite leidimą „Tvarkyti žinutes“';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Visada';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Visada rodyti paslėptą turinį';

  @override
  String get messagesMediaSizeSectionTitle => 'Medijos dydžio nuostatos';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Tinkinti didžiausią įterptos ir pridėtos medijos rodymo dydį. Mažesni dydžiai naudoja mažiau ekrano vietos, o didesni rodo daugiau detalių.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Medija iš nuorodų (įterptiniai)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Įkeltos pridėtinės';

  @override
  String get messagesMediaSizeCompactName => 'Kompaktiškas (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Mažesnis medijos dydis';

  @override
  String get messagesMediaSizeComfortableName => 'Patogus (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Didesnis medijos dydis su daugiau detalių';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF elgsena';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Valdyti, kaip GIF failai įterpiami į pokalbį';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Automatiškai siųsti pasirinktus GIF';

  @override
  String get messagesMediaCameraUploadsSectionTitle =>
      'Nuotraukų iš kameros įkėlimas';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Pasirinkite, ar nuotraukos ir vaizdo įrašai, padaryti naudojant programos kamerą, bus saugomi jūsų įrenginyje';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Įrašyti į įrenginį';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Išraiškos automatinis užbaigimas (dvitaškio automatinis užbaigimas)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Valdykite, kas rodoma išraiškos automatinio užbaigimo laukelyje, kai rašote dvitaškį. Tinkinkite, kokie pasiūlymai rodomi, kad atitiktų jūsų nuostatas.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Rodyti numatytuosius jaustukus išraiškų automatiniame pildyme';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Rodyti pasirinktinius jaustukus išraiškų automatiniame pildyme';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Rodyti lipdukus išraiškų automatiniame pildyme';

  @override
  String get accessibilitySaturationTitle => 'Sodrumas';

  @override
  String get accessibilityVisualGroupTitle => 'Vaizdas';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Visada pabraukti nuorodas';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Rodyti alternatyvųjį tekstą prie paveikslėlių';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Rodyti alternatyvųjį tekstą po paveikslėliais, kai jis pasiekiamas.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Pritemdyti perbrauktą tekstą';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM žinučių peržiūros';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'DM žinučių peržiūros režimas';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Visos žinutės';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Rodyti žinučių peržiūras visuose DM pokalbiuose';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => 'Tik neskaityti DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Rodyti žinučių peržiūras tik DM su neskaitytomis žinutėmis';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Nėra';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Nerodyti žinučių peržiūrų DM sąraše';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Ekrano skaitytuvas';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Valdykite, kaip $productName veikia su ekrano skaitytuvais.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Skelbti naujas žinutes';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Leisti ekrano skaitytuvams pranešti apie naujas žinutes, kai jos gaunamos atidarytame kanale. Pranešimų garsai nepaveikiami.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekstas į kalbą';

  @override
  String get accessibilityTtsGroupDescription =>
      'Pasirinkite greitį, kuriuo bus skaitomas tekstas.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Kalbos atkūrimo greitis';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Paleisti pavyzdį';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Tylos pavyzdys';

  @override
  String get accessibilityPreviewButtonLabel => 'Peržiūros mygtukas';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Taip atrodo nuorodos: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Peržiūros vartotojas';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klaviatūra';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Rodyti fokusavimo žiedą pokalbio teksto laukelyje';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Klavišu Esc išeinama iš klaviatūros režimo';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Rodyti kontekstinio meniu sparčiuosius klavišus';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Patvirtinti prieš pradedant skambučius';

  @override
  String get accessibilityAnimationGroupTitle => 'Animacija';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Sumažintas judesys įjungtas, todėl turinio animacijos pagal numatytuosius nustatymus yra pristabdytos. Vis tiek galite jas vėl įjungti, kad jos būtų rodomos.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Leisti animuotus jaustukus';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'Automatiškai leisti GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Automatiškai leisti GIF, kai $productName yra aktyvus';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Leidžiama, nepaisant sumažinto judesio.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Pristabdyta dėl sumažinto judesio. Įjunkite, kad animuoti jaustukai būtų rodomi.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Pristabdyta dėl sumažinto judesio. Įjunkite, kad GIF failai būtų leidžiami.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Lipdukų animacijos';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Lipdukų animacijos nuostatos';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Visada animuoti';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Lipdukai visada bus animuoti';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animuoti sąveikaujant';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Lipdukai bus animuojami, kai juos paspausite';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Lipdukai bus animuojami, kai ant jų užvesite pelę arba su jais sąveikausite';

  @override
  String get accessibilityStickerNeverAnimateName => 'Niekada neanimuoti';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Lipdukai niekada nebus animuojami';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Visada animuojama, nepaisant sumažinto judesio.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Sumažintas judesys apriboja lipdukų animaciją iki sąveikos. Pasirinkite „visada animuoti“, kad nepaisytumėte.';

  @override
  String get accessibilityMotionGroupTitle => 'Judesys';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Sinchronizuoti sumažinto judesio nustatymą su sistema';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Naudoti šio įrenginio sistemos sumažinto judesio nuostatą arba tinkinti ją toliau.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Sumažinti judesį';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Išjungti animacijas ir perėjimus. Šiuo metu valdoma jūsų sistemos nustatymų.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Išjungti animacijas ir perėjimus visoje programėlėje.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animuoti jaustukai, GIF ir lipdukai lieka jūsų valioje animacijos skirtuke.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Pradėti skambutį?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Ar tikrai norite pradėti šį skambutį?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Pradėti skambutį';

  @override
  String get accessibilityTtsSampleDescription =>
      'Išklausykite pavyzdinę eilutę pasirinktu greičiu.';

  @override
  String get accessibilityTtsSampleText =>
      'Daktare, aš iš ateities. Atkeliavau čia jūsų išrastu laiko aparatu. Dabar man reikia jūsų pagalbos, kad grįžčiau į 1985 metus.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Šiame įrenginyje kalbos sintezė neprieinama.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Nepavyko atkurti kalbos. Bandykite dar kartą arba patikrinkite, ar veikia garso išvestis.';

  @override
  String get ttsSubstitutionUnknownUser => 'nežinomas naudotojas';

  @override
  String get ttsSubstitutionUnknownRole => 'nežinomas vaidmuo';

  @override
  String get ttsSubstitutionUnknownChannel => 'nežinomas kanalas';

  @override
  String get ttsSubstitutionCodeBlock => 'kodo blokas';

  @override
  String get ttsSubstitutionSpoiler => 'spoileris';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'jaustukas $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'pasvirasis brūkšnys $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName pasakė: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Atsakant į $replyAuthorName žinutę, $authorName parašė: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'išsiuntė lipduką';

  @override
  String get ttsSentAttachment => 'išsiuntė priedą';

  @override
  String ttsSentAttachments(int count) {
    return 'atsiųsta $count priedų';
  }

  @override
  String get ttsSentEmbed => 'išsiuntė įterptąjį turinį';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author išsiuntė $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Išsiuntė priedą';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username prisegė žinutę prie šio kanalo.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username pridėjo $userName į grupę.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username pridėjo ką nors į grupę.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username paliko grupę.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username pašalino $userName iš grupės.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username pašalino narį iš grupės.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username pakeitė kanalo pavadinimą į „$newName“.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username pakeitė kanalo pavadinimą.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username pakeitė kanalo piktogramą.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username pradėjo skambutį.';
  }

  @override
  String get systemCallJoinTheCall => 'Prisijungti prie skambučio';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username pradėjo skambutį, kuris truko $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Praleidote $username skambutį, kuris truko $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Praleistas $username skambutis.';
  }

  @override
  String get systemCallDurationFewSeconds => 'kelias sekundes';

  @override
  String get systemCallDurationMinute => 'minutę';

  @override
  String get systemCallDurationOneYear => '1 metus';

  @override
  String get systemCallDurationOneMonth => '1 mėnuo';

  @override
  String get systemCallDurationOneWeek => '1 savaitė';

  @override
  String get systemCallDurationOneDay => '1 diena';

  @override
  String get systemCallDurationOneHour => '1 valanda';

  @override
  String systemCallDurationYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metų',
      few: '$count metus',
      one: '$count metus',
    );
    return '$_temp0';
  }

  @override
  String systemCallDurationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mėnesių',
      few: '$count mėnesius',
      one: '$count mėnesį',
    );
    return '$_temp0';
  }

  @override
  String systemCallDurationWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count savaičių',
      few: '$count savaites',
      one: '$count savaitę',
    );
    return '$_temp0';
  }

  @override
  String systemCallDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dienų',
      few: '$count dienas',
      one: '$count dieną',
    );
    return '$_temp0';
  }

  @override
  String systemCallDurationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valandų',
      few: '$count valandas',
      one: '$count valandą',
    );
    return '$_temp0';
  }

  @override
  String systemCallDurationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minučių',
      few: '$count minutes',
      one: '$count minutę',
    );
    return '$_temp0';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Atnaujinkite „$productName“, kad galėtumėte peržiūrėti šią žinutę.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Balso ryšio patvirtinimas';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Jūs jau esate prisijungę prie šio balso kanalo iš $count kitų įrenginių. Ką norėtumėte daryti?',
      one:
          'Jūs jau esate prisijungę prie šio balso kanalo iš 1 kito įrenginio. Ką norėtumėte daryti?',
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
  String get voiceConnectionConfirmSwitch => 'Perjungti į šį įrenginį';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Tiesiog prisijungti (išlaikyti kitus ryšius)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nieko nedaryti, nenoriu prisijungti';

  @override
  String get voiceJoinFailedTitle => 'Nepavyko prisijungti prie balso';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nepavyko atjungti kitų jūsų įrenginių. Pabandykite dar kartą po akimirkos.';

  @override
  String get voiceChannelJoin => 'Prisijungti prie balso kanalo';

  @override
  String get voiceCallJoin => 'Prisijungti prie skambučio';

  @override
  String get voiceChannelJoinConnect => 'Prisijungti prie balso pokalbio';

  @override
  String get voiceChannelNoConnectPermission =>
      'Neturite leidimo prisijungti prie šio balso kanalo';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofonas, kamera ir bendrinamas ekrano turinys yra užšifruoti nuo galo iki galo.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofonas, kamera ir bendrinamas ekrano turinys yra užšifruoti nuo galo iki galo.';

  @override
  String get voiceChannelE2eeBroken =>
      'Šifravimas nuo galo iki galo nepasiekiamas, nes šiame balso kanale yra nepalaikomas dalyvis.';

  @override
  String get voiceCallE2eeBroken =>
      'Šifravimas nuo galo iki galo nepasiekiamas, nes šiame skambutyje yra nepalaikomas dalyvis.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Šis klientas turi būti atnaujintas prieš prisijungiant prie šio šifruoto skambučio.';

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
      'Nepavyko paleisti mikrofono. Jūs vis dar esate skambutyje.';

  @override
  String get voiceChannelStatusConnecting => 'Jungiamasi…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobilusis įrenginys';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Kompiuteris';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Bendruomenės nutildytas';

  @override
  String get voiceParticipantTooltipMuted => 'Nutildytas';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Bendruomenės apkurdintas';

  @override
  String get voiceParticipantTooltipDeafened => 'Garsas išjungtas';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Ryšys: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalyviai',
      one: '1 dalyvis',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Palikti';

  @override
  String get voiceControlMute => 'Nutildyti';

  @override
  String get voiceControlUnmute => 'Įjungti garsą';

  @override
  String get voiceControlDeafen => 'Išjungti garsą';

  @override
  String get voiceControlUndeafen => 'Įjungti garsą';

  @override
  String get voiceControlVideo => 'Vaizdo įrašas';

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
  String get voiceControlFlipCamera => 'Apversti kamerą';

  @override
  String get voiceControlScreenShare => 'Ekrano bendrinimas';

  @override
  String get voiceScreenShareNotificationText => 'Bendrinamas jūsų ekranas.';

  @override
  String get voiceControlDisconnect => 'Atjungti';

  @override
  String get voiceInChat => 'Balso pokalbyje';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Nepavyko prisijungti';

  @override
  String get voiceConnectionRetry => 'Bandyti dar kartą';

  @override
  String get voiceConnectionDismiss => 'Atmesti';

  @override
  String get voiceCallControlsSheetLabel => 'Balso skambučio valdikliai';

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
  String get voiceConnectionDisconnected => 'Atjungta';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Matuojamas delsos laikas...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Pereiti į „$channelSourceLabel“';
  }

  @override
  String get shellResizeSidebar => 'Keisti šoninės juostos dydį';

  @override
  String get voiceConnectionTitle => 'Balso ryšys';

  @override
  String get voiceConnectionAdvancedStats => 'Išplėstiniai';

  @override
  String get voiceShowCallAvatars => 'Rodyti skambučio avatarus';

  @override
  String get voiceShowConnectionId => 'Rodyti ryšio ID';

  @override
  String get voiceAudioProcessing => 'Garso apdorojimas';

  @override
  String get voiceConnectionSessionSection => 'Seansas';

  @override
  String get voiceConnectionDurationLabel => 'Trukmė';

  @override
  String get voiceConnectionParticipantsLabel => 'Dalyviai';

  @override
  String get voiceConnectionNetworkSection => 'Tinklas';

  @override
  String get voiceConnectionPingLabel => 'Delsa';

  @override
  String get voiceConnectionJitterLabel => 'Delsos svyravimas';

  @override
  String get voiceConnectionSendLabel => 'Siųsti';

  @override
  String get voiceConnectionReceiveLabel => 'Gauti';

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
    return '$bandwidth kbit/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Nutildyti mikrofoną';

  @override
  String get userAreaUnmuteMicrophone => 'Įjungti mikrofoną';

  @override
  String get userAreaUserSettings => 'Naudotojo nustatymai';

  @override
  String get voiceParticipantMenuViewProfile => 'Peržiūrėti profilį';

  @override
  String get voiceParticipantMenuReport => 'Pranešti';

  @override
  String get voiceParticipantMenuFocus => 'Sutelkti dėmesį į šį asmenį';

  @override
  String get voiceParticipantMenuUnfocus => 'Nebefokusuoti';

  @override
  String get voiceParticipantMenuCommunityMute => 'Nutildyti bendruomenėje';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Išjungti garsą bendruomenėje';

  @override
  String get voiceParticipantMenuUserVolume => 'Naudotojo garsumas';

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
  String get voiceParticipantMenuStreamVolume => 'Srauto garsumas';

  @override
  String get voiceParticipantMenuStopStreaming => 'Sustabdyti srautą';

  @override
  String get voiceControlChat => 'Pokalbis';

  @override
  String get voiceCallViewModeLabel => 'Rodinys';

  @override
  String get voiceCallViewModeGrid => 'Tinklelis';

  @override
  String get voiceCallViewModeFocus => 'Fokusas';

  @override
  String get voicePanelSettingsSectionTitle => 'Balso nustatymai';

  @override
  String get voicePanelUseEarpieceLabel => 'Naudoti ausinę';

  @override
  String get voiceOutputRouteSpeaker => 'Garsiakalbis';

  @override
  String get voiceOutputRouteEarpiece => 'Ausinė';

  @override
  String get voiceOutputRouteHeadset => 'Ausinės';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Keisti garso išvestį';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Rodyti tik vaizdo įrašus';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Rodyti tik dalyvius, kurie įjungę kamerą.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Rodyti mano kamerą';

  @override
  String get voicePrioritizeSpeakersLabel => 'Teikti pirmenybę kalbantiesiems';

  @override
  String get voiceTextChatShow => 'Rodyti pokalbį';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neskaitytos žinutės',
      one: '$count neskaityta žinutė',
    );
    return 'Rodyti pokalbį su $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Vaizdo įrašui reikalingas kameros leidimas.';

  @override
  String get voiceMicPermissionRequired =>
      'Leiskite prieigą prie mikrofono, kad šiame skambutyje galėtumėte įjungti mikrofoną.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nepavyko pradėti ekrano bendrinimo. Pabandykite dar kartą.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Ekrano bendrinimo leidimas buvo atmestas.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Ekrano bendrinimas nepasiekiamas šiame įrenginyje.';

  @override
  String get voiceWatchStream => 'Žiūrėti transliaciją';

  @override
  String get voiceStopWatching => 'Nustoti žiūrėti';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Nustoti žiūrėti dabartinį srautą';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Visas ekranas';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Išeiti iš viso ekrano';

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
    return 'Mastelis $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Transliuojate';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Jūsų srautas dalyviams yra tiesiogiai.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Užblokuoto naudotojo vaizdo įrašas';

  @override
  String get voiceLiveBadge => 'Tiesiogiai';

  @override
  String get dmVoiceViewCall => 'Peržiūrėti skambutį';

  @override
  String get dmVoiceCallFullScreen => 'Visas ekranas';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Atidaryti skambutį visame ekrane';

  @override
  String get dmVoiceStripStatusConnecting => 'Jungiamasi…';

  @override
  String get dmVoiceStripStatusInCall => 'Skambinama';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Balso skambutis';

  @override
  String get dmVoiceCallBarConnecting => 'Jungiamasi…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Tiesioginis skambutis';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Grupės skambutis';

  @override
  String get dmVoiceCallBarIssueFallback => 'Balso problema';

  @override
  String get dmVoiceFullscreenTitle => 'Balsas';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Balsas prijungtas';

  @override
  String get notificationsPageTitle => 'Pranešimai';

  @override
  String get notificationsFilterUnreads => 'Neskaityti';

  @override
  String get notificationsFilterMentions => 'Paminėjimai';

  @override
  String get notificationsBookmarksTooltip => 'Žymės';

  @override
  String get notificationsMentionFilterTooltip => 'Filtruoti paminėjimus';

  @override
  String get notificationsMentionFiltersTitle => 'Paminėjimų filtrai';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Įtraukti @everyone ir @here paminėjimus';

  @override
  String get notificationsMentionIncludeRoles =>
      'Įtraukti vaidmenų paminėjimus';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Įtraukti visus bendruomenės paminėjimus';

  @override
  String get notificationsNoUnreadTitle => 'Nėra neskaitytų žinučių';

  @override
  String get notificationsNoUnreadBody => 'Viskas peržiūrėta.';

  @override
  String get notificationsNoMentionsTitle => 'Nėra naujų paminėjimų';

  @override
  String get notificationsNoMentionsBody =>
      'Visi jūsų paminėjimai čia bus rodomi 7 dienas.';

  @override
  String get notificationsMentionsEndTitle => 'Pasiekėte pabaigą';

  @override
  String get notificationsMentionsEndBody =>
      'Matėte visus naujausius paminėjimus. Nesijaudinkite, netrukus čia atsiras daugiau.';

  @override
  String get notificationsJump => 'Pereiti';

  @override
  String get notificationsRemoveMentionTooltip => 'Pašalinti paminėjimą';

  @override
  String get notificationsViewAllUnread => 'Rodyti visus neperskaitytus';

  @override
  String get notificationsMarkAsRead => 'Pažymėti kaip perskaitytą';

  @override
  String get notificationsExpand => 'Išskleisti';

  @override
  String get notificationsCollapse => 'Sutraukti';

  @override
  String get notificationsMessageUnavailable => 'Šios žinutės nepavyko įkelti.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author paminėjo jus ($place):';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author atsakė jums ($place):';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author paminėjo jus:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author atsakė jums:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Atsakyti';

  @override
  String get notificationsRecentActivity => 'Naujausia veikla';

  @override
  String get notificationsRemoveNotification => 'Pašalinti pranešimą';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining simbolių liko';
  }

  @override
  String get characterCounterTooLong => 'Žinutė per ilga';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Žinutės gali būti iki $maxLengthString simbolių. Sutrumpinkite šią žinutę, kad galėtumėte ją išsiųsti.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining simbolių liko. Gaukite „$productName“, kad galėtumėte rašyti iki $premiumMaxLength simbolių.';
  }

  @override
  String get chatMessageFailedToSend => 'Nepavyko išsiųsti žinutės';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nepavyko išsiųsti žinutės. Palieskite, kad pamatytumėte parinktis.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Jūsų žinutė negalėjo būti pristatyta. Paprastai taip nutinka, jei nesidalinate bendruomene su gavėju arba gavėjas priima tiesioginius pranešimus tik iš draugų. Taip pat gali tekti pakoreguoti savo tiesioginių pranešimų privatumo nustatymus skiltyje $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Jūsų žinutės nepavyko pristatyti. Norėdami siųsti tiesiogines žinutes, turite užregistruoti savo paskyrą.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Jūsų žinutės nepavyko pristatyti. Norėdami siųsti žinutes, turite užregistruoti savo paskyrą.';

  @override
  String get chatSendFailureContentBlocked =>
      'Jūsų žinutė nebuvo pristatyta, nes ją pažymėjo mūsų saugos sistemos. Jei manote, kad tai klaida, susisiekite su palaikymo komanda.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Jūsų žinutė nebuvo pristatyta, nes ją pažymėjo mūsų saugos sistemos. Jei manote, kad tai klaida, susisiekite su šios instancijos administratoriais.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Jūsų žinutė negalėjo būti pristatyta, nes joje yra suaugusiems skirtų jaustukų ar lipdukų, kurie neleidžiami šiame kontekste.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Šią žinutę matote tik jūs.';

  @override
  String get chatClientSystemDismiss => 'Atmesti';

  @override
  String get privacyDashboardCommunicationSection => 'Bendravimas';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profilio privatumas';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Draugai ir tiesioginės žinutės';

  @override
  String get privacyDashboardActivitySharingSection => 'Dalijimasis veikla';

  @override
  String get privacyDashboardSensitiveContentSection => 'Jautrus turinys';

  @override
  String get privacyDashboardDataExportSection => 'Duomenų eksportavimas';

  @override
  String get privacyDashboardDataDeletionSection => 'Duomenų ištrynimas';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Kas gali matyti visą jūsų profilį';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Draugai ir visos bendruomenės';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Visas jūsų profilis matomas draugams ir visiems jūsų bendruomenių nariams';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Tik draugai ir mažos bendruomenės';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Visas jūsų profilis matomas draugams ir bendruomenių, turinčių 200 ar mažiau narių, nariams';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Tik draugai';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Visas jūsų profilis matomas tik jūsų draugams';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Draugystės užklausos';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Visi';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Draugų draugai';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Bendruomenės nariai';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Tiesioginės žinutės';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Leisti tiesiogines žinutes iš bendruomenės narių';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Leisti tiesiogines žinutes iš bendruomenės botų';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Gaunamieji skambučiai';

  @override
  String get privacyDashboardAllowedCallers => 'Leidžiami skambintojai';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokuoti visus gaunamus skambučius';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Leiskite skambinti tik draugams (rekomenduojama)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Leisti draugams ir papildomoms grupėms, kurias pasirenkate';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Leisti visiems skambinti jums, net nepažįstamiems žmonėms';

  @override
  String get privacyDashboardAdditionalGroups => 'Papildomos grupės';

  @override
  String get privacyDashboardRingBehavior => 'Skambučio elgsena';

  @override
  String get privacyDashboardSilentCalls => 'Tylūs skambučiai iš visų';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Kas gali jus pridėti prie grupinių pokalbių';

  @override
  String get privacyDashboardAllowedInvites => 'Leidžiami kvietimai';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Niekas negali jūsų pridėti į grupės pokalbius be jūsų sutikimo';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Leisti tik draugams pridėti jus be prašymo (rekomenduojama)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Leisti draugams ir papildomoms grupėms jus pridėti';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Leisti bet kam pridėti jus į grupės pokalbius be prašymo';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Balso aktyvumas skiltyje „Aktyvūs dabar“';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Bendrinti balso aktyvumą su draugais';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Bendrinti balso aktyvumą su visais draugais?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Nebesidalyti balso aktyvumu su visais draugais?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Netrukus pradėsite bendrinti savo balso aktyvumą su visais draugais, įskaitant būsimus. Apie tai bus pranešta visiems ir tai vėl galėsite pakeisti tik po 24 valandų.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Ketinate nustoti bendrinti savo balso aktyvumą su visais savo draugais, įskaitant būsimus. Apie tai bus pranešta visiems ir tai vėl galėsite pakeisti tik po 24 valandų.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Taip, bendrinti su visais draugais';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Taip, nebebendrinti';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Vėl bus pasiekiama po $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Balso aktyvumo bendrinimas atnaujintas';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Šiuo metu nepavyko atnaujinti balso aktyvumo bendrinimo';

  @override
  String get privacyDashboardDataExportDesc =>
      'Sukursite atsisiunčiamą savo paskyros duomenų archyvą, įskaitant žinutes ir priedų URL. Dauguma žmonių renkasi viską, bet toliau galite susiaurinti apimtį.';

  @override
  String get privacyDashboardExportMyData => 'Eksportuoti mano duomenis';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Visam laikui pašalinkite žinutes, kurias išsiuntėte DM, grupės DM ir bendruomenėse. Darbas vykdomas fone, o kai jis bus baigtas, gausite DM.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Ištrinti mano žinutes';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Leisti tiesiogines žinutes iš bendruomenės narių?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokuoti bendruomenės narių tiesiogines žinutes?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Leisti botams siųsti jums tiesiogines žinutes?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blokuoti botų siunčiamas tiesiogines žinutes?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Ar taip pat norite leisti tiesiogines žinutes iš esamų bendruomenių narių?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Ar taip pat norite blokuoti tiesiogines žinutes iš esamų bendruomenių narių?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Ar taip pat norite leisti botams iš esamų bendruomenių siųsti jums tiesiogines žinutes?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Ar norite blokuoti robotus ir iš esamų bendruomenių?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Taip pat galite pakeisti šį nustatymą kiekvienai bendruomenei ilgai paspaudę bendruomenės pavadinimą ir pasirinkę „Privatumo nustatymai“.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Leisti visoms bendruomenėms';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blokuoti visose bendruomenėse';

  @override
  String get privacyDashboardDmConfirmSkip => 'Praleisti šį žingsnį';

  @override
  String get privacyDashboardDataRequestGoBack => 'Grįžti';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Eksportuoti mano duomenis';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Ištrinti mano žinutes';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Apdorosime tai kuo greičiau. Gausite el. laišką, kai archyvas bus paruoštas.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Apdorosime tai kuo greičiau. Kai bus atlikta, gausite iš mūsų tiesioginę žinutę.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Ką įtraukti';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Viskas';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Eksportuoti visas kada nors išsiųstas žinutes, taip pat visus paskyros nustatymus, narystes ir metaduomenis.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Atskiras pasirinkimas';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Pasirinkite, kokius pokalbių tipus, bendruomenes ir laikotarpį įtraukti į archyvą.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Pasirinkite, ką įtraukti';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Pasirinkite, kokių tipų pokalbius išvalyti.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Tik vietos, kurių nebegaliu pasiekti';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Ištrinti žinutes tik iš bendruomenių ir grupės DM, iš kurių išėjote arba buvote pašalinti.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Kurie pokalbiai';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Nurodykite, kokius pokalbius norite įtraukti.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Atviri DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Uždaryti DM pokalbiai';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Grupės DM';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Bendruomenės';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Kurios bendruomenės';

  @override
  String get privacyDashboardDataRequestGuildFilterMode =>
      'Bendruomenės filtras';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Įtraukti visus, išskyrus pasirinktus';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Tik pasirinkti';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Šiuo metu nesate jokioje bendruomenėje.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Laikotarpis';

  @override
  String get privacyDashboardDataRequestDateMode => 'Laikotarpis';

  @override
  String get privacyDashboardDataRequestAllTime => 'Visas laikotarpis';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Pasirinktinis laikotarpis';

  @override
  String get privacyDashboardDataRequestStartDate => 'Pradžios data';

  @override
  String get privacyDashboardDataRequestEndDate => 'Pabaigos data';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Palikite bet kurį laukelį tuščią, kad ta laikotarpio riba liktų neribota.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Pasirinkite bent vieną pokalbių tipą, kurį norite įtraukti.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Pradžios data turi būti ankstesnė už pabaigos datą.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Peržiūrėti ir patvirtinti';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Sukursime atsisiunčiamą archyvą su visomis jūsų kada nors išsiųstomis žinutėmis ir atsiųsime jums el. laišką, kai jis bus paruoštas. Atsisiuntimo nuoroda tame el. laiške nustos galioti po 7 dienų.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Sukursime atsisiunčiamą archyvą, atitinkantį toliau nurodytus filtrus, ir atsiųsime jums el. laišką, kai jis bus paruoštas. Atsisiuntimo nuoroda tame el. laiške nustos galioti po 7 dienų.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Visam laikui ištrinti žinutes, atitinkančias toliau nurodytus filtrus. Šio veiksmo anuliuoti negalima.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Kai tik tai prasidės, atkurti nebebus įmanoma. Baigus procesą, atsiųsime jums tiesioginę žinutę.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Prašyti eksporto';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Ištrinti žinutes';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Sritis';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Pokalbiai';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Bendruomenės';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Laikotarpis';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Nėra';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Nuo $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Iki $end';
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
      other: '$count bendruomenes',
      one: '$count bendruomenę',
    );
    return 'Visos, išskyrus $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bendruomenės',
      one: '$count bendruomenė',
    );
    return 'Tik $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Atviros tiesioginės žinutės';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Uždarytos tiesioginės žinutės';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Tiesioginės žinutės (atidarytos ir uždarytos)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Grupės DM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Bendruomenės';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours valandos',
      one: '$hours valanda',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutės',
      one: '$minutes minutė',
    );
    return '$_temp0 ir $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours valandų',
      few: '$hours valandos',
      one: '$hours valanda',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minučių',
      few: '$minutes minutės',
      one: '$minutes minutė',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundžių',
      few: '$seconds sekundės',
      one: '$seconds sekundė',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'Nepavyko įkelti privatumo nuostatų';

  @override
  String get privacyDashboardRetry => 'Bandykite dar kartą';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nepavyko įrašyti jautraus turinio nuostatų.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Nepavyko užbaigti užklausos.';

  @override
  String get chatMessageDeleteFailed => 'Nepavyko ištrinti';

  @override
  String get chatMessageAddReaction => 'Pridėti reakciją';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint =>
      'Dukart bakstelėkite žinutę, kad sureaguotumėte';

  @override
  String get doubleTapEditHint =>
      'Dukart bakstelėkite savo žinutę, kad ją redaguotumėte';

  @override
  String get doubleTapReactionEdit => 'Redaguoti';

  @override
  String get doubleTapReactionEditTitle => 'Redaguoti numatytąjį';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Pasirinkite dukart palietus siunčiamą jaustuką';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gestai';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Konfigūruokite dvigubą bakstelėjimą ir perbraukimą žinutėse.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reakcijos jaustukas';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Naudojamas, kai dvigubas bakstelėjimas prideda reakciją.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Dvigubo bakstelėjimo veiksmas';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Pridėti reakciją';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Prideda jūsų numatytąjį dvigubo bakstelėjimo jaustuką kaip reakciją.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Redaguoti žinutę';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Atidaro redaktorių jūsų išsiųstose žinutėse. Kitoms žinutėms tai neturi įtakos.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nieko';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dvigubas bakstelėjimas išjungtas.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Perbraukimas iš dešinės į kairę';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Perbraukti ir atsakyti';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Perbraukite žinutę, kad atsakytumėte, o savo žinutes redaguokite palaikę.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Rodyti kanalo informaciją';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Perbraukite žinutę arba bakstelėkite kanalo antraštę, kad atidarytumėte kanalo informaciją šoniniame skydelyje.';

  @override
  String get chatMessageEdit => 'Redaguoti žinutę';

  @override
  String get chatMessageReply => 'Atsakyti';

  @override
  String get notificationReplyPlaceholder => 'Žinutė';

  @override
  String get notificationReplyFailed => 'Nepavyko išsiųsti atsakymo';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Žinutės';

  @override
  String get notificationChannelDirectMessages => 'Asmeninės žinutės';

  @override
  String get notificationChannelForumPosts => 'Nauji forumo įrašai';

  @override
  String get notificationChannelMessagesSilent => 'Žinutės be garso';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Asmeninės žinutės be garso';

  @override
  String get notificationChannelDescription => 'Žinutės ir įspėjimai';

  @override
  String get notificationNewMessageFallback => 'Nauja žinutė';

  @override
  String get notificationLocalUserName => 'Aš';

  @override
  String get notificationGroupDmTitle => 'Grupės pokalbis';

  @override
  String get notificationUnknownSender => 'Nežinoma';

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
  String get chatMessageForward => 'Persiųsti';

  @override
  String get forwardMessageTitle => 'Persiųsti žinutę';

  @override
  String get forwardSearchHint => 'Ieškoti kanalų ar tiesioginių žinučių';

  @override
  String get forwardDirectMessagesSection => 'Tiesioginės žinutės';

  @override
  String get forwardCommentHint => 'Pridėti komentarą (pasirinktinai)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Siųsti ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Kanalų nerasta';

  @override
  String get forwardSuccessToast => 'Žinutė persiųsta';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentarai nepasiekiami, nes pasirinktame kanale įjungtas lėtasis režimas.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Laukiama, kol pasibaigs lėtasis režimas viename ar keliuose pasirinktuose kanaluose.';

  @override
  String get slowmodeRateLimitedTitle => 'Lėtasis režimas aktyvus';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Įjungtas lėtasis režimas – prieš siųsdami kitą palaukite $duration.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Tiesioginis įkėlimas išjungtas lėtojo režimo metu.';

  @override
  String get shareMediaTitle => 'Bendrinti su';

  @override
  String get shareMediaMessageHint => 'Pridėkite pasirenkamą žinutę…';

  @override
  String get shareMediaSendButton => 'Siųsti';

  @override
  String get shareMediaSuccessToast => 'Medija bendrinama';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Bendrinta į $count paskirties vietas';
  }

  @override
  String get shareMediaFailedToast => 'Nepavyko bendrinti medijos';

  @override
  String get forwardDestinationNoSendPermission =>
      'Negalite čia siųsti žinučių';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Negalite čia įterpti nuorodų';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Negalite čia pridėti failų';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Šioje bendruomenėje žinučių siuntimas išjungtas';

  @override
  String get forwardDestinationTimedOut =>
      'Jums taikomas laiko apribojimas šioje bendruomenėje';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Lėtasis režimas – palaukite $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopijuoti žinutę';

  @override
  String get chatMessageCopyEmbedText => 'Nukopijuoti įterptojo teksto turinį';

  @override
  String get chatMessageTranslate => 'Versti';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Išversta iš $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Žiūrėti originalą';

  @override
  String get chatMessageSeeTranslation => 'Peržiūrėti vertimą';

  @override
  String get chatMessageTranslating => 'Verčiama…';

  @override
  String get chatMessageTranslateFailed => 'Nepavyko išversti šio pranešimo.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Vertimas nepasiekiamas šiame įrenginyje.';

  @override
  String get chatMessageSpeak => 'Perskaityti žinutę';

  @override
  String get chatMessageStopSpeaking => 'Nustoti skaityti';

  @override
  String get chatMessagePin => 'Prisegti žinutę';

  @override
  String get chatMessageUnpin => 'Atsegti žinutę';

  @override
  String get chatMessageUnpinIt => 'Atsegti';

  @override
  String get chatMessageBookmark => 'Pažymėti žinutę';

  @override
  String get chatMessageRemoveBookmark => 'Pašalinti žymę';

  @override
  String get chatMessageMarkAsUnread => 'Pažymėti kaip neperskaitytą';

  @override
  String get chatMessageCopyMessageLink => 'Kopijuoti žinutės nuorodą';

  @override
  String get chatMessageOpenLink => 'Atidaryti nuorodą';

  @override
  String get chatMessageCopyLink => 'Kopijuoti nuorodą';

  @override
  String get chatMessageCopyMessageId => 'Kopijuoti žinutės ID';

  @override
  String get chatMessageViewReactions => 'Peržiūrėti reakcijas';

  @override
  String get chatMessageRemoveAllReactions => 'Pašalinti visas reakcijas';

  @override
  String get chatMessageDebug => 'Derinti žinutę';

  @override
  String get messageAlertNote => 'Pastaba';

  @override
  String get messageAlertTip => 'Patarimas';

  @override
  String get messageAlertImportant => 'Svarbu';

  @override
  String get messageAlertWarning => 'Įspėjimas';

  @override
  String get messageAlertCaution => 'Atsargiai';

  @override
  String get chatMessageDebugSheetTitle => 'Derinti žinutę';

  @override
  String get chatMessageDebugCopyJson => 'Kopijuoti JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Žinutės JSON nukopijuota į iškarpinę';

  @override
  String get chatReactionsSheetTitle => 'Reakcijos';

  @override
  String get chatReactionsSheetEmpty => 'Dar niekas nepridėjo šios reakcijos.';

  @override
  String get chatReactionAddFailed => 'Nepavyko pridėti reakcijos';

  @override
  String get chatReactionRemoveFailed => 'Nepavyko pašalinti reakcijos';

  @override
  String get chatMessageReport => 'Pranešti apie žinutę';

  @override
  String get reportFlowTitleMessage => 'Pranešti apie žinutę';

  @override
  String get reportFlowTitleUserProfile => 'Pranešti apie profilį';

  @override
  String get reportFlowTitleCommunity => 'Pranešti apie bendruomenę';

  @override
  String get reportFlowSummaryTitle => 'Peržiūrėkite savo pranešimą';

  @override
  String get reportFlowSummarySubtitle =>
      'Įsitikinkite, kad viskas atrodo gerai, prieš siųsdami.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Praneškite tik tai, ką sąžiningai laikote taisyklių pažeidimu. Piktnaudžiavimas pranešimais prieštarauja mūsų $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'bendruomenės gairių';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Praneškite tik tai, ką sąžiningai laikote taisyklių pažeidimu, ir prašome nesiųsti to paties pranešimo du kartus.';

  @override
  String get reportFlowSelectedMessage => 'Žinutė, apie kurią pranešate';

  @override
  String get reportFlowSelectedPerson => 'Asmuo, apie kurį pranešate';

  @override
  String get reportFlowSelectedCommunity => 'Bendruomenė, apie kurią pranešate';

  @override
  String get reportFlowReportCategory => 'Jūsų atsakymai';

  @override
  String get reportFlowSubmit => 'Siųsti pranešimą';

  @override
  String get reportFlowBack => 'Atgal';

  @override
  String get reportFlowNext => 'Kitas';

  @override
  String get reportFlowDone => 'Atlikta';

  @override
  String get reportFlowThankYouTitle => 'Pranešimas išsiųstas';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Ačiū, kad atkreipėte į tai dėmesį';

  @override
  String reportFlowThankYouBody(String productName) {
    return '„$productName“ saugos komanda peržiūrės jūsų pranešimą. Mes neatskleisime, kad jį pateikėte jūs.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Šios instancijos administratoriai peržiūrės jūsų pranešimą. Mes neatskleisime, kad jį pateikėte jūs.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Dėkojame, kad mums pranešėte. Tai savaime nepažeidžia mūsų taisyklių, todėl pranešimo nesiuntėme. Jei tai nukreipta prieš kokį nors asmenį arba vartojami įžeidžiantys epitetai, praneškite apie tai dar kartą ir pasirinkite „Įžeidžiantis ar žalingas turinys“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Dėkojame, kad mums pranešėte. Tai savaime nepažeidžia mūsų taisyklių, todėl pranešimo nesiuntėme.';

  @override
  String get reportFlowMoreYouCanDo => 'Jūsų galimybės';

  @override
  String reportFlowBlockName(String name) {
    return 'Blokuoti $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Paslepia šio naudotojo žinutes ir neleidžia rašyti jums';

  @override
  String get reportFlowBlockButton => 'Blokuoti';

  @override
  String get reportFlowBlockedButton => 'Užblokuota';

  @override
  String get reportFlowUrgentBanner =>
      'Jei kam nors gresia tiesioginis pavojus, pirmiausia kreipkitės į vietines pagalbos tarnybas.';

  @override
  String get reportFlowLoadFailed => 'Nepavyko įkelti pranešimo formos.';

  @override
  String get reportFlowTryAgain => 'Bandyti dar kartą';

  @override
  String get reportFlowOutdated =>
      'Pranešimo forma pasikeitė. Pradėkite iš naujo.';

  @override
  String get reportFlowAlreadyReported => 'Jau pranešėte apie šią žinutę.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Jau šiandien pranešėte apie šį profilį.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Jau pranešėte apie šią bendruomenę.';

  @override
  String get reportFlowRateLimited =>
      'Siunčiate pranešimus per greitai. Bandykite vėliau.';

  @override
  String get reportFlowSubmitFailed =>
      'Nepavyko išsiųsti jūsų pranešimo. Bandykite dar kartą.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Norėdami siųsti pranešimus, užregistruokite paskyrą ir patvirtinkite el. pašto adresą.';

  @override
  String get chatMessageSuppressEmbeds => 'Slėpti įterptuosius elementus';

  @override
  String get chatMessageUnsuppressEmbeds => 'Rodyti įterptuosius elementus';

  @override
  String get chatMessageDelete => 'Ištrinti žinutę';

  @override
  String get chatMessageDeleteConfirmTitle => 'Ištrinti žinutę';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Ar tikrai norite ištrinti šią žinutę?';

  @override
  String get chatMessageDeleteAttachment => 'Ištrinti priedą';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Ar tikrai norite ištrinti šį priedą?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Redaguoti alternatyvųjį tekstą';

  @override
  String get chatMessageMore => 'Daugiau';

  @override
  String get chatEditingMessage => 'Redaguojama žinutė';

  @override
  String get chatReplyOriginalDeleted => 'Originali žinutė buvo ištrinta';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Nepavyko įkelti originalios žinutės';

  @override
  String get chatReplyAttachedMedia => 'Žinutėje yra pridėta medija';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count užblokuotos žinutės',
      one: '1 užblokuota žinutė',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galimi šlamštininko pranešimai',
      one: '1 galimas šlamštininko pranešimas',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Atsakymas paslėptas, nes pradinės žinutės autorius užblokuotas.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Atsakymas paslėptas, nes pradinės žinutės autorius pažymėtas kaip šlamšto siuntėjas.';

  @override
  String get devMarkAsSpamLocally =>
      'Pažymėti kaip šlamštą (tik šiame įrenginyje)';

  @override
  String get devIgnoreSpamFlag => 'Nepaisyti šlamšto žymės';

  @override
  String get chatMessagesLoadError => 'Nepavyko įkelti žinučių.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Nepavyko įkelti žinučių';

  @override
  String get chatReplyMentionOverrideTitle => 'Pakeisti paminėjimo nuostatą?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname pageidauja, kad atsakymai būtų siunčiami su @paminėjimu. Vis tiek siųsti be paminėjimo?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname pageidauja atsakymų be @paminėjimo. Vis tiek siųsti su paminėjimu?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Nepaisyti nuostatos';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Spustelėkite, kad nepaminėtumėte naudotojo, kuriam atsakote.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Spustelėkite, kad paminėtumėte naudotoją, kuriam atsakote.';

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
      'Paminėti atsakytą vartotoją';

  @override
  String get chatReplyMentionOn => 'ĮJUNGTA';

  @override
  String get chatReplyMentionOff => 'IŠJUNGTA';

  @override
  String chatReplyingTo(String authorName) {
    return 'Atsakoma $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Persiųsta iš $source';
  }

  @override
  String get chatForwardedLabel => 'Persiųsta';

  @override
  String get chatForwardedFromLabel => 'Persiųsta iš';

  @override
  String get chatReplyCancel => 'Atšaukti atsakymą';

  @override
  String get chatEditMessageHint => 'Redaguoti žinutę';

  @override
  String get chatEditNoChanges => 'Nėra išsaugotinų pakeitimų';

  @override
  String get chatEditFailed => 'Nepavyko atnaujinti jūsų žinutės';

  @override
  String get chatEditFailedEditAgain => 'Redaguoti dar kartą';

  @override
  String get chatChannelNotReady =>
      'Šis kanalas dar neparuoštas. Pabandykite dar kartą po akimirkos.';

  @override
  String get chatMessageEdited => '(redaguota)';

  @override
  String get chatMessageSilent => 'Tai buvo @silent žinutė.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Šiandien $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Vakar $time';
  }

  @override
  String get mediaViewerImagePreview => 'Vaizdo peržiūra';

  @override
  String get mediaViewerClose => 'Uždaryti medijos peržiūrą';

  @override
  String get mediaViewerOpenInBrowser => 'Atidaryti naršyklėje';

  @override
  String get mediaViewerOptions => 'Medijos parinktys';

  @override
  String get mediaViewerCopyLink => 'Kopijuoti nuorodą';

  @override
  String get mediaViewerForward => 'Persiųsti';

  @override
  String get mediaViewerZoomIn => 'Didinti';

  @override
  String get mediaViewerZoomOut => 'Mažinti';

  @override
  String get mediaViewerPreviousAttachment => 'Ankstesnis priedas';

  @override
  String get mediaViewerNextAttachment => 'Kitas priedas';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Priedas $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Atmesti';

  @override
  String get videoPlayerPlay => 'Leisti';

  @override
  String get videoPlayerPause => 'Pristabdyti';

  @override
  String get videoPlayerVolume => 'Garsumas';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Atkūrimo greitis ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Visas ekranas';

  @override
  String get chatAttachmentVideoToggleControls => 'Perjungti vaizdo valdiklius';

  @override
  String get chatAttachmentVideoMute => 'Nutildyti vaizdo įrašą';

  @override
  String get chatAttachmentVideoUnmute => 'Įjungti vaizdo įrašo garsą';

  @override
  String get chatAttachmentVideoPlay => 'Leisti vaizdo įrašą';

  @override
  String get chatAttachmentVideoPause => 'Pristabdyti vaizdo įrašą';

  @override
  String get chatAttachmentVideoProgress => 'Vaizdo įrašo eiga';

  @override
  String get chatVideoPlaybackFailed => 'Nepavyko paleisti šio vaizdo įrašo.';

  @override
  String get chatImageCouldNotLoad => 'Nepavyko įkelti šio paveikslėlio.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Pranešti naudotojams, turintiems šį vaidmenį ir leidimą matyti šį kanalą.';

  @override
  String get composerAutocompleteSuggestions => 'Pasiūlymai';

  @override
  String get composerAutocompleteCommandsHeading => 'Komandos';

  @override
  String get composerAutocompleteChoicesHeading => 'Pasirinkimai';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Pasirenkami argumentai';

  @override
  String get composerAutocompleteStickersHeading => 'Lipdukai';

  @override
  String get composerAutocompleteEmojisHeading => 'Jaustukai';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'ai';

  @override
  String get composerAutocompleteNoGifs => 'Nepridedu GIF\'ų';

  @override
  String get composerCommandShrugDescription =>
      'Prideda ¯\\_(ツ)_/¯ prie jūsų žinutės.';

  @override
  String get composerCommandTableflipDescription =>
      'Prideda (╯°□°)╯︵ ┻━┻ prie jūsų žinutės.';

  @override
  String get composerCommandUnflipDescription =>
      'Prideda ┬─┬ ノ( ゜-゜ノ) prie jūsų žinutės.';

  @override
  String get composerCommandMeDescription =>
      'Siųsti veiksmo žinutę (apgaubia kursyvu).';

  @override
  String get composerCommandSpoilerDescription =>
      'Siųsti žinutę su paslėptu tekstu (įterpia paslėpto teksto žymas).';

  @override
  String get composerCommandTtsDescription => 'Siųsti teksto į kalbą žinutę.';

  @override
  String get composerCommandNickDescription =>
      'Pakeiskite savo slapyvardį šioje bendruomenėje.';

  @override
  String get composerCommandKickDescription =>
      'Išmesti narį iš šios bendruomenės.';

  @override
  String get composerCommandBanDescription =>
      'Užblokuoti narį šioje bendruomenėje.';

  @override
  String get composerCommandMsgDescription =>
      'Siųsti tiesioginę žinutę naudotojui.';

  @override
  String get composerCommandSavedDescription =>
      'Siųsti išsaugotą medijos elementą.';

  @override
  String get composerCommandStickerDescription => 'Siųsti lipduką.';

  @override
  String get composerCommandGifDescription => 'Ieškoti ir siųsti GIF.';

  @override
  String get composerCommandMemberOption => 'Narys, į kurį bus nukreipta.';

  @override
  String get composerCommandReasonOption => 'Priežastis (pasirinktinai).';

  @override
  String get composerCommandMessageOption => 'Žinutė, kurią reikia išsiųsti.';

  @override
  String get composerCommandQueryOption => 'Ko ieškoti.';

  @override
  String get composerCommandNicknameOption =>
      'Jūsų naujas slapyvardis arba palikite tuščią, kad jį atstatytumėte.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Kokią naujausios nario žinučių istorijos dalį ištrinti.';

  @override
  String get composerCommandDeleteMessagesNone => 'Neištrinti jokių';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Ankstesnių $count dienų';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Paskutinės 24 valandos';

  @override
  String get composerCommandOptionRequired =>
      'Ši parinktis privaloma. Įveskite reikšmę.';

  @override
  String get composerCommandClear => 'Išvalyti komandą';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Šioje bendruomenėje savo slapyvardį pakeitėte iš **$previousNickname** į **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Nežinomas naudotojas';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nepavyko nusiųsti žinutės **$username**. Galbūt jie išjungė tiesioginius pranešimus arba jus užblokavo.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count daugiau';
  }

  @override
  String get addGuildModalTitle => 'Pridėti bendruomenę';

  @override
  String get addGuildModalLandingDescription =>
      'Sukurti naują bendruomenę arba prisijungti prie esamos.';

  @override
  String get addGuildCreateCommunity => 'Kurti bendruomenę';

  @override
  String get addGuildJoinCommunity => 'Prisijungti prie bendruomenės';

  @override
  String get addGuildImportDiscordTemplate => 'Importuoti Discord šabloną';

  @override
  String get addGuildJoinTitle => 'Prisijungti prie bendruomenės';

  @override
  String get addGuildJoinDescription =>
      'Įveskite kvietimo nuorodą, kad prisijungtumėte prie bendruomenės.';

  @override
  String get addGuildInviteLinkLabel => 'Kvietimo nuoroda';

  @override
  String get addGuildJoinSubmit => 'Prisijungti prie bendruomenės';

  @override
  String get addGuildInviteInvalid =>
      'Šis kvietimas negalioja arba baigėsi jo galiojimo laikas.';

  @override
  String get addGuildCreateTitle => 'Sukurti bendruomenę';

  @override
  String get addGuildCreateDescription =>
      'Sukurkite bendruomenę, kurioje galėsite bendrauti su draugais.';

  @override
  String get addGuildCreateNameLabel => 'Bendruomenės pavadinimas';

  @override
  String get addGuildCreateSubmit => 'Kurti bendruomenę';

  @override
  String get addGuildCreateFailed =>
      'Nepavyko sukurti bendruomenės. Pabandykite dar kartą.';

  @override
  String get addGuildCreateClaimTitle => 'Užregistruokite paskyrą';

  @override
  String get addGuildCreateClaimDescription =>
      'Prieš kurdami bendruomenę turite užregistruoti savo paskyrą.';

  @override
  String get addGuildCreateVerifyTitle => 'Patvirtinkite savo el. paštą';

  @override
  String get addGuildCreateVerifyDescription =>
      'Prieš kurdami bendruomenę, turite patvirtinti savo el. pašto adresą.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animuotų piktogramų negalima naudoti kuriant naują bendruomenę. Naudokite statinį paveikslėlį.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Kurdamas bendruomenę, sutinki laikytis ir palaikyti ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Bendruomenės „$productName“ gairės';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Ši instancija yra vienos bendruomenės, todėl papildomų bendruomenių sukurti negalima.';

  @override
  String get addGuildCreateChangeIcon => 'Keisti piktogramą';

  @override
  String get addGuildCreateIconLabel => 'Bendruomenės piktograma';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Daugiausia 10 MB. Rekomenduojama: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Įklijuokite Discord šablono URL, kad importuotumėte jo struktūrą į naują bendruomenę.';

  @override
  String get addGuildImportUrlLabel => 'Šablono URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Įveskite galiojantį „Discord“ šablono URL arba kodą.';

  @override
  String get addGuildImportFetchFailed =>
      'Nepavyko gauti bendruomenės šablono. Šablono gali nebūti arba išorinė tarnyba nepasiekiama.';

  @override
  String get addGuildImportInvalidResponse =>
      'Tai neatrodo kaip tinkamas šablono atsakymas.';

  @override
  String get addGuildImportTemplateLabel => 'Šablonas';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount teksto, $voiceChannelCount balso, $categoryCount kategorijų, $roleCount vaidmenų';
  }

  @override
  String get addGuildImportRemoveIcon => 'Pašalinti piktogramą';

  @override
  String get addGuildImportTemplateInvalid =>
      'Bendruomenės šablono duomenys neteisingi arba sugadinti.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Pašalinti visas reakcijas';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Ar tikrai norite pašalinti visas reakcijas iš šios žinutės?';

  @override
  String get chatMessagePinConfirm => 'Prisegti';

  @override
  String get chatMessagePinConfirmDescription =>
      'Prisegti šią žinutę prie kanalo, kad visi matytų.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Atsegti žinutę';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Išsiųsti šį prisegimą atgal į praeitį?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username prisegė $messageLink šiame kanale. Žr. $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'žinutę';

  @override
  String get systemPinMessageAllPinsLink => 'visas prisegtas žinutes';

  @override
  String get channelPinsEmptyTitle => 'Nėra prisegtų žinučių';

  @override
  String get channelPinsEmptyDescription => 'Prisegtos žinutės rodomos čia.';

  @override
  String get channelDetailsFallbackTitle => 'Išsami informacija';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grupės DM · $count nariai';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Uždaryti pokalbį su $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Palikti $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanalo nustatymai';

  @override
  String get channelDetailsGroupSettingsTitle => 'Grupės nustatymai';

  @override
  String get channelDetailsDmSettingsTitle => 'DM nustatymai';

  @override
  String get channelDetailsInvitePeople => 'Kviesti žmones';

  @override
  String get channelDetailsCopyLink => 'Kopijuoti nuorodą';

  @override
  String get channelMenuCopyChannelLink => 'Kopijuoti kanalo nuorodą';

  @override
  String get channelMenuCopyRedirectLink => 'Nukopijuoti perkėlimo nuorodą';

  @override
  String get channelDetailsAddFriendsToGroup => 'Pridėti draugų į grupę';

  @override
  String get channelDetailsGroupInvites => 'Grupės kvietimai';

  @override
  String get channelDetailsEditChannel => 'Redaguoti kanalą';

  @override
  String get channelDetailsDeleteChannel => 'Ištrinti kanalą';

  @override
  String get channelSettingsEditCategory => 'Redaguoti kategoriją';

  @override
  String get channelSettingsTabOverview => 'Apžvalga';

  @override
  String get channelSettingsTabPermissions => 'Leidimai';

  @override
  String get channelSettingsTabInvites => 'Kvietimai';

  @override
  String get channelSettingsTabWebhooks => 'Webhookai';

  @override
  String get channelSettingsDeleteChannel => 'Ištrinti kanalą';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Ar tikrai norite ištrinti $channelName? Tai negalima atšaukti.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Ar tikrai norite ištrinti $categoryName? Tai negalima atšaukti.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Ištrinti kategoriją';

  @override
  String get channelSettingsChannelUpdated => 'Kanalas atnaujintas';

  @override
  String get channelSettingsChannelName => 'Kanalo pavadinimas';

  @override
  String get channelSettingsCategoryName => 'Kategorijos pavadinimas';

  @override
  String get channelSettingsMyCategory => 'Mano kategorija';

  @override
  String get categoryExpandCategory => 'Išskleisti kategoriją';

  @override
  String get categoryCollapseCategory => 'Sutraukti kategoriją';

  @override
  String get categoryExpandAllCategories => 'Išskleisti visas kategorijas';

  @override
  String get categoryCollapseAllCategories => 'Sutraukti visas kategorijas';

  @override
  String get categoryMuteCategory => 'Nutildyti kategoriją';

  @override
  String get categoryUnmuteCategory => 'Įjungti kategorijos garsą';

  @override
  String get categoryCopyCategoryId => 'Kopijuoti kategorijos ID';

  @override
  String get categoryIdCopied => 'Kategorijos ID nukopijuotas';

  @override
  String get channelSettingsChannelNamePlaceholder => 'bendra';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Tema';

  @override
  String get channelSettingsTopicPlaceholder => 'Pridėti temą šiam kanalui';

  @override
  String get channelSettingsInsertEmoji => 'Įterpti jaustuką';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanalo tema per ilga.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Sutrumpinkite temą ir bandykite dar kartą.';

  @override
  String get channelSettingsSlowmode => 'Lėtasis režimas';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Laikas tarp pranešimų. „$bypassSlowmodePermissionLabel“ gali jį apeiti.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Išjungta';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekundžių';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minutės';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours val.';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minutė';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour valanda';
  }

  @override
  String get channelSettingsVoiceQuality => 'Balso kokybė';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Didels bitreitas = geresnė kokybė ir didesnis pralaidumo naudojimas.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbit/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Dalyvių skaičiaus limitas';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Didžiausias narių skaičius, galintis prisijungti vienu metu. 0 reiškia neribotą.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalyviai',
      one: '1 dalyvis',
      zero: '∞ Joks apribojimas',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Ryšių limitas';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Didžiausias aktyvių ryšių, kuriuos vienas narys gali palaikyti šiame kanale.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ryšių',
      one: '1 ryšys',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Balso regionas';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Pasirinkite šiam kanalui balso regioną. Automatinis naudoja artimiausią regioną.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatinis';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nepavyko įkelti balso regionų';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Bandyti dar kartą po akimirkos.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Perrašyti šiam kanalui nustatytą $scopeLevel lygio parametrą. Brandus turinys bus rodomas už užtvaros prieš įeinant.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Paveldėti';

  @override
  String get channelSettingsMatureContentOn => 'Įjungta';

  @override
  String get channelSettingsMatureContentOff => 'Išjungta';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Žymi šį kanalą kaip skirtą suaugusiems.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Palikite šį kanalą atvirą brandžiam turiniui.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Paveldėta iš $inheritedSourceLabel: įjungta';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Paveldėta iš $inheritedSourceLabel: išjungta';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategorija';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Bendruomenė';

  @override
  String get channelSettingsContentWarningToggle =>
      'Rodyti įspėjimą apie turinį šiame kanale';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Įjungia sutikimo raginimą prieš įeinant į šį kanalą.';

  @override
  String get channelSettingsContentWarningText =>
      'Pasirinktinis įspėjimo tekstas';

  @override
  String get channelSettingsContentWarningDefault =>
      'Čia yra jautraus turinio.';

  @override
  String get channelSettingsUnknownRole => 'Nežinomas vaidmuo';

  @override
  String get channelSettingsUnknownUser => 'Nežinomas naudotojas';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'Prieigos perrašymai';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Redaguoti prieigą $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Grįžti prie perrašymų';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Konfigūruoti pagrindinę prieigą šiam kanalui';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Konfigūruoti šio vaidmens perrašymus';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Konfigūruoti šio nario perrašymus';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Ieškoti leidimų…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanalo prieiga atnaujinta';

  @override
  String get channelSettingsPermissionsTitle => 'Valdyti prieigą';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Šis kanalas sinchronizuotas su pagrindine kategorija ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Šis kanalas nesinchronizuojamas su pagrindine kategorija ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Sinchronizuoti su kategorija';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanalas sinchronizuotas su pagrindine kategorija';

  @override
  String get channelSettingsPermissionsAddOverride => 'Pridėti perrašymą';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Ieškoti vaidmenų ar narių…';

  @override
  String get channelSettingsDeleteInvite => 'Ištrinti kvietimą';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Ištrinti šį kvietimą? Atšaukti nebus galima.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopijuoti kvietimo kodą';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopijuoti kvietimo URL';

  @override
  String get channelSettingsWebhookCreated => 'Webhookas sukurtas';

  @override
  String get channelSettingsWebhookCreateFailed => 'Nepavyko sukurti webhooko';

  @override
  String get channelSettingsCreateWebhook => 'Sukurti webhooką';

  @override
  String get channelSettingsInvitesDescription =>
      'Tvarkykite šio kanalo kvietimo nuorodas.';

  @override
  String get channelSettingsInvitesCreate => 'Kurti kvietimą';

  @override
  String get channelSettingsInvitesEmpty => 'Nėra kvietimo nuorodų';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Šis kanalas dar neturi jokių kvietimo nuorodų. Sukurkite ją, kad pakviestumėte žmones į šį kanalą.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Įkeliant šio kanalo kvietimo nuorodas įvyko klaida. Bandykite dar kartą.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Tvarkykite gaunamus webhookus, kurie gali skelbti žinutes šiame kanale.';

  @override
  String get channelSettingsWebhooksEmpty => 'Nėra webhookų';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Šiam kanalui nesukonfigūruota nė vieno webhooko. Sukurkite webhooką, kad išorinės programos galėtų skelbti žinutes.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Šis kanalas nepalaiko webhookų.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Norint peržiūrėti ir redaguoti šio kanalo webhookus, jums reikia „$permission“ leidimo.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nepavyko įkelti webhookų';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Įkeliant šio kanalo webhookus įvyko klaida. Bandykite dar kartą.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Sukurta $creator $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avataras';

  @override
  String get channelSettingsWebhooksUploadImage => 'Įkelti paveikslėlį';

  @override
  String get channelSettingsWebhooksRemove => 'Pašalinti';

  @override
  String get channelSettingsWebhooksName => 'Pavadinimas';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhooko pavadinimas';

  @override
  String get channelSettingsWebhooksChannel => 'Kanalas';

  @override
  String get channelSettingsWebhooksUrl => 'Webhooko URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopijuoti webhooko URL';

  @override
  String get channelSettingsWebhooksDelete => 'Ištrinti webhooką';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nepavyko ištrinti šio webhooko';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Ištrinti šį webhook? Negalima atšaukti.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Bandyti dar kartą po akimirkos.';

  @override
  String get channelMenuOpenChat => 'Atidaryti pokalbį';

  @override
  String get channelMenuDuplicateChannel => 'Dubliuoti kanalą';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Naujas kanalas naudos tuos pačius leidimus kaip $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Naujas balso kanalas naudos tuos pačius leidimus, naudotojų limitą ir bitų spartą kaip $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Perkelti į kategoriją';

  @override
  String get channelMenuNoCategory => 'Be kategorijos';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorija pilna';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Šioje kategorijoje jau yra didžiausias leistinas kanalų skaičius: $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Iš naujo nustatyti sutikimo su brandaus turinio taisyklėmis būseną';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Ištrinti savo žinutes šiame kanale?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Tai visam laikui ištrins visas žinutes, kurias kada nors išsiuntėte šiame kanale. Šio veiksmo anuliuoti negalima.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Ištrinti mano žinutes';

  @override
  String get channelMenuDeletedYourMessages => 'Ištrynei savo žinutes';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nepavyko ištrinti jūsų žinučių';

  @override
  String get channelDetailsSystemMessage => 'Sisteminė žinutė';

  @override
  String get channelDetailsTextChannel => 'Teksto kanalas';

  @override
  String get channelDetailsVoiceChannel => 'Balso kanalas';

  @override
  String get channelDetailsCategory => 'Kategorija';

  @override
  String get channelDetailsLinkChannel => 'Susieti kanalą';

  @override
  String get channelDetailsGenericChannel => 'Kanalas';

  @override
  String get channelDetailsMutedConversation => 'Nutildytas pokalbis';

  @override
  String get channelDetailsUnmutedConversation => 'Pokalbis įjungtas';

  @override
  String get channelDetailsMutedChannel => 'Nutildytas kanalas';

  @override
  String get channelDetailsUnmutedChannel => 'Kanalas nutildytas';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Pranešimų nuostatos atnaujintos';

  @override
  String get channelDetailsTabMembers => 'Nariai';

  @override
  String get channelDetailsTabPins => 'Prisegtos žinutės';

  @override
  String get channelDetailsActionMute => 'Nutildyti';

  @override
  String get channelDetailsActionUnmute => 'Įjungti garsą';

  @override
  String get channelDetailsActionSearch => 'Ieškoti';

  @override
  String get channelDetailsActionMore => 'Daugiau';

  @override
  String get channelDetailsMembersEmptyTitle =>
      'Nėra narių, kuriuos būtų galima rodyti';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Nariai čia pasirodys, kai bus įkelti bendruomenės duomenys.';

  @override
  String get memberListPermissionDeniedTitle => 'Negalite peržiūrėti narių';

  @override
  String get memberListPermissionDeniedBody =>
      'Šioje bendruomenėje negalite peržiūrėti šio kanalo narių';

  @override
  String get memberListUnavailableTitle => 'Narių sąrašas nepasiekiamas';

  @override
  String get memberListUnavailableBody =>
      'Šiuo metu bendruomenės narių sąrašai nepasiekiami';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Nepavyko įkelti prisegtų žinučių';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Nariai, turintys leidimą „Smeigti pranešimus“, gali smeigti pranešimus, kad juos matytų visi.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Galite prisegti žinutes šiame pokalbyje, kad jas matytų visi.';

  @override
  String get channelDetailsPinsEndReached => 'Pasiekėte pabaigą';

  @override
  String get channelHeaderPinnedMessages => 'Prisegtos žinutės';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Smeigtos žinutės, neskaitytos';

  @override
  String get channelHeaderMemberList => 'Narių sąrašas';

  @override
  String get channelHeaderInbox => 'Gauta';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Pranešimų nustatymai, nutildyta';

  @override
  String get channelHeaderOpenDetails => 'Atidaryti kanalo informaciją';

  @override
  String get channelDetailsSearchTitle => 'Ieškoti';

  @override
  String get channelDetailsSearchHint => 'Ieškoti žinučių';

  @override
  String get channelDetailsSearchFilterFrom => 'Nuo';

  @override
  String get channelDetailsSearchFilterHas => 'Turi';

  @override
  String get channelDetailsSearchFilterIn => 'Kanale';

  @override
  String get channelDetailsSearchFilterMentions => 'Paminėjimai';

  @override
  String get channelDetailsSearchFilterMore => 'Daugiau';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktyvus';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanalai';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count naudotojai';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Naudotojas';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Botas';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhookas';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtruoti pagal kanalą';

  @override
  String get channelDetailsSearchChannelsHint => 'Ieškoti kanalų';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Kanalų nerasta';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Prikabinti';

  @override
  String get channelDetailsSearchPinnedTrue => 'Tik prisegti';

  @override
  String get channelDetailsSearchPinnedFalse => 'Nepaisyti prisegtų';

  @override
  String get channelDetailsSearchClearFilter => 'Išvalyti';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Autoriaus tipas';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Data';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Data režimas';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Pasirinkite datą';

  @override
  String get channelDetailsSearchMoreFiltersLink =>
      'Nuorodos pagrindinis domenas';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Failo pavadinimas yra';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Failo plėtinys';

  @override
  String get channelDetailsSearchContentPoll => 'Apklausa';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Žinutės su apklausa';

  @override
  String get channelDetailsSearchContentForward => 'Persiųsti';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Persiųsti pranešimai';

  @override
  String get channelDetailsSearchFilterSort => 'Rūšiuoti';

  @override
  String get channelHeaderSearchFiltersTitle => 'Paieškos filtrai';

  @override
  String get channelHeaderSearchRecentTitle => 'Naujausios paieškos';

  @override
  String get channelHeaderSearchUsersTitle => 'Naudotojai';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanalai';

  @override
  String get channelHeaderSearchValuesTitle => 'Reikšmės';

  @override
  String get channelHeaderSearchDatesTitle => 'Datos';

  @override
  String get channelHeaderSearchDefaultBadge => 'Numatytasis';

  @override
  String get channelHeaderSearchClearHistory => 'Išvalyti';

  @override
  String get channelSearchRemoveRecent => 'Pašalinti iš naujausių paieškų';

  @override
  String get channelSearchFiltersButton => 'Filtrai';

  @override
  String get channelSearchFilterMenuTitle => 'Filtruoti rezultatus';

  @override
  String get channelSearchFilterFromLabel => 'Iš konkretaus asmens';

  @override
  String get channelSearchFilterMentionsLabel => 'Paminėtas konkretus asmuo';

  @override
  String get channelSearchFilterHasLabel =>
      'Yra nuoroda, failas arba įterptinis elementas';

  @override
  String get channelSearchFilterInLabel => 'Konkrečiame kanale';

  @override
  String get channelSearchFilterDuringLabel => 'Išsiųsta tam tikrą dieną';

  @override
  String get channelSearchFilterBeforeLabel => 'Išsiųsta prieš tam tikrą datą';

  @override
  String get channelSearchFilterAfterLabel => 'Išsiųsta po tam tikros datos';

  @override
  String get channelSearchFilterPinnedLabel => 'Prisegta arba neprisegta';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Pagal autoriaus tipą';

  @override
  String get channelSearchDateToday => 'Šiandien';

  @override
  String get channelSearchDateYesterday => 'Vakar';

  @override
  String get channelSearchTabMessages => 'Žinutės';

  @override
  String get channelSearchTabImages => 'Vaizdai';

  @override
  String get channelSearchTabPins => 'Prisegtos žinutės';

  @override
  String get channelSearchTabLinks => 'Nuorodos';

  @override
  String get channelSearchTabFiles => 'Failai';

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
  String get channelHeaderSearchFilterDescFrom => 'naudotojas';

  @override
  String get channelHeaderSearchFilterDescMentions => 'naudotojas';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'nuoroda, įterpinys, vaizdas, vaizdo įrašas, garsas, failas, lipdukas, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'data arba datų intervalas';

  @override
  String get channelHeaderSearchFilterDescOn => 'data arba datų intervalas';

  @override
  String get channelHeaderSearchFilterDescDuring => 'data arba datų intervalas';

  @override
  String get channelHeaderSearchFilterDescAfter => 'data arba datų intervalas';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanalas';

  @override
  String get channelHeaderSearchFilterDescPinned => 'taip arba ne';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'naudotojas, robotas arba \"webhook\"';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'kompiuterio pavadinimas, pvz., example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'priedo failo pavadinimo dalis';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'failo plėtinys, pvz., png';

  @override
  String get channelHeaderSearchFilterDescSort => 'laikas arba tinkamumas';

  @override
  String get channelHeaderSearchFilterDescOrder => 'did. arba mažėj';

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
      other: '$countString rezultatai',
      one: '1 rezultatas',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtruoti pagal naudotoją';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtruoti pagal turinį';

  @override
  String get channelDetailsSearchSortBy => 'Rūšiuoti rezultatus pagal';

  @override
  String get channelDetailsSearchIn => 'Kur ieškoti';

  @override
  String get channelDetailsSearchEmptyTitle => 'Ieškoti šioje pokalbyje';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Įveskite tekstą, autorių arba turinio filtrą, kad rastumėte žinutes.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Pranešimai yra indeksuojami';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Pabandykite dar kartą netrukus, kai bus baigta indeksuoti šią sritį.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Nėra rezultatų';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Pabandykite kitų paieškos terminų arba filtrų.';

  @override
  String get channelDetailsMembersOnline => 'Prisijungęs';

  @override
  String get channelDetailsMembersOffline => 'Neprisijungęs';

  @override
  String get channelDetailsMemberYou => 'Jūs';

  @override
  String get channelDetailsSearchUsersHint => 'Ieškoti naudotojų';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Rašykite, kad ieškoti narių';

  @override
  String get channelDetailsSearchUsersEmpty => 'Naudotojų nerasta';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Nėra naudotojų';

  @override
  String get channelDetailsDone => 'Atlikta';

  @override
  String get channelDetailsHasFilterPrompt => 'Rodyti žinutes, kuriose yra:';

  @override
  String get channelDetailsRetry => 'Bandykite dar kartą';

  @override
  String get channelDetailsPinnedMessageTitle => 'Prisegtas pranešimas';

  @override
  String get channelDetailsSearchResultTitle => 'Paieškos rezultatas';

  @override
  String get channelDetailsJumpToMessage => 'Pereiti prie žinutės';

  @override
  String get channelDetailsUnpinMessage => 'Atsegti žinutę';

  @override
  String get channelDetailsCopyMessageLink => 'Kopijuoti žinutės nuorodą';

  @override
  String get channelDetailsCopyMessageId => 'Kopijuoti žinutės ID';

  @override
  String get channelDetailsMessageUnpinned => 'Žinutė atsegta';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Ši bendruomenė';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Šis DM pokalbis';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Visos bendruomenės';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Tik visi DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Visi DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Tik atviri DM';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Atviri DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Visi DM + bendruomenės';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Atviri DM + bendruomenės';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Ieškoti tik šioje bendruomenėje';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Ieškoti tik šiame DM pokalbyje';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Visose bendruomenėse, kuriose esate dabar';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Tik visuose DM, kuriuose kada nors dalyvavote';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Visuose DM, kuriuose kada nors dalyvavote';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Visuose jūsų šiuo metu atidarytuose DM tik';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Visuose jūsų šiuo metu atidarytuose DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Visuose jūsų kada nors buvusiuose tiesioginiuose pranešimuose + visose bendruomenėse, kuriose šiuo metu esate';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Visuose jūsų atidarytuose DM + visose bendruomenėse, kuriose esate dabar';

  @override
  String get channelDetailsSearchSortNewest => 'Pirmiausia naujausi';

  @override
  String get channelDetailsSearchSortOldest => 'Pirmiausia seniausi';

  @override
  String get channelDetailsSearchSortRelevance => 'Tinkamiausi';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Pirmiausia rodyti naujausias žinutes';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Pirmiausia rodyti seniausias žinutes';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Pirmiausia rodyti tinkamiausias žinutes';

  @override
  String get channelDetailsSearchContentImage => 'Vaizdo įkėlimas';

  @override
  String get channelDetailsSearchContentVideo => 'Vaizdo įrašo įkėlimas';

  @override
  String get channelDetailsSearchContentAudio => 'Garso įrašo įkėlimas';

  @override
  String get channelDetailsSearchContentFile => 'Failo įkėlimas';

  @override
  String get channelDetailsSearchContentLink => 'Nuoroda';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Nuorodos peržiūra arba įterptasis elementas';

  @override
  String get channelDetailsSearchContentSticker => 'Lipdukas';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Tik įkelti paveikslėliai';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Tik įkelti vaizdo įrašai';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Tik įkelti garso failai';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Bet koks įkeltas priedas';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Įvestas URL žinutės tekste';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Nuorodų peržiūros ir įterptieji elementai, ne įkelti failai';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Prie žinutės pridėtas lipdukas';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tipai';
  }

  @override
  String get personalNotesTitle => 'Asmeniniai užrašai';

  @override
  String get personalNotesSubtitle =>
      'Jūsų privati erdvė mintims ir priminimams';

  @override
  String groupDmWelcome(String displayName) {
    return 'Sveiki, $displayName. Pakvieskite draugų, kad pradėtumėte pokalbį.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Redaguoti grupę';

  @override
  String get groupDmWelcomeAddFriends => 'Pridėti draugų į grupę';

  @override
  String get dmGroupInvites => 'Kvietimai';

  @override
  String get groupDmEditTitle => 'Redaguoti grupę';

  @override
  String get groupDmGroupName => 'Grupės pavadinimas';

  @override
  String get groupDmMyGroup => 'Mano grupė';

  @override
  String get groupDmGroupNameMaxLength =>
      'Grupės pavadinimas negali viršyti 100 simbolių';

  @override
  String get groupDmGroupIcon => 'Grupės piktograma';

  @override
  String get groupDmUploadIcon => 'Įkelti piktogramą';

  @override
  String get groupDmChangeIcon => 'Keisti piktogramą';

  @override
  String get groupDmRemoveIcon => 'Pašalinti piktogramą';

  @override
  String get groupDmUpdated => 'Grupė atnaujinta';

  @override
  String get groupDmUpdateFailed =>
      'Nepavyko atnaujinti grupės. Pabandykite dar kartą.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animuotos piktogramos nepalaikomos. Naudokite statinį paveikslėlį.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animuotos piktogramos nepalaikomos';

  @override
  String get groupDmIconFileTooLargeTitle => 'Piktogramos failas per didelis';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Piktogramos failas yra per didelis. Pasirinkite failą, mažesnį nei $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Nepalaikomas piktogramos formatas';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nepalaikomas failo tipas.';

  @override
  String get groupDmInvalidImage => 'Netinkamas paveikslėlis';

  @override
  String get groupDmInvalidImageBody =>
      'Šis paveikslėlis netinkamas. Pabandykite kitą.';

  @override
  String get groupDmAddFriends => 'Pridėti';

  @override
  String get groupDmOrSendInvite => 'arba išsiųskite kvietimą draugui:';

  @override
  String get groupDmGenerateInviteLink => 'Generuoti kvietimo nuorodą';

  @override
  String get groupDmCreateInvite => 'Sukurti';

  @override
  String get groupDmInviteExpires24Hours =>
      'Jūsų kvietimas baigs galioti po 24 valandų';

  @override
  String get groupDmAddFriendFailed =>
      'Nepavyko pridėti šio draugo į grupę. Bandykite dar kartą.';

  @override
  String get groupDmGroupFull =>
      'Ši grupė pilna. Pašalinkite ką nors prieš pridėdami daugiau žmonių.';

  @override
  String get groupDmRateLimited =>
      'Veikiate per greitai. Truputį palaukite ir bandykite dar kartą.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nepavyko sugeneruoti kvietimo nuorodos. Bandykite dar kartą.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nepavyko sukurti kvietimo nuorodos. Pabandykite dar kartą.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Neturite leidimo kurti kvietimo šiame kanale.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ši bendruomenė pasiekė kvietimų limitą.';

  @override
  String get groupDmCopyInviteFailed =>
      'Nepavyko nukopijuoti kvietimo nuorodos';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Tik grupės savininkas gali tvarkyti kvietimus.';

  @override
  String get groupDmNoInvitesCreated => 'Nėra sukurtų kvietimų';

  @override
  String get groupDmLoadingInvites => 'Įkeliami kvietimai...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nepavyko įkelti kvietimų. Bandykite dar kartą.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Atšaukti šį kvietimą? Veiksmo anuliuoti nebus galima.';

  @override
  String get groupDmInviteRevoked => 'Kvietimas atšauktas';

  @override
  String get groupDmRemoveFromGroup => 'Pašalinti iš grupės';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Pašalinti „$userName“ iš grupės?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Pašalinti';

  @override
  String get groupDmRemovedFromGroup => 'Pašalinta iš grupės';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName vis dar yra grupėje. Netrukus pabandykite dar kartą.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Sukurta $name. Baigiasi po $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Tai yra $channelName pradžia.';
  }

  @override
  String get personalNotesComposerHint => 'Rašykite sau';

  @override
  String channelComposerHint(String channelName) {
    return 'Rašyti kanale #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Rašyti @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Rašyti grupei $groupName';
  }

  @override
  String get groupDmComposerHint => 'Žinučių grupė';

  @override
  String get composerHint => 'Žinutė';

  @override
  String get composerOpenExpressionPicker =>
      'Atidaryti jaustukų ir medijos pasirinktuvę';

  @override
  String get composerShowKeyboard => 'Rodyti klaviatūrą';

  @override
  String get composerCloseAttachmentPanel => 'Uždaryti priedų pasirinkiklį';

  @override
  String get composerSendMessage => 'Siųsti žinutę';

  @override
  String get chatAttachmentPanelPhotos => 'Nuotraukos';

  @override
  String get chatAttachmentPanelFiles => 'Failai';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Reikalinga prieiga prie nuotraukų bibliotekos';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Leiskite prieigą prie nuotraukų bibliotekos, kad galėtumėte peržiūrėti ir pridėti naujausias nuotraukas bei vaizdo įrašus.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Atidaryti nustatymus';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Čia rodomos tik nuotraukos ir vaizdo įrašai, kuriuos pasirinkote bendrinti.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Tvarkyti';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', siunčiama';

  @override
  String get messageAccessibilityFailedSuffix => ', nepavyko nusiųsti';

  @override
  String get messageAccessibilityAttachmentSummary => 'priedas';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count priedai';
  }

  @override
  String get messageAccessibilityImageSummary => 'paveikslėlis';

  @override
  String get messageAccessibilityVideoSummary => 'vaizdo įrašas';

  @override
  String get messageAccessibilityAudioSummary => 'garso failas';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'lipdukas $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'failas $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'paslėptas priedas';

  @override
  String get messageAccessibilityEmbedSummary => 'įterptasis elementas';

  @override
  String get messageAccessibilityEmptySummary => 'žinutė';

  @override
  String get personalNotesPrivateSpace => 'Jūsų privati erdvė';

  @override
  String get purgePersonalNotes => 'Išvalyti asmeninius užrašus';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Tai visam laikui ištrins kiekvieną žinutę ir priedą jūsų asmeninėse pastabose. To negalima atšaukti.';

  @override
  String get purgePersonalNotesConfirmButton => 'Išvalyti';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Iš jūsų asmeninių pastabų ištrinta $count žinučių';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Asmeniniai užrašai jau buvo tušti';

  @override
  String get purgePersonalNotesFailed => 'Nepavyko išvalyti asmeninių pastabų';

  @override
  String get userSettingsGroupYourAccount => 'Jūsų sąskaita';

  @override
  String get userSettingsGroupBilling => 'Atsiskaitymas';

  @override
  String get userSettingsGroupApplication => 'Programėlė';

  @override
  String get userSettingsGroupDeveloper => 'Kūrėjams';

  @override
  String get userSettingsGroupStaffOnly => 'Tik darbuotojams';

  @override
  String get userSettingsSearchPlaceholder => 'Ieškoti nustatymų...';

  @override
  String get userSettingsSearchClear => 'Išvalyti paiešką';

  @override
  String get userSettingsSearchNoResults => 'Nustatymų nerasta';

  @override
  String get userSettingsCopyLinkToSection => 'Kopijuoti nuorodą į skyrių';

  @override
  String get userSettingsCopyLinkToPage => 'Kopijuoti nuorodą į puslapį';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName puslapis';
  }

  @override
  String get userSettingsNavProfile => 'Profilis';

  @override
  String get userSettingsNavSecurityLogin => 'Sauga ir prisijungimas';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Dovanos';

  @override
  String get giftSettingsClaimAccountTitle => 'Užregistruokite paskyrą';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Susiekite savo paskyrą, kad galėtumėte išpirkti arba tvarkyti „Plutonium“ dovanų kodus.';

  @override
  String get giftSettingsRedeemTitle => 'Išpirkti dovaną';

  @override
  String get giftSettingsRedeemDescription =>
      'Įveskite dovanos kodą, kad aktyvuotumėte „Plutonium“ savo paskyroje.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Įveskite dovanos kodą…';

  @override
  String get giftSettingsRedeemButton => 'Išpirkti';

  @override
  String get giftSettingsRedeemSuccess =>
      'Dovaną pavyko panaudoti. Mėgaukitės „Plutonium“.';

  @override
  String get giftSettingsPurchasedTitle => 'Įsigytos dovanos';

  @override
  String get giftSettingsPurchasedDescription =>
      'Tvarkykite įsigytus „Plutonium“ dovanų kodus. Pasidalinkite dovanos URL su ypatingu žmogumi arba išpirkite jį sau!';

  @override
  String get giftSettingsEmptyTitle => 'Dar nėra dovanų';

  @override
  String get giftSettingsEmptyDescription =>
      'Pirkite „Plutonium“ dovaną iš „Plutonium“ skirtuko, kad pasidalintumėte su draugais.';

  @override
  String get giftSettingsGoToPlutonium => 'Eiti į Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nepavyko įkelti dovanų inventoriaus';

  @override
  String get giftSettingsLoadFailedDescription => 'Bandyti dar kartą vėliau.';

  @override
  String get giftSettingsTryAgain => 'Bandyti dar kartą';

  @override
  String get giftSettingsGiftUrl => 'Dovanos URL';

  @override
  String get giftSettingsCopy => 'Kopijuoti';

  @override
  String get giftSettingsCopied => 'Nukopijuota';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Įsigyta $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Panaudota $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Panaudojo $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ši dovana jau panaudota';

  @override
  String get giftSettingsRedeemForYourself => 'Išpirkti sau';

  @override
  String get giftSettingsShareWithFriend => 'Bendrinti su draugu';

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
  String get premiumMonthly => 'Mėnesinis';

  @override
  String get premiumYearly => 'Metinis';

  @override
  String get premiumBuyGift => 'Pirkti dovaną';

  @override
  String get premiumScrollPrompt =>
      'Slinkite žemyn, kad pamatytumėte visas „Plutonium“ teikiamas privilegijas';

  @override
  String get premiumFreeVsPlutonium => 'Nemokama ir Plutonium';

  @override
  String get premiumFreeColumn => 'Nemokama';

  @override
  String get premiumGiftBannerOne => 'Jūsų laukia naujas dovanų kodas!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Jūs turite $count naujų dovanų kodų!';
  }

  @override
  String get premiumViewGifts => 'Peržiūrėti dovanas';

  @override
  String get premiumReadyToUpgrade => 'Pasiruošę atnaujinti?';

  @override
  String get premiumReadyToBuyGift => 'Pasiruošę pirkti dovaną?';

  @override
  String get premiumManageSubscription => 'Tvarkyti prenumeratą';

  @override
  String get premiumRedeemGiftCode => 'Išpirkti dovanos kodą';

  @override
  String get premiumGiftBadge => 'Dovana';

  @override
  String get premiumCancelSubscriptionTitle => 'Atšaukti prenumeratą?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Privilegijas išsaugosite iki kito atnaujinimo datos, o tada turėsite 3 dienų pereinamąjį laikotarpį, kad vėl užsiprenumeruotumėte ir išsaugotumėte prenumeratos istoriją.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Atšaukti prenumeratą';

  @override
  String get premiumPurchaseHistoryTitle => 'Pirkimų istorija';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Jūsų naujausios sąskaitos faktūros. Norėdami pakeisti savo prenumeratos mokėjimo būdą, pridėkite arba pasirinkite jį atsiskaitymo portale ir nustatykite kaip numatytąjį.';

  @override
  String get premiumManagePaymentMethods => 'Tvarkyti mokėjimo būdus';

  @override
  String get premiumSelfServeRefundButton => 'Grąžinti naujausią pirkinį';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Pirkdami sutinkate su <terms>Paslaugų teikimo sąlygomis</terms> ir <privacy>Privatumo politika</privacy>.',
      'terms':
          'Pirkdami sutinkate su <terms>Paslaugų teikimo sąlygomis</terms>.',
      'other': 'Pirkdami sutinkate su <privacy>Privatumo politika</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Pirkdami sutikote su <terms>Paslaugų teikimo sąlygomis</terms> ir <privacy>Privatumo politika</privacy>.',
      'terms':
          'Pirkdami sutikote su <terms>Paslaugų teikimo sąlygomis</terms>.',
      'other': 'Pirkdami sutikote su <privacy>Privatumo politika</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Paslaugų teikimo sąlygos</terms> ir <privacy>Privatumo politika</privacy>',
      'terms': '<terms>Paslaugų teikimo sąlygos</terms>',
      'other': '<privacy>Privatumo politika</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktyvus iki $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Atšaukiama';

  @override
  String premiumCancelsOn(String date) {
    return 'Atsisakysite paslaugos $date. Privalumai liks aktyvūs iki tol.';
  }

  @override
  String get premiumReactivateSubscription => 'Suaktyvinti iš naujo';

  @override
  String premiumGiftedUntil(String date) {
    return 'Dovanota iki $date. Automatiškai nepratęsiama.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Jūsų dovanos laikas baigėsi. Prenumeruokite, kad išsaugotumėte Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Jums bus apmokestinta dabar. Jūsų likęs dovanų laikas bus pridėtas po apmokėto laikotarpio, todėl niekas nebus prarasta.';

  @override
  String get premiumComparisonFeatureColumn => 'Funkcija';

  @override
  String get premiumDisclaimerRefund =>
      'Pinigų grąžinimas savitarnos būdu galimas per 3 dienas nuo apmokėjimo, kartą per 30 dienų. Grąžinus pinigus už prenumeratą, ji atšaukiama. Pirkėjai iš ES / EEE atsiskaitydami atsisako 14 dienų teisės atsisakyti sutarties, kad turinį galėtų pasiekti iš karto. Naudokite programėlės pinigų grąžinimo mygtuką, o ne mokėjimo ginčijimą banke. Ginčijimai banke gali visam laikui apriboti jūsų paskyrą. „Stripe“ saugiai tvarko mokėjimus. Mes niekada nematome viso jūsų kortelės numerio.';

  @override
  String get premiumTermsOfService => 'Paslaugų teikimo sąlygos';

  @override
  String get premiumPrivacyPolicy => 'Privatumo politika';

  @override
  String get premiumCheckoutStartFailedTitle => 'Nepavyko pradėti atsiskaitymo';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Nepavyko pradėti atsiskaitymo. Bandykite dar kartą po akimirkos.';

  @override
  String get premiumPlanUnavailable =>
      'Šis planas nepasiekiamas. Susisiekite su palaikymo komanda.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Šis planas nepasiekiamas. Susisiekite su šios instancijos administratoriais.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Šios programėlės versijos kainos šiek tiek didesnės, nes $percent kiekvieno mokėjimo skiriama jos platinimo išlaidoms.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Užbaigti mokėjimą';

  @override
  String get premiumCompletePaymentBody =>
      'Dabar būsite nukreipti į „Stripe“, kad užbaigtumėte mokėjimą. Grįžkite į „Fluxer“, kai baigsite.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Pasirinkite mokėjimo būdą';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Mokėkite „Pix automático“, kad tiesiogiai įgaliotumėte pasikartojančius mokesčius iš savo Brazilijos banko. Arba pasirinkite „naudoti kortelę“, kad kitame „Stripe“ ekrane įvestumėte kredito kortelę.';

  @override
  String get premiumUsePix => 'Naudoti „Pix“';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Mokėkite naudodami UPI, kad nustatytumėte Indijos banko RBI reikalavimus atitinkantį elektroninį įgaliojimą. Arba pasirinkite naudoti kortelę, kad kitame „Stripe“ ekrane įvestumėte kredito kortelės duomenis.';

  @override
  String get premiumUseUpi => 'Naudoti UPI';

  @override
  String get premiumUseCard => 'Naudoti kortelę';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nepavyko atidaryti atsiskaitymo portalo';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Nepavyko atidaryti atsiskaitymo portalo. Bandykite dar kartą po akimirkos.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Jau esate Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      '„Visionary“ jau apima nuolatinę prieigą, todėl pasikartojanti prenumerata nereikalinga. Vis tiek galite pirkti dovanų kitiems.';

  @override
  String get premiumExistingSubscriptionTitle => 'Prenumerata jau yra';

  @override
  String get premiumExistingSubscriptionBody =>
      'Jūsų paskyrai radome galiojančią „Fluxer Plutonium“ prenumeratą. Tvarkykite ją saugiame atsiskaitymo portale, kad atnaujintumėte mokėjimo duomenis arba patikrintumėte atnaujinimo būseną. Jei ką tik sumokėjote, palaukite minutę ir iš naujo atidarykite šį puslapį.';

  @override
  String get premiumPurchasesDisabledTitle => 'Pirkimai negalimi';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Pirkimai šiai paskyrai yra išjungti. Jei manote, kad tai klaida, susisiekite su $supportEmail.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Pirkimai šiai paskyrai yra išjungti. Jei manote, kad tai klaida, susisiekite su šios instancijos administratoriais.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Prisijunkite prie savo paskyros, kad įsigytumėte Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Norėdami įsigyti „Fluxer Plutonium“, turite patvirtinti savo el. paštą.';

  @override
  String get premiumPerkCommunities => 'Bendruomenės';

  @override
  String get premiumPerkMessageCharacterLimit => 'Žinučių simbolių limitas';

  @override
  String get premiumPerkFileUploadSize => 'Įkeliamo failo dydis';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Naudoti animuotus jaustukus';

  @override
  String get premiumPerkVideoQuality => 'Vaizdo kokybė';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animuoti avatarai ir profilio reklamjuostės';

  @override
  String get premiumPerkEarlyAccess => 'Ankstyvoji prieiga prie naujų funkcijų';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30 kadr./s';

  @override
  String get premiumPerkVideoQualityStock => 'Iki 4K/60 kadr./s';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly arba $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'arba';

  @override
  String get storePlutoniumManageHeading => 'Jūsų prenumerata';

  @override
  String get storePlutoniumCompareProfile =>
      'Atskiras profilis kiekvienai bendruomenei';

  @override
  String get storePlutoniumCompareBadge =>
      'Prenumeratoriaus ženklelis jūsų profilyje';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Vaizdo skambučių fonai, kuriuos galite išsaugoti';

  @override
  String get storePlutoniumCompareCommunities =>
      'Bendruomenės, prie kurių galite prisijungti';

  @override
  String get storePlutoniumCompareCharacters => 'Simbolių vienoje žinutėje';

  @override
  String get storePlutoniumCompareUpload =>
      'Didžiausias failas, kurį galite įkelti';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Naudokite animuotus jaustukus žinutėse';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Naudokite pasirinktinius jaustukus ir lipdukus bet kurioje bendruomenėje';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animuotas avataras ir profilio reklamjuostė';

  @override
  String get storePlutoniumCompareThemes => 'Pasirinktinės temos programai';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary =>
      'Sužinokite daugiau apie Visionary.';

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
      'Pasirinktiniai jaustukai ir lipdukai bet kuriame pokalbyje';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animuotas profilis, ženklelis ir pasirinktas 4 skaitmenų numeris';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Atskiras profilis kiekvienai bendruomenei';

  @override
  String get storePlutoniumHighlightsMore => 'Ir dar daugiau';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Automatiškai atnaujinama per Google Play, kol neatšauksite.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Automatiškai atnaujinama per App Store, kol neatšauksite.';

  @override
  String get storePlutoniumAppleEula =>
      'Standartinės Apple naudojimo sąlygos (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Atkurti pirkinius';

  @override
  String get storePlutoniumRestoreDone => 'Jūsų Plutonium prenumerata atkurta.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Šiai Apple Account nėra Plutonium prenumeratos, kurią būtų galima atkurti.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nepavyko atkurti pirkinių. Bandykite dar kartą po akimirkos.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Jau turite Fluxer Plutonium prenumeratą.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Šiame įrenginyje naudojama Apple Account jau moka už Plutonium kitai Fluxer paskyrai.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium nepridėtas';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store patvirtino jūsų pirkinį, bet Plutonium nepavyko pridėti prie šios paskyros. Bakstelėkite „Atkurti pirkinius“, kad bandytumėte dar kartą, arba susisiekite su pagalbos tarnyba, jei vis tiek neveikia.';

  @override
  String get storePlutoniumWaiting =>
      'Pirkinys gautas. Plutonium čia atsiras, kai tik bus aktyvuotas.';

  @override
  String get storePlutoniumApprovalPending =>
      'Jūsų pirkinys laukia patvirtinimo. Plutonium bus pridėtas prie jūsų paskyros, kai pirkinys bus patvirtintas.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nepavyko įkelti Plutonium planų. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get storePlutoniumRetry => 'Bandyti dar kartą';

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
      'Visionary jau apima nuolatinę prieigą, todėl pasikartojanti prenumerata nereikalinga.';

  @override
  String get userSettingsNavPrivacyDashboard =>
      'Privatumo informacijos suvestinė';

  @override
  String get userSettingsNavAuthorizedApps => 'Įgaliotosios programos';

  @override
  String get userSettingsNavBlockedUsers => 'Užblokuoti naudotojai';

  @override
  String get userSettingsNavLinkedDevices => 'Susieti įrenginiai';

  @override
  String get userSettingsNavConnections => 'Ryšiai';

  @override
  String get userSettingsNavLookAndFeel => 'Išvaizda';

  @override
  String get userSettingsNavAccessibility => 'Pritaikymas neįgaliesiems';

  @override
  String get userSettingsNavChat => 'Pokalbis';

  @override
  String get userSettingsNavAudioAndVideo => 'Garsas ir vaizdas';

  @override
  String get userSettingsNavShortcuts => 'Spartieji klavišai';

  @override
  String get audioAndVideoAudioSectionTitle => 'Garsas';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Nustatykite mikrofoną, garsiakalbius ir balso apdorojimą.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Vaizdo įrašas';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Nustatykite savo kameros ir ekrano bendrinimo kokybę.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Elgesys skambučio metu';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Valdyti patvirtinimo raginimus balso ir vaizdo skambučiuose.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Įvesties įrenginys';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Išvesties įrenginys';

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
  String get audioAndVideoDefaultDeviceLabel => 'Numatytasis';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Naudoti garsiakalbį';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Kai išjungta, garsas bus leidžiamas per ausinę arba prijungtas ausines.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Įvesties garsumas';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Išvesties garsumas';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Balso apdorojimas';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Fokusuotas balsas';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Rekomenduojama. Išvalo mikrofoną, kad kalba būtų aiški.';

  @override
  String get audioAndVideoDirectInputLabel => 'Tiesioginė įvestis';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Siunčia jūsų garsą be pakeitimų. Geriausia, jei naudojate išorinę garso programinę įrangą.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Pasirinktinis';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Reguliuokite kiekvieną nustatymą patys: triukšmo slopinimą, aido slopinimą ir stiprinimą.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Triukšmo slopinimas';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Nėra';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Aido slopinimas';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatinis stiprinimo valdymas';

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
  String get audioAndVideoMicTestSectionTitle => 'Mikrofono patikra';

  @override
  String get audioAndVideoMicTestStartLabel => 'Pradėti mikrofono testą';

  @override
  String get audioAndVideoMicTestStopLabel => 'Sustabdyti mikrofono testą';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Veidrodinis kameros vaizdas';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kameros kokybė';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Ekrano bendrinimo kokybė';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Kadrų dažnis';

  @override
  String get audioAndVideoFrameRate15Label => '15 kadrų per sekundę';

  @override
  String get audioAndVideoFrameRate30Label => '30 kadrų per sekundę';

  @override
  String get audioAndVideoFrameRate60Label => '60 kadrų per sekundę';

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
      'Neklausti, kai slėpsiu savo kamerą';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Neberodyti perspėjimo, kai slėpsiu savo ekrano bendrinimą';

  @override
  String get userSettingsNavNotifications => 'Pranešimai';

  @override
  String get notificationsGeneralSectionTitle => 'Pagrindiniai';

  @override
  String get notificationsEnableNotificationsLabel => 'Įjungti pranešimus';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Gaukite pranešimus, kai gaunate žinučių. Gali reikėti leisti $productName siųsti pranešimus įrenginio nustatymuose. Norėdami valdyti pranešimus pagal kanalą ar bendruomenę, atidarykite pranešimų nustatymus bendruomenės meniu.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Įjungti darbalaukio pranešimus';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Naudoja OS pranešimų centrą. Norėdami valdyti pranešimus pagal kanalą / bendruomenę, dešiniuoju pelės mygtuku spustelėkite bendruomenės piktogramą ir atidarykite pranešimų nustatymus.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Neaktyvumo laikas iki pranešimų siuntimo';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '„$productName“ nesiunčia tiesioginių pranešimų į jūsų mobiliuosius įrenginius, kai esate prie kompiuterio. Nustatykite, po kiek laiko neaktyvumo darbalaukyje turėtų būti pradėti siųsti pranešimai.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minutė';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minutės';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Paminėjimo nuostatos';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Atsakymo paminėjimo nuostatos';

  @override
  String get notificationsMentionNoPreferenceName => 'Nesvarbu';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Geriau su @paminėjimu';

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
  String get notificationsMentionPreferNoMentionName => 'Geriau be @paminėjimo';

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
  String get notificationsTtsSectionTitle => 'Teksto į kalbą pranešimai';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Įjungti /tts kalbos atkūrimą';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Leisti /tts perskaityti jūsų žinutę balsu. Išjungus šį nustatymą, šios komandos liks kaip įprastas tekstas.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Koreguoti atkūrimo greitį čia ';

  @override
  String get notificationsTtsAccessibilityLinkLabel =>
      'Pritaikymas neįgaliesiems';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatinis žinučių įgarsinimas';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Konvertuoja gaunamą turinį į kalbą, nepriklausomai nuo to, ar jis gautas iš /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Visi kanalai';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Skaityti balsu kiekvieną gaunamą žinutę, nesvarbu, kuris kanalas atidarytas.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Tik aktyvus kanalas';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Įgarsina tik kanalą, kurį šiuo metu žiūrite. Įgarsinimas seka jus tarp kanalų.';

  @override
  String get notificationsTtsModeNeverName => 'Niekada automatiškai';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Tylėti, nebent kas nors rankiniu būdu paleidžia /tts.';

  @override
  String get notificationsTtsModeAriaLabel => 'Skaityti visas žinutes balsu';

  @override
  String get notificationsSoundsSectionTitle => 'Garsai';

  @override
  String get notificationsMasterVolumeLabel => 'Pagrindinis garsumas';

  @override
  String get notificationsMasterVolumeDescription =>
      'Nustato visų garso efektų lygį. Atskirų garsų nustatymai šio nepaiso.';

  @override
  String get notificationsResetToDefaultVolume => 'Atkurti numatytąjį garsumą';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Išjungti visus pranešimų garsus';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Jūsų esami pranešimų garso nustatymai bus išsaugoti.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'Rodyti daugiau garso efektų';

  @override
  String get notificationsShowFewerSoundEffects => 'Rodyti mažiau garso efektų';

  @override
  String get notificationsPreviewSound => 'Perklausyti garsą';

  @override
  String get notificationsPerSoundVolumeTitle => 'Garsumo lygis';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Nustatykite pasirinktinius atskirų garsų lygius. Garsams be individualių nustatymų bus taikomas pagrindinis garso lygis.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktyvūs pasirinktiniai garsumo pakeitimai: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Pagal pagrindinį • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Grąžinti „$label“ prie pagrindinio garsumo';
  }

  @override
  String get notificationsResetAllOverrides => 'Atkurti visus pakeitimus';

  @override
  String notificationsMuteSound(String label) {
    return 'Išjungti garsą „$label“';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Įjungti garsą $label';
  }

  @override
  String get notificationsSoundMessage => 'Bendruomenės žinučių pranešimai';

  @override
  String get notificationsSoundDirectMessage =>
      'Tiesioginių žinučių pranešimai';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Dabartinio kanalo žinučių pranešimai';

  @override
  String get notificationsSoundMute => 'Mikrofono nutildymas';

  @override
  String get notificationsSoundUnmute => 'Mikrofono įjungimas';

  @override
  String get notificationsSoundDeaf => 'Garso išjungimas';

  @override
  String get notificationsSoundUndeaf => 'Garso įjungimas';

  @override
  String get notificationsSoundUserJoin => 'Naudotojas prisijungia prie kanalo';

  @override
  String get notificationsSoundUserLeave => 'Naudotojas palieka kanalą';

  @override
  String get notificationsSoundUserMove => 'Vartotojas perkėlė kanalą';

  @override
  String get notificationsSoundViewerJoin =>
      'Žiūrintysis prisijungia prie srauto';

  @override
  String get notificationsSoundViewerLeave => 'Žiūrintysis palieka srautą';

  @override
  String get notificationsSoundVoiceDisconnect => 'Balso ryšys nutrūko';

  @override
  String get notificationsSoundIncomingRing => 'Gaunamas skambutis';

  @override
  String get notificationsSoundCameraOn => 'Kamera įjungta';

  @override
  String get notificationsSoundCameraOff => 'Kamera išjungta';

  @override
  String get notificationsSoundScreenShareStart => 'Ekrano bendrinimo pradžia';

  @override
  String get notificationsSoundScreenShareStop => 'Ekrano bendrinimo pabaiga';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nepavyko atnaujinti tiesioginių pranešimų laiko limito. Pabandykite dar kartą.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nepavyko atnaujinti minimų nuostatų. Pabandykite dar kartą.';

  @override
  String get notificationsPermissionDeniedTitle => 'Pranešimai užblokuoti';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nepavyko įjungti pranešimų. Norėdami tęsti, leiskite pranešimų leidimus.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Tiesioginių pranešimų teikėjas';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Platintojas';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nepasirinkta';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Pasirinkite platintoją';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Keisti tiesioginių pranešimų platintoją';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Šliuzas';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push perdavimas';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Naudojamas';

  @override
  String get notificationsPushDeliveryRelayOff => 'Išjungta';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nenaudojamas';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Tiesioginių pranešimų perdavimas';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider pristato tiesioginius pranešimus tik per savo paslaugą, todėl šio įrenginio pranešimai keliauja per Fluxer perdavimą.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Naudoti Fluxer pranešimų perdavimą';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Išjungus tai, šio įrenginio pranešimų registracija pašalinama ir įrenginys nebegauna tiesioginių pranešimų.';

  @override
  String get pushRelayConsentTitle => 'Tiesioginių pranešimų perdavimas';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider pristato tiesioginius pranešimus tik per savo paslaugą, todėl šio įrenginio pranešimai keliauja per Fluxer perdavimą.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Sutik su ';

  @override
  String get pushRelayConsentNoticeLink =>
      'pranešimų perdavimo privatumo pranešimu';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', kad įjungtum tiesioginius pranešimus šiame įrenginyje. Sutikti reikia tik kartą kiekviename įrenginyje.';

  @override
  String get pushRelayConsentAgree => 'Sutinku ir tęsti';

  @override
  String get pushRelayConsentDecline => 'Ne dabar';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Kalba ir laikas';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Sąsajos kalba';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Pasirinkite kalbą, naudojamą visoje programėlėje';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Laiko formatas';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Pasirinkite, kaip laikas rodomas programėlėje';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Laiko formato pasirinkimas';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatinis';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 valandų';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 valandų';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Programos kalbos laiko formatas: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Sistemos lokalė: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Naudoti sistemos lokalę laiko formatui';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nepavyko atnaujinti laiko formato';

  @override
  String get userSettingsNavDefaultApps => 'Numatytosios programos';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Naršyklė';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Pasirinkite, kuris naršyklė atsidarys palietus nuorodą.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jei svetainei yra įdiegta programa, nuorodos pirmiausia atsidarys toje programoje.';

  @override
  String get defaultAppsWebBrowserInApp => 'Naršyklė programoje';

  @override
  String get defaultAppsWebBrowserExternal => 'Išorinė naršyklė';

  @override
  String get userSettingsNavAppIcon => 'Programėlės piktograma';

  @override
  String get appIconSectionTitle => 'Programėlės piktograma';

  @override
  String get appIconSectionDescription =>
      'Pasirinkite, kuri piktograma bus rodoma pagrindiniame ekrane.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Pasirinkite, kuri piktograma rodoma pagrindiniame ekrane. Pakeitus piktogramą, programėlė paleidžiama iš naujo.';

  @override
  String get appIconAndroidChangeTitle => 'Keisti programėlės piktogramą?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer bus paleista iš naujo, kad būtų pritaikyta nauja pagrindinio ekrano piktograma.';

  @override
  String get appIconAndroidChangeConfirm => 'Keisti piktogramą';

  @override
  String get appIconOptionDefault => 'Numatytasis';

  @override
  String get appIconOptionStarfield => 'Žvaigždžių laukas';

  @override
  String get appIconOptionSweden => 'Švedija';

  @override
  String get appIconOptionGreyscale => 'Pilki atspalviai';

  @override
  String get appIconOptionRainbow => 'Vaivorykštė';

  @override
  String get appIconOptionWaves => 'Bangos';

  @override
  String get appIconOptionChromaticAberration => 'Chromatinė aberacija';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistinė';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Pilkų atspalvių brutalistinė';

  @override
  String get appIconUnsupported =>
      'Programėlės piktogramos keitimas šiame įrenginyje negalimas.';

  @override
  String get userSettingsNavAdvanced => 'Išplėstiniai';

  @override
  String get advancedPerformanceReportingTitle => 'Našumo ataskaitos';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Padėkite Fluxer taisyti šios programėlės klaidas bendrindami gedimų ir našumo duomenis. Pagal numatytuosius nustatymus tai išjungta.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Siųsti ataskaitas apie gedimus ir našumą';

  @override
  String get advancedCrashReportingDescription =>
      'Ataskaitos siunčiamos į Fluxer klaidų sekimo sistemą, net jei esate prisijungę prie kito egzemplioriaus. Jos susietos su atsitiktiniu šio įdiegimo ID, ir jose nėra jūsų paskyros ID, egzempliorių pavadinimų ar žinučių turinio.';

  @override
  String get observabilityReportingConsentTitle => 'Padėkite taisyti gedimus';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer netikėtai užsidarė. Išsiuntę gedimo ataskaitą padėsite mums greičiau rasti ir ištaisyti problemą.';

  @override
  String get observabilityReportingConsentBody =>
      'Ataskaitose yra gedimų žurnalai, klaidos, našumo duomenys, tinklo užklausų trukmės ir ekranai bei bakstelėjimai, po kurių kilo problema. Jie susiejami su atsitiktiniu šio įdiegimo ID. Ataskaitose niekada nebūna žinučių turinio, ir jos siunčiamos tik į paties Fluxer klaidų sekimo sistemą. Tai galite bet kada išjungti.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Norėdami įjungti vėliau, atidarykite Nustatymai → Išplėstiniai → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Siųsti gedimų ataskaitas';

  @override
  String get observabilityReportingConsentDecline => 'Daugiau neklausti';

  @override
  String get observabilityReportingConsentNotNow => 'Ne dabar';

  @override
  String get advancedSettingsConfigure => 'Konfigūruoti';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privatumas';

  @override
  String get advancedSettingsCategoryAppearance => 'Išvaizda';

  @override
  String get advancedSettingsCategoryAccessibility =>
      'Pritaikymas neįgaliesiems';

  @override
  String get advancedSettingsCategoryChat => 'Pokalbis';

  @override
  String get advancedSettingsCategoryMedia => 'Medija';

  @override
  String get advancedSettingsCategoryVoice => 'Balsas';

  @override
  String get advancedSettingsCategoryDeveloper => 'Kūrėjas';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Įjungti teksto žymėjimą';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Leisti pasirinkti tekstą programoje';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Įjungti vaizdo įrašų peržiūros miniatiūras';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatiūra arba tiesioginis kadras slenkant vaizdo įrašą';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptinis grįžtamasis ryšys';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Vibracijos grįžtamasis ryšys palietus ir atliekant veiksmus. Nesinchronizuojama tarp įrenginių.';

  @override
  String get advancedSettingShowNekoLabel => 'Rodyti Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko katė, kuri vejasi jūsų žymeklį';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Rodyti Neko jūsų pokalbio įvestyje';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animacijos mastelio keitimas';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Sumažinti logotipą, išeinant iš paleidimo ekrano';

  @override
  String get advancedSettingSplashQuotesLabel => 'Citatos pradžios ekrane';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Rodyti atsitiktinę citatą pradžios ekrane. Nesinchronizuojama tarp įrenginių.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Klaviatūros patarimai';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Sparčiųjų klavišų užuominos patarimuose';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Prisijungimo prie balso kanalo veiksena';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Patvirtinimas arba dvigubas spustelėjimas prisijungiant prie bendruomenės balso kanalų';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Reikalauti dukart spustelėti norint prisijungti prie balso kanalų';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Patvirtinti prieš prisijungiant prie balso kanalų';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Automatiškai siųsti pasirinktus GIF';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Automatiškai siųsti GIF iš parinkiklio be patvirtinimo';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medijos mygtukai';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Tinkinti, kurie mygtukai ir indikatoriai rodomi medijos prieduose ir įterptuosiuose elementuose';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Įkelti priedus prieš siunčiant';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Priedai įkeliami iš karto, kai tik pridedami į žinutės lauką';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Pašalinti sekimo parametrus iš URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automatiškai pašalinti sekimo parametrus iš URL nuorodų siunčiamose žinutėse';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Pasitikėti visomis išorinėmis nuorodomis';

  @override
  String get advancedSettingSearchEnginesLabel => 'Paieškos sistemos';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Konfigūruoti paieškos sistemas, naudojamas pasirinktam tekstui';

  @override
  String get advancedSettingTranslatorsLabel => 'Vertėjai';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfigūruoti vertimo paslaugas, naudojamas pasirinktam tekstui';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Atvirkštinė vaizdų paieška';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Atvirkštinės vaizdų paieškos teikėjai';

  @override
  String get advancedSettingMessageActionBarLabel => 'Žinutės veiksmų juosta';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Tinkinti veiksmų juostą, kuri rodoma užvedus pelę ant žinučių';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Išraiškų automatinis pildymas';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Pasirinkite, kas rodoma įvedant dvitaškį žinutės įvesties lauke';

  @override
  String get advancedSettingInputButtonsLabel => 'Žinutės įvesties mygtukai';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Pasirinkite, kurie mygtukai rodomi žinutės įvesties lauke';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Slinkti į apačią išsiunčiant žinutę';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Pasirinkite, kaip pokalbis slenka išsiuntus žinutę';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Praleisti patvirtinimą „Pažymėti visus kaip perskaitytus“';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Pažymėti visus neskaitytus gautųjų kanalus kaip perskaitytus iškart, neklausiant patvirtinimo';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Slėpti nutildytus kanalus pagal numatytuosius nustatymus';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Slėpti nutildytus kanalus bendruomenių šoninėse juostose';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Rodyti GIF indikatorių';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Rodyti priedo galiojimo pabaigos indikatorių';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Rodyti ištrynimo mygtuką';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Rodyti atsisiuntimo mygtuką';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Rodyti mygtuką „Slėpti įterptąjį turinį“';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Rodyti pranešimo veiksmų juostą';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Rodyti tik mygtuką \"Daugiau\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Rodyti greitas reakcijas';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Įjungti išplėtimą laikant „Shift“';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Rodyti numatytuosius jaustukus išraiškų automatiniame pildyme';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Rodyti pasirinktinius jaustukus išraiškų automatiniame pildyme';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Rodyti lipdukus išraiškų automatiniame pildyme';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Rodyti GIF mygtuką';

  @override
  String get advancedSettingShowStickersButtonLabel => 'Rodyti lipdukų mygtuką';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Rodyti jaustukų mygtuką';

  @override
  String get advancedSettingShowSendButtonLabel => 'Rodyti siuntimo mygtuką';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Rodyti naujų įrenginių įspėjimus';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Klausti prijungus naują garso įrenginį';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Ryšio garsumo valdikliai';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Rodyti atskirų įrenginių dalyvių garsumo slankiklius balso meniu';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Ekrano bendrinimo peržiūros elgsena';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Peržiūros, iššokančio lango ir srauto miniatiūrų veikimas';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Ekrano bendrinimo kodekas';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Vaizdo kodekas ekrano bendrinimui';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Automatinis (rekomenduojama)';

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
      'Pristabdyti ekrano bendrinimo peržiūrą fone';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Slėpti mano srauto peržiūros miniatiūrą';

  @override
  String get advancedSettingDeveloperModeLabel => 'Įjungti kūrėjo režimą';

  @override
  String get advancedSettingDeveloperModeDescription => 'Įjungti kūrėjo režimą';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Numatytoji paieškos sistema';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Pasirinkite, kuri paieškos sistema bus naudojama pagal numatytuosius nustatymus ieškant pasirinkto teksto.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Integruotos paieškos sistemos';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Įjunkite arba išjunkite integruotas paieškos sistemas. Įjungtos sistemos rodomos žinutės kontekstiniame meniu, kai pažymimas tekstas.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Pasirinktinės paieškos sistemos';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Pridėkite savo paieškos variklius su pasirinktiniu URL šablonu. Naudokite „$query“ kaip paieškos teksto vietos ženklą.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Pridėti paieškos variklį';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Įjunkite bent vieną toliau nurodytą paieškos variklį.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Pašalinti paieškos sistemą';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Numatytasis vertėjas';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Pasirinkite, kuris vertėjas bus naudojamas pagal numatytuosius nustatymus verčiant pasirinktą tekstą.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Integruoti vertėjai';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Įjunkite arba išjunkite integruotus vertėjus. Įjungti vertėjai rodomi žinutės kontekstiniame meniu, kai pažymimas tekstas.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Pasirinktiniai vertėjai';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Pridėkite savo vertėjus naudodami pasirinktinį URL modelį. Naudokite \'$query\' kaip teksto, kurį reikia išversti, vietos ženklą.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Pridėti vertėją';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Įjunkite bent vieną toliau nurodytą vertėją.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Pašalinti vertėją';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Numatytoji atvirkštinė vaizdų paieška';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Pasirinkite, kuri atvirkštinės vaizdų paieškos paslauga bus naudojama pagal numatytuosius nustatymus ieškant vaizdo.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Integruota atvirkštinė vaizdų paieška';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Įjunkite arba išjunkite integruotus atvirkštinės vaizdų paieškos teikėjus. Įjungti teikėjai rodomi vaizdų parinktyse.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Pasirinktinė atvirkštinė vaizdų paieška';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Pridėkite savo atvirkštinės vaizdo paieškos paslaugų teikėjus su pasirinktiniu URL šablonu. Naudokite \'$url\' kaip vaizdo URL vietos rezervavimo simbolį.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Pridėti atvirkštinę vaizdų paiešką';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Ieškoti su $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Versti su $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Įjunkite bent vieną toliau nurodytą atvirkštinės vaizdų paieškos teikėją.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Pašalinti atvirkštinę vaizdų paiešką';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Pridėti paieškos variklį';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Redaguoti paieškos variklį';

  @override
  String get advancedSettingAddTranslatorTitle => 'Pridėti vertimo teikėją';

  @override
  String get advancedSettingEditTranslatorTitle => 'Redaguoti vertimo teikėją';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Pridėti atvirkštinės vaizdų paieškos variklį';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Redaguoti atvirkštinės vaizdų paieškos variklį';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Pavadinimas';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL šablonas';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mano paieškos sistema';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mano vertėjas';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Mano atvirkštinė vaizdų paieška';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Naudokite \'$query\', kur turėtų būti įterptas paieškos tekstas.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Naudokite \'$query\', kur turėtų būti įterptas tekstas, kurį norite išversti.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Naudokite \'$url\', kur turėtų būti įterptas vaizdo URL.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Būtina nurodyti pavadinimą.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Reikalingas URL šablonas.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL modelis privalo turėti vietą „$query“.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL modelis turi turėti vietą „$url“.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL šablonas turi būti galiojantis URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Pridėti';

  @override
  String get advancedSettingEditSearchProviderAction => 'Redaguoti';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Pašalinti';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Ar tikrai norite pašalinti $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Programos';

  @override
  String get userSettingsNavAppLogs => 'Programos žurnalai';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Fluxer programėlės privatumo politika';

  @override
  String get userSettingsTitle => 'Nustatymai';

  @override
  String get userSettingsCopyAppInfo => 'Kopijuoti programėlės informaciją';

  @override
  String get userSettingsNavDeveloperTools => 'Kūrėjo įrankiai';

  @override
  String get userSettingsNavLimitsConfig => 'Ribų konfigūracija';

  @override
  String get userSettingsNavFeatureFlags => 'Funkcijų vėliavėlės';

  @override
  String get userSettingsNavHelp => 'Pagalba ir palaikymas';

  @override
  String get userSettingsNavWhatsNew => 'Kas naujo';

  @override
  String get userSettingsJoinFluxerLabs => 'Prisijunkite prie „Fluxer Labs“';

  @override
  String get userSettingsGiveFeedback => 'Pateikti atsiliepimą';

  @override
  String get userSettingsNavAppLicenses => 'Programos licencijos';

  @override
  String get userSettingsAppLicensesDescription =>
      'Atidaromas atvirasis kodas, naudojamas šioje programoje. Ši programa sukurta naudojant Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nepavyko įkelti programos licencijų.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencijų',
      one: '1 licencija',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Atsijungti';

  @override
  String get userSettingsLogOutConfirmTitle => 'Atsijungti?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Prisijungti galėsite bet kada.';

  @override
  String get quickSwitcherTabSearch => 'Ieškoti';

  @override
  String get quickSwitcherTabFriends => 'Draugai';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Ieškoti kanalų, žmonių ar bendruomenių';

  @override
  String get quickSwitcherSearchFriends => 'Ieškoti draugų';

  @override
  String get quickSwitcherNoMatchesFound => 'Nieko nerasta';

  @override
  String get quickSwitcherEmptyHint =>
      'Pabandykite kitą pavadinimą arba naudokite @ / # / ! / * priešdėlius rezultatams filtruoti.';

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
  String get quickSwitcherSectionPeople => 'Žmonės';

  @override
  String get quickSwitcherSectionTextChannels => 'Tekstiniai kanalai';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Balso kanalai';

  @override
  String get quickSwitcherSectionCommunities => 'Bendruomenės';

  @override
  String get quickSwitcherHomeLabel => 'Pagrindinis';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Tiesioginės žinutės';

  @override
  String get quickSwitcherUserSettingsLabel => 'Naudotojo nustatymai';

  @override
  String get quickSwitcherNotificationsLabel => 'Pranešimai';

  @override
  String get quickSwitcherBookmarksLabel => 'Žymės';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Pašalinti žymę';

  @override
  String get savedMessagesAddedToast => 'Pridėta prie žymių';

  @override
  String get savedMessagesRemovedToast => 'Pašalinta iš žymių';

  @override
  String get quickSwitcherMentionsLabel => 'Paminėjimai';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Dar nėra draugų';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Pridėkite draugą, kad pradėtumėte.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Nėra draugų, atitinkančių paiešką';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Pabandykite kitą vardą.';

  @override
  String get uiClose => 'Uždaryti';

  @override
  String get chatJumpToBottom => 'Pereiti į apačią';

  @override
  String get chatUnreadDividerNew => 'Nauja';

  @override
  String get uiConfirm => 'Patvirtinti';

  @override
  String get uiUnderstood => 'Supratau';

  @override
  String get uiLoading => 'Įkeliama';

  @override
  String get uiSearch => 'Ieškoti';

  @override
  String get uiStartCall => 'Pradėti skambutį';

  @override
  String get uiStartVideoCall => 'Pradėti vaizdo skambutį';

  @override
  String get uiPlay => 'Leisti';

  @override
  String get uiPause => 'Pristabdyti';

  @override
  String get uiDownload => 'Atsisiųsti';

  @override
  String get uiMoreActions => 'Daugiau veiksmų';

  @override
  String get uiUnsavedChanges => 'Neišsaugoti pakeitimai';

  @override
  String get uiReset => 'Atkurti';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Atidaryti spalvų parinkiklį';

  @override
  String get uiSelectPlaceholder => 'Pasirinkti';

  @override
  String get uiSearchPlaceholder => 'Ieškoti';

  @override
  String get uiNoOptionsFound => 'Nėra parinkčių';

  @override
  String get uiDismissNotification => 'Atmesti pranešimą';

  @override
  String get uiColorPickerTitle => 'Spalvų parinkiklis';

  @override
  String get mentionConfirmTitle => 'Paminėti visus?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Tai praneš $count nariams. Tęsti?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Tai praneš $count prisijungusiems nariams. Tęsti?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Tai praneš apie $count narius, turinčius $roleName vaidmenį. Tęsti?';
  }

  @override
  String get mentionConfirmButton => 'Paminėti';

  @override
  String get composerEmojiUnavailable =>
      'Jūs negalite naudoti šio jaustuko čia.';

  @override
  String get instanceUrlLabel => 'Instancijos URL';

  @override
  String get instanceUrlPlaceholder =>
      'Įveskite instance URL (pvz., fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Naudokite fluxer.com oficialiam egzemplioriui arba tikslų savarankiškai priglobto egzemplioriaus URL.';

  @override
  String get resetToDefaultInstance => 'Atstatyti į Fluxer';

  @override
  String get instanceConnect => 'Prisijungti';

  @override
  String get instanceConnecting => 'Jungiamasi…';

  @override
  String get instanceConnectFailed => 'Nepavyko prisijungti prie serverio';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nepavyko prisijungti prie $domain. Pabandykite dar kartą.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nepavyko nuskaityti šio egzemplioriaus konfigūracijos. Patikrinkite adresą ir bandykite dar kartą.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Šis egzempliorius per senas šiai programėlei. Paprašykite $domain administratoriaus atnaujinti Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain naudoja naujesnę Fluxer versiją nei ši programėlė. Atnaujinkite programėlę ir bandykite dar kartą.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain nenaudoja saugaus ryšio (https). Fluxer per http jungiasi tik prie instancijų jūsų vietiniame tinkle.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Šio egzemplioriaus naudoti negalima';

  @override
  String get instanceCompatibilityRetry => 'Bandyti dar kartą';

  @override
  String get instanceCompatibilityUpdateApp => 'Atnaujinti programėlę';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Naujienų ieškokite būsenos puslapyje.';

  @override
  String get instanceCompatibilityStatusPageLink => 'būsenos puslapis';

  @override
  String get recentInstances => 'Neseniai naudoti serveriai';

  @override
  String removeRecentInstance(String domain) {
    return 'Pašalinti $domain iš neseniai naudotų serverių';
  }

  @override
  String get instanceSheetTitle => 'Prisijungti prie serverio';

  @override
  String get changeInstance => 'Keisti';

  @override
  String get instanceConnectionRequired =>
      'Norint prisijungti, reikia prisijungti prie serverio';

  @override
  String get guildNavbarDirectMessages => 'Tiesioginės žinutės';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Naršyti bendruomenes';

  @override
  String get discoveryExplore => 'Naršyti';

  @override
  String get discoveryExplorePublicCommunities => 'Naršyti viešas bendruomenes';

  @override
  String get discoveryListingSubheading =>
      'Norite, kad jūsų bendruomenė būtų čia? Pateikite paraišką, jei atitinkate reikalavimus jūsų bendruomenės nustatymuose > Naršyti.';

  @override
  String get discoverySearchCommunities => 'Ieškoti bendruomenių';

  @override
  String get discoveryFilterByLanguage => 'Filtruoti pagal kalbą';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Visos kalbos';

  @override
  String get discoveryAllCategories => 'Visi';

  @override
  String get discoveryCategoryGaming => 'Žaidimai';

  @override
  String get discoveryCategoryMusic => 'Muzika';

  @override
  String get discoveryCategoryEntertainment => 'Pramogos';

  @override
  String get discoveryCategoryEducation => 'Švietimas';

  @override
  String get discoveryCategoryScienceAndTechnology =>
      'Mokslas ir technologijos';

  @override
  String get discoveryCategoryContentCreator => 'Turinio kūrėjas';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime ir manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmai ir TV';

  @override
  String get discoveryCategoryOther => 'Kita';

  @override
  String get discoveryNoCommunitiesMatch => 'Nėra atitinkančių bendruomenių.';

  @override
  String get discoveryJoinCommunity => 'Prisijungti prie bendruomenės';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Prisijungta';

  @override
  String discoveryOnlineCount(String count) {
    return '$count prisijungę';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString narių',
      one: '1 narys',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Aprašo nėra.';

  @override
  String get discoveryCommunities => 'Bendruomenės';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nepavyko prisijungti prie šios bendruomenės';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Kažkas nepavyko. Bandykite dar kartą po akimirkos.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ši bendruomenė pilna';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ši bendruomenė pasiekė narių limitą, todėl dabar negalite prisijungti.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Pasiekėte bendruomenių limitą';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Pasiekėte didžiausią bendruomenių skaičių. Išeikite iš vienos ir bandykite dar kartą.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Negalite prisijungti prie šios bendruomenės';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Esate užblokuotas šioje bendruomenėje.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ši bendruomenė nebepasiekiama';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Gali būti, kad ji pasitraukė iš skilties „Naršyti“ arba išjungė naujų narių prisijungimą. Atnaujinkite puslapį ir jos daugiau nebematysite.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Per greitai';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Palaukite ir bandykite dar kartą.';

  @override
  String get guildNavbarAddCommunity => 'Pridėti bendruomenę';

  @override
  String get guildNavbarHelp => 'Pagalba';

  @override
  String get scrollIndicatorNew => 'Nauja';

  @override
  String get scrollIndicatorNewMessages => 'Naujos žinutės';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Sutraukti aplanką „$folderName“';
  }

  @override
  String get guildNavbarGuildSelected => 'pasirinkta';

  @override
  String get guildNavbarGuildUnread => 'neskaityta';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paminėjimų',
      one: '1 paminėjimas',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'nutildyta';

  @override
  String get authShowPassword => 'Rodyti slaptažodį';

  @override
  String get authHidePassword => 'Slėpti slaptažodį';

  @override
  String get authCheckStillWorking => 'Vis dar dirbama…';

  @override
  String get authVerificationFailed =>
      'Nepavyko užbaigti patvirtinimo. Bandykite dar kartą.';

  @override
  String get chatLoadingMessages => 'Įkeliamos žinutės';

  @override
  String get friendsMessageFriend => 'Žinutė';

  @override
  String get friendsFriendActions => 'Veiksmai su draugu';

  @override
  String get friendsAcceptRequest => 'Priimti draugystės užklausą';

  @override
  String get friendsDeclineRequest => 'Atmesti draugystės prašymą';

  @override
  String get friendsCancelRequest => 'Atšaukti draugystės užklausą';

  @override
  String get friendsOpenInbox => 'Gauta';

  @override
  String get friendsPageTitle => 'Mano draugai';

  @override
  String get friendsActiveNowTitle => 'Aktyvūs dabar';

  @override
  String get friendsActiveNowEmptyTitle => 'Kol kas ramu...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Kai draugai bus aktyvūs balso kanaluose, jų veikla bus rodoma čia.';

  @override
  String get friendsTabOnline => 'Prisijungęs';

  @override
  String get friendsTabAll => 'Visi';

  @override
  String get friendsTabPending => 'Laukiama';

  @override
  String get friendsTabBlocked => 'Užblokuoti';

  @override
  String get friendsSearchOnline => 'Ieškoti prisijungusių draugų';

  @override
  String get friendsSearchAll => 'Ieškoti draugų';

  @override
  String get friendsSearchPending => 'Ieškoti laukiančių užklausų';

  @override
  String get friendsSearchBlocked => 'Ieškoti užblokuotų naudotojų';

  @override
  String get friendsEmptySearchTitle => 'Nėra draugų, atitinkančių paiešką';

  @override
  String get friendsEmptySearchBody =>
      'Pabandykite kitą vardą arba patikrinkite rašybą.';

  @override
  String get friendsEmptyOnlineTitle => 'Nėra prisijungusių draugų';

  @override
  String get friendsEmptyOnlineBody => 'Kai jie prisijungs, jie atsiras čia.';

  @override
  String get friendsEmptyAllTitle => 'Dar nėra draugų';

  @override
  String get friendsEmptyAllBody => 'Ten, kur einame, reikia daugiau draugų.';

  @override
  String get friendsEmptyPendingTitle => 'Nėra laukiančių užklausų';

  @override
  String get friendsEmptyPendingBody =>
      'Čia rodomos laukiančios draugystės užklausos.';

  @override
  String get friendsEmptyBlockedBody => 'Nieko neužblokavote.';

  @override
  String get friendsOutgoingStatus => 'Išsiųsta draugystės užklausa';

  @override
  String get friendsBlockedStatus => 'Užblokuotas';

  @override
  String get profileRemoveFriend => 'Pašalinti draugą';

  @override
  String get profileUnblockUser => 'Atblokuoti naudotoją';

  @override
  String get profileAcceptFriendRequest => 'Priimti draugystės užklausą';

  @override
  String get profileCancelFriendRequest => 'Atšaukti draugystės užklausą';

  @override
  String get profileSendFriendRequest => 'Pridėti draugą';

  @override
  String get accountOverflowMenu => 'Paskyros parinktys';

  @override
  String get navHome => 'Pagrindinis';

  @override
  String get navNotifications => 'Pranešimai';

  @override
  String get navYou => 'Jūs';

  @override
  String get guildFolderSettingsTitle => 'Aplanko nustatymai';

  @override
  String get guildFolderNameLabel => 'Aplanko pavadinimas';

  @override
  String get guildFolderColorLabel => 'Aplanko spalva';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Rodyti piktogramą sutraukus';

  @override
  String get guildFolderIconLabel => 'Aplanko piktograma';

  @override
  String get guildFolderDelete => 'Ištrinti aplanką';

  @override
  String get guildFolderIconFolder => 'Aplankas';

  @override
  String get guildFolderIconStar => 'Žvaigždutė';

  @override
  String get guildFolderIconHeart => 'Širdelė';

  @override
  String get guildFolderIconBookmark => 'Žymė';

  @override
  String get guildFolderIconGameController => 'Žaidimų pultelis';

  @override
  String get guildFolderIconShield => 'Skydas';

  @override
  String get guildFolderIconMusicNote => 'Muzikos nata';

  @override
  String get guildFolderMarkAsRead => 'Pažymėti aplanką kaip perskaitytą';

  @override
  String get guildBulkMuteCommunities => 'Nutildyti bendruomenes';

  @override
  String get guildBulkUnmuteCommunities => 'Įjungti bendruomenių garsą';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Bendruomenės pranešimų nustatymai';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Bendruomenės privatumo nustatymai';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Leisti @everyone ir @here';

  @override
  String get guildBulkAllowRoleMentions => 'Leisti paminėti vaidmenį';

  @override
  String get guildBulkEnableMobilePush =>
      'Įjungti tiesioginius pranešimus mobiliajame įrenginyje';

  @override
  String get guildBulkDisableMobilePush =>
      'Išjungti mobiliųjų įrenginių pranešimus';

  @override
  String get guildBulkAllowDirectMessages => 'Leisti tiesiogines žinutes';

  @override
  String get guildBulkBlockDirectMessages => 'Blokuoti tiesiogines žinutes';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Leisti botų tiesiogines žinutes';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blokuoti botų tiesiogines žinutes';

  @override
  String get guildNavbarGroupDm => 'Grupės DM';

  @override
  String get guildNavbarCreateChannel => 'Sukurti kanalą';

  @override
  String get guildNavbarChannelType => 'Kanalo tipas';

  @override
  String get guildNavbarTextChannel => 'Teksto kanalas';

  @override
  String get guildNavbarTextChannelDescription =>
      'Siųskite žinutes, vaizdus, GIF ir jaustukus';

  @override
  String get guildNavbarVoiceChannel => 'Balso kanalas';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Bendraukite balsu, vaizdo įrašais ir bendrinkite ekraną';

  @override
  String get guildNavbarLinkChannel => 'Nuorodos kanalas';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Greita prieiga prie išorinės svetainės ar išteklių';

  @override
  String get guildNavbarNameLabel => 'Pavadinimas';

  @override
  String get guildNavbarNewChannelHint => 'naujas-kanalas';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanalo tipo pasirinkimas';

  @override
  String get guildNavbarPrivateChannel => 'Privatus kanalas';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Šį kanalą matys tik pasirinkti nariai ir vaidmenys.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Pridėti narius arba vaidmenis';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Ieškoti narių arba vaidmenų';

  @override
  String get guildNavbarCreateCategory => 'Sukurti kategoriją';

  @override
  String get guildNavbarNewCategoryHint => 'Nauja kategorija';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Pakviesti draugus į $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Gavėjai pateks į #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Ieškoti draugų';

  @override
  String get guildNavbarNoFriendsYet => 'Dar nėra draugų';

  @override
  String get guildNavbarNoResults => 'Nėra rezultatų';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Arba nusiųskite kvietimo nuorodą draugui:';

  @override
  String get guildNavbarInviteLink => 'Kvietimo nuoroda';

  @override
  String get guildNavbarCopy => 'Kopijuoti';

  @override
  String get guildNavbarCopied => 'Nukopijuota!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Jūsų kvietimo nuoroda baigiasi po 7 dienų.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ši kvietimo nuoroda niekada nenustos galioti.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Jūsų kvietimo nuoroda baigsis po $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Redaguoti kvietimo nuorodą';

  @override
  String get guildNavbarInviteLinkSettings => 'Kvietimo nuorodos nustatymai';

  @override
  String get guildNavbarExpireAfter => 'Nustoja galioti po';

  @override
  String get guildNavbarMaxUses => 'Didžiausias naudojimo skaičius';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Suteikti laikino narystės';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Nariai bus pašalinti, kai išeis iš prisijungimo, nebent bus priskirtas vaidmuo';

  @override
  String get guildNavbarCreateNewLink => 'Kurti naują nuorodą';

  @override
  String get guildNavbarSent => 'Išsiųsta';

  @override
  String get guildNavbarInvite => 'Kviesti';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Palikti bendruomenę';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Ar tikrai norite palikti šią bendruomenę? Jūs nebegalėsite matyti jokių žinučių.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Palikti bendruomenę';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Ištrinti savo žinutes šioje bendruomenėje?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Visam laikui ištrinkite kiekvieną jūsų čia išsiųstą žinutę, visuose kanaluose. Negalima atšaukti.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Ištrinti mano žinutes';

  @override
  String get guildNavbarDeletedYourMessages => 'Ištrynėte jūsų žinutes';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nepavyko ištrinti jūsų žinučių';

  @override
  String get guildNavbarRemoveOverride => 'Pašalinti perrašymą';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Nutildyta iki $formattedDate';
  }

  @override
  String get channelMutedHint => 'Nutildyta';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Pasiekiama tik $productName darbuotojams';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Kvietimai šioje bendruomenėje šiuo metu pristabdyti';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Kvietimai pristabdyti po įtariamo reido';

  @override
  String get guildNavbarDurationNever => 'niekada';

  @override
  String get guildNavbarDuration30Minutes => '30 minučių';

  @override
  String get guildNavbarDuration1Hour => '1 valanda';

  @override
  String get guildNavbarDuration6Hours => '6 valandos';

  @override
  String get guildNavbarDuration12Hours => '12 valandų';

  @override
  String get guildNavbarDuration1Day => '1 diena';

  @override
  String get guildNavbarDuration7Days => '7 dienos';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekundžių';
  }

  @override
  String get guildNavbarNever => 'Niekada';

  @override
  String get guildNavbarNoLimit => 'Be apribojimų';

  @override
  String get guildNavbarOneUse => '1 naudojimas';

  @override
  String guildNavbarUses(int count) {
    return '$count panaudojimų';
  }

  @override
  String get guildMenuMarkAsRead => 'Pažymėti kaip perskaitytą';

  @override
  String get guildMenuInviteMembers => 'Kviesti narius';

  @override
  String get guildMenuCommunitySettings => 'Bendruomenės nustatymai';

  @override
  String get guildMenuEditCommunityProfile => 'Redaguoti bendruomenės profilį';

  @override
  String get guildMenuUnmuteCommunity => 'Įjungti bendruomenės garsą';

  @override
  String get guildMenuMuteCommunity => 'Nutildyti bendruomenę';

  @override
  String get guildMenuHideMutedChannels => 'Slėpti nutildytus kanalus';

  @override
  String get guildMenuDebugCommunity => 'Derinti bendruomenę';

  @override
  String get guildMenuCopyCommunityId => 'Kopijuoti bendruomenės ID';

  @override
  String get guildMenuReportCommunity => 'Pranešti apie bendruomenę';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Iki $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Pagrindiniai';

  @override
  String get guildMenuSettingsRoles => 'Vaidmenys ir leidimai';

  @override
  String get guildMenuSettingsEmoji => 'Jaustukai';

  @override
  String get guildMenuSettingsStickers => 'Lipdukai';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sauga ir moderavimas';

  @override
  String get guildMenuSettingsActivityLog => 'Veiklos žurnalas';

  @override
  String get guildMenuSettingsWebhooks => 'Webhookai';

  @override
  String get guildMenuSettingsDiscovery => 'Naršyti';

  @override
  String get guildMenuSettingsMembers => 'Nariai';

  @override
  String get guildMenuSettingsInviteLinks => 'Kvietimai';

  @override
  String get guildMenuSettingsBans => 'Užblokuoti nariai';

  @override
  String get guildMenuSettingsChannels => 'Kanalai';

  @override
  String get guildSettingsNoPermission =>
      'Neturite leidimo peržiūrėti šio nustatymų skirtuko.';

  @override
  String get guildSettingsOverviewIconTitle => 'Piktograma';

  @override
  String get guildSettingsOverviewBannerTitle => 'Reklamjuostė';

  @override
  String get guildSettingsOverviewNameTitle => 'Pavadinimas';

  @override
  String get guildSettingsOverviewNameHint => 'Mano nuostabi bendruomenė';

  @override
  String get guildSettingsCreateRole => 'Kurti vaidmenį';

  @override
  String get guildSettingsRolesListTitle => 'Vaidmenys';

  @override
  String get guildSettingsRolesNewRole => 'Naujas vaidmuo';

  @override
  String get guildSettingsRolesDeleteRole => 'Ištrinti vaidmenį';

  @override
  String get guildSettingsRolesBackToRoles => 'Atgal į vaidmenis';

  @override
  String get guildSettingsBackToSettings => 'Grįžti į nustatymus';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Redaguoti \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Konfigūruoti vaidmens nustatymus ir leidimus';

  @override
  String get guildSettingsRolesDisplaySection => 'Rodymas';

  @override
  String get guildSettingsRolesRoleName => 'Vaidmens pavadinimas';

  @override
  String get guildSettingsRolesRoleColor => 'Vaidmens spalva';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Įveskite spalvą (šešioliktainis, rgb(), hsl() arba pavadinimas) arba naudokite parinkiklį.';

  @override
  String get guildSettingsRolesShowSeparately => 'Rodyti šį vaidmenį atskirai';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Narių sąraše rodo narius, turinčius šį vaidmenį, atskirame skyriuje.';

  @override
  String get guildSettingsRolesAllowMentions => 'Leisti paminėti šį vaidmenį';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Nariai, turintys „$permission“ leidimą, visada gali paminėti vaidmenis, nepaisant šio nustatymo.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Vaidmens piktograma';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Įkelkite paveikslėlį arba pasirinkite jaustuką. Prie nario vardo rodoma aukščiausio jo vaidmens, turinčio piktogramą, piktograma.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Ne mažiau kaip $minimumSize, iki $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Įkelti vaidmens piktogramą';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Dabartinė vaidmens piktograma, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Dabartinė vaidmens piktograma, įkeltas paveikslėlis';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Pasirinkti jaustuką';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Įkelti paveikslėlį';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Pašalinti piktogramą';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animuotos piktogramos nepalaikomos. Naudokite statinį paveikslėlį.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Šis failo tipas nepalaikomas. Palaikomi tipai: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Nepavyko įkelti šio paveikslėlio. Pabandykite kitą.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Štai kaip atrodo žinutės';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Vaidmens piktograma, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Apkarpyti vaidmens piktogramą';

  @override
  String get roleIconCropSave => 'Išsaugoti piktogramą';

  @override
  String get roleIconCropSkip => 'Praleisti apkarpymą';

  @override
  String get roleIconCropFailed =>
      'Nepavyko apkarpyti piktogramos. Bandykite dar kartą.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Vilkite, kad pakeistumėte vaidmens piktogramos padėtį, ir priartinkite pelės ratuku arba suglausdami pirštus. Rekomenduojamas minimalus dydis yra $minimumWidth×$minimumHeight pikselių.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Naudokite šį mygtuką, kad greitai išvalytumėte visus leidimus.';

  @override
  String get guildSettingsRolesClearPermissions => 'Išvalyti leidimus';

  @override
  String get guildSettingsRolesPermissionsSection => 'Leidimai';

  @override
  String get guildSettingsRolesSearchPermissions => 'Ieškoti leidimų';

  @override
  String get guildSettingsRolesDenseLayout => 'Tankus išdėstymas';

  @override
  String get guildSettingsRolesComfyLayout => 'Patogus išdėstymas';

  @override
  String get guildSettingsRolesSingleColumn => 'Vienas stulpelis';

  @override
  String get guildSettingsRolesTwoColumns => 'Du stulpeliai';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Leidimų nerasta';

  @override
  String get guildSettingsRolesHoistOrder => 'Iškėlimo tvarka';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Atkurti numatytuosius';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Vilkite vaidmenis, kad pakeistumėte jų rodymo tvarką narių sąraše.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Nėra iškeltų vaidmenų. Vaidmens nustatymuose įjunkite „Rodyti šį vaidmenį atskirai“, kad jis būtų rodomas čia.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Norint redaguoti šiuos leidimus, reikia turėti „$permission“ leidimą';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Negalite redaguoti vaidmens, kuris yra tokio pat lygio arba aukštesnis už jūsų aukščiausią vaidmenį';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Negalite suteikti leidimo, kurio neturite';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Negalite pašalinti šio leidimo, nes jis būtų pašalintas iš jūsų paties';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Vaidmenys sėkmingai atnaujinti';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Vaidmuo sėkmingai sukurtas';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Vaidmuo sėkmingai ištrintas';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Iškėlimo tvarka atkurta į numatytąją';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Reikalingas vaidmens pavadinimas';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Prieš išsaugodami suteikite vaidmeniui pavadinimą.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Nepavyko sukurti vaidmens';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nepavyko atnaujinti vaidmenų';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Nepavyko ištrinti vaidmens';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Nepavyko ištrinti \"$name\". Pabandykite dar kartą.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nepavyko atkurti iškėlimo tvarkos';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Bandyti dar kartą po akimirkos.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Ar tikrai norite ištrinti $name vaidmenį? Visi nariai, turintys šį vaidmenį, jo neturės.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Visa bendruomenė';

  @override
  String get permissionCategoryMessagesMedia => 'Žinutės ir medija';

  @override
  String get permissionCategoryModeration => 'Moderavimas';

  @override
  String get permissionCategoryChannelAccess => 'Prieiga prie kanalo';

  @override
  String get permissionCategoryChannelManagement => 'Kanalų valdymas';

  @override
  String get permissionCategoryAudioVideo => 'Garsas ir vaizdas';

  @override
  String get permissionAdministrator => 'Administratorius';

  @override
  String get permissionAdministratorDescription =>
      'Suteikia visus leidimus ir apeina kanalo apribojimus. Labai jautrus leidimas.';

  @override
  String get permissionViewActivityLog => 'Peržiūrėti veiklos žurnalą';

  @override
  String get permissionViewActivityLogDescription =>
      'Skaityti bendruomenės veiklos žurnalą apie pakeitimus ir moderavimo veiksmus.';

  @override
  String get permissionManageCommunity => 'Tvarkyti bendruomenę';

  @override
  String get permissionManageCommunityDescription =>
      'Redaguoti bendruosius nustatymus, pvz., pavadinimą, aprašą ir piktogramą.';

  @override
  String get permissionManageRoles => 'Tvarkyti vaidmenis';

  @override
  String get permissionManageRolesDescription =>
      'Kurti, redaguoti arba ištrinti vaidmenis, esančius žemiau jūsų aukščiausio vaidmens. Taip pat leidžia redaguoti kanalo leidimų perrašymus.';

  @override
  String get permissionManageChannels => 'Tvarkyti kanalus';

  @override
  String get permissionManageChannel => 'Tvarkyti kanalą';

  @override
  String get permissionManageChannelDescription =>
      'Pervadinti ir redaguoti šio kanalo nustatymus.';

  @override
  String get permissionManagePermissions => 'Tvarkyti leidimus';

  @override
  String get permissionManagePermissionsDescription =>
      'Redaguoti šio kanalo vaidmenų ir narių perrašymus.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Kurti, redaguoti arba ištrinti šio kanalo webhookus.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Peržiūrėti šio kanalo narių sąrašą.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Tvarkykite šio kanalo kvietimo nuorodas.';

  @override
  String get permissionOverwriteDeny => 'Neleisti';

  @override
  String get permissionOverwriteInherit => 'Neutralus (paveldėti)';

  @override
  String get permissionOverwriteAllow => 'Leisti';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Šiais mygtukais galite greitai nustatyti visus leidimus.';

  @override
  String get permissionManageChannelsDescription =>
      'Kurti, redaguoti arba ištrinti kanalus ir kategorijas.';

  @override
  String get permissionKickMembers => 'Išmesti narius';

  @override
  String get permissionBanMembers => 'Užblokuoti narius';

  @override
  String get permissionCreateInviteLinks => 'Kurti kvietimo nuorodas';

  @override
  String get permissionChangeOwnNickname => 'Keisti savo slapyvardį';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Atnaujinkite savo slapyvardį.';

  @override
  String get permissionManageNicknames => 'Tvarkyti slapyvardžius';

  @override
  String get permissionManageNicknamesDescription =>
      'Keisti kitų narių slapyvardžius.';

  @override
  String get permissionCreateEmojiStickers => 'Kurti jaustukus ir lipdukus';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Įkelkite naujų jaustukų ir lipdukų bei tvarkykite savo kūrinius.';

  @override
  String get permissionManageEmojiStickers => 'Tvarkyti jaustukus ir lipdukus';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Redaguoti arba ištrinti kitų narių sukurtus jaustukus ir lipdukus.';

  @override
  String get permissionManageWebhooks => 'Tvarkyti webhookus';

  @override
  String get permissionManageWebhooksDescription =>
      'Kurti, redaguoti arba ištrinti webhookus.';

  @override
  String get permissionSendMessages => 'Siųsti žinutes';

  @override
  String get permissionSendTtsMessages => 'Siųsti TTS žinutes';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Siųsti tekstinius pranešimus balsu.';

  @override
  String get permissionManageMessages => 'Tvarkyti žinutes';

  @override
  String get permissionManageMessagesDescription =>
      'Ištrinti kitų narių žinutes. Prisegimas valdomas atskirai.';

  @override
  String get permissionPinMessages => 'Prisegti žinutes';

  @override
  String get permissionEmbedLinks => 'Įterpti nuorodas';

  @override
  String get permissionAttachFiles => 'Pridėti failus';

  @override
  String get permissionMentionEveryone => 'Naudokite @everyone/@here ir @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'Paminėti visus arba bet kurį vaidmenį (net jei vaidmens nustatymai neleidžia jo minėti).';

  @override
  String get permissionUseExternalEmoji => 'Naudoti išorinius jaustukus';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Naudoti jaustukus iš kitų bendruomenių.';

  @override
  String get permissionUseExternalStickers => 'Naudoti išorinius lipdukus';

  @override
  String get permissionAddReactions => 'Pridėti reakcijas';

  @override
  String get permissionAddReactionsDescription =>
      'Pridėti naujų reakcijų į žinutes.';

  @override
  String get permissionBypassSlowmode => 'Nepaisyti lėtojo režimo';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Nepaisyti žinučių siuntimo dažnio apribojimų kanale.';

  @override
  String get permissionTimeOutMembers => 'Laikinai apriboti narius';

  @override
  String get permissionTimeOutMembersDescription =>
      'Neleisti nariams siųsti žinučių, reaguoti ir prisijungti prie balso pokalbių tam tikrą laiką.';

  @override
  String get permissionViewChannel => 'Peržiūrėti kanalą';

  @override
  String get permissionViewChannelMembers => 'Peržiūrėti kanalo narius';

  @override
  String get permissionViewChannelMembersDescription =>
      'Peržiūrėti šios bendruomenės kanalų narių sąrašą.';

  @override
  String get permissionConnect => 'Prijungti';

  @override
  String get permissionSpeak => 'Kalbėti';

  @override
  String get permissionStreamVideo => 'Transliuoti vaizdą';

  @override
  String get permissionUseVoiceActivity => 'Naudoti balso aktyvavimą';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Be šio leidimo privaloma naudoti kalbėjimą paspaudus.';

  @override
  String get permissionPrioritySpeaker => 'Prioritetinis kalbėtojas';

  @override
  String get permissionMuteMembers => 'Nutildyti narius';

  @override
  String get permissionDeafenMembers => 'Išjungti narių garsą';

  @override
  String get permissionMoveMembers => 'Perkelti narius';

  @override
  String get permissionMoveMembersDescription =>
      'Vilkite narius tarp kanalų, į kuriuos jie gali patekti.';

  @override
  String get permissionSetVoiceRegion => 'Nustatyti balso regioną';

  @override
  String get permissionManageThreads => 'Tvarkyti gijas';

  @override
  String get permissionManageThreadsDescription =>
      'Pervadinti, archyvuoti, užrakinti ir trinti gijas, nustatyti jų lėtąjį režimą ir matyti privačias gijas.';

  @override
  String get permissionCreatePublicThreads => 'Kurti viešas gijas';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Pradėti gijas, kurias mato visi, galintys matyti kanalą.';

  @override
  String get permissionCreatePrivateThreads => 'Kurti privačias gijas';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Pradėti gijas tik su kvietimu.';

  @override
  String get permissionSendMessagesInThreads => 'Siųsti žinutes gijose';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Siųsti žinutes gijose ir forumo įrašuose.';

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
  String get threadErrorArchived => 'Ši gija archyvuota.';

  @override
  String get threadErrorLocked =>
      'Ši gija užrakinta. Rašyti joje arba ją atidaryti iš naujo gali tik moderatoriai.';

  @override
  String get threadErrorAlreadyCreated => 'Šiai žinutei gija jau sukurta.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ši bendruomenė pasiekė aktyvių gijų limitą.';

  @override
  String get threadErrorMaxMembers => 'Ši gija pasiekė narių limitą.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Šiame forume galima prisegti tik vieną įrašą.';

  @override
  String get threadErrorMaxForumTags =>
      'Forumas gali turėti ne daugiau kaip 20 žymų.';

  @override
  String get threadErrorTagNamesUnique =>
      'Žymų pavadinimai turi būti unikalūs.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Prieš reikalaudami žymų, pridėkite žymą, kurią gali naudoti visi.';

  @override
  String get threadErrorTagRequired =>
      'Pasirinkite bent vieną žymą šiam įrašui.';

  @override
  String get threadErrorUnknownTag => 'Vienos iš pasirinktų žymų nebėra.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Šie pranešimų nustatymai netinka gijai.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Įrašai dar indeksuojami. Netrukus pabandykite dar kartą.';

  @override
  String get threadErrorInvalidChannelType =>
      'Šis veiksmas šiame kanale negalimas.';

  @override
  String get threadCreate => 'Sukurti giją';

  @override
  String get threadName => 'Gijos pavadinimas';

  @override
  String get threadNameRequired => 'Suteikite gijai pavadinimą.';

  @override
  String get threadNewThreadPlaceholder => 'Nauja gija';

  @override
  String get threadPrivate => 'Privati gija';

  @override
  String get threadPrivateDescription =>
      'Šią giją matys tik jūsų pakviesti žmonės ir moderatoriai.';

  @override
  String get threadStarterMessage => 'Žinutė';

  @override
  String get threadStarterMessagePlaceholder =>
      'Rašykite žinutę, kad pradėtumėte pokalbį!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kitą giją galėsite pradėti po $seconds sekundžių.',
      many: 'Kitą giją galėsite pradėti po $seconds sekundės.',
      few: 'Kitą giją galėsite pradėti po $seconds sekundžių.',
      one: 'Kitą giją galėsite pradėti po $seconds sekundės.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nepavyko pradėti gijos: $detail';
  }

  @override
  String get threadBrowserTitle => 'Gijos';

  @override
  String get threadBrowserActive => 'Aktyvios';

  @override
  String get threadBrowserArchived => 'Uždarytos';

  @override
  String get threadBrowserJoined => 'Dalyvaujate';

  @override
  String get threadBrowserOtherActive => 'Kitos aktyvios gijos';

  @override
  String get threadBrowserPublic => 'Viešos gijos';

  @override
  String get threadBrowserPrivate => 'Privačios gijos';

  @override
  String get threadBrowserEmpty =>
      'Gijų nėra. Gija yra laikinas tekstinis kanalas, padedantis susitelkti į vieną pokalbį.';

  @override
  String get threadBrowserArchivedEmpty => 'Uždarytų gijų nėra.';

  @override
  String get threadBrowserLoadMore => 'Įkelti daugiau';

  @override
  String get threadBrowserSearch => 'Ieškoti gijų';

  @override
  String get threadBrowserSearchEmpty => 'Paiešką atitinkančių gijų nėra';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Pabandykite kitą pavadinimą arba patikrinkite kitą skirtuką.';

  @override
  String get threadBrowserSearchFailed =>
      'Nepavyko ieškoti gijų. Bandykite dar kartą vėliau.';

  @override
  String get threadBrowserSearchIndexing =>
      'Šios bendruomenės paieška dar ruošiama. Netrukus bandysime dar kartą...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count žinučių',
      many: '$count žinutės',
      few: '$count žinutės',
      one: '$count žinutė',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Kai kurie paminėti vaidmenys nebuvo pridėti prie šios gijos.';

  @override
  String get threadMembers => 'Gijos nariai';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count narių',
      many: '$count nario',
      few: '$count nariai',
      one: '$count narys',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Prie šios gijos dar niekas neprisijungė.';

  @override
  String threadRemoveMember(String name) {
    return 'Pašalinti $name iš gijos';
  }

  @override
  String get threadJoin => 'Prisijungti prie gijos';

  @override
  String get threadLeave => 'Palikti giją';

  @override
  String get threadJoinNotice =>
      'Prisijunkite prie šios gijos, kad galėtumėte ją sekti kanalų sąraše ir gauti pranešimus.';

  @override
  String get threadArchivedNotice =>
      'Ši gija uždaryta. Išsiuntus žinutę, ji vėl bus atidaryta.';

  @override
  String get threadLockedNotice =>
      'Ši gija užrakinta. Žinutes siųsti gali tik moderatoriai.';

  @override
  String get threadArchive => 'Uždaryti giją';

  @override
  String get threadUnarchive => 'Vėl atidaryti giją';

  @override
  String get threadLock => 'Užrakinti giją';

  @override
  String get threadUnlock => 'Atrakinti giją';

  @override
  String get threadDelete => 'Ištrinti giją';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Ar tikrai norite ištrinti $threadName? Šio veiksmo anuliuoti negalima.';
  }

  @override
  String get threadDeleted => 'Gija ištrinta';

  @override
  String get threadMarkAsRead => 'Pažymėti kaip perskaitytą';

  @override
  String get threadMute => 'Nutildyti giją';

  @override
  String get threadUnmute => 'Įjungti gijos garsą';

  @override
  String get threadMuted => 'Gija nutildyta';

  @override
  String get threadUnmuted => 'Gijos nutildymas išjungtas';

  @override
  String get threadNotificationSettings => 'Pranešimų nustatymai';

  @override
  String get threadNotificationParentDefault =>
      'Naudoti kanalo numatytuosius nustatymus';

  @override
  String get threadCopyLink => 'Kopijuoti nuorodą';

  @override
  String get threadCopyId => 'Kopijuoti gijos ID';

  @override
  String get threadMoreOptions => 'Daugiau parinkčių';

  @override
  String get threadSettings => 'Gijos nustatymai';

  @override
  String get threadSettingsSaved => 'Gijos nustatymai išsaugoti';

  @override
  String get threadAutoArchive => 'Slėpti po neaktyvumo';

  @override
  String get threadAutoArchiveDescription =>
      'Po tiek laiko be veiklos gija nebebus rodoma kanalų sąraše.';

  @override
  String get threadDefaultAutoArchive => 'Numatytasis slėpimas po neaktyvumo';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Po tiek laiko be veiklos naujos gijos nebebus rodomos kanalų sąraše.';

  @override
  String get threadDefaultSlowmode => 'Numatytasis gijų lėtasis režimas';

  @override
  String get threadAutoArchiveOneHour => '1 valanda';

  @override
  String get threadAutoArchiveOneDay => '24 valandos';

  @override
  String get threadAutoArchiveThreeDays => '3 dienos';

  @override
  String get threadAutoArchiveOneWeek => '1 savaitė';

  @override
  String get threadInvitable => 'Leisti bet kam pakviesti';

  @override
  String get threadInvitableDescription =>
      'Šios privačios gijos nariai gali pridėti kitų žmonių.';

  @override
  String threadStartedBy(String name) {
    return 'Pradėjo $name';
  }

  @override
  String get threadStarterDeleted => 'Pradinė žinutė buvo ištrinta.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username pradėjo giją: $threadLink. Žr. $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'visas gijas';

  @override
  String get systemThreadCreatedThreadFallback => 'giją';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username pradėjo giją.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Dar nėra pasirinktinių jaustukų.';

  @override
  String get guildSettingsStickersEmpty => 'Dar nėra pasirinktinių lipdukų.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Narių patvirtinimas';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Pasirinkite, ką nariai turi turėti, kad galėtų rašyti žinutes ar siųsti tiesiogines žinutes bendruomenės nariams.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Nariai, turintys vaidmenis, gali apeiti šiuos patikrinimus. Viešosioms erdvėms rekomenduojame įjungti patvirtinimą.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Į skiltį „Naršyti“ įtrauktoms bendruomenėms būtinas bent el. pašto patvirtinimas. Kol jūsų bendruomenė įtraukta į skiltį „Naršyti“, negalite pasirinkti „Nėra“.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Brandus turinys ir įspėjimai apie turinį';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfigūruokite brandaus turinio žymėjimą ir pasirenkamus turinio įspėjimus nariams.';

  @override
  String get guildSettingsModerationMatureToggle => 'Brandus turinys';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Pažymėkite šią bendruomenę kaip turinčią brandaus turinio.';

  @override
  String get guildSettingsVerificationNone => 'Nėra';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Patvirtinimas nereikalingas.';

  @override
  String get guildSettingsVerificationLow => 'Žemas';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Reikalingas patvirtintas el. pašto adresas.';

  @override
  String get guildSettingsVerificationMedium => 'Vidutinis';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Reikalingas patvirtintas el. pašto adresas ir paskyra, kuri yra bent 5 minučių senumo.';

  @override
  String get guildSettingsVerificationHigh => 'Aukštas';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Reikalingi visi vidutinio lygio reikalavimai ir narystė bendruomenėje bent 10 minučių.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Stebėkite moderatorių veiksmus visoje bendruomenėje.';

  @override
  String get guildSettingsAuditLogEmpty => 'Kol kas nėra žurnalų';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Čia bus rodomi moderavimo veiksmai ir bendruomenės pakeitimai.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Visi naudotojai';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Visi veiksmai';

  @override
  String get guildSettingsAuditLogNoReason => 'Priežastis nenurodyta.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Nežinomas naudotojas';

  @override
  String get guildSettingsAuditLogReason => 'Priežastis';

  @override
  String get guildSettingsAuditLogSomeone => 'kažkas';

  @override
  String get guildSettingsAuditLogSomething => 'kažkas';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'nežinomas subjektas';

  @override
  String get guildSettingsAuditLogNothing => 'nieko';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Nežinomas tikslas';

  @override
  String get auditLogActionGuildUpdate => 'Bendruomenė atnaujinta';

  @override
  String get auditLogActionChannelCreate => 'Kanalas sukurtas';

  @override
  String get auditLogActionChannelUpdate => 'Kanalas atnaujintas';

  @override
  String get auditLogActionChannelDelete => 'Kanalas ištrintas';

  @override
  String get auditLogActionThreadCreate => 'Gija sukurta';

  @override
  String get auditLogActionThreadUpdate => 'Gija atnaujinta';

  @override
  String get auditLogActionThreadDelete => 'Gija ištrinta';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanalo perrašymas pridėtas';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanalo perrašymas atnaujintas';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanalo perrašymas pašalintas';

  @override
  String get auditLogActionMemberKick => 'Narys išmestas';

  @override
  String get auditLogActionMemberPrune => 'Nariai pašalinti';

  @override
  String get auditLogActionMemberBanAdd => 'Narys užblokuotas';

  @override
  String get auditLogActionMemberBanRemove => 'Nario užblokavimas panaikintas';

  @override
  String get auditLogActionMemberUpdate => 'Narys atnaujintas';

  @override
  String get auditLogActionMemberRoleUpdate => 'Nario vaidmenys atnaujinti';

  @override
  String get auditLogActionMemberMove => 'Narys perkeltas';

  @override
  String get auditLogActionMemberDisconnect => 'Narys atsijungė';

  @override
  String get auditLogActionBotAdd => 'Botas pridėtas';

  @override
  String get auditLogActionRoleCreate => 'Sukurtas vaidmuo';

  @override
  String get auditLogActionRoleUpdate => 'Vaidmuo atnaujintas';

  @override
  String get auditLogActionRoleDelete => 'Vaidmuo ištrintas';

  @override
  String get auditLogActionInviteCreate => 'Kvietimas sukurtas';

  @override
  String get auditLogActionInviteUpdate => 'Kvietimas atnaujintas';

  @override
  String get auditLogActionInviteDelete => 'Kvietimas ištrintas';

  @override
  String get auditLogActionWebhookCreate => 'Webhookas sukurtas';

  @override
  String get auditLogActionWebhookUpdate => 'Webhookas atnaujintas';

  @override
  String get auditLogActionWebhookDelete => 'Webhookas ištrintas';

  @override
  String get auditLogActionEmojiCreate => 'Jaustukas sukurtas';

  @override
  String get auditLogActionEmojiUpdate => 'Jaustukas atnaujintas';

  @override
  String get auditLogActionEmojiDelete => 'Jaustukas ištrintas';

  @override
  String get auditLogActionStickerCreate => 'Lipdukas sukurtas';

  @override
  String get auditLogActionStickerUpdate => 'Lipdukas atnaujintas';

  @override
  String get auditLogActionStickerDelete => 'Lipdukas ištrintas';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Žinutė ištrinta';

  @override
  String get auditLogActionMessageBulkDelete => 'Žinutės ištrintos';

  @override
  String get auditLogActionMessagePin => 'Žinutė prisegta';

  @override
  String get auditLogActionMessageUnpin => 'Žinutė atsegta';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor atnaujino bendruomenės nustatymus.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor sukūrė kanalą $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor atnaujino kanalą $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor ištrynė kanalą $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor pradėjo giją $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor atnaujino giją $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor ištrynė giją $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor pridėjo kanalo leidimus $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor pridėjo kanalo leidimus $target kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor atnaujino kanalo leidimus $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor atnaujino kanalo leidimus $target kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor pašalino kanalo leidimus $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor pašalino kanalo leidimus $target kanale $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor išmetė $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor uždraudė $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor panaikino draudimą $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor atnaujino $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor atnaujino vaidmenis $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor pašalino neaktyvius narius.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor pašalino narius, neaktyvius $days dienas.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor perkėlė $target į kitą balso kanalą.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor perkėlė $target į $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor atjungė $target nuo balso.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor pridėjo botą $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor sukūrė vaidmenį $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor atnaujino vaidmenį $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor ištrynė vaidmenį $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor sukūrė kvietimą $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor sukūrė kvietimą $target kanalui $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor atnaujino kvietimą $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor atnaujino kvietimą $target kanalui $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor ištrynė kvietimą $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ištrynė kvietimą $target kanalui $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor sukūrė webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor atnaujino webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor ištrynė webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor pridėjo jaustuką $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor atnaujino jaustuką $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor ištrynė jaustuką $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor pridėjo lipduką $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor atnaujino lipduką $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor ištrynė lipduką $target.';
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
    return '$actor ištrynė žinutę.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor ištrynė žinutę kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor ištrynė kelias žinutes.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor ištrynė $count žinutes.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor ištrynė kelias žinutes kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor ištrynė $count žinutes kanale $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor prisegė žinutę.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor prisegė žinutę kanale $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor atsegė žinutę.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor atsegė žinutę kanale $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor atliko auditą $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Atnaujinta $field iš $oldValue į $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Nustatyta $field į $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Panaikinta $field (buvo $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Atnaujinta $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Bendruomenė pervadinta į $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Bendruomenės piktograma atnaujinta.';

  @override
  String get auditLogChangePausedInvites => 'Kvietimai pristabdyti.';

  @override
  String get auditLogChangeResumedInvites => 'Kvietimai vėl įjungti.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Įjungta atskirta reklamjuostė.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Išjungta atskirta reklamjuostė.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Leidžiami lankstūs tekstinių kanalų pavadinimai.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Nebeleidžiami lankstūs tekstinių kanalų pavadinimai.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Paslėpta bendruomenės savininko karūna.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Bendruomenės savininko karūna vėl rodoma.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Leista kitiems klonuoti šios bendruomenės jaustukus.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Nebeleidžiama kitiems klonuoti šios bendruomenės jaustukų.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Leista kitiems klonuoti šios bendruomenės lipdukus.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Nebeleidžiama kitiems klonuoti šios bendruomenės lipdukų.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Kanalas pervadintas į $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Tema panaikinta.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Tema atnaujinta į $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Suaugusiųjų turinys įjungtas.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Suaugusiųjų turinys išjungtas.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Nustatytas slapyvardis $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Slapyvardis $nickname pašalintas.';
  }

  @override
  String get auditLogChangeMutedMember => 'Narys nutildytas.';

  @override
  String get auditLogChangeUnmutedMember => 'Narys atnutildytas.';

  @override
  String get auditLogChangeDeafenedMember => 'Narys apkurdintas.';

  @override
  String get auditLogChangeUndeafenedMember => 'Narys neatkurdintas.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Pridėta $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Pašalinta $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Nustatyta vaidmens piktograma: $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Pakeista vaidmens piktograma iš $oldEmoji į $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Pašalinta vaidmens piktograma';

  @override
  String get auditLogChangeRoleIconSet =>
      'Nustatyta pasirinktinė vaidmens piktograma';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Pakeista pasirinktinė vaidmens piktograma';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Pašalinta pasirinktinė vaidmens piktograma';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanalas: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Žinutė: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Pakvietė $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ištrinta $count žinučių.',
      one: 'Ištrinta $count žinutė.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pašalinti $count nariai.',
      one: 'Pašalintas $count narys.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Šis kvietimas niekada nepasibaigs.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Suteikia laikinus narystės teises.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Suteikia nuolatinius narystės teises.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Peržiūrėkite ir tvarkykite visus savo bendruomenėje sukonfigūruotus webhookus.';

  @override
  String get guildSettingsWebhooksEmpty => 'Nėra webhookų';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Šioje bendruomenėje dar nėra jokių „webhooks“. Eikite į $channelSettingsPath, kad sukurtumėte vieną.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Norint peržiūrėti ir redaguoti šios bendruomenės webhookus, jums reikia „$permission“ leidimo.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Nepavyko įkelti webhookų';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Įkeliant webhookus įvyko klaida. Bandykite dar kartą.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhookai atnaujinti';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nepavyko atnaujinti webhookų';

  @override
  String get guildSettingsUnknownChannel => 'Nežinomas kanalas';

  @override
  String get guildSettingsCopiedUrl => 'URL nukopijuotas į iškarpinę';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Įtraukite savo bendruomenę į skiltį „Naršyti“, kad kiti galėtų ją rasti ir prie jos prisijungti.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Nepakanka narių';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count narių',
      few: '$count nariai',
      one: '$count narys',
    );
    return 'Jūsų bendruomenėje turi būti bent $_temp0, kad ją būtų galima įtraukti į skiltį „Naršyti“.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Būsena:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Laukiama';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Patvirtinta';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Atmestas';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Pašalinta';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Priežastis: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Jūsų bendruomenė įtraukta į skiltį „Naršyti“. Galite atnaujinti savo įrašo informaciją žemiau arba atšaukti, kad jį pašalintumėte.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Jūsų paraiška laukia peržiūros. Vis dar galite atnaujinti savo įrašo informaciją arba atšaukti paraišką.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategorija';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Pasirinkite kategoriją, kuri geriausiai apibūdina jūsų bendruomenę. Ją galite pakeisti bet kada.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Pagrindinė kalba';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Kalba, kuria kalba didžioji jūsų bendruomenės dalis. Ji naudojama rezultatams skiltyje „Naršyti“ filtruoti.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Aprašymas';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Apibūdinkite, kam skirta jūsų bendruomenė';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Aprašymas yra privalomas.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Aprašas turi būti bent $minLength simbolių.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Aprašas negali būti ilgesnis nei $maxLength simbolių.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Pasirinktinės žymos';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Iki $maxTags žymų padeda žmonėms rasti jūsų bendruomenę. Jos rodomos, kai žmonės ieško skiltyje „Naršyti“.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Pridėkite žymą ir paspauskite Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Pridėti';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Pašalinti žymą „$tag“';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Nepavyko pridėti žymos';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Žymos turi būti nuo 2 iki $maxLength simbolių ilgio ir sudarytos iš raidžių bei skaičių.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Galite pridėti ne daugiau kaip $maxTags žymų.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Taikyti';

  @override
  String get guildSettingsDiscoverySave => 'Išsaugoti';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Atsiimti';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Paraiška į skiltį „Naršyti“ išsiųsta';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Įrašas skiltyje „Naršyti“ atnaujintas';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Paraiška į skiltį „Naršyti“ atšaukta';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nepavyko atšaukti paraiškos';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Bandyti dar kartą po akimirkos.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Ieškoti pagal naudotojo vardą arba ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count narių';
  }

  @override
  String get guildMembersRecentTitle => 'Naujausi nariai';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Rodoma $displayedCount iš $totalCount visų narių';
  }

  @override
  String get guildMembersSort => 'Rūšiuoti';

  @override
  String get guildSettingsMembersSortNewest => 'Pirmiausia naujausi';

  @override
  String get guildMembersSortOldest => 'Pirmiausia seniausi';

  @override
  String get guildMembersColumnName => 'Pavadinimas';

  @override
  String get guildMembersColumnMemberSince => 'Narys nuo';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Prisijungė prie „$productName“';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Prisijungimo būdas';

  @override
  String get guildMembersColumnRoles => 'Vaidmenys';

  @override
  String get guildMembersFilterMemberSince => 'Filtruoti pagal narystės datą';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtruoti pagal paskyros sukūrimo datą';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filtruoti pagal prisijungimo būdą';

  @override
  String get guildMembersFilterRoles => 'Filtruoti pagal vaidmenis';

  @override
  String get guildMembersFilterAll => 'Visi';

  @override
  String get guildMembersFilterPast1Hour => 'Per pastarąją valandą';

  @override
  String get guildMembersFilterPast24Hours => 'Paskutinės 24 valandos';

  @override
  String get guildMembersFilterPast7Days => 'Paskutinės 7 dienos';

  @override
  String get guildMembersFilterPast2Weeks => 'Per pastarąsias 2 savaites';

  @override
  String get guildMembersFilterPast3Weeks => 'Paskutinės 3 savaitės';

  @override
  String get guildMembersFilterPast4Weeks => 'Paskutinės 4 savaitės';

  @override
  String get guildMembersFilterPast3Months => 'Paskutiniai 3 mėnesiai';

  @override
  String get guildMembersFilterCustomRange => 'Pasirinktinis laikotarpis...';

  @override
  String get guildMembersDateRangeTitle => 'Pasirinktinis datos intervalas';

  @override
  String get guildMembersDateAfter => 'Po datos';

  @override
  String get guildMembersDateBefore => 'Iki datos';

  @override
  String get guildMembersClearAll => 'Išvalyti viską';

  @override
  String get guildMembersRowsPerPage => 'Eilutės puslapyje';

  @override
  String get guildMembersEmptySearch => 'Niekas neatitinka paieškos.';

  @override
  String get guildMembersLoadError =>
      'Įkeliant narius įvyko klaida. Bandykite dar kartą vėliau.';

  @override
  String get guildMembersIndexing => 'Narių indeksavimas…';

  @override
  String get guildMembersJoinSourceCreator => 'Bendruomenės kūrėjas';

  @override
  String get guildMembersJoinSourceInvite => 'Kviesti';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Kvietimas ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Pakvietė $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Pasirinktinis URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Boto kvietimas';

  @override
  String get guildMembersJoinSourcePlatformAdmin =>
      'Platformos administratorius';

  @override
  String get guildMembersJoinSourceDiscovery => 'Naršyti';

  @override
  String get guildMembersJoinMethodUnknown => 'Nežinoma';

  @override
  String get guildMembersCommunityOwner => 'Bendruomenės savininkas';

  @override
  String get guildMembersViewAllRoles => 'Peržiūrėti visus vaidmenis';

  @override
  String get guildMembersJoinedJustNow => 'Ką tik';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count minučių',
      one: 'prieš 1 minutę',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prieš $count valandų',
      one: 'prieš 1 valandą',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Nariai';

  @override
  String get guildSettingsInvitesTitle => 'Kvietimai';

  @override
  String get guildSettingsInvitesDescription =>
      'Peržiūrėkite visus šios bendruomenės kvietimus. Norėdami sukurti naują kvietimą, eikite į kanalą ir naudokite kvietimo mygtuką.';

  @override
  String get guildSettingsInvitesEmpty => 'Nėra kvietimo nuorodų';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ši bendruomenė dar neturi jokių kvietimo nuorodų. Eikite į kanalą ir sukurkite kvietimą, kad pakviestumėte žmones.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Nepavyko įkelti kvietimų';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Įkeliant kvietimus įvyko klaida. Bandykite dar kartą.';

  @override
  String get guildSettingsInvitesTryAgain => 'Bandyti dar kartą';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Rodyti sukūrimo, o ne galiojimo datą';

  @override
  String get guildSettingsInvitesPauseInvites => 'Pristabdyti kvietimus';

  @override
  String get guildSettingsInvitesEnableInvites => 'Įjungti kvietimus';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Pristabdyti kvietimus į šią bendruomenę';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Įjungti kvietimus šiai bendruomenei';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Pristabdyti kvietimus? Nauji naudotojai negalės prisijungti per kvietimo nuorodas, kol vėl jų neįjungsite. Esamiems nariams tai neturės įtakos.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Įjungti kvietimus? Naudotojai vėl galės prisijungti prie šios bendruomenės naudodami kvietimo nuorodas.';

  @override
  String get guildSettingsInvitesPause => 'Pristabdyti';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Kvietimai šiai bendruomenei pristabdyti.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Kvietimai pristabdyti, nes „$productName“ aptiko galimą reidą. Nauji naudotojai šiuo metu negali prisijungti.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Pakvietė:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanalas:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kodas:';

  @override
  String get guildSettingsInvitesLabelUses => 'Naudojimų skaičius:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Sukurta:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Baigiasi:';

  @override
  String get guildSettingsInvitesUnknown => 'Nežinoma';

  @override
  String get guildSettingsInvitesNoCategory => 'Be kategorijos';

  @override
  String get guildSettingsInvitesExpired => 'Baigėsi';

  @override
  String get guildSettingsInvitesNever => 'Niekada';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopijuoti kvietimo nuorodą';

  @override
  String get guildSettingsInvitesRevoke => 'Atšaukti kvietimą';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nepavyko atšaukti kvietimo';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Nuoroda gali vis dar veikti. Bandykite dar kartą po kurio laiko.';

  @override
  String get guildSettingsBansDescription =>
      'Peržiūrėkite ir tvarkykite užblokuotus narius.';

  @override
  String get guildSettingsBansSearchHint => 'Ieškoti užblokuotų narių';

  @override
  String get guildSettingsBansEmpty => 'Nėra užblokuotų vartotojų.';

  @override
  String get guildSettingsBanExpiresLabel => 'Baigiasi';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nerasta užblokuotų narių, atitinkančių jūsų paiešką.';

  @override
  String get guildSettingsBanDetailsTitle => 'Užblokavimo informacija';

  @override
  String get guildSettingsBanViewDetails => 'Peržiūrėti išsamią informaciją';

  @override
  String get guildSettingsBannedOn => 'Užblokuota';

  @override
  String get guildSettingsBannedBy => 'Užblokavo';

  @override
  String get guildSettingsRevokeBanTitle => 'Panaikinti užblokavimą';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Ar tikrai norite atšaukti $displayName baną? Jis galės vėl prisijungti prie bendruomenės.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Atšauktas $displayName banas';
  }

  @override
  String get guildSettingsCommunitySettings => 'Bendruomenės nustatymai';

  @override
  String get guildSettingsDeleteCommunity => 'Ištrinti bendruomenę';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Ar tikrai norite ištrinti šią bendruomenę? Šio veiksmo anuliuoti negalima. Visi kanalai, žinutės ir nustatymai bus visam laikui ištrinti.';

  @override
  String get guildSettingsCommunityDeleted => 'Bendruomenė ištrinta';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nepavyko ištrinti šios bendruomenės';

  @override
  String get guildSettingsCategoryExpressions => 'Išraiškos';

  @override
  String get guildSettingsCategoryCommunity => 'Bendruomenė';

  @override
  String get guildSettingsCategoryIntegrations => 'Integracijos';

  @override
  String get guildSettingsCategoryPeople => 'Žmonės';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Prekės ženklas';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Atnaujinkite savo piktogramą, pavadinimą, reklamjuostę ir kvietimo foną';

  @override
  String get guildSettingsOverviewBannerUpload => 'Įkelti reklamjuostę';

  @override
  String get guildSettingsOverviewIdleTitle => 'Neaktyvumo nustatymai';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Konfigūruokite AFK kanalą ir laiko intervalą';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistema ir pasveikinimas';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Pasirinkite sistemos ir sveikinimo pranešimų paskirties vietą';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Numatytieji pranešimai';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Bendruomenėms, turinčioms daugiau nei 250 narių, priverstinai nustatomas „tik paminėjimai“ režimas. Jūsų originalus nustatymas išsaugomas ir bus atkurtas, jei bendruomenės narių skaičius nukris žemiau 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Leisti lanksčius teksto kanalo pavadinimus';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Slėpti bendruomenės savininko karūną';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Atskirta reklamjuostė';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Reklamjuostė rodoma atskiroje skiltyje po bendruomenės antrašte.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Įkelti piktogramą';

  @override
  String get guildSettingsOverviewRemoveImage => 'Pašalinti';

  @override
  String get guildSettingsOverviewSplashTitle => 'Kvietimo fonas';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Pokalbio įterpties fonas';

  @override
  String get guildSettingsOverviewUploadBackground => 'Įkelti foną';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Nėra bendruomenės reklamjuostės';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Nėra kvietimo fono';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Peržiūra';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Peržiūrėkite, kaip jūsų kvietimas atrodo lankytojams.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Teksto kanalų pavadinimai';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Bendruomenės savininko karūna';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Nustatykite, ar šalia bendruomenės savininko bus rodoma karūnos piktograma';

  @override
  String get guildSettingsSplashCardAlignment => 'Kortelės lygiavimas';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centras';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Kairė';

  @override
  String get guildSettingsSplashAlignmentRight => 'Dešinė';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Taikoma tik plačiuose ekranuose.';

  @override
  String get permissionReadMessageHistory => 'Skaityti žinučių istoriją';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Pakeisti, ką gali matyti vartotojai be \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Naudokite skirtą modalo langą, kad nustatytumėte žinučių istorijos ribos datą nariams, neturintiems $permission leidimo.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Atidaryti žinučių istorijos slenkstį';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Žinučių istorijos slenkstis';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Įjungti žinučių istorijos ribą';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Ribinė data';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Nariai be leidimo Skaityti žinučių istoriją gali matyti po šios datos siųstas žinutes.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Žinučių istorijos slenkstis atnaujintas';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Teksto kanalų pavadinimuose leisti didžiąsias raides ir tarpus. Išjungus pavadinimai bus tik mažosiomis raidėmis su brūkšneliais ir apatiniais brūkšniais.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Savininko karūnos piktograma bus paslėpta visose vietose.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animuotoms piktogramoms reikia „Animated Icon“ bendruomenės funkcijos.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animuotiems reklaminiams skydeliams reikia „Animated Banner“ bendruomenės funkcijos.';

  @override
  String get guildSettingsAfkChannel => 'AFK / neaktyvus kanalas';

  @override
  String get guildSettingsAfkChannelHint =>
      'Perkelti narius į šį kanalą, kai jie yra AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Nėra AFK kanalo';

  @override
  String get guildSettingsAfkTimeout => 'AFK skirtasis laikas';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minutė';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minutės';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minučių';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minučių';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 valanda';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekundžių';
  }

  @override
  String get guildSettingsSystemChannel => 'Paskirties kanalas';

  @override
  String get guildSettingsSystemChannelHint =>
      'Sveikinimo ir sistemos žinutės bus rodomos čia.';

  @override
  String get guildSettingsNoSystemChannel => 'Nėra sistemos kanalo';

  @override
  String get guildSettingsHideJoinMessages => 'Slėpti prisijungimo pranešimus';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Sutrikdo prisijungimo žinutes tiksliniame kanale.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Numatytieji pranešimų nustatymai';

  @override
  String get guildSettingsNotificationsAll => 'Visos žinutės';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Gauti pranešimus apie visas žinutes';

  @override
  String get guildSettingsNotificationsMentions => 'Tik paminėjimai';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Gauti pranešimus tik apie paminėjimus';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimalus: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimalus: 960×540px (16:9). Rodyti kvietimų įterpimuose pokalbiuose.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Turinio filtravimas';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Automatiškai tikrinti žinutes dėl nepadoraus turinio kanaluose, kurie nepažymėti kaip skirti brandžiam turiniui.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Į skiltį „Naršyti“ įtrauktos bendruomenės privalo tikrinti visų narių žinutes. Kol jūsų bendruomenė įtraukta į skiltį „Naršyti“, šio nustatymo pakeisti negalite.';

  @override
  String get guildSettingsContentFilterOff => 'Išjungta';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Leisti bendruomenei moderuoti save';

  @override
  String get guildSettingsContentFilterNoRole => 'Filtruoti narius be vaidmenų';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Rekomenduojama daugumai bendruomenių';

  @override
  String get guildSettingsContentFilterAll => 'Filtruoti visus';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Didžiausia apsauga šeimai tinkamoms erdvėms';

  @override
  String get guildSettingsContentWarningToggle => 'Rodyti įspėjimą apie turinį';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Įjungia sutikimo raginimą prieš įeinant į bet kurį kanalą.';

  @override
  String get guildSettingsContentWarningText =>
      'Pasirinktinis įspėjimo tekstas';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Čia yra jautraus turinio.';

  @override
  String get guildSettingsModeration2faTitle => '2FA reikalavimas';

  @override
  String get guildSettingsModeration2faDescription =>
      'Reikalauti dviejų veiksnių autentifikavimo iš moderatorių prieš jiems leidžiant blokuoti, šalinti, laikinai stabdyti ar naikinti žinutes.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Reikalauti 2FA moderavimo veiksmams';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Norėdami pakeisti šį nustatymą, įjunkite dviejų veiksnių autentifikavimą savo paskyroje';

  @override
  String get guildSettingsEmojiSearchHint => 'Ieškoti jaustukų';

  @override
  String get guildSettingsEmojiUploadTitle => 'Įkelti jaustuką';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Jaustukų vietos';

  @override
  String get guildSettingsEmojiDropZone => 'Nuvilkite jaustukų failus čia';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nepavyko įkelti jaustukų. Bandykite dar kartą vėliau.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nerasta jaustukų, atitinkančių jūsų paiešką.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Pasiekėte didžiausią jaustukų skaičių. Ištrinkite kai kuriuos esamus jaustukus, kad atlaisvintumėte vietos.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Jaustukų pavadinimai turi būti bent 2 simbolių ilgio, juose galima naudoti raides, skaičius ir pabraukimo brūkšnius. Jaustukai turi būti mažesni nei $maxSize. Statiniai vaizdai automatiškai sumažinami iki 128x128 pikselių ir suspaudžiami. Animuoti jaustukai ir SVG failai jau turi atitikti šią ribą.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Kai kurių jaustukų nepavyko pridėti';

  @override
  String get guildSettingsEmojiRenameTitle => 'Pervadinti jaustuką';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 simboliai, raidės, skaičiai, pabraukimai.';

  @override
  String get guildSettingsEmojiColumnName => 'Pavadinimas';

  @override
  String get guildSettingsEmojiColumnUploader => 'Įkėlė';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Ištrinti jaustuką';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Ištrinti :$name:? Negalima atšaukti.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Išvalyti šį jaustuką iš saugyklos ir CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Jaustuko pavadinimas turi būti bent 2 simbolių ilgio';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Jaustuko pavadinimas turi būti ne ilgesnis nei 32 simboliai';

  @override
  String get guildSettingsEmojiInvalidNameTitle =>
      'Neteisingas jaustuko pavadinimas';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nepavyko pervadinti šio jaustuko';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nepavyko ištrinti šio jaustuko';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Leisti kitiems klonuoti jūsų jaustukus';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Kai įjungta, kitų bendruomenių nariai gali naudoti programėlės \"Klonuoti\" nuorodą vienu spustelėjimu jūsų pasirinktiniams jaustukams. Tai netrukdo jiems išsaugoti paveikslėlio ir įkelti jį patiems.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Leisti kitiems klonuoti jūsų lipdukus';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Kai įjungta, kitų bendruomenių nariai gali naudoti programėlės \"Klonuoti\" nuorodą vienu paspaudimu jūsų pasirinktiniams lipdukams. Tai netrukdo jiems išsaugoti paveikslėlio ir įkelti jį patiems.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Šią nuostatą gali pakeisti tik nariai, turintys „$permission“ leidimą.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nepavyko atnaujinti jaustukų klonavimo';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nepavyko atnaujinti lipdukų klonavimo';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Neanimuoti jaustukai ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animuoti jaustukai ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Ieškoti lipdukų';

  @override
  String get guildSettingsStickerSlotsTitle => 'Lipdukų vietos';

  @override
  String get guildSettingsStickerUploadTitle => 'Įkelti lipduką';

  @override
  String get guildSettingsStickerDropZone =>
      'Nuvilkite lipduko failą čia (po vieną)';

  @override
  String get guildSettingsStickerDensity => 'Lipdukų tankis';

  @override
  String get guildSettingsStickerDensityCozy => 'Jaukus';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompaktiškas';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Nepavyko įkelti lipdukų';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Įkeliant lipdukus įvyko klaida. Bandykite dar kartą.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nerasta lipdukų, atitinkančių jūsų paiešką.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Pasiekėte didžiausią lipdukų skaičių. Ištrinkite esamus lipdukus, kad atlaisvintumėte vietos.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Lipdukai išsaugomi 320x320 pikselių dydžiu ir turi būti ne didesni nei $maxSize. Statiniai vaizdai automatiškai keičiami į reikiamą dydį ir suspaudžiami. Animuoti lipdukai ir SVG jau turi atitikti nurodytą dydį.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Pridėti lipduką';

  @override
  String get guildSettingsStickerEditTitle => 'Redaguoti lipduką';

  @override
  String get guildSettingsStickerNameLabel => 'Pavadinimas';

  @override
  String get guildSettingsStickerNameHint => 'Mano nuostabus lipdukas';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Aprašymas';

  @override
  String get guildSettingsStickerDescriptionHint => 'Aprašykite lipduką';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Žymos ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Pridėti žymą';

  @override
  String get guildSettingsStickerTagAdd => 'Pridėti';

  @override
  String get guildSettingsStickerNameRequired => 'Būtina nurodyti pavadinimą';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Pavadinimas turi būti bent 2 simbolių ilgio';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Pavadinimas turi būti ne ilgesnis nei 30 simbolių';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Aprašymas turi būti ne ilgesnis nei 500 simbolių';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nepavyko sukurti šio lipduko';

  @override
  String get guildSettingsStickerDeleteTitle => 'Ištrinti lipduką';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Ištrinti „$name“? Negalima atšaukti.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Išvalyti šį lipduką iš saugyklos ir CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nepavyko ištrinti šios etiketės';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Norėdami sukurti webhook, atidarykite $channelSettingsPath. Čia vis tiek galėsite redaguoti ir tvarkyti visus esamus webhook.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Užblokuoti nariai';

  @override
  String get guildSettingsInvitesTableInviter => 'Pakvietė';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanalas';

  @override
  String get guildSettingsInvitesTableCode => 'Kodas';

  @override
  String get guildSettingsInvitesTableUses => 'Naudojimų skaičius';

  @override
  String get guildSettingsInvitesTableCreated => 'Sukurta';

  @override
  String get guildSettingsInvitesTableExpires => 'Baigiasi';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtruoti pagal naudotoją';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtruoti pagal veiksmą';

  @override
  String get createDm => 'Kurti DM';

  @override
  String get createGroupDm => 'Kurti grupės DM';

  @override
  String get createDmNewMessage => 'Nauja žinutė';

  @override
  String get createDmSelectFriends => 'Pasirinkite draugus';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Pasirinkite draugus, kuriems norite parašyti.';

  @override
  String get createDmSearchFriends => 'Ieškoti draugų';

  @override
  String get createDmNoFriendsFound => 'Draugų nerasta';

  @override
  String get createDmNoFriendsYet => 'Dar neturite draugų';

  @override
  String get createDmClaimToStartDms =>
      'Norėdami rašyti tiesiogines žinutes, užregistruokite paskyrą.';

  @override
  String get createDmVerifyToStartDms =>
      'Patvirtinkite el. paštą, kad galėtumėte pradėti tiesioginius pokalbius.';

  @override
  String get createDmVerifyYourEmail => 'Patvirtinkite savo el. paštą';

  @override
  String get createDmNewGroup => 'Nauja grupė';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Sukurti naują grupę su „$userName“';
  }

  @override
  String get createDmConfirmNewGroup => 'Patvirtinti naują grupę';

  @override
  String get createDmCreateNewGroup => 'Kurti naują grupę';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Pašalinti „$displayName“';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Jau turite grupę su šiais naudotojais. Ar tikrai norite sukurti naują? Tai irgi gerai!';

  @override
  String get createDmNoActivityYet => 'Dar nėra veiklos';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Kai kurių naudotojų negalima pridėti';

  @override
  String get createDmCreateWithoutThem => 'Kurti be jų';

  @override
  String get createDmUnaddableIntro =>
      'Šių žmonių negalima pridėti prie šios grupės DM:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Sukurti grupės DM su likusiaisiais $count adresatais ir praleisti kitus?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nebėra gavėjų, su kuriais būtų galima sukurti grupės DM.';

  @override
  String get createDmUnaddableUserNotFound => 'Naudotojas nerastas';

  @override
  String get createDmUnaddableBlocked =>
      'Negalite siųsti žinučių šiam naudotojui';

  @override
  String get createDmUnaddableNotFriends => 'Nėra jūsų draugų sąraše';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Neleidžia pridėti prie grupės DM';

  @override
  String get dmListMessagesTitle => 'Žinutės';

  @override
  String get dmListDirectMessagesTitle => 'Tiesioginės žinutės';

  @override
  String get dmListFriendsButton => 'Draugai';

  @override
  String get keybindsSearchShortcuts => 'Ieškoti sparčiųjų klavišų';

  @override
  String get keybindSectionDefaults => 'Numatyta';

  @override
  String get keybindSectionMessages => 'Žinutės';

  @override
  String get keybindSectionNavigation => 'Naršymas';

  @override
  String get keybindSectionDragAndDrop => 'Vilkimas ir numetimas';

  @override
  String get keybindSectionChat => 'Pokalbis';

  @override
  String get keybindSectionVoiceAndVideo => 'Balso ir vaizdo skambučiai';

  @override
  String get keybindSectionMisc => 'Įvairūs';

  @override
  String get keybindActionShowShortcutsList =>
      'Rodyti sparčiųjų klavišų sąrašą';

  @override
  String get keybindActionCopyText => 'Kopijuoti tekstą';

  @override
  String get keybindActionMarkUnread => 'Pažymėti kaip neperskaitytą';

  @override
  String get keybindActionFocusTextarea => 'Fokusuoti teksto sritį';

  @override
  String get keybindActionSwitchCommunities => 'Perjungti bendruomenes';

  @override
  String get keybindActionSwitchChannels => 'Perjungti kanalus';

  @override
  String get keybindActionHistoryBack =>
      'Grįžti atgal peržiūrėtų kanalų istorijoje';

  @override
  String get keybindActionHistoryForward =>
      'Eiti pirmyn peržiūrėtų kanalų istorijoje';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Pereiti tarp neskaitytų kanalų';

  @override
  String get keybindActionJumpMentionChannels =>
      'Pereiti tarp neskaitytų kanalų su paminėjimais';

  @override
  String get keybindActionJumpCurrentCall =>
      'Pereiti prie dabartinio skambučio';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Perjungti tarp paskutinės bendruomenės ir tiesioginių žinučių';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Perjungti į ankstesnę bendruomenę arba tiesiogines žinutes';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Perjungti į kitą bendruomenę arba tiesiogines žinutes';

  @override
  String get keybindActionGoToDms => 'Eiti į tiesiogines žinutes';

  @override
  String get keybindActionGoToFirstCommunity => 'Eiti į pirmą bendruomenę';

  @override
  String get keybindActionGoToSecondCommunity => 'Eiti į antrą bendruomenę';

  @override
  String get keybindActionGoToThirdCommunity => 'Eiti į trečią bendruomenę';

  @override
  String get keybindActionGoToFourthCommunity => 'Eiti į ketvirtą bendruomenę';

  @override
  String get keybindActionGoToFifthCommunity => 'Eiti į penktą bendruomenę';

  @override
  String get keybindActionGoToSixthCommunity => 'Eiti į šeštą bendruomenę';

  @override
  String get keybindActionGoToSeventhCommunity => 'Eiti į septintą bendruomenę';

  @override
  String get keybindActionGoToEighthCommunity => 'Eiti į aštuntą bendruomenę';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Perjungti greitąjį perjungiklį';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Sukurti bendruomenę arba prie jos prisijungti';

  @override
  String get keybindActionStartDragAndDrop => 'Pradėti vilkti ir mesti';

  @override
  String get keybindActionMove => 'Perkelti';

  @override
  String get keybindActionDropItem => 'Numesti elementą';

  @override
  String get keybindActionCancel => 'Atšaukti';

  @override
  String get keybindActionMarkCommunityRead =>
      'Pažymėti bendruomenę kaip perskaitytą';

  @override
  String get keybindActionMarkChannelRead => 'Pažymėti kanalą kaip perskaitytą';

  @override
  String get keybindActionStartGroupDm => 'Pradėti grupės DM';

  @override
  String get keybindActionTogglePinnedMessages => 'Perjungti prisegtas žinutes';

  @override
  String get keybindActionToggleInbox => 'Perjungti gautuosius';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Pažymėti viršutinį gautųjų kanalą kaip perskaitytą';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Pažymėti visus gautųjų kanalus kaip perskaitytus';

  @override
  String get keybindActionToggleMemberList =>
      'Perjungti narių sąrašą arba balso pokalbį';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Įjungti / išjungti jaustukų parinkiklį';

  @override
  String get keybindActionToggleGifPicker => 'Perjungti GIF parinkiklį';

  @override
  String get keybindActionToggleStickerPicker => 'Perjungti lipdukų parinkiklį';

  @override
  String get keybindActionScrollChatUp => 'Slinkti pokalbį aukštyn';

  @override
  String get keybindActionScrollChatDown => 'Slinkti pokalbį žemyn';

  @override
  String get keybindActionJumpOldestUnread =>
      'Pereiti prie seniausios neperskaitytos žinutės';

  @override
  String get keybindActionFocusComposer => 'Fokusuoti teksto lauką';

  @override
  String get keybindActionUploadFile => 'Įkelti failą';

  @override
  String get keybindActionCopyChannelLink => 'Kopijuoti kanalo nuorodą';

  @override
  String get keybindActionSendVoiceMessage => 'Siųsti balso žinutę';

  @override
  String get keybindActionAnswerCall => 'Atsiliepti į gaunamą skambutį';

  @override
  String get keybindActionDeclineCall => 'Atmesti gaunamą skambutį';

  @override
  String get keybindActionStartDmCall =>
      'Pradėti skambutį tiesioginiame pokalbyje arba grupėje';

  @override
  String get keybindActionToggleSoundboard =>
      'Įjungti / išjungti garsų skydelį';

  @override
  String get keybindActionToggleCompactCallView =>
      'Išskleisti arba sutraukti kompaktišką skambučio rodinį';

  @override
  String get keybindActionPushToTalkPriority =>
      'Kalbėti paspaudus (prioritetinis)';

  @override
  String get keybindActionVoiceActivityPriority => 'Balso aktyvumo prioritetas';

  @override
  String get keybindActionOpenHelp => 'Atidaryti žinyną';

  @override
  String get keybindActionSearchMessages => 'Ieškoti žinučių';

  @override
  String get keybindActionOpenContextMenu => 'Atidaryti kontekstinį meniu';

  @override
  String get keybindActionOpenSettings => 'Atidaryti savo nustatymus';

  @override
  String get keybindActionOpenThemeStudio =>
      'Atidaryti temų studijos iššokantįjį langą';

  @override
  String get keybindActionZoomIn => 'Didinti';

  @override
  String get keybindActionZoomOut => 'Mažinti';

  @override
  String get keybindActionZoomReset => 'Atkurti mastelį';

  @override
  String get clipboardPasteFailed =>
      'Nepavyko įklijuoti. Iš leistukės nieko neišėjo nukopijuoti arba ji buvo užblokuota šiai programai.';

  @override
  String get homeQuickActionDms => 'Tiesioginiai pranešimai';

  @override
  String get assistantNeedsLogin =>
      'Pirmiausia atidarykite Fluxer ir prisijunkite.';

  @override
  String get assistantNotInVoice => 'Jūs nedalyvaujate skambutyje.';

  @override
  String get assistantNotFound => 'Fluxer to nerado.';

  @override
  String get assistantDmsDisabled =>
      'Tiesioginės žinutės šiame egzemplioriuje išjungtos.';

  @override
  String get assistantFailed => 'Fluxer negalėjo to atlikti.';

  @override
  String get assistantOkMuted => 'Mikrofonas nutildytas.';

  @override
  String get assistantOkUnmuted => 'Mikrofonas įjungtas.';

  @override
  String get assistantOkLeftVoice => 'Palikote balso kanalą.';

  @override
  String get assistantOkJoinedVoice => 'Jungiamasi prie balso kanalo.';

  @override
  String get assistantOkStartedCall => 'Pradedamas skambutis.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Būsena nustatyta į „$status“.';
  }

  @override
  String get assistantOkOpened => 'Atidaromas Fluxer.';

  @override
  String get assistantOkMessageSent => 'Žinutė išsiųsta.';

  @override
  String get assistantOkCustomStatusSet => 'Pasirinktinė būsena atnaujinta.';

  @override
  String get assistantOkCustomStatusCleared => 'Pasirinktinė būsena išvalyta.';

  @override
  String get guildNavbarAnnouncementChannel => 'Skelbimų kanalas';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Skelbkite naujienas, kurias kitos bendruomenės gali sekti savo kanaluose';

  @override
  String get channelDetailsAnnouncementChannel => 'Skelbimų kanalas';

  @override
  String get channelSettingsAnnouncementChannel => 'Skelbimų kanalas';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Leidžia kitoms bendruomenėms sekti šį kanalą ir gauti jūsų skelbiamų įrašų kopijas.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Nebebūti skelbimų kanalu?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanalų seka šį kanalą. Pavertus jį teksto kanalu, šie sekimai bus pašalinti.',
      many:
          '$count kanalo seka šį kanalą. Pavertus jį teksto kanalu, šie sekimai bus pašalinti.',
      few:
          '$count kanalai seka šį kanalą. Pavertus jį teksto kanalu, šie sekimai bus pašalinti.',
      one:
          '$count kanalas seka šį kanalą. Pavertus jį teksto kanalu, šis sekimas bus pašalintas.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Pavertus šį kanalą teksto kanalu, visi jį sekantys kanalai nustos jį sekti.';

  @override
  String get channelSettingsConvertChannel => 'Konvertuoti';

  @override
  String get channelSettingsConvertFailed => 'Nepavyko konvertuoti šio kanalo';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Šį kanalą vis dar seka kiti kanalai. Prieš konvertuodami pašalinkite šiuos sekimus.';

  @override
  String get channelMenuFollow => 'Sekti kanalą';

  @override
  String get channelFollowTitle => 'Sekti šį kanalą';

  @override
  String get channelFollowBody =>
      'Pasirinkite, kur bus siunčiamos jo paskelbtos žinutės. Bet kada galite nustoti sekti skiltyje Bendruomenės nustatymai → Webhookai.';

  @override
  String get channelFollowCommunity => 'Bendruomenė';

  @override
  String get channelFollowChannel => 'Kanalas';

  @override
  String get channelFollowAgeWarning =>
      'Tai amžiaus apribojimų kanalas. Naujienos gali būti siunčiamos tik į amžiaus apribojimų kanalus.';

  @override
  String get channelFollowContentWarning =>
      'Šiame kanale yra turinio įspėjimas. Naujienos gali būti siunčiamos tik į kanalus su turinio įspėjimu arba amžiaus apribojimu.';

  @override
  String get channelFollowHiddenHint =>
      'Bendruomenės ir kanalai, kuriuose negalite tvarkyti webhookų, yra paslėpti.';

  @override
  String get channelFollowEmpty =>
      'Jokioje bendruomenėje negalite tvarkyti webhookų. Paprašykite administratoriaus sekti šį kanalą.';

  @override
  String get channelFollowSubmit => 'Sekti';

  @override
  String get channelFollowFailed => 'Nepavyko sekti šio kanalo.';

  @override
  String get channelFollowSuccessTitle => 'Atnaujinimai jau pakeliui!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Žinutės, paskelbtos $sourceName, bus rodomos kanale #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Supratau!';

  @override
  String get channelFollowBarrier =>
      'Sekite šį kanalą, kad gautumėte šiuos skelbimus pasirinktame kanale.';

  @override
  String get channelHeaderFollow => 'Sekti kanalą';

  @override
  String get chatMessagePublish => 'Paskelbti';

  @override
  String get chatMessagePublished => 'Paskelbta';

  @override
  String get chatMessagePublishConfirmTitle => 'Paskelbti žinutę?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Tai nusiųs kopiją į kiekvieną kanalą, kuris seka šį.';

  @override
  String get chatMessagePublishedToast => 'Žinutė paskelbta';

  @override
  String get chatMessageAlreadyPublished => 'Ši žinutė jau paskelbta.';

  @override
  String get chatMessagePublishFailedTitle => 'Nepavyko paskelbti šios žinutės';

  @override
  String get chatMessagePublishFailedBody =>
      'Kažkas nepavyko. Bandykite dar kartą po akimirkos.';

  @override
  String get chatMessagePublishLimitTitle => 'Neskubėkite';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Vėl galėsite paskelbti po $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Per greitai skelbiate. Bandykite dar kartą po akimirkos.';

  @override
  String get chatMessageDeletePublished =>
      'Taip pat bus pašalintos kopijos, kurios buvo išsiųstos šį kanalą sekantiems kanalams.';

  @override
  String get chatMessageEditPublishedTitle => 'Redaguoti paskelbtą žinutę?';

  @override
  String get chatMessageEditPublishedBody =>
      'Tai atnaujins kopijas, kurios buvo išsiųstos šį kanalą sekantiems kanalams.';

  @override
  String get chatMessageEditPublishedSave => 'Išsaugoti';

  @override
  String get chatMessageEditLimitTitle => 'Neskubėkite';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Šią paskelbtą žinutę vėl galėsite redaguoti po $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Per greitai redaguojate šią paskelbtą žinutę. Bandykite dar kartą po akimirkos.';

  @override
  String get chatMessageOriginalDeleted => '[Originali žinutė ištrinta]';

  @override
  String get userTagCommunity => 'Bendruomenė';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username nustatė, kad šis kanalas sektų $source. Ten paskelbtos žinutės bus rodomos čia.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username nustatė, kad šis kanalas sektų $source.';
  }

  @override
  String get publishNudgeNotSent => 'Dar neišsiųsta sekėjams.';

  @override
  String get publishNudgeHideForever => 'Daugiau nerodyti';

  @override
  String get publishNudgeDismiss => 'Atmesti';

  @override
  String get channelSettingsFollowedChannels => 'Sekami kanalai';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Skelbimų kanalai, kuriuos seka šis kanalas. Nustokite sekti, kad nebegautumėte kopijų.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Skelbimų kanalai, kuriuos seka šios bendruomenės kanalai.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Iš $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Naujinimai pristabdyti, nes šaltinio kanalas nebepasiekiamas.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Nustoti sekti $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Šis kanalas nebegaus kopijų iš to skelbimų kanalo.';

  @override
  String get channelSettingsUnfollow => 'Nustoti sekti';

  @override
  String get crosspostCommunityTitle => 'Bendruomenė';

  @override
  String get crosspostGoToCommunity => 'Eiti į bendruomenę';

  @override
  String get crosspostJoinCommunity => 'Prisijungti prie bendruomenės';

  @override
  String get crosspostSourceFailed =>
      'Nepavyko įkelti šios bendruomenės. Pabandykite dar kartą po akimirkos.';

  @override
  String crosspostMembers(int count) {
    return 'Narių: $count';
  }

  @override
  String crosspostOnline(int count) {
    return 'Prisijungę: $count';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minučių',
      many: '$count minutės',
      few: '$count minutės',
      one: '$count minutė',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundžių',
      many: '$count sekundės',
      few: '$count sekundės',
      one: '$count sekundė',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nepalaikomas kanalo tipas';

  @override
  String get channelUnsupportedBody =>
      'Ši programos versija nepalaiko šio kanalo tipo.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nepalaikomas kanalas';

  @override
  String get forumChannelTypeForum => 'Forumas';

  @override
  String get forumChannelTypeForumDescription =>
      'Įrašai, organizuoti pagal temą ir žymas';

  @override
  String get forumChannelTypeMedia => 'Medija';

  @override
  String get forumChannelTypeMediaDescription =>
      'Įrašai, kurių pagrindas – paveikslėliai ir vaizdo įrašai';

  @override
  String get forumNewPost => 'Naujas įrašas';

  @override
  String get forumNewMediaPost => 'Naujas medijos įrašas';

  @override
  String get forumSearchPosts => 'Ieškoti įrašų';

  @override
  String get forumViewOptions => 'Rikiavimas ir rodinys';

  @override
  String get forumSearchIndexing =>
      'Paieška šioje bendruomenėje dar ruošiama. Įrašai čia atsiras, kai tik ji bus paruošta.';

  @override
  String get forumNoPosts => 'Dar nėra įrašų';

  @override
  String get forumNoPostsHint => 'Būkite pirmieji ir pradėkite čia pokalbį.';

  @override
  String get forumNoSearchResults => 'Nėra įrašų, atitinkančių jūsų paiešką';

  @override
  String get forumNoSearchResultsHint =>
      'Pabandykite kitų žodžių arba išvalykite žymės filtrą.';

  @override
  String get forumCreateFirstPost => 'Sukurti pirmą įrašą';

  @override
  String get forumOlderPosts => 'Senesni įrašai';

  @override
  String get forumPostsLoadFailed => 'Nepavyko įkelti įrašų.';

  @override
  String get forumRetry => 'Bandyti dar kartą';

  @override
  String get forumPostPinned => 'Prisegta';

  @override
  String get forumPostLocked => 'Užrakinta';

  @override
  String get forumPostArchived => 'Archyvuota';

  @override
  String get forumPostNewBadge => 'Nauja';

  @override
  String get forumPostStarterDeleted => 'Pradinė žinutė buvo ištrinta.';

  @override
  String get forumPostBlockedAuthor => 'Užblokuoto naudotojo įrašas';

  @override
  String get threadBlockedAuthor => 'Užblokuoto naudotojo gija';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naujos žinutės',
      one: '$count nauja žinutė',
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
  String get forumPostReact => 'Pridėti numatytąją reakciją';

  @override
  String get forumOpenPost => 'Atidaryti įrašą';

  @override
  String get forumEditTags => 'Redaguoti žymas';

  @override
  String get forumSaveTags => 'Išsaugoti žymas';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pasirinkite iki $count žymų.',
      one: 'Pasirinkite iki $count žymos.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Prisegti įrašą';

  @override
  String get forumUnpinPost => 'Atsegti įrašą';

  @override
  String get forumMarkPostRead => 'Pažymėti kaip perskaitytą';

  @override
  String get forumReportPost => 'Pranešti apie įrašą';

  @override
  String get forumCopyPostLink => 'Kopijuoti nuorodą';

  @override
  String get forumPostGuidelines => 'Įrašų gairės';

  @override
  String get forumGuidelinesPlaceholder =>
      'Paaiškinkite, ką ir kaip čia skelbti.';

  @override
  String get forumPostTitle => 'Pavadinimas';

  @override
  String get forumPostMessage => 'Žinutė';

  @override
  String get forumPostMessagePlaceholder => 'Parašykite pirmąją įrašo žinutę';

  @override
  String get forumPostMediaPlaceholder => 'Pridėkite aprašą';

  @override
  String get forumPostTags => 'Žymos';

  @override
  String get forumPostTagsRequired => 'Žymos (privaloma)';

  @override
  String get forumPostAddMedia => 'Pridėti mediją';

  @override
  String get forumPostAddFile => 'Pridėti failą';

  @override
  String get forumPostRemoveAttachment => 'Pašalinti priedą';

  @override
  String get forumPostSubmit => 'Paskelbti';

  @override
  String get forumPostTitleRequired => 'Suteikite įrašui pavadinimą.';

  @override
  String get forumPostMediaRequired =>
      'Kad galėtumėte čia skelbti, pridėkite bent vieną paveikslėlį ar vaizdo įrašą.';

  @override
  String get forumPostContentRequired =>
      'Parašykite žinutę arba pridėkite failą.';

  @override
  String get forumSortLatestActivity => 'Neseniai aktyvūs';

  @override
  String get forumSortCreationTime => 'Data paskelbimo';

  @override
  String get forumLayoutList => 'Sąrašo rodinys';

  @override
  String get forumLayoutGallery => 'Galerijos rodinys';

  @override
  String get forumNewPostsUnread => 'Rodyti naujus įrašus kaip neskaitytus';

  @override
  String get forumNewPostsUnreadDescription =>
      'Pažymėti šį kanalą kaip neskaitytą, kai kas nors sukuria įrašą.';

  @override
  String get forumPostSlowmode => 'Įrašų lėtasis režimas';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Laukimas tarp įrašų kūrimo. Turintys leidimą „$bypassSlowmodePermissionLabel“ gali jo išvengti.';
  }

  @override
  String get forumMessageSlowmode => 'Žinučių lėtasis režimas įrašuose';

  @override
  String get forumMessageSlowmodeDescription =>
      'Lėtasis režimas, taikomas žinutėms naujuose įrašuose.';

  @override
  String get forumDefaultAutoArchive => 'Slėpti po neaktyvumo';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nauji įrašai archyvuojami po tiek laiko be veiklos.';

  @override
  String get forumDefaultReaction => 'Numatytoji reakcija';

  @override
  String get forumSetDefaultReaction => 'Pasirinkite jaustuką';

  @override
  String get forumChangeDefaultReaction => 'Keisti';

  @override
  String get forumRemoveDefaultReaction => 'Pašalinti';

  @override
  String get forumDefaultSortOrder => 'Numatytoji rikiavimo tvarka';

  @override
  String get forumDefaultLayout => 'Numatytasis išdėstymas';

  @override
  String get forumTagMatchSetting => 'Žymų filtras';

  @override
  String get forumTagMatchSome => 'Atitinka bet kurią pasirinktą žymą';

  @override
  String get forumTagMatchAll => 'Atitinka visas pasirinktas žymas';

  @override
  String get forumRequireTag => 'Privalomos žymos';

  @override
  String get forumRequireTagDescription =>
      'Kurdami įrašą žmonės turi pasirinkti bent vieną žymą.';

  @override
  String get forumHideMediaDownloads => 'Slėpti medijos atsisiuntimo parinktis';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Slėpti atsisiuntimo, atidarymo naršyklėje ir nuorodos kopijavimo parinktis įrašų paveikslėliams ir vaizdo įrašams.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Žymos ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Žymos padeda žmonėms rasti ir filtruoti įrašus. Moderuojamas žymas gali priskirti tik moderatoriai.';

  @override
  String get forumCreateTag => 'Sukurti žymą';

  @override
  String get forumEditTag => 'Redaguoti žymą';

  @override
  String get forumSaveTag => 'Išsaugoti žymą';

  @override
  String get forumDeleteTag => 'Ištrinti žymą';

  @override
  String get forumTagName => 'Žymės pavadinimas';

  @override
  String get forumTagEmoji => 'Jaustukas';

  @override
  String get forumTagRemoveEmoji => 'Pašalinti jaustuką';

  @override
  String get forumTagModerated => 'Priskirti gali tik moderatoriai';

  @override
  String get forumTagModeratedDescription =>
      'Šią žymą priskirti ar pašalinti gali tik nariai, galintys tvarkyti gijas.';

  @override
  String get forumTagModeratedBadge => 'Moderuojama';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Vėl skelbti galėsite po $seconds sekundžių.',
      one: 'Vėl skelbti galėsite po $seconds sekundės.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Pradėti P2P režimu?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Garsas ir vaizdas keliauja tiesiogiai tarp dalyvių, todėl delsa mažesnė. Kiti dalyviai gali matyti jūsų IP adresą. Dalyvauti gali iki $maxParticipants žmonių. Kas negali prisijungti tiesiogiai, negalės dalyvauti, kol kas nors neperjungs į įprastą skambutį.';
  }

  @override
  String get voiceP2pStartConfirm => 'Pradėti P2P režimu';

  @override
  String get voiceP2pStartStandard => 'Pradėti įprastą skambutį';

  @override
  String get voiceP2pJoinTitle => 'Prisijungti prie P2P skambučio?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Šiame skambutyje dalyviai jungiasi tiesiogiai. Kiti dalyviai gali matyti jūsų IP adresą. Dalyvauti gali iki $maxParticipants žmonių. Jei negalite prisijungti tiesiogiai, negalėsite dalyvauti, kol kas nors neperjungs į įprastą skambutį.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Šiame kanale leidžiami tik P2P skambučiai. Dalyviai jungiasi tiesiogiai ir gali matyti jūsų IP adresą. Dalyvauti gali iki $maxParticipants žmonių. Jei negalite prisijungti tiesiogiai, negalėsite dalyvauti.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Prisijungti';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Daugiau neklausti, visada sutikti';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Visada sutikti prisijungti prie P2P skambučių';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Prisijungti prie P2P skambučių neklausiant. Kiti dalyviai gali matyti jūsų IP adresą.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Tiesioginis ryšys. Medija šifruojama tarp dalyvių.';

  @override
  String get voiceP2pSwitchToStandard => 'Perjungti į įprastą skambutį';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Visi skambučio dalyviai pereina į įprastą skambutį per serverį.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Nepavyko užmegzti tiesioginio ryšio. Išeikite iš skambučio arba perjunkite visus į įprastą skambutį.';

  @override
  String get voiceP2pUnavailableError =>
      'Šiuo metu P2P skambučiai nepasiekiami.';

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
      'Tai P2P skambutis, todėl prisijungti galima tik jums sutikus.';

  @override
  String get voiceChannelFullError => 'Šis skambutis pilnas.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'P2P skambučiuose ekrano bendrinimas iš šio įrenginio negalimas.';

  @override
  String get channelMenuJoinP2p => 'Pradėti P2P skambutį';

  @override
  String get channelSettingsRtcP2pLabel => 'Tik P2P skambučiai';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Dalyviai jungiasi tiesiogiai ir gali matyti vienas kito IP adresus. Prieš prisijungdami visi turi sutikti. Dalyvauti gali iki $maxParticipants žmonių.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nepavyksta tiesiogiai prisijungti prie $name';
  }

  @override
  String get favoritesRenameCategory => 'Pervadinti kategoriją';

  @override
  String get friendAcceptFailedTitle => 'Nepavyko priimti draugystės užklausos';

  @override
  String get friendAcceptUnavailable =>
      'Ši draugystės užklausa nebegalioja. Atnaujinkite ir bandykite dar kartą.';

  @override
  String get friendAcceptClaimToAccept =>
      'Užbaikite registraciją, kad galėtumėte priimti draugystės užklausas.';

  @override
  String get friendAcceptFailedMessage =>
      'Nepavyko priimti draugystės užklausos. Bandykite dar kartą.';

  @override
  String get friendCancelFailedTitle =>
      'Nepavyko atšaukti draugystės užklausos';

  @override
  String get friendIgnoreFailedTitle =>
      'Nepavyko ignoruoti draugystės užklausos';

  @override
  String get friendIgnoreFailedMessage =>
      'Nepavyko ignoruoti draugystės užklausos. Bandykite dar kartą.';

  @override
  String get friendRemoveFailedTitle => 'Nepavyko pašalinti draugo';

  @override
  String get friendRemoveFailedMessage =>
      'Nepavyko pašalinti šio draugo. Bandykite dar kartą.';

  @override
  String get userBlockFailedTitle => 'Nepavyko užblokuoti naudotojo';

  @override
  String get userBlockSystemAccount => 'Šios paskyros negalima užblokuoti.';

  @override
  String get userBlockFailedMessage =>
      'Nepavyko užblokuoti šio naudotojo. Bandykite dar kartą.';

  @override
  String get userUnblockFailedTitle => 'Nepavyko atblokuoti naudotojo';

  @override
  String get userUnblockFailedMessage =>
      'Nepavyko atblokuoti šio naudotojo. Bandykite dar kartą.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Ar tikrai norite atšaukti draugystės užklausą, siųstą „$userName“?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Kažkas nepavyko';

  @override
  String get errorUnexpectedTryAgain =>
      'Įvyko netikėta klaida. Bandykite dar kartą.';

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
  String get errorMessagingPausedTitle => 'Žinučių siuntimas pristabdytas';

  @override
  String get errorMessagingPausedMessage =>
      'Žinučių siuntimas jūsų paskyroje pristabdytas. Peržiūrėkite el. paštą: tęsti galėsite atlikę vieną greitą žingsnį.';

  @override
  String get errorFeatureDisabledTitle => 'Funkcija laikinai išjungta';

  @override
  String get errorFeatureDisabledMessage =>
      'Ši funkcija pristabdyta. Bandykite dar kartą vėliau.';

  @override
  String get dmErrorStartConversationTitle => 'Nepavyko pradėti šio pokalbio';

  @override
  String get dmErrorCannotMessageMessage =>
      'Gali būti, kad šis žmogus nepriima jūsų žinučių arba jūs nebeturite bendros bendruomenės.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Šis naudotojas nebeegzistuoja. Atnaujinkite ir bandykite dar kartą.';

  @override
  String get dmErrorClaimMessage =>
      'Prieš pradėdami tiesioginį pokalbį turite užregistruoti savo paskyrą.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Prieš pradėdami tiesioginį pokalbį turite patvirtinti savo el. pašto adresą.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Šioje grupėje yra per daug žmonių';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Pridėjote daugiau žmonių, nei leidžia grupės DM. Pašalinkite kelis ir bandykite dar kartą.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Pasiekėte grupės DM limitą';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Jūs arba asmuo, kurį pridedate, jau turi didžiausią leidžiamą atidarytų grupės DM skaičių. Išeikite iš vieno ir bandykite dar kartą.';

  @override
  String get groupDmAddFailedTitle => 'Nepavyko pridėti prie grupės';

  @override
  String get groupDmInviteFailedTitle => 'Nepavyko sukurti kvietimo nuorodos';

  @override
  String get dmCloseFailedTitle => 'Nepavyko uždaryti tiesioginio pokalbio';

  @override
  String get groupDmLeaveFailedTitle => 'Nepavyko palikti grupės';

  @override
  String get inviteJoinFailedTitle => 'Nepavyko prisijungti prie bendruomenės';

  @override
  String get inviteErrorPausedMessage =>
      'Administratoriai pristabdė kvietimus – šiuo metu negalite prisijungti.';

  @override
  String get inviteErrorAtCapacityTitle =>
      'Bendruomenė pasiekė maksimalų narių skaičių';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ši bendruomenė pasiekė didžiausią leistiną narių skaičių ir šiuo metu nepriima naujų narių.';

  @override
  String get inviteErrorPresenceTitle => 'Reikalingas ryšys su šliuzu';

  @override
  String get inviteErrorPresenceMessage =>
      'Laikiniems kvietimams reikia aktyvaus ryšio. Patikrinkite savo ryšį ir bandykite dar kartą.';

  @override
  String get inviteErrorBannedTitle => 'Esate užblokuoti';

  @override
  String get inviteErrorBannedMessage =>
      'Šioje bendruomenėje esate užblokuoti, todėl negalite prisijungti.';

  @override
  String get inviteErrorIpBannedTitle => 'Jūsų IP užblokuotas';

  @override
  String get inviteErrorIpBannedMessage =>
      'Jūsų IP adresas šioje bendruomenėje užblokuotas, todėl negalite prisijungti.';

  @override
  String get inviteErrorClaimTitle => 'Reikalingas paskyros patvirtinimas';

  @override
  String get inviteErrorClaimMessage =>
      'Pirmiausia pridėkite prie paskyros el. pašto adresą ir slaptažodį.';

  @override
  String get leaveCommunityFailedTitle => 'Nepavyko palikti bendruomenės';

  @override
  String get leaveCommunityFailedMessage =>
      'Šiuo metu nepavyko išeiti. Bandykite dar kartą po akimirkos.';

  @override
  String get chatSendFailedTitle => 'Jūsų žinutės išsiųsti nepavyko';

  @override
  String get chatSendFailedMessage => 'Pabandykite išsiųsti žinutę dar kartą.';

  @override
  String get chatSendTooQuickTitle => 'Žinutes siunčiate per greitai';

  @override
  String get chatRateLimitedMessage =>
      'Sulėtinkite tempą – prieš bandydami dar kartą palaukite.';

  @override
  String get chatMatureContentTitle => 'Brandus turinys neleidžiamas';

  @override
  String get chatMatureContentGuildMessage =>
      'Šis kanalas nepažymėtas kaip skirtas brandžiam turiniui. Brandų turinį galima siųsti tik kanaluose, pažymėtuose kaip skirti brandžiam turiniui. Jei reikia, paprašykite moderatoriaus atnaujinti šį kanalą.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Jūs arba asmuo, kuriam rašote, pasirinkote blokuoti jautrią mediją tiesioginėse žinutėse. Kiekvienas iš jūsų gali tai pakeisti skiltyje $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ši grupė nepažymėta kaip skirta brandžiam turiniui. Grupės savininkas gali įjungti brandų turinį grupės nustatymuose, jei visiems grupės nariams yra 18 metų ar daugiau.';

  @override
  String get chatFileTooLargeTitle => 'Failo dydis per didelis';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Vienas ar keli failai, kuriuos bandote įkelti, viršija maksimalų $maxSize dydžio limitą vienam failui.';
  }

  @override
  String get chatHeavyTitle => 'Oho, čia tai kiekis';

  @override
  String get chatReactionsHeavyMessage =>
      'Ši žinutė sulaukė daug reakcijų. Kad galėtumėte pridėti daugiau, kai kurias reakcijas reikia pašalinti.';

  @override
  String get chatReactionTimedOut =>
      'Negalite pridėti naujų reakcijų, kol jums taikomas laikinas apribojimas.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failų',
      few: '$count failus',
      one: '$count failą',
    );
    return 'Vienu metu galite įkelti tik $_temp0. Bandykite dar kartą su mažiau failų.';
  }

  @override
  String get chatEditTooQuickTitle => 'Per greitai redaguojate žinutes';

  @override
  String get chatEditFailedMessage => 'Pabandykite redaguoti žinutę dar kartą.';

  @override
  String get chatDeleteTooQuickTitle => 'Per greitai trinate žinutes';

  @override
  String get chatDeleteTooQuickMessage =>
      'Palaukite akimirką, prieš trindami daugiau žinučių.';

  @override
  String get chatDeleteFailedTitle => 'Nepavyko ištrinti žinutės';

  @override
  String get chatDeleteFailedMessage =>
      'Pabandykite ištrinti žinutę dar kartą.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Nepavyko ištrinti priedo';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Pabandykite ištrinti šį priedą dar kartą.';

  @override
  String get chatAltTextFailedTitle =>
      'Nepavyko atnaujinti alternatyviojo teksto';

  @override
  String get chatAltTextUnknownMessage => 'Šios žinutės nebėra.';

  @override
  String get chatAltTextNoPermission => 'Negalite redaguoti šios žinutės.';

  @override
  String get chatAltTextUnavailable =>
      'Redagavimas laikinai nepasiekiamas. Bandykite dar kartą vėliau.';

  @override
  String get chatAltTextFailedMessage =>
      'Nepavyko atnaujinti alternatyviojo teksto. Bandykite dar kartą.';

  @override
  String get chatPinFailedTitle => 'Nepavyko prisegti žinutės';

  @override
  String get chatUnpinFailedTitle => 'Nepavyko atsegti žinutės';

  @override
  String get chatPinFailedMessage =>
      'Kažkas nepavyko. Bandykite dar kartą vėliau.';

  @override
  String get chatPinBlockedMessage =>
      'Šiuo metu negalite bendrauti su šiuo naudotoju.';

  @override
  String get bookmarkLimitTitle => 'Pasiektas žymių limitas';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count žymių',
      few: '$count žymes',
      one: '$count žymę',
    );
    return 'Jau turite $_temp0. Pašalinkite vieną, kad galėtumėte pridėti kitą.';
  }

  @override
  String get errorContentBlockedTitle => 'Turinys užblokuotas';

  @override
  String get errorContentBlockedMessage =>
      'Jūsų veiksmas negalėjo būti atliktas, nes jį pažymėjo mūsų saugos sistemos. Jei manote, kad tai klaida, susisiekite su palaikymo komanda.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Jūsų veiksmas negalėjo būti atliktas, nes jį pažymėjo mūsų saugos sistemos. Jei manote, kad tai klaida, susisiekite su šios instancijos administratoriais.';

  @override
  String get channelDeletedToast => 'Kanalas ištrintas';

  @override
  String get categoryDeletedToast => 'Kategorija ištrinta';

  @override
  String get channelDeleteNoPermissionTitle => 'Negalite to ištrinti';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Neturite leidimo ištrinti šio kanalo.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Neturite leidimo ištrinti šios kategorijos.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Jau ištrinta';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Šis kanalas nebeegzistuoja. Gali būti, kad jis jau buvo ištrintas.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ši kategorija nebeegzistuoja. Ji galėjo būti jau ištrinta.';

  @override
  String get channelDeleteFailedChannelTitle => 'Nepavyko ištrinti šio kanalo';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nepavyko ištrinti šios kategorijos';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nepavyko atnaujinti kanalo leidimų';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nepavyko įrašyti kanalo nustatymų';

  @override
  String get emojiSlotsFullTitle => 'Nėra laisvų jaustukų vietų';

  @override
  String get stickerSlotsFullTitle => 'Nėra laisvų lipdukų vietų';

  @override
  String get emojiSomeFailedMessage =>
      'Peržiūrėkite šiuos failus ir bandykite dar kartą su mažesniais ar paprastesniais vaizdais.';

  @override
  String get emojiNameInvalidCharacters =>
      'Jaustukų pavadinimuose galima naudoti tik raides, skaičius ir pabraukimo brūkšnius.';

  @override
  String get emojiErrorGoneTitle => 'Šis jaustukas nebeegzistuoja';

  @override
  String get emojiRenameGoneMessage =>
      'Gali būti, kad jis buvo ištrintas. Pavadinimas grąžintas į buvusį.';

  @override
  String get emojiRenameNoPermissionTitle => 'Negalite pervadinti šio jaustuko';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Neturite leidimo pervadinti šio jaustuko. Pavadinimas buvo grąžintas į ankstesnį.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Palaukite ir bandykite pervadinti dar kartą.';

  @override
  String get emojiRenameFailedMessage =>
      'Pavadinimas grąžintas į buvusį. Bandykite dar kartą po akimirkos.';

  @override
  String get emojiDeleteGoneMessage => 'Panašu, kad jis jau buvo ištrintas.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Negalite ištrinti šio jaustuko';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Neturite leidimo ištrinti šio jaustuko.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Palaukite ir bandykite ištrinti dar kartą.';

  @override
  String get stickerTooLargeTitle => 'Lipdukas per didelis';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Įkėlimo paslauga atmetė šį lipduką, nes jis didesnis nei $maxSize. Pabandykite įkelti mažesnį failą, paprastesnį paveikslėlį arba trumpesnę animaciją.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Nepavyko paruošti šio lipduko. Pabandykite kitą failą arba bandykite dar kartą po akimirkos.';

  @override
  String get stickerUpdateFailedTitle => 'Nepavyko atnaujinti šio lipduko';

  @override
  String get moderationTimeoutFailed =>
      'Nepavyko laikinai apriboti nario. Bandykite dar kartą.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nepavyko pašalinti laikinojo apribojimo. Bandykite dar kartą.';

  @override
  String get moderationKickFailed =>
      'Nepavyko išmesti nario. Bandykite dar kartą.';

  @override
  String get moderationBanFailed =>
      'Nepavyko užblokuoti nario. Bandykite dar kartą.';

  @override
  String get transferOwnershipFailedTitle => 'Nepavyko perleisti nuosavybės';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Šiuo metu nepavyko perleisti nuosavybės $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nepavyko panaikinti užblokavimo';

  @override
  String get voiceModerationNoPermissionTitle => 'Negalite to padaryti';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Neturite leidimo to daryti šiam nariui.';

  @override
  String get voiceModerationLeftTitle => 'Narys išėjo iš skambučio';

  @override
  String get voiceModerationLeftMessage =>
      'Šis narys nebėra prisijungęs prie balso pokalbio.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Narys nerastas';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Šis narys nebėra bendruomenėje. Atnaujinkite ir bandykite dar kartą.';

  @override
  String get voiceJoinTimedOut =>
      'Negalite prisijungti, kol jums taikomas laikinas apribojimas.';

  @override
  String get voiceJoinClaimAccount =>
      'Užregistruokite paskyrą, kad galėtumėte prisijungti prie šio balso kanalo.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Užregistruokite paskyrą, kad galėtumėte pradėti 1:1 skambučius arba prie jų prisijungti.';

  @override
  String get voiceJoinUserLimit =>
      'Šis balso kanalas pasiekė naudotojų limitą. Bandykite dar kartą vėliau arba prisijunkite prie kito kanalo.';

  @override
  String get voiceJoinConnectionLimit =>
      'Pasiekėte šio balso kanalo prisijungimo limitą.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Šis balso kanalas nebepasiekiamas.';

  @override
  String get avatarUploadFailedTitle => 'Nepavyko įkelti avataro';

  @override
  String get bannerUploadFailedTitle => 'Nepavyko įkelti reklamjuostės';

  @override
  String get animatedImageUseStatic =>
      'Vietoj to įkelkite statinį paveikslėlį.';

  @override
  String get passkeyDeleteFailedTitle => 'Nepavyko ištrinti prieigos rakto';

  @override
  String get premiumPaymentsUnavailableTitle => 'Mokėjimai nepasiekiami';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Mokėjimai laikinai nepasiekiami. Bandykite dar kartą po kurio laiko.';

  @override
  String get premiumNoSubscriptionTitle => 'Nėra aktyvios prenumeratos';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nerandame aktyvios prenumeratos šioje paskyroje. Atnaujinkite ir bandykite dar kartą.';

  @override
  String get premiumAlreadyCancelingTitle => 'Jau nustatyta atšaukti';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Jūsų prenumerata jau nustatyta atšaukti pasibaigus atsiskaitymo laikotarpiui.';

  @override
  String get premiumNotCancelingTitle =>
      'Prenumeratos atšaukimas nesuplanuotas';

  @override
  String get premiumNotCancelingMessage =>
      'Jūsų prenumerata nėra nustatyta atšaukti, todėl nėra ko aktyvinti iš naujo.';

  @override
  String get premiumCancelFailedTitle => 'Nepavyko atšaukti prenumeratos';

  @override
  String get premiumCancelFailedMessage =>
      'Nepavyko atšaukti prenumeratos. Bandykite dar kartą po akimirkos.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nepavyko iš naujo suaktyvinti prenumeratos';

  @override
  String get premiumReactivateFailedMessage =>
      'Nepavyko iš naujo aktyvinti prenumeratos. Bandykite dar kartą po akimirkos.';

  @override
  String get premiumRefundConfirmTitle =>
      'Grąžinti pinigus už paskutinį pirkinį?';

  @override
  String get premiumRefundConfirmBody =>
      'Tai grąžins pinigus už naujausią sąskaitą faktūrą ir atšauks susijusią prenumeratą. 30 dienų negalėsite dar kartą patys susigrąžinti pinigų.';

  @override
  String get premiumRefundConfirm => 'Grąžinti pinigus už pirkinį';

  @override
  String get premiumRefundIssuedToast =>
      'Pinigai grąžinti. Gali praeiti kelios darbo dienos, kol tai bus matoma.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Grąžinimo laikotarpis pasibaigęs';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Jūsų naujausio pirkinio pinigų grąžinimo terminas jau pasibaigė. Dėl atsiskaitymo problemų susisiekite su palaikymo komanda.';

  @override
  String get premiumRefundCooldownTitle => 'Neseniai atlikote grąžinimą';

  @override
  String get premiumRefundCooldownMessage =>
      'Neseniai jau pasinaudojote savitarnos pinigų grąžinimo funkcija. Pinigus vėl galėsite susigrąžinti pasibaigus laukimo laikotarpiui.';

  @override
  String get premiumRefundNothingTitle => 'Nėra ką grąžinti';

  @override
  String get premiumRefundNothingMessage =>
      'Šioje paskyroje neradome neseniai atlikto pirkinio, už kurį būtų galima grąžinti pinigus.';

  @override
  String get premiumRefundFailedTitle =>
      'Nepavyko grąžinti pinigų už šį pirkinį';

  @override
  String get premiumRefundFailedMessage =>
      'Nepavyko grąžinti pinigų. Jei tai kartosis, susisiekite su palaikymo komanda.';

  @override
  String get premiumVerifyEmailTitle =>
      'Pirmiausia patvirtinkite savo el. paštą';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Prieš pirkdami „$productName“ turite patvirtinti el. pašto adresą.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Apmokėjimas negalimas';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Šiai paskyrai apmokėjimas užblokuotas. Jei reikia pagalbos, susisiekite su $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Apmokėjimas šiai paskyrai užblokuotas.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nepavyksta prisijungti prie $domain. Patikrinkite interneto ryšį ir bandykite dar kartą.';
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
