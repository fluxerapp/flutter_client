// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class FluxerLocalizationsHr extends FluxerLocalizations {
  FluxerLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get chatJumpToPresent => 'Skoči na najnovije';

  @override
  String get chatViewingOlderMessages => 'Pregledavate starije poruke';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Skoči na prvu nepročitanu poruku';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Označi kao pročitano';

  @override
  String get chatNewMessagesBarMarkRead => 'Označi kao pročitano';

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

    return '$unreadCountString+ novih poruka od $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount novih poruka',
      few: '$unreadCount nove poruke',
      one: '$unreadCount nova poruka',
    );
    return '$_temp0 od $compactTime';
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

    return '$unreadCountString+ novih od $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount novih',
      few: '$unreadCount nove',
      one: '$unreadCount nova',
    );
    return '$_temp0 od $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Nešto nije u redu s instancom.\nPopravit će se za sekundu!';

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
  String get gatewayReconnectingToast => 'Ponovno povezivanje…';

  @override
  String get gatewayReconnectTryAgain => 'Pokušaj ponovno';

  @override
  String get gatewayConnectedToast => 'Povezano';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Niste povezani s internetom. Fluxer će se ponovno povezati kada se vratite na mrežu.';

  @override
  String get sessionExpiredToast =>
      'Sesija vam je istekla. Molimo vas da se ponovno prijavite.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Vaš će račun biti izbrisan $date. Ako se prijavite prije toga, brisanje se otkazuje.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Vaš je račun zakazan za brisanje. Ako se prijavite prije datuma brisanja, brisanje se otkazuje.';

  @override
  String get accountDeletionImmediateNotice =>
      'Sada brišemo vaš račun. Ako vaš račun ima adresu e-pošte, javit ćemo vam e-poštom kada brisanje završi.';

  @override
  String get accountDeletionImmediateNoticeNoEmail => 'Sada brišemo vaš račun.';

  @override
  String get accountDisabledNotice =>
      'Vaš je račun deaktiviran. Prijavite se ponovno kad god ga želite koristiti.';

  @override
  String splashStartupFailed(String error) {
    return 'Nije uspjelo pokretanje: $error';
  }

  @override
  String get retry => 'Ponovi';

  @override
  String get splashConnectionLost => 'Veza prekinuta';

  @override
  String get splashViewOnStatusPage => 'Prikaži na stranici statusa';

  @override
  String get splashConnectionIssuesPrompt => 'Problemi s vezom?';

  @override
  String get splashStatusPageLink => 'Stranica sa statusom';

  @override
  String get splashReadIncident => 'Pročitaj incident';

  @override
  String get splashIncidentHistory => 'Povijest incidenata';

  @override
  String get nagbarLearnMore => 'Saznajte više';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Održavanje je zakazano za $localizedTime. Očekivano trajanje: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Održavanje je u tijeku. Očekivano trajanje: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Održavanje je dovršeno.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hej $displayName, preuzmite svoj račun kako ne biste izgubili pristup.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hej $displayName, molimo potvrdite svoju adresu e-pošte.';
  }

  @override
  String get verificationResendEmail => 'Ponovno pošalji e-poštu';

  @override
  String get verificationEmailSent =>
      'E-pošta za potvrdu poslana. Provjerite svoju pristiglu poštu.';

  @override
  String get verificationEmailRateLimited =>
      'Previše ste puta zatražili e-poštu za potvrdu. Pričekajte trenutak pa pokušajte ponovno.';

  @override
  String get nagbarOpenSettings => 'Otvori postavke';

  @override
  String get systemPermissionSettingsTitle => 'Omogući dopuštenje';

  @override
  String get systemPermissionSettingsOpenSettings => 'Otvori postavke';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName nema pristup vašem mikrofonu. Možete ga omogućiti u postavkama privatnosti vašeg uređaja.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName nema pristup vašoj kameri. Možete ga omogućiti u postavkama privatnosti vašeg uređaja.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName nema pristup vašoj biblioteci fotografija. Možete ga omogućiti u postavkama privatnosti vašeg uređaja.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName nema dopuštenje za slanje obavijesti. Možete ga omogućiti u postavkama uređaja.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Pretplata vam nije obnovljena, ali i dalje imate pristup pogodnostima $productName do $graceDate. Poduzmite nešto sada ili ćete izgubiti sve pogodnosti.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Vaša pretplata na $productName nije obnovljena. Pogodnosti za $productName zadržavate do $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Pretplata na vaš $productName je istekla. Obnovite je sada kako biste zadržali svoje pogodnosti.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Vaša pretplata na $productName je istekla.';
  }

  @override
  String get nagbarManageSubscription => 'Upravljanje pretplatom';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Dobrodošli u $productFullName. Istražite svoje pogodnosti za $productName i upravljajte svojom pretplatom.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Pogledaj $productName značajke';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Nova vam je ulaznica za poklone u inventaru poklona.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Imate $count novih kodova za poklone u inventaru poklona.';
  }

  @override
  String get nagbarViewGiftInventory => 'Prikaži inventar poklona';

  @override
  String get nagbarVisionaryMfa =>
      'Omogući dvofaktorsku provjeru autentičnosti kako bi zaštitio/la svoj Visionary račun.';

  @override
  String get nagbarEnableMfa => 'Omogući 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Omogući obavijesti kako ne bi propustio/la poruke i spominjanja.';

  @override
  String get nagbarEnableNotifications => 'Omogući obavijesti';

  @override
  String get email => 'E-pošta';

  @override
  String get emailInvalid => 'Molimo unesite valjanu adresu e-pošte.';

  @override
  String get password => 'Lozinka';

  @override
  String get forgotPassword => 'Zaboravili ste lozinku?';

  @override
  String get logIn => 'Prijava';

  @override
  String get logInWithPasskey => 'Prijava pomoću sigurnosnog ključa';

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
          'Prijavom prihvaćate <terms>Uvjete pružanja usluge</terms> i <privacy>Pravila privatnosti</privacy>.',
      'terms': 'Prijavom prihvaćate <terms>Uvjete pružanja usluge</terms>.',
      'other': 'Prijavom prihvaćate <privacy>Pravila privatnosti</privacy>.',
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
    return 'Nastavi s $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Prijavite se putem davatelja jedinstvene prijave vaše organizacije.';

  @override
  String get failedToStartSso => 'Pokretanje SSO-a nije uspjelo';

  @override
  String get ssoCancelled => 'Prijava putem SSO-a je otkazana';

  @override
  String preferSso(String provider) {
    return 'Radije koristiti SSO? Nastavite s $provider.';
  }

  @override
  String get needAccountPrompt => 'Trebate račun? ';

  @override
  String get register => 'Registracija';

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
  String get orDivider => 'ILI';

  @override
  String get cancel => 'Odustani';

  @override
  String get ipAuthCheckEmail => 'Provjerite e-poštu';

  @override
  String ipAuthDescription(String email) {
    return 'Poslali smo poveznicu za autorizaciju ove prijave na vašu e-poštu. Otvorite pristiglu poštu za $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Veza prekinuta';

  @override
  String get ipAuthConnectionLostDescription =>
      'Izgubili smo vezu dok smo čekali autorizaciju. Molimo pokušajte ponovno.';

  @override
  String get ipAuthLinkExpired => 'Link za prijavu je istekao';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ova poveznica za autorizaciju istekla je. Molimo vas da se ponovno prijavite.';

  @override
  String get ipAuthResendEmail => 'Ponovno pošalji e-poštu';

  @override
  String get ipAuthResent => 'Ponovno poslano';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Natrag';

  @override
  String get next => 'Dalje';

  @override
  String get create => 'Stvori';

  @override
  String get mfaTitle => 'Dvostruka provjera autentičnosti';

  @override
  String get mfaChooseMethod => 'Odaberite metodu provjere';

  @override
  String get mfaMethodTotp => 'Aplikacija za provjeru autentičnosti';

  @override
  String get mfaMethodWebauthn => 'Sigurnosni ključ / pristupni ključ';

  @override
  String get mfaTotpDescription =>
      'Unesite 6-znamenkasti kod iz svoje aplikacije za provjeru autentičnosti ili jedan od svojih rezervnih kodova.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Isprobaj drugu metodu';

  @override
  String get mfaPasskeyUnavailable =>
      'Pristupni ključevi s ove instance ne rade u ovoj aplikaciji, a vaš račun nema drugi način provjere. Umjesto toga prijavite se na webu.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Pokušajte sa sigurnosnim ključem / pristupnim ključem';

  @override
  String get mfaUseBackupCode => 'Upotrijebi rezervni kod';

  @override
  String get mfaUseAuthenticatorCode =>
      'Upotrijebi kod iz aplikacije za provjeru autentičnosti';

  @override
  String get accountSelectorTitle => 'Odaberite račun';

  @override
  String get accountSelectorDescription =>
      'Odaberite račun za nastavak ili dodajte drugi.';

  @override
  String get accountAdd => 'Dodaj račun';

  @override
  String get accountRemoveDescription =>
      'Ovo će ukloniti spremljenu sesiju za ovaj račun.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Odjaviti se s računa $identifier?';
  }

  @override
  String get accountExpired => 'Isteklo';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Vaša sesija za $name je istekla. Ponovno se prijavite.';
  }

  @override
  String get accountManageTitle => 'Upravljaj računima';

  @override
  String get accountSwitchFailed =>
      'Nije moguće promijeniti račun. Pokušajte ponovno.';

  @override
  String get profileTabMenuSwitchAccounts => 'Promijeni račun';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Postavi status';

  @override
  String get statusOnlineStatusSection => 'Status na mreži';

  @override
  String get statusOnline => 'Na mreži';

  @override
  String get statusIdle => 'Neaktivan';

  @override
  String get statusDnd => 'Ne uznemiravaj';

  @override
  String get statusInvisible => 'Nevidljiv';

  @override
  String get statusOffline => 'Izvan mreže';

  @override
  String get statusUntilIChangeIt => 'Dok ne promijenim';

  @override
  String get statusDontClear => 'Ne briši';

  @override
  String get statusFor10Seconds => 'Na 10 sekundi';

  @override
  String get statusClearAfter10Seconds => '10 sekundi';

  @override
  String get statusClearAfter15Minutes => '15 minuta';

  @override
  String get statusClearAfter30Minutes => '30 minuta';

  @override
  String get statusClearAfter1Hour => '1 sat';

  @override
  String get statusClearAfter3Hours => '3 sata';

  @override
  String get statusClearAfter4Hours => '4 sata';

  @override
  String get statusClearAfter8Hours => '8 sati';

  @override
  String get statusClearAfter24Hours => '24 sata';

  @override
  String get statusClearAfter3Days => '3 dana';

  @override
  String get statusDndDescription => 'Nećete primati obavijesti na računalu';

  @override
  String get statusInvisibleDescription => 'Prikazivat ćete se izvan mreže';

  @override
  String get customStatusSetTitle => 'Postavi prilagođeni status';

  @override
  String get customStatusCurrentHint => 'Prilagođeni status';

  @override
  String get customStatusClear => 'Obriši prilagođeni status';

  @override
  String get customStatusPlaceholder => 'Što se događa?';

  @override
  String get customStatusChooseEmoji => 'Odaberite emoji';

  @override
  String get customStatusClearAfter => 'Očisti nakon';

  @override
  String get customStatusSave => 'Spremi';

  @override
  String get accountActive => 'Aktivan račun';

  @override
  String get signOut => 'Odjava';

  @override
  String get suspendedTemporaryTitle => 'Račun suspendiran';

  @override
  String get suspendedBannedTitle => 'Račun trajno blokiran';

  @override
  String get suspendedClosedTitle => 'Račun zatvoren';

  @override
  String get suspendedWhatHappened => 'Što se dogodilo';

  @override
  String get suspendedWhy => 'Zašto';

  @override
  String get suspendedHowWeDecided => 'Kako smo odlučili';

  @override
  String get suspendedHowToAppeal => 'Kako uložiti žalbu';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Napomena našeg tima: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID odluke: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Pravilo: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Ako mislite da smo pogriješili, pošaljite e-poruku na $email i navedite svoje korisničko ime.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Ako mislite da smo pogriješili, pošaljite e-poruku na $email do $deadline. Navedite ID odluke i svoje korisničko ime. Žalbe su besplatne i svaku pregledava osoba.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Ako mislite da smo pogriješili, pošaljite e-poruku na $email do $deadline. Ako možete, pišite s adrese e-pošte povezane s vašim računom i navedite ID odluke. Žalbe su besplatne i svaku pregledava osoba.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Ako želite da izbrišemo vaš račun i podatke, pošaljite e-poruku na $email s adrese povezane s vašim računom.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Ako želite da izbrišemo vaš račun i podatke, pošaljite e-poruku na $email i navedite svoje korisničko ime.';
  }

  @override
  String get suspendedBackToLogin => 'Natrag na prijavu';

  @override
  String get forgotPasswordTitle => 'Zaboravili ste lozinku?';

  @override
  String get forgotPasswordDescription =>
      'Unesite svoju e-adresu i poslat ćemo vam poveznicu za poništavanje lozinke.';

  @override
  String get forgotPasswordSubmit =>
      'Pošalji poveznicu za ponovno postavljanje';

  @override
  String get forgotPasswordSentTitle => 'Provjerite e-poštu';

  @override
  String get forgotPasswordSentDescription =>
      'Poslali smo upute za poništavanje lozinke na vašu e-adresu. Provjerite svoju pristiglu poštu i slijedite poveznicu za poništavanje lozinke.';

  @override
  String get forgotPasswordBackToLogin => 'Vrati se na prijavu';

  @override
  String get resetPasswordTitle => 'Postavi novu lozinku';

  @override
  String get resetPasswordDescription =>
      'Unesite svoju novu lozinku ispod kako biste dovršili postupak poništavanja.';

  @override
  String get resetPasswordNewPassword => 'Nova lozinka';

  @override
  String get resetPasswordConfirm => 'Potvrdite novu lozinku';

  @override
  String get resetPasswordSubmit => 'Poništi lozinku';

  @override
  String get resetPasswordMismatch => 'Lozinke se ne podudaraju.';

  @override
  String get recoverAccountTitle => 'Vratite pristup svojem računu';

  @override
  String get recoverAccountDescription =>
      'Unesite svoje korisničko ime i ključ za oporavak iz svog kompleta za oporavak, a zatim odaberite novu lozinku.';

  @override
  String get recoverAccountNoKit =>
      'Nemaš komplet za oporavak? Zatraži od administratora ove instance poveznicu za poništavanje lozinke.';

  @override
  String get recoveryKitTitle => 'Vaš komplet za oporavak';

  @override
  String get recoveryKitCreatedDescription =>
      'Ako zaboravite lozinku, ovaj komplet je jedini način da se vratite na svoj račun. Pohranite ga na sigurno mjesto, poput upravitelja lozinki ili ispisane kopije.';

  @override
  String get recoveryKitReplacedDescription =>
      'Vaš stari komplet za oporavak više ne radi. Novi komplet pohranite na sigurno mjesto.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Lozinka vam je poništena. Vaš stari komplet za oporavak više ne radi. Pohranite ovaj novi komplet na sigurno mjesto.';

  @override
  String get recoveryKitWarning =>
      'Svatko s ovim ključem može poništiti tvoju lozinku. Nikada ga ne dijeli.';

  @override
  String get recoveryKitKeyLabel => 'Kljuc za oporavak';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName komplet za oporavak';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Ovu stranicu čuvajte na sigurnom mjestu. Ako zaboravite lozinku, možete je upotrijebiti za ponovni pristup svojem računu. Svatko tko posjeduje ovaj ključ za oporavak može poništiti vašu lozinku, stoga ga nikada nemojte dijeliti.';

  @override
  String get recoveryKitInstanceLabel => 'Instanca';

  @override
  String get recoveryKitCreatedAtLabel => 'Stvoreno';

  @override
  String get recoveryKitQrCaption =>
      'Skeniraj za otvaranje stranice za oporavak s ispunjenim podacima.';

  @override
  String get recoveryKitStepsTitle => 'Kako oporaviti svoj račun';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Idi na $recoverUrl ili skeniraj QR kod.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Unesite svoje korisničko ime i ovaj ključ za oporavak.';

  @override
  String get recoveryKitStepPassword =>
      'Odaberite novu zaporku. Dobit ćete novi komplet za oporavak i ovaj više neće raditi.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Sigurnosni kodovi za dvofaktorsku provjeru';

  @override
  String get recoveryKitBackupCodesNote =>
      'Svaki kôd radi jednom umjesto vaše aplikacije za provjeru autentičnosti.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nismo mogli učitati vaše sigurnosne kodove.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Uključi moje rezervne kodove za dvofaktorsku autentifikaciju u spremljenu sliku';

  @override
  String get recoveryKitCopy => 'Kopiraj';

  @override
  String get recoveryKitCopied => 'Ključ za oporavak kopiran';

  @override
  String get recoveryKitSaveImage => 'Spremi sliku';

  @override
  String get recoveryKitSaved => 'Paket za oporavak spremljen';

  @override
  String get recoveryKitSavedToPhotos =>
      'Paket za oporavak spremljen u fotografije';

  @override
  String get recoveryKitSaveFailed =>
      'Paket za oporavak nije moguće spremiti. Pokušaj ponovno ili umjesto toga kopiraj ključ.';

  @override
  String get recoveryKitAcknowledge =>
      'Spremljen/a sam komplet za oporavak na sigurno mjesto';

  @override
  String get recoveryKitCreateFailed =>
      'Nismo mogli stvoriti vaš komplet za oporavak. Možete ga izraditi kasnije u postavkama računa.';

  @override
  String get recoveryKitSectionTitle => 'Komplet za oporavak';

  @override
  String get recoveryKitSectionDescription =>
      'Omogućuje vam poništavanje lozinke ako je zaboravite.';

  @override
  String get recoveryKitNone => 'Još nemate komplet za oporavak';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Stvoreno $time';
  }

  @override
  String get recoveryKitCreate => 'Stvori komplet za oporavak';

  @override
  String get recoveryKitCreateNew => 'Stvori novi komplet';

  @override
  String get recoveryKitReplaceTitle => 'Izraditi novi komplet za oporavak?';

  @override
  String get recoveryKitReplaceDescription =>
      'Vaš postojeći komplet prestaje raditi čim se izradi novi.';

  @override
  String get recoveryKitReminderTitle => 'Spremi komplet za oporavak';

  @override
  String get recoveryKitReminderBody =>
      'Tvoj račun nema pridruženu e-adresu. Ako zaboraviš lozinku, komplet za oporavak jedini je način da se vratiš. Potrebna je samo minuta.';

  @override
  String get registerUsernameSignInHint =>
      'Prijavljuješ se ovim korisničkim imenom. Odaberi ono kojeg ćeš se sjetiti.';

  @override
  String get registerUsernameTaken => 'Ovo korisničko ime je već zauzeto';

  @override
  String get registerUsernameAvailable => 'Ovo je korisničko ime dostupno';

  @override
  String get claimAccountUsernameDescription =>
      'Zatražite svoj račun odabirom korisničkog imena i lozinke. Prijavljujete se s njima, stoga odaberite one kojih ćete se sjećati.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Tvoj račun još nije preuzet. Bez korisničkog imena i lozinke nećeš se moći prijaviti s drugih uređaja i mogao bi izgubiti pristup svom računu. Preuzmi svoj račun sada kako bi ga osigurao.';

  @override
  String get registerTitle => 'Izradi račun';

  @override
  String get registerDisplayName => 'Ime za prikaz (neobavezno)';

  @override
  String get registerDisplayNameHint => 'Kako da vas ljudi zovu?';

  @override
  String get registerUsername => 'Korisničko ime (neobavezno)';

  @override
  String get registerUsernameHint =>
      'Ostavite prazno za nasumično korisničko ime';

  @override
  String get registerUsernameTagHint =>
      'Automatski će se dodati 4-znamenkasti tag kako bi se osigurala jedinstvenost';

  @override
  String get registerDateOfBirth => 'Datum rođenja';

  @override
  String get registerDateOfBirthDone => 'Gotovo';

  @override
  String get registerDateOfBirthNotSet => 'Nije postavljeno';

  @override
  String get registerMonth => 'Mjesec';

  @override
  String get registerDay => 'Dan';

  @override
  String get registerYear => 'Godina';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Slažem se s <terms>Uvjetima pružanja usluge</terms> i <privacy>Pravilima privatnosti</privacy>',
      'terms': 'Slažem se s <terms>Uvjetima pružanja usluge</terms>',
      'other': 'Slažem se s <privacy>Pravilima privatnosti</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Prihvaćam da ova instanca ne tolerira neprimjeren sadržaj ni korisnike koji zlostavljaju druge te da njezini administratori mogu ukloniti sadržaj i račune koji krše ta pravila.';

  @override
  String get registerConfirmPassword => 'Potvrdite lozinku';

  @override
  String get registerSubmit => 'Izradi račun';

  @override
  String get registerHaveAccount => 'Već imate račun? ';

  @override
  String get registerPendingApproval =>
      'Vaš zahtjev za račun čeka odobrenje. Možete se prijaviti nakon što ga administrator odobri.';

  @override
  String get registerClosed =>
      'Registracija je trenutačno zatvorena. Za izradu računa upotrijebi registracijsku poveznicu od administratora.';

  @override
  String get passkeyNoCredentials =>
      'Nema spremljenih prolaznih ključeva za ovu aplikaciju. Prijavite se umjesto toga e-poštom i lozinkom.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Ovaj uređaj nema pristupni ključ za ovaj račun. Upotrijebite uređaj ili upravitelj lozinki u koji ste ga spremili.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys nisu podržane na ovom uređaju.';

  @override
  String get passkeyDomainNotAssociated =>
      'Sigurnosni ključevi nisu konfigurirani za ovu aplikaciju. Prijavite se umjesto toga e-poštom i lozinkom.';

  @override
  String get passkeyTimeout =>
      'Isteklo je vrijeme za provjeru autentičnosti putem sigurnosnog ključa. Molimo pokušajte ponovno.';

  @override
  String get passkeyFailed =>
      'Autentifikacija putem sigurnosnog ključa nije uspjela. Molimo pokušajte ponovno.';

  @override
  String get errorUnableToCreateAccount =>
      'Ne možemo stvoriti račun. Molimo pokušajte ponovno.';

  @override
  String get errorUnableToSignIn =>
      'Ne možemo se prijaviti trenutačno. Molimo pokušajte ponovno.';

  @override
  String get errorServiceUnavailable =>
      'Ova je instanca privremeno nedostupna. Pokušajte ponovno za trenutak.';

  @override
  String get errorInvalidEmailOrPassword => 'Neispravna e-pošta ili zaporka.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Neispravno korisničko ime ili lozinka.';

  @override
  String get errorUnableToSendResetLink =>
      'Ne možemo poslati poveznicu za poništavanje. Molimo pokušajte ponovno.';

  @override
  String get errorUnableToResetPassword =>
      'Ne možemo poništiti lozinku. Molimo pokušajte ponovno.';

  @override
  String get embedInviteJoin => 'Pridruži se zajednici';

  @override
  String get embedInviteGoTo => 'Idi na zajednicu';

  @override
  String embedInviteOnline(String count) {
    return '$count na mreži';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount članova',
      few: '$formattedCount člana',
      one: '$formattedCount član',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Nepoznata pozivnica';

  @override
  String get embedInviteUnknownSubtitle =>
      'Pokušajte zatražiti novu pozivnicu.';

  @override
  String get embedInviteUnavailable => 'Pozivnica nedostupna';

  @override
  String get embedInviteJoinGroup => 'Pridruži se grupi';

  @override
  String get embedInviteAlreadyJoined => 'Već ste se pridružili';

  @override
  String get embedInviteDisabled => 'Pozivnice onemogućene';

  @override
  String get embedInvitePaused => 'Pozivnice su pauzirane za ovu zajednicu.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName je otkrio potencijalni napad, pa se novi korisnici trenutačno ne mogu pridružiti.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ova je zajednica pauzirala pozivnice. Možete pokušati ponovno kasnije.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName je otkrio potencijalni napad u ovoj zajednici. Pozivnice su pauzirane, tako da se novi korisnici trenutačno ne mogu pridružiti.';
  }

  @override
  String get inviteAcceptTitle => 'Pozvani ste da se pridružite';

  @override
  String get inviteAcceptJoinButton => 'Pridruži se zajednici';

  @override
  String get inviteAcceptGoToButton => 'Idi na zajednicu';

  @override
  String get inviteAcceptInvitesPaused => 'Pozivnice pauzirane';

  @override
  String get inviteAcceptNotFoundTitle => 'Neispravan poziv';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Ova pozivnica je možda istekla ili je nevažeća.';

  @override
  String get invalidDeepLinkTitle => 'Veza se nije mogla otvoriti';

  @override
  String get invalidDeepLinkDescription =>
      'Ova poveznica možda nije ispravna, dostupna je samo na webu ili joj možda nemate pristup. Provjerite poveznicu i pokušajte ponovno.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Idi na početnu';

  @override
  String get inviteAcceptJoinGroupButton => 'Pridruži se grupi';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Pozvan/a si u grupni DM od strane $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'netko';

  @override
  String get mentionUnknownChannel => 'nepoznati-kanal';

  @override
  String get channelAccessDeniedTitle => 'Pristup kanalu odbijen';

  @override
  String get channelAccessDeniedDescription =>
      'Nemate pristup kanalu u kojem je poslana ova poruka.';

  @override
  String get messageJumpLinkNoAccess => 'Nema pristupa';

  @override
  String get okay => 'U redu';

  @override
  String get embedThemeTitle => 'Dijeljena tema';

  @override
  String get embedThemeWebOnly =>
      'Teme možeš uvesti samo na webu ili na računalu.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Vizionar (doživotni $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana $productName',
      one: '1 dan $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tjedana $productName',
      one: '1 tjedan $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mjeseci $productName',
      one: '1 mjesec $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godina $productName',
      one: '1 godina $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Od $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Kliknite za preuzimanje poklona!';

  @override
  String get embedGiftAlreadyRedeemed => 'Već iskorišteno';

  @override
  String get embedGiftClaimAccountHelp =>
      'Preuzmite svoj račun kako biste iskoristili ovaj poklon.';

  @override
  String get embedGiftClaim => 'Preuzmi poklon';

  @override
  String get embedGiftClaimAccount => 'Preuzmite račun za iskorištavanje';

  @override
  String get embedGiftUnknownTitle => 'Nepoznat poklon';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ovaj kôd poklona nije važeći ili je već iskorišten.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Aktiviraj svoju $productName pretplatu preuzimanjem svog poklona!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ovaj je poklon već preuzet.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Ovaj poklon nije moguće preuzeti u iOS aplikaciji. Možete ga preuzeti u desktop aplikaciji.';

  @override
  String get giftAcceptMaybeLater => 'Možda kasnije';

  @override
  String get giftRedeemedToast => 'Poklon iskorišten!';

  @override
  String get giftRedeemInvalidTitle => 'Nevažeći kôd poklona';

  @override
  String get giftRedeemInvalidMessage =>
      'Ovaj je kôd nevažeći ili je već iskorišten.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Poklon je već iskorišten';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Ovaj je kôd već iskorišten.';

  @override
  String get giftRedeemNotFoundTitle => 'Poklon nije pronađen';

  @override
  String get giftRedeemNotFoundMessage => 'Ovaj kôd ne postoji.';

  @override
  String get giftRedeemFailedTitle => 'Neuspješno iskorištavanje poklona';

  @override
  String get giftRedeemFailedMessage =>
      'Nije moguće iskoristiti ovaj poklon. Pokušajte ponovno.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Ne možeš iskoristiti ovaj poklon';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary računi ne mogu iskoristiti Plutonium poklone. Umjesto toga, kopirajte poveznicu kako biste je podijelili s prijateljem.';

  @override
  String get giftCopyLink => 'Kopiraj poveznicu za poklon';

  @override
  String get privacySettings => 'Postavke privatnosti';

  @override
  String get privacyDirectMessages => 'Izravne poruke';

  @override
  String get privacyDirectMessagesDescription =>
      'Dopusti izravne poruke od drugih članova u ovoj zajednici';

  @override
  String get privacyBotDirectMessages => 'Izravne poruke botova';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Dopusti botovima iz ove zajednice da ti šalju izravne poruke';

  @override
  String get privacyMutualDmsDisabled =>
      'Administratori zajednice onemogućili su primanje izravnih poruka isključivo od zajedničkih članova u ovoj zajednici.';

  @override
  String get communityDebug => 'Otklanjanje pogrešaka zajednice';

  @override
  String get copiedToClipboard => 'Kopirano u međuspremnik';

  @override
  String get notificationSettings => 'Postavke obavijesti';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Isključi obavijesti za $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Mute zajednice sprječava pojavljivanje nepročitanih pokazatelja i obavijesti, osim ako niste spomenuti';

  @override
  String get notificationCommunitySettings => 'Postavke obavijesti zajednice';

  @override
  String get notificationAllMessages => 'Sve poruke';

  @override
  String get notificationOnlyMentions => 'Samo spominjanja';

  @override
  String get notificationNothing => 'Ništa';

  @override
  String get notificationSuppressEveryone => 'Potisni @everyone i @here';

  @override
  String get notificationSuppressRoles => 'Zatvori sve spomenute uloge';

  @override
  String get notificationMobilePush => 'Mobilne push obavijesti';

  @override
  String get notificationOverrides => 'Prilagodba obavijesti';

  @override
  String get notificationSelectChannel => 'Odaberite kanal ili kategoriju';

  @override
  String get notificationOnlyAtMentions => 'Samo @spominjanja';

  @override
  String get notificationMuteChannel => 'Isključi obavijesti za kanal';

  @override
  String get notificationUnmuteChannel => 'Uključi obavijesti za kanal';

  @override
  String get notificationUseCategoryDefault => 'Koristi zadano za kategoriju';

  @override
  String get notificationUseCommunityDefault => 'Koristi zadano za zajednicu';

  @override
  String get notificationNoCategory => 'Bez kategorije';

  @override
  String get dmMarkAsRead => 'Označi kao pročitano';

  @override
  String get dmMuteConversation => 'Isključi obavijesti za izravnu poruku';

  @override
  String get dmUnmuteConversation => 'Uključi obavijesti za izravnu poruku';

  @override
  String get dmPinDm => 'Prikvači izravnu poruku';

  @override
  String get dmUnpinDm => 'Otkvači izravnu poruku';

  @override
  String get dmAlwaysShowInSidebar => 'Uvijek prikaži u bočnoj traci';

  @override
  String get dmRemoveFromAlwaysShown => 'Ukloni iz Uvijek prikazano';

  @override
  String get dmCloseDm => 'Zatvori izravnu poruku';

  @override
  String get dmCloseDmConfirmTitle => 'Zatvori izravnu poruku';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Jeste li sigurni da želite zatvoriti izravnu poruku s korisnikom $username? Uvijek je možete ponovno otvoriti kasnije.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Izbrisati vaše poruke u ovom razgovoru?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Ovo će trajno izbrisati svaku poruku koju ste ikada poslali u ovom razgovoru. Ova se radnja ne može poništiti.';

  @override
  String get dmCopyChannelId => 'Kopiraj ID kanala';

  @override
  String get dmChannelIdCopied => 'ID kanala kopiran';

  @override
  String get dmCopyUserId => 'Kopiraj korisnički ID';

  @override
  String get dmUserIdCopied => 'Korisnički ID kopiran';

  @override
  String get dmViewProfile => 'Prikaži profil';

  @override
  String get dmVoiceCall => 'Započni glasovni poziv';

  @override
  String get incomingVoiceCallTitle => 'Dolazni glasovni poziv';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Prihvati';

  @override
  String get incomingVoiceCallDecline => 'Odbij';

  @override
  String get incomingVoiceCallLabel => 'Dolazni poziv';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Zanemari';

  @override
  String get directVoiceCallNotEligible =>
      'Ovaj poziv se trenutačno ne može pokrenuti. Pokušajte ponovno za trenutak.';

  @override
  String get voiceJoinCallFailed =>
      'Nismo se mogli povezati s ovim pozivom. Provjerite svoju vezu i pokušajte ponovno.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nismo se mogli pridružiti ovom pozivu. Provjerite svoju vezu i pokušajte ponovno.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nije moguće ažurirati ovaj poziv na poslužitelju. Provjerite svoju vezu i pokušajte ponovno.';

  @override
  String get dmAddNote => 'Dodaj bilješku';

  @override
  String get dmEditGroup => 'Uredi grupu';

  @override
  String get dmInviteToCommunity => 'Pozovi u zajednicu';

  @override
  String get dmBlock => 'Blokiraj';

  @override
  String get dmLeaveGroup => 'Napusti grupu';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Pozivnica za $communityName poslana';
  }

  @override
  String get dmInviteSendFailed =>
      'Nije moguće poslati pozivnicu. Pokušajte ponovno.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '$count član',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Na 15 minuta';

  @override
  String get dmMuteFor30Min => 'Na 30 minuta';

  @override
  String get dmMuteFor1Hour => 'Na 1 sat';

  @override
  String get dmMuteFor3Hours => 'Na 3 sata';

  @override
  String get dmMuteFor4Hours => 'Na 4 sata';

  @override
  String get dmMuteFor8Hours => 'Na 8 sati';

  @override
  String get dmMuteFor24Hours => 'Na 24 sata';

  @override
  String get dmMuteFor3Days => 'Na 3 dana';

  @override
  String get dmMuteForever => 'Dok ga ponovno ne uključim';

  @override
  String get dmPinGroupDm => 'Prikvači grupnu izravnu poruku';

  @override
  String get dmUnpinGroupDm => 'Otkvači grupnu izravnu poruku';

  @override
  String get dmUnnamedGroup => 'Neimenovana grupa';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grupa $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Promijeni nadimak prijatelja';

  @override
  String get dmRemoveFriend => 'Ukloni prijatelja';

  @override
  String get dmAddFriend => 'Dodaj prijatelja';

  @override
  String get dmAcceptFriendRequest => 'Prihvati zahtjev za prijateljstvo';

  @override
  String get dmIgnoreFriendRequest => 'Zanemari zahtjev za prijateljstvo';

  @override
  String get dmFriendRequestSent => 'Zahtjev za prijateljstvo poslan';

  @override
  String get dmUnblock => 'Deblokiraj';

  @override
  String get dmDebugUser => 'Otklanjanje pogrešaka korisnika';

  @override
  String get dmDebugChannel => 'Otklanjanje pogrešaka kanala';

  @override
  String get dmDebugCategory => 'Debugiraj kategoriju';

  @override
  String get dmPinned => 'Prikvačena izravna poruka';

  @override
  String get dmUnpinned => 'Izravna poruka je otkvačena';

  @override
  String get dmMuted => 'Nečujni DM';

  @override
  String get dmUnmuted => 'DM je uključen';

  @override
  String get dmRemoveFriendConfirmTitle => 'Ukloni prijatelja';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Jesi li siguran da želiš ukloniti $username kao prijatelja?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blokiraj korisnika';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Jesi li siguran/sigurna da želiš blokirati korisnika $username? Neće ti moći slati poruke niti slati zahtjeve za prijateljstvo.';
  }

  @override
  String get dmFriendRequestSentToast => 'Zahtjev za prijateljstvo poslan';

  @override
  String get dmAddFriends => 'Dodaj prijatelje';

  @override
  String get addFriendSheetTitle => 'Dodaj prijatelja';

  @override
  String get addFriendUsernameLabel => 'Korisničko ime prijatelja';

  @override
  String get addFriendSendRequest => 'Pošalji zahtjev';

  @override
  String get addFriendNoUserFound =>
      'Nije pronađen korisnik s tim korisničkim imenom.';

  @override
  String get addFriendInvalidUsername =>
      'Unesite valjano korisničko ime (KorisničkoIme#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Zahtjev za prijateljstvo poslan';

  @override
  String get addFriendClaimTitle => 'Preuzmite svoj račun';

  @override
  String get addFriendClaimDescription =>
      'Preuzmite svoj račun za slanje zahtjeva za prijateljstvo.';

  @override
  String get addFriendVerifyTitle => 'Potvrdite svoju e-poštu';

  @override
  String get addFriendVerifyDescription =>
      'Morate potvrditi svoju adresu e-pošte prije nego što možete slati zahtjeve za prijateljstvo.';

  @override
  String get addFriendVerifyEmail => 'Potvrdite e-poštu';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Dolazni zahtjevi za prijateljstvo ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Odjavni zahtjevi za prijateljstvo ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Dolazni zahtjev za prijateljstvo';

  @override
  String get addFriendOutgoingStatus => 'Zahtjev za prijateljstvo poslan';

  @override
  String get addFriendViewProfile => 'Prikaži profil';

  @override
  String get addFriendAccept => 'Prihvati';

  @override
  String get addFriendIgnore => 'Zanemari';

  @override
  String get addFriendAcceptTitle => 'Prihvati zahtjev za prijateljstvo';

  @override
  String get addFriendIgnoreTitle => 'Zanemari zahtjev za prijateljstvo';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Prihvatiti zahtjev za prijateljstvo od korisnika $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Zanemariti zahtjev za prijateljstvo od $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Poništi zahtjev';

  @override
  String get addFriendCancelRequestFailed =>
      'Nije moguće otkazati zahtjev za prijateljstvo. Pokušajte ponovno.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Trenutačno ne prihvaćaju zahtjeve za prijateljstvo.';

  @override
  String get addFriendUnblockFirst =>
      'Prvo ih deblokirajte da biste poslali zahtjev za prijateljstvo.';

  @override
  String get addFriendCannotSendToSelf =>
      'Ne možete poslati zahtjev za prijateljstvo samome sebi.';

  @override
  String get addFriendAlreadyFriends => 'Već ste prijatelji s ovim korisnikom.';

  @override
  String get addFriendClaimToSend =>
      'Dovršite registraciju za slanje zahtjeva za prijateljstvo.';

  @override
  String get addFriendVerifyToSend =>
      'Potvrdite svoju e-poštu prije slanja zahtjeva za prijateljstvo.';

  @override
  String get addFriendFriendsListFull =>
      'Vaš ili njihov popis prijatelja je pun. Uklonite nekoga i pokušajte ponovno.';

  @override
  String get addFriendSendFailedTitle =>
      'Nije moguće poslati zahtjev za prijateljstvo';

  @override
  String get addFriendSendFailedMessage =>
      'Nije moguće poslati zahtjev za prijateljstvo. Pokušajte ponovno.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sustav';

  @override
  String get userTagOp => 'AUTOR';

  @override
  String get emojiSearchPlaceholder => 'Pronađite emoji iz snova';

  @override
  String get emojiSearchEmpty => 'Nijedna emotikona ne odgovara vašoj pretrazi';

  @override
  String get emojiAutocompleteDefaultLabel => 'Zadani emoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Ovo je zadani emoji na $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Ova emoji sličica dolazi iz ove zajednice. Možeš je koristiti posvuda.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Ovo je prilagođeni emoji iz zajednice.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Ovo je prilagođeni emoji iz zajednice. Zatražite od autora pozivnicu za korištenje ovog emojija.';

  @override
  String get emojiInfoFromHeader => 'Ovaj emoji je iz';

  @override
  String get emojiInfoDiscoverableCommunity => 'Navedena u odjeljku „Istraži”';

  @override
  String get emojiInfoPrivateCommunity => 'Privatna zajednica';

  @override
  String get emojiInfoVerifiedCommunity => 'Provjerena zajednica';

  @override
  String get emojiFrequentlyUsed => 'Često korišteno';

  @override
  String get emojiTabGifs => 'GIF-ovi';

  @override
  String get emojiTabStickers => 'Naljepnice';

  @override
  String get emojiTabEmojis => 'Emojiji';

  @override
  String get gifPickerSearch => 'Pretraži GIF-ove';

  @override
  String get gifPickerSearchKlipy => 'Pretraži Klipy';

  @override
  String get gifPickerSearchTenor => 'Pretraži Tenor';

  @override
  String get gifPickerFavorites => 'Favoriti';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Još nema omiljenih GIF-ova';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'GIF-ovi u trendu';

  @override
  String get gifPickerNoResultsTitle => 'Nema rezultata pretraživanja';

  @override
  String get gifPickerNoResultsDescription =>
      'Pokušajte s drugim pojmom za pretraživanje';

  @override
  String get gifPickerLoadFailedTitle => 'Nije moguće učitati GIF-ove';

  @override
  String get gifPickerLoadFailedBody => 'Provjerite vezu i pokušajte ponovno.';

  @override
  String get emojiCategoryPeople => 'Osobe';

  @override
  String get emojiCategoryNature => 'Priroda';

  @override
  String get emojiCategoryFood => 'Hrana i piće';

  @override
  String get emojiCategoryActivity => 'Aktivnosti';

  @override
  String get emojiCategoryTravel => 'Putovanja i mjesta';

  @override
  String get emojiCategoryObjects => 'Predmeti';

  @override
  String get emojiCategorySymbols => 'Simboli';

  @override
  String get emojiCategoryFlags => 'Zastave';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Otključaj $emojiCount iz $communityCount uz Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Ne prikazuj ovo ponovno';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prilagođenih emojija',
      one: '1 prilagođeni emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zajednica',
      one: '1 zajednica',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Pronađite savršenu naljepnicu';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Nema dostupnih naljepnica';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Pridružite se zajednici s naljepnicama kako biste ih mogli koristiti ovdje.';

  @override
  String get stickerPickerEmptyHereTitle => 'Nema dostupnih naljepnica';

  @override
  String get stickerPickerEmptyHereBody =>
      'U ovom razgovoru nema dostupnih naljepnica.';

  @override
  String get stickerPickerNoResultsTitle => 'Nema pronađenih naljepnica';

  @override
  String get stickerPickerNoResultsBody =>
      'Pokušajte s drugim pojmom za pretraživanje.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Otključajte $stickerCount iz $communityCount uz Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naljepnica',
      few: '$count naljepnice',
      one: '$count naljepnicu',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Upozorenje za vanjsku poveznicu';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Napuštate $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Vanjske poveznice mogu biti opasne. Molimo budite oprezni.';

  @override
  String get externalLinkWarningDestinationUrl => 'Odredišni URL:';

  @override
  String get externalLinksSectionTitle => 'Vanjske poveznice';

  @override
  String get externalLinksSectionDescription =>
      'Konfigurirajte kako se rukuje upozorenjima za vanjske poveznice.';

  @override
  String get externalLinkWarningTrustPrefix => 'Uvijek vjeruj ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — preskoči ovo upozorenje sljedeći put';

  @override
  String get externalLinkVisitSite => 'Posjeti stranicu';

  @override
  String get externalLinkTrustAllLabel => 'Vjeruj svim vanjskim poveznicama';

  @override
  String get externalLinkStripTrackingLabel =>
      'Ukloni parametre praćenja iz URL-ova';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automatski uklanja parametre za praćenje (poput utm_source, fbclid, gclid) iz URL-ova u porukama koje šaljete. Poveznica se čisti prije nego što dođe do bilo koga drugog.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Vjerovati svim vanjskim poveznicama?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Time ćete vjerovati svim vanjskim poveznicama i preskočiti upozorenje za svaku domenu. Vaše postojeće pouzdane domene bit će zamijenjene. Ovo je manje sigurno.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Vjeruj svima';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Prestati vjerovati svim poveznicama?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Upozorenja za vanjske poveznice ponovno će se prikazati. Pouzdane domene morat ćete dodati pojedinačno.';

  @override
  String get externalLinkStopTrustingAllAction => 'Prestani vjerovati svima';

  @override
  String get externalLinkTrustedAllDescription =>
      'Sve vanjske poveznice su pouzdane. Upozorenja se neće prikazivati.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Imate $count pouzdanu domenu. Dodajte više označavanjem okvira prilikom posjeta vanjskim poveznicama.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Kad je omogućeno, neće se prikazivati upozorenja za vanjske poveznice. Ovo je manje sigurno.';

  @override
  String get imageFileTooLarge =>
      'Datoteka slike je prevelika. Odaberite datoteku manju od 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animirani avatari zahtijevaju Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animirani natpisi zahtijevaju Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animirani AVIF nije podržan';

  @override
  String get animatedAvifNotSupportedBody =>
      'Orezivanje i rotiranje animiranih AVIF datoteka još nije podržano. Ako nastavite, bit će učitana u izvornom obliku.';

  @override
  String get uploadAsIs => 'Učitaj kakav jest';

  @override
  String get croppingAnimatedNotSupported =>
      'Animiranih slika se još ne može obrezivati. Upotrijebit će se originalna datoteka.';

  @override
  String get cropAvatar => 'Obreži avatar';

  @override
  String get cropBanner => 'Obreži naslovnu sliku';

  @override
  String get skip => 'Preskoči';

  @override
  String get crop => 'Obreži';

  @override
  String get cropTouchHint =>
      'Pomiči prstima za zumiranje, povuci za premještanje';

  @override
  String get cropMouseHint =>
      'Povucite kutove za promjenu veličine, povucite unutra za premještanje';

  @override
  String get changeYourFluxerTag => 'Promijenite svoje korisničko ime';

  @override
  String get fluxerTagDescriptionBase =>
      'Korisnička imena mogu sadržavati samo slova (a-z, A-Z), brojeve (0-9) i podvlake. Kod korisničkih imena ne razlikuju se velika i mala slova.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Korisnička imena mogu sadržavati samo slova (a-z, A-Z), brojeve (0-9) i donje crtice. Korisnička imena ne razlikuju velika i mala slova. Možete odabrati bilo koji dostupni 4-znamenkasti tag od #0000 do #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Korisnička imena mogu sadržavati samo slova (a-z, A-Z), brojeve (0-9) i donje crtice. Korisnička imena ne razlikuju velika i mala slova. Možete odabrati bilo koji dostupan 4-znamenkasti tag od #0001 do #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Između $min i $max znakova';
  }

  @override
  String get validationAllowedChars =>
      'Samo slova (a-z, A-Z), brojevi (0-9) i podvlake (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Korisničko ime je već zauzeto';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Korisničko ime $username#$discriminator je već zauzeto. Nastavkom će se automatski ponovno odabrati vaš diskriminator.';
  }

  @override
  String get customTagIsTemporary => 'Privremena oznaka';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Vaša prilagođena 4-znamenkasta oznaka dostupna je samo dok je vaša Plutonium pretplata aktivna. Kada vaša pretplata istekne $date, vaša će se oznaka nakon 3-dnevnog razdoblja odgode vratiti na slučajno dodijeljeni broj.';
  }

  @override
  String get customTagTemporaryBody =>
      'Vaš prilagođeni 4-znamenkasti tag dostupan je samo dok je vaša Plutonium pretplata aktivna. Kada pretplata istekne, vaš će se tag nakon 3 dana prijelaznog razdoblja vratiti na slučajno dodijeljeni broj.';

  @override
  String get iUnderstandContinue => 'Razumijem, nastavi';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Ako spremite ovaj korisnički naziv, vaš prilagođeni 4-znamenkasti tag vratit će se na nasumični broj kada vaša Plutonium pretplata završi. Ako se vaša pretplata ne obnovi, imat ćete 3 dana prijelaznog roka prije nego što se tag promijeni.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Vaša prilagođena 4-znamenkasta oznaka (#$discriminator) aktivna je dok je vaša Plutonium pretplata aktivna. Ako vaša pretplata završi ili ne uspije obnoviti nakon 3-dnevnog razdoblja počeka, vaša će se oznaka vratiti na nasumični broj.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Prilagodi svoju 4-znamenkastu oznaku ili je zadrži prilikom promjene korisničkog imena';

  @override
  String get fluxerTagUpdated => 'Korisničko ime ažurirano';

  @override
  String get fluxerTagUpdateFailed =>
      'Neuspješno ažuriranje korisničkog imena. Molimo pokušajte ponovno.';

  @override
  String get continueAction => 'Nastavi';

  @override
  String get profileCustomizationTitle => 'Prilagodba profila';

  @override
  String get profileCustomizationDescription =>
      'Uredite izgled profila i pogledajte pregled uživo';

  @override
  String get usernameLabel => 'Korisničko ime';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Preuzmite svoj račun da biste promijenili korisničko ime';

  @override
  String get changeFluxerTag => 'Promijeni korisničko ime';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Prilagodi svoju četveroznamenkastu oznaku (#$discriminator) po želji uz Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Promijeni svoje korisničko ime i četveroznamenkasti tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Vaša prilagođena oznaka (#$discriminator) povezana je s vašom Plutonium pretplatom i vratit će se na nasumičnu oznaku ako istekne.';
  }

  @override
  String get displayNameLabel => 'Ime za prikaz';

  @override
  String get pronounsLabel => 'Zamjenice';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Promijeni avatar';

  @override
  String get removeAvatar => 'Ukloni avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maksimalno 10 MB. Preporučeno: 512×512 px';

  @override
  String get bannerLabel => 'Naslovna slika';

  @override
  String get changeBanner => 'Promijeni naslovnu sliku';

  @override
  String get removeBanner => 'Ukloni naslovnu sliku';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maksimalno 10 MB. Minimalno: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Boja naglaska';

  @override
  String get accentColorDescription =>
      'Prilagođava boju obruba i naslovne slike na vašem profilu';

  @override
  String get aboutMeLabel => 'O meni';

  @override
  String get aboutMeHelperText =>
      'Možete koristiti poveznice, emojije i Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emojii';

  @override
  String get profileBadgesSettingsTitle => 'Značke';

  @override
  String get profileBadgesSettingsDescription =>
      'Odaberite koje značke drugi vide na vašem profilu.';

  @override
  String get profileBadgesSettingsEmpty => 'Još nemate nijednu značku.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Vaše značke nije moguće učitati.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Prikaži $badgeLabel na vašem profilu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Prikaži sve značke';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još +$count znački, prikaži sve',
      few: 'Još +$count značke, prikaži sve',
      one: 'Još +$count značka, prikaži sve',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Prikazuje se samo kada je vaša značka Visionary vidljiva i nije maskirana kao pretplata.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Privatnost Plutonium značke';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Upravljajte prikazom svoje Plutonium značke drugima';

  @override
  String get hidePlutoniumBadgeLabel => 'Potpuno sakrij Plutonium bedž';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Potpuno sakrij svoju Plutonium značku od drugih korisnika';

  @override
  String get hidePlutoniumPurchaseDate => 'Sakrij datum kupnje Plutoniuma';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Sakrij datum kupnje Plutoniuma ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Uklonite datum prve kupnje Plutoniuma s vaše značke';

  @override
  String get maskVisionaryAsSubscription => 'Maskiraj Visionary kao pretplatu';

  @override
  String get maskVisionaryDescription =>
      'Prikaži svoj Visionary kao običnu pretplatu';

  @override
  String get hideVisionaryIdBadge => 'Sakrij značku Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Sakrij Visionary ID bedž (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Uklonite svoju značku Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass od $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Prikaži značku na mom profilu';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Sakrij od kada imate $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Sakrij koliko Operator Passova imate';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maksimalno 10 MB. Preporučeno: 512×512 px. Animiranih avatara (GIF) zahtijeva Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Prilagodite svoj profil statičnom ili animiranom slikom natpisa kako biste ga istaknuli.';

  @override
  String get getPlutonium => 'Nabavi Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium nije moguće kupiti u ovoj verziji aplikacije.';

  @override
  String get profilePreviewLabel => 'Pretpregled';

  @override
  String get profilePreviewMessage => 'Poruka';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Član ${productName}a od';
  }

  @override
  String get unclaimedAccountTitle => 'Nepreuzet račun';

  @override
  String get unclaimedAccountDescription =>
      'Račun još nije preuzet. Bez e-pošte i lozinke mogli biste izgubiti pristup. Preuzmite svoj račun sada kako biste ga osigurali.';

  @override
  String get claimAccount => 'Preuzmi račun';

  @override
  String get profileTypeLabel => 'Vrsta profila';

  @override
  String get profileTypeGlobal => 'Globalni profil';

  @override
  String get profileTypeGuildDescription =>
      'Uređujete svoj profil za ovu zajednicu. Ovaj će profil biti vidljiv samo u ovoj zajednici i nadjačat će vaš globalni profil.';

  @override
  String get communityNicknameLabel => 'Nadimak u zajednici';

  @override
  String get perGuildPremiumUpsellText =>
      'Prilagodba vaše naslovne slike, boje naglaska i biografije za pojedine zajednice zahtijeva Plutonium. Nadimci, avatari i zamjenice u zajednici besplatni su za sve. Animirani avatari zahtijevaju Plutonium.';

  @override
  String get avatarModeInherit => 'Koristi globalni profil';

  @override
  String get avatarModeCustom => 'Koristi prilagođenu sliku';

  @override
  String get avatarModeUnset => 'Ne prikazuj';

  @override
  String get profileSavedToast => 'Profil ažuriran';

  @override
  String get sudoTitle => 'Potvrdi svoj identitet';

  @override
  String get sudoDescription =>
      'Ova radnja zahtijeva provjeru da biste nastavili.';

  @override
  String get sudoAuthenticatorCode => 'Kôd za autentifikaciju';

  @override
  String get sudoMethodPassword => 'Lozinka';

  @override
  String get sudoMethodTotp => 'Autentifikator';

  @override
  String get sudoVerificationFailed =>
      'Provjera nije uspjela. Molimo pokušajte ponovno.';

  @override
  String get sudoWrongPassword => 'Lozinka nije točna. Pokušajte ponovno.';

  @override
  String get sudoEmailCodeSend => 'Pošalji mi kod e-poštom';

  @override
  String get sudoEmailCodeSent =>
      'Poslali smo 6-znamenkasti kôd na vašu adresu e-pošte.';

  @override
  String get sudoEmailCodeLabel => 'Kôd iz e-pošte';

  @override
  String get sudoEmailCodeResend => 'Pošalji novi kod';

  @override
  String get sudoSsoReauthHint =>
      'Prijavite se ponovno kako biste potvrdili da ste to vi.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Ponovno se prijavi';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Prijava putem $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Prijavio si se na drugi račun. Prijavi se računom koji ovdje koristiš.';

  @override
  String get sudoPasskeyUnavailable =>
      'Pristupni ključevi s ove instance ne rade u ovoj aplikaciji. Upotrijebite aplikaciju za provjeru autentičnosti ili rezervni kôd ili potvrdite na webu.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Račun';

  @override
  String get securityAccountDescription =>
      'Upravljajte svojom e-poštom, lozinkom i postavkama računa';

  @override
  String get securitySectionTitle => 'Sigurnost';

  @override
  String get securitySectionDescription =>
      'Zaštitite svoj račun dvofaktorskom provjerom i passkeyevima';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Zaštitite svoj račun dvofaktorskom provjerom';

  @override
  String get securityLoginEmailSectionTitle => 'Postavke e-pošte';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Upravljajte adresom e-pošte koju koristite za prijavu na $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adresa e-pošte';

  @override
  String get securityLoginNoEmailSet => 'Adresa e-pošte nije postavljena';

  @override
  String get securityLoginChangeEmail => 'Promijeni e-poštu';

  @override
  String get securityLoginAddEmail => 'Dodaj e-poštu';

  @override
  String get securityLoginReveal => 'Otkrij';

  @override
  String get securityLoginHide => 'Sakrij';

  @override
  String get securityLoginPasswordSectionTitle => 'Lozinka';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Promijenite svoju lozinku kako biste zaštitili svoj račun';

  @override
  String get securityLoginCurrentPasswordLabel => 'Trenutna lozinka';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Zadnja promjena: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Zadnja promjena: Nikad';

  @override
  String get securityLoginNoPasswordSet => 'Lozinka nije postavljena';

  @override
  String get securityLoginChangePassword => 'Promijeni lozinku';

  @override
  String get securityLoginSetPassword => 'Postavi lozinku';

  @override
  String get passwordChangeTitle => 'Promijeni lozinku';

  @override
  String get passwordChangeIntroDescription =>
      'Poslat ćemo vam kod za provjeru na vašu e-adresu kako bismo potvrdili vaš identitet prije promjene lozinke.';

  @override
  String get passwordChangeStart => 'Pokreni';

  @override
  String get passwordChangeVerifyTitle => 'Potvrdite svoju e-poštu';

  @override
  String get passwordChangeVerifyDescription =>
      'Unesite verifikacijski kod poslan na vašu e-poštu.';

  @override
  String get passwordChangeVerificationCode => 'Kod za provjeru';

  @override
  String get passwordChangeVerify => 'Potvrdi';

  @override
  String get passwordChangeNewPasswordTitle => 'Postavi novu lozinku';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Unesite svoju novu zaporku u nastavku.';

  @override
  String get passwordChangeNewPassword => 'Nova lozinka';

  @override
  String get passwordChangeConfirmPassword => 'Potvrdite novu lozinku';

  @override
  String get passwordChangeSubmit => 'Promijeni lozinku';

  @override
  String get passwordChangeSuccess => 'Lozinka promijenjena';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Lozinke se ne podudaraju';

  @override
  String get passwordChangeInvalidCode => 'Nevažeći ili istekli kod';

  @override
  String get emailChangeTitle => 'Promijeni e-poštu';

  @override
  String get emailChangeIntroDescription =>
      'Poslat ćemo kodove za provjeru kako bismo potvrdili vaš identitet prije promjene adrese e-pošte.';

  @override
  String get emailChangeStart => 'Pokreni';

  @override
  String get emailChangeVerifyOriginalTitle => 'Potvrdi trenutnu e-poštu';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Unesite verifikacijski kod poslan na vašu trenutnu e-adresu.';

  @override
  String get emailChangeNewEmailTitle => 'Unesite novu e-adresu';

  @override
  String get emailChangeNewEmailDescription =>
      'Unesite novu e-adresu koju želite koristiti.';

  @override
  String get emailChangeNewEmailLabel => 'Nova e-pošta';

  @override
  String get emailChangeNewEmailSubmit => 'Pošalji kod za provjeru';

  @override
  String get emailChangeVerifyNewTitle => 'Potvrdi novu e-poštu';

  @override
  String get emailChangeVerifyNewDescription =>
      'Unesite verifikacijski kod poslan na vašu novu e-adresu.';

  @override
  String get emailChangeSuccess => 'E-pošta promijenjena';

  @override
  String get emailChangeInvalidCode => 'Nevažeći ili istekli kod';

  @override
  String get resend => 'Ponovno pošalji';

  @override
  String resendCountdown(int seconds) {
    return 'Ponovno pošalji (${seconds}s)';
  }

  @override
  String get verificationCode => 'Kod za provjeru';

  @override
  String get verify => 'Potvrdi';

  @override
  String get enable => 'Omogući';

  @override
  String get disable => 'Onemogući';

  @override
  String get delete => 'Izbriši';

  @override
  String get save => 'Spremi';

  @override
  String get securityTfaSectionTitle => 'Dvostruka provjera autentičnosti';

  @override
  String get securityTfaSectionDescription =>
      'Dodajte još jedan sloj sigurnosti svom računu';

  @override
  String get securityTfaAuthenticatorApp =>
      'Aplikacija za provjeru autentičnosti';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Dvostruka provjera autentičnosti je omogućena';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Upotrijebite aplikaciju za autentifikaciju koja generira kodove za dvostruku provjeru autentičnosti';

  @override
  String get securityTfaBackupCodes => 'Rezervni kodovi';

  @override
  String get securityTfaBackupCodesDescription =>
      'Pregledajte svoje rezervne kodove za oporavak računa i upravljajte njima';

  @override
  String get securityTfaViewCodes => 'Prikaži kodove';

  @override
  String get securityPasskeysSectionTitle => 'Pristupni ključevi';

  @override
  String get securityPasskeysSectionDescription =>
      'Koristite pristupne ključeve za prijavu bez lozinke i dvostruku provjeru autentičnosti';

  @override
  String get securityPasskeysRegistered => 'Registrirani pristupni ključevi';

  @override
  String get securityPasskeysNone => 'Nema registriranih prolaznih ključeva';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sigurnosna ključa',
      one: 'sigurnosni ključ',
    );
    return '$count $_temp0 registrirano (maks. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Dodaj pristupni ključ';

  @override
  String securityPasskeysAdded(String date) {
    return 'Dodano: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Zadnji put korišteno: $date';
  }

  @override
  String get securityPasskeysRename => 'Preimenuj';

  @override
  String get securityPasskeysDeleteTitle => 'Izbriši pristupni ključ';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Jeste li sigurni da želite izbrisati pristupni ključ \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'Imenujte pristupni ključ';

  @override
  String get securityPasskeyNameLabel => 'Naziv pristupnog ključa';

  @override
  String get securityPasskeyNameHint =>
      'npr. YubiKey, iPhone, poslovno računalo';

  @override
  String get securityClaimTitle => 'Sigurnosne značajke';

  @override
  String get securityClaimDescription =>
      'Preuzmite svoj račun za pristup sigurnosnim značajkama kao što su dvostruka provjera autentičnosti i pristupni ključevi.';

  @override
  String get securityVerifyEmailRequired =>
      'Morate potvrditi svoju e-adresu prije nego što možete postaviti dvofaktorsku provjeru autentičnosti ili pristupne ključeve.';

  @override
  String get totpEnableTitle =>
      'Postavite aplikaciju za provjeru autentičnosti';

  @override
  String get totpEnableDescription =>
      'Skenirajte QR kôd svojom aplikacijom za provjeru autentičnosti kako biste generirali kodove za dvofaktorsku provjeru autentičnosti.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Unesite 6-znamenkasti kod iz svoje aplikacije za provjeru autentičnosti';

  @override
  String get totpEnableSuccess => 'Dvoslojna autentifikacija je omogućena';

  @override
  String get totpDisableTitle => 'Ukloni aplikaciju za provjeru autentičnosti';

  @override
  String get totpDisableDescription =>
      'Unesite 6-znamenkasti kod iz svoje aplikacije za provjeru autentičnosti da biste onemogućili dvofaktorsku provjeru autentičnosti.';

  @override
  String get totpDisableSuccess =>
      'Dvostruka provjera autentičnosti onemogućena';

  @override
  String get backupCodesTitle => 'Rezervni kodovi';

  @override
  String get backupCodesWarning =>
      'Ako izgubite pristup svojoj aplikaciji za provjeru autentičnosti i nemate ove kodove, trajno ćete biti zaključani iz svog računa. Preuzmite ih ili ih kopirajte sada i pohranite ih na sigurno mjesto.';

  @override
  String get backupCodesCopy => 'Kopiraj';

  @override
  String get backupCodesCopied => 'Sigurnosni kodovi kopirani u međuspremnik';

  @override
  String get backupCodesAcknowledge =>
      'Preuzeo/la sam ili kopirao/la svoje sigurnosne kodove i pohranio/la ih na sigurno mjesto.';

  @override
  String get backupCodesDone => 'Gotovo';

  @override
  String get dangerZoneSectionTitle => 'Opasna zona';

  @override
  String get dangerZoneSectionDescription => 'Nepovratne i destruktivne radnje';

  @override
  String get dangerZoneDisableTitle => 'Deaktiviraj račun';

  @override
  String get dangerZoneDisableDescription =>
      'Privremeno deaktivirajte svoj račun. Možete ga kasnije ponovno aktivirati prijavom.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Izbrišite svoj račun i osobne podatke. Možete izbrisati i svoje poruke.';

  @override
  String get dangerZoneDeleteIntro =>
      'Vaš račun, profil i osobni podaci se brišu. Poruke koje ne izbrišete ostaju ondje gdje ste ih poslali, bez vašeg imena ili profila.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Izbriši i moje poruke';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Zajedno s vašim računom briše svaku poruku koju ste poslali u izravnim porukama, grupnim izravnim porukama i zajednicama.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Ako želite zadržati kopiju svojih podataka, najprije zatražite izvoz na stranici $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Izbriši za 14 dana';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Brisanje možete otkazati tako da se prijavite tijekom tih 14 dana.';

  @override
  String get dangerZoneDeleteSchedule => 'Zakaži brisanje';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Vaš se račun briše nakon razdoblja čekanja ove instance. Ako se prijavite prije toga, brisanje se otkazuje.';

  @override
  String get dangerZoneDeleteNow => 'Izbriši odmah';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Izbrisati račun odmah?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Vaš se račun odmah briše i ne može se vratiti.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Vašu pretplatu na Plutonium naplaćuje Apple. Brisanje računa ne otkazuje pretplatu, stoga je najprije otkažite u App Storeu.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Vašu pretplatu na Plutonium naplaćuje Google Play. Brisanje računa ne otkazuje pretplatu, stoga je najprije otkažite na Google Playu.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Onemogućavanje vašeg računa odjavit će vas sa svih sesija. Račun možete ponovno omogućiti u bilo kojem trenutku ponovnom prijavom.';

  @override
  String get dangerZoneDeleteTitle => 'Izbriši račun';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Nije moguće izbrisati račun';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Vlasnik ste ovih zajednica. Prije brisanja računa izbrišite svaku od njih ili je predajte drugom članu.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Dodirnite zajednicu kako biste otvorili njezine postavke. „Izbriši zajednicu“ nalazi se na dnu. Da biste je predali, otvorite „Članovi“, dodirnite člana, dodirnite tri točke na njegovu profilu i odaberite „Prijenos vlasništva“.';

  @override
  String get claimAccountTitle => 'Preuzmite svoj račun';

  @override
  String get claimAccountDescription =>
      'Preuzmite svoj račun dodavanjem e-pošte i lozinke. Poslat ćemo vam kod za provjeru kako bismo potvrdili vašu e-poštu prije dovršetka.';

  @override
  String get claimAccountEmailLabel => 'E-pošta';

  @override
  String get claimAccountPasswordLabel => 'Lozinka';

  @override
  String get claimAccountSendCode => 'Pošalji kod';

  @override
  String get claimAccountVerifyDescription =>
      'Unesite kod koji smo vam poslali e-poštom da biste je potvrdili. Vaša će lozinka biti postavljena nakon što se kod potvrdi.';

  @override
  String get claimAccountSuccess => 'Račun uspješno preuzet';

  @override
  String get genericError => 'Dogodila se pogreška';

  @override
  String get networkErrorMessage =>
      'Nešto je pošlo po zlu. Molimo pokušajte ponovno.';

  @override
  String get invalidCode => 'Neispravan kod';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count godine',
      one: 'prije 1 godine',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count mjeseci',
      one: 'prije 1 mjeseca',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count dana',
      one: 'prije 1 dan',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count sata',
      one: 'prije 1 sata',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count minute',
      one: 'prije 1 minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count tjedna',
      one: 'prije tjedan dana',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count minuta',
      one: 'za 1 minutu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count sata',
      one: 'za 1 sat',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count dana',
      one: 'za 1 dan',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count tjedna',
      one: 'za 1 tjedan',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count mjeseci',
      one: 'za 1 mjesec',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count godina',
      one: 'za 1 godinu',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'upravo sada';

  @override
  String get authorizedAppsTitle => 'Autorizirane aplikacije';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Ovim su aplikacijama odobren pristup vašem $productName računu.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Nema autoriziranih aplikacija';

  @override
  String get authorizedAppsEmptyDescription =>
      'Niste ovlastili nijednu aplikaciju za pristup svojem računu.';

  @override
  String get authorizedAppsLoadError =>
      'Učitavanje autoriziranih aplikacija nije uspjelo';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorizirano $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Dopuštenja odobrena';

  @override
  String get authorizedAppsRevoke => 'Opozovi';

  @override
  String get authorizedAppsRevokeTitle => 'Oduzmi pristup aplikaciji';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Jeste li sigurni da želite opozvati pristup za $appName? Ova aplikacija više neće imati pristup vašem računu.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Pristupite osnovnim informacijama profila (korisničko ime, avatar itd.)';

  @override
  String get authorizedAppsScopeEmail => 'Prikaži svoju adresu e-pošte';

  @override
  String get authorizedAppsScopeGuilds => 'Pregledajte zajednice čiji ste član';

  @override
  String get authorizedAppsScopeConnections => 'Pregled povezanih računa';

  @override
  String get authorizedAppsScopeBot =>
      'Dodajte bota zajednici s traženim dopuštenjima';

  @override
  String get authorizedAppsScopeAdmin => 'Pristupite administrativnim točkama';

  @override
  String get applicationsTitle => 'Aplikacije';

  @override
  String get applicationsCreate => 'Stvori aplikaciju';

  @override
  String get applicationsCreateSubmit => 'Stvori';

  @override
  String get applicationsCreateClaimTooltip =>
      'Preuzmite svoj račun za izradu aplikacija.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Pročitajte dokumentaciju ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nije moguće učitati aplikacije';

  @override
  String get applicationsLoadErrorDescription =>
      'Provjerite vezu i pokušajte ponovno.';

  @override
  String get applicationsEmptyTitle => 'Još nema aplikacija';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Izradite svoju prvu aplikaciju kako biste počeli koristiti $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Stvoreno $date';
  }

  @override
  String get applicationsName => 'Naziv aplikacije';

  @override
  String get applicationsNameHint => 'Moja aplikacija';

  @override
  String get applicationsNameRequired => 'Naziv aplikacije je obavezan';

  @override
  String get applicationsBackToList => 'Natrag na popis';

  @override
  String get applicationsDetailLoadError =>
      'Nije moguće učitati ovu aplikaciju';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Pokušajte ponovno ili se vratite na popis aplikacija.';

  @override
  String get applicationsId => 'ID aplikacije';

  @override
  String get applicationsCopyId => 'Kopiraj ID';

  @override
  String get applicationsSecretsTitle => 'Tajne i tokeni';

  @override
  String get applicationsSecretsDescription =>
      'Čuvajte ih na sigurnom. Ponovno generiranje prekinut će postojeće integracije.';

  @override
  String get applicationsClientSecret => 'Klijentska tajna';

  @override
  String get applicationsBotToken => 'Token bota';

  @override
  String get applicationsRegenerate => 'Ponovno generiraj';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Ponovno generirati klijentsku tajnu?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Ponovno generirati token bota?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Ponovno generiranje poništit će trenutačnu tajnu. Ažurirajte sav kôd koji koristi staru vrijednost.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Ponovno generiranje poništit će trenutačni token. Ažurirajte sav kôd koji koristi staru vrijednost.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klijentska tajna je ponovno generirana. Ažurirajte sav kod koji koristi staru tajnu.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bota je ponovno generiran. Ažurirajte sav kod koji koristi stari token.';

  @override
  String get applicationsRegenerateFailed =>
      'Nije moguće ponovno generirati tajnu';

  @override
  String get applicationsInfoTitle => 'Informacije o aplikaciji';

  @override
  String get applicationsInfoDescription =>
      'Osnovne postavke i dopušteni URI-ji za preusmjeravanje.';

  @override
  String get applicationsPublicBot => 'Javni bot';

  @override
  String get applicationsPublicBotDescription =>
      'Dopusti bilo kome da pozove ovog bota u svoje zajednice.';

  @override
  String get applicationsRequireCodeGrant => 'Zahtijevaj OAuth2 dodjelu koda';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Zahtijeva URI za preusmjeravanje i autorizacijski kod prilikom pozivanja ovog bota.';

  @override
  String get applicationsRedirectUris => 'URI-ji za preusmjeravanje';

  @override
  String get applicationsAddRedirect => 'Dodaj preusmjeravanje';

  @override
  String get applicationsDeleteRedirect => 'Izbriši URI za preusmjeravanje';

  @override
  String get applicationsBotProfileTitle => 'Profil bota';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, oznaka i detalji bogatog profila za vašeg bota.';

  @override
  String get applicationsBotAvatar => 'Avatar bota';

  @override
  String get applicationsUsernameRequired => 'Korisničko ime je obavezno';

  @override
  String get applicationsUsernameTooLong =>
      'Korisničko ime mora imati najviše 32 znaka';

  @override
  String get applicationsUsernameInvalid =>
      'Korisničko ime može sadržavati samo slova, brojeve i podvlake';

  @override
  String get applicationsBotUsername => 'Korisničko ime bota';

  @override
  String get applicationsDiscriminator => 'Diskriminator';

  @override
  String get applicationsBotBio => 'Opis bota';

  @override
  String get applicationsBotBioHint =>
      'Koristan bot koji radi nevjerojatne stvari!';

  @override
  String get applicationsNoBotBanner => 'Nema naslovne slike bota';

  @override
  String get applicationsFriendlyBot => 'Prijateljski bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Dopusti korisnicima slanje zahtjeva za prijateljstvo ovom botu radi ručnog odobrenja.';

  @override
  String get applicationsManualFriendApproval =>
      'Zahtijevaj ručno odobravanje zahtjeva za prijateljstvo';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Zahtjevi za prijateljstvo ovom botu zahtijevaju ručno odobrenje.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 alat za izradu URL-ova';

  @override
  String get applicationsOauthBuilderDescription =>
      'Izradite URL za autorizaciju s opsezima i dopuštenjima.';

  @override
  String get applicationsScopes => 'Opsezi';

  @override
  String get applicationsRedirectUri => 'URI za preusmjeravanje';

  @override
  String get applicationsSelectRedirectUri =>
      'Odaberite URI za preusmjeravanje';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI za preusmjeravanje je obavezan jer ovaj bot zahtijeva OAuth2 dodjelu koda.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI za preusmjeravanje je obavezan kada se ne koristi samo opseg bota.';

  @override
  String get applicationsBotPermissions => 'Dopuštenja bota';

  @override
  String get applicationsAuthorizeUrl => 'URL za autorizaciju';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Odaberite opsege (i URI za preusmjeravanje ako je potrebno)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopiraj URL za autorizaciju';

  @override
  String get applicationsCopiedUrl => 'URL kopiran u međuspremnik';

  @override
  String get applicationsDangerTitle => 'Opasna zona';

  @override
  String get applicationsDangerSubtitle =>
      'Ovo se ne može poništiti. Uklanjanjem aplikacije briše se i njezin bot.';

  @override
  String get applicationsDangerHelper =>
      'Nakon brisanja, aplikacija i njezine vjerodajnice trajno se uklanjaju.';

  @override
  String get applicationsDelete => 'Izbriši aplikaciju';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Jeste li sigurni da želite izbrisati $name? Ova se radnja ne može poništiti. Svi povezani podaci, uključujući korisnika bota, bit će trajno izbrisani.';
  }

  @override
  String get applicationsDeleteFailed => 'Nije moguće izbrisati aplikaciju';

  @override
  String get applicationsUpdated => 'Aplikacija je uspješno ažurirana';

  @override
  String get applicationsNoChanges => 'Nema promjena za spremanje';

  @override
  String get applicationsSearchBots => 'Aplikacije i botovi';

  @override
  String get applicationsSearchBotsDescription =>
      'Stvarajte aplikacije i botove za svoj račun i upravljajte njima';

  @override
  String get applicationsSearchInfoDescription =>
      'Uredite osnove aplikacije i URI-je za preusmjeravanje';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Uredite botov avatar, oznaku, opis, natpis i ponašanje zahtjeva za prijateljstvo';

  @override
  String get applicationsSearchOauthDescription =>
      'Izradite URL za autorizaciju s opsezima, preusmjeravanjima i dopuštenjima bota';

  @override
  String get applicationsSearchSecretsDescription =>
      'Pregledajte i ponovno generirajte tajne klijenta i tokene botova';

  @override
  String get applicationsSearchBotsKeyword => 'Botovi';

  @override
  String get applicationsSearchDocumentation => 'Dokumentacija';

  @override
  String get blockedUsersTitle => 'Blokirani korisnici';

  @override
  String get blockedUsersDescription =>
      'Blokirani korisnici ne mogu vam slati zahtjeve za prijateljstvo niti vam izravno slati poruke.';

  @override
  String get blockedUsersEmptyTitle => 'Nema blokiranih korisnika';

  @override
  String get blockedUsersEmptyDescription => 'Još nikoga niste blokirali.';

  @override
  String get blockedUsersLoadError =>
      'Nije uspjelo učitavanje blokiranih korisnika';

  @override
  String get blockedUsersUnblock => 'Deblokiraj';

  @override
  String get blockedUsersUnblockTitle => 'Deblokiraj korisnika';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Jeste li sigurni da želite deblokirati $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopiraj korisničko ime';

  @override
  String get blockedUsersCopyId => 'Kopiraj korisnički ID';

  @override
  String get userProfileLoadError => 'Nije moguće učitati profil';

  @override
  String get userProfileLoading => 'Učitavanje profila';

  @override
  String get userProfileRetry => 'Pokušaj ponovno';

  @override
  String get userProfileMessage => 'Poruka';

  @override
  String get userProfileVoiceCall => 'Glasovni poziv';

  @override
  String get userProfileVideoCall => 'Videopoziv';

  @override
  String get userProfileEditProfile => 'Uredi profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Osoblje ${productName}a';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Tim zajednice $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partner ${productName}a';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Lovac na bugove ${productName}a';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Pretplatnik na $premiumProductFullName od $date';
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
    return '$productName Vizionar od $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID vizionara #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Zajednički prijatelji ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Zajedničke zajednice ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Zajednički prijatelji';

  @override
  String get userProfileMutualCommunitiesTitle => 'Zajedničke zajednice';

  @override
  String get userProfileNoMutualFriends => 'Nema zajedničkih prijatelja.';

  @override
  String get userProfileNoMutualCommunities => 'Nema zajedničkih zajednica.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Nadimak: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Otvori izravnu poruku';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Blokirali ste korisnika $username. Nećete moći slati poruke dok ga ne deblokirate.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Deblokiraj';

  @override
  String get userProfileOpenDm => 'Otvori izravnu poruku';

  @override
  String get userProfileNoteTitle => 'Bilješka';

  @override
  String get userProfileNoteVisibility => '(vidljivo samo vama)';

  @override
  String get userProfileNoteSave => 'Spremi';

  @override
  String get userProfileNoteDelete => 'Izbriši';

  @override
  String get userProfileMemberSince => 'Član od';

  @override
  String get userProfileAboutMe => 'O meni';

  @override
  String get userProfileRoles => 'Uloge';

  @override
  String get memberRoleAdd => 'Dodaj ulogu';

  @override
  String memberRoleRemove(String roleName) {
    return 'Ukloni ulogu $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Ovaj korisnik nema uloge u ovoj zajednici.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Još nema uloga. Dodajte uloge u $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Nema dostupnih uloga';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'U ovoj zajednici trenutno nema uloga za dodjelu, ali možete stvoriti novu ulogu u $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Postavke zajednice';

  @override
  String get guildSettingsRolesTab => 'Uloge';

  @override
  String get memberRolesConfirmOk => 'U redu';

  @override
  String get userProfileLocalTime => 'Lokalno vrijeme';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokalno vrijeme profila';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Postavite svoju vremensku zonu jednom kako bi $productName mogao ažurno pratiti vaš UTC pomak kada se mijenja ljetno računanje vremena. Ostali korisnici mogu vidjeti samo vaš UTC pomak, a ne točan identifikator vaše vremenske zone.';
  }

  @override
  String get profileLocalTimeEditButton => 'Uredi lokalno vrijeme profila';

  @override
  String get profileLocalTimeTimezoneLabel => 'Vremenska zona';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Odaberite vremensku zonu koju $productName koristi za izračun vaše UTC razlike kako bi se prikazalo lokalno vrijeme u vašem profilu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Pretražite vremenske zone';

  @override
  String get profileLocalTimeNotSet => 'Nije postavljeno';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Ostali korisnici mogu vidjeti samo vaš trenutni UTC pomak kada odaberete da dijelite lokalno vrijeme profila. Oni ne vide vaš točan identifikator vremenske zone, kao što je $timezoneIdentifierExample. $productName pohranjuje taj identifikator samo kako bi se pomak automatski ažurirao kada dođe do promjene ljetnog vremena.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Svi';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Dopusti svima koji mogu vidjeti vaš cijeli profil da vide vaše lokalno vrijeme';

  @override
  String get profileLocalTimePrivacyFriends => 'Prijatelji';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Dopusti prijateljima da vide vaše lokalno vrijeme';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Članovi zajednice';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Dopusti članovima zajednica u kojima ste da vide vaše lokalno vrijeme';

  @override
  String get userProfileSameTimeAsYou => 'Isto vrijeme kao i vi';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration ispred vas';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration iza vas';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sata',
      one: '1 sat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '1 minuta',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sata',
      one: '1 sat',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '1 minutu',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopiraj korisničko ime';

  @override
  String get userProfileCopyUserId => 'Kopiraj korisnički ID';

  @override
  String get userProfileViewMainProfile => 'Prikaži glavni profil';

  @override
  String get userProfileViewCommunityProfile => 'Prikaži profil zajednice';

  @override
  String get userProfileBlockUser => 'Blokiraj korisnika';

  @override
  String get userProfileUnblockUser => 'Deblokiraj korisnika';

  @override
  String get userProfileRemoveFriend => 'Ukloni prijatelja';

  @override
  String get userProfileBlockConfirmTitle => 'Blokiraj korisnika';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Jesi li siguran da želiš blokirati korisnika $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Deblokiraj korisnika';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Jesi li siguran da želiš deblokirati $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Ukloni prijatelja';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Jesi li siguran da želiš ukloniti $username kao prijatelja?';
  }

  @override
  String get userProfileFailedSaveNote => 'Neuspješno spremanje bilješke';

  @override
  String get userProfileChangeNickname => 'Promijeni nadimak';

  @override
  String get userProfileKick => 'Izbaci';

  @override
  String get userProfileBan => 'Zabrani';

  @override
  String get userProfileTimeout => 'Vremensko ograničenje';

  @override
  String get userProfileRemoveTimeout => 'Ukloni vremensko ograničenje';

  @override
  String get userProfileTransferOwnership => 'Prijenos vlasništva';

  @override
  String get userProfileReportMessage => 'Prijavi poruku';

  @override
  String get userProfileReportUserProfile => 'Prijavi profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Izbaciti $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Jesi li siguran da želiš izbaciti $username? Mogu se ponovno pridružiti s novim pozivom.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle =>
      'Ukloniti vremensko ograničenje?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Uklanjanje vremenskog ograničenja omogućit će $username ponovno slanje poruka, reagiranje i pridruživanje glasovnim kanalima.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Prenijeti vlasništvo?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Želite prenijeti vlasništvo nad ovom zajednicom na $username? Ovo je nepovratno i izgubit ćete sve vlasničke privilegije.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Zabrani $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Trajanje zabrane';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Prilagođeno trajanje (sekunde)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Bilo koja vrijednost od $min do $max sekundi';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Izbriši povijest poruka';

  @override
  String get userProfileBanDeleteNone => 'Ne briši ništa';

  @override
  String get userProfileBanDelete24h => 'Prethodna 24 sata';

  @override
  String get userProfileBanDelete7d => 'Prethodnih 7 dana';

  @override
  String get userProfileBanReasonLabel => 'Razlog (neobavezno)';

  @override
  String get userProfileBanReasonHint => 'Unesite razlog zabrane';

  @override
  String get userProfileBanSubmit => 'Zabrani pristup članu';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Istekni $username';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Trajanje vremenskog ograničenja';

  @override
  String get userProfileTimeoutSubmit => 'Ograniči člana';

  @override
  String get userProfileNicknameLabel => 'Nadimak';

  @override
  String get userProfileNicknameHint => 'Unesite nadimak';

  @override
  String get userProfileNicknameSave => 'Spremi';

  @override
  String userProfileKickSuccess(String username) {
    return 'Izbacili smo $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Zabranili smo korisniku $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Uklonili smo $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Uklonjen je vremenski rok za $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Nadimak ažuriran';

  @override
  String get userProfileTransferSuccess => 'Vlasništvo preneseno';

  @override
  String get durationPermanent => 'Trajno';

  @override
  String get duration60Seconds => '60 sekundi';

  @override
  String get duration5Minutes => '5 minuta';

  @override
  String get duration10Minutes => '10 minuta';

  @override
  String get duration1Hour => '1 sat';

  @override
  String get duration12Hours => '12 sati';

  @override
  String get duration1Day => '1 dan';

  @override
  String get duration3Days => '3 dana';

  @override
  String get duration5Days => '5 dana';

  @override
  String get duration1Week => '1 tjedan';

  @override
  String get duration2Weeks => '2 tjedna';

  @override
  String get duration1Month => '1 mjesec';

  @override
  String get durationCustom => 'Prilagođeno…';

  @override
  String typingIndicatorOne(String name) {
    return '$name piše...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 i $name2 tipkaju...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 i $name3 tipkaju...';
  }

  @override
  String get typingIndicatorMultiple => 'Nekoliko ljudi piše...';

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
  String get typingIndicatorHandful => 'Nekoliko tipkača se okuplja...';

  @override
  String get typingIndicatorSymphony => 'Simfonija tipkanja je u tijeku...';

  @override
  String get typingIndicatorFiesta => 'Ovdje je prava tipkačka fešta';

  @override
  String get typingIndicatorApocalypse => 'Uf, tipka se kao ludo';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Drago nam je što si ovdje, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Dobro došli, $username! Osjećajte se kao kod kuće.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Pozdrav, $username! Lijepo je što ste s nama.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Pozdrav, $username! Pridruži se kad god budeš spreman.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hej $username, drago nam je što te vidimo!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Bok, $username! Nadamo se da ćeš uživati.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hej, $username, dobrodošao/la!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Super što si tu, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Dobro nam došli, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Dobro došli, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Dobro došli, $username! Drago nam je što ste ovdje.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Dobro došli, $username! Nadamo se da ćete uživati ovdje.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Dobro došli, $username! Vaš sljedeći razgovor počinje ovdje.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Dobro došli, $username. Drago nam je što ste nam se pridružili.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Lijepo te vidjeti, $username! Slobodno uđi.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Tu ste, $username! Drago nam je što ste s nama.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Stigli ste, $username! Počnimo.';
  }

  @override
  String get relativeTimeShortNow => 'sad';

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
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
      one: '1 d',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mj.',
      one: '1 mj.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count g.',
      one: '1 g.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Moji uređaji';

  @override
  String get linkedDevicesDescription =>
      'Pogledajte sve uređaje na kojima je trenutno prijavljen vaš račun. Opozovite sve sesije koje ne prepoznajete.';

  @override
  String get linkedDevicesCurrentDevice => 'Trenutni uređaj';

  @override
  String get linkedDevicesOtherDevices => 'Ostali uređaji';

  @override
  String get linkedDevicesEnterSelection => 'Uđi u način odabira';

  @override
  String get linkedDevicesExitSelection => 'Izađi iz načina odabira';

  @override
  String get linkedDevicesSelectAll => 'Odaberi sve';

  @override
  String get linkedDevicesClearSelection => 'Poništi odabir';

  @override
  String get linkedDevicesRevokeTooltip => 'Opozovi uređaj';

  @override
  String get linkedDevicesSignOutAll => 'Odjavi sve ostale uređaje';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odjavi $count uređaja',
      one: 'Odjavi 1 uređaj',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uređaja',
      one: '1 uređaja',
    );
    return 'Odjava s $_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => 'Odjavi sve ostale uređaje';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ovo će odjaviti odabrane uređaje s vašeg računa. Morat ćete se ponovno prijaviti na tim uređajima.',
      one:
          'Ovo će odjaviti odabrani uređaj s vašeg računa. Morat ćete se ponovno prijaviti na tom uređaju.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Ovo će odjaviti odabrane uređaje s vašeg računa. Na tim uređajima morat ćete se ponovno prijaviti.';

  @override
  String get linkedDevicesSignOutConfirm => 'Nastavi';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Morat ćete se ponovno prijaviti na svim odjavljenim uređajima';

  @override
  String get linkedDevicesLoadErrorTitle => 'Mrežna pogreška';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Imamo problema s povezivanjem s kontinuumom prostor-vrijeme. Provjerite svoju vezu i pokušajte ponovno.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uređaji su opozvani',
      one: 'Uređaj je opozvan',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nismo se mogli odjaviti. Pokušajte ponovno.';

  @override
  String get linkedDevicesUnknownOs => 'Nepoznat OS';

  @override
  String get linkedDevicesUnknownPlatform => 'Nepoznata platforma';

  @override
  String get linkedDevicesViewDetails => 'Prikaži detalje';

  @override
  String get linkedDevicesDetailsTitle => 'Detalji uređaja';

  @override
  String get linkedDevicesDetailsDevice => 'Uređaj';

  @override
  String get linkedDevicesDetailsClient => 'Klijent';

  @override
  String get linkedDevicesDetailsLocation => 'Lokacija';

  @override
  String get linkedDevicesDetailsIp => 'IP adresa';

  @override
  String get linkedDevicesDetailsLastUsed => 'Posljednja upotreba';

  @override
  String get linkedDevicesCurrentSession => 'Trenutna sesija';

  @override
  String get linkedDevicesUnknown => 'Nepoznato';

  @override
  String get slowmodeStatusEnabled => 'Usporeni način rada je omogućen';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Usporeni način rada je aktivan ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Usporeni način rada je postavljen na $durationLabel, ali ste izuzeti.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Usporeni način rada je postavljen na $durationLabel. Pričekajte prije nego što pošaljete drugu poruku.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Usporeni način rada je postavljen na $durationLabel za ovaj kanal.';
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
      'Ne možete slati poruke u ovom kanalu.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Sustavne obavijesti osoblja ${productName}a. Ovdje ne možete odgovoriti.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Slanje poruka privremeno je pauzirano u ovoj zajednici.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Imate vremensko ograničenje. Slanje poruka, reagiranje i pridruživanje glasovnim kanalima pauzirani su dok vremensko ograničenje ne istekne.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Morate preuzeti svoj račun da biste slali poruke u ovoj zajednici.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Morate potvrditi svoju e-poštu da biste slali poruke u ovoj zajednici.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Vaš je račun prenov da biste slali poruke u ovoj zajednici.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Niste dovoljno dugo član ove zajednice da biste slali poruke.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Potvrdite e-poštu';

  @override
  String get accountLimitedNotice =>
      'Slanje poruka na vašem računu je pauzirano. Pogledajte e-poštu: dovoljan je jedan brzi korak za nastavak.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Moj SMS nije prošao';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Pošaljite e-poruku na $supportEmail i netko iz tima pregledat će vaš račun. Možete i odgovoriti na e-poruku koju smo vam poslali.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Država u kojoj se nalazite';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopiraj podatke';

  @override
  String get messagingPausedHelpEmailSupport => 'Pišite podršci';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID računa: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Korisničko ime: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Račun stvoren: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Država: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Te datoteke su prevelike za slanje zajedno';

  @override
  String get chatAttachmentDropToUpload => 'Ispusti datoteke za prijenos';

  @override
  String get chatAttachmentDropToSend => 'Ispusti datoteke za slanje';

  @override
  String get voiceMessageTitle => 'Glasovna poruka';

  @override
  String get voiceMessageHoldHint =>
      'Drži za snimanje. Povuci u smeće za brisanje, klizni prema gore za zaključavanje ili pusti za slanje.';

  @override
  String get voiceMessageDiscard => 'Odbaci glasovnu poruku';

  @override
  String get voiceMessageSend => 'Pošalji glasovnu poruku';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nije moguće započeti snimanje. Omogućite pristup mikrofonu.';

  @override
  String get voiceMessageMicInUse =>
      'Napusti glasovni poziv da snimiš glasovnu poruku.';

  @override
  String get voiceMessageRecordingFailed =>
      'Snimanje nije uspjelo. Pokušajte ponovno.';

  @override
  String get voiceMessageSendFailed =>
      'Slanje glasovne poruke nije uspjelo. Pokušajte ponovno.';

  @override
  String get voiceMessagePlay => 'Reproduciraj';

  @override
  String get voiceMessagePause => 'Pauziraj';

  @override
  String get voiceMessageSeekForward => 'Pomakni unaprijed';

  @override
  String get voiceMessageSeekBackward => 'Pomakni unatrag';

  @override
  String get chatAttachmentEditTitle => 'Uredi privitak';

  @override
  String get chatAttachmentFilenameLabel => 'Naziv datoteke';

  @override
  String get chatAttachmentDescriptionLabel => 'Opis';

  @override
  String get chatAttachmentDescriptionHint => 'Neobavezni alt tekst';

  @override
  String get chatAttachmentSpoilerLabel => 'Označi kao spojler';

  @override
  String get chatAttachmentRemove => 'Ukloni privitak';

  @override
  String get chatAttachmentDownload => 'Preuzmi';

  @override
  String get chatAttachmentDownloadedToast => 'Spremljeno u fotografije';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nije moguće preuzeti privitak';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName treba pristup vašoj biblioteci fotografija da bi spremio ovaj privitak.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Privitak je istekao';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prikaži ($count redaka)',
      one: 'Prikaži ($count redak)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saži ($count redaka)',
      one: 'Saži ($count redak)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prikaži ($count redaka)',
      one: 'Prikaži ($count redak)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saži ($count redaka)',
      one: 'Saži ($count redak)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (preostalo $count linija)',
      one: '... (preostala $count linija)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (preostalo je $count redaka)',
      one: '... (preostao je $count redak)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Prikaži cijelu datoteku';

  @override
  String get chatTextualPreviewChangeLanguage => 'Promijeni jezik';

  @override
  String get chatTextualPreviewSearchLanguage => 'Pretraži jezik…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Isticanje sintakse';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Nema rezultata';

  @override
  String get chatTextualPreviewMoreOptions => 'Više opcija';

  @override
  String get chatTextualPreviewWrapText => 'Prelomi tekst';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Datoteka je prevelika za pretpregled (ograničenje $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Nije moguće učitati pretpregled.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Običan tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiraj';

  @override
  String get chatAttachmentSourceGallery => 'Galerija';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Pregledaj datoteke';

  @override
  String get chatAttachmentSpoiler => 'Spojler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOJLER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Otkrij spojler';

  @override
  String get matureMediaRevealButton => 'Otkrij';

  @override
  String get matureMediaRevealLabel => 'Otkrij osjetljivi medijski sadržaj';

  @override
  String get matureMediaAppLockedLabel =>
      'Osjetljivi medijski sadržaj skriven je na iPhoneu i iPadu.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Osjetljivi medijski sadržaj skriven je za vaš račun.';

  @override
  String get matureContentTitle => 'Sadržaj za odrasle';

  @override
  String get matureCommunityTitle => 'Zajednica za odrasle';

  @override
  String get matureCategoryTitle => 'Kategorija za odrasle';

  @override
  String get matureChannelTitle => 'Kanal za odrasle';

  @override
  String get communityContentWarningTitle => 'Upozorenje o sadržaju zajednice';

  @override
  String get categoryContentWarningTitle => 'Upozorenje o sadržaju kategorije';

  @override
  String get channelContentWarningTitle => 'Upozorenje o sadržaju kanala';

  @override
  String get defaultContentWarningBody => 'Ovo sadrži osjetljiv sadržaj.';

  @override
  String get matureCommunityBody =>
      'Ova je zajednica označena kao sadržaj za odrasle i može sadržavati materijal koji možda nije prikladan za neke korisnike.';

  @override
  String get matureCategoryBody =>
      'Ova je kategorija označena kao sadržaj za odrasle i može sadržavati materijal koji možda nije prikladan za neke korisnike.';

  @override
  String get matureChannelBody =>
      'Ovaj je kanal označen kao sadržaj za odrasle i može sadržavati materijal koji možda nije prikladan za neke korisnike.';

  @override
  String get matureVoiceChannelBody =>
      'Ovaj je glasovni kanal označen kao sadržaj za odrasle i može sadržavati materijal koji možda nije prikladan za neke korisnike.';

  @override
  String get matureLinkChannelBody =>
      'Ovaj kanal s poveznicama označen je kao sadržaj za odrasle i može otvoriti materijal koji možda nije prikladan za neke korisnike.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ova zajednica za odrasle nije dostupna vašem računu.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ova kategorija za odrasle nije dostupna vašem računu.';

  @override
  String get matureChannelUnavailableBody =>
      'Ovaj kanal za odrasle nije dostupan vašem računu.';

  @override
  String get matureContentAppLockedBody =>
      'Sadržaj 18+ isključen je na iPhoneu i iPadu. Da biste ovdje gledali zajednice i kanale označene kao 18+, otvorite Fluxer na webu ili na računalu, idite na „Privatnost“ u postavkama i uključite „Dopusti sadržaj 18+ na iPhoneu i iPadu“.';

  @override
  String get matureMessageHiddenPreview => 'Poruka u kanalu 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer nije dostupan na ovom računu';

  @override
  String get ageRangeUnderMinimumBody =>
      'Dobni raspon koji dijeli vaš Apple Account je ispod 13 godina. Fluxer je namijenjen samo osobama od 13 i više godina.';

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
  String get matureContentProceedButton => 'Nastavi';

  @override
  String get matureContentUnderstandButton => 'Razumijem';

  @override
  String get matureContentOpenLinkButton => 'Otvori poveznicu';

  @override
  String get sensitiveContentFriendDmLabel => 'Izravne poruke od prijatelja';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Izravne poruke od drugih';

  @override
  String get sensitiveContentGuildLabel => 'Poruke u kanalima zajednice';

  @override
  String get sensitiveContentFilterShow => 'Prikaži';

  @override
  String get sensitiveContentFilterBlur => 'Zamućenje';

  @override
  String get sensitiveContentFilterBlock => 'Blokiraj';

  @override
  String get sensitiveContentResetButton => 'Poništi';

  @override
  String get sensitiveContentSaveButton => 'Spremi';

  @override
  String get sensitiveContentAppLockedHint =>
      'Da biste ovdje odabrali „Prikaži“, otvorite Fluxer na webu ili na računalu, idite na „Privatnost“ u postavkama i uključite „Dopusti sadržaj 18+ na iPhoneu i iPadu“.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count datoteka',
      one: '1 datoteka',
    );
    return 'Prenosi se $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Istječe $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Istječe između $start i $end';
  }

  @override
  String get connectionsTitle => 'Povezani računi';

  @override
  String connectionsDescription(String productName) {
    return 'Povežite vanjske račune i domene s profilom vašeg $productName. Potvrđene veze prikazat će se na vašem profilu kako bi ih drugi mogli vidjeti.';
  }

  @override
  String get connectionsEmptyTitle => 'Još nema povezanih računa';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Povežite svoj Bluesky račun ili potvrdite vlasništvo nad domenom da biste ih prikazali na svom profilu.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Potvrdite vlasništvo nad domenom da biste je prikazali na svom profilu.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domena';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Dodaj Bluesky vezu';

  @override
  String get connectionsAddDomainAriaLabel => 'Dodaj vezu domene';

  @override
  String get connectionEdit => 'Uredi';

  @override
  String get connectionRemove => 'Ukloni';

  @override
  String get connectionVerifiedLabel => 'Ova je veza potvrđena.';

  @override
  String get connectionUnverifiedLabel => 'Ova veza nije potvrđena.';

  @override
  String get connectionAddTitle => 'Dodaj vezu';

  @override
  String get connectionTypeLabel => 'Vrsta veze';

  @override
  String get connectionHandleLabel => 'Korisničko ime';

  @override
  String get connectionDomainLabel => 'Domena';

  @override
  String get connectionHandlePlaceholder => 'korisnickoime.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'primjer.com';

  @override
  String get connectionAlreadyExists => 'Već imate ovu vezu.';

  @override
  String get connectionConnectBluesky => 'Poveži s Blueskyjem';

  @override
  String get connectionContinue => 'Nastavi';

  @override
  String get connectionVerifyTitle => 'Potvrdi vezu';

  @override
  String get connectionVerifyInstructions =>
      'Upotrijebite zapis u nastavku kako biste dokazali vlasništvo nad domenom.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT zapis';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Vrijednost';

  @override
  String get connectionCopyHost => 'Kopiraj host';

  @override
  String get connectionCopyValue => 'Kopiraj vrijednost';

  @override
  String get connectionCopied => 'Kopirano!';

  @override
  String get connectionTokenFileTitle => 'Posluži datoteku tokena';

  @override
  String get connectionTokenFileDescription =>
      'Preuzmite **fluxer-verification** i stavite ga u svoju mapu **.well-known** kako bismo mogli potvrditi domenu.';

  @override
  String get connectionTokenFileDownload => 'Preuzmi fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Datoteka sadrži token za provjeru koji ćemo preuzeti s **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Spremi fluxer-verifikaciju';

  @override
  String get connectionVerifyButton => 'Potvrdi';

  @override
  String get connectionBack => 'Natrag';

  @override
  String get connectionEditTitle => 'Uredi vezu';

  @override
  String get connectionEditDescription =>
      'Odaberite tko može vidjeti ovu vezu na vašem profilu.';

  @override
  String get connectionVisibilityEveryone => 'Svi';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Dopusti svima da vide ovu vezu na vašem profilu';

  @override
  String get connectionVisibilityFriends => 'Prijatelji';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Dopusti prijateljima da vide ovu vezu';

  @override
  String get connectionVisibilityCommunityMembers => 'Članovi zajednice';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Dopusti članovima zajednica u kojima ste da vide ovu vezu';

  @override
  String get connectionRemoveTitle => 'Ukloni vezu';

  @override
  String get connectionRemoveDescription =>
      'Jeste li sigurni da želite ukloniti ovu vezu? Ova se radnja ne može poništiti.';

  @override
  String get connectionRemoveConfirm => 'Ukloni';

  @override
  String get connectionsLoadError => 'Nije uspjelo učitavanje veza';

  @override
  String get connectionsReorderError => 'Nije uspjelo ažuriranje redoslijeda';

  @override
  String get connectionInitiateFailed =>
      'Nismo mogli pokrenuti provjeru. Pokušajte ponovno.';

  @override
  String get connectionVerifyFailed =>
      'Nismo mogli potvrditi. Provjerite svoj DNS zapis i pokušajte ponovno.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nismo mogli pokrenuti autorizaciju za Bluesky.';

  @override
  String get connectionUpdateFailed => 'Nije moguće ažurirati vezu';

  @override
  String get connectionRemoveFailed => 'Nije moguće ukloniti vezu';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verifikacija spremljena';

  @override
  String get connectionTokenSaveFailedToast =>
      'Datoteka se nije mogla spremiti';

  @override
  String get connectionEnterHandle => 'Unesite Bluesky korisničko ime.';

  @override
  String get connectionEnterDomain => 'Unesite domenu.';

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
      'Odaberite izgled sustava ili tamni, ugljeni ili svijetli izgled.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Visoki dinamički raspon';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontrolirajte kako se HDR slike prikazuju na monitorima koji podržavaju HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Puni dinamički raspon';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Prikaz HDR slika uz punu svjetlinu i raspon boja.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardni raspon';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Preslikavanje HDR slika na standardni raspon, smanjujući vršnu svjetlinu.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Način prikaza visokog dinamičkog raspona';

  @override
  String get lookAndFeelThemeDark => 'Tamna tema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tamna (naslijeđena) tema';

  @override
  String get lookAndFeelThemeCoal => 'Ugljena tema';

  @override
  String get lookAndFeelThemeLight => 'Svijetla tema';

  @override
  String get lookAndFeelThemeSystem => 'Tema sustava';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Sinkroniziraj temu na svim uređajima';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Kada je omogućeno, promjene teme sinkronizirat će se na sve vaše uređaje. Kada je onemogućeno, ovaj uređaj će koristiti vlastitu postavku teme.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Sistemska tema automatski onemogućuje sinkronizaciju kako bi pratila preferencije vašeg sustava na ovom uređaju.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nismo uspjeli sinkronizirati temu s vašim računom. Molimo pokušajte ponovno.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Boje teme';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Prilagodite pojedine boje teme za ovaj uređaj.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Uređivanje: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Sinkronizacija s Theme Studiom';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Koristi boje iz Theme Studija';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Kada je uključeno, promjene boja iz Theme Studija na računalu primjenjuju se na ovom uređaju. Kada je isključeno, ovaj uređaj zadržava vlastite boje.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Šalji promjene boja u Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Kada je uključeno, boje koje ovdje promijenite sinkroniziraju se s Theme Studiom na vašim ostalim uređajima. Kada je isključeno, Theme Studio na računalu zadržava vlastite boje.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Promjene boja iz Theme Studija na računalu neće se primjenjivati na ovom uređaju.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Osnovne boje';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ako imate postavljenu pozadinu chata, ova boja neće biti vidljiva.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Vrati sve boje za $mode na zadano';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Vratiti boje teme na zadano?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Ovo uklanja vaše prilagođene boje za $mode na ovom uređaju.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Brend i gumbi';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat i poruke';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Bočne trake i navigacija';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Zaglavlja';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Ugrađeni sadržaj i spominjanja';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Naglasci i upozorenja';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Površine i kontrole';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skaliranje fonta za chat';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Prilagodite veličinu fonta u području chata.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Veličina fonta za chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Razina zumiranja aplikacije';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Podesite razinu zumiranja aplikacije.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Pozadina chata';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Odaberite pozadinu za chat. Ona ostaje na ovom uređaju.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Ova postavka ostaje na ovom uređaju';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Pozadina chata spremljena je samo na ovom uređaju i ne sinkronizira se s drugim uređajima.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Zadano';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Prilagođena slika';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Zvjezdano polje';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Boja $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradijent $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Zatamni pozadinu';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nije moguće postaviti tu sliku kao pozadinu.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Poruke';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Odaberite kako će se poruke prikazivati u kanalima za chat.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Razmak između grupa poruka';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Način prikaza poruka';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Ugodno';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Prostran izgled s jasnim vizualnim razdvajanjem poruka.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Zbijeno';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Maksimizira vidljive poruke uz minimalni razmak.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Sakrij avatare korisnika';

  @override
  String get lookAndFeelInterfaceTitle => 'Sučelje';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Prilagodite elemente i ponašanje sučelja.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indikatori tipkanja na popisu kanala';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Odaberite kako se pokazatelji tipkanja prikazuju na popisu kanala kada netko tipka u kanalu.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indikator tipkanja + avatari';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Prikaži indikator tipkanja s korisničkim avatarima na popisu kanala';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Samo indikator tipkanja';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Prikaži samo indikator tipkanja bez avatara';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Skriveno';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Ne prikazuj indikatore pisanja na popisu kanala';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Prikaži tipkanje na odabranom kanalu';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Kada je onemogućeno (zadano), pokazatelji tipkanja neće se prikazivati u kanalu koji trenutno pregledavate.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'općenito';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Savjeti za tipkovnicu';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Upravljajte prikazom savjeta za prečace tipkovnice unutar opisnih okvira.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Sakrij savjete za tipkovnicu u opisima';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Kad je omogućeno, značke prečaca skrivene su u skočnim prozorima s opisima.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Bočna traka zajednice';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfigurirajte kako se izravne poruke prikazuju u bočnoj traci zajednice.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count zajednica je privremeno nedostupno zbog kvara fluks-kondenzatora.',
      one:
          '1 zajednica je privremeno nedostupna zbog kvara fluks-kondenzatora.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Zajednica privremeno nedostupna';

  @override
  String get guildUnavailableDescription =>
      'Nešto je pošlo po zlu. Radimo na tome.';

  @override
  String get guildNotFoundTitle => 'Ovo nije zajednica koju tražite.';

  @override
  String get guildNotFoundDescription =>
      'Zajednica koju tražite možda je izbrisana ili joj možda nemate pristup.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Zajednica $communityName trenutačno je dostupna samo članovima osoblja $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'privremeno nedostupno';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Sažmi DM-ove u mapu';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Kada je omogućeno, nepričuvane izravne poruke u bočnoj traci poslužitelja bit će sažete u mapu na gumbu $productName. Kliknite gumb $productName dok ste na stranici izravnih poruka da biste proširili ili saželi mapu.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Otvaraj zajednice na zadnjem kanalu';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Dodir na zajednicu vodi vas izravno na zadnji kanal koji ste ondje pregledali. Prijeđite prstom udesno da biste vidjeli popis njezinih kanala.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Popis kanala';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kontrolirajte ponašanje indikatora nepročitanih poruka za utišane kanale na popisima kanala.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Prikaži indikator nepročitanih poruka na utišanim kanalima';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Kad je omogućeno, utišani kanali prikazuju blijedu indikaciju nepročitanih poruka s lijeve strane. Spominjanja se i dalje prikazuju bez obzira na ovu postavku.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktivno sada';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Upravljajte prikazom aktivnosti \"Aktivni sada\" u cijeloj aplikaciji.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Prikaži \"Aktivno sada\" na početnom zaslonu';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Prikažite \"Aktivno sada\" na početnom zaslonu kako biste vidjeli prijatelje koji su aktivni u glasovnom chatu. Vidjet ćete pretpregled, kontekst kanala, tko je već tamo i brz način za pridruživanje.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Upravljajte vidljivošću favorita u cijeloj aplikaciji.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Kada je omogućeno, možete označiti kanale kao omiljene i oni će se pojaviti u odjeljku Omiljeni. Kada je onemogućeno, svi elementi korisničkog sučelja povezani s omiljenima (gumbi, stavke izbornika) bit će skriveni. Vaši postojeći omiljeni kanali bit će sačuvani.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Zvijezdama označi kanale iz zaglavlja chata kako bi ih zadržao ovdje.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Vaš osobni prostor za brzi pristup omiljenim kanalima, izravnim porukama i grupama. Pritisnite zvjezdicu na bilo kojem kanalu da biste ga dodali ovdje.';

  @override
  String get favoritesWelcomeTip => 'Nije za vas? Isključite ih bilo kada.';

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
  String get favoritesCreateCategory => 'Stvori kategoriju';

  @override
  String get favoritesCategoryNameLabel => 'Naziv kategorije';

  @override
  String get favoritesHideMutedChannels => 'Sakrij utišane kanale';

  @override
  String get favoritesShowMutedChannels => 'Prikaži utišane kanale';

  @override
  String get favoritesSetNickname => 'Postavi nadimak';

  @override
  String get favoritesNicknameLabel => 'Nadimak';

  @override
  String get favoritesSaveNickname => 'Spremi nadimak';

  @override
  String get favoritesMoveToCategory => 'Premjesti u kategoriju';

  @override
  String get favoritesUncategorized => 'Nekategorizirano';

  @override
  String get favoritesOtherCategory => 'Ostalo';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Ovo će sakriti sve elemente korisničkog sučelja povezane s omiljenima, uključujući gumbe i stavke izbornika. Vaši postojeći omiljeni sadržaji ostat će sačuvani i mogu se ponovno omogućiti u bilo kojem trenutku u Postavke > Napredno > Izgled.';

  @override
  String get favoritesDirectMessageSubtitle => 'Izravna poruka';

  @override
  String get messagesMediaDisplayGroupTitle => 'Prikaz';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Upravljajte prikazom poruka, medija i ostalog sadržaja.';

  @override
  String get messagesMediaMediaGroupTitle => 'Mediji';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Prilagodite postavke veličine medija i gumbe.';

  @override
  String get messagesMediaInputGroupTitle => 'Unos';

  @override
  String get messagesMediaInputGroupDescription =>
      'Prilagodite postavke unosa poruka.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Bočna traka';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfigurirajte kako se prikazuje bočna traka zajednice.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Sakrij utišane kanale po zadanim postavkama';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automatski sakrij utišane kanale u bočnoj traci kada se pridružiš novim zajednicama';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Sakriti utišane kanale po zadanim postavkama?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'U novim zajednicama kojima se pridružite utišani kanali bit će automatski skriveni. Želite li primijeniti ovu postavku i na sve postojeće zajednice?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Prestati skrivati utišane kanale po zadanim postavkama?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'U novim zajednicama kojima se pridružite utišani kanali više neće biti automatski skriveni. Želite li prikazati utišane kanale i u svim postojećim zajednicama?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Primijeni na sve zajednice';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Prikaži u svim zajednicama';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Samo nove zajednice';

  @override
  String get messagesMediaDisplaySectionTitle => 'Prikaz medija';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Upravljajte prikazom slika, videozapisa i drugog sadržaja. Sav se sadržaj prilagođava veličini i pretvara. Izuzetno velike datoteke koje se ne mogu komprimirati u pretpregled neće se ugraditi bez obzira na ove postavke.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Kada se objavi kao poveznica u čavrljanju';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Kada se izravno prenese na $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Pregledi poveznica';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Upravljajte pretpregledima veza na web-mjesta u chatu';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Prikaži ugrađeni sadržaj i pretpreglede poveznica na web-stranice';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakcije';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfiguriraj emoji reakcije na poruke';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Prikaži reakcije emojijima na porukama';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Sadržaj spojlera';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Upravljajte prikazom spojler sadržaja';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Prikaži sadržaj spojlera';

  @override
  String get messagesMediaSpoilersOnClickName => 'Pri kliku';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Prikaži sadržaj spojlera kad se klikne';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'U kanalima koje moderiram';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Uvijek prikazuj skriveni sadržaj u kanalima u kojima imaš dopuštenje \"Upravljanje porukama\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Uvijek';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Uvijek prikaži sadržaj spojlera';

  @override
  String get messagesMediaSizeSectionTitle => 'Postavke veličine medija';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Prilagodite maksimalnu veličinu prikaza za ugrađene i priložene medije. Manje veličine zauzimaju manje prostora na zaslonu, dok veće prikazuju više detalja.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Mediji iz poveznica (ugrađeni)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Preneseni privitci';

  @override
  String get messagesMediaSizeCompactName => 'Kompaktno (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Manja veličina medija';

  @override
  String get messagesMediaSizeComfortableName => 'Udobno (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Veća veličina medija s više detalja';

  @override
  String get messagesMediaGifsSectionTitle => 'Ponašanje GIF-ova';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Upravljajte načinom umetanja GIF-ova u chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Automatski pošalji GIF-ove kad su odabrani';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Prijenosi s kamere';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Odaberite hoće li se fotografije i videozapisi snimljeni kamerom u aplikaciji zadržati na vašem uređaju';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Spremi na uređaj';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Automatsko dovršavanje izraza (automatsko dovršavanje dvotočkom)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Upravljajte onime što se pojavljuje u automatskom dovršavanju izraza kada upišete dvotočku. Prilagodite koje se sugestije prikazuju kako bi odgovarale vašim željama.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Prikaži zadane emojije u automatskom dovršavanju izraza';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Prikaži prilagođene emojije u automatskom dovršavanju izraza';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Prikaži naljepnice u automatskom dovršavanju izraza';

  @override
  String get accessibilitySaturationTitle => 'Zasićenost';

  @override
  String get accessibilityVisualGroupTitle => 'Vizualno';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Uvijek podcrtaj poveznice';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Prikaži zamjenski tekst na slikama';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Prikaži zamjenski tekst ispod slika kada je dostupan.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Priguši precrtani tekst';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Pretpregledi izravnih poruka';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Način pretpregleda izravnih poruka';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Sve poruke';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Prikaži pretpreglede poruka za sve razgovore u izravnim porukama';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Samo nepročitane izravne poruke';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Prikazuj pretpreglede poruka samo za izravne poruke s nepročitanim porukama';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Ništa';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Ne prikazuj pretpreglede poruka na popisu izravnih poruka';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Čitač zaslona';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Upravljajte kako $productName radi sa čitačima zaslona.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Najavi nove poruke';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Neka čitači zaslona objavljuju nove poruke čim stignu u otvoreni kanal. Zvukovi obavijesti ostaju nepromijenjeni.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekst u govor';

  @override
  String get accessibilityTtsGroupDescription =>
      'Odaberite brzinu za izgovaranje teksta.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Brzina reprodukcije govora';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Reproduciraj uzorak';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Zaustavi uzorak';

  @override
  String get accessibilityPreviewButtonLabel => 'Gumb za pretpregled';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Ovako izgledaju poveznice: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Pretpregled korisnika';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tipkovnica';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Prikaži prsten fokusa na tekstualnom polju za chat';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Tipka Esc izlazi iz načina rada tipkovnice';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Prikaži prečace kontekstnog izbornika';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Potvrdi prije pokretanja poziva';

  @override
  String get accessibilityAnimationGroupTitle => 'Animacija';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Smanjeno kretanje je uključeno, tako da su animacije sadržaja pauzirane prema zadanim postavkama. I dalje možete uključiti bilo koju od njih kako bi se nastavila reproducirati.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Reproduciraj animirane emojije';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Automatska reprodukcija GIF-ova';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Automatska reprodukcija GIF-ova kada je $productName u fokusu';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Reproducira se unatoč smanjenom kretanju.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Pauzirano zbog smanjenog kretanja. Uključite za nastavak reprodukcije animiranih emojija.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Pauzirano zbog smanjenog kretanja. Uključite za nastavak reprodukcije GIF-ova.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animacije naljepnica';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Postavke animacije naljepnica';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Uvijek animiraj';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Naljepnice će se uvijek animirati';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animiraj pri interakciji';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Naljepnice će se animirati kada ih pritisnete';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Naljepnice će se animirati kada prijeđete mišem preko njih ili stupite u interakciju s njima';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nikad ne animiraj';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Naljepnice se nikad neće animirati';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Uvijek animirano unatoč smanjenom kretanju.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Smanjeno kretanje ograničava animaciju naljepnica na interakciju. Odaberite „uvijek animiraj” za nadjačavanje.';

  @override
  String get accessibilityMotionGroupTitle => 'Kretanje';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Sinkroniziraj postavku smanjenog kretanja sa sustavom';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Koristite postavku sustava ovog uređaja za smanjeno kretanje ili je prilagodite u nastavku.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Smanji kretanje';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Onemogućite animacije i prijelaze. Trenutačno kontrolirano postavkama sustava.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Onemogućite animacije i prijelaze u cijeloj aplikaciji.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animirani emojiji, GIF-ovi i naljepnice ostaju pod vašom kontrolom na kartici Animacija.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Započeti poziv?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Jeste li sigurni da želite započeti ovaj poziv?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Započni poziv';

  @override
  String get accessibilityTtsSampleDescription =>
      'Poslušajte oglednu rečenicu izgovorenu odabranom brzinom.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktore, ja sam iz budućnosti. Došao sam ovamo vremenskim strojem koji ste vi izumili. Sada mi treba vaša pomoć da se vratim u 1985. godinu.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Sinteza govora nije dostupna na ovom uređaju.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Reprodukcija govora nije uspjela. Pokušajte ponovno ili provjerite radi li audio izlaz.';

  @override
  String get ttsSubstitutionUnknownUser => 'nepoznat korisnik';

  @override
  String get ttsSubstitutionUnknownRole => 'nepoznata uloga';

  @override
  String get ttsSubstitutionUnknownChannel => 'nepoznat kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'blok koda';

  @override
  String get ttsSubstitutionSpoiler => 'spojler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'kosa crta $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName kaže: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Odgovarajući korisniku $replyAuthorName, $authorName kaže: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'poslao je naljepnicu';

  @override
  String get ttsSentAttachment => 'poslao privitak';

  @override
  String ttsSentAttachments(int count) {
    return 'poslano $count privitaka';
  }

  @override
  String get ttsSentEmbed => 'poslao je ugrađeni sadržaj';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author je poslao $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Poslao/la privitak';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username je prikvačio/la poruku na ovaj kanal.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username je dodao/la $userName u grupu.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username je dodao/la nekoga u grupu.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username je napustio/la grupu.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username je uklonio/la $userName iz grupe.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username je uklonio/la nekoga iz grupe.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username je promijenio/la naziv kanala u $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username je promijenio/la naziv kanala.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username je promijenio/la ikonu kanala.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username je započeo/la poziv.';
  }

  @override
  String get systemCallJoinTheCall => 'Pridruži se pozivu';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username je započeo poziv koji je trajao $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Propustili ste poziv od $username koji je trajao $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Propustili ste poziv od $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'nekoliko sekundi';

  @override
  String get systemCallDurationMinute => 'minutu';

  @override
  String get systemCallDurationOneYear => '1 godinu';

  @override
  String get systemCallDurationOneMonth => '1 mjesec';

  @override
  String get systemCallDurationOneWeek => '1 tjedan';

  @override
  String get systemCallDurationOneDay => '1 dan';

  @override
  String get systemCallDurationOneHour => '1 sat';

  @override
  String systemCallDurationYears(int count) {
    return '$count godine';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count mjeseci';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count tjedna';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dana';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count sati';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minute';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Ažurirajte $productName da biste vidjeli ovu poruku.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Potvrda glasovne veze';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Već ste povezani na ovaj glasovni kanal s $count drugih uređaja. Što želite učiniti?',
      one:
          'Već ste povezani na ovaj glasovni kanal s 1 drugog uređaja. Što želite učiniti?',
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
  String get voiceConnectionConfirmSwitch => 'Prebaci se na ovaj uređaj';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Samo se pridruži (zadrži ostale veze)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Ne radi ništa, ne želim se pridružiti';

  @override
  String get voiceJoinFailedTitle => 'Nismo se mogli pridružiti pozivu';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nismo mogli odspojiti tvoje druge uređaje. Pokušaj ponovno za trenutak.';

  @override
  String get voiceChannelJoin => 'Pridruži se glasovnom kanalu';

  @override
  String get voiceCallJoin => 'Pridruži se pozivu';

  @override
  String get voiceChannelJoinConnect => 'Povezivanje na glasovni kanal';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nemate dopuštenje za pridruživanje ovom glasovnom kanalu';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon, kamera i sadržaj dijeljenja zaslona šifrirani su od kraja do kraja.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon, kamera i sadržaj dijeljenja zaslona šifrirani su od kraja do kraja.';

  @override
  String get voiceChannelE2eeBroken =>
      'Šifriranje od kraja do kraja nije dostupno jer se u ovom glasovnom kanalu nalazi sudionik koji nije podržan.';

  @override
  String get voiceCallE2eeBroken =>
      'Šifriranje od kraja do kraja nije dostupno jer je u pozivu sudionik koji nije podržan.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ovu aplikaciju je potrebno ažurirati prije pridruživanja ovom šifriranom pozivu.';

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
      'Nismo mogli pokrenuti vaš mikrofon. Još ste u pozivu.';

  @override
  String get voiceChannelStatusConnecting => 'Povezivanje…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobilni uređaj';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Stolno računalo';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Zajednica je utišala';

  @override
  String get voiceParticipantTooltipMuted => 'Utišano';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Zajednica utišala';

  @override
  String get voiceParticipantTooltipDeafened => 'Bez zvuka';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Veza: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sudionika',
      one: '1 sudionik',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Napusti';

  @override
  String get voiceControlMute => 'Utišaj';

  @override
  String get voiceControlUnmute => 'Uključi zvuk';

  @override
  String get voiceControlDeafen => 'Isključi zvuk';

  @override
  String get voiceControlUndeafen => 'Uključi zvuk';

  @override
  String get voiceControlVideo => 'Videozapis';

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
  String get voiceControlFlipCamera => 'Promijeni kameru';

  @override
  String get voiceControlScreenShare => 'Dijeljenje zaslona';

  @override
  String get voiceScreenShareNotificationText => 'Dijelim zaslon.';

  @override
  String get voiceControlDisconnect => 'Prekini vezu';

  @override
  String get voiceInChat => 'U glasovnom razgovoru';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Veza nije uspjela';

  @override
  String get voiceConnectionRetry => 'Pokušaj ponovno';

  @override
  String get voiceConnectionDismiss => 'Odbaci';

  @override
  String get voiceCallControlsSheetLabel => 'Kontrole glasovnog poziva';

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
  String get voiceConnectionDisconnected => 'Prekinuta veza';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mjerenje latencije...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Skoči na $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Promijeni veličinu bočne trake';

  @override
  String get voiceConnectionTitle => 'Glasovna veza';

  @override
  String get voiceConnectionAdvancedStats => 'Napredno';

  @override
  String get voiceShowCallAvatars => 'Prikaži avatare u pozivu';

  @override
  String get voiceShowConnectionId => 'Prikaži ID veze';

  @override
  String get voiceAudioProcessing => 'Obrada zvuka';

  @override
  String get voiceConnectionSessionSection => 'Sesija';

  @override
  String get voiceConnectionDurationLabel => 'Trajanje';

  @override
  String get voiceConnectionParticipantsLabel => 'Sudionici';

  @override
  String get voiceConnectionNetworkSection => 'Mreža';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Podrhtavanje';

  @override
  String get voiceConnectionSendLabel => 'Pošalji';

  @override
  String get voiceConnectionReceiveLabel => 'Primljeno';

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
    return '$bandwidth kb/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Isključi mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Uključi mikrofon';

  @override
  String get userAreaUserSettings => 'Korisničke postavke';

  @override
  String get voiceParticipantMenuViewProfile => 'Prikaži profil';

  @override
  String get voiceParticipantMenuReport => 'Prijavi';

  @override
  String get voiceParticipantMenuFocus => 'Fokusiraj ovu osobu';

  @override
  String get voiceParticipantMenuUnfocus => 'Ukloni fokus';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Isključi mikrofon u zajednici';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Isključi zvuk u zajednici';

  @override
  String get voiceParticipantMenuUserVolume => 'Glasnoća korisnika';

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
  String get voiceParticipantMenuStreamVolume => 'Glasnoća prijenosa';

  @override
  String get voiceParticipantMenuStopStreaming => 'Zaustavi dijeljenje';

  @override
  String get voiceControlChat => 'Čavrljanje';

  @override
  String get voiceCallViewModeLabel => 'Prikaz';

  @override
  String get voiceCallViewModeGrid => 'Rešetka';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Postavke glasa';

  @override
  String get voicePanelUseEarpieceLabel => 'Upotrijebi slušalicu';

  @override
  String get voiceOutputRouteSpeaker => 'Zvučnik';

  @override
  String get voiceOutputRouteEarpiece => 'Slušalica';

  @override
  String get voiceOutputRouteHeadset => 'Slušalice';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Promijeni audioizlaz';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Prikaži samo videozapise';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Prikaži samo sudionike koji imaju uključenu kameru.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Prikaži moju kameru';

  @override
  String get voicePrioritizeSpeakersLabel => 'Daj prednost govornicima';

  @override
  String get voiceTextChatShow => 'Prikaži chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepročitanih poruka',
      one: '$count nepročitanom porukom',
    );
    return 'Prikaži chat s $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Potrebna je dozvola za kameru za video.';

  @override
  String get voiceMicPermissionRequired =>
      'Dopustite pristup mikrofonu kako biste uključili mikrofon u ovom pozivu.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nismo mogli pokrenuti dijeljenje zaslona. Molimo pokušajte ponovno.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Odbijena je dozvola za dijeljenje zaslona.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Dijeljenje zaslona nije dostupno na ovom uređaju.';

  @override
  String get voiceWatchStream => 'Gledaj prijenos';

  @override
  String get voiceStopWatching => 'Zaustavi gledanje';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Prekini gledanje trenutačnog streama';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Puni zaslon';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Izađi iz punog zaslona';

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
    return 'Zumiranje $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Emitirate';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Vaš je prijenos uživo za sudionike.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video osobe koju ste blokirali';

  @override
  String get voiceLiveBadge => 'Uživo';

  @override
  String get dmVoiceViewCall => 'Prikaži poziv';

  @override
  String get dmVoiceCallFullScreen => 'Puni zaslon';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Otvori poziv na cijeli zaslon';

  @override
  String get dmVoiceStripStatusConnecting => 'Povezivanje…';

  @override
  String get dmVoiceStripStatusInCall => 'U pozivu';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Glasovni poziv';

  @override
  String get dmVoiceCallBarConnecting => 'Povezivanje…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Izravni poziv';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Grupni poziv';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problem s pozivom';

  @override
  String get dmVoiceFullscreenTitle => 'Glas';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Glas povezan';

  @override
  String get notificationsPageTitle => 'Obavijesti';

  @override
  String get notificationsFilterUnreads => 'Nepročitano';

  @override
  String get notificationsFilterMentions => 'Spominjanja';

  @override
  String get notificationsBookmarksTooltip => 'Oznake';

  @override
  String get notificationsMentionFilterTooltip => 'Filtriraj spominjanja';

  @override
  String get notificationsMentionFiltersTitle => 'Filtri za spominjanja';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Uključi spominjanja @everyone i @here';

  @override
  String get notificationsMentionIncludeRoles => 'Uključi spominjanja uloga';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Uključi sva spominjanja zajednice';

  @override
  String get notificationsNoUnreadTitle => 'Nema nepročitanih poruka';

  @override
  String get notificationsNoUnreadBody => 'Sve ste pročitali.';

  @override
  String get notificationsNoMentionsTitle => 'Nema nedavnih spominjanja';

  @override
  String get notificationsNoMentionsBody =>
      'Sve @spominjanja vas će se pojaviti ovdje 7 dana.';

  @override
  String get notificationsMentionsEndTitle => 'Došli ste do kraja';

  @override
  String get notificationsMentionsEndBody =>
      'Vidjeli ste sve svoje nedavne spominjanja. Ne brinite, uskoro će se pojaviti još.';

  @override
  String get notificationsJump => 'Skoči';

  @override
  String get notificationsRemoveMentionTooltip => 'Ukloni spominjanje';

  @override
  String get notificationsViewAllUnread => 'Prikaži sve nepročitano';

  @override
  String get notificationsMarkAsRead => 'Označi kao pročitano';

  @override
  String get notificationsExpand => 'Proširi';

  @override
  String get notificationsCollapse => 'Sažmi';

  @override
  String get notificationsMessageUnavailable =>
      'Ovu poruku nije moguće učitati.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author vas je spomenuo/la u $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author vam je odgovorio/la u $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author vas je spomenuo/la:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author vam je odgovorio/la:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Pošalji odgovor';

  @override
  String get notificationsRecentActivity => 'Nedavna aktivnost';

  @override
  String get notificationsRemoveNotification => 'Ukloni obavijest';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Preostalo još $remaining znakova';
  }

  @override
  String get characterCounterTooLong => 'Poruka je predugačka';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Poruke mogu imati najviše $maxLengthString znakova. Skratite ovu poruku kako biste je poslali.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining znakova preostalo. Nabavite $productName za pisanje do $premiumMaxLength znakova.';
  }

  @override
  String get chatMessageFailedToSend => 'Poruka nije poslana';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Poruka nije poslana. Dodirnite za opcije.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Vaša poruka nije mogla biti isporučena. To je obično zato što ne dijelite zajednicu s primateljem ili primatelj prihvaća izravne poruke samo od prijatelja. Možda ćete također morati prilagoditi vlastite postavke privatnosti izravnih poruka u $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Vaša poruka nije mogla biti isporučena. Morate preuzeti svoj račun da biste slali izravne poruke.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Vaša poruka nije mogla biti isporučena. Morate preuzeti svoj račun da biste slali poruke.';

  @override
  String get chatSendFailureContentBlocked =>
      'Vaša poruka nije mogla biti isporučena jer ju je naš sigurnosni sustav označio. Ako mislite da je ovo pogreška, obratite se podršci.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Vaša poruka nije mogla biti isporučena jer ju je naš sigurnosni sustav označio. Ako mislite da je ovo pogreška, obratite se administratorima ove instance.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Tvoja poruka nije mogla biti dostavljena jer sadrži neprikladne emotikone ili naljepnice koje nisu dopuštene u ovom kontekstu.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Ovu poruku možeš vidjeti samo ti.';

  @override
  String get chatClientSystemDismiss => 'Odbaci';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikacija';

  @override
  String get privacyDashboardProfilePrivacySection => 'Privatnost profila';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Prijatelji i izravne poruke';

  @override
  String get privacyDashboardActivitySharingSection => 'Dijeljenje aktivnosti';

  @override
  String get privacyDashboardSensitiveContentSection => 'Osjetljivi sadržaj';

  @override
  String get privacyDashboardDataExportSection => 'Izvoz podataka';

  @override
  String get privacyDashboardDataDeletionSection => 'Brisanje podataka';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Tko može vidjeti vaš cijeli profil';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Prijatelji i sve zajednice';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Vaš je cijeli profil vidljiv prijateljima i svima u vašim zajednicama';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Samo prijatelji i male zajednice';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Vaš je cijeli profil vidljiv prijateljima i članovima vaših zajednica s 200 ili manje članova';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Samo prijatelji';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Vaš je cijeli profil vidljiv samo vašim prijateljima';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Zahtjevi za prijateljstvo';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Svi';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Prijatelji prijatelja';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Članovi zajednice';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Izravne poruke';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Dopusti izravne poruke od članova zajednice';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Dopusti izravne poruke od botova zajednice';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Dolazni pozivi';

  @override
  String get privacyDashboardAllowedCallers => 'Dopušteni pozivatelji';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokiraj sve dolazne pozive';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Dopusti samo prijateljima da te zovu (preporučeno)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Dopusti prijateljima i dodatnim grupama koje odabereš';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Dopusti svima da te zovu, čak i strancima';

  @override
  String get privacyDashboardAdditionalGroups => 'Dodatne grupe';

  @override
  String get privacyDashboardRingBehavior => 'Ponašanje zvona';

  @override
  String get privacyDashboardSilentCalls => 'Tihi pozivi od svih';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Tko vas može dodati u grupne razgovore';

  @override
  String get privacyDashboardAllowedInvites => 'Dopuštena pozivanja';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Nitko te ne može dodati u grupne razgovore bez dopuštenja';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Dopusti samo prijateljima da te dodaju bez pitanja (preporučeno)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Dopusti prijateljima i dodatnim grupama da te dodaju';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Dopusti svima da te dodaju u grupne razgovore bez pitanja';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Glasovna aktivnost u odjeljku „Aktivno sada”';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Dijelite svoju glasovnu aktivnost s prijateljima';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Podijeliti glasovnu aktivnost sa svim prijateljima?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Zaustaviti dijeljenje glasovne aktivnosti sa svim prijateljima?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Uskoro ćete početi dijeliti svoju glasovnu aktivnost sa svim svojim prijateljima, uključujući i buduće. Ovo šalje obavijest svima njima i može se ponovno promijeniti tek za 24 sata.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Prestat ćete dijeliti svoju glasovnu aktivnost sa svim svojim prijateljima, uključujući i buduće. Ovo šalje obavijest svima njima i može se ponovno promijeniti tek za 24 sata.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Da, podijeli sa svim prijateljima';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Da, prestani dijeliti';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Ponovno dostupno za $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Dijeljenje glasovne aktivnosti ažurirano';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Trenutačno nije moguće ažurirati dijeljenje glasovne aktivnosti';

  @override
  String get privacyDashboardDataExportDesc =>
      'Izradite arhivu podataka svog računa za preuzimanje, uključujući poruke i URL-ove privitaka. Većina ljudi želi sve, ali u nastavku možete suziti opseg.';

  @override
  String get privacyDashboardExportMyData => 'Izvezi moje podatke';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Trajno uklonite poruke koje ste poslali u izravnim porukama, grupnim izravnim porukama i zajednicama. Postupak se odvija u pozadini, a kada završi primit ćete izravnu poruku.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Izbriši moje poruke';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Dopustiti izravne poruke od članova zajednice?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokirati izravne poruke članova zajednice?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Dopustiti botovima da vam šalju izravne poruke?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blokirati botove da vam šalju izravne poruke?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Želite li dopustiti i izravne poruke od članova postojećih zajednica?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Želite li blokirati i izravne poruke od članova postojećih zajednica?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Želite li dopustiti i botovima iz postojećih zajednica da vam šalju izravne poruke?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Želite li blokirati botove i iz postojećih zajednica?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Ovu postavku također možete promijeniti po zajednici dugim pritiskom na naziv zajednice i odabirom Postavke privatnosti.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Dopusti za sve zajednice';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'Blokiraj za sve zajednice';

  @override
  String get privacyDashboardDmConfirmSkip => 'Preskoči ovaj korak';

  @override
  String get privacyDashboardDataRequestGoBack => 'Natrag';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Izvezi moje podatke';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Izbriši moje poruke';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Obradit ćemo ovo što je prije moguće. Primit ćete e-poštu kada vaša arhiva bude spremna.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Obradit ćemo ovo što je prije moguće. Poslat ćemo vam izravnu poruku kada bude gotovo.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Što uključiti';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Sve';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Izvezite svaku poruku koju ste ikada poslali te sve postavke računa, članstva i metapodatke.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Prilagođeni odabir';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Odaberite vrste razgovora, zajednice i vremenski okvir koje želite uključiti u arhivu.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Odaberite što želite uključiti';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Odaberite koje vrste razgovora želite očistiti.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Samo mjesta kojima više ne mogu pristupiti';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Izbriši poruke samo iz zajednica i grupnih izravnih poruka koje ste napustili ili iz kojih ste uklonjeni.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Koje razgovore';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Odaberite vrste razgovora koje želite uključiti.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Otvorene izravne poruke';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Zatvorene izravne poruke';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Grupne izravne poruke';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Zajednice';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Koje zajednice';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filtar zajednice';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Uključi sve osim odabranih';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Samo odabrane';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Trenutno niste ni u jednoj zajednici.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Vremenski raspon';

  @override
  String get privacyDashboardDataRequestDateMode => 'Vremenski raspon';

  @override
  String get privacyDashboardDataRequestAllTime => 'Cijelo razdoblje';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Prilagođeni raspon';

  @override
  String get privacyDashboardDataRequestStartDate => 'Datum početka';

  @override
  String get privacyDashboardDataRequestEndDate => 'Datum završetka';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Ostavite bilo koje polje prazno da taj kraj vremenskog okvira ostane neograničen.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Odaberite barem jednu vrstu razgovora za uključivanje.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Datum početka mora biti prije datuma završetka.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Pregledajte i potvrdite';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Izradit ćemo arhivu za preuzimanje svih poruka koje ste ikada poslali i poslat ćemo vam e-poštu kada bude spremna. Veza za preuzimanje u toj e-pošti istječe nakon 7 dana.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Izradit ćemo arhivu za preuzimanje koja odgovara donjim filtrima i poslat ćemo vam e-poštu kada bude spremna. Veza za preuzimanje u toj e-pošti istječe nakon 7 dana.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Trajno izbrišite poruke koje odgovaraju filtrima u nastavku. Ovo se ne može poništiti.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Nakon što ovo započne, povratka nema. Poslat ćemo vam izravnu poruku kada završi.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Zatraži izvoz';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Izbriši poruke';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Opseg';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Razgovori';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Zajednice';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Vremenski raspon';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Ništa';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Od $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Do $end';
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
      other: '$count zajednica',
      one: '$count zajednice',
    );
    return 'Sve osim $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zajednice',
      one: '$count zajednica',
    );
    return 'Samo $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Otvorene izravne poruke';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Zatvorene izravne poruke';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Izravne poruke (otvorene i zatvorene)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms =>
      'Grupne izravne poruke';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Zajednice';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sati',
      one: '$hours sat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '$minutes minuta',
    );
    return '$_temp0 i $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sati',
      one: '$hours sat',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuta',
      few: '$minutes minute',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      few: '$seconds sekunde',
      other: '$seconds sekunde',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Nije moguće učitati postavke privatnosti';

  @override
  String get privacyDashboardRetry => 'Ponovi';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nije moguće spremiti postavke za osjetljivi sadržaj.';

  @override
  String get privacyDashboardDataRequestFailed => 'Zahtjev nije dovršen.';

  @override
  String get chatMessageDeleteFailed => 'Izbriši neuspjelu poruku';

  @override
  String get chatMessageAddReaction => 'Dodaj reakciju';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dvaput dodirnite poruku za reakciju';

  @override
  String get doubleTapEditHint =>
      'Dvaput dodirnite svoju poruku da biste je uredili';

  @override
  String get doubleTapReactionEdit => 'Uredi';

  @override
  String get doubleTapReactionEditTitle => 'Uredi zadano';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Odaberite emoji za dvostruki dodir';

  @override
  String get messagesMediaGesturesSectionTitle => 'Geste';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Postavite dvostruki dodir i povlačenje na porukama.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji za reakciju';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Koristi se kada je dvostruki dodir postavljen na dodavanje reakcije.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Radnja dvostrukog dodira';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Dodaj reakciju';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Dodaje vaš zadani emoji za dvostruki dodir kao reakciju.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Uredi poruku';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Otvara uređivanje na porukama koje ste poslali. Na ostale poruke ne utječe.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Ništa';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dvostruki dodir je isključen.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Povlačenje zdesna nalijevo';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Povuci za odgovor';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Povucite poruku da biste odgovorili, a zadržite prst da biste uredili svoje poruke.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Prikaži pojedinosti kanala';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Povucite poruku ili dodirnite zaglavlje kanala da biste otvorili pojedinosti kanala u bočnoj ploči.';

  @override
  String get chatMessageEdit => 'Uredi poruku';

  @override
  String get chatMessageReply => 'Odgovori';

  @override
  String get notificationReplyPlaceholder => 'Poruka';

  @override
  String get notificationReplyFailed => 'Nije moguće poslati odgovor';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Poruke';

  @override
  String get notificationChannelDirectMessages => 'Izravne poruke';

  @override
  String get notificationChannelForumPosts => 'Nove objave na forumu';

  @override
  String get notificationChannelMessagesSilent => 'Poruke bez zvuka';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Izravne poruke bez zvuka';

  @override
  String get notificationChannelDescription => 'Poruke i upozorenja';

  @override
  String get notificationNewMessageFallback => 'Nova poruka';

  @override
  String get notificationLocalUserName => 'Ja';

  @override
  String get notificationGroupDmTitle => 'Grupna poruka';

  @override
  String get notificationUnknownSender => 'Nepoznato';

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
  String get chatMessageForward => 'Proslijedi';

  @override
  String get forwardMessageTitle => 'Proslijedi poruku';

  @override
  String get forwardSearchHint => 'Pretražite kanale ili izravne poruke';

  @override
  String get forwardDirectMessagesSection => 'Izravne poruke';

  @override
  String get forwardCommentHint => 'Dodaj komentar (neobavezno)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Pošalji ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nema pronađenih kanala';

  @override
  String get forwardSuccessToast => 'Poruka proslijeđena';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentari nisu dostupni jer odabrani kanal ima omogućen usporeni način rada.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Čeka se istek usporenog načina rada u jednom ili više odabranih kanala.';

  @override
  String get slowmodeRateLimitedTitle => 'Usporeni način rada aktivan';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Usporeni način rada je uključen — pričekajte $duration prije nego što pošaljete drugu poruku.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Izravno učitavanje onemogućeno je tijekom usporenog načina rada.';

  @override
  String get shareMediaTitle => 'Podijeli na';

  @override
  String get shareMediaMessageHint => 'Dodaj poruku…';

  @override
  String get shareMediaSendButton => 'Pošalji';

  @override
  String get shareMediaSuccessToast => 'Medij podijeljen';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Poslano na $count odredišta';
  }

  @override
  String get shareMediaFailedToast => 'Medij nije uspješno podijeljen';

  @override
  String get forwardDestinationNoSendPermission =>
      'Ne možeš slati poruke ovdje';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Ovdje ne možeš umetati poveznice';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Ovdje ne možete priložiti datoteke';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Slanje poruka onemogućeno je u ovoj zajednici';

  @override
  String get forwardDestinationTimedOut => 'Na hlađenju ste u ovoj zajednici';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Spora aktivnost - pričekajte $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopiraj poruku';

  @override
  String get chatMessageCopyEmbedText => 'Kopiraj tekst ugrađenog sadržaja';

  @override
  String get chatMessageTranslate => 'Prevedi';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Prevedeno s $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Vidi izvornik';

  @override
  String get chatMessageSeeTranslation => 'Vidi prijevod';

  @override
  String get chatMessageTranslating => 'Prevođenje…';

  @override
  String get chatMessageTranslateFailed => 'Nismo mogli prevesti ovu poruku.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Prijevod nije dostupan na ovom uređaju.';

  @override
  String get chatMessageSpeak => 'Pročitaj poruku';

  @override
  String get chatMessageStopSpeaking => 'Zaustavi čitanje';

  @override
  String get chatMessagePin => 'Prikvači poruku';

  @override
  String get chatMessageUnpin => 'Otkvači poruku';

  @override
  String get chatMessageUnpinIt => 'Otkvači';

  @override
  String get chatMessageBookmark => 'Označi poruku';

  @override
  String get chatMessageRemoveBookmark => 'Ukloni oznaku';

  @override
  String get chatMessageMarkAsUnread => 'Označi kao nepročitano';

  @override
  String get chatMessageCopyMessageLink => 'Kopiraj poveznicu poruke';

  @override
  String get chatMessageOpenLink => 'Otvori poveznicu';

  @override
  String get chatMessageCopyLink => 'Kopiraj poveznicu';

  @override
  String get chatMessageCopyMessageId => 'Kopiraj ID poruke';

  @override
  String get chatMessageViewReactions => 'Pogledaj reakcije';

  @override
  String get chatMessageRemoveAllReactions => 'Ukloni sve reakcije';

  @override
  String get chatMessageDebug => 'Otklanjanje pogrešaka poruke';

  @override
  String get messageAlertNote => 'Bilješka';

  @override
  String get messageAlertTip => 'Savjet';

  @override
  String get messageAlertImportant => 'Važno';

  @override
  String get messageAlertWarning => 'Upozorenje';

  @override
  String get messageAlertCaution => 'Oprez';

  @override
  String get chatMessageDebugSheetTitle => 'Otklanjanje pogrešaka poruke';

  @override
  String get chatMessageDebugCopyJson => 'Kopiraj JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON poruke kopiran u međuspremnik';

  @override
  String get chatReactionsSheetTitle => 'Reakcije';

  @override
  String get chatReactionsSheetEmpty =>
      'Nitko još nije reagirao ovim emojijem.';

  @override
  String get chatReactionAddFailed => 'Neuspješno dodavanje reakcije';

  @override
  String get chatReactionRemoveFailed => 'Neuspješno uklanjanje reakcije';

  @override
  String get chatMessageReport => 'Prijavi poruku';

  @override
  String get reportFlowTitleMessage => 'Prijavi poruku';

  @override
  String get reportFlowTitleUserProfile => 'Prijavi profil';

  @override
  String get reportFlowTitleCommunity => 'Prijavi zajednicu';

  @override
  String get reportFlowSummaryTitle => 'Provjerite svoju prijavu';

  @override
  String get reportFlowSummarySubtitle =>
      'Provjerite je li sve u redu prije slanja.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Prijavite samo ono za što iskreno vjerujete da krši pravila. Zlouporaba prijava protivi se našim $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'smjernice zajednice';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Prijavite samo ono za što iskreno vjerujete da krši pravila i, molimo vas, ne šaljite istu prijavu dvaput.';

  @override
  String get reportFlowSelectedMessage => 'Poruka koju prijavljujete';

  @override
  String get reportFlowSelectedPerson => 'Osoba koju prijavljujete';

  @override
  String get reportFlowSelectedCommunity => 'Zajednica koju prijavljujete';

  @override
  String get reportFlowReportCategory => 'Vaši odgovori';

  @override
  String get reportFlowSubmit => 'Pošalji prijavu';

  @override
  String get reportFlowBack => 'Natrag';

  @override
  String get reportFlowNext => 'Dalje';

  @override
  String get reportFlowDone => 'Gotovo';

  @override
  String get reportFlowThankYouTitle => 'Prijava poslana';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Hvala što ste nas upozorili na ovo';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Sigurnosni tim $productName pregledat će vašu prijavu. Nećemo otkriti da je došla od vas.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratori ove instance pregledat će vašu prijavu. Nećemo otkriti da je došla od vas.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Hvala što ste nam javili. Ovo samo po sebi ne krši naša pravila, stoga nismo poslali prijavu. Ako je usmjereno na nekoga ili koristi pogrdne izraze, prijavite to ponovno i odaberite „Zlostavljajući ili štetan sadržaj“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Hvala što ste nam javili. Ovo samo po sebi ne krši naša pravila, stoga nismo poslali prijavu.';

  @override
  String get reportFlowMoreYouCanDo => 'Vaše mogućnosti';

  @override
  String reportFlowBlockName(String name) {
    return 'Blokiraj korisnika $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Skriva poruke te osobe i onemogućuje joj da vam šalje poruke';

  @override
  String get reportFlowBlockButton => 'Blokiraj';

  @override
  String get reportFlowBlockedButton => 'Blokirano';

  @override
  String get reportFlowUrgentBanner =>
      'Ako je netko u neposrednoj opasnosti, prvo kontaktirajte lokalne hitne službe.';

  @override
  String get reportFlowLoadFailed => 'Nismo mogli učitati obrazac za prijavu.';

  @override
  String get reportFlowTryAgain => 'Pokušaj ponovno';

  @override
  String get reportFlowOutdated =>
      'Obrazac prijave se promijenio. Molimo započnite ponovno.';

  @override
  String get reportFlowAlreadyReported => 'Već ste prijavili ovu poruku.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Već ste prijavili ovaj profil danas.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Već ste prijavili ovu zajednicu.';

  @override
  String get reportFlowRateLimited =>
      'Prebrzo šaljete prijave. Pokušajte ponovno kasnije.';

  @override
  String get reportFlowSubmitFailed =>
      'Vaša prijava nije prošla. Pokušajte ponovno.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Preuzmite svoj račun i potvrdite e-poštu kako biste mogli slati prijave.';

  @override
  String get chatMessageSuppressEmbeds => 'Sakrij ugrađeni sadržaj';

  @override
  String get chatMessageUnsuppressEmbeds => 'Prikaži pretpreglede';

  @override
  String get chatMessageDelete => 'Izbriši poruku';

  @override
  String get chatMessageDeleteConfirmTitle => 'Izbriši poruku';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Jeste li sigurni da želite izbrisati ovu poruku?';

  @override
  String get chatMessageDeleteAttachment => 'Izbriši privitak';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Jeste li sigurni da želite izbrisati ovaj privitak?';

  @override
  String get chatMessageEditAttachmentAltText => 'Uredi zamjenski tekst';

  @override
  String get chatMessageMore => 'Više';

  @override
  String get chatEditingMessage => 'Uređivanje poruke';

  @override
  String get chatReplyOriginalDeleted => 'Izvorna poruka je izbrisana';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Učitavanje izvorne poruke nije uspjelo';

  @override
  String get chatReplyAttachedMedia => 'Poruka sadrži priložene medije';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokiranih poruka',
      one: '1 blokirana poruka',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potencijalnih poruka spamera',
      one: '1 potencijalna poruka spamera',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Odgovor je skriven jer je izvorni autor blokiran.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Odgovor je skriven jer je izvorni autor označen kao spamer.';

  @override
  String get devMarkAsSpamLocally => 'Lokalno označi kao neželjeno';

  @override
  String get devIgnoreSpamFlag => 'Zanemari oznaku neželjene pošte';

  @override
  String get chatMessagesLoadError => 'Nije moguće učitati poruke.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Učitavanje poruka nije uspjelo';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Želite li nadjačati postavke spominjanja?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname želi @spominjanje u odgovorima. Želite li svejedno poslati bez spominjanja?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname ne želi @spominjanje u odgovorima. Želite li svejedno poslati sa spominjanjem?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Zanemari postavku';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Kliknite za isključivanje obavijesti korisniku kojem odgovarate.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Kliknite za omogućavanje obavijesti korisniku kojem odgovarate.';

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
      'Spomeni korisnika koji je odgovorio';

  @override
  String get chatReplyMentionOn => 'UKLJ.';

  @override
  String get chatReplyMentionOff => 'ISKLJ.';

  @override
  String chatReplyingTo(String authorName) {
    return 'Odgovor korisniku $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Proslijeđeno iz $source';
  }

  @override
  String get chatForwardedLabel => 'Proslijeđeno';

  @override
  String get chatForwardedFromLabel => 'Proslijeđeno iz';

  @override
  String get chatReplyCancel => 'Poništi odgovor';

  @override
  String get chatEditMessageHint => 'Uredi poruku';

  @override
  String get chatEditNoChanges => 'Nema promjena za spremanje';

  @override
  String get chatEditFailed => 'Vaša poruka nije ažurirana';

  @override
  String get chatEditFailedEditAgain => 'Uredi ponovno';

  @override
  String get chatChannelNotReady =>
      'Ovaj kanal još nije spreman. Pokušajte ponovno za trenutak.';

  @override
  String get chatMessageEdited => '(uređeno)';

  @override
  String get chatMessageSilent => 'Ovo je bila @silent poruka.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Danas u $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Jučer u $time';
  }

  @override
  String get mediaViewerImagePreview => 'Pregled slike';

  @override
  String get mediaViewerClose => 'Zatvori preglednik medija';

  @override
  String get mediaViewerOpenInBrowser => 'Otvori u pregledniku';

  @override
  String get mediaViewerOptions => 'Opcije medija';

  @override
  String get mediaViewerCopyLink => 'Kopiraj poveznicu';

  @override
  String get mediaViewerForward => 'Proslijedi';

  @override
  String get mediaViewerZoomIn => 'Povećaj prikaz';

  @override
  String get mediaViewerZoomOut => 'Smanji prikaz';

  @override
  String get mediaViewerPreviousAttachment => 'Prethodni privitak';

  @override
  String get mediaViewerNextAttachment => 'Sljedeći privitak';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Privitak $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Odbaci';

  @override
  String get videoPlayerPlay => 'Reproduciraj';

  @override
  String get videoPlayerPause => 'Pauziraj';

  @override
  String get videoPlayerVolume => 'Glasnoća';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Brzina reprodukcije ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Cijeli zaslon';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Prikaži/sakrij kontrole videozapisa';

  @override
  String get chatAttachmentVideoMute => 'Utišaj videozapis';

  @override
  String get chatAttachmentVideoUnmute => 'Uključi zvuk videa';

  @override
  String get chatAttachmentVideoPlay => 'Reproduciraj videozapis';

  @override
  String get chatAttachmentVideoPause => 'Pauziraj video';

  @override
  String get chatAttachmentVideoProgress => 'Napredak videozapisa';

  @override
  String get chatVideoPlaybackFailed =>
      'Ne možemo reproducirati ovaj videozapis.';

  @override
  String get chatImageCouldNotLoad => 'Nije moguće učitati ovu sliku.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Obavijesti korisnike s ovom ulogom koji imaju dopuštenje za pregled ovog kanala.';

  @override
  String get composerAutocompleteSuggestions => 'Prijedlozi';

  @override
  String get composerAutocompleteCommandsHeading => 'Naredbe';

  @override
  String get composerAutocompleteChoicesHeading => 'Odabiri';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Neobavezni argumenti';

  @override
  String get composerAutocompleteStickersHeading => 'Naljepnice';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojiji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-ovi';

  @override
  String get composerAutocompleteNoGifs => 'Nema GIF-ova';

  @override
  String get composerCommandShrugDescription =>
      'Dodaje ¯\\_(ツ)_/¯ vašoj poruci.';

  @override
  String get composerCommandTableflipDescription =>
      'Dodaje (╯°□°)╯︵ ┻━┻ vašoj poruci.';

  @override
  String get composerCommandUnflipDescription =>
      'Dodaje ┬─┬ ノ( ゜-゜ノ) vašoj poruci.';

  @override
  String get composerCommandMeDescription =>
      'Pošalji poruku radnje (prikazuje se kurzivom).';

  @override
  String get composerCommandSpoilerDescription =>
      'Pošalji poruku sa spojlerom (omata je u oznake za spojler).';

  @override
  String get composerCommandTtsDescription =>
      'Pošalji poruku pretvaranjem teksta u govor.';

  @override
  String get composerCommandNickDescription =>
      'Promijenite nadimak u ovoj zajednici.';

  @override
  String get composerCommandKickDescription => 'Izbaci člana iz ove zajednice.';

  @override
  String get composerCommandBanDescription =>
      'Zabrani članu pristup ovoj zajednici.';

  @override
  String get composerCommandMsgDescription =>
      'Pošalji izravnu poruku korisniku.';

  @override
  String get composerCommandSavedDescription =>
      'Pošalji spremljenu medijsku stavku.';

  @override
  String get composerCommandStickerDescription => 'Pošalji naljepnicu.';

  @override
  String get composerCommandGifDescription => 'Pretražite i pošaljite GIF.';

  @override
  String get composerCommandMemberOption => 'Član na kojeg se radnja odnosi.';

  @override
  String get composerCommandReasonOption => 'Razlog (neobavezno).';

  @override
  String get composerCommandMessageOption => 'Poruka za slanje.';

  @override
  String get composerCommandQueryOption => 'Što tražiti.';

  @override
  String get composerCommandNicknameOption =>
      'Vaš novi nadimak ili ostavite prazno za poništavanje.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Koji dio nedavne povijesti poruka člana izbrisati.';

  @override
  String get composerCommandDeleteMessagesNone => 'Ne briši ništa';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Prethodnih $count dana';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Prethodna 24 sata';

  @override
  String get composerCommandOptionRequired =>
      'Ova je opcija obavezna. Molimo unesite vrijednost.';

  @override
  String get composerCommandClear => 'Očisti naredbu';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Promijenili ste nadimak u ovoj zajednici iz **$previousNickname** u **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Nepoznat korisnik';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Neuspješno slanje poruke **$username**. Možda su isključili izravne poruke ili ste blokirani.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count više';
  }

  @override
  String get addGuildModalTitle => 'Dodaj zajednicu';

  @override
  String get addGuildModalLandingDescription =>
      'Stvorite novu zajednicu ili se pridružite postojećoj.';

  @override
  String get addGuildCreateCommunity => 'Stvori zajednicu';

  @override
  String get addGuildJoinCommunity => 'Pridruži se zajednici';

  @override
  String get addGuildImportDiscordTemplate => 'Uvezi Discord predložak';

  @override
  String get addGuildJoinTitle => 'Pridružite se zajednici';

  @override
  String get addGuildJoinDescription =>
      'Unesite poveznicu za pozivnicu kako biste se pridružili zajednici.';

  @override
  String get addGuildInviteLinkLabel => 'Poveznica za pozivnicu';

  @override
  String get addGuildJoinSubmit => 'Pridruži se zajednici';

  @override
  String get addGuildInviteInvalid => 'Ovaj poziv je nevažeći ili je istekao.';

  @override
  String get addGuildCreateTitle => 'Stvori zajednicu';

  @override
  String get addGuildCreateDescription =>
      'Stvorite zajednicu za dopisivanje s prijateljima.';

  @override
  String get addGuildCreateNameLabel => 'Naziv zajednice';

  @override
  String get addGuildCreateSubmit => 'Stvori zajednicu';

  @override
  String get addGuildCreateFailed =>
      'Nije moguće stvoriti zajednicu. Molimo pokušajte ponovno.';

  @override
  String get addGuildCreateClaimTitle => 'Preuzmite svoj račun';

  @override
  String get addGuildCreateClaimDescription =>
      'Morate preuzeti svoj račun prije nego što možete stvoriti zajednicu.';

  @override
  String get addGuildCreateVerifyTitle => 'Potvrdite svoju e-poštu';

  @override
  String get addGuildCreateVerifyDescription =>
      'Morate potvrditi svoju adresu e-pošte prije nego što možete stvoriti zajednicu.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animirane ikone nisu podržane prilikom stvaranja nove zajednice. Koristite statičnu sliku.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Stvaranjem zajednice prihvaćate da ćete slijediti i pridržavati se ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Smjernice zajednice za $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Ovo je instanca s jednom zajednicom, stoga se ne mogu stvarati dodatne zajednice.';

  @override
  String get addGuildCreateChangeIcon => 'Promijeni ikonu';

  @override
  String get addGuildCreateIconLabel => 'Ikona zajednice';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10 MB. Preporučeno: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Zalijepite URL predloška s Discorda kako biste uvezli njegovu strukturu u novu zajednicu.';

  @override
  String get addGuildImportUrlLabel => 'URL predloška';

  @override
  String get addGuildImportUrlInvalid =>
      'Unesite važeći Discord URL predloška ili kod.';

  @override
  String get addGuildImportFetchFailed =>
      'Nije uspjelo preuzimanje predloška zajednice. Predložak možda ne postoji ili vanjska usluga nije dostupna.';

  @override
  String get addGuildImportInvalidResponse =>
      'Ovo ne izgleda kao odgovor predloška.';

  @override
  String get addGuildImportTemplateLabel => 'Predložak';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekstualnih, $voiceChannelCount glasovnih, $categoryCount kategorija, $roleCount uloga';
  }

  @override
  String get addGuildImportRemoveIcon => 'Ukloni ikonu';

  @override
  String get addGuildImportTemplateInvalid =>
      'Podaci predloška zajednice su nevažeći ili neispravni.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'Ukloni sve reakcije';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Jeste li sigurni da želite ukloniti sve reakcije iz ove poruke?';

  @override
  String get chatMessagePinConfirm => 'Prikvači';

  @override
  String get chatMessagePinConfirmDescription =>
      'Prikvačite ovu poruku na kanal kako bi je svi vidjeli.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Otkvači poruku';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Vratiti ovu prikvačenu poruku u prošlost?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username je prikvačio $messageLink u ovaj kanal. Pogledajte $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'poruka';

  @override
  String get systemPinMessageAllPinsLink => 'sve prikvačene poruke';

  @override
  String get channelPinsEmptyTitle => 'Nema prikvačenih poruka';

  @override
  String get channelPinsEmptyDescription =>
      'Prikvačene poruke prikazuju se ovdje.';

  @override
  String get channelDetailsFallbackTitle => 'Detalji';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grupni DM · $count člana';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Želite li zatvoriti razgovor s korisnikom $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Napusti $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Postavke kanala';

  @override
  String get channelDetailsGroupSettingsTitle => 'Postavke grupe';

  @override
  String get channelDetailsDmSettingsTitle => 'Postavke izravne poruke';

  @override
  String get channelDetailsInvitePeople => 'Pozovi ljude';

  @override
  String get channelDetailsCopyLink => 'Kopiraj poveznicu';

  @override
  String get channelMenuCopyChannelLink => 'Kopiraj poveznicu kanala';

  @override
  String get channelMenuCopyRedirectLink =>
      'Kopiraj poveznicu za preusmjeravanje';

  @override
  String get channelDetailsAddFriendsToGroup => 'Dodaj prijatelje u grupu';

  @override
  String get channelDetailsGroupInvites => 'Pozivnice za grupu';

  @override
  String get channelDetailsEditChannel => 'Uredi kanal';

  @override
  String get channelDetailsDeleteChannel => 'Izbriši kanal';

  @override
  String get channelSettingsEditCategory => 'Uredi kategoriju';

  @override
  String get channelSettingsTabOverview => 'Pregled';

  @override
  String get channelSettingsTabPermissions => 'Dopuštenja';

  @override
  String get channelSettingsTabInvites => 'Pozivnice';

  @override
  String get channelSettingsTabWebhooks => 'Webhookovi';

  @override
  String get channelSettingsDeleteChannel => 'Izbriši kanal';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Jesi li siguran da želiš izbrisati $channelName? Ovo se ne može poništiti.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Jeste li sigurni da želite izbrisati $categoryName? Ovo se ne može poništiti.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Izbriši kategoriju';

  @override
  String get channelSettingsChannelUpdated => 'Kanal ažuriran';

  @override
  String get channelSettingsChannelName => 'Naziv kanala';

  @override
  String get channelSettingsCategoryName => 'Naziv kategorije';

  @override
  String get channelSettingsMyCategory => 'Moja kategorija';

  @override
  String get categoryExpandCategory => 'Proširi kategoriju';

  @override
  String get categoryCollapseCategory => 'Sažmi kategoriju';

  @override
  String get categoryExpandAllCategories => 'Proširi sve kategorije';

  @override
  String get categoryCollapseAllCategories => 'Sažmi sve kategorije';

  @override
  String get categoryMuteCategory => 'Isključi obavijesti za kategoriju';

  @override
  String get categoryUnmuteCategory => 'Uključi obavijesti za kategoriju';

  @override
  String get categoryCopyCategoryId => 'Kopiraj ID kategorije';

  @override
  String get categoryIdCopied => 'ID kategorije kopiran';

  @override
  String get channelSettingsChannelNamePlaceholder => 'općenito';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://primjer.com';

  @override
  String get channelSettingsTopic => 'Tema kanala';

  @override
  String get channelSettingsTopicPlaceholder => 'Dodajte temu ovom kanalu';

  @override
  String get channelSettingsInsertEmoji => 'Umetni emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Tema kanala je predugačka.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Skratite temu i pokušajte ponovno.';

  @override
  String get channelSettingsSlowmode => 'Usporeni način rada';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Vrijeme čekanja između poruka. \"$bypassSlowmodePermissionLabel\" može ga zaobići.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Isključeno';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekundi';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuta';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours sati';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour sat';
  }

  @override
  String get channelSettingsVoiceQuality => 'Kvaliteta glasa';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Veća brzina prijenosa = bolja kvaliteta i veća upotreba propusnosti.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Ograničenje broja sudionika';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Najviše članova koji se mogu pridružiti odjednom. 0 znači neograničeno.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sudionika',
      one: '1 sudionik',
      zero: '∞ Bez ograničenja',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Ograničenje broja veza';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maksimalan broj aktivnih veza koje jedan član može održavati u ovom kanalu.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veza',
      one: '1 veza',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Glasovna regija';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Odaberi glasovnu regiju za ovaj kanal. Automatski koristi najbližu regiju.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatski';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nije moguće učitati glasovne regije';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Pokušajte ponovno za trenutak.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Zameni postavku razine $scopeLevel za ovaj kanal. Sadržaj za odrasle prikazuje se iza zaštite prije ulaska.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Naslijedi';

  @override
  String get channelSettingsMatureContentOn => 'Uključeno';

  @override
  String get channelSettingsMatureContentOff => 'Isključeno';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Označi ovaj kanal kao sadržaj za odrasle.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Ostavite ovaj kanal otvorenim za sadržaj za odrasle.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Naslijeđeno iz $inheritedSourceLabel: uključeno';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Naslijeđeno od $inheritedSourceLabel: isključeno';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategorija';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Zajednica';

  @override
  String get channelSettingsContentWarningToggle =>
      'Prikaži upozorenje o sadržaju u ovom kanalu';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Prikazuje upit za pristanak prije ulaska u ovaj kanal.';

  @override
  String get channelSettingsContentWarningText =>
      'Prilagođeni tekst upozorenja';

  @override
  String get channelSettingsContentWarningDefault =>
      'Ovo sadrži osjetljiv sadržaj.';

  @override
  String get channelSettingsUnknownRole => 'Nepoznata uloga';

  @override
  String get channelSettingsUnknownUser => 'Nepoznat korisnik';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Nadjačavanja pristupa';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Uredi pristup za $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Natrag na nadjačavanja';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Konfigurirajte osnovni pristup za ovaj kanal';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Konfigurirajte iznimke za ovu ulogu';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Konfigurirajte iznimke za ovog člana';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Pretražite dopuštenja…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Pristup kanalu ažuriran';

  @override
  String get channelSettingsPermissionsTitle => 'Kontrola pristupa';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ovaj kanal je usklađen s nadređenom kategorijom ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ovaj kanal nije usklađen s nadređenom kategorijom ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Sinkroniziraj s kategorijom';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal sinkroniziran s nadređenom kategorijom';

  @override
  String get channelSettingsPermissionsAddOverride => 'Dodaj nadjačavanje';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Pretražite uloge ili članove…';

  @override
  String get channelSettingsDeleteInvite => 'Izbriši pozivnicu';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Izbrisati ovu pozivnicu? Ne može se poništiti.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopiraj kod pozivnice';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopiraj URL pozivnice';

  @override
  String get channelSettingsWebhookCreated => 'Webhook izrađen';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Stvaranje webhooka nije uspjelo';

  @override
  String get channelSettingsCreateWebhook => 'Stvori webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Upravljajte poveznicama za pozivnice na ovom kanalu.';

  @override
  String get channelSettingsInvitesCreate => 'Stvori pozivnicu';

  @override
  String get channelSettingsInvitesEmpty => 'Nema poveznica za pozivnice';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ovaj kanal još nema poveznica za pozivnice. Stvorite jednu kako biste pozvali ljude u ovaj kanal.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Došlo je do pogreške prilikom učitavanja poveznica za pozivnice za ovaj kanal. Pokušajte ponovno.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Upravljajte dolaznim webhookovima koji mogu objavljivati poruke u ovom kanalu.';

  @override
  String get channelSettingsWebhooksEmpty => 'Nema webhookova';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Nema konfiguriranih webhookova za ovaj kanal. Stvorite webhook kako biste vanjskim aplikacijama omogućili objavljivanje poruka.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ovaj kanal ne podržava webhookove.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Za pregled i uređivanje webhookova za ovaj kanal potrebna vam je dozvola \"$permission\".';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Učitavanje webhookova nije uspjelo';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Došlo je do pogreške prilikom učitavanja webhookova za ovaj kanal. Pokušajte ponovno.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Stvorio/la $creator $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Učitaj sliku';

  @override
  String get channelSettingsWebhooksRemove => 'Ukloni';

  @override
  String get channelSettingsWebhooksName => 'Naziv';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Naziv webhooka';

  @override
  String get channelSettingsWebhooksChannel => 'Kanal';

  @override
  String get channelSettingsWebhooksUrl => 'URL webhooka';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopiraj URL webhooka';

  @override
  String get channelSettingsWebhooksDelete => 'Izbriši webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nije moguće izbrisati ovaj webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Izbrisati ovaj webhook? Ne može se poništiti.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Pokušajte ponovno za trenutak.';

  @override
  String get channelMenuOpenChat => 'Otvori čavrljanje';

  @override
  String get channelMenuDuplicateChannel => 'Dupliciraj kanal';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Novi kanal preuzet će dopuštenja kanala $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Novi glasovni kanal preuzet će dopuštenja, ograničenje korisnika i brzinu prijenosa kanala $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Premjesti u kategoriju';

  @override
  String get channelMenuNoCategory => 'Bez kategorije';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorija je puna';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Ova kategorija već sadrži maksimalan broj od $maxChannelsPerCategory kanala.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Poništi stanje sporazuma o zrelom sadržaju';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Izbrisati vaše poruke u ovom kanalu?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Ovo će trajno izbrisati svaku poruku koju ste ikada poslali u ovom kanalu. Ovo se ne može poništiti.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Izbriši moje poruke';

  @override
  String get channelMenuDeletedYourMessages => 'Izbrisali ste svoje poruke';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nije moguće izbrisati vaše poruke';

  @override
  String get channelDetailsSystemMessage => 'Sistemska poruka';

  @override
  String get channelDetailsTextChannel => 'Tekstualni kanal';

  @override
  String get channelDetailsVoiceChannel => 'Glasovni kanal';

  @override
  String get channelDetailsCategory => 'Kategorija';

  @override
  String get channelDetailsLinkChannel => 'Poveži kanal';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation => 'Razgovor utišan';

  @override
  String get channelDetailsUnmutedConversation =>
      'Razgovor je uključio obavijesti';

  @override
  String get channelDetailsMutedChannel => 'Utišani kanal';

  @override
  String get channelDetailsUnmutedChannel => 'Kanal je odzvučen';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Postavke obavijesti ažurirane';

  @override
  String get channelDetailsTabMembers => 'Članovi';

  @override
  String get channelDetailsTabPins => 'Prikvačene poruke';

  @override
  String get channelDetailsActionMute => 'Isključi zvuk';

  @override
  String get channelDetailsActionUnmute => 'Odglumi';

  @override
  String get channelDetailsActionSearch => 'Pretraživanje';

  @override
  String get channelDetailsActionMore => 'Više';

  @override
  String get channelDetailsMembersEmptyTitle => 'Nema članova za prikaz';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Članovi će se pojaviti ovdje nakon što se učitaju podaci zajednice.';

  @override
  String get memberListPermissionDeniedTitle => 'Ne možete vidjeti članove';

  @override
  String get memberListPermissionDeniedBody =>
      'Ne možete vidjeti članove ovog kanala u ovoj zajednici';

  @override
  String get memberListUnavailableTitle => 'Popis članova nedostupan';

  @override
  String get memberListUnavailableBody =>
      'Popisi članova privremeno su nedostupni u ovoj zajednici';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Pribadače se nije moglo učitati';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Članovi s dopuštenjem \"Prikači poruke\" mogu prikvačiti poruke koje će svi vidjeti.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Poruke u ovom chatu može prikvačiti svatko kako bi ih svi vidjeli.';

  @override
  String get channelDetailsPinsEndReached => 'Došli ste do kraja';

  @override
  String get channelHeaderPinnedMessages => 'Prikvačene poruke';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Priznačene poruke, nepročitane';

  @override
  String get channelHeaderMemberList => 'Popis članova';

  @override
  String get channelHeaderInbox => 'Pristigla pošta';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Postavke obavijesti, utišano';

  @override
  String get channelHeaderOpenDetails => 'Otvori pojedinosti kanala';

  @override
  String get channelDetailsSearchTitle => 'Pretraživanje';

  @override
  String get channelDetailsSearchHint => 'Pretraži poruke';

  @override
  String get channelDetailsSearchFilterFrom => 'Od';

  @override
  String get channelDetailsSearchFilterHas => 'Sadrži';

  @override
  String get channelDetailsSearchFilterIn => 'U';

  @override
  String get channelDetailsSearchFilterMentions => 'Spominjanja';

  @override
  String get channelDetailsSearchFilterMore => 'Više';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktivno';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanala';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count korisnika';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Korisnik';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtriraj po kanalu';

  @override
  String get channelDetailsSearchChannelsHint => 'Pretražite kanale';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nema pronađenih kanala';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Prikačeno';

  @override
  String get channelDetailsSearchPinnedTrue => 'Samo prikvačeno';

  @override
  String get channelDetailsSearchPinnedFalse => 'Isključi prikvačene';

  @override
  String get channelDetailsSearchClearFilter => 'Očisti';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Vrsta autora';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Datum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Način datuma';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Odaberi datum';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Poveži naziv hosta';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Naziv datoteke sadrži';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Datotečni nastavak';

  @override
  String get channelDetailsSearchContentPoll => 'Anketa';

  @override
  String get channelDetailsSearchContentPollDescription => 'Poruke s anketom';

  @override
  String get channelDetailsSearchContentForward => 'Proslijedi';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Proslijeđene poruke';

  @override
  String get channelDetailsSearchFilterSort => 'Sortiranje';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtri pretraživanja';

  @override
  String get channelHeaderSearchRecentTitle => 'Nedavna pretraživanja';

  @override
  String get channelHeaderSearchUsersTitle => 'Korisnici';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanali';

  @override
  String get channelHeaderSearchValuesTitle => 'Vrijednosti';

  @override
  String get channelHeaderSearchDatesTitle => 'Datumi';

  @override
  String get channelHeaderSearchDefaultBadge => 'Zadano';

  @override
  String get channelHeaderSearchClearHistory => 'Očisti';

  @override
  String get channelSearchRemoveRecent => 'Ukloni iz nedavnih pretraživanja';

  @override
  String get channelSearchFiltersButton => 'Filtri';

  @override
  String get channelSearchFilterMenuTitle => 'Filtriraj rezultate';

  @override
  String get channelSearchFilterFromLabel => 'Od određene osobe';

  @override
  String get channelSearchFilterMentionsLabel => 'Spominje određenu osobu';

  @override
  String get channelSearchFilterHasLabel =>
      'Sadrži poveznicu, datoteku ili ugrađeni sadržaj';

  @override
  String get channelSearchFilterInLabel => 'U određenom kanalu';

  @override
  String get channelSearchFilterDuringLabel => 'Poslano na određeni datum';

  @override
  String get channelSearchFilterBeforeLabel => 'Poslano prije datuma';

  @override
  String get channelSearchFilterAfterLabel => 'Poslano nakon datuma';

  @override
  String get channelSearchFilterPinnedLabel => 'Prikvačeno ili neprikvačeno';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Prema vrsti autora';

  @override
  String get channelSearchDateToday => 'Danas';

  @override
  String get channelSearchDateYesterday => 'Jučer';

  @override
  String get channelSearchTabMessages => 'Poruke';

  @override
  String get channelSearchTabImages => 'Slike';

  @override
  String get channelSearchTabPins => 'Prikvačene poruke';

  @override
  String get channelSearchTabLinks => 'Poveznice';

  @override
  String get channelSearchTabFiles => 'Datoteke';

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
  String get channelHeaderSearchFilterDescFrom => 'korisnik';

  @override
  String get channelHeaderSearchFilterDescMentions => 'korisnik';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, unos, slika, video, zvuk, datoteka, naljepnica, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'datum ili raspon datuma';

  @override
  String get channelHeaderSearchFilterDescOn => 'datum ili raspon datuma';

  @override
  String get channelHeaderSearchFilterDescDuring => 'datum ili raspon datuma';

  @override
  String get channelHeaderSearchFilterDescAfter => 'datum ili raspon datuma';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'točno ili netočno';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'korisnik, bot ili webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'naziv hosta, npr. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => 'dio naziva privitka';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'nastavak datoteke, npr. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'vrijeme ili relevantnost';

  @override
  String get channelHeaderSearchFilterDescOrder => 'uzlazno ili silazno';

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
      other: '$countString rezultata',
      one: '1 rezultat',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtriraj po korisniku';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtriraj po sadržaju';

  @override
  String get channelDetailsSearchSortBy => 'Sortiraj rezultate po';

  @override
  String get channelDetailsSearchIn => 'Pretraži u';

  @override
  String get channelDetailsSearchEmptyTitle => 'Pretraži ovaj razgovor';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Unesite tekst, autora ili filtar sadržaja za pretraživanje poruka.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Poruke se indeksiraju';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Pokušajte ponovno uskoro nakon što pretraživanje završi indeksiranje ovog opsega.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Nema rezultata';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Isprobajte drugačije pojmove za pretraživanje ili filtre.';

  @override
  String get channelDetailsMembersOnline => 'Na mreži';

  @override
  String get channelDetailsMembersOffline => 'Izvan mreže';

  @override
  String get channelDetailsMemberYou => 'Vi';

  @override
  String get channelDetailsSearchUsersHint => 'Pretražite korisnike';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Upišite za pretraživanje članova';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nema pronađenih korisnika';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Nema dostupnih korisnika';

  @override
  String get channelDetailsDone => 'Gotovo';

  @override
  String get channelDetailsHasFilterPrompt => 'Prikaži poruke koje sadrže:';

  @override
  String get channelDetailsRetry => 'Ponovi';

  @override
  String get channelDetailsPinnedMessageTitle => 'Priznata poruka';

  @override
  String get channelDetailsSearchResultTitle => 'Rezultat pretraživanja';

  @override
  String get channelDetailsJumpToMessage => 'Skoči na poruku';

  @override
  String get channelDetailsUnpinMessage => 'Otkvači poruku';

  @override
  String get channelDetailsCopyMessageLink => 'Kopiraj poveznicu poruke';

  @override
  String get channelDetailsCopyMessageId => 'Kopiraj ID poruke';

  @override
  String get channelDetailsMessageUnpinned => 'Poruka otkvačena';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Trenutna zajednica';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Trenutačna izravna poruka';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Sve zajednice';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Samo sve izravne poruke';

  @override
  String get channelDetailsSearchScopeAllDms => 'Sve izravne poruke';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Samo otvorene izravne poruke';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Otvorene izravne poruke';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Sve izravne poruke + zajednice';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Otvorene izravne poruke + zajednice';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Pretraživanje samo u trenutačnoj zajednici';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Pretraživanje samo u trenutačnoj izravnoj poruci';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'U svim zajednicama u kojima se trenutno nalazite';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Samo u svim izravnim porukama u kojima ste ikada bili';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'U svim izravnim porukama u kojima ste ikada bili';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'U svim izravnim porukama koje trenutno imate otvorene';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'U svim otvorenim izravnim porukama';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'U svim izravnim porukama u kojima ste ikada bili + svim zajednicama u kojima ste trenutno';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'U svim izravnim porukama koje trenutno imate otvorene + svim zajednicama u kojima ste trenutno član';

  @override
  String get channelDetailsSearchSortNewest => 'Prvo najnovije';

  @override
  String get channelDetailsSearchSortOldest => 'Prvo najstarije';

  @override
  String get channelDetailsSearchSortRelevance => 'Najrelevantnije';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Prikaži prvo najnovije poruke';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Prikaži prvo najstarije poruke';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Prikaži prvo najrelevantnije poruke';

  @override
  String get channelDetailsSearchContentImage => 'Prijenos slike';

  @override
  String get channelDetailsSearchContentVideo => 'Prijenos videozapisa';

  @override
  String get channelDetailsSearchContentAudio => 'Prijenos zvuka';

  @override
  String get channelDetailsSearchContentFile => 'Prijenos datoteke';

  @override
  String get channelDetailsSearchContentLink => 'Poveznica';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Pregled poveznice ili ugrađeni sadržaj';

  @override
  String get channelDetailsSearchContentSticker => 'Naljepnica';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Samo prenesene slikovne datoteke';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Samo prenesene videodatoteke';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Samo prenesene audiodatoteke';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Bilo koji preneseni privitak';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Upisani URL u tekstu poruke';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Dohvaćeni pretpregledi i obogaćeni ugrađeni sadržaj, ne prijenosi';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Naljepnica priložena poruci';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count vrste';
  }

  @override
  String get personalNotesTitle => 'Osobne bilješke';

  @override
  String get personalNotesSubtitle =>
      'Vaš privatni prostor za misli i podsjetnike';

  @override
  String groupDmWelcome(String displayName) {
    return 'Dobrodošli u $displayName. Dodajte prijatelje kako biste pokrenuli grupu.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Uredi grupu';

  @override
  String get groupDmWelcomeAddFriends => 'Dodaj prijatelje u grupu';

  @override
  String get dmGroupInvites => 'Pozivnice';

  @override
  String get groupDmEditTitle => 'Uredi grupu';

  @override
  String get groupDmGroupName => 'Naziv grupe';

  @override
  String get groupDmMyGroup => 'Moja grupa';

  @override
  String get groupDmGroupNameMaxLength =>
      'Naziv grupe ne smije prelaziti 100 znakova';

  @override
  String get groupDmGroupIcon => 'Ikona grupe';

  @override
  String get groupDmUploadIcon => 'Učitaj ikonu';

  @override
  String get groupDmChangeIcon => 'Promijeni ikonu';

  @override
  String get groupDmRemoveIcon => 'Ukloni ikonu';

  @override
  String get groupDmUpdated => 'Grupa ažurirana';

  @override
  String get groupDmUpdateFailed =>
      'Nije moguće ažurirati grupu. Pokušajte ponovno.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animirane ikone nisu podržane. Koristite statičnu sliku.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animirane ikone nisu podržane';

  @override
  String get groupDmIconFileTooLargeTitle => 'Datoteka ikone je prevelika';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Datoteka ikone je prevelika. Odaberite datoteku manju od $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nepodržan format ikone';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nepodržana vrsta datoteke.';

  @override
  String get groupDmInvalidImage => 'Nevažeća slika';

  @override
  String get groupDmInvalidImageBody =>
      'Slika nije važeća. Pokušajte s drugom.';

  @override
  String get groupDmAddFriends => 'Dodaj';

  @override
  String get groupDmOrSendInvite => 'ili pošaljite pozivnicu prijatelju:';

  @override
  String get groupDmGenerateInviteLink => 'Generiraj poveznicu za pozivnicu';

  @override
  String get groupDmCreateInvite => 'Stvori';

  @override
  String get groupDmInviteExpires24Hours => 'Vaša pozivnica istječe za 24 sata';

  @override
  String get groupDmAddFriendFailed =>
      'Nije moguće dodati ovog prijatelja u grupu. Pokušajte ponovno.';

  @override
  String get groupDmGroupFull =>
      'Ova je grupa puna. Uklonite nekoga prije dodavanja novih osoba.';

  @override
  String get groupDmRateLimited =>
      'Usporite malo. Pričekajte trenutak pa pokušajte ponovno.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nije moguće generirati poveznicu za pozivnicu. Pokušajte ponovno.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nismo mogli stvoriti poveznicu za pozivnicu. Molimo pokušajte ponovno.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nemaš dopuštenje za stvaranje pozivnice u ovom kanalu.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ova zajednica je dosegla svoje ograničenje pozivnica.';

  @override
  String get groupDmCopyInviteFailed =>
      'Kopiranje poveznice za pozivnicu nije uspjelo';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Samo vlasnik grupe može upravljati pozivnicama.';

  @override
  String get groupDmNoInvitesCreated => 'Nema izrađenih pozivnica';

  @override
  String get groupDmLoadingInvites => 'Učitavanje pozivnica...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Učitavanje pozivnica nije uspjelo. Pokušajte ponovno.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Opozvati ovu pozivnicu? Ne može se poništiti.';

  @override
  String get groupDmInviteRevoked => 'Pozivnica opozvana';

  @override
  String get groupDmRemoveFromGroup => 'Ukloni iz grupe';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Ukloniti $userName iz grupe?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Ukloni';

  @override
  String get groupDmRemovedFromGroup => 'Uklonjen/a iz grupe';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName je i dalje u grupi. Pokušajte ponovno za trenutak.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Stvorio/la $name. Istječe za $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Ovo je početak $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Poruči sam/a sebi';

  @override
  String channelComposerHint(String channelName) {
    return 'Poruka u #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Poruka @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Poruka za $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grupa poruka';

  @override
  String get composerHint => 'Poruka';

  @override
  String get composerOpenExpressionPicker => 'Otvori birač emotikona';

  @override
  String get composerShowKeyboard => 'Prikaži tipkovnicu';

  @override
  String get composerCloseAttachmentPanel => 'Zatvori odabir privitaka';

  @override
  String get composerSendMessage => 'Pošalji poruku';

  @override
  String get chatAttachmentPanelPhotos => 'Fotografije';

  @override
  String get chatAttachmentPanelFiles => 'Datoteke';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Potreban pristup fotogaleriji';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Dopusti pristup fotogaleriji za pregledavanje i dodavanje nedavnih fotografija i videozapisa.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Otvori postavke';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Ovdje su prikazane samo fotografije i videozapisi koje ste odabrali podijeliti.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Upravljaj';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', šalje se';

  @override
  String get messageAccessibilityFailedSuffix => ', nije poslano';

  @override
  String get messageAccessibilityAttachmentSummary => 'privitak';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count privitaka';
  }

  @override
  String get messageAccessibilityImageSummary => 'slika';

  @override
  String get messageAccessibilityVideoSummary => 'videozapis';

  @override
  String get messageAccessibilityAudioSummary => 'audio datoteka';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'naljepnica $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'datoteka $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'attachment sa spojlerom';

  @override
  String get messageAccessibilityEmbedSummary => 'ugrađeni sadržaj';

  @override
  String get messageAccessibilityEmptySummary => 'poruka';

  @override
  String get personalNotesPrivateSpace => 'Vaš privatni prostor';

  @override
  String get purgePersonalNotes => 'Izbriši osobne bilješke';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Ovo će trajno izbrisati svaku poruku i privitak u vašim osobnim bilješkama. Ovo se ne može poništiti.';

  @override
  String get purgePersonalNotesConfirmButton => 'Izbriši';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Izbrisano $count poruka iz osobnih bilješki';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Osobne bilješke već su bile prazne';

  @override
  String get purgePersonalNotesFailed => 'Nije moguće obrisati osobne bilješke';

  @override
  String get userSettingsGroupYourAccount => 'Vaš račun';

  @override
  String get userSettingsGroupBilling => 'Naplata';

  @override
  String get userSettingsGroupApplication => 'Aplikacija';

  @override
  String get userSettingsGroupDeveloper => 'Za programere';

  @override
  String get userSettingsGroupStaffOnly => 'Samo za osoblje';

  @override
  String get userSettingsSearchPlaceholder => 'Pretraži postavke...';

  @override
  String get userSettingsSearchClear => 'Očisti pretragu';

  @override
  String get userSettingsSearchNoResults => 'Nema pronađenih postavki';

  @override
  String get userSettingsCopyLinkToSection => 'Kopiraj poveznicu na odjeljak';

  @override
  String get userSettingsCopyLinkToPage => 'Kopiraj poveznicu na stranicu';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Stranica $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sigurnost i prijava';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Pokloni';

  @override
  String get giftSettingsClaimAccountTitle => 'Preuzmite svoj račun';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Preuzmite svoj račun za iskorištavanje ili upravljanje Plutonium kodovima za poklone.';

  @override
  String get giftSettingsRedeemTitle => 'Iskoristi poklon';

  @override
  String get giftSettingsRedeemDescription =>
      'Unesite poklon-kod za iskorištavanje Plutoniuma za svoj račun.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Unesite kod poklona…';

  @override
  String get giftSettingsRedeemButton => 'Iskoristi';

  @override
  String get giftSettingsRedeemSuccess =>
      'Poklon uspješno iskorišten. Uživajte u Plutoniumu.';

  @override
  String get giftSettingsPurchasedTitle => 'Kupljeni pokloni';

  @override
  String get giftSettingsPurchasedDescription =>
      'Upravljajte svojim kupljenim Plutonium kodovima za poklone. Podijelite URL poklona s nekim posebnim ili ga iskoristite za sebe!';

  @override
  String get giftSettingsEmptyTitle => 'Još nema poklona';

  @override
  String get giftSettingsEmptyDescription =>
      'Kupite Plutonium poklon s kartice Plutonium i podijelite ga s prijateljima.';

  @override
  String get giftSettingsGoToPlutonium => 'Idi na Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Učitavanje inventara poklona nije uspjelo';

  @override
  String get giftSettingsLoadFailedDescription => 'Pokušajte ponovno kasnije.';

  @override
  String get giftSettingsTryAgain => 'Pokušaj ponovno';

  @override
  String get giftSettingsGiftUrl => 'URL poklona';

  @override
  String get giftSettingsCopy => 'Kopiraj';

  @override
  String get giftSettingsCopied => 'Kopirano';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Kupljeno $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Iskorišteno $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Iskoristio/la $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ovaj je poklon iskorišten';

  @override
  String get giftSettingsRedeemForYourself => 'Iskoristi za sebe';

  @override
  String get giftSettingsShareWithFriend => 'Podijeli s prijateljem';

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
  String get premiumMonthly => 'Mjesečno';

  @override
  String get premiumYearly => 'Godišnje';

  @override
  String get premiumBuyGift => 'Kupi poklon';

  @override
  String get premiumScrollPrompt =>
      'Pomaknite se prema dolje da biste vidjeli sve pogodnosti uključene u Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Besplatno ili Plutonium';

  @override
  String get premiumFreeColumn => 'Besplatno';

  @override
  String get premiumGiftBannerOne => 'Čeka te novi kod za poklon!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Čeka vas $count novih kodova za poklon!';
  }

  @override
  String get premiumViewGifts => 'Prikaži poklone';

  @override
  String get premiumReadyToUpgrade => 'Spremni za nadogradnju?';

  @override
  String get premiumReadyToBuyGift => 'Želite kupiti poklon?';

  @override
  String get premiumManageSubscription => 'Upravljanje pretplatom';

  @override
  String get premiumRedeemGiftCode => 'Iskoristi kôd poklona';

  @override
  String get premiumGiftBadge => 'Poklon';

  @override
  String get premiumCancelSubscriptionTitle => 'Otkaži pretplatu?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Zadržavate svoje pogodnosti do sljedećeg datuma obnove, a zatim imate razdoblje od 3 dana za ponovnu pretplatu i zadržavanje povijesti pretplate.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Otkaži pretplatu';

  @override
  String get premiumPurchaseHistoryTitle => 'Povijest kupnje';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Vaši nedavni računi. Da biste promijenili način plaćanja pretplate, dodajte ili odaberite jedan u portalu za naplatu i postavite ga kao zadani.';

  @override
  String get premiumManagePaymentMethods => 'Upravljanje načinima plaćanja';

  @override
  String get premiumSelfServeRefundButton => 'Vrati zadnju kupnju';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Kupnjom prihvaćate <terms>Uvjete pružanja usluge</terms> i <privacy>Pravila privatnosti</privacy>.',
      'terms': 'Kupnjom prihvaćate <terms>Uvjete pružanja usluge</terms>.',
      'other': 'Kupnjom prihvaćate <privacy>Pravila privatnosti</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Kupnjom ste prihvatili <terms>Uvjete pružanja usluge</terms> i <privacy>Pravila privatnosti</privacy>.',
      'terms': 'Kupnjom ste prihvatili <terms>Uvjete pružanja usluge</terms>.',
      'other': 'Kupnjom ste prihvatili <privacy>Pravila privatnosti</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Uvjeti pružanja usluge</terms> i <privacy>Pravila privatnosti</privacy>',
      'terms': '<terms>Uvjeti pružanja usluge</terms>',
      'other': '<privacy>Pravila privatnosti</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktivno do $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Otkazivanje';

  @override
  String premiumCancelsOn(String date) {
    return 'Poništava se $date. Pogodnosti ostaju aktivne do tada.';
  }

  @override
  String get premiumReactivateSubscription => 'Ponovno aktiviraj';

  @override
  String premiumGiftedUntil(String date) {
    return 'Poklonjeno do $date. Ne obnavlja se automatski.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Vrijeme poklona je isteklo. Pretplatite se kako biste zadržali Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Naplatit ćemo vam odmah. Preostalo poklon vrijeme dodaje se nakon plaćenog razdoblja, tako da se ništa neće izgubiti.';

  @override
  String get premiumComparisonFeatureColumn => 'Značajka';

  @override
  String get premiumDisclaimerRefund =>
      'Samoposlužni povrat novca dostupan je unutar 3 dana od plaćanja, jednom svakih 30 dana. Povratom novca za pretplatu, pretplata se otkazuje. Kupci iz EU/EGP-a odriču se prava na odustajanje od kupnje u roku od 14 dana prilikom naplate kako bi odmah pristupili sadržaju. Koristite gumb za povrat novca u aplikaciji umjesto povrata putem banke. Povrati putem banke mogu trajno ograničiti vaš račun. Stripe sigurno obrađuje plaćanje. Nikada ne vidimo cijeli broj vaše kartice.';

  @override
  String get premiumTermsOfService => 'Uvjeti pružanja usluge';

  @override
  String get premiumPrivacyPolicy => 'Pravila privatnosti';

  @override
  String get premiumCheckoutStartFailedTitle => 'Nije moguće pokrenuti naplatu';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Nešto je pošlo po zlu prilikom pokretanja naplate. Pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get premiumPlanUnavailable =>
      'Ovaj plan nije dostupan. Obratite se podršci.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ovaj plan nije dostupan. Obratite se administratorima ove instance.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Cijene u ovoj verziji aplikacije malo su više jer $percent svake uplate odlazi na troškove njezine distribucije.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Dovrši plaćanje';

  @override
  String get premiumCompletePaymentBody =>
      'Sada prelazite na Stripe kako biste dovršili plaćanje. Vratite se u Fluxer nakon što završite.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Odaberite način plaćanja';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Platite automatskim Pixom za autorizaciju ponavljajućih naplata izravno s vašeg brazilskog bankovnog računa. Ili odaberite \"upotrijebi karticu\" za unos kreditne kartice na sljedećem zaslonu Stripe.';

  @override
  String get premiumUsePix => 'Upotrijebi Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Platite putem UPI-ja za postavljanje e-naloga usklađenog s RBI-jem iz vaše indijske banke. Ili odaberite upotrebu kartice za unos kreditne kartice na sljedećem zaslonu Stripe.';

  @override
  String get premiumUseUpi => 'Upotrijebi UPI';

  @override
  String get premiumUseCard => 'Koristi karticu';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nije moguće otvoriti portal za naplatu';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Nešto je pošlo po zlu prilikom otvaranja portala za naplatu. Pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Već ste Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary već uključuje trajni pristup, pa ponavljajuća pretplata nije potrebna. I dalje možete kupovati poklone za druge.';

  @override
  String get premiumExistingSubscriptionTitle => 'Pretplata već postoji';

  @override
  String get premiumExistingSubscriptionBody =>
      'Pronašli smo postojeću pretplatu na Fluxer Plutonium za ovaj račun. Upravljajte njome u sigurnosnom portalu za naplatu kako biste ažurirali podatke o plaćanju ili provjerili status obnove. Ako ste upravo platili, pričekajte minutu i ponovno otvorite ovu stranicu.';

  @override
  String get premiumPurchasesDisabledTitle => 'Kupnja nije dostupna';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Kupnje su onemogućene za ovaj račun. Obratite se na $supportEmail ako ovo izgleda pogrešno.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Kupnje su onemogućene za ovaj račun. Obratite se administratorima ove instance ako ovo izgleda pogrešno.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Preuzmite svoj račun za kupnju Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Potrebno je potvrditi svoju e-poštu prije nego što možete kupiti Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Zajednice';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Ograničenje broja znakova u poruci';

  @override
  String get premiumPerkFileUploadSize => 'Veličina datoteke za prijenos';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Korištenje animiranih emojija';

  @override
  String get premiumPerkVideoQuality => 'Kvaliteta videa';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animirani avatari i naslovne slike profila';

  @override
  String get premiumPerkEarlyAccess => 'Rani pristup novim značajkama';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30 fps';

  @override
  String get premiumPerkVideoQualityStock => 'Do 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly ili $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'ili';

  @override
  String get storePlutoniumManageHeading => 'Vaša pretplata';

  @override
  String get storePlutoniumCompareProfile =>
      'Zaseban profil za svaku zajednicu';

  @override
  String get storePlutoniumCompareBadge =>
      'Značka pretplatnika na vašem profilu';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Pozadine videopoziva koje možete spremiti';

  @override
  String get storePlutoniumCompareCommunities =>
      'Zajednice kojima se možete pridružiti';

  @override
  String get storePlutoniumCompareCharacters => 'Znakova u jednoj poruci';

  @override
  String get storePlutoniumCompareUpload =>
      'Najveća datoteka koju možete prenijeti';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Koristite animirane emojije u porukama';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Koristite prilagođene emojije i naljepnice u bilo kojoj zajednici';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animirani avatar i naslovna slika profila';

  @override
  String get storePlutoniumCompareThemes => 'Prilagođene teme za aplikaciju';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary =>
      'Saznajte više o programu Visionary.';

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
      'Prilagođeni emojiji i naljepnice u bilo kojem chatu';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animirani profil, značka i odabrani četveroznamenkasti broj';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Zaseban profil za svaku zajednicu';

  @override
  String get storePlutoniumHighlightsMore => 'I više';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Automatski se obnavlja putem Google Playa dok ne otkažete.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Automatski se obnavlja putem App Storea dok ne otkažete.';

  @override
  String get storePlutoniumAppleEula =>
      'Appleovi standardni Uvjeti korištenja (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Vrati kupnje';

  @override
  String get storePlutoniumRestoreDone =>
      'Vaša pretplata na Plutonium je vraćena.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Za ovaj Apple Account nema pretplate na Plutonium koju bi se moglo vratiti.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Vraćanje kupnji nije uspjelo. Pokušajte ponovno za trenutak.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Već imate pretplatu na Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account na ovom uređaju već plaća Plutonium za drugi Fluxer račun.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium nije dodan';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store je potvrdio vašu kupnju, ali Plutonium nije bilo moguće dodati ovom računu. Dodirnite „Vrati kupnje“ kako biste pokušali ponovno ili se obratite podršci ako i dalje ne radi.';

  @override
  String get storePlutoniumWaiting =>
      'Primili smo kupnju. Plutonium će se prikazati ovdje nakon aktivacije.';

  @override
  String get storePlutoniumApprovalPending =>
      'Vaša kupnja čeka odobrenje. Plutonium se dodaje vašem računu nakon što je odobrena.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nije moguće učitati planove za Plutonium. Provjerite vezu i pokušajte ponovno.';

  @override
  String get storePlutoniumRetry => 'Pokušaj ponovno';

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
      'Visionary već uključuje trajni pristup, tako da ponavljajuća pretplata nije potrebna.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Nadzorna ploča privatnosti';

  @override
  String get userSettingsNavAuthorizedApps => 'Autorizirane aplikacije';

  @override
  String get userSettingsNavBlockedUsers => 'Blokirani korisnici';

  @override
  String get userSettingsNavLinkedDevices => 'Povezani uređaji';

  @override
  String get userSettingsNavConnections => 'Povezani računi';

  @override
  String get userSettingsNavLookAndFeel => 'Izgled i dojam';

  @override
  String get userSettingsNavAccessibility => 'Pristupačnost';

  @override
  String get userSettingsNavChat => 'Čavrljanje';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio i video';

  @override
  String get userSettingsNavShortcuts => 'Prečaci';

  @override
  String get audioAndVideoAudioSectionTitle => 'Zvuk';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Konfigurirajte mikrofon, zvučnike i obradu glasa.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Videozapis';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Prilagodite kvalitetu kamere i dijeljenja zaslona.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Ponašanje tijekom poziva';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Upravljajte upitima za potvrdu tijekom glasovnih i videopoziva.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Ulazni uređaj';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Izlazni uređaj';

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
  String get audioAndVideoDefaultDeviceLabel => 'Zadano';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Upotrijebi zvučnik';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Kad je isključeno, zvuk se reproducira putem slušalice ili povezanih slušalica.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Glasnoća ulaza';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Glasnoća izlaza';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Obrada glasa';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Fokusirani glas';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Preporučeno. Pročišćava mikrofon za jasan govor.';

  @override
  String get audioAndVideoDirectInputLabel => 'Izravan unos';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Šalje vaš zvuk netaknut. Najbolje ako koristite vanjski audio softver.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Prilagođeno';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Sami prilagodite svaku postavku: potiskivanje buke, poništavanje jeke i pojačanje.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Suzbijanje buke';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Ništa';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Poništavanje jeke';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatska kontrola pojačanja';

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
  String get audioAndVideoMicTestSectionTitle => 'Test mikrofona';

  @override
  String get audioAndVideoMicTestStartLabel => 'Pokreni test mikrofona';

  @override
  String get audioAndVideoMicTestStopLabel => 'Zaustavi test mikrofona';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Zrcali kameru';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kvaliteta kamere';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kvaliteta dijeljenja zaslona';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Broj sličica u sekundi';

  @override
  String get audioAndVideoFrameRate15Label => '15 FPS';

  @override
  String get audioAndVideoFrameRate30Label => '30 FPS';

  @override
  String get audioAndVideoFrameRate60Label => '60 FPS';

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
      'Ne pitaj kad skrivam svoju kameru';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nemoj pitati kad skrivam dijeljenje zaslona';

  @override
  String get userSettingsNavNotifications => 'Obavijesti';

  @override
  String get notificationsGeneralSectionTitle => 'Općenito';

  @override
  String get notificationsEnableNotificationsLabel => 'Omogući obavijesti';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Primajte obavijesti kada dobijete poruke. Možda ćete morati dopustiti obavijesti za $productName u postavkama uređaja. Za kontrole po kanalu/zajednici otvorite postavke obavijesti iz izbornika zajednice.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Omogući obavijesti na radnoj površini';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Koristi centar za obavijesti OS-a. Za kontrole po kanalu/zajednici, desnom tipkom miša kliknite ikonu zajednice i otvorite postavke obavijesti.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Istek vremena neaktivnosti push obavijesti';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName izbjegava slanje push obavijesti na vaše mobilne uređaje dok ste za računalom. Odaberite koliko dugo morate biti neaktivni na računalu prije nego što počnete primati push obavijesti.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuta';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Postavke spominjanja';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Postavke spominjanja u odgovorima';

  @override
  String get notificationsMentionNoPreferenceName => 'Bez preferencija';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Uz @spominjanje';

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
  String get notificationsMentionPreferNoMentionName => 'Bez @spominjanja';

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
  String get notificationsTtsSectionTitle => 'Obavijesti putem govora';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Omogući reprodukciju govora /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Neka /tts pročita vašu poruku naglas. Onemogućavanjem ove postavke te se naredbe zadržavaju kao običan tekst.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Prilagodi brzinu reprodukcije u ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Pristupačnost';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'Automatsko čitanje poruka';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Pretvara dolazni sadržaj u govor, bez obzira na to je li došao iz /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Svi kanali';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Neka se svaka dolazna poruka pročita naglas, bez obzira na to koji je kanal otvoren.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Samo aktivni kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Čita samo kanal koji gledate. Naracija vas prati između kanala.';

  @override
  String get notificationsTtsModeNeverName => 'Nikad automatski';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Ne čita ništa naglas osim ako netko ručno ne pokrene /tts.';

  @override
  String get notificationsTtsModeAriaLabel => 'Čitaj sve poruke naglas';

  @override
  String get notificationsSoundsSectionTitle => 'Zvukovi';

  @override
  String get notificationsMasterVolumeLabel => 'Glavna glasnoća';

  @override
  String get notificationsMasterVolumeDescription =>
      'Postavlja razinu za svaki zvučni efekt. Nadjačavanja za pojedine zvukove zanemaruju ovu postavku.';

  @override
  String get notificationsResetToDefaultVolume => 'Vrati na zadanu glasnoću';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Isključi sve zvukove obavijesti';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Vaše postojeće postavke zvuka obavijesti bit će zadržane.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Prikaži više zvučnih efekata';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Prikaži manje zvučnih efekata';

  @override
  String get notificationsPreviewSound => 'Pretpregled zvuka';

  @override
  String get notificationsPerSoundVolumeTitle => 'Glasnoća pojedinog zvuka';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Postavite prilagođene glasnoće za pojedinačne zvukove. Zvukovi bez nadjačavanja prate glavnu glasnoću.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktivne prilagodbe glasnoće za vlastite zvukove: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Slijedi glavno • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Vrati $label na glavnu glasnoću';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Poništi sve prilagodbe glasnoće';

  @override
  String notificationsMuteSound(String label) {
    return 'Isključi zvuk za $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Uključi zvuk za $label';
  }

  @override
  String get notificationsSoundMessage => 'Obavijesti o porukama u zajednici';

  @override
  String get notificationsSoundDirectMessage =>
      'Obavijesti o izravnim porukama';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Obavijesti o porukama trenutačnog kanala';

  @override
  String get notificationsSoundMute => 'Isključivanje mikrofona';

  @override
  String get notificationsSoundUnmute => 'Uključivanje mikrofona';

  @override
  String get notificationsSoundDeaf => 'Isključivanje zvuka';

  @override
  String get notificationsSoundUndeaf => 'Uključivanje zvuka';

  @override
  String get notificationsSoundUserJoin => 'Korisnik se pridružuje kanalu';

  @override
  String get notificationsSoundUserLeave => 'Korisnik napušta kanal';

  @override
  String get notificationsSoundUserMove => 'Korisnik je premjestio kanal';

  @override
  String get notificationsSoundViewerJoin =>
      'Gledatelj se pridružuje prijenosu';

  @override
  String get notificationsSoundViewerLeave => 'Gledatelj napušta prijenos';

  @override
  String get notificationsSoundVoiceDisconnect => 'Glasovna veza prekinuta';

  @override
  String get notificationsSoundIncomingRing => 'Dolazni poziv';

  @override
  String get notificationsSoundCameraOn => 'Kamera uključena';

  @override
  String get notificationsSoundCameraOff => 'Kamera isključena';

  @override
  String get notificationsSoundScreenShareStart => 'Početak dijeljenja zaslona';

  @override
  String get notificationsSoundScreenShareStop =>
      'Završetak dijeljenja zaslona';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nije moguće ažurirati vremensko ograničenje push obavijesti. Pokušajte ponovno.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nije moguće ažurirati preferencu za spominjanje. Pokušajte ponovno.';

  @override
  String get notificationsPermissionDeniedTitle => 'Obavijesti blokirane';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nismo mogli omogućiti obavijesti. Dopustite dopuštenje za obavijesti da biste nastavili.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Pružatelj push obavijesti';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributer';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nije odabrano';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Odaberite distributera';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Promijeni push distributera';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Pristupnik';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push prijenosnik';

  @override
  String get notificationsPushDeliveryRelayInUse => 'U upotrebi';

  @override
  String get notificationsPushDeliveryRelayOff => 'Isključeno';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Ne koristi se';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Prijenosnik push obavijesti';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider isporučuje push obavijesti samo preko vlastite usluge, pa obavijesti za ovaj uređaj idu kroz Fluxerov prijenosnik.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Koristi Fluxerov push prijenosnik';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Ako ovo isključiš, push registracija ovog uređaja se uklanja i uređaj prestaje primati push obavijesti.';

  @override
  String get pushRelayConsentTitle => 'Prijenosnik push obavijesti';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider isporučuje push obavijesti samo preko vlastite usluge, pa obavijesti za ovaj uređaj idu kroz Fluxerov prijenosnik.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Prihvati ';

  @override
  String get pushRelayConsentNoticeLink =>
      'obavijest o privatnosti push prijenosnika';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' kako bi uključio push obavijesti na ovom uređaju. Dovoljno je prihvatiti jednom po uređaju.';

  @override
  String get pushRelayConsentAgree => 'Prihvati i nastavi';

  @override
  String get pushRelayConsentDecline => 'Ne sada';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Jezik i vrijeme';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Jezik sučelja';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Odaberite jezik koji će se koristiti u cijeloj aplikaciji';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format vremena';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Odaberite kako će se prikazivati vrijeme u aplikaciji';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Odabir formata vremena';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatski';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-satni';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-satni';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Format vremena prema jeziku aplikacije: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Format vremena sustava: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Koristi regionalne postavke sustava za format vremena';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nije uspjelo ažuriranje formata vremena';

  @override
  String get userSettingsNavDefaultApps => 'Zadane aplikacije';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Web-preglednik';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Odaberite koji će preglednik otvoriti kada dodirnete poveznicu.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Ako je aplikacija instalirana za neku web-lokaciju, poveznice će se prvo otvoriti u toj aplikaciji.';

  @override
  String get defaultAppsWebBrowserInApp => 'Ugrađeni preglednik';

  @override
  String get defaultAppsWebBrowserExternal => 'Vanjski preglednik';

  @override
  String get userSettingsNavAppIcon => 'Ikona aplikacije';

  @override
  String get appIconSectionTitle => 'Ikona aplikacije';

  @override
  String get appIconSectionDescription =>
      'Odaberite ikonu koja će se prikazati na početnom zaslonu.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Odaberite koja se ikona prikazuje na početnom zaslonu. Promjena ikone ponovno pokreće aplikaciju.';

  @override
  String get appIconAndroidChangeTitle => 'Promijeniti ikonu aplikacije?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer će se ponovno pokrenuti kako bi primijenio novu ikonu na početnom zaslonu.';

  @override
  String get appIconAndroidChangeConfirm => 'Promijeni ikonu';

  @override
  String get appIconOptionDefault => 'Zadano';

  @override
  String get appIconOptionStarfield => 'Zvjezdano polje';

  @override
  String get appIconOptionSweden => 'Švedska';

  @override
  String get appIconOptionGreyscale => 'Sivi tonovi';

  @override
  String get appIconOptionRainbow => 'Duga';

  @override
  String get appIconOptionWaves => 'Valovi';

  @override
  String get appIconOptionChromaticAberration => 'Kromatska aberacija';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistička';

  @override
  String get appIconOptionGreyscaleBrutalist =>
      'Brutalistička u sivim tonovima';

  @override
  String get appIconUnsupported =>
      'Promjena ikone aplikacije nije dostupna na ovom uređaju.';

  @override
  String get userSettingsNavAdvanced => 'Napredno';

  @override
  String get advancedPerformanceReportingTitle =>
      'Izvješćivanje o performansama';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Pomozite Fluxeru ispraviti pogreške u ovoj aplikaciji dijeljenjem podataka o rušenjima i performansama. Ovo je prema zadanim postavkama isključeno.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Šalji izvješća o rušenju i performansama';

  @override
  String get advancedCrashReportingDescription =>
      'Izvješća idu u Fluxerov sustav za praćenje pogrešaka, čak i kada ste prijavljeni na drugu instancu. Povezana su s nasumičnim ID-om ove instalacije i ne sadrže ID vašeg računa, nazive instanci ni sadržaj poruka.';

  @override
  String get observabilityReportingConsentTitle => 'Pomozite ispraviti rušenja';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer se neočekivano zatvorio. Slanjem izvješća o rušenju pomažete nam brže pronaći i ispraviti problem.';

  @override
  String get observabilityReportingConsentBody =>
      'Izvješća sadrže zapise o rušenju, pogreške, podatke o performansama, trajanje mrežnih zahtjeva te zaslone i dodire koji su doveli do problema, povezane s nasumičnim ID-om ove instalacije. Nikada ne sadrže sadržaj poruka i šalju se samo Fluxerovu vlastitom sustavu za praćenje pogrešaka. Ovo možete isključiti u bilo kojem trenutku.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Da biste to kasnije uključili, otvorite Postavke → Napredno → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Šalji izvješća o rušenju';

  @override
  String get observabilityReportingConsentDecline => 'Ne pitaj ponovno';

  @override
  String get observabilityReportingConsentNotNow => 'Ne sada';

  @override
  String get advancedSettingsConfigure => 'Konfiguriraj';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privatnost';

  @override
  String get advancedSettingsCategoryAppearance => 'Izgled';

  @override
  String get advancedSettingsCategoryAccessibility => 'Pristupačnost';

  @override
  String get advancedSettingsCategoryChat => 'Čavrljanje';

  @override
  String get advancedSettingsCategoryMedia => 'Mediji';

  @override
  String get advancedSettingsCategoryVoice => 'Glas';

  @override
  String get advancedSettingsCategoryDeveloper => 'Za programere';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'Omogući odabir teksta';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Dopusti odabir teksta u aplikaciji';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Omogući sličice za brzu navigaciju kroz videozapis';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Sličica ili kadar uživo tijekom pomicanja videozapisa';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptička povratna veza';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Povratne vibracije za dodire i radnje. Neće se sinkronizirati na drugim uređajima.';

  @override
  String get advancedSettingShowNekoLabel => 'Prikaži Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Mačka Neko koja juri za vašim pokazivačem';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Prikaži Neko u polju za unos chata';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animacija zumiranja pri pokretanju';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Smanji logotip pri izlasku sa početnog zaslona';

  @override
  String get advancedSettingSplashQuotesLabel => 'Citati na početnom zaslonu';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Prikaži nasumični citat na početnom zaslonu. Ne sinkronizira se između uređaja.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Savjeti za tipkovnicu';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Savjeti za tipkovne prečace u opisima alata';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Ponašanje pri pridruživanju glasovnom kanalu';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Potvrda ili dvostruki klik za pridruživanje glasovnim kanalima zajednice';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Za pridruživanje glasovnim kanalima potreban je dvostruki klik';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Potvrdi prije pridruživanja glasovnim kanalima';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Automatski pošalji GIF-ove kad su odabrani';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Automatski šalji GIF-ove iz birača bez potvrde';

  @override
  String get advancedSettingMediaButtonsLabel => 'Gumbi za medije';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Prilagodite koje se tipke i indikatori prikazuju na multimedijskim prilozima i ugrađenim sadržajima';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Prenesi privitke prije slanja';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Počnite s prijenosom privitaka čim se dodaju u polje za unos poruke';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Ukloni parametre praćenja iz URL-ova';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automatski uklanja parametre za praćenje iz URL-ova u porukama koje šaljete';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Vjeruj svim vanjskim poveznicama';

  @override
  String get advancedSettingSearchEnginesLabel => 'Tražilice';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Konfigurirajte pretraživače koji se koriste za odabrani tekst';

  @override
  String get advancedSettingTranslatorsLabel => 'Prevoditelji';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfigurirajte pružatelje prijevoda koji se koriste za odabrani tekst';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Obrnuto pretraživanje slika';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Davatelji usluga obrnutog pretraživanja slika';

  @override
  String get advancedSettingMessageActionBarLabel => 'Traka radnji poruke';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Prilagodite traku radnji koja se prikazuje kada prijeđete mišem preko poruka';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Automatsko dovršavanje izraza';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Odaberite što se prikazuje kada upišete dvotočku u polje za unos poruke';

  @override
  String get advancedSettingInputButtonsLabel => 'Gumbi za unos poruke';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Odaberite koje se tipke prikazuju u polju za unos poruka';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Pomakni se na dno prilikom slanja poruke';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Odaberite kako se razgovor nastavlja nakon što pošaljete poruku';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Preskoči potvrdu za \"Označi sve kao pročitano\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Odmah označi sve nepročitane kanale pristigle pošte kao pročitane, bez traženja potvrde';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Sakrij utišane kanale po zadanim postavkama';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Sakrij kanale koje ste utišali iz bočnih traka zajednica';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Prikaži indikator GIF-a';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Prikaži indikator isteka privitka';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Prikaži gumb za brisanje';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Prikaži gumb za preuzimanje';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Prikaži gumb za skrivanje ugrađenog sadržaja';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Prikaži traku radnji poruke';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'Prikaži samo gumb Više';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Prikaži brze reakcije';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Omogući Shift za proširivanje';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Prikaži zadane emojije u automatskom dovršavanju izraza';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Prikaži prilagođene emojije u automatskom dovršavanju izraza';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Prikaži naljepnice u automatskom dovršavanju izraza';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Prikaži gumb za GIF-ove';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Prikaži gumb za naljepnice';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Prikaži gumb za emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Prikaži gumb za slanje';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Prikaži upozorenja za novi uređaj';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Upit pri povezivanju novih audio uređaja';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Kontrole glasnoće veze';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Prikaži klizače glasnoće sudionika za svaki uređaj u glasovnim izbornicima';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Ponašanje pregleda dijeljenja zaslona';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Ponašanje pretpregleda, skočnog prozora i sličice streama';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Kodek za dijeljenje zaslona';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Video kodek za dijeljenje zaslona';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatski (preporučeno)';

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
      'Pauziraj pretpregled mog dijeljenja zaslona u pozadini';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Sakrij sličicu pretpregleda mog streama';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Omogući način rada za razvojne programere';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Omogući način rada za razvojne programere';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Zadana tražilica';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Odaberite koja će se tražilica koristiti prema zadanim postavkama prilikom pretraživanja odabranog teksta.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'Ugrađene tražilice';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Omogućite ili onemogućite ugrađene tražilice. Omogućene tražilice prikazuju se u kontekstnom izborniku poruke kada je tekst odabran.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Prilagođene tražilice';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Dodajte vlastite tražilice s prilagođenim uzorkom URL-a. Upotrijebite \'$query\' kao zamjenu za tekst pretraživanja.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Dodaj tražilicu';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Omogućite barem jednu tražilicu u nastavku.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Ukloni tražilicu';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Zadani prevoditelj';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Odaberite koji će se prevoditelj koristiti prema zadanim postavkama prilikom prevođenja odabranog teksta.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Ugrađeni prevoditelji';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Omogućite ili onemogućite ugrađene prevoditelje. Omogućeni prevoditelji pojavljuju se u kontekstnom izborniku poruke kada je tekst odabran.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Prilagođeni prevoditelji';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Dodajte vlastite prevoditelje s prilagođenim uzorkom URL-a. Upotrijebite \'$query\' kao zamjenu za tekst koji treba prevesti.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Dodaj prevoditelja';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Omogućite barem jednog prevoditelja u nastavku.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Ukloni prevoditelja';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Zadana obrnuta pretraga slika';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Odaberite koju uslugu obrnutog pretraživanja slika želite koristiti kao zadanu pri pretraživanju slike.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Ugrađena obrnuta pretraga slika';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Omogućite ili onemogućite ugrađene pružatelje obrnutog pretraživanja slika. Omogućeni pružatelji prikazuju se u opcijama slika.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Prilagođena obrnuta pretraga slika';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Dodajte vlastite pružatelje pretraživanja slika unazad s prilagođenim uzorkom URL-a. Upotrijebite \'$url\' kao zamjenu za URL slike.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Dodaj obrnuto pretraživanje slika';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Pretraži pomoću $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Prevedi pomoću $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Omogućite barem jednog pružatelja obrnutog pretraživanja slika u nastavku.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Ukloni obrnuto pretraživanje slika';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Dodaj tražilicu';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Uredi tražilicu';

  @override
  String get advancedSettingAddTranslatorTitle => 'Dodaj pružatelja prijevoda';

  @override
  String get advancedSettingEditTranslatorTitle => 'Uredi pružatelja prijevoda';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Dodaj tražilicu za obrnuto pretraživanje slika';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Uredi tražilicu za obrnuto pretraživanje slika';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Naziv';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Uzorak URL-a';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Moja tražilica';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Moj prevoditelj';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Moja obrnuta pretraga slika';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Upotrijebite \'$query\' gdje treba umetnuti tekst za pretraživanje.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Upotrijebi \'$query\' tamo gdje bi se trebao umetnuti tekst za prijevod.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Upotrijebite \'$url\' gdje treba umetnuti URL slike.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Naziv je obavezan.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Uzorak URL-a je obavezan.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL uzorak mora sadržavati zamjenu za \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL uzorak mora sadržavati placeholder \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Uzorak URL-a mora biti važeći URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Dodaj';

  @override
  String get advancedSettingEditSearchProviderAction => 'Uredi';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Ukloni';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Jeste li sigurni da želite ukloniti $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikacije';

  @override
  String get userSettingsNavAppLogs => 'Dnevnici aplikacije';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Pravila privatnosti aplikacije Fluxer';

  @override
  String get userSettingsTitle => 'Postavke';

  @override
  String get userSettingsCopyAppInfo => 'Kopiraj podatke o aplikaciji';

  @override
  String get userSettingsNavDeveloperTools => 'Alati za razvojne programere';

  @override
  String get userSettingsNavLimitsConfig => 'Konfiguracija ograničenja';

  @override
  String get userSettingsNavFeatureFlags => 'Zastavice značajki';

  @override
  String get userSettingsNavHelp => 'Pomoć i podrška';

  @override
  String get userSettingsNavWhatsNew => 'Novosti';

  @override
  String get userSettingsJoinFluxerLabs => 'Pridruži se Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Pošalji povratne informacije';

  @override
  String get userSettingsNavAppLicenses => 'Licence aplikacije';

  @override
  String get userSettingsAppLicensesDescription =>
      'Otvoreni izvorni softver koji koristi ova aplikacija. Ova je aplikacija izgrađena pomoću Fluttera.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nije moguće učitati licence aplikacije.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenci',
      one: '1 licenca',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Odjava';

  @override
  String get userSettingsLogOutConfirmTitle => 'Želite li se odjaviti?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Možete se ponovno prijaviti bilo kada.';

  @override
  String get quickSwitcherTabSearch => 'Pretraživanje';

  @override
  String get quickSwitcherTabFriends => 'Prijatelji';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Pretražite kanale, osobe ili zajednice';

  @override
  String get quickSwitcherSearchFriends => 'Pretražite prijatelje';

  @override
  String get quickSwitcherNoMatchesFound => 'Nema rezultata';

  @override
  String get quickSwitcherEmptyHint =>
      'Pokušajte s drugim imenom ili upotrijebite prefikse @ / # / ! / * za filtriranje rezultata.';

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
  String get quickSwitcherSectionPeople => 'Osobe';

  @override
  String get quickSwitcherSectionTextChannels => 'Tekstualni kanali';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Glasovni kanali';

  @override
  String get quickSwitcherSectionCommunities => 'Zajednice';

  @override
  String get quickSwitcherHomeLabel => 'Početna';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Izravne poruke';

  @override
  String get quickSwitcherUserSettingsLabel => 'Korisničke postavke';

  @override
  String get quickSwitcherNotificationsLabel => 'Obavijesti';

  @override
  String get quickSwitcherBookmarksLabel => 'Oznake';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Ukloni oznaku';

  @override
  String get savedMessagesAddedToast => 'Dodano u oznake';

  @override
  String get savedMessagesRemovedToast => 'Uklonjeno iz oznaka';

  @override
  String get quickSwitcherMentionsLabel => 'Spominjanja';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Još nema prijatelja';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Dodajte prijatelja za početak.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Nijedan prijatelj ne odgovara pretrazi';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Pokušajte s drugim imenom.';

  @override
  String get uiClose => 'Zatvori';

  @override
  String get chatJumpToBottom => 'Skoči na dno';

  @override
  String get chatUnreadDividerNew => 'Novo';

  @override
  String get uiConfirm => 'Potvrdi';

  @override
  String get uiUnderstood => 'Razumijem';

  @override
  String get uiLoading => 'Učitavanje';

  @override
  String get uiSearch => 'Pretraživanje';

  @override
  String get uiStartCall => 'Započni poziv';

  @override
  String get uiStartVideoCall => 'Započni videopoziv';

  @override
  String get uiPlay => 'Reproduciraj';

  @override
  String get uiPause => 'Pauziraj';

  @override
  String get uiDownload => 'Preuzmi';

  @override
  String get uiMoreActions => 'Više radnji';

  @override
  String get uiUnsavedChanges => 'Nespremljene promjene';

  @override
  String get uiReset => 'Poništi';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Otvori birač boja';

  @override
  String get uiSelectPlaceholder => 'Odaberi';

  @override
  String get uiSearchPlaceholder => 'Pretraživanje';

  @override
  String get uiNoOptionsFound => 'Nema rezultata';

  @override
  String get uiDismissNotification => 'Odbaci obavijest';

  @override
  String get uiColorPickerTitle => 'Birač boje';

  @override
  String get mentionConfirmTitle => 'Spomenuti sve?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Ovo će obavijestiti $count članova. Nastaviti?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Ovo će obavijestiti $count članova na mreži. Nastaviti?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Ovo će obavijestiti $count članova s ulogom $roleName. Nastaviti?';
  }

  @override
  String get mentionConfirmButton => 'Spomeni';

  @override
  String get composerEmojiUnavailable => 'Ne možeš koristiti taj emoji ovdje.';

  @override
  String get instanceUrlLabel => 'URL instancea';

  @override
  String get instanceUrlPlaceholder => 'Unesite URL instance (npr. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Koristite fluxer.com za službenu instancu ili točan URL samostalno hostirane instance.';

  @override
  String get resetToDefaultInstance => 'Vrati na Fluxer';

  @override
  String get instanceConnect => 'Poveži';

  @override
  String get instanceConnecting => 'Povezivanje…';

  @override
  String get instanceConnectFailed => 'Nije se moguće povezati s instancom';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nismo se mogli povezati na $domain. Pokušajte ponovno.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nije moguće pročitati konfiguraciju ove instance. Provjerite adresu i pokušajte ponovno.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Ova je instanca zastarjela za ovu aplikaciju. Zamolite onoga tko vodi $domain da ažurira Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain koristi noviju verziju Fluxera od ove aplikacije. Ažurirajte aplikaciju pa pokušajte ponovno.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain ne koristi sigurnu vezu (https). Fluxer se putem http povezuje samo s instancama u vašoj lokalnoj mreži.';
  }

  @override
  String get instanceCompatibilityTitle => 'Ova se instanca ne može koristiti';

  @override
  String get instanceCompatibilityRetry => 'Pokušaj ponovno';

  @override
  String get instanceCompatibilityUpdateApp => 'Ažuriraj aplikaciju';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Provjerite stranicu statusa za novosti.';

  @override
  String get instanceCompatibilityStatusPageLink => 'stranica statusa';

  @override
  String get recentInstances => 'Nedavne instance';

  @override
  String removeRecentInstance(String domain) {
    return 'Ukloni $domain s nedavnih instanci';
  }

  @override
  String get instanceSheetTitle => 'Poveži se na instancu';

  @override
  String get changeInstance => 'Promijeni';

  @override
  String get instanceConnectionRequired => 'Poveži se s instancom za prijavu';

  @override
  String get guildNavbarDirectMessages => 'Izravne poruke';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Istraži zajednice';

  @override
  String get discoveryExplore => 'Istraži';

  @override
  String get discoveryExplorePublicCommunities => 'Istraži javne zajednice';

  @override
  String get discoveryListingSubheading =>
      'Želite staviti svoju zajednicu ovdje? Prijavite se ako ispunjavate uvjete u postavkama vaše zajednice > Istraži.';

  @override
  String get discoverySearchCommunities => 'Pretražite zajednice';

  @override
  String get discoveryFilterByLanguage => 'Filtriraj po jeziku';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Svi jezici';

  @override
  String get discoveryAllCategories => 'Sve';

  @override
  String get discoveryCategoryGaming => 'Igranje';

  @override
  String get discoveryCategoryMusic => 'Glazba';

  @override
  String get discoveryCategoryEntertainment => 'Zabava';

  @override
  String get discoveryCategoryEducation => 'Obrazovanje';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Znanost i tehnologija';

  @override
  String get discoveryCategoryContentCreator => 'Kreator sadržaja';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime i manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmovi i TV';

  @override
  String get discoveryCategoryOther => 'Ostalo';

  @override
  String get discoveryNoCommunitiesMatch => 'Nema podudarnih zajednica.';

  @override
  String get discoveryJoinCommunity => 'Pridruži se zajednici';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Pridruženi';

  @override
  String discoveryOnlineCount(String count) {
    return '$count na mreži';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString člana',
      one: '1 član',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Nema opisa.';

  @override
  String get discoveryCommunities => 'Zajednice';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nije moguće pridružiti se ovoj zajednici';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Nešto je pošlo po zlu. Pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ova je zajednica puna';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ova je zajednica dosegla ograničenje broja članova, tako da joj se trenutačno ne možete pridružiti.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Dosegli ste ograničenje broja zajednica';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Dosegli ste najveći dopušteni broj zajednica. Napustite jednu i pokušajte ponovno.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Ne možete se pridružiti ovoj zajednici';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Zabranjen vam je pristup ovoj zajednici.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ova zajednica više nije dostupna';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Moguće je da je napustila odjeljak „Istraži” ili isključila nova pridruživanja. Osvježite stranicu i više je nećete vidjeti.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Usporite malo';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Pričekajte trenutak pa pokušajte ponovno.';

  @override
  String get guildNavbarAddCommunity => 'Dodaj zajednicu';

  @override
  String get guildNavbarHelp => 'Pomoć';

  @override
  String get scrollIndicatorNew => 'Novo';

  @override
  String get scrollIndicatorNewMessages => 'Nove poruke';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Sažmi $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'odabrano';

  @override
  String get guildNavbarGuildUnread => 'nepročitano';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obavijesti',
      one: '1 obavijest',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'utišano';

  @override
  String get authShowPassword => 'Prikaži lozinku';

  @override
  String get authHidePassword => 'Sakrij lozinku';

  @override
  String get authCheckStillWorking => 'Još radimo na tome…';

  @override
  String get authVerificationFailed =>
      'Nije moguće dovršiti provjeru. Pokušajte ponovno.';

  @override
  String get chatLoadingMessages => 'Učitavanje poruka';

  @override
  String get friendsMessageFriend => 'Poruka';

  @override
  String get friendsFriendActions => 'Radnje prijatelja';

  @override
  String get friendsAcceptRequest => 'Prihvati zahtjev za prijateljstvo';

  @override
  String get friendsDeclineRequest => 'Odbij zahtjev za prijateljstvo';

  @override
  String get friendsCancelRequest => 'Poništi zahtjev za prijateljstvo';

  @override
  String get friendsOpenInbox => 'Pristigla pošta';

  @override
  String get friendsPageTitle => 'Moji prijatelji';

  @override
  String get friendsActiveNowTitle => 'Aktivno sada';

  @override
  String get friendsActiveNowEmptyTitle => 'Zasad je mirno...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Kada su prijatelji aktivni u glasovnim kanalima, njihova će se aktivnost prikazati ovdje.';

  @override
  String get friendsTabOnline => 'Na mreži';

  @override
  String get friendsTabAll => 'Sve';

  @override
  String get friendsTabPending => 'Na čekanju';

  @override
  String get friendsTabBlocked => 'Blokirano';

  @override
  String get friendsSearchOnline => 'Pretražite prijatelje na mreži';

  @override
  String get friendsSearchAll => 'Pretražite prijatelje';

  @override
  String get friendsSearchPending => 'Pretražite zahtjeve na čekanju';

  @override
  String get friendsSearchBlocked => 'Pretražite blokirane korisnike';

  @override
  String get friendsEmptySearchTitle =>
      'Nijedan prijatelj ne odgovara pretrazi';

  @override
  String get friendsEmptySearchBody =>
      'Pokušajte s drugim imenom ili provjerite pravopis.';

  @override
  String get friendsEmptyOnlineTitle => 'Nema prijatelja na mreži';

  @override
  String get friendsEmptyOnlineBody =>
      'Kada dođu na mrežu, pojavit će se ovdje.';

  @override
  String get friendsEmptyAllTitle => 'Još nema prijatelja';

  @override
  String get friendsEmptyAllBody =>
      'Tamo kamo idemo trebat će nam više prijatelja.';

  @override
  String get friendsEmptyPendingTitle => 'Nema zahtjeva na čekanju';

  @override
  String get friendsEmptyPendingBody =>
      'Ovdje se prikazuju zahtjevi za prijateljstvo na čekanju.';

  @override
  String get friendsEmptyBlockedBody => 'Niste nikoga blokirali.';

  @override
  String get friendsOutgoingStatus => 'Poslan zahtjev za prijateljstvo';

  @override
  String get friendsBlockedStatus => 'Blokirano';

  @override
  String get profileRemoveFriend => 'Ukloni prijatelja';

  @override
  String get profileUnblockUser => 'Deblokiraj korisnika';

  @override
  String get profileAcceptFriendRequest => 'Prihvati zahtjev za prijateljstvo';

  @override
  String get profileCancelFriendRequest => 'Poništi zahtjev za prijateljstvo';

  @override
  String get profileSendFriendRequest => 'Dodaj prijatelja';

  @override
  String get accountOverflowMenu => 'Opcije računa';

  @override
  String get navHome => 'Početna';

  @override
  String get navNotifications => 'Obavijesti';

  @override
  String get navYou => 'Vi';

  @override
  String get guildFolderSettingsTitle => 'Postavke mape';

  @override
  String get guildFolderNameLabel => 'Naziv mape';

  @override
  String get guildFolderColorLabel => 'Boja mape';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Prikaži ikonu kada je sažeto';

  @override
  String get guildFolderIconLabel => 'Ikona mape';

  @override
  String get guildFolderDelete => 'Izbriši mapu';

  @override
  String get guildFolderIconFolder => 'Mapa';

  @override
  String get guildFolderIconStar => 'Zvijezda';

  @override
  String get guildFolderIconHeart => 'Srce';

  @override
  String get guildFolderIconBookmark => 'Oznaka';

  @override
  String get guildFolderIconGameController => 'Kontroler za igre';

  @override
  String get guildFolderIconShield => 'Štit';

  @override
  String get guildFolderIconMusicNote => 'Glazbena nota';

  @override
  String get guildFolderMarkAsRead => 'Označi mapu kao pročitanu';

  @override
  String get guildBulkMuteCommunities => 'Isključi obavijesti za zajednice';

  @override
  String get guildBulkUnmuteCommunities => 'Uključi obavijesti za zajednice';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Postavke obavijesti zajednice';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Postavke privatnosti zajednice';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Dopusti @everyone i @here';

  @override
  String get guildBulkAllowRoleMentions => 'Dopusti spominjanje uloge';

  @override
  String get guildBulkEnableMobilePush => 'Omogući mobilne push obavijesti';

  @override
  String get guildBulkDisableMobilePush => 'Isključi mobilne push obavijesti';

  @override
  String get guildBulkAllowDirectMessages => 'Dopusti izravne poruke';

  @override
  String get guildBulkBlockDirectMessages => 'Blokiraj izravne poruke';

  @override
  String get guildBulkAllowBotDirectMessages => 'Dopusti izravne poruke botova';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blokiraj izravne poruke botova';

  @override
  String get guildNavbarGroupDm => 'Grupna izravna poruka';

  @override
  String get guildNavbarCreateChannel => 'Stvori kanal';

  @override
  String get guildNavbarChannelType => 'Vrsta kanala';

  @override
  String get guildNavbarTextChannel => 'Tekstualni kanal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Šaljite poruke, slike, GIF-ove i emotikone';

  @override
  String get guildNavbarVoiceChannel => 'Glasovni kanal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Zajedno se družite uz glas, video i dijeljenje zaslona';

  @override
  String get guildNavbarLinkChannel => 'Poveži kanal';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Brzi pristup vanjskoj web-lokaciji ili resursu';

  @override
  String get guildNavbarNameLabel => 'Naziv';

  @override
  String get guildNavbarNewChannelHint => 'novi-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://primjer.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Odabir vrste kanala';

  @override
  String get guildNavbarPrivateChannel => 'Privatni kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Samo odabrani članovi i uloge moći će vidjeti ovaj kanal.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Dodaj članove ili uloge';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Pretraži članove ili uloge';

  @override
  String get guildNavbarCreateCategory => 'Stvori kategoriju';

  @override
  String get guildNavbarNewCategoryHint => 'Nova kategorija';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Pozovi prijatelje u $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Primatelji će biti odvedeni u #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Pretražite prijatelje';

  @override
  String get guildNavbarNoFriendsYet => 'Još nema prijatelja';

  @override
  String get guildNavbarNoResults => 'Nema rezultata';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Ili pošaljite poveznicu za pozivnicu prijatelju:';

  @override
  String get guildNavbarInviteLink => 'Poveznica za pozivnicu';

  @override
  String get guildNavbarCopy => 'Kopiraj';

  @override
  String get guildNavbarCopied => 'Kopirano!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Vaša poveznica za pozivnicu istječe za 7 dana.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ova poveznica za pozivnicu nikad ne istječe.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Vaša poveznica za pozivnicu istječe za $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Uredi poveznicu za pozivnicu';

  @override
  String get guildNavbarInviteLinkSettings => 'Postavke poveznice za pozivnicu';

  @override
  String get guildNavbarExpireAfter => 'Istječe nakon';

  @override
  String get guildNavbarMaxUses => 'Maksimalan broj korištenja';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Dodijeli privremeno članstvo';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Članovi će biti uklonjeni kada postanu offline, osim ako im se ne dodijeli uloga';

  @override
  String get guildNavbarCreateNewLink => 'Stvori novu poveznicu';

  @override
  String get guildNavbarSent => 'Poslano';

  @override
  String get guildNavbarInvite => 'Pozovi';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Napusti zajednicu';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Jeste li sigurni da želite napustiti ovu zajednicu? Više nećete moći vidjeti poruke.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Napusti zajednicu';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Izbrisati vaše poruke u ovoj zajednici?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Trajno izbriši svaku poruku koju si ovdje poslao, u svim kanalima. Ne može se poništiti.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Izbriši moje poruke';

  @override
  String get guildNavbarDeletedYourMessages => 'Izbrisali ste svoje poruke';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nije moguće izbrisati vaše poruke';

  @override
  String get guildNavbarRemoveOverride => 'Ukloni nadjačavanje';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Iskljuceno do $formattedDate';
  }

  @override
  String get channelMutedHint => 'Utišano';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Samo za osoblje $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Pozivnice su trenutačno pauzirane u ovoj zajednici';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Pozivnice su pauzirane nakon sumnje na napad';

  @override
  String get guildNavbarDurationNever => 'nikad';

  @override
  String get guildNavbarDuration30Minutes => '30 minuta';

  @override
  String get guildNavbarDuration1Hour => '1 sat';

  @override
  String get guildNavbarDuration6Hours => '6 sati';

  @override
  String get guildNavbarDuration12Hours => '12 sati';

  @override
  String get guildNavbarDuration1Day => '1 dan';

  @override
  String get guildNavbarDuration7Days => '7 dana';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekundi';
  }

  @override
  String get guildNavbarNever => 'Nikad';

  @override
  String get guildNavbarNoLimit => 'Bez ograničenja';

  @override
  String get guildNavbarOneUse => '1 korištenje';

  @override
  String guildNavbarUses(int count) {
    return '$count upotreba';
  }

  @override
  String get guildMenuMarkAsRead => 'Označi kao pročitano';

  @override
  String get guildMenuInviteMembers => 'Pozovi članove';

  @override
  String get guildMenuCommunitySettings => 'Postavke zajednice';

  @override
  String get guildMenuEditCommunityProfile => 'Uredi profil zajednice';

  @override
  String get guildMenuUnmuteCommunity => 'Uključi obavijesti za zajednicu';

  @override
  String get guildMenuMuteCommunity => 'Isključi obavijesti za zajednicu';

  @override
  String get guildMenuHideMutedChannels => 'Sakrij utišane kanale';

  @override
  String get guildMenuDebugCommunity => 'Otklanjanje pogrešaka zajednice';

  @override
  String get guildMenuCopyCommunityId => 'Kopiraj ID zajednice';

  @override
  String get guildMenuReportCommunity => 'Prijavi zajednicu';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Do $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Općenito';

  @override
  String get guildMenuSettingsRoles => 'Uloge i dopuštenja';

  @override
  String get guildMenuSettingsEmoji => 'Emojii';

  @override
  String get guildMenuSettingsStickers => 'Naljepnice';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sigurnost i moderiranje';

  @override
  String get guildMenuSettingsActivityLog => 'Evidencija aktivnosti';

  @override
  String get guildMenuSettingsWebhooks => 'Webhookovi';

  @override
  String get guildMenuSettingsDiscovery => 'Istraži';

  @override
  String get guildMenuSettingsMembers => 'Članovi';

  @override
  String get guildMenuSettingsInviteLinks => 'Pozivnice';

  @override
  String get guildMenuSettingsBans => 'Zabrane';

  @override
  String get guildMenuSettingsChannels => 'Kanali';

  @override
  String get guildSettingsNoPermission =>
      'Nemate dopuštenje za pregled ove kartice postavki.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikona';

  @override
  String get guildSettingsOverviewBannerTitle => 'Naslovna slika';

  @override
  String get guildSettingsOverviewNameTitle => 'Naziv';

  @override
  String get guildSettingsOverviewNameHint => 'Moja super zajednica';

  @override
  String get guildSettingsCreateRole => 'Stvori ulogu';

  @override
  String get guildSettingsRolesListTitle => 'Uloge';

  @override
  String get guildSettingsRolesNewRole => 'Nova uloga';

  @override
  String get guildSettingsRolesDeleteRole => 'Izbriši ulogu';

  @override
  String get guildSettingsRolesBackToRoles => 'Natrag na uloge';

  @override
  String get guildSettingsBackToSettings => 'Natrag na postavke';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Uredi \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Konfigurirajte postavke i dopuštenja uloge';

  @override
  String get guildSettingsRolesDisplaySection => 'Prikaz';

  @override
  String get guildSettingsRolesRoleName => 'Naziv uloge';

  @override
  String get guildSettingsRolesRoleColor => 'Boja uloge';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Upišite boju (hex, rgb(), hsl() ili naziv) ili upotrijebite birač.';

  @override
  String get guildSettingsRolesShowSeparately => 'Prikaži ovu ulogu zasebno';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Prikazuje članove s ovom ulogom u zasebnom odjeljku na popisu članova.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Dopusti spominjanje za ovu ulogu';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Članovi s dopuštenjem \"$permission\" uvijek mogu spomenuti uloge, bez obzira na ovu postavku.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikona uloge';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Učitajte sliku ili odaberite emoji. Uz ime člana prikazuje se ikona njegove najviše uloge koja ima ikonu.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Najmanje $minimumSize, najviše $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Učitaj ikonu uloge';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Trenutačna ikona uloge, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Trenutačna ikona uloge, učitana slika';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Odaberi emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Učitaj sliku';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Ukloni ikonu';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animirane ikone nisu podržane. Koristite statičnu sliku.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ova vrsta datoteke nije podržana. Podržane vrste su $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Ova se slika nije mogla učitati. Pokušajte s drugom.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Ovako izgledaju poruke';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikona uloge, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Obreži ikonu uloge';

  @override
  String get roleIconCropSave => 'Spremi ikonu';

  @override
  String get roleIconCropSkip => 'Preskoči obrezivanje';

  @override
  String get roleIconCropFailed =>
      'Obrezivanje ikone nije uspjelo. Pokušajte ponovno.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Povucite za premještanje ikone uloge i koristite kotačić miša ili prste za zumiranje. Preporučena minimalna veličina je $minimumWidth×$minimumHeight piksela.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Koristite ovaj gumb za brzo brisanje svih dopuštenja.';

  @override
  String get guildSettingsRolesClearPermissions => 'Obriši dopuštenja';

  @override
  String get guildSettingsRolesPermissionsSection => 'Dopuštenja';

  @override
  String get guildSettingsRolesSearchPermissions => 'Pretražite dopuštenja';

  @override
  String get guildSettingsRolesDenseLayout => 'Zgusnuti izgled';

  @override
  String get guildSettingsRolesComfyLayout => 'Ugodan izgled';

  @override
  String get guildSettingsRolesSingleColumn => 'Jedan stupac';

  @override
  String get guildSettingsRolesTwoColumns => 'Dva stupca';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Nema pronađenih dopuštenja';

  @override
  String get guildSettingsRolesHoistOrder => 'Redoslijed isticanja';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Vrati na zadano';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Povucite uloge da biste prilagodili redoslijed kojim se prikazuju na popisu članova.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Nema istaknutih uloga. Omogućite opciju \"Prikaži ovu ulogu zasebno\" za ulogu da biste je vidjeli ovdje.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Potrebna ti je dozvola \"$permission\" za uređivanje ovih dozvola';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Ne možete urediti ulogu koja je na istoj razini ili iznad vaše najviše uloge';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Ne možete dodijeliti dopuštenje koje nemate';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Ne možete ukloniti ovo dopuštenje jer biste ga uklonili sami sebi';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Uloge su uspješno ažurirane';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Uloga je uspješno stvorena';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Uloga je uspješno izbrisana';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Redoslijed isticanja vraćen na zadano';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Naziv uloge je obavezan';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Dajte ulozi naziv prije spremanja.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Nije moguće stvoriti ulogu';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nije moguće ažurirati uloge';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Nije moguće izbrisati ulogu';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" se ne može izbrisati. Pokušajte ponovno.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nije moguće poništiti redoslijed isticanja';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Pokušajte ponovno za trenutak.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Jeste li sigurni da želite izbrisati ulogu $name? Članovi s ovom ulogom više je neće imati.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Cijela zajednica';

  @override
  String get permissionCategoryMessagesMedia => 'Poruke i mediji';

  @override
  String get permissionCategoryModeration => 'Moderiranje';

  @override
  String get permissionCategoryChannelAccess => 'Pristup kanalu';

  @override
  String get permissionCategoryChannelManagement => 'Upravljanje kanalima';

  @override
  String get permissionCategoryAudioVideo => 'Audio i video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Daje sva dopuštenja i zaobilazi ograničenja kanala. Vrlo osjetljivo.';

  @override
  String get permissionViewActivityLog => 'Prikaz evidencije aktivnosti';

  @override
  String get permissionViewActivityLogDescription =>
      'Čitanje evidencije aktivnosti zajednice o promjenama i radnjama moderiranja.';

  @override
  String get permissionManageCommunity => 'Upravljanje zajednicom';

  @override
  String get permissionManageCommunityDescription =>
      'Uredite globalne postavke poput imena, opisa i ikone.';

  @override
  String get permissionManageRoles => 'Upravljanje ulogama';

  @override
  String get permissionManageRolesDescription =>
      'Stvaranje, uređivanje ili brisanje uloga ispod vaše najviše uloge. Omogućuje i uređivanje nadjačavanja dopuštenja kanala.';

  @override
  String get permissionManageChannels => 'Upravljanje kanalima';

  @override
  String get permissionManageChannel => 'Upravljanje kanalom';

  @override
  String get permissionManageChannelDescription =>
      'Preimenujte i uredite postavke ovog kanala.';

  @override
  String get permissionManagePermissions => 'Upravljanje dopuštenjima';

  @override
  String get permissionManagePermissionsDescription =>
      'Uredite nadjačavanja za uloge i članove u ovom kanalu.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Stvaranje, uređivanje ili brisanje webhookova za ovaj kanal.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Pogledajte popis članova ovog kanala.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Upravljajte poveznicama za pozivnice na ovom kanalu.';

  @override
  String get permissionOverwriteDeny => 'Odbij';

  @override
  String get permissionOverwriteInherit => 'Neutralno (naslijeđeno)';

  @override
  String get permissionOverwriteAllow => 'Dopusti';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Koristite ove gumbe za brzo postavljanje svih dopuštenja.';

  @override
  String get permissionManageChannelsDescription =>
      'Stvaranje, uređivanje ili brisanje kanala i kategorija.';

  @override
  String get permissionKickMembers => 'Izbaci članove';

  @override
  String get permissionBanMembers => 'Zabrani pristup članovima';

  @override
  String get permissionCreateInviteLinks => 'Stvaranje poveznica za pozivnice';

  @override
  String get permissionChangeOwnNickname => 'Promjena vlastitog nadimka';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Ažurirajte vlastiti nadimak.';

  @override
  String get permissionManageNicknames => 'Upravljanje nadimcima';

  @override
  String get permissionManageNicknamesDescription =>
      'Promijenite nadimke drugih članova.';

  @override
  String get permissionCreateEmojiStickers => 'Stvaranje emojija i naljepnica';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Prenesite nove emojije i naljepnice te upravljajte vlastitim kreacijama.';

  @override
  String get permissionManageEmojiStickers =>
      'Upravljanje emojijima i naljepnicama';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Uređivanje ili brisanje emojija i naljepnica koje su izradili drugi članovi.';

  @override
  String get permissionManageWebhooks => 'Upravljanje webhookovima';

  @override
  String get permissionManageWebhooksDescription =>
      'Stvaranje, uređivanje ili brisanje webhookova.';

  @override
  String get permissionSendMessages => 'Slanje poruka';

  @override
  String get permissionSendTtsMessages => 'Slanje TTS poruka';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Šalji poruke pretvorene iz teksta u govor.';

  @override
  String get permissionManageMessages => 'Upravljanje porukama';

  @override
  String get permissionManageMessagesDescription =>
      'Brisanje poruka drugih članova. Prikvačivanje se kontrolira zasebno.';

  @override
  String get permissionPinMessages => 'Prikvači poruke';

  @override
  String get permissionEmbedLinks => 'Ugrađivanje poveznica';

  @override
  String get permissionAttachFiles => 'Priloži datoteke';

  @override
  String get permissionMentionEveryone => 'Koristi @everyone/@here i @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'Spomeni sve ili bilo koju ulogu (čak i ako za ulogu nije dopušteno spominjanje).';

  @override
  String get permissionUseExternalEmoji => 'Koristi vanjske emojije';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Upotrebljavaj emojije iz drugih zajednica.';

  @override
  String get permissionUseExternalStickers => 'Koristi vanjske naljepnice';

  @override
  String get permissionAddReactions => 'Dodavanje reakcija';

  @override
  String get permissionAddReactionsDescription =>
      'Dodaj nove reakcije na poruke.';

  @override
  String get permissionBypassSlowmode => 'Zaobiđi usporeni način rada';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Zanemari ograničenja broja poruka po kanalu.';

  @override
  String get permissionTimeOutMembers =>
      'Postavi vremensko ograničenje članovima';

  @override
  String get permissionTimeOutMembersDescription =>
      'Spriječite članove da šalju poruke, reagiraju i pridružuju se glasovnim kanalima na određeno vrijeme.';

  @override
  String get permissionViewChannel => 'Prikaz kanala';

  @override
  String get permissionViewChannelMembers => 'Prikaz članova kanala';

  @override
  String get permissionViewChannelMembersDescription =>
      'Pogledajte popis članova kanala u ovoj zajednici.';

  @override
  String get permissionConnect => 'Poveži';

  @override
  String get permissionSpeak => 'Govor';

  @override
  String get permissionStreamVideo => 'Prijenos videozapisa';

  @override
  String get permissionUseVoiceActivity => 'Koristi glasovnu aktivnost';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bez ovog dopuštenja obavezna je značajka pritisni za govor.';

  @override
  String get permissionPrioritySpeaker => 'Prioritetni govornik';

  @override
  String get permissionMuteMembers => 'Utišaj članove';

  @override
  String get permissionDeafenMembers => 'Isključi zvuk članovima';

  @override
  String get permissionMoveMembers => 'Premještanje članova';

  @override
  String get permissionMoveMembersDescription =>
      'Povucite članove između kanala kojima mogu pristupiti.';

  @override
  String get permissionSetVoiceRegion => 'Postavi glasovnu regiju';

  @override
  String get permissionManageThreads => 'Upravljanje nitima';

  @override
  String get permissionManageThreadsDescription =>
      'Preimenovanje, arhiviranje, zaključavanje i brisanje niti, postavljanje usporenog načina rada za njih te pregled privatnih niti.';

  @override
  String get permissionCreatePublicThreads => 'Stvori javne niti';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Pokretanje niti koje vidi svatko tko može pregledati kanal.';

  @override
  String get permissionCreatePrivateThreads => 'Stvori privatne niti';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Pokretanje niti samo uz pozivnicu.';

  @override
  String get permissionSendMessagesInThreads => 'Šalji poruke u nitima';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Slanje poruka u nitima i objavama na forumu.';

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
  String get threadErrorArchived => 'Ova je nit zatvorena.';

  @override
  String get threadErrorLocked =>
      'Ova je nit zaključana. Samo moderatori mogu u nju pisati ili je ponovno otvoriti.';

  @override
  String get threadErrorAlreadyCreated => 'Za ovu poruku već postoji nit.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ova je zajednica dosegnula ograničenje aktivnih niti.';

  @override
  String get threadErrorMaxMembers =>
      'Ova je nit dosegnula ograničenje članova.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Na ovom forumu može biti prikvačena samo jedna objava.';

  @override
  String get threadErrorMaxForumTags => 'Forum može imati najviše 20 oznaka.';

  @override
  String get threadErrorTagNamesUnique =>
      'Nazivi oznaka moraju biti jedinstveni.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Dodajte oznaku koju svi mogu koristiti prije nego što oznake postanu obavezne.';

  @override
  String get threadErrorTagRequired =>
      'Odaberite barem jednu oznaku za ovu objavu.';

  @override
  String get threadErrorUnknownTag =>
      'Jedna od odabranih oznaka više ne postoji.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Te postavke obavijesti nisu valjane za nit.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Objave se još indeksiraju. Pokušajte ponovno za trenutak.';

  @override
  String get threadErrorInvalidChannelType =>
      'Ova radnja nije dostupna u ovom kanalu.';

  @override
  String get threadCreate => 'Stvori nit';

  @override
  String get threadName => 'Naziv niti';

  @override
  String get threadNameRequired => 'Dajte niti naziv.';

  @override
  String get threadNewThreadPlaceholder => 'Nova nit';

  @override
  String get threadPrivate => 'Privatna nit';

  @override
  String get threadPrivateDescription =>
      'Ovu nit mogu vidjeti samo osobe koje pozovete i moderatori.';

  @override
  String get threadStarterMessage => 'Poruka';

  @override
  String get threadStarterMessagePlaceholder =>
      'Unesite poruku za početak razgovora!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Novu nit možete pokrenuti za $seconds sekundi.',
      few: 'Novu nit možete pokrenuti za $seconds sekunde.',
      one: 'Novu nit možete pokrenuti za $seconds sekundu.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nije moguće pokrenuti nit: $detail';
  }

  @override
  String get threadBrowserTitle => 'Niti';

  @override
  String get threadBrowserActive => 'Aktivne';

  @override
  String get threadBrowserArchived => 'Zatvorene';

  @override
  String get threadBrowserJoined => 'Pridružene';

  @override
  String get threadBrowserOtherActive => 'Ostale aktivne niti';

  @override
  String get threadBrowserPublic => 'Javne niti';

  @override
  String get threadBrowserPrivate => 'Privatne niti';

  @override
  String get threadBrowserEmpty =>
      'Nema niti. Ostanite usredotočeni na razgovor uz nit, privremeni tekstualni kanal.';

  @override
  String get threadBrowserArchivedEmpty => 'Nema zatvorenih niti.';

  @override
  String get threadBrowserLoadMore => 'Učitaj više';

  @override
  String get threadBrowserSearch => 'Pretraži niti';

  @override
  String get threadBrowserSearchEmpty => 'Nema odgovarajućih niti';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Isprobajte drugi naziv ili provjerite drugu karticu.';

  @override
  String get threadBrowserSearchFailed =>
      'Nije moguće pretražiti niti. Pokušajte ponovno kasnije.';

  @override
  String get threadBrowserSearchIndexing =>
      'Pretraživanje se priprema za ovu zajednicu. Uskoro ćemo pokušati ponovno...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poruka',
      few: '$count poruke',
      one: '$count poruka',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Neke spomenute uloge nisu dodane u ovu nit.';

  @override
  String get threadMembers => 'Članovi niti';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '$count član',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Još se nitko nije pridružio ovoj niti.';

  @override
  String threadRemoveMember(String name) {
    return 'Ukloni $name iz niti';
  }

  @override
  String get threadJoin => 'Pridruži se niti';

  @override
  String get threadLeave => 'Napusti nit';

  @override
  String get threadJoinNotice =>
      'Pridružite se ovoj niti kako biste je pratili na popisu kanala i primali obavijesti.';

  @override
  String get threadArchivedNotice =>
      'Ova nit je zatvorena. Slanje poruke ponovno će je otvoriti.';

  @override
  String get threadLockedNotice =>
      'Ova nit je zaključana. Samo moderatori mogu slati poruke.';

  @override
  String get threadArchive => 'Zatvori nit';

  @override
  String get threadUnarchive => 'Ponovno otvori nit';

  @override
  String get threadLock => 'Zaključaj nit';

  @override
  String get threadUnlock => 'Otključaj nit';

  @override
  String get threadDelete => 'Izbriši nit';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Jeste li sigurni da želite izbrisati $threadName? Ovo se ne može poništiti.';
  }

  @override
  String get threadDeleted => 'Nit izbrisana';

  @override
  String get threadMarkAsRead => 'Označi kao pročitano';

  @override
  String get threadMute => 'Isključi obavijesti za nit';

  @override
  String get threadUnmute => 'Uključi obavijesti za nit';

  @override
  String get threadMuted => 'Obavijesti za nit su isključene';

  @override
  String get threadUnmuted => 'Obavijesti za nit su uključene';

  @override
  String get threadNotificationSettings => 'Postavke obavijesti';

  @override
  String get threadNotificationParentDefault => 'Upotrijebi zadano za kanal';

  @override
  String get threadCopyLink => 'Kopiraj poveznicu';

  @override
  String get threadCopyId => 'Kopiraj ID niti';

  @override
  String get threadMoreOptions => 'Više opcija';

  @override
  String get threadSettings => 'Postavke niti';

  @override
  String get threadSettingsSaved => 'Postavke niti spremljene';

  @override
  String get threadAutoArchive => 'Sakrij nakon neaktivnosti';

  @override
  String get threadAutoArchiveDescription =>
      'Nit se prestaje prikazivati na popisu kanala nakon ovog razdoblja neaktivnosti.';

  @override
  String get threadDefaultAutoArchive => 'Zadano skrivanje nakon neaktivnosti';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nove niti prestaju se prikazivati na popisu kanala nakon ovog razdoblja neaktivnosti.';

  @override
  String get threadDefaultSlowmode => 'Zadani usporeni način rada za niti';

  @override
  String get threadAutoArchiveOneHour => '1 sat';

  @override
  String get threadAutoArchiveOneDay => '24 sata';

  @override
  String get threadAutoArchiveThreeDays => '3 dana';

  @override
  String get threadAutoArchiveOneWeek => '1 tjedan';

  @override
  String get threadInvitable => 'Dopusti svima da pozovu';

  @override
  String get threadInvitableDescription =>
      'Članovi ove privatne niti mogu dodavati druge osobe.';

  @override
  String threadStartedBy(String name) {
    return 'Pokrenuo/la $name';
  }

  @override
  String get threadStarterDeleted => 'Izvorna poruka je izbrisana.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username je pokrenuo/la nit: $threadLink. Pogledajte $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'sve niti';

  @override
  String get systemThreadCreatedThreadFallback => 'nit';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username je pokrenuo/la nit.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Još nema prilagođenih emotikona.';

  @override
  String get guildSettingsStickersEmpty => 'Još nema prilagođenih naljepnica.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Provjera članova';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Odaberite što članovi moraju imati prije nego što mogu objavljivati ili slati izravne poruke članovima zajednice.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Članovi s ulogama mogu zaobići ove provjere. Za javne prostore preporučujemo omogućavanje provjere.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Zajednice navedene u odjeljku „Istraži” trebaju barem potvrđenu e-poštu. Ne možete odabrati „Ništa” dok je vaša zajednica navedena u odjeljku „Istraži”.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Sadržaj za odrasle i upozorenja o sadržaju';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfigurirajte označavanje sadržaja za odrasle i neobavezne upozorenja o sadržaju za članove.';

  @override
  String get guildSettingsModerationMatureToggle => 'Sadržaj za odrasle';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Označi ovu zajednicu kao onu koja sadrži sadržaj za odrasle.';

  @override
  String get guildSettingsVerificationNone => 'Ništa';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Provjera nije potrebna.';

  @override
  String get guildSettingsVerificationLow => 'Niska';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Zahtijeva potvrđenu adresu e-pošte.';

  @override
  String get guildSettingsVerificationMedium => 'Srednje';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Zahtijeva potvrđenu adresu e-pošte i račun star najmanje 5 minuta.';

  @override
  String get guildSettingsVerificationHigh => 'Visoka';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Zahtijeva sve što i srednja razina te članstvo u zajednici od najmanje 10 minuta.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Pratite radnje moderatora u cijeloj zajednici.';

  @override
  String get guildSettingsAuditLogEmpty => 'Još nema zapisa';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Ovdje će se prikazivati radnje moderiranja i promjene zajednice.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Svi korisnici';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Sve radnje';

  @override
  String get guildSettingsAuditLogNoReason => 'Razlog nije naveden.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Nepoznat korisnik';

  @override
  String get guildSettingsAuditLogReason => 'Razlog';

  @override
  String get guildSettingsAuditLogSomeone => 'netko';

  @override
  String get guildSettingsAuditLogSomething => 'nešto';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'nepoznat entitet';

  @override
  String get guildSettingsAuditLogNothing => 'ništa';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Nepoznata meta';

  @override
  String get auditLogActionGuildUpdate => 'Zajednica ažurirana';

  @override
  String get auditLogActionChannelCreate => 'Kanal izrađen';

  @override
  String get auditLogActionChannelUpdate => 'Kanal ažuriran';

  @override
  String get auditLogActionChannelDelete => 'Kanal izbrisan';

  @override
  String get auditLogActionThreadCreate => 'Nit stvorena';

  @override
  String get auditLogActionThreadUpdate => 'Nit ažurirana';

  @override
  String get auditLogActionThreadDelete => 'Nit izbrisana';

  @override
  String get auditLogActionChannelOverwriteCreate => 'Dozvola kanala dodana';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Prebrisivanje kanala ažurirano';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Prebrisana dopuštenja kanala';

  @override
  String get auditLogActionMemberKick => 'Član izbačen';

  @override
  String get auditLogActionMemberPrune => 'Članovi uklonjeni';

  @override
  String get auditLogActionMemberBanAdd => 'Članu zabranjen pristup';

  @override
  String get auditLogActionMemberBanRemove => 'Članu ukinuta zabrana';

  @override
  String get auditLogActionMemberUpdate => 'Član ažuriran';

  @override
  String get auditLogActionMemberRoleUpdate => 'Uloge člana ažurirane';

  @override
  String get auditLogActionMemberMove => 'Član premješten';

  @override
  String get auditLogActionMemberDisconnect => 'Član odspojen';

  @override
  String get auditLogActionBotAdd => 'Bot dodan';

  @override
  String get auditLogActionRoleCreate => 'Uloga stvorena';

  @override
  String get auditLogActionRoleUpdate => 'Uloga ažurirana';

  @override
  String get auditLogActionRoleDelete => 'Uloga izbrisana';

  @override
  String get auditLogActionInviteCreate => 'Pozivnica izrađena';

  @override
  String get auditLogActionInviteUpdate => 'Pozivnica ažurirana';

  @override
  String get auditLogActionInviteDelete => 'Pozivnica izbrisana';

  @override
  String get auditLogActionWebhookCreate => 'Webhook izrađen';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook ažuriran';

  @override
  String get auditLogActionWebhookDelete => 'Webhook izbrisan';

  @override
  String get auditLogActionEmojiCreate => 'Emoji izrađen';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji ažuriran';

  @override
  String get auditLogActionEmojiDelete => 'Emoji izbrisan';

  @override
  String get auditLogActionStickerCreate => 'Naljepnica izrađena';

  @override
  String get auditLogActionStickerUpdate => 'Naljepnica ažurirana';

  @override
  String get auditLogActionStickerDelete => 'Naljepnica izbrisana';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Poruka izbrisana';

  @override
  String get auditLogActionMessageBulkDelete => 'Poruke izbrisane';

  @override
  String get auditLogActionMessagePin => 'Poruka prikvačena';

  @override
  String get auditLogActionMessageUnpin => 'Poruka otkvačena';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor je ažurirao postavke zajednice.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor je stvorio kanal $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor je ažurirao kanal $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor je izbrisao kanal $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor je pokrenuo nit $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor je ažurirao nit $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor je izbrisao nit $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor je dodao dopuštenja kanala za $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je dodao dopuštenja kanala za $target u $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor je ažurirao dopuštenja kanala za $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je ažurirao dopuštenja kanala za $target u kanalu $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor je uklonio dopuštenja kanala za $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je uklonio dopuštenja kanala za $target u $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor je izbacio $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor je zabranio $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor je vratio ban $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor je ažurirao $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor je ažurirao uloge za $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor je uklonio neaktivne članove.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor je uklonio članove neaktivne $days dana.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor je premjestio $target u drugi glasovni kanal.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je premjestio $target u kanal $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor je isključio $target iz glasovnog poziva.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor je dodao bota $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor je stvorio ulogu $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor je promijenio ulogu $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor je izbrisao ulogu $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor je stvorio pozivnicu $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je stvorio pozivnicu $target za $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor je ažurirao pozivnicu $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je ažurirao pozivnicu $target za kanal $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor je izbrisao pozivnicu $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor je izbrisao pozivnicu $target za kanal $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor je stvorio webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor je ažurirao webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor je izbrisao webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor je dodao/dodala emotikon $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor je ažurirao/la emotikon $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor je izbrisao/izbrisala emotikon $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor je dodao naljepnicu $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor je ažurirao naljepnicu $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor je izbrisao naljepnicu $target.';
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
    return '$actor je izbrisao poruku.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor je izbrisao poruku u $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor je izbrisao više poruka.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor je izbrisao $count poruka.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor je izbrisao više poruka u $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor je izbrisao $count poruka u kanalu $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor je prikvačio poruku.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor je prikvačio poruku u $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor je odspio poruku.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor je uklonio/uklonila poruku iz kanala $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor je izvršio reviziju na $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Ažurirano polje $field s $oldValue na $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Postavi $field na $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Izbrisano polje $field (bilo je $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Ažurirano $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Preimenovali smo zajednicu u $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Ažurirana je ikona zajednice.';

  @override
  String get auditLogChangePausedInvites => 'Pozivnice su pauzirane.';

  @override
  String get auditLogChangeResumedInvites => 'Pozivnice su ponovno uključene.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Uključen je odvojeni baner.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Isključen je odvojeni baner.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Dopušteni su fleksibilni nazivi tekstualnih kanala.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Fleksibilni nazivi tekstualnih kanala više nisu dopušteni.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Skrivena je kruna vlasnika zajednice.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Kruna vlasnika zajednice više nije skrivena.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Drugima je dopušteno kloniranje emojija ove zajednice.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Drugima više nije dopušteno kloniranje emojija ove zajednice.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Drugima je dopušteno kloniranje naljepnica ove zajednice.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Drugima više nije dopušteno kloniranje naljepnica ove zajednice.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Preimenovali smo kanal u $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Očišćena tema.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Ažurirana je tema na $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Omogućen je sadržaj za odrasle.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Onemogućen sadržaj za odrasle.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Postavi nadimak na $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Uklonjen nadimak $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Član je utišan.';

  @override
  String get auditLogChangeUnmutedMember => 'Član je odobren.';

  @override
  String get auditLogChangeDeafenedMember => 'Član je utišan.';

  @override
  String get auditLogChangeUndeafenedMember => 'Vratio/la je zvuk članu.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Dodao/la $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Uklonjene su $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Postavljena je ikona uloge na $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Promijenjena je ikona uloge iz $oldEmoji u $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Uklonjena je ikona uloge';

  @override
  String get auditLogChangeRoleIconSet =>
      'Postavljena je prilagođena ikona uloge';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Promijenjena je prilagođena ikona uloge';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Uklonjena je prilagođena ikona uloge';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Poruka: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Pozvao/la $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbrisano $count poruka.',
      one: 'Izbrisana $count poruka.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uklonjeno $count članova.',
      one: 'Uklonjen $count član.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Ova pozivnica nikad ne istječe.';

  @override
  String get auditLogOptionTemporaryMembership => 'Daje privremenu članarinu.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Dodjeljuje trajnu članarinu.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Pregledajte sve webhookove konfigurirane u vašoj zajednici i upravljajte njima.';

  @override
  String get guildSettingsWebhooksEmpty => 'Nema webhookova';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Ova zajednica još nema nijedan webhook. Idite na $channelSettingsPath da biste ga stvorili.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrebna ti je dozvola \"$permission\" za pregled i uređivanje webhookova za ovu zajednicu.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Učitavanje webhookova nije uspjelo';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Došlo je do pogreške prilikom učitavanja webhookova. Pokušajte ponovno.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhookovi ažurirani';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Ažuriranje webhookova nije uspjelo';

  @override
  String get guildSettingsUnknownChannel => 'Nepoznat kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL kopiran u međuspremnik';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Uvrstite svoju zajednicu u odjeljak „Istraži” kako bi je drugi mogli pronaći i pridružiti joj se.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Nema dovoljno članova';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '$count člana',
    );
    return 'Vaša zajednica treba imati najmanje $_temp0 prije nego što se može uvrstiti u odjeljak „Istraži”.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Na čekanju';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Odobreno';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Odbijeno';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Uklonjeno';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Razlog: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Vaša je zajednica navedena u odjeljku „Istraži”. Pojedinosti unosa možete ažurirati u nastavku ili ga povući da biste ga uklonili.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Vaša prijava čeka pregled. I dalje možete ažurirati pojedinosti unosa ili povući prijavu.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategorija';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Odaberite kategoriju koja najbolje opisuje vašu zajednicu. Možete je promijeniti bilo kada.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Primarni jezik';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Jezik kojim govori većina vaše zajednice. Koristi se za filtriranje rezultata u odjeljku „Istraži”.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Opis';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Opišite o čemu se radi u vašoj zajednici';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Opis je obavezan.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Opis mora imati najmanje $minLength znakova.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Opis ne smije biti duži od $maxLength znakova.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Prilagođene oznake';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Do $maxTags oznaka pomaže ljudima da pronađu vašu zajednicu. Prikazuju se kad ljudi pretražuju odjeljak „Istraži”.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Dodajte oznaku i pritisnite Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Dodaj';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Ukloni oznaku $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Nije moguće dodati oznaku';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Oznake moraju imati od 2 do $maxLength alfanumeričkih znakova.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Možete dodati najviše $maxTags oznaka.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Primijeni';

  @override
  String get guildSettingsDiscoverySave => 'Spremi';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Povuci';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Prijava za odjeljak „Istraži” poslana';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Unos u odjeljku „Istraži” ažuriran';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Prijava za odjeljak „Istraži” povučena';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nije moguće povući prijavu';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Pokušajte ponovno za trenutak.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Pretražite po korisničkom imenu ili ID-u';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count članova';
  }

  @override
  String get guildMembersRecentTitle => 'Nedavni članovi';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Prikazano $displayedCount od ukupno $totalCount članova';
  }

  @override
  String get guildMembersSort => 'Sortiranje';

  @override
  String get guildSettingsMembersSortNewest => 'Prvo najnovije';

  @override
  String get guildMembersSortOldest => 'Prvo najstarije';

  @override
  String get guildMembersColumnName => 'Naziv';

  @override
  String get guildMembersColumnMemberSince => 'Član od';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Pridružio/la se ${productName}u';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Način pridruživanja';

  @override
  String get guildMembersColumnRoles => 'Uloge';

  @override
  String get guildMembersFilterMemberSince => 'Filtriraj po datumu učlanjenja';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtriraj po datumu stvaranja računa';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filtriraj po načinu pridruživanja';

  @override
  String get guildMembersFilterRoles => 'Filtriraj po ulogama';

  @override
  String get guildMembersFilterAll => 'Sve';

  @override
  String get guildMembersFilterPast1Hour => 'Zadnjih sat vremena';

  @override
  String get guildMembersFilterPast24Hours => 'Zadnja 24 sata';

  @override
  String get guildMembersFilterPast7Days => 'Zadnjih 7 dana';

  @override
  String get guildMembersFilterPast2Weeks => 'Zadnja 2 tjedna';

  @override
  String get guildMembersFilterPast3Weeks => 'Zadnja 3 tjedna';

  @override
  String get guildMembersFilterPast4Weeks => 'Zadnja 4 tjedna';

  @override
  String get guildMembersFilterPast3Months => 'Zadnja 3 mjeseca';

  @override
  String get guildMembersFilterCustomRange => 'Prilagođeni raspon...';

  @override
  String get guildMembersDateRangeTitle => 'Prilagođeni raspon datuma';

  @override
  String get guildMembersDateAfter => 'Nakon datuma';

  @override
  String get guildMembersDateBefore => 'Prije datuma';

  @override
  String get guildMembersClearAll => 'Očisti sve';

  @override
  String get guildMembersRowsPerPage => 'Redaka po stranici';

  @override
  String get guildMembersEmptySearch => 'Nitko ne odgovara tom pretraživanju.';

  @override
  String get guildMembersLoadError =>
      'Došlo je do pogreške prilikom učitavanja članova. Pokušajte ponovno kasnije.';

  @override
  String get guildMembersIndexing => 'Indeksiranje članova…';

  @override
  String get guildMembersJoinSourceCreator => 'Osnivač zajednice';

  @override
  String get guildMembersJoinSourceInvite => 'Pozovi';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Pozivnica ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Pozvao/la $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Prilagođeni URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Pozivnica za bota';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Administrator platforme';

  @override
  String get guildMembersJoinSourceDiscovery => 'Istraži';

  @override
  String get guildMembersJoinMethodUnknown => 'Nepoznato';

  @override
  String get guildMembersCommunityOwner => 'Vlasnik zajednice';

  @override
  String get guildMembersViewAllRoles => 'Prikaži sve uloge';

  @override
  String get guildMembersJoinedJustNow => 'Upravo sada';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count minute',
      one: 'prije 1 minute',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prije $count sata',
      one: 'prije 1 sat',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Članovi';

  @override
  String get guildSettingsInvitesTitle => 'Pozivnice';

  @override
  String get guildSettingsInvitesDescription =>
      'Pregledajte sve pozivnice za ovu zajednicu. Za stvaranje nove pozivnice idite na kanal i upotrijebite gumb za pozivanje.';

  @override
  String get guildSettingsInvitesEmpty => 'Nema poveznica za pozivnice';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ova zajednica još nema poveznica za pozivnice. Idite na kanal i izradite pozivnicu kako biste pozvali ljude.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Učitavanje pozivnica nije uspjelo';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Došlo je do pogreške prilikom učitavanja pozivnica. Pokušajte ponovno.';

  @override
  String get guildSettingsInvitesTryAgain => 'Pokušaj ponovno';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Prikaži datum stvaranja umjesto datuma isteka';

  @override
  String get guildSettingsInvitesPauseInvites => 'Pauziraj pozivnice';

  @override
  String get guildSettingsInvitesEnableInvites => 'Omogući pozivnice';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Pauziraj pozivnice za ovu zajednicu';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Omogući pozivnice za ovu zajednicu';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Pauzirati pozivnice? Novi se korisnici neće moći pridružiti putem poveznica za pozivnice dok ih ponovno ne omogućite. To neće utjecati na postojeće članove.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Omogućiti pozivnice? Korisnici će se ponovno moći pridružiti ovoj zajednici putem poveznica za pozivnice.';

  @override
  String get guildSettingsInvitesPause => 'Pauziraj';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Pozivnice su pauzirane za ovu zajednicu.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Pozivnice su pauzirane jer je $productName otkrio potencijalni napad. Novi se korisnici trenutačno ne mogu pridružiti.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Pozivatelj:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Broj korištenja:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Stvoreno:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Istječe:';

  @override
  String get guildSettingsInvitesUnknown => 'Nepoznato';

  @override
  String get guildSettingsInvitesNoCategory => 'Bez kategorije';

  @override
  String get guildSettingsInvitesExpired => 'Isteklo';

  @override
  String get guildSettingsInvitesNever => 'Nikad';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopiraj poveznicu za pozivnicu';

  @override
  String get guildSettingsInvitesRevoke => 'Opozovi pozivnicu';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nije moguće opozvati pozivnicu';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Poveznica možda i dalje radi. Pokušajte ponovno za trenutak.';

  @override
  String get guildSettingsBansDescription =>
      'Pregledajte zabranjene korisnike i upravljajte njima.';

  @override
  String get guildSettingsBansSearchHint => 'Pretražite zabrane';

  @override
  String get guildSettingsBansEmpty => 'Nema zabranjenih korisnika.';

  @override
  String get guildSettingsBanExpiresLabel => 'Istječe';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nema zabrana koje odgovaraju vašoj pretrazi.';

  @override
  String get guildSettingsBanDetailsTitle => 'Detalji zabrane';

  @override
  String get guildSettingsBanViewDetails => 'Prikaži detalje';

  @override
  String get guildSettingsBannedOn => 'Datum zabrane';

  @override
  String get guildSettingsBannedBy => 'Zabranu izdao';

  @override
  String get guildSettingsRevokeBanTitle => 'Opozovi zabranu';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Jeste li sigurni da želite opozvati zabranu za $displayName? Moći će se ponovno pridružiti zajednici.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Opozvan/a je zabrana za $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Postavke zajednice';

  @override
  String get guildSettingsDeleteCommunity => 'Izbriši zajednicu';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Jeste li sigurni da želite izbrisati ovu zajednicu? Ova se radnja ne može poništiti. Svi kanali, poruke i postavke bit će trajno izbrisani.';

  @override
  String get guildSettingsCommunityDeleted => 'Zajednica izbrisana';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nije bilo moguće izbrisati ovu zajednicu';

  @override
  String get guildSettingsCategoryExpressions => 'Izrazi';

  @override
  String get guildSettingsCategoryCommunity => 'Zajednica';

  @override
  String get guildSettingsCategoryIntegrations => 'Integracije';

  @override
  String get guildSettingsCategoryPeople => 'Osobe';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Brendiranje';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Ažurirajte svoju ikonu, naziv, banner i pozadinu pozivnice';

  @override
  String get guildSettingsOverviewBannerUpload => 'Učitaj naslovnu sliku';

  @override
  String get guildSettingsOverviewIdleTitle => 'Postavke neaktivnosti';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Konfiguriraj AFK kanal i vremensko ograničenje';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sustav i dobrodošlica';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Odaberite odredište za sistemske i pozdravne poruke';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Zadane obavijesti';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Zajednice s više od 250 ljudi prisilno se prebacuju na postavku \"samo spominjanja\". Vaša je izvorna postavka sačuvana i bit će vraćena ako zajednica padne ispod 250 članova.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Dopusti fleksibilne nazive tekstualnih kanala';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Sakrij krunu vlasnika zajednice';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Odvojeni natpis';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Prikazuje naslovnu sliku u vlastitom odjeljku ispod zaglavlja zajednice.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Učitaj ikonu';

  @override
  String get guildSettingsOverviewRemoveImage => 'Ukloni';

  @override
  String get guildSettingsOverviewSplashTitle => 'Pozadinska slika pozivnice';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Pozadina ugrađenog chata';

  @override
  String get guildSettingsOverviewUploadBackground => 'Učitaj pozadinu';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Nema naslovne slike zajednice';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Nema pozadine pozivnice';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Pretpregled';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Pogledajte kako vaša pozivnica izgleda posjetiteljima.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Nazivi tekstualnih kanala';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'Kruna vlasnika zajednice';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Konfigurirajte prikazuje li se ikona krune pored vlasnika zajednice';

  @override
  String get guildSettingsSplashCardAlignment => 'Poravnanje kartice';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Sredina';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Lijevo';

  @override
  String get guildSettingsSplashAlignmentRight => 'Desno';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Primjenjuje se samo na širokim zaslonima.';

  @override
  String get permissionReadMessageHistory => 'Čitanje povijesti poruka';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Promijeni što korisnici bez dozvole \"$permission\" mogu vidjeti';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Upotrijebi namjenski prozor za postavljanje datuma početka povijesti poruka za članove koji nemaju dozvolu $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Otvori prag povijesti poruka';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Prag povijesti poruka';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Omogući prag povijesti poruka';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Granični datum';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Članovi bez povijesti čitanja poruka mogu vidjeti poruke poslane nakon ovog datuma.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Prag povijesti poruka ažuriran';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Dopusti velika slova i razmake u nazivima tekstualnih kanala. Isključeno ograničava nazive na mala slova s crticama i podvlakama.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Skriva ikonu krune pored vlasnika zajednice na svim prikazima.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animirane ikone zahtijevaju značajku zajednice Animiranih ikona.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animirani baneri zahtijevaju zajednicu s značajkom animiranih banera.';

  @override
  String get guildSettingsAfkChannel => 'AFK / kanal za neaktivne';

  @override
  String get guildSettingsAfkChannelHint =>
      'Premjesti članove u ovaj kanal kad su neaktivni.';

  @override
  String get guildSettingsNoAfkChannel => 'Nema AFK kanala';

  @override
  String get guildSettingsAfkTimeout => 'Vrijeme neaktivnosti';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuta';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minuta';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minuta';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minuta';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 sat';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekundi';
  }

  @override
  String get guildSettingsSystemChannel => 'Odredišni kanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Poruke dobrodošlice i sustava pojavit će se ovdje.';

  @override
  String get guildSettingsNoSystemChannel => 'Nema sistemskog kanala';

  @override
  String get guildSettingsHideJoinMessages => 'Sakrij poruke o pridruživanju';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Sakriva poruke o pridruživanju u odredišnom kanalu.';

  @override
  String get guildSettingsDefaultNotifications => 'Zadane postavke obavijesti';

  @override
  String get guildSettingsNotificationsAll => 'Sve poruke';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Obavijesti o svim porukama';

  @override
  String get guildSettingsNotificationsMentions => 'Samo spominjanja';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Obavijesti samo o spominjanjima';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Min. 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maksimalno 10 MB. Minimum: 960×540px (16:9). Prikazuje se u pozivnicama u chatu.';

  @override
  String get guildSettingsModerationContentFilterTitle =>
      'Filtriranje sadržaja';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Poruke se automatski provjeravaju radi otkrivanja eksplicitnog sadržaja u kanalima koji nisu označeni za sadržaj za odrasle.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Zajednice navedene u odjeljku „Istraži” moraju skenirati poruke svih članova. Ne možete promijeniti ovu postavku dok je vaša zajednica navedena u odjeljku „Istraži”.';

  @override
  String get guildSettingsContentFilterOff => 'Isključeno';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Neka se zajednica sama moderira';

  @override
  String get guildSettingsContentFilterNoRole => 'Filtriraj članove bez uloga';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Preporučeno za većinu zajednica';

  @override
  String get guildSettingsContentFilterAll => 'Filtriraj sve članove';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maksimalna zaštita za prostore prikladne za obitelj';

  @override
  String get guildSettingsContentWarningToggle =>
      'Prikaži upozorenje o sadržaju';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Uključuje upit za pristanak prije ulaska u bilo koji kanal.';

  @override
  String get guildSettingsContentWarningText => 'Prilagođeni tekst upozorenja';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Ovo sadrži osjetljiv sadržaj.';

  @override
  String get guildSettingsModeration2faTitle => 'Obvezna 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Zahtijevajte dvostruku autentifikaciju za moderatore prije nego što mogu zabraniti, izbaciti, privremeno isključiti ili ukloniti poruke.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Zahtijevaj 2FA za radnje moderiranja';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Omogućite 2FA na svom računu da biste promijenili ovu postavku';

  @override
  String get guildSettingsEmojiSearchHint => 'Pretražite emojije';

  @override
  String get guildSettingsEmojiUploadTitle => 'Učitaj emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Mjesta za emojije';

  @override
  String get guildSettingsEmojiDropZone =>
      'Povucite i ispustite datoteke emojija ovdje';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Učitavanje emojija nije uspjelo. Pokušajte ponovno kasnije.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nema emojija koji odgovaraju vašoj pretrazi.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Dosegli ste maksimalan broj emojija. Izbrišite neke postojeće emojije kako biste oslobodili prostor.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Nazivi emojija moraju imati najmanje 2 znaka i mogu sadržavati slova, brojeve i podvlake. Emojiji moraju biti manji od $maxSize. Statične slike automatski se smanjuju na 128x128 piksela i komprimiraju. Animirani emojiji i SVG-ovi moraju već zadovoljavati ograničenje.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Neki emojiji nisu mogli biti dodani';

  @override
  String get guildSettingsEmojiRenameTitle => 'Preimenuj emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2 – 32 znaka, slova, brojevi, podvlake.';

  @override
  String get guildSettingsEmojiColumnName => 'Naziv';

  @override
  String get guildSettingsEmojiColumnUploader => 'Učitao/la';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Izbriši emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Izbrisati :$name:? Ne može se poništiti.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Izbriši ovaj emoji iz pohrane i CDN-a';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Naziv emojija mora imati najmanje 2 znaka';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Naziv emojija mora imati najviše 32 znaka';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nevažeći naziv emojija';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nije moguće preimenovati ovaj emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nije moguće izbrisati ovaj emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Dopusti drugima kloniranje tvojih emojija';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Kada je omogućeno, članovi drugih zajednica mogu koristiti prečac \"Kloniraj\" unutar aplikacije za vaše prilagođene emojije. To ih ne sprječava da sami spreme sliku i prenesu je.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Dopusti drugima kloniranje tvojih naljepnica';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Kada je omogućeno, članovi drugih zajednica mogu koristiti prečac \"Kloniraj\" unutar aplikacije jednim klikom za vaše prilagođene naljepnice. To ih ne sprječava da sami spremaju sliku i prenose je.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Samo članovi s \"$permission\" dopuštenjem mogu ovo promijeniti.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nije moguće ažurirati kloniranje emojija';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nije moguće ažurirati kloniranje naljepnica';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Neeanimirani emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animacije ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Pretražite naljepnice';

  @override
  String get guildSettingsStickerSlotsTitle => 'Mjesta za naljepnice';

  @override
  String get guildSettingsStickerUploadTitle => 'Učitaj naljepnicu';

  @override
  String get guildSettingsStickerDropZone =>
      'Ovdje povucite i ispustite datoteku naljepnice (jednu po jednu)';

  @override
  String get guildSettingsStickerDensity => 'Gustoća naljepnica';

  @override
  String get guildSettingsStickerDensityCozy => 'Ugodno';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompaktno';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Učitavanje naljepnica nije uspjelo';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Došlo je do pogreške prilikom učitavanja naljepnica. Pokušajte ponovno.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nema naljepnica koje odgovaraju vašoj pretrazi.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Dosegli ste maksimalan broj naljepnica. Izbrišite neke postojeće naljepnice kako biste oslobodili prostor.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Naljepnice se spremaju u veličini 320x320 piksela i moraju biti manje od $maxSize. Statične slike automatski se smanjuju i komprimiraju. Animirane naljepnice i SVG-ovi već moraju biti unutar ograničenja.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Dodaj naljepnicu';

  @override
  String get guildSettingsStickerEditTitle => 'Uredi naljepnicu';

  @override
  String get guildSettingsStickerNameLabel => 'Naziv';

  @override
  String get guildSettingsStickerNameHint => 'Moja super naljepnica';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Opis';

  @override
  String get guildSettingsStickerDescriptionHint => 'Opišite naljepnicu';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Oznake ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Dodaj oznaku';

  @override
  String get guildSettingsStickerTagAdd => 'Dodaj';

  @override
  String get guildSettingsStickerNameRequired => 'Naziv je obavezan';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Naziv mora imati najmanje 2 znaka';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Naziv mora imati najviše 30 znakova';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Opis mora imati najviše 500 znakova';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nije moguće stvoriti ovu naljepnicu';

  @override
  String get guildSettingsStickerDeleteTitle => 'Izbriši naljepnicu';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Izbrisati \"$name\"? Ne može se poništiti.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Izbriši ovu naljepnicu iz pohrane i CDN-a';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nije moguće izbrisati ovu naljepnicu';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Da biste stvorili webhook, otvorite $channelSettingsPath. Još uvijek možete uređivati i organizirati sve postojeće webhookove ovdje.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Zabranjeni korisnici';

  @override
  String get guildSettingsInvitesTableInviter => 'Pozivatelj';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Kod';

  @override
  String get guildSettingsInvitesTableUses => 'Broj korištenja';

  @override
  String get guildSettingsInvitesTableCreated => 'Stvoreno';

  @override
  String get guildSettingsInvitesTableExpires => 'Istječe';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtriraj po korisniku';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtriraj po radnji';

  @override
  String get createDm => 'Stvori izravnu poruku';

  @override
  String get createGroupDm => 'Stvori grupnu izravnu poruku';

  @override
  String get createDmNewMessage => 'Nova poruka';

  @override
  String get createDmSelectFriends => 'Odaberi prijatelje';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Odaberite prijatelje za slanje poruke.';

  @override
  String get createDmSearchFriends => 'Pretražite prijatelje';

  @override
  String get createDmNoFriendsFound => 'Nema pronađenih prijatelja';

  @override
  String get createDmNoFriendsYet => 'Još nemate prijatelja';

  @override
  String get createDmClaimToStartDms =>
      'Preuzmite svoj račun za pokretanje izravnih poruka.';

  @override
  String get createDmVerifyToStartDms =>
      'Potvrdite svoju e-poštu za početak izravnih poruka.';

  @override
  String get createDmVerifyYourEmail => 'Potvrdite svoju e-poštu';

  @override
  String get createDmNewGroup => 'Nova grupa';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Stvori novu grupu s korisnikom $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Potvrdi novu grupu';

  @override
  String get createDmCreateNewGroup => 'Stvori novu grupu';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Ukloni $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Već imate grupu s ovim korisnicima. Želite li stvarno stvoriti novu? I to je u redu!';

  @override
  String get createDmNoActivityYet => 'Još nema aktivnosti';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Neke korisnike nije moguće dodati';

  @override
  String get createDmCreateWithoutThem => 'Stvori bez njih';

  @override
  String get createDmUnaddableIntro =>
      'Sljedeće osobe nije moguće dodati u ovu grupnu izravnu poruku:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Stvoriti grupni DM s preostalim primateljem/primateljima ($count) i preskočiti ostale?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nema preostalih primatelja za stvaranje grupne izravne poruke.';

  @override
  String get createDmUnaddableUserNotFound => 'Korisnik nije pronađen';

  @override
  String get createDmUnaddableBlocked =>
      'Ne možete poslati poruku ovom korisniku';

  @override
  String get createDmUnaddableNotFriends => 'Nije na popisu prijatelja';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Ne dopušta dodavanje u grupne izravne poruke';

  @override
  String get dmListMessagesTitle => 'Poruke';

  @override
  String get dmListDirectMessagesTitle => 'Izravne poruke';

  @override
  String get dmListFriendsButton => 'Prijatelji';

  @override
  String get keybindsSearchShortcuts => 'Pretražite prečace';

  @override
  String get keybindSectionDefaults => 'Zadano';

  @override
  String get keybindSectionMessages => 'Poruke';

  @override
  String get keybindSectionNavigation => 'Navigacija';

  @override
  String get keybindSectionDragAndDrop => 'Povuci i ispusti';

  @override
  String get keybindSectionChat => 'Čavrljanje';

  @override
  String get keybindSectionVoiceAndVideo => 'Glasovni i video pozivi';

  @override
  String get keybindSectionMisc => 'Razno';

  @override
  String get keybindActionShowShortcutsList =>
      'Prikaži popis tipkovničkih prečaca';

  @override
  String get keybindActionCopyText => 'Kopiraj tekst';

  @override
  String get keybindActionMarkUnread => 'Označi kao nepročitano';

  @override
  String get keybindActionFocusTextarea => 'Fokusiraj tekstualno polje';

  @override
  String get keybindActionSwitchCommunities => 'Prebacivanje između zajednica';

  @override
  String get keybindActionSwitchChannels => 'Prebacivanje između kanala';

  @override
  String get keybindActionHistoryBack =>
      'Kretanje unatrag kroz povijest pregledanih kanala';

  @override
  String get keybindActionHistoryForward =>
      'Kretanje naprijed kroz povijest pregledanih kanala';

  @override
  String get keybindActionJumpUnreadChannels => 'Skoči na nepročitane kanale';

  @override
  String get keybindActionJumpMentionChannels =>
      'Skoči na nepročitane kanale sa spominjanjima';

  @override
  String get keybindActionJumpCurrentCall => 'Skoči na trenutačni poziv';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Prebaci se između posljednje zajednice i izravnih poruka';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Prebaci na prethodnu zajednicu ili izravne poruke';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Prebaci na sljedeću zajednicu ili izravne poruke';

  @override
  String get keybindActionGoToDms => 'Idi na izravne poruke';

  @override
  String get keybindActionGoToFirstCommunity => 'Idi na prvu zajednicu';

  @override
  String get keybindActionGoToSecondCommunity => 'Idi na drugu zajednicu';

  @override
  String get keybindActionGoToThirdCommunity => 'Idi na treću zajednicu';

  @override
  String get keybindActionGoToFourthCommunity => 'Idi na četvrtu zajednicu';

  @override
  String get keybindActionGoToFifthCommunity => 'Idi na petu zajednicu';

  @override
  String get keybindActionGoToSixthCommunity => 'Idi na šestu zajednicu';

  @override
  String get keybindActionGoToSeventhCommunity => 'Idi na sedmu zajednicu';

  @override
  String get keybindActionGoToEighthCommunity => 'Idi na osmu zajednicu';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Uključi/isključi brzi preklopnik';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Stvori zajednicu ili joj se pridruži';

  @override
  String get keybindActionStartDragAndDrop => 'Pokreni povlačenje i ispuštanje';

  @override
  String get keybindActionMove => 'Premjesti';

  @override
  String get keybindActionDropItem => 'Ispusti stavku';

  @override
  String get keybindActionCancel => 'Odustani';

  @override
  String get keybindActionMarkCommunityRead => 'Označi zajednicu kao pročitanu';

  @override
  String get keybindActionMarkChannelRead => 'Označi kanal kao pročitan';

  @override
  String get keybindActionStartGroupDm => 'Započni grupnu izravnu poruku';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Uključi/isključi prikvačene poruke';

  @override
  String get keybindActionToggleInbox => 'Uključi/isključi pristiglu poštu';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Označi gornji kanal pristigle pošte kao pročitan';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Označi sve kanale pristigle pošte kao pročitane';

  @override
  String get keybindActionToggleMemberList =>
      'Uključi/isključi popis članova ili glasovni razgovor';

  @override
  String get keybindActionToggleEmojiPicker => 'Uključi/isključi birač emojija';

  @override
  String get keybindActionToggleGifPicker => 'Uključi/isključi birač GIF-ova';

  @override
  String get keybindActionToggleStickerPicker =>
      'Uključi/isključi birač naljepnica';

  @override
  String get keybindActionScrollChatUp => 'Pomakni chat prema gore';

  @override
  String get keybindActionScrollChatDown => 'Pomakni chat prema dolje';

  @override
  String get keybindActionJumpOldestUnread =>
      'Skoči na najstariju nepročitanu poruku';

  @override
  String get keybindActionFocusComposer => 'Fokusiraj tekstualno polje';

  @override
  String get keybindActionUploadFile => 'Učitaj datoteku';

  @override
  String get keybindActionCopyChannelLink => 'Kopiraj poveznicu kanala';

  @override
  String get keybindActionSendVoiceMessage => 'Pošalji glasovnu poruku';

  @override
  String get keybindActionAnswerCall => 'Javi se na dolazni poziv';

  @override
  String get keybindActionDeclineCall => 'Odbij dolazni poziv';

  @override
  String get keybindActionStartDmCall =>
      'Započni poziv u izravnoj poruci ili grupi';

  @override
  String get keybindActionToggleSoundboard => 'Uključi/isključi zvučnu ploču';

  @override
  String get keybindActionToggleCompactCallView =>
      'Proširi ili sažmi kompaktni prikaz poziva';

  @override
  String get keybindActionPushToTalkPriority =>
      'Pritisni za govor (prioritetno)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Prioritet glasovne aktivnosti';

  @override
  String get keybindActionOpenHelp => 'Otvori pomoć';

  @override
  String get keybindActionSearchMessages => 'Pretraži poruke';

  @override
  String get keybindActionOpenContextMenu => 'Otvori kontekstni izbornik';

  @override
  String get keybindActionOpenSettings => 'Otvori postavke';

  @override
  String get keybindActionOpenThemeStudio =>
      'Otvori skočni prozor studija tema';

  @override
  String get keybindActionZoomIn => 'Povećaj prikaz';

  @override
  String get keybindActionZoomOut => 'Smanji prikaz';

  @override
  String get keybindActionZoomReset => 'Poništi zumiranje';

  @override
  String get clipboardPasteFailed =>
      'Nismo mogli zalijepiti. Međuspremnik je bio prazan ili blokiran za ovu aplikaciju.';

  @override
  String get homeQuickActionDms => 'Privatne poruke';

  @override
  String get assistantNeedsLogin => 'Prvo otvorite Fluxer i prijavite se.';

  @override
  String get assistantNotInVoice => 'Niste u pozivu.';

  @override
  String get assistantNotFound => 'Fluxer to nije mogao pronaći.';

  @override
  String get assistantDmsDisabled =>
      'Izravne poruke su onemogućene na ovoj instanci.';

  @override
  String get assistantFailed => 'Fluxer to nije mogao dovršiti.';

  @override
  String get assistantOkMuted => 'Mikrofon utišan.';

  @override
  String get assistantOkUnmuted => 'Mikrofon uključen.';

  @override
  String get assistantOkLeftVoice => 'Napustili ste glasovni kanal.';

  @override
  String get assistantOkJoinedVoice => 'Pridružujem se glasovnom kanalu.';

  @override
  String get assistantOkStartedCall => 'Pokrećem poziv.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status postavljen na $status.';
  }

  @override
  String get assistantOkOpened => 'Otvaram Fluxer.';

  @override
  String get assistantOkMessageSent => 'Poruka poslana.';

  @override
  String get assistantOkCustomStatusSet => 'Prilagođeni status ažuriran.';

  @override
  String get assistantOkCustomStatusCleared => 'Prilagođeni status obrisan.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kanal s obavijestima';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Objavljujte ažuriranja koja druge zajednice mogu pratiti na svojim kanalima';

  @override
  String get channelDetailsAnnouncementChannel => 'Kanal s obavijestima';

  @override
  String get channelSettingsAnnouncementChannel => 'Kanal s obavijestima';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Omogućuje drugim zajednicama da prate ovaj kanal i primaju kopije onoga što objavite.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Prestati biti kanal s obavijestima?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanala prati ovaj kanal. Pretvaranjem u tekstualni kanal ta se praćenja uklanjaju.',
      few:
          '$count kanala prate ovaj kanal. Pretvaranjem u tekstualni kanal ta se praćenja uklanjaju.',
      one:
          '$count kanal prati ovaj kanal. Pretvaranjem u tekstualni kanal to se praćenje uklanja.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Pretvaranjem ovog kanala u tekstualni kanal uklanjaju se praćenja svih kanala koji ga prate.';

  @override
  String get channelSettingsConvertChannel => 'Pretvori';

  @override
  String get channelSettingsConvertFailed =>
      'Nije moguće pretvoriti ovaj kanal';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Ovaj kanal i dalje prate drugi kanali. Uklonite ta praćenja prije pretvaranja.';

  @override
  String get channelMenuFollow => 'Prati kanal';

  @override
  String get channelFollowTitle => 'Prati ovaj kanal';

  @override
  String get channelFollowBody =>
      'Odaberite gdje će se objavljivati poruke. Praćenje možete prekinuti bilo kada u Postavkama zajednice → Webhookovi.';

  @override
  String get channelFollowCommunity => 'Zajednica';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Ovo je kanal s dobnim ograničenjem. Ažuriranja mogu ići samo na kanale s dobnim ograničenjem.';

  @override
  String get channelFollowContentWarning =>
      'Ovaj kanal ima upozorenje o sadržaju. Ažuriranja mogu ići samo na kanale s upozorenjem o sadržaju ili dobnim ograničenjem.';

  @override
  String get channelFollowHiddenHint =>
      'Zajednice i kanali kojima ne možete upravljati webhookovima skriveni su.';

  @override
  String get channelFollowEmpty =>
      'Ne možete upravljati webhookovima ni u jednoj zajednici. Zamolite administratora da prati ovaj kanal.';

  @override
  String get channelFollowSubmit => 'Prati';

  @override
  String get channelFollowFailed => 'Nije moguće pratiti ovaj kanal.';

  @override
  String get channelFollowSuccessTitle => 'Stižu ažuriranja!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Poruke objavljene u $sourceName prikazivat će se u #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'U redu!';

  @override
  String get channelFollowBarrier =>
      'Pratite ovaj kanal kako biste primali ove objave na kanalu po svom izboru.';

  @override
  String get channelHeaderFollow => 'Prati kanal';

  @override
  String get chatMessagePublish => 'Objavi';

  @override
  String get chatMessagePublished => 'Objavljeno';

  @override
  String get chatMessagePublishConfirmTitle => 'Objaviti poruku?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Ovo šalje kopiju svakom kanalu koji prati ovaj.';

  @override
  String get chatMessagePublishedToast => 'Poruka objavljena';

  @override
  String get chatMessageAlreadyPublished => 'Ova je poruka već objavljena.';

  @override
  String get chatMessagePublishFailedTitle => 'Nije moguće objaviti ovu poruku';

  @override
  String get chatMessagePublishFailedBody =>
      'Nešto je pošlo po zlu. Pokušajte ponovno za trenutak.';

  @override
  String get chatMessagePublishLimitTitle => 'Usporite';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Možete ponovno objaviti za $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Prebrzo objavljujete. Pokušajte ponovno za trenutak.';

  @override
  String get chatMessageDeletePublished =>
      'Ovo također uklanja kopije koje su poslane kanalima koji prate ovaj.';

  @override
  String get chatMessageEditPublishedTitle => 'Uredi objavljenu poruku?';

  @override
  String get chatMessageEditPublishedBody =>
      'Ovo ažurira kopije koje su poslane kanalima koji prate ovaj kanal.';

  @override
  String get chatMessageEditPublishedSave => 'Spremi';

  @override
  String get chatMessageEditLimitTitle => 'Usporite';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Ovu objavljenu poruku možete ponovno urediti za $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Prebrzo uređujete ovu objavljenu poruku. Pokušajte ponovno za trenutak.';

  @override
  String get chatMessageOriginalDeleted => '[Izvorna poruka izbrisana]';

  @override
  String get userTagCommunity => 'Zajednica';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username je postavio/la ovaj kanal da prati $source. Poruke objavljene tamo pojavit će se ovdje.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username je postavio/la ovaj kanal da prati $source.';
  }

  @override
  String get publishNudgeNotSent => 'Još nije poslano pratiteljima.';

  @override
  String get publishNudgeHideForever => 'Ne prikazuj ponovno';

  @override
  String get publishNudgeDismiss => 'Odbaci';

  @override
  String get channelSettingsFollowedChannels => 'Praćeni kanali';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Kanali s obavijestima koje ovaj kanal prati. Prekinite praćenje kako biste prestali primati kopije.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kanali s obavijestima koje prate kanali u ovoj zajednici.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Iz $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Ažuriranja su pauzirana jer izvorni kanal više nije dostupan.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Prekinuti praćenje $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ovaj kanal prestat će primati kopije s tog kanala s obavijestima.';

  @override
  String get channelSettingsUnfollow => 'Prekini praćenje';

  @override
  String get crosspostCommunityTitle => 'Zajednica';

  @override
  String get crosspostGoToCommunity => 'Idi na zajednicu';

  @override
  String get crosspostJoinCommunity => 'Pridruži se zajednici';

  @override
  String get crosspostSourceFailed =>
      'Nismo mogli učitati ovu zajednicu. Pokušajte ponovno za trenutak.';

  @override
  String crosspostMembers(int count) {
    return '$count članova';
  }

  @override
  String crosspostOnline(int count) {
    return '$count na mreži';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuta',
      few: '$count minute',
      one: '$count minuta',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundi',
      few: '$count sekunde',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nepodržana vrsta kanala';

  @override
  String get channelUnsupportedBody =>
      'Ova verzija aplikacije ne podržava ovu vrstu kanala.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nepodržani kanal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Objave organizirane po temi i oznakama';

  @override
  String get forumChannelTypeMedia => 'Mediji';

  @override
  String get forumChannelTypeMediaDescription =>
      'Objave temeljene na slikama i videozapisima';

  @override
  String get forumNewPost => 'Nova objava';

  @override
  String get forumNewMediaPost => 'Nova medijska objava';

  @override
  String get forumSearchPosts => 'Pretraži objave';

  @override
  String get forumViewOptions => 'Razvrstavanje i prikaz';

  @override
  String get forumSearchIndexing =>
      'Pretraživanje se još priprema za ovu zajednicu. Objave će se ovdje pojaviti čim bude spremno.';

  @override
  String get forumNoPosts => 'Još nema objava';

  @override
  String get forumNoPostsHint => 'Budite prvi koji će započeti razgovor ovdje.';

  @override
  String get forumNoSearchResults =>
      'Nema objava koje odgovaraju vašoj pretrazi';

  @override
  String get forumNoSearchResultsHint =>
      'Isprobajte druge riječi ili uklonite filtar oznake.';

  @override
  String get forumCreateFirstPost => 'Stvorite prvu objavu';

  @override
  String get forumOlderPosts => 'Starije objave';

  @override
  String get forumPostsLoadFailed => 'Nije moguće učitati objave.';

  @override
  String get forumRetry => 'Pokušaj ponovno';

  @override
  String get forumPostPinned => 'Prikvačeno';

  @override
  String get forumPostLocked => 'Zaključano';

  @override
  String get forumPostArchived => 'Arhivirano';

  @override
  String get forumPostNewBadge => 'Novo';

  @override
  String get forumPostStarterDeleted => 'Izvorna poruka je izbrisana.';

  @override
  String get forumPostBlockedAuthor => 'Objava osobe koju ste blokirali';

  @override
  String get threadBlockedAuthor => 'Nit osobe koju ste blokirali';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nove poruke',
      one: '$count nova poruka',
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
  String get forumPostReact => 'Dodaj zadanu reakciju';

  @override
  String get forumOpenPost => 'Otvori objavu';

  @override
  String get forumEditTags => 'Uredi oznake';

  @override
  String get forumSaveTags => 'Spremi oznake';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odaberite najviše $count oznaka.',
      few: 'Odaberite najviše $count oznake.',
      one: 'Odaberite najviše $count oznaku.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Prikvači objavu';

  @override
  String get forumUnpinPost => 'Otkvači objavu';

  @override
  String get forumMarkPostRead => 'Označi kao pročitano';

  @override
  String get forumReportPost => 'Prijavi objavu';

  @override
  String get forumCopyPostLink => 'Kopiraj poveznicu';

  @override
  String get forumPostGuidelines => 'Smjernice za objave';

  @override
  String get forumGuidelinesPlaceholder =>
      'Recite ljudima što ovdje trebaju objavljivati i kako.';

  @override
  String get forumPostTitle => 'Naslov';

  @override
  String get forumPostMessage => 'Poruka';

  @override
  String get forumPostMessagePlaceholder => 'Napišite prvu poruku svoje objave';

  @override
  String get forumPostMediaPlaceholder => 'Dodajte opis';

  @override
  String get forumPostTags => 'Oznake';

  @override
  String get forumPostTagsRequired => 'Oznake (obavezno)';

  @override
  String get forumPostAddMedia => 'Dodaj medij';

  @override
  String get forumPostAddFile => 'Dodaj datoteku';

  @override
  String get forumPostRemoveAttachment => 'Ukloni privitak';

  @override
  String get forumPostSubmit => 'Objavi';

  @override
  String get forumPostTitleRequired => 'Dodajte naslov svojoj objavi.';

  @override
  String get forumPostMediaRequired =>
      'Dodajte barem jednu sliku ili videozapis da biste ovdje objavili.';

  @override
  String get forumPostContentRequired =>
      'Napišite poruku ili dodajte datoteku.';

  @override
  String get forumSortLatestActivity => 'Nedavna aktivnost';

  @override
  String get forumSortCreationTime => 'Datum objave';

  @override
  String get forumLayoutList => 'Prikaz popisa';

  @override
  String get forumLayoutGallery => 'Prikaz galerije';

  @override
  String get forumNewPostsUnread => 'Prikaži nepročitano za nove objave';

  @override
  String get forumNewPostsUnreadDescription =>
      'Označi ovaj kanal kao nepročitan kada netko stvori objavu.';

  @override
  String get forumPostSlowmode => 'Usporeni način rada za objave';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Čekanje između stvaranja objava. Članovi s dopuštenjem „$bypassSlowmodePermissionLabel” mogu ga zaobići.';
  }

  @override
  String get forumMessageSlowmode => 'Usporeni način rada za poruke u objavama';

  @override
  String get forumMessageSlowmodeDescription =>
      'Usporeni način rada koji se primjenjuje na poruke u novim objavama.';

  @override
  String get forumDefaultAutoArchive => 'Sakrij nakon neaktivnosti';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nove objave arhiviraju se nakon ovoliko vremena bez aktivnosti.';

  @override
  String get forumDefaultReaction => 'Zadana reakcija';

  @override
  String get forumSetDefaultReaction => 'Odaberi emoji';

  @override
  String get forumChangeDefaultReaction => 'Promijeni';

  @override
  String get forumRemoveDefaultReaction => 'Ukloni';

  @override
  String get forumDefaultSortOrder => 'Zadani redoslijed razvrstavanja';

  @override
  String get forumDefaultLayout => 'Zadani izgled';

  @override
  String get forumTagMatchSetting => 'Filtar oznaka';

  @override
  String get forumTagMatchSome => 'Bilo koja odabrana oznaka';

  @override
  String get forumTagMatchAll => 'Sve odabrane oznake';

  @override
  String get forumRequireTag => 'Zahtijevaj oznake';

  @override
  String get forumRequireTagDescription =>
      'Pri stvaranju objave potrebno je odabrati barem jednu oznaku.';

  @override
  String get forumHideMediaDownloads => 'Sakrij opcije preuzimanja medija';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Sakrij preuzimanje, otvaranje u pregledniku i kopiranje poveznice za slike i videozapise u objavama.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Oznake ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Oznake pomažu ljudima pronaći i filtrirati objave. Samo moderatori mogu dodijeliti moderirane oznake.';

  @override
  String get forumCreateTag => 'Stvori oznaku';

  @override
  String get forumEditTag => 'Uredi oznaku';

  @override
  String get forumSaveTag => 'Spremi oznaku';

  @override
  String get forumDeleteTag => 'Izbriši oznaku';

  @override
  String get forumTagName => 'Naziv oznake';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Ukloni emoji';

  @override
  String get forumTagModerated => 'Mogu dodijeliti samo moderatori';

  @override
  String get forumTagModeratedDescription =>
      'Ovu oznaku mogu dodijeliti ili ukloniti samo članovi koji mogu upravljati nitima.';

  @override
  String get forumTagModeratedBadge => 'Moderirano';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Ponovno možete objaviti za $seconds sekundi.',
      few: 'Ponovno možete objaviti za $seconds sekunde.',
      one: 'Ponovno možete objaviti za $seconds sekundu.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Započeti u P2P načinu?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Zvuk i video idu izravno između sudionika, uz manju latenciju. Drugi sudionici mogu vidjeti vašu IP adresu. Najveći broj sudionika je $maxParticipants. Tko se ne može povezati izravno, ne može sudjelovati dok netko ne prebaci na standardni poziv.';
  }

  @override
  String get voiceP2pStartConfirm => 'Započni u P2P načinu';

  @override
  String get voiceP2pStartStandard => 'Započni standardni poziv';

  @override
  String get voiceP2pJoinTitle => 'Pridružiti se P2P pozivu?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Ovaj poziv izravno povezuje sudionike. Drugi sudionici mogu vidjeti vašu IP adresu. Najveći broj sudionika je $maxParticipants. Ako se ne možete povezati izravno, ne možete sudjelovati dok netko ne prebaci na standardni poziv.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ovaj kanal dopušta samo P2P pozive. Sudionici se povezuju izravno i mogu vidjeti vašu IP adresu. Najveći broj sudionika je $maxParticipants. Ako se ne možete povezati izravno, ne možete sudjelovati.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Pridruži se';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Ne pitaj ponovno, uvijek pristani';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Uvijek pristani na pridruživanje P2P pozivima';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Pridružite se P2P pozivima bez pitanja. Drugi sudionici mogu vidjeti vašu IP adresu.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Izravna veza. Mediji su šifrirani između sudionika.';

  @override
  String get voiceP2pSwitchToStandard => 'Prebaci na standardni poziv';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Svi u pozivu prelaze na standardni poziv preko poslužitelja.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Izravnu vezu nije bilo moguće uspostaviti. Napustite poziv ili prebacite sve na standardni poziv.';

  @override
  String get voiceP2pUnavailableError => 'P2P pozivi trenutno nisu dostupni.';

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
      'Ovo je P2P poziv i za pridruživanje je potreban vaš pristanak.';

  @override
  String get voiceChannelFullError => 'Ovaj je poziv pun.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Dijeljenje zaslona s ovog uređaja nije dostupno u P2P pozivima.';

  @override
  String get channelMenuJoinP2p => 'Pokreni P2P poziv';

  @override
  String get channelSettingsRtcP2pLabel => 'Samo P2P pozivi';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Sudionici se povezuju izravno i mogu vidjeti IP adrese jedni drugih. Svi moraju pristati prije pridruživanja. Najveći broj sudionika je $maxParticipants.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nije moguće izravno se povezati s korisnikom $name';
  }

  @override
  String get favoritesRenameCategory => 'Preimenuj kategoriju';

  @override
  String get friendAcceptFailedTitle =>
      'Nije moguće prihvatiti zahtjev za prijateljstvo';

  @override
  String get friendAcceptUnavailable =>
      'Taj zahtjev za prijateljstvo više nije dostupan. Osvježite i pokušajte ponovno.';

  @override
  String get friendAcceptClaimToAccept =>
      'Dovršite registraciju kako biste prihvatili zahtjeve za prijateljstvo.';

  @override
  String get friendAcceptFailedMessage =>
      'Nije moguće prihvatiti zahtjev za prijateljstvo. Pokušajte ponovno.';

  @override
  String get friendCancelFailedTitle =>
      'Nije moguće otkazati zahtjev za prijateljstvo';

  @override
  String get friendIgnoreFailedTitle =>
      'Nije moguće zanemariti zahtjev za prijateljstvo';

  @override
  String get friendIgnoreFailedMessage =>
      'Nije moguće zanemariti zahtjev za prijateljstvo. Pokušajte ponovno.';

  @override
  String get friendRemoveFailedTitle => 'Nije moguće ukloniti prijatelja';

  @override
  String get friendRemoveFailedMessage =>
      'Nije moguće ukloniti ovog prijatelja. Pokušajte ponovno.';

  @override
  String get userBlockFailedTitle => 'Nije moguće blokirati korisnika';

  @override
  String get userBlockSystemAccount => 'Ovaj se račun ne može blokirati.';

  @override
  String get userBlockFailedMessage =>
      'Nije moguće blokirati ovog korisnika. Pokušajte ponovno.';

  @override
  String get userUnblockFailedTitle => 'Nije moguće deblokirati korisnika';

  @override
  String get userUnblockFailedMessage =>
      'Nije moguće deblokirati ovog korisnika. Pokušajte ponovno.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Želite li otkazati zahtjev za prijateljstvo korisniku $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Nešto je pošlo po zlu';

  @override
  String get errorUnexpectedTryAgain =>
      'Došlo je do neočekivane pogreške. Pokušajte ponovno.';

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
  String get errorMessagingPausedTitle => 'Slanje poruka je pauzirano';

  @override
  String get errorMessagingPausedMessage =>
      'Slanje poruka na vašem računu je pauzirano. Pogledajte e-poštu: dovoljan je jedan brzi korak za nastavak.';

  @override
  String get errorFeatureDisabledTitle => 'Značajka je privremeno onemogućena';

  @override
  String get errorFeatureDisabledMessage =>
      'Ova je značajka pauzirana. Pokušajte ponovno kasnije.';

  @override
  String get dmErrorStartConversationTitle =>
      'Nije moguće započeti ovaj razgovor';

  @override
  String get dmErrorCannotMessageMessage =>
      'Možda ne prihvaćaju poruke od vas ili više ne dijelite zajednicu.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Ovaj korisnik više ne postoji. Osvježite i pokušajte ponovno.';

  @override
  String get dmErrorClaimMessage =>
      'Morate preuzeti svoj račun prije nego što možete započeti izravnu poruku.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Morate potvrditi svoju adresu e-pošte prije nego što možete započeti izravnu poruku.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Ova grupa ima previše ljudi';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Dodali ste više osoba nego što grupna izravna poruka dopušta. Uklonite ih nekoliko i pokušajte ponovno.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Dosegli ste ograničenje grupnih izravnih poruka';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Vi ili netko koga dodajete već ima maksimalan broj otvorenih grupnih izravnih poruka. Napustite jednu i pokušajte ponovno.';

  @override
  String get groupDmAddFailedTitle => 'Nije moguće dodati u grupu';

  @override
  String get groupDmInviteFailedTitle =>
      'Nije moguće stvoriti poveznicu za pozivnicu';

  @override
  String get dmCloseFailedTitle => 'Nije moguće zatvoriti izravnu poruku';

  @override
  String get groupDmLeaveFailedTitle => 'Nije moguće napustiti grupu';

  @override
  String get inviteJoinFailedTitle => 'Nije moguće pridružiti se zajednici';

  @override
  String get inviteErrorPausedMessage =>
      'Administratori su pauzirali pozivnice — trenutačno se ne možete pridružiti.';

  @override
  String get inviteErrorAtCapacityTitle => 'Zajednica je puna';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ova je zajednica dosegla maksimalan broj članova i trenutačno ne prima nove članove.';

  @override
  String get inviteErrorPresenceTitle => 'Potrebna je aktivna veza';

  @override
  String get inviteErrorPresenceMessage =>
      'Privremene pozivnice zahtijevaju aktivnu vezu. Provjerite je i pokušajte ponovno.';

  @override
  String get inviteErrorBannedTitle => 'Zabranjen vam je pristup';

  @override
  String get inviteErrorBannedMessage =>
      'Zabranjen vam je pristup ovoj zajednici i ne možete se pridružiti.';

  @override
  String get inviteErrorIpBannedTitle => 'Vaša IP adresa je zabranjena';

  @override
  String get inviteErrorIpBannedMessage =>
      'Vaša IP adresa je zabranjena u ovoj zajednici i ne možete se pridružiti.';

  @override
  String get inviteErrorClaimTitle => 'Potrebna je provjera računa';

  @override
  String get inviteErrorClaimMessage =>
      'Prvo dodajte e-poštu i lozinku svom računu.';

  @override
  String get leaveCommunityFailedTitle => 'Napuštanje zajednice nije uspjelo';

  @override
  String get leaveCommunityFailedMessage =>
      'Zajednicu trenutačno nije moguće napustiti. Pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get chatSendFailedTitle => 'Vaša poruka nije poslana';

  @override
  String get chatSendFailedMessage => 'Pokušajte ponovno poslati poruku.';

  @override
  String get chatSendTooQuickTitle => 'Prebrzo šaljete poruke';

  @override
  String get chatRateLimitedMessage =>
      'Usporite — pričekajte trenutak prije nego što pokušate ponovno.';

  @override
  String get chatMatureContentTitle => 'Sadržaj za odrasle nije dopušten';

  @override
  String get chatMatureContentGuildMessage =>
      'Ovaj kanal nije označen za sadržaj za odrasle. Sadržaj za odrasle može se slati samo u kanalima označenima za sadržaj za odrasle. Zamolite moderatora da ažurira ovaj kanal ako je prikladno.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Vi ili osoba kojoj šaljete poruke odlučili ste blokirati osjetljive medije u izravnim porukama. Oboje to možete promijeniti u $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ova grupa nije označena za sadržaj za odrasle. Vlasnik grupe može uključiti sadržaj za odrasle u postavkama grupe ako svi u grupi imaju 18 ili više godina.';

  @override
  String get chatFileTooLargeTitle => 'Datoteka je prevelika';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Jedna ili više datoteka koje pokušavate prenijeti premašuju maksimalnu veličinu od $maxSize po datoteci.';
  }

  @override
  String get chatHeavyTitle => 'Opa, ovo je previše';

  @override
  String get chatReactionsHeavyMessage =>
      'Ova je poruka pretrpana. Neke reakcije treba ukloniti prije nego što dodate nove.';

  @override
  String get chatReactionTimedOut =>
      'Ne možete dodavati nove reakcije dok imate vremensko ograničenje.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count datoteka',
      few: '$count datoteke',
      one: '$count datoteku',
    );
    return 'Odjednom možete prenijeti najviše $_temp0. Pokušajte ponovno s manje datoteka.';
  }

  @override
  String get chatEditTooQuickTitle => 'Prebrzo uređujete poruke';

  @override
  String get chatEditFailedMessage => 'Pokušajte ponovno urediti poruku.';

  @override
  String get chatDeleteTooQuickTitle => 'Prebrzo brišete poruke';

  @override
  String get chatDeleteTooQuickMessage =>
      'Pričekajte trenutak prije brisanja više poruka.';

  @override
  String get chatDeleteFailedTitle => 'Nije moguće izbrisati poruku';

  @override
  String get chatDeleteFailedMessage =>
      'Pokušajte ponovno izbrisati tu poruku.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Nije moguće izbrisati privitak';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Pokušajte ponovno izbrisati taj privitak.';

  @override
  String get chatAltTextFailedTitle => 'Nije moguće ažurirati zamjenski tekst';

  @override
  String get chatAltTextUnknownMessage => 'Ova poruka više ne postoji.';

  @override
  String get chatAltTextNoPermission => 'Ne možete urediti ovu poruku.';

  @override
  String get chatAltTextUnavailable =>
      'Uređivanje je privremeno nedostupno. Pokušajte ponovno kasnije.';

  @override
  String get chatAltTextFailedMessage =>
      'Nije moguće ažurirati zamjenski tekst. Pokušajte ponovno.';

  @override
  String get chatPinFailedTitle => 'Prikvačivanje poruke nije uspjelo';

  @override
  String get chatUnpinFailedTitle => 'Otkvačivanje poruke nije uspjelo';

  @override
  String get chatPinFailedMessage =>
      'Nešto je pošlo po zlu. Pokušajte ponovno kasnije.';

  @override
  String get chatPinBlockedMessage =>
      'Trenutačno ne možete komunicirati s ovim korisnikom.';

  @override
  String get bookmarkLimitTitle => 'Dosegnuto ograničenje oznaka';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count označenih poruka',
      few: '$count označene poruke',
      one: '$count označenu poruku',
    );
    return 'Imate $_temp0. Uklonite jednu da biste dodali novu.';
  }

  @override
  String get errorContentBlockedTitle => 'Sadržaj blokiran';

  @override
  String get errorContentBlockedMessage =>
      'Vaša radnja nije mogla biti dovršena jer ju je naš sigurnosni sustav označio. Ako mislite da je ovo pogreška, obratite se podršci.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Vaša radnja nije mogla biti dovršena jer ju je naš sigurnosni sustav označio. Ako mislite da je ovo pogreška, obratite se administratorima ove instance.';

  @override
  String get channelDeletedToast => 'Kanal izbrisan';

  @override
  String get categoryDeletedToast => 'Kategorija izbrisana';

  @override
  String get channelDeleteNoPermissionTitle => 'Ne možete izbrisati ovo';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nemate dopuštenje za brisanje ovog kanala.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nemate dopuštenje za brisanje ove kategorije.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Već izbrisano';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ovaj kanal više ne postoji. Možda je već izbrisan.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ova kategorija više ne postoji. Možda je već izbrisana.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Nije moguće izbrisati ovaj kanal';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nije moguće izbrisati ovu kategoriju';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nije moguće ažurirati dopuštenja kanala';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nije moguće spremiti postavke kanala';

  @override
  String get emojiSlotsFullTitle => 'Nema dostupnih mjesta za emojije';

  @override
  String get stickerSlotsFullTitle => 'Nema dostupnih mjesta za naljepnice';

  @override
  String get emojiSomeFailedMessage =>
      'Pregledajte ove datoteke i pokušajte ponovno s manjim ili jednostavnijim slikama.';

  @override
  String get emojiNameInvalidCharacters =>
      'Nazivi emojija mogu sadržavati samo slova, brojeve i podvlake.';

  @override
  String get emojiErrorGoneTitle => 'Ovaj emoji više ne postoji';

  @override
  String get emojiRenameGoneMessage =>
      'Možda je izbrisan. Naziv je vraćen na prethodno stanje.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Ne možete preimenovati ovaj emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nemate dopuštenje za preimenovanje ovog emojija. Naziv je vraćen na prethodni.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Pričekajte trenutak pa pokušajte ponovno preimenovati.';

  @override
  String get emojiRenameFailedMessage =>
      'Naziv je vraćen na prethodno stanje. Pokušajte ponovno za trenutak.';

  @override
  String get emojiDeleteGoneMessage => 'Izgleda da je već izbrisan.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Ne možete izbrisati ovaj emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nemate dopuštenje za brisanje ovog emojija.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Pričekajte trenutak pa pokušajte ponovno izbrisati.';

  @override
  String get stickerTooLargeTitle => 'Naljepnica je prevelika';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Usluga za prijenos odbila je ovu naljepnicu jer je veća od $maxSize. Pokušajte s manjom datotekom, jednostavnijom slikom ili kraćom animacijom.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Nešto je pošlo po zlu tijekom pripreme ove naljepnice. Pokušajte s drugom datotekom ili pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get stickerUpdateFailedTitle => 'Nije moguće ažurirati ovu naljepnicu';

  @override
  String get moderationTimeoutFailed =>
      'Postavljanje vremenskog ograničenja članu nije uspjelo. Pokušajte ponovno.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Uklanjanje vremenskog ograničenja nije uspjelo. Pokušajte ponovno.';

  @override
  String get moderationKickFailed =>
      'Izbacivanje člana nije uspjelo. Pokušajte ponovno.';

  @override
  String get moderationBanFailed =>
      'Zabrana pristupa članu nije uspjela. Pokušajte ponovno.';

  @override
  String get transferOwnershipFailedTitle => 'Prijenos vlasništva nije uspio';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Vlasništvo trenutačno nije moguće prenijeti na korisnika $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nije moguće opozvati zabranu';

  @override
  String get voiceModerationNoPermissionTitle => 'Ne možete to učiniti';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nemate dopuštenje za tu radnju nad ovim članom.';

  @override
  String get voiceModerationLeftTitle => 'Napustio/la je poziv';

  @override
  String get voiceModerationLeftMessage =>
      'Ovaj član više nije povezan s glasovnim kanalom.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Član nije pronađen';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Ovaj član više nije u zajednici. Osvježite i pokušajte ponovno.';

  @override
  String get voiceJoinTimedOut =>
      'Ne možete se pridružiti dok imate vremensko ograničenje.';

  @override
  String get voiceJoinClaimAccount =>
      'Preuzmite svoj račun da biste se pridružili ovom glasovnom kanalu.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Preuzmite svoj račun da biste pokrenuli 1:1 pozive ili im se pridružili.';

  @override
  String get voiceJoinUserLimit =>
      'Ovaj glasovni kanal dosegao je ograničenje broja korisnika. Pokušajte ponovno kasnije ili se pridružite drugom kanalu.';

  @override
  String get voiceJoinConnectionLimit =>
      'Dosegli ste ograničenje broja veza za ovaj glasovni kanal.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ovaj glasovni kanal više nije dostupan.';

  @override
  String get avatarUploadFailedTitle => 'Nije moguće prenijeti avatar';

  @override
  String get bannerUploadFailedTitle => 'Nije moguće prenijeti naslovnu sliku';

  @override
  String get animatedImageUseStatic => 'Umjesto toga prenesite statičnu sliku.';

  @override
  String get passkeyDeleteFailedTitle =>
      'Nije moguće izbrisati pristupni ključ';

  @override
  String get premiumPaymentsUnavailableTitle => 'Plaćanja su nedostupna';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Plaćanja su privremeno nedostupna. Pokušajte ponovno za koji trenutak.';

  @override
  String get premiumNoSubscriptionTitle => 'Nema aktivne pretplate';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nismo pronašli aktivnu pretplatu na ovom računu. Osvježite i pokušajte ponovno.';

  @override
  String get premiumAlreadyCancelingTitle =>
      'Već je postavljeno za otkazivanje';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Vaša je pretplata već postavljena da se otkaže na kraju obračunskog razdoblja.';

  @override
  String get premiumNotCancelingTitle => 'Otkazivanje pretplate nije zakazano';

  @override
  String get premiumNotCancelingMessage =>
      'Vaša pretplata nije postavljena za otkazivanje pa nema što ponovno aktivirati.';

  @override
  String get premiumCancelFailedTitle => 'Nije moguće otkazati pretplatu';

  @override
  String get premiumCancelFailedMessage =>
      'Nešto je pošlo po zlu prilikom otkazivanja vaše pretplate. Pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nije moguće ponovno aktivirati pretplatu';

  @override
  String get premiumReactivateFailedMessage =>
      'Nešto je pošlo po zlu prilikom ponovnog aktiviranja vaše pretplate. Pokušajte ponovno za nekoliko trenutaka.';

  @override
  String get premiumRefundConfirmTitle =>
      'Želite li povrat novca za svoju najnoviju kupnju?';

  @override
  String get premiumRefundConfirmBody =>
      'Ovo vraća novac za vašu najnoviju fakturu i otkazuje sve povezane pretplate. Nećete moći sami zatražiti povrat novca sljedećih 30 dana.';

  @override
  String get premiumRefundConfirm => 'Zatraži povrat novca';

  @override
  String get premiumRefundIssuedToast =>
      'Povrat je izvršen. Može potrajati nekoliko radnih dana da se pojavi.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Izvan roka za povrat novca';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Vaša najnovija kupnja više nije unutar roka za povrat novca. Obratite se podršci za probleme s naplatom.';

  @override
  String get premiumRefundCooldownTitle => 'Nedavno ste zatražili povrat novca';

  @override
  String get premiumRefundCooldownMessage =>
      'Nedavno ste već koristili samoposlužni povrat novca. Ponovno ga možete zatražiti nakon što završi razdoblje mirovanja.';

  @override
  String get premiumRefundNothingTitle => 'Nema ničega za povrat novca';

  @override
  String get premiumRefundNothingMessage =>
      'Nismo pronašli nedavnu kupnju za povrat novca na ovom računu.';

  @override
  String get premiumRefundFailedTitle =>
      'Nije moguće vratiti novac za ovu kupnju';

  @override
  String get premiumRefundFailedMessage =>
      'Nešto je pošlo po zlu prilikom obrade vašeg povrata novca. Obratite se podršci ako se ovo nastavi događati.';

  @override
  String get premiumVerifyEmailTitle => 'Prvo potvrdite svoju e-poštu';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Morate potvrditi svoju e-poštu prije nego što možete kupiti $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Plaćanje nije dostupno';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Plaćanje je blokirano za ovaj račun. Ako trebate pomoć, obratite se na $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Plaćanje je blokirano za ovaj račun.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nije moguće povezati se s $domain. Provjerite internetsku vezu i pokušajte ponovno.';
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
