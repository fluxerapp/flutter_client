// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class FluxerLocalizationsCs extends FluxerLocalizations {
  FluxerLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get chatJumpToPresent => 'Přejít na aktuální zprávy';

  @override
  String get chatViewingOlderMessages => 'Zobrazujete starší zprávy';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Přejít na první nepřečtenou zprávu';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Označit jako přečtené';

  @override
  String get chatNewMessagesBarMarkRead => 'Označit jako přečtené';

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

    return '$unreadCountString+ nových zpráv od $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nových zpráv',
      many: '$unreadCount nové zprávy',
      few: '$unreadCount nové zprávy',
      one: '$unreadCount nová zpráva',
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

    return '$unreadCountString+ nových od $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nových',
      many: '$unreadCount nové',
      few: '$unreadCount nové',
      one: '$unreadCount nová',
    );
    return '$_temp0 od $shortTime';
  }

  @override
  String get reconnectingBody =>
      'S instancí je něco v nepořádku.\nMělo by se to za chvilku opravit!';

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
  String get gatewayReconnectingToast => 'Opětovné připojování…';

  @override
  String get gatewayReconnectTryAgain => 'Zkusit znovu';

  @override
  String get gatewayConnectedToast => 'Připojeno';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Jste offline. Fluxer se znovu připojí, jakmile budete zase online.';

  @override
  String get sessionExpiredToast =>
      'Vaše relace vypršela. Přihlaste se prosím znovu.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Váš účet bude smazán $date. Pokud se do té doby přihlásíte, smazání se zruší.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Smazání vašeho účtu je naplánováno. Pokud se přihlásíte před datem smazání, smazání se zruší.';

  @override
  String get accountDeletionImmediateNotice =>
      'Váš účet právě mažeme. Pokud má váš účet e-mailovou adresu, pošleme vám e-mail, až bude hotovo.';

  @override
  String get accountDeletionImmediateNoticeNoEmail => 'Váš účet právě mažeme.';

  @override
  String get accountDisabledNotice =>
      'Váš účet je deaktivovaný. Až ho budete chtít znovu používat, stačí se přihlásit.';

  @override
  String splashStartupFailed(String error) {
    return 'Spuštění selhalo: $error';
  }

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get splashConnectionLost => 'Připojení ztraceno';

  @override
  String get splashViewOnStatusPage => 'Zobrazit na stránce stavu';

  @override
  String get splashConnectionIssuesPrompt => 'Problémy s připojením?';

  @override
  String get splashStatusPageLink => 'Stránka stavu';

  @override
  String get splashReadIncident => 'Přečíst incident';

  @override
  String get splashIncidentHistory => 'Historie incidentů';

  @override
  String get nagbarLearnMore => 'Zjistit více';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Údržba je naplánována na $localizedTime. Předpokládaná doba trvání: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Probíhá údržba. Předpokládaná doba trvání: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Údržba je dokončena.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Zdravíme, $displayName! Dokončete registraci svého účtu, abyste k němu neztratili přístup.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Zdravíme, $displayName! Ověřte prosím svou e-mailovou adresu.';
  }

  @override
  String get verificationResendEmail => 'Znovu odeslat e-mail';

  @override
  String get verificationEmailSent =>
      'Ověřovací e-mail byl odeslán. Zkontrolujte si doručenou poštu.';

  @override
  String get verificationEmailRateLimited =>
      'Vyžádali jste si příliš mnoho ověřovacích e-mailů. Počkejte chvíli a zkuste to znovu.';

  @override
  String get nagbarOpenSettings => 'Otevřít nastavení';

  @override
  String get systemPermissionSettingsTitle => 'Povolit oprávnění';

  @override
  String get systemPermissionSettingsOpenSettings => 'Otevřít nastavení';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName nemá přístup k vašemu mikrofonu. Můžete ho povolit v nastavení soukromí vašeho zařízení.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName nemá přístup k vašemu fotoaparátu. Můžete ho povolit v nastavení soukromí vašeho zařízení.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName nemá přístup k vaší fotogalerii. Můžete ho povolit v nastavení soukromí vašeho zařízení.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName nemá oprávnění odesílat oznámení. Můžete ho povolit v nastavení zařízení.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Vaše předplatné se neobnovilo, ale stále máte přístup k výhodám $productName do $graceDate. Podnikněte kroky hned teď, jinak přijdete o všechny výhody.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Vaše předplatné $productName se nepodařilo obnovit. Výhody $productName vám zůstanou do $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Vaše předplatné $productName vypršelo. Obnovte si ho a zachovejte si své výhody.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Vaše předplatné $productName vypršelo.';
  }

  @override
  String get nagbarManageSubscription => 'Spravovat předplatné';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Vítejte v $productFullName. Prozkoumejte výhody svého členství v $productName a spravujte své předplatné.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Zobrazit funkce $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Čeká na vás nový kód dárku ve vaší inventáři dárků.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Máte $count nových kódů dárků čekajících ve vaší inventáři dárků.';
  }

  @override
  String get nagbarViewGiftInventory => 'Zobrazit inventář dárků';

  @override
  String get nagbarVisionaryMfa =>
      'Povolte dvoufaktorové ověřování k ochraně svého účtu Visionary.';

  @override
  String get nagbarEnableMfa => 'Zapnout 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Povolte oznámení, abyste nepřišli o zprávy a zmínky.';

  @override
  String get nagbarEnableNotifications => 'Zapnout oznámení';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Zadejte platnou e-mailovou adresu.';

  @override
  String get password => 'Heslo';

  @override
  String get forgotPassword => 'Zapomněli jste heslo?';

  @override
  String get logIn => 'Přihlásit se';

  @override
  String get logInWithPasskey => 'Přihlásit se pomocí klíče';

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
          'Přihlášením souhlasíte s <terms>Podmínkami služby</terms> a <privacy>Zásadami ochrany osobních údajů</privacy>.',
      'terms': 'Přihlášením souhlasíte s <terms>Podmínkami služby</terms>.',
      'other':
          'Přihlášením souhlasíte s <privacy>Zásadami ochrany osobních údajů</privacy>.',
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
    return 'Pokračovat s $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Přihlaste se pomocí poskytovatele jednotného přihlášení vaší organizace.';

  @override
  String get failedToStartSso => 'Nepodařilo se spustit jednotné přihlášení';

  @override
  String get ssoCancelled => 'Přihlášení SSO bylo zrušeno';

  @override
  String preferSso(String provider) {
    return 'Preferujete SSO? Pokračujte s $provider.';
  }

  @override
  String get needAccountPrompt => 'Potřebujete účet? ';

  @override
  String get register => 'Registrovat se';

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
  String get orDivider => 'NEBO';

  @override
  String get cancel => 'Zrušit';

  @override
  String get ipAuthCheckEmail => 'Zkontrolujte svůj e-mail';

  @override
  String ipAuthDescription(String email) {
    return 'Poslali jsme e-mail s odkazem pro autorizaci tohoto přihlášení. Otevřete si prosím schránku pro $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Připojení ztraceno';

  @override
  String get ipAuthConnectionLostDescription =>
      'Ztratili jsme spojení při čekání na autorizaci. Zkuste to prosím znovu.';

  @override
  String get ipAuthLinkExpired => 'Platnost odkazu pro přihlášení vypršela';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Platnost tohoto odkazu pro autorizaci vypršela. Znovu se prosím přihlaste.';

  @override
  String get ipAuthResendEmail => 'Znovu odeslat e-mail';

  @override
  String get ipAuthResent => 'Znovu odesláno';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Zpět';

  @override
  String get next => 'Další';

  @override
  String get create => 'Vytvořit';

  @override
  String get mfaTitle => 'Dvoufaktorové ověřování';

  @override
  String get mfaChooseMethod => 'Vyberte metodu ověření';

  @override
  String get mfaMethodTotp => 'Aplikace pro ověření';

  @override
  String get mfaMethodWebauthn => 'Bezpečnostní klíč / přístupový klíč';

  @override
  String get mfaTotpDescription =>
      'Zadejte 6místný kód z vaší aplikace pro ověření nebo jeden z vašich záložních kódů.';

  @override
  String get mfaCodeLabel => 'Kód';

  @override
  String get mfaTryAnotherMethod => 'Zkusit jinou metodu';

  @override
  String get mfaPasskeyUnavailable =>
      'Přístupové klíče z této instance v této aplikaci nefungují a váš účet nemá žádný jiný způsob ověření. Přihlaste se místo toho na webu.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Zkusit místo toho bezpečnostní klíč / přístupový klíč';

  @override
  String get mfaUseBackupCode => 'Použít záložní kód';

  @override
  String get mfaUseAuthenticatorCode => 'Použít kód z ověřovací aplikace';

  @override
  String get accountSelectorTitle => 'Vyberte účet';

  @override
  String get accountSelectorDescription => 'Vyberte účet, nebo přidejte jiný.';

  @override
  String get accountAdd => 'Přidat účet';

  @override
  String get accountRemoveDescription =>
      'Tímto odstraníte uloženou relaci pro tento účet.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Odhlásit se z účtu $identifier?';
  }

  @override
  String get accountExpired => 'Vypršela platnost';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Vaše relace pro $name vypršela. Přihlaste se znovu.';
  }

  @override
  String get accountManageTitle => 'Spravovat účty';

  @override
  String get accountSwitchFailed =>
      'Nepodařilo se přepnout účty. Zkuste to znovu.';

  @override
  String get profileTabMenuSwitchAccounts => 'Přepnout účty';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Nastavit stav';

  @override
  String get statusOnlineStatusSection => 'Stav online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Neaktivní';

  @override
  String get statusDnd => 'Nerušit';

  @override
  String get statusInvisible => 'Neviditelný';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Dokud to nezměním';

  @override
  String get statusDontClear => 'Nemazat';

  @override
  String get statusFor10Seconds => 'Na 10 sekund';

  @override
  String get statusClearAfter10Seconds => '10 sekund';

  @override
  String get statusClearAfter15Minutes => '15 minut';

  @override
  String get statusClearAfter30Minutes => '30 minut';

  @override
  String get statusClearAfter1Hour => '1 hodina';

  @override
  String get statusClearAfter3Hours => '3 hodiny';

  @override
  String get statusClearAfter4Hours => '4 hodiny';

  @override
  String get statusClearAfter8Hours => '8 hodin';

  @override
  String get statusClearAfter24Hours => '24 hodin';

  @override
  String get statusClearAfter3Days => '3 dny';

  @override
  String get statusDndDescription => 'Na počítači nebudete dostávat oznámení';

  @override
  String get statusInvisibleDescription => 'Budete vypadat offline';

  @override
  String get customStatusSetTitle => 'Nastavit vlastní stav';

  @override
  String get customStatusCurrentHint => 'Vlastní stav';

  @override
  String get customStatusClear => 'Vymazat vlastní stav';

  @override
  String get customStatusPlaceholder => 'Co se děje?';

  @override
  String get customStatusChooseEmoji => 'Vyberte emoji';

  @override
  String get customStatusClearAfter => 'Vymazat po';

  @override
  String get customStatusSave => 'Uložit';

  @override
  String get accountActive => 'Aktivní účet';

  @override
  String get signOut => 'Odhlásit se';

  @override
  String get suspendedTemporaryTitle => 'Účet pozastaven';

  @override
  String get suspendedBannedTitle => 'Účet zablokován';

  @override
  String get suspendedClosedTitle => 'Účet zrušen';

  @override
  String get suspendedWhatHappened => 'Co se stalo';

  @override
  String get suspendedWhy => 'Proč';

  @override
  String get suspendedHowWeDecided => 'Jak jsme rozhodli';

  @override
  String get suspendedHowToAppeal => 'Jak se odvolat';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Poznámka od našeho týmu: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID rozhodnutí: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Pravidlo: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Pokud si myslíte, že jsme se zmýlili, napište na $email a uveďte své uživatelské jméno.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Pokud si myslíte, že jsme se zmýlili, napište na $email do $deadline. Uveďte ID rozhodnutí a své uživatelské jméno. Odvolání je zdarma a každé posoudí člověk.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Pokud si myslíte, že jsme se zmýlili, napište na $email do $deadline. Pokud můžete, pište z e-mailové adresy svého účtu a uveďte ID rozhodnutí. Odvolání je zdarma a každé posoudí člověk.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Pokud chcete požádat o smazání svého účtu a dat, napište na $email z adresy svého účtu.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Pokud chcete požádat o smazání svého účtu a dat, napište na $email a uveďte své uživatelské jméno.';
  }

  @override
  String get suspendedBackToLogin => 'Zpět na přihlášení';

  @override
  String get forgotPasswordTitle => 'Zapomněli jste heslo?';

  @override
  String get forgotPasswordDescription =>
      'Zadejte svou e-mailovou adresu a my vám pošleme odkaz pro resetování hesla.';

  @override
  String get forgotPasswordSubmit => 'Odeslat odkaz pro resetování';

  @override
  String get forgotPasswordSentTitle => 'Zkontrolujte svůj e-mail';

  @override
  String get forgotPasswordSentDescription =>
      'Odeslali jsme vám pokyny k resetování hesla na vaši e-mailovou adresu. Zkontrolujte prosím svou schránku a klikněte na odkaz pro resetování hesla.';

  @override
  String get forgotPasswordBackToLogin => 'Zpět na přihlášení';

  @override
  String get resetPasswordTitle => 'Nastavit nové heslo';

  @override
  String get resetPasswordDescription =>
      'Zadejte své nové heslo níže, abyste dokončili proces resetování.';

  @override
  String get resetPasswordNewPassword => 'Nové heslo';

  @override
  String get resetPasswordConfirm => 'Potvrďte nové heslo';

  @override
  String get resetPasswordSubmit => 'Obnovit heslo';

  @override
  String get resetPasswordMismatch => 'Hesla se neshodují.';

  @override
  String get recoverAccountTitle => 'Obnovit účet';

  @override
  String get recoverAccountDescription =>
      'Zadejte své uživatelské jméno a obnovovací klíč z vaší obnovovací sady a poté zvolte nové heslo.';

  @override
  String get recoverAccountNoKit =>
      'Žádný záchranný balíček? Požádejte administrátora této instance o odkaz na obnovení hesla.';

  @override
  String get recoveryKitTitle => 'Vaše sada pro obnovení';

  @override
  String get recoveryKitCreatedDescription =>
      'Pokud zapomenete heslo, tato sada je jediný způsob, jak se dostat zpět do svého účtu. Uložte si ji na bezpečné místo, například do správce hesel nebo jako tištěnou kopii.';

  @override
  String get recoveryKitReplacedDescription =>
      'Vaše stará sada pro obnovení již nefunguje. Tuto novou si uložte na bezpečné místo.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Vaše heslo bylo resetováno. Vaše stará sada pro obnovení již nefunguje. Uložte si tuto novou sadu na bezpečné místo.';

  @override
  String get recoveryKitWarning =>
      'Kdokoli s tímto klíčem může resetovat vaše heslo. Nikdy ho nesdílejte.';

  @override
  String get recoveryKitKeyLabel => 'Obnovovací klíč';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Klíč k obnovení $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Tuto stránku si uložte na bezpečné místo. Pokud zapomenete heslo, můžete ji použít k obnovení přístupu ke svému účtu. Kdokoli s tímto obnovovacím klíčem může resetovat vaše heslo, takže ho nikdy nesdílejte.';

  @override
  String get recoveryKitInstanceLabel => 'Instance';

  @override
  String get recoveryKitCreatedAtLabel => 'Vytvořeno';

  @override
  String get recoveryKitQrCaption =>
      'Naskenujte a otevřete stránku pro obnovení s předvyplněnými údaji.';

  @override
  String get recoveryKitStepsTitle => 'Jak obnovit svůj účet';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Přejděte na $recoverUrl nebo naskenujte QR kód.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Zadejte své uživatelské jméno a tento obnovovací klíč.';

  @override
  String get recoveryKitStepPassword =>
      'Zvolte nové heslo. Dostanete novou sadu pro obnovení a tato přestane fungovat.';

  @override
  String get recoveryKitBackupCodesTitle => 'Dvoufaktorové záložní kódy';

  @override
  String get recoveryKitBackupCodesNote =>
      'Každý kód funguje jednou místo vaší aplikace pro ověřování.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nepodařilo se načíst vaše záložní kódy.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Zahrnout mé záložní kódy dvoufázového ověření do uloženého obrázku';

  @override
  String get recoveryKitCopy => 'Kopírovat';

  @override
  String get recoveryKitCopied => 'Klíč pro obnovení zkopírován';

  @override
  String get recoveryKitSaveImage => 'Uložit obrázek';

  @override
  String get recoveryKitSaved => 'Sada pro obnovení uložena';

  @override
  String get recoveryKitSavedToPhotos => 'Sada pro obnovení uložena do fotek';

  @override
  String get recoveryKitSaveFailed =>
      'Sadu pro obnovení se nepodařilo uložit. Zkus to znovu nebo místo toho zkopíruj klíč.';

  @override
  String get recoveryKitAcknowledge =>
      'Uložil/a jsem si svou sadu pro obnovení na bezpečné místo';

  @override
  String get recoveryKitCreateFailed =>
      'Nepodařilo se vytvořit váš záchranný balíček. Můžete si ho vytvořit později v nastavení účtu.';

  @override
  String get recoveryKitSectionTitle => 'Záchranná sada';

  @override
  String get recoveryKitSectionDescription =>
      'Umožňuje resetovat heslo, pokud ho zapomenete.';

  @override
  String get recoveryKitNone => 'Ještě nemáte záchrannou sadu';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Vytvořeno $time';
  }

  @override
  String get recoveryKitCreate => 'Vytvořit záchrannou sadu';

  @override
  String get recoveryKitCreateNew => 'Vytvořit novou sadu';

  @override
  String get recoveryKitReplaceTitle => 'Vytvořit nový obnovovací klíč?';

  @override
  String get recoveryKitReplaceDescription =>
      'Vaše současná sada přestane fungovat, jakmile bude vytvořena nová.';

  @override
  String get recoveryKitReminderTitle => 'Uložit obnovovací sadu';

  @override
  String get recoveryKitReminderBody =>
      'Váš účet nemá zadanou e-mailovou adresu. Pokud zapomenete heslo, jediná cesta zpět je záchranná sada. Zabere to jen chvilku.';

  @override
  String get registerUsernameSignInHint =>
      'Přihlašujete se tímto uživatelským jménem. Vyberte si takové, které si zapamatujete.';

  @override
  String get registerUsernameTaken => 'Toto uživatelské jméno je již obsazené';

  @override
  String get registerUsernameAvailable =>
      'Toto uživatelské jméno je k dispozici';

  @override
  String get claimAccountUsernameDescription =>
      'Získejte svůj účet výběrem uživatelského jména a hesla. Přihlásíte se s nimi, takže si vyberte takové, na které si vzpomenete.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Váš účet ještě není uplatněn. Bez uživatelského jména a hesla se nebudete moci přihlásit z jiných zařízení a můžete ztratit přístup ke svému účtu. Uplatněte svůj účet nyní a zabezpečte ho.';

  @override
  String get registerTitle => 'Vytvořit účet';

  @override
  String get registerDisplayName => 'Zobrazované jméno (volitelné)';

  @override
  String get registerDisplayNameHint => 'Jak vám mají lidé říkat?';

  @override
  String get registerUsername => 'Uživatelské jméno (volitelné)';

  @override
  String get registerUsernameHint =>
      'Ponechte prázdné pro náhodné uživatelské jméno';

  @override
  String get registerUsernameTagHint =>
      'Čtyřmístný tag bude automaticky přidán pro zajištění jedinečnosti';

  @override
  String get registerDateOfBirth => 'Datum narození';

  @override
  String get registerDateOfBirthDone => 'Hotovo';

  @override
  String get registerDateOfBirthNotSet => 'Nenastaveno';

  @override
  String get registerMonth => 'Měsíc';

  @override
  String get registerDay => 'Den';

  @override
  String get registerYear => 'Rok';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Souhlasím s <terms>Podmínkami služby</terms> a <privacy>Zásadami ochrany osobních údajů</privacy>',
      'terms': 'Souhlasím s <terms>Podmínkami služby</terms>',
      'other': 'Souhlasím s <privacy>Zásadami ochrany osobních údajů</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Souhlasím s tím, že tato instance netoleruje závadný obsah ani uživatele, kteří ostatní obtěžují, a že její správci mohou odstranit obsah a účty, které tato pravidla porušují.';

  @override
  String get registerConfirmPassword => 'Potvrďte heslo';

  @override
  String get registerSubmit => 'Vytvořit účet';

  @override
  String get registerHaveAccount => 'Už máte účet? ';

  @override
  String get registerPendingApproval =>
      'Žádost o váš účet čeká na schválení. Přihlásit se můžete, až ji administrátor schválí.';

  @override
  String get registerClosed =>
      'Registrace je momentálně uzavřena. K vytvoření účtu použijte registrační odkaz od administrátora.';

  @override
  String get passkeyNoCredentials =>
      'Pro tuto aplikaci nebyly nalezeny žádné passkey. Místo toho se přihlaste pomocí e-mailu a hesla.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Toto zařízení nemá pro tento účet přístupový klíč. Použijte zařízení nebo správce hesel, kde jste ho uložili.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkey nejsou na tomto zařízení podporovány.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkey nejsou pro tuto aplikaci nakonfigurovány. Místo toho se přihlaste pomocí e-mailu a hesla.';

  @override
  String get passkeyTimeout =>
      'Autentizace passkey vypršela. Zkuste to prosím znovu.';

  @override
  String get passkeyFailed =>
      'Autentizace pomocí hesla selhala. Zkuste to prosím znovu.';

  @override
  String get errorUnableToCreateAccount =>
      'Účet se nepodařilo vytvořit. Zkuste to prosím znovu.';

  @override
  String get errorUnableToSignIn =>
      'Přihlášení právě teď není možné. Zkuste to prosím znovu.';

  @override
  String get errorServiceUnavailable =>
      'Tato instance je dočasně nedostupná. Zkuste to za chvíli znovu.';

  @override
  String get errorInvalidEmailOrPassword => 'Neplatný e-mail nebo heslo.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Neplatné uživatelské jméno nebo heslo.';

  @override
  String get errorUnableToSendResetLink =>
      'Odkaz pro obnovení hesla se nepodařilo odeslat. Zkuste to prosím znovu.';

  @override
  String get errorUnableToResetPassword =>
      'Heslo se nepodařilo obnovit. Zkuste to prosím znovu.';

  @override
  String get embedInviteJoin => 'Připojit se ke komunitě';

  @override
  String get embedInviteGoTo => 'Přejít do komunity';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount členů',
      many: '$formattedCount člena',
      few: '$formattedCount členové',
      one: '$formattedCount člen',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Neznámá pozvánka';

  @override
  String get embedInviteUnknownSubtitle => 'Zkuste požádat o novou pozvánku.';

  @override
  String get embedInviteUnavailable => 'Pozvánka není k dispozici';

  @override
  String get embedInviteJoinGroup => 'Připojit se ke skupině';

  @override
  String get embedInviteAlreadyJoined => 'Již jste se připojili';

  @override
  String get embedInviteDisabled => 'Pozvánky zakázány';

  @override
  String get embedInvitePaused =>
      'Pozvánky pro tuto komunitu jsou pozastaveny.';

  @override
  String embedInvitePausedRaid(String productName) {
    return 'Aplikace $productName zjistila možný nájezd, takže se teď noví uživatelé nemohou připojit.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Tato komunita pozastavila pozvánky. Můžete to zkusit později.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return 'Aplikace $productName zjistila možný nájezd na tuto komunitu. Pozvánky jsou pozastaveny, takže se noví uživatelé momentálně nemohou připojit.';
  }

  @override
  String get inviteAcceptTitle => 'Byli jste pozváni k připojení';

  @override
  String get inviteAcceptJoinButton => 'Připojit se ke komunitě';

  @override
  String get inviteAcceptGoToButton => 'Přejít do komunity';

  @override
  String get inviteAcceptInvitesPaused => 'Pozvánky pozastaveny';

  @override
  String get inviteAcceptNotFoundTitle => 'Pozvání je neplatné';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Toto pozvání může být neplatné nebo vypršelo.';

  @override
  String get invalidDeepLinkTitle => 'Odkaz se nepodařilo otevřít';

  @override
  String get invalidDeepLinkDescription =>
      'Tento odkaz může být poškozený, dostupný pouze na webu, nebo k němu nemusíte mít přístup. Zkontrolujte odkaz a zkuste to znovu.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Přejít na domovskou stránku';

  @override
  String get inviteAcceptJoinGroupButton => 'Připojit se ke skupině';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Byli jste pozváni do skupinového DM od $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'někdo';

  @override
  String get mentionUnknownChannel => 'neznámý-kanál';

  @override
  String get channelAccessDeniedTitle => 'Přístup k tomuto kanálu odepřen';

  @override
  String get channelAccessDeniedDescription =>
      'Nemáte přístup ke kanálu, ve kterém byla tato zpráva odeslána.';

  @override
  String get messageJumpLinkNoAccess => 'Bez přístupu';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Sdílený motiv';

  @override
  String get embedThemeWebOnly =>
      'Motivy lze importovat pouze na webu nebo v počítači.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Vizionář (celoživotní $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní $productName',
      one: '1 den $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týdnů $productName',
      one: '1 týden $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count měsíců $productName',
      one: '1 měsíc $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count let $productName',
      one: '1 rok $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Od $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Kliknutím si převezmete dárek!';

  @override
  String get embedGiftAlreadyRedeemed => 'Již uplatněno';

  @override
  String get embedGiftClaimAccountHelp =>
      'Pro uplatnění tohoto dárku dokončete registraci účtu.';

  @override
  String get embedGiftClaim => 'Převzít dárek';

  @override
  String get embedGiftClaimAccount => 'Pro uplatnění dokončete registraci účtu';

  @override
  String get embedGiftUnknownTitle => 'Neznámý dárek';

  @override
  String get embedGiftUnknownSubtitle =>
      'Tento dárkový kód je neplatný nebo ho již někdo převzal.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Uplatněte svůj dárek a aktivujte si předplatné $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Tento dárek již někdo převzal.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Tento dárek nelze uplatnit v aplikaci pro iOS. Uplatnit ho můžete v aplikaci pro počítač.';

  @override
  String get giftAcceptMaybeLater => 'Možná později';

  @override
  String get giftRedeemedToast => 'Dárek uplatněn!';

  @override
  String get giftRedeemInvalidTitle => 'Neplatný dárkový kód';

  @override
  String get giftRedeemInvalidMessage =>
      'Tento kód je neplatný nebo již byl použit.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Dárek již byl uplatněn';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Tento kód již byl uplatněn.';

  @override
  String get giftRedeemNotFoundTitle => 'Dárek nenalezen';

  @override
  String get giftRedeemNotFoundMessage => 'Tento kód neexistuje.';

  @override
  String get giftRedeemFailedTitle => 'Nepodařilo se uplatnit dárek';

  @override
  String get giftRedeemFailedMessage =>
      'Nepodařilo se uplatnit tento dárek. Zkuste to znovu.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Tento dárek nelze uplatnit';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Účty Visionary nemohou uplatnit dárky Plutonium. Zkopírujte odkaz a sdílejte ho s přítelem.';

  @override
  String get giftCopyLink => 'Kopírovat odkaz na dárek';

  @override
  String get privacySettings => 'Nastavení soukromí';

  @override
  String get privacyDirectMessages => 'Přímé zprávy';

  @override
  String get privacyDirectMessagesDescription =>
      'Povolit přímé zprávy od ostatních členů této komunity';

  @override
  String get privacyBotDirectMessages => 'Přímé zprávy od botů';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Povolit botům z této komunity, aby vám posílali přímé zprávy';

  @override
  String get privacyMutualDmsDisabled =>
      'Správci komunity zakázali přijímání přímých zpráv výhradně od vzájemných členů v této komunitě.';

  @override
  String get communityDebug => 'Ladění komunity';

  @override
  String get copiedToClipboard => 'Zkopírováno do schránky';

  @override
  String get notificationSettings => 'Nastavení oznámení';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Ztlumit komunitu $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Ztlumení komunity zabrání zobrazování indikátorů nepřečtených zpráv a oznámení, pokud nejste zmíněni.';

  @override
  String get notificationCommunitySettings => 'Nastavení oznámení komunity';

  @override
  String get notificationAllMessages => 'Všechny zprávy';

  @override
  String get notificationOnlyMentions => 'Pouze zmínky';

  @override
  String get notificationNothing => 'Nic';

  @override
  String get notificationSuppressEveryone => 'Potlačit @everyone a @here';

  @override
  String get notificationSuppressRoles => 'Potlačit všechna @zmínění rolí';

  @override
  String get notificationMobilePush => 'Push oznámení na mobilu';

  @override
  String get notificationOverrides => 'Vlastní nastavení oznámení';

  @override
  String get notificationSelectChannel => 'Vyberte kanál nebo kategorii';

  @override
  String get notificationOnlyAtMentions => 'Pouze @zmínění';

  @override
  String get notificationMuteChannel => 'Ztlumit kanál';

  @override
  String get notificationUnmuteChannel => 'Zrušit ztlumení kanálu';

  @override
  String get notificationUseCategoryDefault =>
      'Použít výchozí nastavení kategorie';

  @override
  String get notificationUseCommunityDefault =>
      'Použít výchozí nastavení komunity';

  @override
  String get notificationNoCategory => 'Bez kategorie';

  @override
  String get dmMarkAsRead => 'Označit jako přečtené';

  @override
  String get dmMuteConversation => 'Ztlumit soukromou konverzaci';

  @override
  String get dmUnmuteConversation => 'Zrušit ztlumení soukromé konverzace';

  @override
  String get dmPinDm => 'Připnout soukromou konverzaci';

  @override
  String get dmUnpinDm => 'Odepnout soukromou konverzaci';

  @override
  String get dmAlwaysShowInSidebar => 'Vždy zobrazit v postranním panelu';

  @override
  String get dmRemoveFromAlwaysShown => 'Odebrat z vždy zobrazených';

  @override
  String get dmCloseDm => 'Zavřít soukromou konverzaci';

  @override
  String get dmCloseDmConfirmTitle => 'Zavřít soukromou konverzaci';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Opravdu chcete zavřít váš DM s $username? Můžete ho kdykoli znovu otevřít.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Smazat vaše zprávy v této konverzaci?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Tímto trvale smažete všechny zprávy, které jste kdy odeslali v této konverzaci. Tuto akci nelze vrátit zpět.';

  @override
  String get dmCopyChannelId => 'Kopírovat ID kanálu';

  @override
  String get dmChannelIdCopied => 'ID kanálu zkopírováno';

  @override
  String get dmCopyUserId => 'Kopírovat ID uživatele';

  @override
  String get dmUserIdCopied => 'ID uživatele zkopírováno';

  @override
  String get dmViewProfile => 'Zobrazit profil';

  @override
  String get dmVoiceCall => 'Zahájit hlasový hovor';

  @override
  String get incomingVoiceCallTitle => 'Příchozí hlasový hovor';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Přijmout';

  @override
  String get incomingVoiceCallDecline => 'Odmítnout';

  @override
  String get incomingVoiceCallLabel => 'Příchozí hovor';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignorovat';

  @override
  String get directVoiceCallNotEligible =>
      'Tento hovor nelze právě zahájit. Zkuste to za chvíli znovu.';

  @override
  String get voiceJoinCallFailed =>
      'Nepodařilo se připojit k tomuto hovoru. Zkontrolujte své připojení a zkuste to znovu.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nepodařilo se připojit k tomuto hovoru. Zkontrolujte své připojení a zkuste to znovu.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nepodařilo se aktualizovat tento hovor na serveru. Zkontrolujte své připojení a zkuste to znovu.';

  @override
  String get dmAddNote => 'Přidat poznámku';

  @override
  String get dmEditGroup => 'Upravit skupinu';

  @override
  String get dmInviteToCommunity => 'Pozvat do komunity';

  @override
  String get dmBlock => 'Blokovat';

  @override
  String get dmLeaveGroup => 'Opustit skupinu';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Pozvánka do komunity $communityName odeslána';
  }

  @override
  String get dmInviteSendFailed =>
      'Nepodařilo se odeslat pozvánku. Zkuste to znovu.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count členů',
      many: '$count člena',
      few: '$count členové',
      one: '$count člen',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Na 15 minut';

  @override
  String get dmMuteFor30Min => 'Na 30 minut';

  @override
  String get dmMuteFor1Hour => 'Na 1 hodinu';

  @override
  String get dmMuteFor3Hours => 'Na 3 hodiny';

  @override
  String get dmMuteFor4Hours => 'Na 4 hodiny';

  @override
  String get dmMuteFor8Hours => 'Na 8 hodin';

  @override
  String get dmMuteFor24Hours => 'Na 24 hodin';

  @override
  String get dmMuteFor3Days => 'Na 3 dny';

  @override
  String get dmMuteForever => 'Dokud to znovu nezapnu';

  @override
  String get dmPinGroupDm => 'Připnout skupinovou konverzaci';

  @override
  String get dmUnpinGroupDm => 'Odepnout skupinovou konverzaci';

  @override
  String get dmUnnamedGroup => 'Nepojmenovaná skupina';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Skupina uživatele $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Změnit přezdívku přítele';

  @override
  String get dmRemoveFriend => 'Odebrat z přátel';

  @override
  String get dmAddFriend => 'Přidat přítele';

  @override
  String get dmAcceptFriendRequest => 'Přijmout žádost o přátelství';

  @override
  String get dmIgnoreFriendRequest => 'Ignorovat žádost o přátelství';

  @override
  String get dmFriendRequestSent => 'Žádost o přátelství odeslána';

  @override
  String get dmUnblock => 'Odblokovat';

  @override
  String get dmDebugUser => 'Ladit uživatele';

  @override
  String get dmDebugChannel => 'Ladit kanál';

  @override
  String get dmDebugCategory => 'Ladit kategorii';

  @override
  String get dmPinned => 'Připnutá soukromá konverzace';

  @override
  String get dmUnpinned => 'Soukromá konverzace odepnuta';

  @override
  String get dmMuted => 'Ztlumená DM';

  @override
  String get dmUnmuted => 'Zrušit ztlumení DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Odebrat z přátel';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Opravdu chcete odebrat $username jako přítele?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blokovat uživatele';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Opravdu chcete zablokovat $username? Nebude vám moci posílat zprávy ani žádosti o přátelství.';
  }

  @override
  String get dmFriendRequestSentToast => 'Žádost o přátelství odeslána';

  @override
  String get dmAddFriends => 'Přidat přátele';

  @override
  String get addFriendSheetTitle => 'Přidat přítele';

  @override
  String get addFriendUsernameLabel => 'Uživatelské jméno přítele';

  @override
  String get addFriendSendRequest => 'Odeslat žádost';

  @override
  String get addFriendNoUserFound =>
      'Uživatel s tímto uživatelským jménem nebyl nalezen.';

  @override
  String get addFriendInvalidUsername =>
      'Zadejte platné uživatelské jméno (Uživatelské jméno#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Žádost o přátelství odeslána';

  @override
  String get addFriendClaimTitle => 'Dokončit registraci účtu';

  @override
  String get addFriendClaimDescription =>
      'Pro odesílání žádostí o přátelství dokončete registraci účtu.';

  @override
  String get addFriendVerifyTitle => 'Ověřte svůj e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Než budete moct posílat žádosti o přátelství, musíte si ověřit svou e-mailovou adresu.';

  @override
  String get addFriendVerifyEmail => 'Ověřit e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Příchozí žádosti o přátelství ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Odchozí žádosti o přátelství ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Příchozí žádost o přátelství';

  @override
  String get addFriendOutgoingStatus => 'Žádost o přátelství odeslána';

  @override
  String get addFriendViewProfile => 'Zobrazit profil';

  @override
  String get addFriendAccept => 'Přijmout';

  @override
  String get addFriendIgnore => 'Ignorovat';

  @override
  String get addFriendAcceptTitle => 'Přijmout žádost o přátelství';

  @override
  String get addFriendIgnoreTitle => 'Ignorovat žádost o přátelství';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Přijmout žádost o přátelství od uživatele $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignorovat žádost o přátelství od uživatele $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Zrušit žádost';

  @override
  String get addFriendCancelRequestFailed =>
      'Nepodařilo se zrušit žádost o přátelství. Zkuste to znovu.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Tento uživatel momentálně nepřijímá žádosti o přátelství.';

  @override
  String get addFriendUnblockFirst =>
      'Nejprve tohoto uživatele odblokujte, abyste mu mohli poslat žádost o přátelství.';

  @override
  String get addFriendCannotSendToSelf =>
      'Nemůžete si poslat žádost o přátelství sami sobě.';

  @override
  String get addFriendAlreadyFriends => 'S tímto uživatelem už jste přátelé.';

  @override
  String get addFriendClaimToSend =>
      'Dokončete registraci a poté můžete posílat žádosti o přátelství.';

  @override
  String get addFriendVerifyToSend =>
      'Před odesláním žádostí o přátelství si ověřte svůj e-mail.';

  @override
  String get addFriendFriendsListFull =>
      'Váš seznam přátel nebo seznam druhého uživatele je plný. Někoho odeberte a zkuste to znovu.';

  @override
  String get addFriendSendFailedTitle =>
      'Nepodařilo se odeslat žádost o přátelství';

  @override
  String get addFriendSendFailedMessage =>
      'Nepodařilo se odeslat žádost o přátelství. Zkuste to znovu.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Systém';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Najděte emoji svých snů';

  @override
  String get emojiSearchEmpty =>
      'Žádné emotikony neodpovídají vašemu vyhledávání';

  @override
  String get emojiAutocompleteDefaultLabel => 'Výchozí emoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Toto je výchozí emoji v aplikaci $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Tato emotikona pochází z této komunity. Můžete ji použít kdekoli.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Toto je vlastní emoji z komunity.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Toto je vlastní emoji z komunity. Požádejte autora o pozvánku k použití tohoto emoji.';

  @override
  String get emojiInfoFromHeader => 'Tato emoji pochází z';

  @override
  String get emojiInfoDiscoverableCommunity => 'Uvedeno v sekci „Prozkoumat“';

  @override
  String get emojiInfoPrivateCommunity => 'Soukromé společenství';

  @override
  String get emojiInfoVerifiedCommunity => 'Ověřená komunita';

  @override
  String get emojiFrequentlyUsed => 'Často používané';

  @override
  String get emojiTabGifs => 'GIFy';

  @override
  String get emojiTabStickers => 'Samolepky';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Hledat GIFy';

  @override
  String get gifPickerSearchKlipy => 'Hledat Klipy';

  @override
  String get gifPickerSearchTenor => 'Hledat Tenor';

  @override
  String get gifPickerFavorites => 'Oblíbené';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Zatím žádné oblíbené GIFy';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Populární GIFy';

  @override
  String get gifPickerNoResultsTitle => 'Žádné výsledky vyhledávání';

  @override
  String get gifPickerNoResultsDescription => 'Zkuste jiný výraz';

  @override
  String get gifPickerLoadFailedTitle => 'Nepodařilo se načíst GIFy';

  @override
  String get gifPickerLoadFailedBody =>
      'Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get emojiCategoryPeople => 'Lidé';

  @override
  String get emojiCategoryNature => 'Příroda';

  @override
  String get emojiCategoryFood => 'Jídlo a pití';

  @override
  String get emojiCategoryActivity => 'Aktivity';

  @override
  String get emojiCategoryTravel => 'Cestování a místa';

  @override
  String get emojiCategoryObjects => 'Předměty';

  @override
  String get emojiCategorySymbols => 'Symboly';

  @override
  String get emojiCategoryFlags => 'Vlajky';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Odemkněte $emojiCount z $communityCount s Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Už nezobrazovat';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vlastních emodži',
      one: '1 vlastní emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komunity',
      one: '1 komunita',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Najděte perfektní samolepku';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Žádné samolepky nejsou k dispozici';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Připojte se ke komunitě se samolepkami, abyste je tu mohli používat.';

  @override
  String get stickerPickerEmptyHereTitle =>
      'Žádné samolepky nejsou k dispozici';

  @override
  String get stickerPickerEmptyHereBody =>
      'V této konverzaci nejsou k dispozici žádné samolepky.';

  @override
  String get stickerPickerNoResultsTitle => 'Nebyly nalezeny žádné samolepky';

  @override
  String get stickerPickerNoResultsBody => 'Zkuste jiný hledaný výraz.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Odemkněte $stickerCount z $communityCount s Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count samolepek',
      many: '$count samolepky',
      few: '$count samolepky',
      one: '1 samolepku',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Upozornění na externí odkaz';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Chystáte se opustit aplikaci $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Externí odkazy mohou být nebezpečné. Buďte prosím opatrní.';

  @override
  String get externalLinkWarningDestinationUrl => 'Cílová adresa URL:';

  @override
  String get externalLinksSectionTitle => 'Externí odkazy';

  @override
  String get externalLinksSectionDescription =>
      'Nastavte, jak se budou zpracovávat varování před externími odkazy.';

  @override
  String get externalLinkWarningTrustPrefix => 'Vždy důvěřovat ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — příště tento varovný hlásek přeskočit';

  @override
  String get externalLinkVisitSite => 'Navštívit web';

  @override
  String get externalLinkTrustAllLabel => 'Důvěřovat všem externím odkazům';

  @override
  String get externalLinkStripTrackingLabel =>
      'Odstranit parametry sledování z URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automaticky odstranit parametry sledování (jako utm_source, fbclid, gclid) z URL v odesílaných zprávách. Odkaz se vyčistí dříve, než se dostane k někomu jinému.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Důvěřovat všem externím odkazům?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Tímto se budou důvěryhodně otevírat všechny externí odkazy a přeskočí se upozornění pro každou doménu. Vaše stávající důvěryhodné domény budou nahrazeny. Toto je méně bezpečné.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Důvěřovat všem';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Přestat důvěřovat všem odkazům?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Znovu se budou zobrazovat upozornění na externí odkazy. Důvěryhodné domény budete muset přidat jednotlivě.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Vypnout důvěru ke všem doménám';

  @override
  String get externalLinkTrustedAllDescription =>
      'Všechny externí odkazy jsou důvěryhodné. Upozornění se nebudou zobrazovat.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Máte $count důvěryhodnou doménu/domény. Přidejte další zaškrtnutím políčka při návštěvě externích odkazů.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Když je povoleno, nezobrazí se žádná varování před externími odkazy. Je to méně bezpečné.';

  @override
  String get imageFileTooLarge =>
      'Soubor obrázku je příliš velký. Vyberte soubor menší než 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animované avatary vyžadují Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animované bannery vyžadují Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animovaný AVIF není podporován';

  @override
  String get animatedAvifNotSupportedBody =>
      'Ořezávání a otáčení animovaných souborů AVIF zatím není podporováno. Pokud budete pokračovat, nahraje se v původní podobě.';

  @override
  String get uploadAsIs => 'Nahrát tak, jak je';

  @override
  String get croppingAnimatedNotSupported =>
      'Ořezávání animovaných obrázků zatím není podporováno. Použije se původní nahrávka.';

  @override
  String get cropAvatar => 'Oříznout avatar';

  @override
  String get cropBanner => 'Oříznout banner';

  @override
  String get skip => 'Přeskočit';

  @override
  String get crop => 'Oříznout';

  @override
  String get cropTouchHint => 'Roztažením prstů přiblížíte, tažením posunete';

  @override
  String get cropMouseHint =>
      'Tažením rohů změníte velikost, tažením uvnitř posunete';

  @override
  String get changeYourFluxerTag => 'Změnit uživatelské jméno';

  @override
  String get fluxerTagDescriptionBase =>
      'Uživatelská jména mohou obsahovat pouze písmena (a-z, A-Z), číslice (0-9) a podtržítka. Na velikosti písmen nezáleží.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Uživatelská jména mohou obsahovat pouze písmena (a-z, A-Z), čísla (0-9) a podtržítka. Uživatelská jména nerozlišují malá a velká písmena. Můžete si vybrat jakýkoli dostupný 4místný tag od #0000 do #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Uživatelská jména mohou obsahovat pouze písmena (a-z, A-Z), čísla (0-9) a podtržítka. Uživatelská jména nerozlišují malá a velká písmena. Můžete si vybrat jakýkoli dostupný 4místný tag od #0001 do #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Mezi $min a $max znaky';
  }

  @override
  String get validationAllowedChars =>
      'Pouze písmena (a-z, A-Z), čísla (0-9) a podtržítka (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Uživatelské jméno je již obsazeno';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Uživatelské jméno $username#$discriminator je již obsazen. Pokračováním automaticky znovu vygenerujeme váš diskriminátor.';
  }

  @override
  String get customTagIsTemporary => 'Vlastní tag je dočasný';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Vaše vlastní 4místné označení je dostupné pouze po dobu trvání vašeho předplatného Plutonia. Když vaše předplatné vyprší $date, vaše označení se po 3denní lhůtě vrátí na náhodně přiřazené číslo.';
  }

  @override
  String get customTagTemporaryBody =>
      'Váš vlastní 4místný tag je k dispozici pouze po dobu aktivního předplatného Plutonium. Když vaše předplatné vyprší, váš tag se po 3denní lhůtě vrátí na náhodně přiřazené číslo.';

  @override
  String get iUnderstandContinue => 'Rozumím, pokračovat';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Pokud uložíte tento Uživatelské jméno, váš vlastní 4místný tag se po skončení předplatného Plutonium vrátí na náhodné číslo. Pokud se vaše předplatné neobnoví, budete mít 3denní lhůtu, než se tag změní.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Váš vlastní 4místný tag (#$discriminator) je aktivní po dobu aktivního předplatného Plutonium. Pokud vaše předplatné skončí nebo se po 3denní lhůtě neobnoví, váš tag se vrátí na náhodné číslo.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Upravte si svůj 4místný tag nebo si ho ponechte při změně uživatelského jména';

  @override
  String get fluxerTagUpdated => 'Uživatelské jméno aktualizováno';

  @override
  String get fluxerTagUpdateFailed =>
      'Nepodařilo se aktualizovat Uživatelské jméno. Zkuste to prosím znovu.';

  @override
  String get continueAction => 'Pokračovat';

  @override
  String get profileCustomizationTitle => 'Přizpůsobení profilu';

  @override
  String get profileCustomizationDescription =>
      'Upravte si vzhled profilu a podívejte se na živý náhled';

  @override
  String get usernameLabel => 'Uživatelské jméno';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Pro změnu uživatelského jména dokončete registraci účtu';

  @override
  String get changeFluxerTag => 'Změnit uživatelské jméno';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Přizpůsobte si svůj 4místný tag (#$discriminator) podle svého gusta s Plutoniem';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Změňte své uživatelské jméno a 4místný tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Váš vlastní tag (#$discriminator) je vázán na vaše předplatné Plutonia a po jeho vypršení bude vrácen na náhodný tag.';
  }

  @override
  String get displayNameLabel => 'Zobrazované jméno';

  @override
  String get pronounsLabel => 'Zájmena';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Změnit avatar';

  @override
  String get removeAvatar => 'Odebrat avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max 10 MB. Doporučeno: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Změnit banner';

  @override
  String get removeBanner => 'Odebrat banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max 10MB. Minimum: 680×240px (17:6)';

  @override
  String get accentColorLabel => 'Barva zvýraznění';

  @override
  String get accentColorDescription =>
      'Upravuje barvu okraje a banneru na vašem profilu';

  @override
  String get aboutMeLabel => 'O mně';

  @override
  String get aboutMeHelperText => 'Můžete použít odkazy, emoji a Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Odznaky';

  @override
  String get profileBadgesSettingsDescription =>
      'Vyberte, které odznaky ostatní uvidí na vašem profilu.';

  @override
  String get profileBadgesSettingsEmpty => 'Zatím nemáte žádné odznaky.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Vaše odznaky se nepodařilo načíst.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Zobrazit $badgeLabel na vašem profilu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Zobrazit všechny odznaky';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count dalších odznaků, zobrazit vše',
      many: '+$count dalšího odznaku, zobrazit vše',
      few: '+$count další odznaky, zobrazit vše',
      one: '+$count další odznak, zobrazit vše',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Zobrazuje se jen tehdy, když je váš odznak Visionary viditelný a není maskovaný jako předplatné.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Soukromí odznaku Plutonia';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Ovládejte, jak se váš odznak Plutonia zobrazuje ostatním';

  @override
  String get hidePlutoniumBadgeLabel => 'Skrýt odznak Plutonia úplně';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Úplně skryjte svůj odznak Plutonia před ostatními uživateli';

  @override
  String get hidePlutoniumPurchaseDate => 'Skrýt datum nákupu Plutonia';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Skrýt datum nákupu Plutonia ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Odstraňte z odznaku datum prvního nákupu Plutonia';

  @override
  String get maskVisionaryAsSubscription =>
      'Maskovat Visionary jako předplatné';

  @override
  String get maskVisionaryDescription =>
      'Zobrazit Visionary jako běžné předplatné';

  @override
  String get hideVisionaryIdBadge => 'Skrýt odznak Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Skrýt odznak Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Odstranit odznak Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass od $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Zobrazit odznak na mém profilu';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Skrýt, odkdy máte $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Skrýt, kolik máte Operator Passů';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max 10 MB. Doporučeno: 512×512px. Animované avatary (GIF) vyžadují Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Přizpůsobte si svůj profil statickým nebo animovaným obrázkem banneru, aby vynikl.';

  @override
  String get getPlutonium => 'Získat Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium nelze v této verzi aplikace koupit.';

  @override
  String get profilePreviewLabel => 'Náhled';

  @override
  String get profilePreviewMessage => 'Zpráva';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Členem $productName od';
  }

  @override
  String get unclaimedAccountTitle => 'Účet s nedokončenou registrací';

  @override
  String get unclaimedAccountDescription =>
      'Váš účet ještě není vyžádán. Bez e-mailu a hesla můžete ztratit přístup. Vyžádejte si svůj účet nyní a zabezpečte ho.';

  @override
  String get claimAccount => 'Dokončit registraci účtu';

  @override
  String get profileTypeLabel => 'Typ profilu';

  @override
  String get profileTypeGlobal => 'Globální profil';

  @override
  String get profileTypeGuildDescription =>
      'Upravujete svůj profil pro tuto komunitu. Bude viditelný pouze zde a bude mít přednost před vaším globálním profilem.';

  @override
  String get communityNicknameLabel => 'Přezdívka v komunitě';

  @override
  String get perGuildPremiumUpsellText =>
      'Úpravy banneru, barvy zvýraznění a popisu profilu pro jednotlivé komunity vyžadují Plutonium. Přezdívky, avatary a zájmena v komunitách jsou zdarma pro všechny. Animované avatary vyžadují Plutonium.';

  @override
  String get avatarModeInherit => 'Použít globální profil';

  @override
  String get avatarModeCustom => 'Použít vlastní obrázek';

  @override
  String get avatarModeUnset => 'Nezobrazovat';

  @override
  String get profileSavedToast => 'Profil aktualizován';

  @override
  String get sudoTitle => 'Ověřte svou identitu';

  @override
  String get sudoDescription => 'Tato akce vyžaduje ověření k pokračování.';

  @override
  String get sudoAuthenticatorCode => 'Kód z ověřovací aplikace';

  @override
  String get sudoMethodPassword => 'Heslo';

  @override
  String get sudoMethodTotp => 'Ověřovací aplikace';

  @override
  String get sudoVerificationFailed => 'Ověření selhalo. Zkuste to znovu.';

  @override
  String get sudoWrongPassword => 'Heslo není správné. Zkuste to znovu.';

  @override
  String get sudoEmailCodeSend => 'Poslat mi kód e-mailem';

  @override
  String get sudoEmailCodeSent =>
      'Na vaši e-mailovou adresu jsme poslali šestimístný kód.';

  @override
  String get sudoEmailCodeLabel => 'Kód z e-mailu';

  @override
  String get sudoEmailCodeResend => 'Odeslat nový kód';

  @override
  String get sudoSsoReauthHint =>
      'Přihlaste se znovu a potvrďte, že jste to vy.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Přihlásit se znovu';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Přihlásit se přes $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Přihlásil ses k jinému účtu. Přihlas se účtem, který tu používáš.';

  @override
  String get sudoPasskeyUnavailable =>
      'Přístupové klíče z této instance v této aplikaci nefungují. Použijte aplikaci pro ověřování nebo záložní kód, nebo to potvrďte na webu.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Účet';

  @override
  String get securityAccountDescription =>
      'Spravujte svůj e-mail, heslo a nastavení účtu';

  @override
  String get securitySectionTitle => 'Zabezpečení';

  @override
  String get securitySectionDescription =>
      'Chraňte svůj účet dvoufaktorovým ověřením a heslovými klíči';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Chraňte svůj účet dvoufaktorovým ověřením';

  @override
  String get securityLoginEmailSectionTitle => 'Nastavení e-mailu';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Spravujte e-mailovou adresu, kterou používáte k přihlášení do $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-mailová adresa';

  @override
  String get securityLoginNoEmailSet => 'E-mailová adresa nenastavena';

  @override
  String get securityLoginChangeEmail => 'Změnit e-mail';

  @override
  String get securityLoginAddEmail => 'Přidat e-mail';

  @override
  String get securityLoginReveal => 'Zobrazit';

  @override
  String get securityLoginHide => 'Skrýt';

  @override
  String get securityLoginPasswordSectionTitle => 'Heslo';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Změňte své heslo, abyste svůj účet udrželi v bezpečí';

  @override
  String get securityLoginCurrentPasswordLabel => 'Aktuální heslo';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Poslední změna: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Poslední změna: Nikdy';

  @override
  String get securityLoginNoPasswordSet => 'Heslo nenastaveno';

  @override
  String get securityLoginChangePassword => 'Změnit heslo';

  @override
  String get securityLoginSetPassword => 'Nastavit heslo';

  @override
  String get passwordChangeTitle => 'Změnit heslo';

  @override
  String get passwordChangeIntroDescription =>
      'Před změnou hesla vám zašleme ověřovací kód na vaši e-mailovou adresu, abychom potvrdili vaši totožnost.';

  @override
  String get passwordChangeStart => 'Začít';

  @override
  String get passwordChangeVerifyTitle => 'Ověřte svůj e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Zadejte ověřovací kód zaslaný na vaši e-mailovou adresu.';

  @override
  String get passwordChangeVerificationCode => 'Ověřovací kód';

  @override
  String get passwordChangeVerify => 'Ověřit';

  @override
  String get passwordChangeNewPasswordTitle => 'Nastavit nové heslo';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Zadejte své nové heslo níže.';

  @override
  String get passwordChangeNewPassword => 'Nové heslo';

  @override
  String get passwordChangeConfirmPassword => 'Potvrďte nové heslo';

  @override
  String get passwordChangeSubmit => 'Změnit heslo';

  @override
  String get passwordChangeSuccess => 'Heslo změněno';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Hesla se neshodují';

  @override
  String get passwordChangeInvalidCode =>
      'Kód je neplatný nebo jeho platnost vypršela';

  @override
  String get emailChangeTitle => 'Změnit e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Před změnou e-mailové adresy vám zašleme ověřovací kódy k ověření vaší identity.';

  @override
  String get emailChangeStart => 'Začít';

  @override
  String get emailChangeVerifyOriginalTitle => 'Ověřit aktuální e-mail';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Zadejte ověřovací kód zaslaný na vaši aktuální e-mailovou adresu.';

  @override
  String get emailChangeNewEmailTitle => 'Zadejte nový e-mail';

  @override
  String get emailChangeNewEmailDescription =>
      'Zadejte novou e-mailovou adresu, kterou chcete použít.';

  @override
  String get emailChangeNewEmailLabel => 'Nový e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Odeslat ověřovací kód';

  @override
  String get emailChangeVerifyNewTitle => 'Ověřit nový e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Zadejte ověřovací kód zaslaný na vaši novou e-mailovou adresu.';

  @override
  String get emailChangeSuccess => 'E-mail změněn';

  @override
  String get emailChangeInvalidCode =>
      'Kód je neplatný nebo jeho platnost vypršela';

  @override
  String get resend => 'Znovu odeslat';

  @override
  String resendCountdown(int seconds) {
    return 'Znovu odeslat (${seconds}s)';
  }

  @override
  String get verificationCode => 'Ověřovací kód';

  @override
  String get verify => 'Ověřit';

  @override
  String get enable => 'Zapnout';

  @override
  String get disable => 'Vypnout';

  @override
  String get delete => 'Smazat';

  @override
  String get save => 'Uložit';

  @override
  String get securityTfaSectionTitle => 'Dvoufaktorové ověřování';

  @override
  String get securityTfaSectionDescription =>
      'Přidejte ke svému účtu další vrstvu zabezpečení';

  @override
  String get securityTfaAuthenticatorApp => 'Aplikace pro ověřování';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Dvoufaktorové ověřování je zapnuté';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Používejte ověřovací aplikaci ke generování kódů pro dvoufaktorové ověřování';

  @override
  String get securityTfaBackupCodes => 'Záložní kódy';

  @override
  String get securityTfaBackupCodesDescription =>
      'Zobrazit a spravovat záložní kódy pro obnovení účtu';

  @override
  String get securityTfaViewCodes => 'Zobrazit kódy';

  @override
  String get securityPasskeysSectionTitle => 'Přístupové klíče';

  @override
  String get securityPasskeysSectionDescription =>
      'Používejte heslové klíče pro přihlašování bez hesla a dvoufaktorové ověřování';

  @override
  String get securityPasskeysRegistered => 'Registrované přístupové klíče';

  @override
  String get securityPasskeysNone => 'Žádné registrované heslové klíče';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'heslové klíče',
      one: 'heslový klíč',
    );
    return '$count $_temp0 registrovaných (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Přidat přístupový klíč';

  @override
  String securityPasskeysAdded(String date) {
    return 'Přidáno: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Naposledy použito: $date';
  }

  @override
  String get securityPasskeysRename => 'Přejmenovat';

  @override
  String get securityPasskeysDeleteTitle => 'Smazat přístupový klíč';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Opravdu chcete smazat heslový klíč „$name“?';
  }

  @override
  String get securityPasskeyNameTitle => 'Pojmenovat přístupový klíč';

  @override
  String get securityPasskeyNameLabel => 'Název přístupového klíče';

  @override
  String get securityPasskeyNameHint =>
      'např. YubiKey, iPhone, pracovní počítač';

  @override
  String get securityClaimTitle => 'Funkce zabezpečení';

  @override
  String get securityClaimDescription =>
      'Dokončete registraci účtu, abyste mohli používat funkce zabezpečení, jako je dvoufaktorové ověřování a přístupové klíče.';

  @override
  String get securityVerifyEmailRequired =>
      'Před nastavením dvoufaktorového ověřování nebo hesel musíte ověřit svou e-mailovou adresu.';

  @override
  String get totpEnableTitle => 'Nastavit aplikaci pro ověřování';

  @override
  String get totpEnableDescription =>
      'Naskenujte QR kód pomocí své aplikace pro ověřování a vygenerujte kódy pro dvoufaktorové ověřování.';

  @override
  String get totpEnableCodeLabel => 'Kód';

  @override
  String get totpEnableCodeHint =>
      'Zadejte 6místný kód ze své aplikace pro ověřování';

  @override
  String get totpEnableSuccess => 'Dvoufaktorové ověřování bylo povoleno';

  @override
  String get totpDisableTitle => 'Odebrat ověřovací aplikaci';

  @override
  String get totpDisableDescription =>
      'Zadejte 6místný kód ze své aplikace pro ověřování pro deaktivaci dvoufaktorového ověřování.';

  @override
  String get totpDisableSuccess => 'Dvoufaktorové ověřování vypnuto';

  @override
  String get backupCodesTitle => 'Záložní kódy';

  @override
  String get backupCodesWarning =>
      'Pokud ztratíte přístup ke své aplikaci pro ověřování a nebudete mít tyto kódy, budete trvale zablokováni ze svého účtu. Stáhněte si je nebo si je zkopírujte a uložte je na bezpečné místo.';

  @override
  String get backupCodesCopy => 'Kopírovat';

  @override
  String get backupCodesCopied => 'Záložní kódy zkopírovány do schránky';

  @override
  String get backupCodesAcknowledge =>
      'Stáhl/a jsem si nebo zkopíroval/a záložní kódy a uložil/a je na bezpečné místo.';

  @override
  String get backupCodesDone => 'Hotovo';

  @override
  String get dangerZoneSectionTitle => 'Nebezpečná zóna';

  @override
  String get dangerZoneSectionDescription => 'Nevratné a destruktivní akce';

  @override
  String get dangerZoneDisableTitle => 'Deaktivovat účet';

  @override
  String get dangerZoneDisableDescription =>
      'Dočasně deaktivovat účet. Později ho můžete znovu aktivovat přihlášením.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Smažte svůj účet a osobní údaje. Smazat můžete i své zprávy.';

  @override
  String get dangerZoneDeleteIntro =>
      'Váš účet, profil a osobní údaje budou smazány. Zprávy, které nesmažete, zůstanou tam, kam jste je poslali, bez vašeho jména a profilu.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Smazat i mé zprávy';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Spolu s vaším účtem smaže všechny zprávy, které jste poslali v přímých zprávách, skupinových konverzacích a komunitách.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Pokud si chcete ponechat kopii svých dat, nejprve si vyžádejte export v sekci $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Smazat za 14 dní';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Smazání můžete zrušit tím, že se během těchto 14 dní přihlásíte.';

  @override
  String get dangerZoneDeleteSchedule => 'Naplánovat smazání';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Váš účet bude smazán po čekací době této instance. Pokud se do té doby přihlásíte, smazání se zruší.';

  @override
  String get dangerZoneDeleteNow => 'Smazat hned';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Smazat účet hned teď?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Váš účet bude okamžitě smazán a nepůjde obnovit.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Vaše předplatné Plutonium účtuje Apple. Smazáním účtu se předplatné nezruší, proto ho nejprve zrušte v App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Vaše předplatné Plutonium účtuje Google Play. Smazáním účtu se předplatné nezruší, proto ho nejprve zrušte v Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Deaktivace vašeho účtu vás odhlásí ze všech relací. Svůj účet můžete kdykoli znovu aktivovat přihlášením.';

  @override
  String get dangerZoneDeleteTitle => 'Smazat účet';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Účet nelze smazat';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Vlastníte tyto komunity. Než smažete svůj účet, každou z nich smažte nebo ji předejte jinému členovi.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Klepnutím na komunitu otevřete její nastavení. Možnost „Smazat komunitu“ najdete úplně dole. Pokud ji chcete předat, otevřete „Členové“, klepněte na člena, klepněte na tři tečky v jeho profilu a vyberte „Převést vlastnictví“.';

  @override
  String get claimAccountTitle => 'Dokončit registraci účtu';

  @override
  String get claimAccountDescription =>
      'Dokončete registraci účtu přidáním e-mailu a hesla. Před dokončením vám pošleme ověřovací kód pro potvrzení e-mailu.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Heslo';

  @override
  String get claimAccountSendCode => 'Odeslat kód';

  @override
  String get claimAccountVerifyDescription =>
      'Zadejte kód, který jsme vám poslali na e-mail, abyste ho ověřili. Heslo se nastaví po potvrzení kódu.';

  @override
  String get claimAccountSuccess => 'Registrace účtu byla úspěšně dokončena';

  @override
  String get genericError => 'Došlo k chybě';

  @override
  String get networkErrorMessage => 'Něco se pokazilo. Zkuste to znovu.';

  @override
  String get invalidCode => 'Neplatný kód';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count lety',
      one: 'před 1 rokem',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count měsíci',
      one: 'před 1 měsícem',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count dny',
      one: 'před 1 dnem',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count hodinami',
      one: 'před 1 hodinou',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count minutami',
      one: 'před 1 minutou',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count týdny',
      one: 'před týdnem',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count minut',
      one: 'za 1 minutu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count hodin',
      one: 'za 1 hodinu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count dní',
      one: 'za 1 den',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count týdnů',
      one: 'za 1 týden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count měsíců',
      one: 'za 1 měsíc',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count let',
      one: 'za 1 rok',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'právě teď';

  @override
  String get authorizedAppsTitle => 'Autorizované aplikace';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Těmto aplikacím byl udělen přístup k vašemu účtu $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Žádné autorizované aplikace';

  @override
  String get authorizedAppsEmptyDescription =>
      'Zatím jste neschválili žádné aplikace pro přístup k vašemu účtu.';

  @override
  String get authorizedAppsLoadError =>
      'Nepodařilo se načíst autorizované aplikace';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorizováno $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Udělená oprávnění';

  @override
  String get authorizedAppsRevoke => 'Zrušit';

  @override
  String get authorizedAppsRevokeTitle => 'Odebrat přístup k aplikaci';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Opravdu chcete odebrat přístup aplikaci $appName? Tato aplikace již nebude mít přístup k vašemu účtu.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Přístup k základním informacím o profilu (uživatelské jméno, avatar atd.)';

  @override
  String get authorizedAppsScopeEmail => 'Zobrazit e-mailovou adresu';

  @override
  String get authorizedAppsScopeGuilds =>
      'Zobrazit komunity, ve kterých jste členem';

  @override
  String get authorizedAppsScopeConnections => 'Zobrazit propojené účty';

  @override
  String get authorizedAppsScopeBot =>
      'Přidat bota do komunity s požadovanými oprávněními';

  @override
  String get authorizedAppsScopeAdmin =>
      'Přístup k administrativním koncovým bodům';

  @override
  String get applicationsTitle => 'Aplikace';

  @override
  String get applicationsCreate => 'Vytvořit aplikaci';

  @override
  String get applicationsCreateSubmit => 'Vytvořit';

  @override
  String get applicationsCreateClaimTooltip =>
      'Dokončete registraci účtu, abyste mohli vytvářet aplikace.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Přečtěte si dokumentaci ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nepodařilo se načíst aplikace';

  @override
  String get applicationsLoadErrorDescription =>
      'Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get applicationsEmptyTitle => 'Zatím žádné aplikace';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Vytvořte svou první aplikaci a začněte používat $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Vytvořeno $date';
  }

  @override
  String get applicationsName => 'Název aplikace';

  @override
  String get applicationsNameHint => 'Moje aplikace';

  @override
  String get applicationsNameRequired => 'Je vyžadován název aplikace';

  @override
  String get applicationsBackToList => 'Zpět na seznam';

  @override
  String get applicationsDetailLoadError =>
      'Nepodařilo se načíst tuto aplikaci';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Zkusit znovu, nebo se vrátit na seznam aplikací.';

  @override
  String get applicationsId => 'ID aplikace';

  @override
  String get applicationsCopyId => 'Kopírovat ID';

  @override
  String get applicationsSecretsTitle => 'Tajné klíče a tokeny';

  @override
  String get applicationsSecretsDescription =>
      'Uchovávejte je v bezpečí. Opětovné vygenerování přeruší stávající integrace.';

  @override
  String get applicationsClientSecret => 'Tajný klíč klienta';

  @override
  String get applicationsBotToken => 'Token bota';

  @override
  String get applicationsRegenerate => 'Znovu vygenerovat';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Znovu vygenerovat klientský tajný klíč?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Znovu vygenerovat token bota?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Opětovné vygenerování zneplatní aktuální tajný klíč. Aktualizujte veškerý kód, který používá starou hodnotu.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Opětovné vygenerování zneplatní aktuální token. Aktualizujte veškerý kód, který používá starou hodnotu.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klientský tajný klíč byl vygenerován znovu. Aktualizujte veškerý kód, který používá starý klíč.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bota byl znovu vygenerován. Aktualizujte veškerý kód, který používá starý token.';

  @override
  String get applicationsRegenerateFailed =>
      'Nepodařilo se znovu vygenerovat tajný klíč';

  @override
  String get applicationsInfoTitle => 'Informace o aplikaci';

  @override
  String get applicationsInfoDescription =>
      'Základní nastavení a povolené URI pro přesměrování.';

  @override
  String get applicationsPublicBot => 'Veřejný bot';

  @override
  String get applicationsPublicBotDescription =>
      'Povolit komukoli pozvat tohoto bota do svých komunit.';

  @override
  String get applicationsRequireCodeGrant =>
      'Vyžadovat autorizační tok OAuth2 s kódem';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Při pozvání tohoto bota vyžaduje URI přesměrování a autorizační kód.';

  @override
  String get applicationsRedirectUris => 'URI pro přesměrování';

  @override
  String get applicationsAddRedirect => 'Přidat přesměrování';

  @override
  String get applicationsDeleteRedirect => 'Smazat URI přesměrování';

  @override
  String get applicationsBotProfileTitle => 'Profil bota';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, uživatelský tag a podrobné údaje profilu vašeho bota.';

  @override
  String get applicationsBotAvatar => 'Avatar bota';

  @override
  String get applicationsUsernameRequired => 'Uživatelské jméno je povinné';

  @override
  String get applicationsUsernameTooLong =>
      'Uživatelské jméno může mít maximálně 32 znaků';

  @override
  String get applicationsUsernameInvalid =>
      'Uživatelské jméno může obsahovat pouze písmena, čísla a podtržítka';

  @override
  String get applicationsBotUsername => 'Uživatelské jméno bota';

  @override
  String get applicationsDiscriminator => 'Čtyřmístný identifikátor';

  @override
  String get applicationsBotBio => 'Popis bota';

  @override
  String get applicationsBotBioHint => 'Užitečný bot, který umí úžasné věci!';

  @override
  String get applicationsNoBotBanner => 'Žádný banner bota';

  @override
  String get applicationsFriendlyBot => 'Přátelský bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Povolit uživatelům posílat tomuto botovi žádosti o přátelství k ručnímu schválení.';

  @override
  String get applicationsManualFriendApproval =>
      'Vyžadovat ruční schválení žádosti o přátelství';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Žádosti o přátelství odeslané tomuto botovi vyžadují ruční schválení.';

  @override
  String get applicationsOauthBuilderTitle => 'Nástroj pro tvorbu OAuth2 URL';

  @override
  String get applicationsOauthBuilderDescription =>
      'Sestavte autorizační URL s rozsahy a oprávněními.';

  @override
  String get applicationsScopes => 'Oprávnění';

  @override
  String get applicationsRedirectUri => 'URI pro přesměrování';

  @override
  String get applicationsSelectRedirectUri => 'Vyberte URI přesměrování';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI pro přesměrování je povinné, protože tento bot vyžaduje autorizační tok OAuth2 s kódem.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI pro přesměrování je povinné, pokud nepoužíváte pouze rozsah „bot“.';

  @override
  String get applicationsBotPermissions => 'Oprávnění bota';

  @override
  String get applicationsAuthorizeUrl => 'Autorizační URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Vyberte oprávnění (a v případě potřeby URI pro přesměrování)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopírovat autorizační URL';

  @override
  String get applicationsCopiedUrl => 'Adresa URL zkopírována do schránky';

  @override
  String get applicationsDangerTitle => 'Nebezpečná zóna';

  @override
  String get applicationsDangerSubtitle =>
      'Tuto akci nelze vrátit zpět. Odebráním aplikace se odstraní i její bot.';

  @override
  String get applicationsDangerHelper =>
      'Po smazání budou aplikace a její přihlašovací údaje trvale odstraněny.';

  @override
  String get applicationsDelete => 'Smazat aplikaci';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Opravdu chcete smazat $name? Tuto akci nelze vrátit zpět. Všechna související data, včetně uživatele bota, budou trvale smazána.';
  }

  @override
  String get applicationsDeleteFailed => 'Aplikaci se nepodařilo smazat';

  @override
  String get applicationsUpdated => 'Aplikace byla úspěšně aktualizována';

  @override
  String get applicationsNoChanges => 'Žádné změny k uložení';

  @override
  String get applicationsSearchBots => 'Aplikace a boti';

  @override
  String get applicationsSearchBotsDescription =>
      'Vytvářejte a spravujte aplikace a boty pro svůj účet';

  @override
  String get applicationsSearchInfoDescription =>
      'Upravit základní údaje aplikace a URI pro přesměrování';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Upravit avatar, uživatelský tag, popis, banner a přijímání žádostí o přátelství u bota';

  @override
  String get applicationsSearchOauthDescription =>
      'Vytvořit autorizační URL s rozsahy, přesměrováními a oprávněními bota';

  @override
  String get applicationsSearchSecretsDescription =>
      'Zobrazit a znovu vygenerovat klientské tajné klíče a tokeny bota';

  @override
  String get applicationsSearchBotsKeyword => 'Boti';

  @override
  String get applicationsSearchDocumentation => 'Dokumentace';

  @override
  String get blockedUsersTitle => 'Blokovaní uživatelé';

  @override
  String get blockedUsersDescription =>
      'Zablokovaní uživatelé vám nemohou posílat žádosti o přátelství ani vám přímo psát zprávy.';

  @override
  String get blockedUsersEmptyTitle => 'Žádní blokovaní uživatelé';

  @override
  String get blockedUsersEmptyDescription => 'Ještě jste nikoho nezablokovali.';

  @override
  String get blockedUsersLoadError =>
      'Nepodařilo se načíst blokované uživatele';

  @override
  String get blockedUsersUnblock => 'Odblokovat';

  @override
  String get blockedUsersUnblockTitle => 'Odblokovat uživatele';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Opravdu chcete odblokovat uživatele $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopírovat uživatelské jméno';

  @override
  String get blockedUsersCopyId => 'Kopírovat ID uživatele';

  @override
  String get userProfileLoadError => 'Nepodařilo se načíst profil';

  @override
  String get userProfileLoading => 'Načítání profilu';

  @override
  String get userProfileRetry => 'Zkusit znovu';

  @override
  String get userProfileMessage => 'Zpráva';

  @override
  String get userProfileVoiceCall => 'Hlasový hovor';

  @override
  String get userProfileVideoCall => 'Videohovor';

  @override
  String get userProfileEditProfile => 'Upravit profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Tým $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Komunitní tým $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partner $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Lovec chyb $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Předplatitel $premiumProductFullName od $date';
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
    return 'Vizionář $productName od $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID vizionáře #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Společní přátelé ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Společné komunity ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Společní přátelé';

  @override
  String get userProfileMutualCommunitiesTitle => 'Společné komunity';

  @override
  String get userProfileNoMutualFriends => 'Žádní společní přátelé nenalezeni.';

  @override
  String get userProfileNoMutualCommunities =>
      'Nebyly nalezeny žádné společné komunity.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Přezdívka: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Otevřít soukromou konverzaci';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Blokovali jste $username. Nebudete moci posílat zprávy, dokud je neodblokujete.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Odblokovat';

  @override
  String get userProfileOpenDm => 'Otevřít soukromou konverzaci';

  @override
  String get userProfileNoteTitle => 'Poznámka';

  @override
  String get userProfileNoteVisibility => '(viditelné jen vám)';

  @override
  String get userProfileNoteSave => 'Uložit';

  @override
  String get userProfileNoteDelete => 'Smazat';

  @override
  String get userProfileMemberSince => 'Členem od';

  @override
  String get userProfileAboutMe => 'O mně';

  @override
  String get userProfileRoles => 'Role';

  @override
  String get memberRoleAdd => 'Přidat roli';

  @override
  String memberRoleRemove(String roleName) {
    return 'Odebrat roli $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Tento uživatel nemá v této komunitě žádné role.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Zatím žádné role. Přidejte role v $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Žádné role nejsou k dispozici';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'V této komunitě momentálně nejsou žádné role k přiřazení, ale novou roli můžete vytvořit v $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Nastavení komunity';

  @override
  String get guildSettingsRolesTab => 'Role';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Místní čas';

  @override
  String get profileLocalTimeSettingsTitle => 'Místní čas v profilu';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Nastavte si časové pásmo jednou a $productName bude průběžně aktualizovat váš UTC posun při změnách letního času. Ostatní uživatelé uvidí pouze váš UTC posun, nikoli přesný identifikátor vašeho časového pásma.';
  }

  @override
  String get profileLocalTimeEditButton => 'Upravit místní čas profilu';

  @override
  String get profileLocalTimeTimezoneLabel => 'Časové pásmo';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Vyberte časové pásmo, které aplikace $productName používá pro výpočet vašeho UTC posunu a zobrazení místního času v profilu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Hledat časová pásma';

  @override
  String get profileLocalTimeNotSet => 'Nenastaveno';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Ostatní uživatelé vidí pouze váš aktuální UTC posun, pokud se rozhodnete sdílet místní čas ve svém profilu. Neuvidí přesný identifikátor vašeho časového pásma, například $timezoneIdentifierExample. Aplikace $productName si tento identifikátor ukládá pouze proto, aby mohl posun automaticky aktualizovat při změnách letního času.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Všichni';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Povolit všem, kdo si mohou zobrazit váš celý profil, zobrazit také váš místní čas';

  @override
  String get profileLocalTimePrivacyFriends => 'Přátelé';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Povolit přátelům, aby viděli váš místní čas v profilu';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Členové komunity';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Povolit členům komunit, ve kterých jste, aby viděli místní čas ve vašem profilu';

  @override
  String get userProfileSameTimeAsYou => 'Má stejný čas jako vy';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'O $duration před vámi';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'O $duration za vámi';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodin',
      one: '1 hodina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      one: '1 minuta',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodin',
      one: '1 hodina',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopírovat uživatelské jméno';

  @override
  String get userProfileCopyUserId => 'Kopírovat ID uživatele';

  @override
  String get userProfileViewMainProfile => 'Zobrazit hlavní profil';

  @override
  String get userProfileViewCommunityProfile =>
      'Zobrazit profil pro tuto komunitu';

  @override
  String get userProfileBlockUser => 'Blokovat uživatele';

  @override
  String get userProfileUnblockUser => 'Odblokovat uživatele';

  @override
  String get userProfileRemoveFriend => 'Odebrat z přátel';

  @override
  String get userProfileBlockConfirmTitle => 'Blokovat uživatele';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Opravdu chcete zablokovat uživatele $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Odblokovat uživatele';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Opravdu chcete odblokovat uživatele $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Odebrat z přátel';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Opravdu chcete odstranit $username z přátel?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nepodařilo se uložit poznámku';

  @override
  String get userProfileChangeNickname => 'Změnit přezdívku';

  @override
  String get userProfileKick => 'Vyhodit';

  @override
  String get userProfileBan => 'Zabanovat';

  @override
  String get userProfileTimeout => 'Dočasné omezení';

  @override
  String get userProfileRemoveTimeout => 'Zrušit dočasné omezení';

  @override
  String get userProfileTransferOwnership => 'Převést vlastnictví';

  @override
  String get userProfileReportMessage => 'Nahlásit zprávu';

  @override
  String get userProfileReportUserProfile => 'Nahlásit profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Vyloučit $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Opravdu chcete vyloučit $username? Může se znovu připojit s novým pozváním.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Odebrat dočasný zákaz?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Odebráním dočasného zákazu umožníte $username znovu posílat zprávy, reagovat a připojovat se k hlasovým kanálům.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Předat vlastnictví?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Předat vlastnictví této komunity uživateli $username? Toto je nevratné a ztratíte všechna vlastnická oprávnění.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Zablokovat $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Doba trvání banu';

  @override
  String get userProfileBanCustomSecondsLabel => 'Vlastní doba (sekundy)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Jakákoli hodnota od $min do $max sekund';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Smazat historii zpráv';

  @override
  String get userProfileBanDeleteNone => 'Žádné nemazat';

  @override
  String get userProfileBanDelete24h => 'Posledních 24 hodin';

  @override
  String get userProfileBanDelete7d => 'Posledních 7 dní';

  @override
  String get userProfileBanReasonLabel => 'Důvod (volitelné)';

  @override
  String get userProfileBanReasonHint => 'Zadejte důvod banu';

  @override
  String get userProfileBanSubmit => 'Zabanovat člena';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Dočasně omezit $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Délka dočasného omezení';

  @override
  String get userProfileTimeoutSubmit => 'Dočasně omezit člena';

  @override
  String get userProfileNicknameLabel => 'Přezdívka';

  @override
  String get userProfileNicknameHint => 'Zadejte přezdívku';

  @override
  String get userProfileNicknameSave => 'Uložit';

  @override
  String userProfileKickSuccess(String username) {
    return 'Uživatel $username byl vyloučen';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Uživatel $username byl zablokován';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Uživatel $username byl dočasně omezen';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Dočasné omezení pro $username bylo odebráno';
  }

  @override
  String get userProfileNicknameSuccess => 'Přezdívka aktualizována';

  @override
  String get userProfileTransferSuccess => 'Vlastnictví bylo převedeno';

  @override
  String get durationPermanent => 'Trvale';

  @override
  String get duration60Seconds => '60 sekund';

  @override
  String get duration5Minutes => '5 minut';

  @override
  String get duration10Minutes => '10 minut';

  @override
  String get duration1Hour => '1 hodina';

  @override
  String get duration12Hours => '12 hodin';

  @override
  String get duration1Day => '1 den';

  @override
  String get duration3Days => '3 dny';

  @override
  String get duration5Days => '5 dní';

  @override
  String get duration1Week => '1 týden';

  @override
  String get duration2Weeks => '2 týdny';

  @override
  String get duration1Month => '1 měsíc';

  @override
  String get durationCustom => 'Vlastní…';

  @override
  String typingIndicatorOne(String name) {
    return 'Uživatel $name píše...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Uživatelé $name1 a $name2 píší...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Uživatelé $name1, $name2 a $name3 píší...';
  }

  @override
  String get typingIndicatorMultiple => 'Několik lidí píše...';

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
      'Hrstka válečníků s klávesnicemi se shromažďuje...';

  @override
  String get typingIndicatorSymphony =>
      'Symphonie klapajících kláves je v plném proudu...';

  @override
  String get typingIndicatorFiesta =>
      'Tady je plnohodnotná fiesta psaní na klávesnici';

  @override
  String get typingIndicatorApocalypse => 'Páni, to je apokalypsa psaní';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Jsme rádi, že jste tady, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Vítejte, $username! Udělejte si pohodlí.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Vítejte, $username! Jsme rádi, že jste tady.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Vítejte, $username! Zapojte se, až budete připraveni.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Zdravíme, $username! Rádi vás tady vidíme!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Vítejte, $username! Doufáme, že se vám tady bude líbit.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Zdravíme, $username! Vítejte na palubě!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Jsme rádi, že jste dorazili, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Vítejte, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Vítejte, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Vítejte, $username! Jsme rádi, že jste tu.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Vítejte, $username! Doufáme, že se vám tu bude líbit.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Vítejte, $username! Váš další rozhovor začíná zde.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Vítejte, $username. Jsme rádi, že jste tu.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Rádi vás vidíme, $username! Vítejte.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Už jste tu, $username! Jsme rádi, že jste s námi.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Ahoj, $username! Pojďme na to.';
  }

  @override
  String get relativeTimeShortNow => 'teď';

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
      other: '$count měsíců',
      one: '1 měsíc',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count let',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Moje zařízení';

  @override
  String get linkedDevicesDescription =>
      'Zobrazte všechna zařízení, která jsou aktuálně přihlášena k vašemu účtu. Zrušte platnost všech relací, které nepoznáváte.';

  @override
  String get linkedDevicesCurrentDevice => 'Toto zařízení';

  @override
  String get linkedDevicesOtherDevices => 'Další zařízení';

  @override
  String get linkedDevicesEnterSelection => 'Přejít do režimu výběru';

  @override
  String get linkedDevicesExitSelection => 'Ukončit režim výběru';

  @override
  String get linkedDevicesSelectAll => 'Vybrat vše';

  @override
  String get linkedDevicesClearSelection => 'Zrušit výběr';

  @override
  String get linkedDevicesRevokeTooltip => 'Zrušit přístup zařízení';

  @override
  String get linkedDevicesSignOutAll => 'Odhlásit všechna ostatní zařízení';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odhlásit $count zařízení',
      one: 'Odhlásit 1 zařízení',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odhlásit $count zařízení',
      one: 'Odhlásit 1 zařízení',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Odhlásit všechna ostatní zařízení';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tímto se odhlásí vybraná zařízení z vašeho účtu. Na těchto zařízeních se budete muset znovu přihlásit.',
      one:
          'Tímto se odhlásí vybrané zařízení z vašeho účtu. Na tomto zařízení se budete muset znovu přihlásit.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Tímto se odhlásí vybraná zařízení z vašeho účtu. Na těchto zařízeních se budete muset znovu přihlásit.';

  @override
  String get linkedDevicesSignOutConfirm => 'Pokračovat';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Na všech odhlášených zařízeních se budete muset znovu přihlásit';

  @override
  String get linkedDevicesLoadErrorTitle => 'Chyba sítě';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Máme potíže s připojením k časoprostoru. Zkontrolujte své připojení a zkuste to znovu.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zařízení odebrána',
      one: 'Zařízení odebráno',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nepodařilo se odhlásit. Zkuste to znovu.';

  @override
  String get linkedDevicesUnknownOs => 'Neznámý OS';

  @override
  String get linkedDevicesUnknownPlatform => 'Neznámá platforma';

  @override
  String get linkedDevicesViewDetails => 'Zobrazit podrobnosti';

  @override
  String get linkedDevicesDetailsTitle => 'Podrobnosti o zařízení';

  @override
  String get linkedDevicesDetailsDevice => 'Zařízení';

  @override
  String get linkedDevicesDetailsClient => 'Klient';

  @override
  String get linkedDevicesDetailsLocation => 'Poloha';

  @override
  String get linkedDevicesDetailsIp => 'IP adresa';

  @override
  String get linkedDevicesDetailsLastUsed => 'Poslední použití';

  @override
  String get linkedDevicesCurrentSession => 'Aktuální relace';

  @override
  String get linkedDevicesUnknown => 'Neznámý';

  @override
  String get slowmodeStatusEnabled => 'Pomalý režim je zapnutý';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Pomalý režim aktivní ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Pomalý režim je nastaven na $durationLabel, ale vy jste vyjmuti.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Pomalý režim je nastaven na $durationLabel. Před odesláním další zprávy počkejte.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Pomalý režim je v tomto kanálu nastaven na $durationLabel.';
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
      'V tomto kanálu nemůžete odesílat zprávy.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systémová oznámení od zaměstnanců $productName. Zde nelze odpovídat.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Zasílání zpráv je v této komunitě dočasně pozastaveno.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Máte dočasné omezení. Dokud nevyprší, nemůžete posílat zprávy, přidávat reakce ani používat hlasové kanály.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Abyste mohli v této komunitě posílat zprávy, musíte dokončit registraci svého účtu.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Abyste mohli v této komunitě posílat zprávy, musíte si ověřit e-mail.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Váš účet je příliš nový na odesílání zpráv v této komunitě.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'V této komunitě ještě nejste členem dostatečně dlouho, abyste mohli posílat zprávy.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Ověřit e-mail';

  @override
  String get accountLimitedNotice =>
      'U vašeho účtu je posílání zpráv na pauze. Podívejte se do e-mailu: stačí jeden rychlý krok a můžete pokračovat.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Moje SMS neprošla';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Napište na $supportEmail a někdo z týmu zkontroluje váš účet. Můžete také odpovědět na e-mail, který jsme vám poslali.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Země, ve které se nacházíte';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopírovat údaje';

  @override
  String get messagingPausedHelpEmailSupport => 'Napsat podpoře';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID účtu: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Uživatelské jméno: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Účet vytvořen: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Země: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Tyto soubory jsou příliš velké na odeslání společně';

  @override
  String get chatAttachmentDropToUpload => 'Pusťte soubory pro nahrání';

  @override
  String get chatAttachmentDropToSend => 'Pusťte soubory pro okamžité odeslání';

  @override
  String get voiceMessageTitle => 'Hlasová zpráva';

  @override
  String get voiceMessageHoldHint =>
      'Podržte pro nahrávání. Přetáhněte do koše pro smazání, posuňte nahoru pro uzamčení nebo pusťte pro odeslání.';

  @override
  String get voiceMessageDiscard => 'Zahodit hlasovou zprávu';

  @override
  String get voiceMessageSend => 'Odeslat hlasovou zprávu';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nahrávání nelze spustit. Povolte přístup k mikrofonu.';

  @override
  String get voiceMessageMicInUse =>
      'Opusťte hlasový hovor a nahrajte hlasovou zprávu.';

  @override
  String get voiceMessageRecordingFailed =>
      'Nahrávání se nezdařilo. Zkuste to znovu.';

  @override
  String get voiceMessageSendFailed =>
      'Nepodařilo se odeslat hlasovou zprávu. Zkuste to znovu.';

  @override
  String get voiceMessagePlay => 'Přehrát';

  @override
  String get voiceMessagePause => 'Pozastavit';

  @override
  String get voiceMessageSeekForward => 'Posunout vpřed';

  @override
  String get voiceMessageSeekBackward => 'Přehrát zpět';

  @override
  String get chatAttachmentEditTitle => 'Upravit přílohu';

  @override
  String get chatAttachmentFilenameLabel => 'Název souboru';

  @override
  String get chatAttachmentDescriptionLabel => 'Popis';

  @override
  String get chatAttachmentDescriptionHint => 'Volitelný alternativní text';

  @override
  String get chatAttachmentSpoilerLabel => 'Označit jako spoiler';

  @override
  String get chatAttachmentRemove => 'Odebrat přílohu';

  @override
  String get chatAttachmentDownload => 'Stáhnout';

  @override
  String get chatAttachmentDownloadedToast => 'Uloženo do fotek';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nepodařilo se stáhnout přílohu';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName potřebuje přístup k vaší fotogalerii, aby mohl tuto přílohu uložit.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Platnost přílohy vypršela';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozbalit ($count řádků)',
      one: 'Rozbalit ($count řádek)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skrýt ($count řádků)',
      one: 'Skrýt ($count řádek)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobrazit ($count řádků)',
      one: 'Zobrazit ($count řádek)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skrýt ($count řádků)',
      one: 'Skrýt ($count řádek)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count řádků zbývá)',
      one: '... ($count řádek zbývá)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (zbývá $count řádků)',
      many: '... (zbývá $count řádků)',
      few: '... (zbývají $count řádky)',
      one: '... (zbývá $count řádek)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Zobrazit celý soubor';

  @override
  String get chatTextualPreviewChangeLanguage => 'Změnit jazyk';

  @override
  String get chatTextualPreviewSearchLanguage => 'Hledat jazyk…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Zvýraznění syntaxe';

  @override
  String get chatTextualPreviewNoLanguagesFound =>
      'Nebyly nalezeny žádné výsledky';

  @override
  String get chatTextualPreviewMoreOptions => 'Další možnosti';

  @override
  String get chatTextualPreviewWrapText => 'Zalamovat text';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Soubor je příliš velký pro náhled (limit $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Náhled nelze načíst.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Prostý text';

  @override
  String get chatTextualPreviewCopy => 'Kopírovat';

  @override
  String get chatAttachmentSourceGallery => 'Galerie';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Procházet soubory';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Zobrazit spoiler';

  @override
  String get matureMediaRevealButton => 'Zobrazit';

  @override
  String get matureMediaRevealLabel => 'Zobrazit citlivá média';

  @override
  String get matureMediaAppLockedLabel =>
      'Citlivá média jsou na iPhonu a iPadu skrytá.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Citlivá média jsou pro váš účet skrytá.';

  @override
  String get matureContentTitle => 'Obsah pro dospělé';

  @override
  String get matureCommunityTitle => 'Komunita pro dospělé';

  @override
  String get matureCategoryTitle => 'Kategorie pro dospělé';

  @override
  String get matureChannelTitle => 'Kanál pro dospělé';

  @override
  String get communityContentWarningTitle => 'Upozornění na obsah komunity';

  @override
  String get categoryContentWarningTitle => 'Upozornění na obsah kategorie';

  @override
  String get channelContentWarningTitle => 'Upozornění na obsah kanálu';

  @override
  String get defaultContentWarningBody => 'Obsahuje citlivý obsah.';

  @override
  String get matureCommunityBody =>
      'Tato komunita je označena jako komunita pro dospělé a může obsahovat materiál, který nemusí být vhodný pro některé uživatele.';

  @override
  String get matureCategoryBody =>
      'Tato kategorie je označena jako obsah pro dospělé a může obsahovat materiál, který je pro některé uživatele nevhodný.';

  @override
  String get matureChannelBody =>
      'Tento kanál je označen jako kanál pro dospělé a může obsahovat materiál, který nemusí být vhodný pro některé uživatele.';

  @override
  String get matureVoiceChannelBody =>
      'Tento hlasový kanál je označen jako kanál pro dospělé a může obsahovat materiál, který nemusí být vhodný pro některé uživatele.';

  @override
  String get matureLinkChannelBody =>
      'Tento kanál s odkazem je označen jako kanál pro dospělé a může otevřít materiál, který nemusí být vhodný pro některé uživatele.';

  @override
  String get matureCommunityUnavailableBody =>
      'Tato komunita pro dospělé není pro váš účet dostupná.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Tato kategorie pro dospělé není pro váš účet dostupná.';

  @override
  String get matureChannelUnavailableBody =>
      'Tento kanál s obsahem pro dospělé není pro váš účet dostupný.';

  @override
  String get matureContentAppLockedBody =>
      'Obsah 18+ je na iPhonu a iPadu vypnutý. Pokud zde chcete zobrazovat komunity a kanály označené 18+, otevřete Fluxer na webu nebo v aplikaci pro počítač, v nastavení přejděte do „Soukromí“ a zapněte „Povolit obsah 18+ na iPhonu a iPadu“.';

  @override
  String get matureMessageHiddenPreview => 'Zpráva v kanálu 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer není pro tento účet dostupný';

  @override
  String get ageRangeUnderMinimumBody =>
      'Věkové rozmezí sdílené vaším Apple Account je pod 13 let. Fluxer je určen jen lidem ve věku 13 let a starším.';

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
  String get matureContentProceedButton => 'Pokračovat';

  @override
  String get matureContentUnderstandButton => 'Rozumím';

  @override
  String get matureContentOpenLinkButton => 'Otevřít odkaz';

  @override
  String get sensitiveContentFriendDmLabel => 'Přímé zprávy od přátel';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Přímé zprávy od ostatních';

  @override
  String get sensitiveContentGuildLabel => 'Zprávy v komunitních kanálech';

  @override
  String get sensitiveContentFilterShow => 'Zobrazit';

  @override
  String get sensitiveContentFilterBlur => 'Rozmazat';

  @override
  String get sensitiveContentFilterBlock => 'Blokovat';

  @override
  String get sensitiveContentResetButton => 'Resetovat';

  @override
  String get sensitiveContentSaveButton => 'Uložit';

  @override
  String get sensitiveContentAppLockedHint =>
      'Pokud zde chcete vybrat „Zobrazit“, otevřete Fluxer na webu nebo v aplikaci pro počítač, v nastavení přejděte do „Soukromí“ a zapněte „Povolit obsah 18+ na iPhonu a iPadu“.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      one: '1 souboru',
    );
    return 'Nahrávání $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Platí do $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Platnost vyprší mezi $start a $end';
  }

  @override
  String get connectionsTitle => 'Propojení';

  @override
  String connectionsDescription(String productName) {
    return 'Propojte externí účty a domény s vaším profilem $productName. Ověřená propojení se zobrazí ve vašem profilu.';
  }

  @override
  String get connectionsEmptyTitle => 'Zatím žádná propojení';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Propojte svůj účet Bluesky nebo ověřte vlastnictví domény a zobrazte je ve svém profilu.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Ověřte vlastnictví domény a zobrazte ji ve svém profilu.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Doména';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Přidat propojení Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Přidat propojení domény';

  @override
  String get connectionEdit => 'Upravit';

  @override
  String get connectionRemove => 'Odebrat';

  @override
  String get connectionVerifiedLabel => 'Toto propojení bylo ověřeno.';

  @override
  String get connectionUnverifiedLabel => 'Toto propojení nebylo ověřeno.';

  @override
  String get connectionAddTitle => 'Přidat propojení';

  @override
  String get connectionTypeLabel => 'Typ propojení';

  @override
  String get connectionHandleLabel => 'Uživatelské jméno';

  @override
  String get connectionDomainLabel => 'Doména';

  @override
  String get connectionHandlePlaceholder => 'uzivatel.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'priklad.cz';

  @override
  String get connectionAlreadyExists => 'Toto propojení už máte.';

  @override
  String get connectionConnectBluesky => 'Připojit přes Bluesky';

  @override
  String get connectionContinue => 'Pokračovat';

  @override
  String get connectionVerifyTitle => 'Ověřit propojení';

  @override
  String get connectionVerifyInstructions =>
      'Pomocí níže uvedeného záznamu prokažte vlastnictví domény.';

  @override
  String get connectionDnsRecordTitle => 'Záznam DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Hostitel';

  @override
  String get connectionDnsValueLabel => 'Hodnota';

  @override
  String get connectionCopyHost => 'Kopírovat adresu hostitele';

  @override
  String get connectionCopyValue => 'Kopírovat hodnotu';

  @override
  String get connectionCopied => 'Zkopírováno!';

  @override
  String get connectionTokenFileTitle => 'Poskytnout soubor tokenu';

  @override
  String get connectionTokenFileDescription =>
      'Stáhněte si **fluxer-verification** a umístěte jej do složky **.well-known**, abychom mohli ověřit doménu.';

  @override
  String get connectionTokenFileDownload => 'Stáhnout fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Soubor obsahuje ověřovací token, který načteme z **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Uložit fluxer-verification';

  @override
  String get connectionVerifyButton => 'Ověřit';

  @override
  String get connectionBack => 'Zpět';

  @override
  String get connectionEditTitle => 'Upravit propojení';

  @override
  String get connectionEditDescription =>
      'Vyberte, kdo uvidí toto propojení na vašem profilu.';

  @override
  String get connectionVisibilityEveryone => 'Všichni';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Povolit komukoli zobrazit toto propojení na vašem profilu';

  @override
  String get connectionVisibilityFriends => 'Přátelé';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Povolit přátelům zobrazit toto propojení';

  @override
  String get connectionVisibilityCommunityMembers => 'Členové komunity';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Povolit členům komunit, ve kterých jste, zobrazit toto propojení';

  @override
  String get connectionRemoveTitle => 'Odstranit propojení';

  @override
  String get connectionRemoveDescription =>
      'Opravdu chcete toto spojení odebrat? Tuto akci nelze vrátit zpět.';

  @override
  String get connectionRemoveConfirm => 'Odebrat';

  @override
  String get connectionsLoadError => 'Nepodařilo se načíst spojení';

  @override
  String get connectionsReorderError => 'Nepodařilo se aktualizovat pořadí';

  @override
  String get connectionInitiateFailed =>
      'Nepodařilo se zahájit ověření. Zkuste to znovu.';

  @override
  String get connectionVerifyFailed =>
      'Nepodařilo se ověřit. Zkontrolujte svůj záznam DNS a zkuste to znovu.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nepodařilo se zahájit autorizaci Bluesky.';

  @override
  String get connectionUpdateFailed => 'Nepodařilo se aktualizovat spojení';

  @override
  String get connectionRemoveFailed => 'Nepodařilo se odebrat spojení';

  @override
  String get connectionTokenSavedToast => 'Soubor fluxer-verification uložen';

  @override
  String get connectionTokenSaveFailedToast => 'Nepodařilo se uložit soubor';

  @override
  String get connectionEnterHandle => 'Zadejte handle pro Bluesky.';

  @override
  String get connectionEnterDomain => 'Zadejte doménu.';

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
  String get lookAndFeelThemeSectionTitle => 'Motiv';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Vyberte si mezi systémovým, tmavým, uhlovým nebo světlým vzhledem.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Vysoký dynamický rozsah';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Určete, jak se budou HDR obrázky zobrazovat na monitorech s podporou HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Plný dynamický rozsah';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Zobrazovat HDR snímky s plným jasem a rozsahem barev.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardní rozsah';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Převést HDR snímky do standardního rozsahu, čímž se sníží maximální jas.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Režim zobrazení s vysokým dynamickým rozsahem';

  @override
  String get lookAndFeelThemeDark => 'Tmavý motiv';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tmavý (starší) motiv';

  @override
  String get lookAndFeelThemeCoal => 'Uhelný motiv';

  @override
  String get lookAndFeelThemeLight => 'Světlý motiv';

  @override
  String get lookAndFeelThemeSystem => 'Systémový motiv';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synchronizovat motiv napříč zařízeními';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Když je povoleno, změny motivu se synchronizují na všechna vaše zařízení. Když je zakázáno, toto zařízení použije vlastní nastavení motivu.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Motiv systému automaticky zakáže synchronizaci, aby sledoval preference vašeho systému na tomto zařízení.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Motiv se nepodařilo synchronizovat s vaším účtem. Zkuste to prosím znovu.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Barvy motivu';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Přizpůsobte si jednotlivé barvy motivu na tomto zařízení.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Upravujete: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronizace se studiem motivů';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Používat barvy ze studia motivů';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Když je zapnuto, změny barev ze studia motivů v počítači se projeví i na tomto zařízení. Když je vypnuto, toto zařízení si ponechá vlastní barvy.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Posílat změny barev do studia motivů';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Když je zapnuto, barvy, které zde změníte, se synchronizují do studia motivů na vašich dalších zařízeních. Když je vypnuto, studio motivů v počítači si ponechá vlastní barvy.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Změny barev ze studia motivů v počítači se na tomto zařízení neprojeví.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Hlavní barvy';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Pokud máte nastavenou tapetu chatu, tuto barvu neuvidíte.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Obnovit všechny barvy pro $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'Obnovit barvy motivu?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Tímto odeberete své vlastní barvy pro $mode na tomto zařízení.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Značka a tlačítka';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat a zprávy';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Postranní panely a navigace';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Text';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Záhlaví';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Stav';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Vložený obsah a zmínky';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Zvýraznění a upozornění';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Plochy a ovládací prvky';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Měřítko písma chatu';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Upravte velikost písma v chatu.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Velikost písma chatu';

  @override
  String get lookAndFeelAppZoomTitle => 'Úroveň přiblížení aplikace';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Upravit úroveň přiblížení aplikace.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Tapeta chatu';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Vyberte pozadí pro chat. Toto zůstane na tomto zařízení.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Toto nastavení zůstane na tomto zařízení';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Tapeta chatu je uložena pouze na tomto zařízení a nesynchronizuje se s ostatními zařízeními.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Výchozí';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Vlastní obrázek';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Hvězdné pole';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Barva $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Přechod $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Ztlumit tapetu';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nepodařilo se nastavit tento obrázek jako tapetu.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Zprávy';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Vyberte, jak se budou zprávy zobrazovat v chatech.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Mezera mezi skupinami zpráv';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Režim zobrazení zpráv';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Pohodlné';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Prostorné rozvržení s jasným vizuálním oddělením mezi zprávami.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Zhuštěné';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Zobrazuje co nejvíce zpráv s minimálními mezerami.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Skrýt avatary uživatelů';

  @override
  String get lookAndFeelInterfaceTitle => 'Rozhraní';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Přizpůsobit prvky a chování rozhraní.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indikátory psaní v seznamu kanálů';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Vyberte, jak se indikátory psaní zobrazují v seznamu kanálů, když někdo píše v kanálu.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indikátor psaní + avatary';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Zobrazit indikátor psaní s avatary uživatelů v seznamu kanálů';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Pouze indikátor psaní';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Zobrazit jen indikátor psaní bez avatarů';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Skryté';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Nezobrazovat indikátory psaní v seznamu kanálů';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Zobrazit psaní v aktivním kanálu';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Když je zakázáno (výchozí), indikátory psaní se nezobrazí v kanálu, který právě prohlížíte.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'obecný';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Nápověda klávesnice';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Ovládejte, zda se nápovědy klávesových zkratek zobrazují v popiscích.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Skrýt nápovědy ke klávesnici v popiscích';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Když je povoleno, odznaky zkratek jsou skryty v kontextových oknech.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Postranní panel komunity';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfigurujte, jak postranní panel komunity zobrazuje přímé zprávy.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count komunit je dočasně nedostupných kvůli poruše časového kondenzátoru.',
      one:
          '1 komunita je dočasně nedostupná kvůli poruše časového kondenzátoru.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Komunita je dočasně nedostupná';

  @override
  String get guildUnavailableDescription =>
      'Něco se pokazilo. Pracujeme na tom.';

  @override
  String get guildNotFoundTitle => 'Tohle není komunita, kterou hledáte.';

  @override
  String get guildNotFoundDescription =>
      'Komunita, kterou hledáte, mohla být smazána nebo k ní nemáte přístup.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Komunita „$communityName“ je nyní přístupná pouze zaměstnancům $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'dočasně nedostupné';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Sbalit DM do složky';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Když je povoleno, nepřečtené DM v postranním panelu komunity jsou sbaleny do složky na tlačítku $productName. Kliknutím na tlačítko $productName na stránce DM složku rozbalíte nebo sbalíte.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Otevírat komunity v posledním kanálu';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Klepnutím na komunitu přejdete přímo do kanálu, který jste v ní naposledy zobrazili. Přejetím doprava zobrazíte seznam jejích kanálů.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Seznam kanálů';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Nastavte chování indikátoru nepřečtených zpráv pro ztlumené kanály v seznamech kanálů.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Zobrazit indikátor nepřečtených zpráv u ztlumených kanálů';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Když je povoleno, ztlumené kanály zobrazují slabý indikátor nepřečtených zpráv na levé straně. Zmínky se stále zobrazují bez ohledu na toto nastavení.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Právě aktivní';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Ovládejte, jak se funkce Právě aktivní zobrazuje v celé aplikaci.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Zobrazit sekci Právě aktivní na domovské obrazovce';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Zobrazit „Právě aktivní“ na domovské obrazovce, abyste viděli přátele aktivní v hlasovém chatu. Uvidíte náhled, kontext kanálu, kdo už tam je, a rychlý způsob, jak se připojit.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Ovládejte viditelnost oblíbených položek v celé aplikaci.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Když je tato funkce povolena, můžete označit kanály jako oblíbené a zobrazí se v sekci Oblíbené. Když je zakázána, skryjí se všechny prvky uživatelského rozhraní související s oblíbenými (tlačítka, položky nabídky). Vaše stávající oblíbené položky budou zachovány.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Označte kanály hvězdičkou v záhlaví chatu, abyste je měli zde.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Váš osobní prostor pro rychlý přístup k oblíbeným kanálům, soukromým i skupinovým konverzacím. Kliknutím na hvězdičku u libovolného kanálu ho sem přidáte.';

  @override
  String get favoritesWelcomeTip => 'Nelíbí se vám? Kdykoli to můžete vypnout.';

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
  String get favoritesCreateCategory => 'Vytvořit kategorii';

  @override
  String get favoritesCategoryNameLabel => 'Název kategorie';

  @override
  String get favoritesHideMutedChannels => 'Skrýt ztlumené kanály';

  @override
  String get favoritesShowMutedChannels => 'Zobrazit ztlumené kanály';

  @override
  String get favoritesSetNickname => 'Nastavit přezdívku';

  @override
  String get favoritesNicknameLabel => 'Přezdívka';

  @override
  String get favoritesSaveNickname => 'Uložit přezdívku';

  @override
  String get favoritesMoveToCategory => 'Přesunout do kategorie';

  @override
  String get favoritesUncategorized => 'Nekategorizováno';

  @override
  String get favoritesOtherCategory => 'Jiné';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Tímto skryjete všechny prvky uživatelského rozhraní související s oblíbenými, včetně tlačítek a položek nabídky. Vaše stávající oblíbené položky budou zachovány a lze je kdykoli znovu povolit v Nastavení > Pokročilé > Vzhled.';

  @override
  String get favoritesDirectMessageSubtitle => 'Přímá zpráva';

  @override
  String get messagesMediaDisplayGroupTitle => 'Zobrazení';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Ovládejte, jak se zobrazují zprávy, média a další obsah.';

  @override
  String get messagesMediaMediaGroupTitle => 'Média';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Přizpůsobte si velikost médií a tlačítka.';

  @override
  String get messagesMediaInputGroupTitle => 'Vstup';

  @override
  String get messagesMediaInputGroupDescription =>
      'Přizpůsobte si nastavení vstupu zpráv.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Postranní panel';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Nakonfigurujte, jak se zobrazuje postranní panel komunity.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Ve výchozím nastavení skrýt ztlumené kanály';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automaticky skryjte ztlumené kanály v postranním panelu, když se připojíte k novým komunitám';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Skrýt ztlumené kanály ve výchozím nastavení?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Nové komunity, do kterých vstoupíte, budou mít automaticky skryté ztlumené kanály. Chcete toto nastavení použít i pro všechny vaše stávající komunity?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Přestat ve výchozím nastavení skrývat ztlumené kanály?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'V komunitách, ke kterým se nově připojíte, už ztlumené kanály nebudou automaticky skryté. Chcete je zobrazit i ve všech svých stávajících komunitách?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Použít pro všechny komunity';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Zobrazit ve všech komunitách';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Pouze nové komunity';

  @override
  String get messagesMediaDisplaySectionTitle => 'Zobrazení médií';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Ovládejte, jak se zobrazují obrázky, videa a další média. Všechna média jsou změněna velikost a převedena. Extrémně velké soubory, které nelze komprimovat do náhledu, nebudou vloženy bez ohledu na tato nastavení.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Při odesílání jako odkazy do chatu';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Při nahrání přímo do $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Náhledy odkazů';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Ovládejte, jak se v chatu zobrazují náhledy webových odkazů';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Zobrazovat náhledy odkazů a vložený obsah';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakce';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Nastavte si emoji reakce na zprávy';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Zobrazovat reakce emoji u zpráv';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Obsah se spoilerem';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Ovládejte, jak se zobrazuje skrytý obsah';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Zobrazit skrytý obsah';

  @override
  String get messagesMediaSpoilersOnClickName => 'Při kliknutí';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Zobrazit obsah se spoilerem po kliknutí';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'V kanálech, které moderuji';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Vždy zobrazit skrytý obsah v kanálech, kde máte oprávnění „Spravovat zprávy“';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Vždy';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Vždy zobrazovat obsah se spoilerem';

  @override
  String get messagesMediaSizeSectionTitle => 'Preferovaná velikost médií';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Přizpůsobte maximální velikost pro vložená média a přílohy. Menší velikosti zaberou méně místa, větší zobrazí více detailů.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Média z odkazů (vložené prvky)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Nahrané přílohy';

  @override
  String get messagesMediaSizeCompactName => 'Kompaktní (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Menší velikost médií';

  @override
  String get messagesMediaSizeComfortableName => 'Pohodlná (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Větší velikost médií s více detaily';

  @override
  String get messagesMediaGifsSectionTitle => 'Chování GIFů';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Ovládejte, jak se GIFy vkládají do chatu';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Automaticky odesílat GIFy po výběru';

  @override
  String get messagesMediaCameraUploadsSectionTitle =>
      'Nahrávání z fotoaparátu';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Vyberte, zda se fotografie a videa pořízená fotoaparátem v aplikaci uchovají ve vašem zařízení';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Uložit do zařízení';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Automatické doplňování výrazů (doplňování pomocí dvojtečky)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Ovládejte, co se zobrazí v automatickém doplňování výrazů po zadání dvojtečky. Přizpůsobte si návrhy podle svých preferencí.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Zobrazovat výchozí emoji v automatickém doplňování výrazů';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Zobrazovat vlastní emoji v automatickém doplňování výrazů';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Zobrazovat samolepky v automatickém doplňování výrazů';

  @override
  String get accessibilitySaturationTitle => 'Sytost';

  @override
  String get accessibilityVisualGroupTitle => 'Vzhled';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'Vždy podtrhávat odkazy';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Zobrazit alternativní text u obrázků';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Zobrazit alternativní text pod obrázky, pokud je k dispozici.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Snížit výraznost přeškrtnutého textu';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Náhledy zpráv v soukromých chatech';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Režim náhledu zpráv v soukromých chatech';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Všechny zprávy';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Zobrazovat náhledy zpráv ve všech soukromých konverzacích';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Jen nepřečtené soukromé konverzace';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Zobrazovat náhledy zpráv pouze u soukromých konverzací s nepřečtenými zprávami';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Žádné';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Nezobrazovat náhledy zpráv v seznamu soukromých zpráv';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Čtečka obrazovky';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Ovládejte, jak $productName funguje se čtečkami obrazovky.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Oznamovat nové zprávy';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Povolit čtečkám obrazovky oznamovat nové zprávy, jakmile dorazí do otevřeného kanálu. Zvuky oznámení zůstanou beze změny.';

  @override
  String get accessibilityTtsGroupTitle => 'Převod textu na řeč';

  @override
  String get accessibilityTtsGroupDescription => 'Zvolte rychlost čtení textu.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Rychlost přehrávání řeči';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Přehrát ukázku';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Ztlumit ukázku';

  @override
  String get accessibilityPreviewButtonLabel => 'Tlačítko náhledu';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Takto se zobrazují odkazy: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Náhledový uživatel';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klávesnice';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Zobrazit rámeček fokusu v textovém poli chatu';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Klávesa Escape ukončí režim navigace klávesnicí';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Zobrazit zkratky kontextové nabídky';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Vyžadovat potvrzení před zahájením hovorů';

  @override
  String get accessibilityAnimationGroupTitle => 'Animace';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Snížená animace je zapnutá, takže animace obsahu jsou ve výchozím nastavení pozastaveny. Přesto je můžete znovu zapnout, aby se přehrávaly.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Přehrávat animované emoji';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Automaticky přehrávat GIFy';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Automaticky přehrávat GIFy, když je $productName aktivní';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Přehrává se i přes omezený pohyb.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Pozastaveno kvůli omezenému pohybu. Zapněte pro přehrávání animovaných emoji.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Pozastaveno kvůli omezenému pohybu. Zapněte pro přehrávání GIFů.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animace samolepek';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Nastavení animací samolepek';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Vždy animovat';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Samolepky se budou vždy animovat';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animovat při interakci';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Samolepky se budou animovat po stisknutí';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Samolepky se budou animovat při najetí myší nebo interakci';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nikdy neanimovat';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Samolepky se nikdy nebudou animovat';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Vždy animovat i přes omezený pohyb.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Omezený pohyb omezuje animaci nálepek na interakci. Chcete-li to přepsat, zvolte vždy animovat.';

  @override
  String get accessibilityMotionGroupTitle => 'Pohyb';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synchronizovat nastavení omezení pohybu se systémem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Použít předvolbu omezeného pohybu systému tohoto zařízení, nebo si ji přizpůsobit níže.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Omezit pohyb';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Vypnout animace a přechody. Momentálně řízeno nastavením vašeho systému.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Vypnout animace a přechody v celé aplikaci.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Přehrávání animovaných emoji, GIFů a samolepek můžete nastavit na kartě Animace.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Zahájit hovor?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Opravdu chcete zahájit tento hovor?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Zahájit hovor';

  @override
  String get accessibilityTtsSampleDescription =>
      'Poslechněte si ukázkovou větu s vybranou rychlostí.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktore, jsem z budoucnosti. Přicestoval jsem sem ve stroji času, který jste vynalezl. Teď potřebuji vaši pomoc, abych se dostal zpět do roku 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Syntéza řeči není na tomto zařízení dostupná.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Přehrávání řeči se nezdařilo. Zkuste to znovu, nebo zkontrolujte, zda funguje zvukový výstup.';

  @override
  String get ttsSubstitutionUnknownUser => 'neznámý uživatel';

  @override
  String get ttsSubstitutionUnknownRole => 'neznámá role';

  @override
  String get ttsSubstitutionUnknownChannel => 'neznámý kanál';

  @override
  String get ttsSubstitutionCodeBlock => 'blok kódu';

  @override
  String get ttsSubstitutionSpoiler => 'skryté';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'lomítko $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName řekl(a): $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Odpověď na zprávu od uživatele $replyAuthorName: $authorName řekl(a): $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'poslal(a) nálepku';

  @override
  String get ttsSentAttachment => 'poslal(a) přílohu';

  @override
  String ttsSentAttachments(int count) {
    return 'odesláno $count příloh';
  }

  @override
  String get ttsSentEmbed => 'odeslal(a) vložený obsah';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author poslal $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Odeslal(a) přílohu';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username připnul(a) zprávu do tohoto kanálu.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username přidal(a) uživatele $userName do skupiny.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username přidal(a) někoho do skupiny.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username opustil(a) skupinu.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username odebral(a) uživatele $userName ze skupiny.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username odebral(a) někoho ze skupiny.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username změnil(a) název kanálu na $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username změnil(a) název kanálu.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username změnil(a) ikonu kanálu.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username zahájil(a) hovor.';
  }

  @override
  String get systemCallJoinTheCall => 'Připojit se k hovoru';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username zahájil hovor, který trval $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Zmeškali jste hovor od $username, který trval $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Zmeškali jste hovor od $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'pár sekund';

  @override
  String get systemCallDurationMinute => 'minutu';

  @override
  String get systemCallDurationOneYear => '1 rok';

  @override
  String get systemCallDurationOneMonth => '1 měsíc';

  @override
  String get systemCallDurationOneWeek => '1 týden';

  @override
  String get systemCallDurationOneDay => '1 den';

  @override
  String get systemCallDurationOneHour => '1 hodina';

  @override
  String systemCallDurationYears(int count) {
    return '$count let';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count měsíců';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count týdnů';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dny';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count hodin';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minut';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Aktualizujte aplikaci $productName, abyste si mohli tuto zprávu prohlédnout.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Potvrzení hlasového připojení';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'K tomuto hlasovému kanálu jste již připojeni z $count dalších zařízení. Co chcete udělat?',
      one:
          'K tomuto hlasovému kanálu jste již připojeni z 1 dalšího zařízení. Co chcete udělat?',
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
  String get voiceConnectionConfirmSwitch => 'Přepnout na toto zařízení';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Připojit se (zachovat ostatní připojení)';

  @override
  String get voiceConnectionConfirmDoNothing => 'Nechci se připojit';

  @override
  String get voiceJoinFailedTitle =>
      'Nepodařilo se připojit k hlasovému hovoru';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nepodařilo se odpojit ostatní zařízení. Zkuste to za chvíli znovu.';

  @override
  String get voiceChannelJoin => 'Připojit se k hlasovému kanálu';

  @override
  String get voiceCallJoin => 'Připojit se k hovoru';

  @override
  String get voiceChannelJoinConnect => 'Připojit se k hlasovému hovoru';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nemáte oprávnění připojit se k tomuto hlasovému kanálu';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Zvuk mikrofonu, obraz kamery a sdílená obrazovka jsou chráněny koncovým šifrováním.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Zvuk mikrofonu, obraz kamery a sdílená obrazovka jsou chráněny koncovým šifrováním.';

  @override
  String get voiceChannelE2eeBroken =>
      'Koncové šifrování není k dispozici, protože ho některý z účastníků tohoto hlasového kanálu nepodporuje.';

  @override
  String get voiceCallE2eeBroken =>
      'Koncové šifrování není k dispozici, protože ho některý z účastníků tohoto hovoru nepodporuje.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Tento klient musí být aktualizován před připojením k tomuto šifrovanému hovoru.';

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
      'Nepodařilo se spustit váš mikrofon. Stále jste v hovoru.';

  @override
  String get voiceChannelStatusConnecting => 'Připojování…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobilní zařízení';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Počítač';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Ztlumeno komunitou';

  @override
  String get voiceParticipantTooltipMuted => 'Ztlumeno';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Neslyšící (komunita)';

  @override
  String get voiceParticipantTooltipDeafened => 'Zvuk vypnutý';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Připojení: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count účastníků',
      one: '1 účastník',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Opustit';

  @override
  String get voiceControlMute => 'Ztlumit';

  @override
  String get voiceControlUnmute => 'Zrušit ztlumení';

  @override
  String get voiceControlDeafen => 'Vypnout zvuk';

  @override
  String get voiceControlUndeafen => 'Zapnout zvuk';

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
  String get voiceControlFlipCamera => 'Otočit kameru';

  @override
  String get voiceControlScreenShare => 'Sdílení obrazovky';

  @override
  String get voiceScreenShareNotificationText => 'Sdílíte obrazovku.';

  @override
  String get voiceControlDisconnect => 'Odpojit';

  @override
  String get voiceInChat => 'V hlasovém hovoru';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Připojení se nezdařilo';

  @override
  String get voiceConnectionRetry => 'Zkusit znovu';

  @override
  String get voiceConnectionDismiss => 'Zavřít';

  @override
  String get voiceCallControlsSheetLabel => 'Ovládání hlasového hovoru';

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
  String get voiceConnectionDisconnected => 'Odpojeno';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Měření latence…';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Přejít na $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Změnit velikost postranního panelu';

  @override
  String get voiceConnectionTitle => 'Hlasové připojení';

  @override
  String get voiceConnectionAdvancedStats => 'Pokročilé';

  @override
  String get voiceShowCallAvatars => 'Zobrazit avatary hovoru';

  @override
  String get voiceShowConnectionId => 'Zobrazit ID připojení';

  @override
  String get voiceAudioProcessing => 'Zpracování zvuku';

  @override
  String get voiceConnectionSessionSection => 'Relace';

  @override
  String get voiceConnectionDurationLabel => 'Doba trvání';

  @override
  String get voiceConnectionParticipantsLabel => 'Účastníci';

  @override
  String get voiceConnectionNetworkSection => 'Síť';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Kolísání';

  @override
  String get voiceConnectionSendLabel => 'Odeslat';

  @override
  String get voiceConnectionReceiveLabel => 'Příjem';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes min $seconds s';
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
  String get userAreaMuteMicrophone => 'Ztlumit mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Zapnout mikrofon';

  @override
  String get userAreaUserSettings => 'Uživatelské nastavení';

  @override
  String get voiceParticipantMenuViewProfile => 'Zobrazit profil';

  @override
  String get voiceParticipantMenuReport => 'Nahlásit';

  @override
  String get voiceParticipantMenuFocus => 'Zvýraznit tuto osobu';

  @override
  String get voiceParticipantMenuUnfocus => 'Zrušit zvýraznění';

  @override
  String get voiceParticipantMenuCommunityMute => 'Ztlumit mikrofon v komunitě';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Vypnout zvuk v komunitě';

  @override
  String get voiceParticipantMenuUserVolume => 'Hlasitost uživatele';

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
  String get voiceParticipantMenuStreamVolume => 'Hlasitost streamu';

  @override
  String get voiceParticipantMenuStopStreaming => 'Zastavit streamování';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Zobrazit';

  @override
  String get voiceCallViewModeGrid => 'Mřížka';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Nastavení hlasu';

  @override
  String get voicePanelUseEarpieceLabel => 'Použít sluchátko';

  @override
  String get voiceOutputRouteSpeaker => 'Reproduktor';

  @override
  String get voiceOutputRouteEarpiece => 'Sluchátko';

  @override
  String get voiceOutputRouteHeadset => 'Sluchátka';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Změnit výstup zvuku';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Zobrazit jen videa';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Zobrazit jen účastníky, kteří mají zapnutou kameru.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Zobrazit moji kameru';

  @override
  String get voicePrioritizeSpeakersLabel => 'Upřednostnit mluvčí';

  @override
  String get voiceTextChatShow => 'Zobrazit chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepřečtenými zprávami',
      one: '$count nepřečtenou zprávou',
    );
    return 'Zobrazit chat s $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Pro video je vyžadováno povolení kamery.';

  @override
  String get voiceMicPermissionRequired =>
      'Pokud chcete v tomto hovoru zapnout mikrofon, povolte přístup k mikrofonu.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nepodařilo se spustit sdílení obrazovky. Zkuste to znovu.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Oprávnění ke sdílení obrazovky bylo zamítnuto.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Sdílení obrazovky není na tomto zařízení k dispozici.';

  @override
  String get voiceWatchStream => 'Sledovat stream';

  @override
  String get voiceStopWatching => 'Zastavit sledování';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Přestat sledovat aktuální stream';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Celá obrazovka';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Ukončit režim celé obrazovky';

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
    return 'Přiblížení $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Vysíláte';

  @override
  String get voiceOwnScreenShareSubtitle => 'Váš stream je pro účastníky živý.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video od někoho, koho jste zablokovali';

  @override
  String get voiceLiveBadge => 'Živě';

  @override
  String get dmVoiceViewCall => 'Zobrazit hovor';

  @override
  String get dmVoiceCallFullScreen => 'Celá obrazovka';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Otevřít hovor na celou obrazovku';

  @override
  String get dmVoiceStripStatusConnecting => 'Připojování…';

  @override
  String get dmVoiceStripStatusInCall => 'V hovoru';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Hlasový hovor';

  @override
  String get dmVoiceCallBarConnecting => 'Připojování…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Přímý hovor';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Skupinový hovor';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problém s hlasem';

  @override
  String get dmVoiceFullscreenTitle => 'Hlas';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Hlasové připojení';

  @override
  String get notificationsPageTitle => 'Oznámení';

  @override
  String get notificationsFilterUnreads => 'Nepřečtené';

  @override
  String get notificationsFilterMentions => 'Zmínky';

  @override
  String get notificationsBookmarksTooltip => 'Záložky';

  @override
  String get notificationsMentionFilterTooltip => 'Filtrovat zmínky';

  @override
  String get notificationsMentionFiltersTitle => 'Filtry zmínek';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Zahrnout zmínky @everyone a @here';

  @override
  String get notificationsMentionIncludeRoles => 'Zahrnout zmínky rolí';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Zahrnout všechny zmínky komunity';

  @override
  String get notificationsNoUnreadTitle => 'Žádné nepřečtené zprávy';

  @override
  String get notificationsNoUnreadBody => 'Všechno máte přečteno.';

  @override
  String get notificationsNoMentionsTitle => 'Žádné nedávné zmínky';

  @override
  String get notificationsNoMentionsBody =>
      'Všechny zmínky o vás se zde zobrazí po dobu 7 dnů.';

  @override
  String get notificationsMentionsEndTitle => 'Dostali jste se na konec';

  @override
  String get notificationsMentionsEndBody =>
      'Viděli jste všechny své nedávné zmínky. Nebojte se, brzy se zde objeví další.';

  @override
  String get notificationsJump => 'Přejít';

  @override
  String get notificationsRemoveMentionTooltip => 'Odebrat zmínku';

  @override
  String get notificationsViewAllUnread => 'Zobrazit vše nepřečtené';

  @override
  String get notificationsMarkAsRead => 'Označit jako přečtené';

  @override
  String get notificationsExpand => 'Rozbalit';

  @override
  String get notificationsCollapse => 'Sbalit';

  @override
  String get notificationsMessageUnavailable =>
      'Tuto zprávu se nepodařilo načíst.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author vás zmínil(a) v $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author vám odpověděl(a) v $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author vás zmínil(a):';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author vám odpověděl(a):';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Odpovědět';

  @override
  String get notificationsRecentActivity => 'Nedávná aktivita';

  @override
  String get notificationsRemoveNotification => 'Odebrat oznámení';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining znaků zbývá';
  }

  @override
  String get characterCounterTooLong => 'Zpráva je příliš dlouhá';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Zprávy mohou mít nejvýše $maxLengthString znaků. Pokud tuto zprávu chcete odeslat, zkraťte ji.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining znaků zbývá. Získejte $productName a pište až $premiumMaxLength znaků.';
  }

  @override
  String get chatMessageFailedToSend => 'Zprávu se nepodařilo odeslat';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nepodařilo se odeslat zprávu. Klepnutím zobrazíte možnosti.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Vaši zprávu nebylo možné doručit. Obvykle je to proto, že nesdílíte komunitu s příjemcem nebo příjemce přijímá přímé zprávy pouze od přátel. Možná budete muset také upravit svá vlastní nastavení soukromí pro přímé zprávy v části $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Vaši zprávu se nepodařilo doručit. Abyste mohli posílat soukromé zprávy, musíte dokončit registraci svého účtu.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Vaši zprávu se nepodařilo doručit. Abyste mohli posílat zprávy, musíte dokončit registraci svého účtu.';

  @override
  String get chatSendFailureContentBlocked =>
      'Vaše zpráva nemohla být doručena, protože byla označena našimi bezpečnostními systémy. Pokud se domníváte, že jde o chybu, kontaktujte prosím podporu.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Vaše zpráva nemohla být doručena, protože byla označena našimi bezpečnostními systémy. Pokud se domníváte, že jde o chybu, kontaktujte prosím správce této instance.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Vaše zpráva nemohla být doručena, protože obsahuje nevhodné emoji nebo nálepky, které nejsou v tomto kontextu povoleny.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Tuto zprávu vidíte pouze vy.';

  @override
  String get chatClientSystemDismiss => 'Zavřít';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikace';

  @override
  String get privacyDashboardProfilePrivacySection => 'Soukromí profilu';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Přátelé a přímé zprávy';

  @override
  String get privacyDashboardActivitySharingSection => 'Sdílení aktivit';

  @override
  String get privacyDashboardSensitiveContentSection => 'Citlivý obsah';

  @override
  String get privacyDashboardDataExportSection => 'Export dat';

  @override
  String get privacyDashboardDataDeletionSection => 'Smazání dat';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Kdo může vidět váš celý profil';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Přátelé a všechny komunity';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Váš celý profil je viditelný pro přátele a pro kohokoli ve vašich komunitách';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Pouze přátelé a malé komunity';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Váš celý profil je viditelný pro přátele a členy vašich komunit s nejvýše 200 členy';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Jen přátelé';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Váš celý profil je viditelný pouze pro vaše přátele';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Žádosti o přátelství';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Všichni';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Přátelé přátel';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Členové komunity';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Přímé zprávy';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Povolit přímé zprávy od členů komunity';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Povolit přímé zprávy od komunitních botů';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Příchozí hovory';

  @override
  String get privacyDashboardAllowedCallers => 'Kdo vám může volat';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokovat všechny příchozí hovory';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Povolit volání pouze přátelům (doporučeno)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Povolit přátelům a dalším skupinám, které vyberete';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Povolit komukoli, aby vám volal, i cizím lidem';

  @override
  String get privacyDashboardAdditionalGroups => 'Další skupiny';

  @override
  String get privacyDashboardRingBehavior => 'Chování vyzvánění';

  @override
  String get privacyDashboardSilentCalls => 'Tiché hovory od všech';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Kdo vás může přidat do skupinových chatů';

  @override
  String get privacyDashboardAllowedInvites =>
      'Kdo vás může přidávat do skupin';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Nikdo vás nesmí přidávat do skupinových chatů bez zeptání';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Povolit jen přátelům, aby vás přidali bez žádosti (doporučeno)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Povolit přátelům a dalším skupinám, aby vás přidaly';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Povolit komukoli přidat vás do skupinových chatů bez zeptání';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Hlasová aktivita v sekci Právě aktivní';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Sdílet hlasovou aktivitu s přáteli';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Sdílet hlasovou aktivitu se všemi přáteli?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Zastavit sdílení hlasové aktivity se všemi přáteli?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Chystáte se začít sdílet svou hlasovou aktivitu se všemi svými přáteli, včetně těch budoucích. Všem se odešle aktualizace a znovu to budete moct změnit až za 24 hodin.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Chystáte se přestat sdílet svou hlasovou aktivitu se všemi svými přáteli, včetně těch budoucích. Všem se odešle aktualizace a znovu to budete moct změnit až za 24 hodin.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ano, sdílet se všemi přáteli';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ano, přestat sdílet';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Znovu k dispozici za $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Sdílení hlasové aktivity aktualizováno';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Teď se nepodařilo aktualizovat sdílení hlasové aktivity';

  @override
  String get privacyDashboardDataExportDesc =>
      'Vytvořte archiv dat svého účtu ke stažení, včetně zpráv a URL příloh. Většina lidí chce vše, ale níže můžete rozsah omezit.';

  @override
  String get privacyDashboardExportMyData => 'Exportovat moje data';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Trvale odstraní vaše zprávy ze soukromých konverzací, skupinových konverzací a komunit. Zpracování probíhá na pozadí a po dokončení dostanete přímou zprávu.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Smazat mé zprávy';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Povolit přímé zprávy od členů komunity?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokovat přímé zprávy od členů komunity?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Povolit botům posílat vám přímé zprávy?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blokovat botům posílání přímých zpráv?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Chcete také povolit přímé zprávy od členů vašich stávajících komunit?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Chcete také blokovat přímé zprávy od členů vašich stávajících komunit?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Chcete také povolit botům z vašich stávajících komunit, aby vám posílali přímé zprávy?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Chcete zablokovat roboty i ze svých stávajících komunit?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Toto nastavení můžete také změnit pro jednotlivá společenství dlouhým stisknutím názvu společenství a výběrem Nastavení soukromí.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Povolit pro všechny komunity';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blokovat ve všech komunitách';

  @override
  String get privacyDashboardDmConfirmSkip => 'Přeskočit tento krok';

  @override
  String get privacyDashboardDataRequestGoBack => 'Zpět';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Exportovat moje data';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Smazat mé zprávy';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Zpracujeme to co nejdříve. Až bude váš archiv připraven, dostanete e-mail.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Zpracujeme to co nejdříve. Až to bude hotové, pošleme vám soukromou zprávu.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Co zahrnout';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Vše';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exportujte každou zprávu, kterou jste kdy odeslali, a k tomu všechna nastavení účtu, členství a metadata.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Vlastní výběr';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Vyberte typy konverzací, komunity a časové období, které chcete zahrnout do archivu.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Vyberte, co zahrnout';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Vyberte, jaké typy konverzací chcete vyčistit.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Pouze místa, ke kterým už nemám přístup';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Smazat zprávy pouze z komunit a skupinových konverzací, které jste opustili nebo ze kterých jste byli odebráni.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Které konverzace';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Přepněte typy konverzací, které chcete zahrnout.';

  @override
  String get privacyDashboardDataRequestKindDms =>
      'Otevřené soukromé konverzace';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Zavřené soukromé konverzace';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Skupinové konverzace';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Komunity';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Které komunity';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filtr komunit';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Zahrnout vše kromě vybraných';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Pouze vybrané';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Momentálně nejste v žádné komunitě.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Časové období';

  @override
  String get privacyDashboardDataRequestDateMode => 'Časové období';

  @override
  String get privacyDashboardDataRequestAllTime => 'Za celou dobu';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Vlastní rozsah';

  @override
  String get privacyDashboardDataRequestStartDate => 'Datum zahájení';

  @override
  String get privacyDashboardDataRequestEndDate => 'Datum konce';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Chcete-li nechat jeden konec časového okna neomezený, ponechte příslušné pole prázdné.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Vyberte alespoň jeden typ konverzace, který chcete zahrnout.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Počáteční datum musí být dřívější než koncové datum.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Zkontrolovat a potvrdit';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Vytvoříme stáhnutelný archiv všech zpráv, které jste kdy odeslali, a pošleme vám e-mail, až bude hotový. Odkaz ke stažení v e-mailu vyprší po 7 dnech.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Vytvoříme archiv ke stažení, který odpovídá níže uvedeným filtrům, a pošleme vám e-mail, až bude připraven. Odkaz ke stažení v e-mailu vyprší po 7 dnech.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Trvale smazat zprávy, které odpovídají níže uvedeným filtrům. Tuto akci nelze vrátit zpět.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Jakmile to začne, nebude cesty zpět. Až to skončí, pošleme vám soukromou zprávu.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Vyžádat export';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Smazat zprávy';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Rozsah';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Konverzace';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Komunity';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Časové období';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Žádné';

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
      other: '$count komunit',
      one: '$count komunity',
    );
    return 'Vše kromě $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komunity',
      one: '$count komunita',
    );
    return 'Pouze $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Otevřené soukromé konverzace';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Zavřené soukromé konverzace';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Soukromé konverzace (otevřené i zavřené)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms =>
      'Skupinové konverzace';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Komunity';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodin',
      many: '$hours hodiny',
      few: '$hours hodiny',
      one: '$hours hodina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      many: '$minutes minuty',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0 a $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodin',
      many: '$hours hodiny',
      few: '$hours hodiny',
      one: '$hours hodina',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Nepodařilo se načíst nastavení soukromí';

  @override
  String get privacyDashboardRetry => 'Zkusit znovu';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nastavení citlivého obsahu se nepodařilo uložit.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Nepodařilo se dokončit požadavek.';

  @override
  String get chatMessageDeleteFailed => 'Nepodařilo se odstranit zprávu';

  @override
  String get chatMessageAddReaction => 'Přidat reakci';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dvojitým klepnutím na zprávu reagujete';

  @override
  String get doubleTapEditHint =>
      'Dvojitým klepnutím na vlastní zprávu ji upravíte';

  @override
  String get doubleTapReactionEdit => 'Upravit';

  @override
  String get doubleTapReactionEditTitle => 'Upravit výchozí';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Vyberte emoji pro dvojité klepnutí';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesta';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Nastavte dvojité klepnutí a přejetí u zpráv.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji pro reakci';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Použije se, když je dvojité klepnutí nastavené na přidání reakce.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Akce dvojitého klepnutí';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Přidat reakci';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Přidá vaše výchozí emoji pro dvojité klepnutí jako reakci.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Upravit zprávu';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Otevře úpravy u zpráv, které jste odeslali. Ostatní zprávy se nezmění.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nic';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dvojité klepnutí je vypnuté.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Přejetí zprava doleva';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Odpověď přejetím';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Přejetím po zprávě odpovíte, podržením upravíte vlastní zprávy.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Zobrazit podrobnosti kanálu';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Přejetím po zprávě nebo klepnutím na záhlaví kanálu otevřete podrobnosti kanálu v postranním panelu.';

  @override
  String get chatMessageEdit => 'Upravit zprávu';

  @override
  String get chatMessageReply => 'Odpovědět';

  @override
  String get notificationReplyPlaceholder => 'Zpráva';

  @override
  String get notificationReplyFailed => 'Odpověď se nepodařilo odeslat';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Zprávy';

  @override
  String get notificationChannelDirectMessages => 'Přímé zprávy';

  @override
  String get notificationChannelForumPosts => 'Nové příspěvky ve fóru';

  @override
  String get notificationChannelMessagesSilent => 'Zprávy bez zvuku';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Přímé zprávy bez zvuku';

  @override
  String get notificationChannelDescription => 'Zprávy a upozornění';

  @override
  String get notificationNewMessageFallback => 'Nová zpráva';

  @override
  String get notificationLocalUserName => 'Já';

  @override
  String get notificationGroupDmTitle => 'Skupinová konverzace';

  @override
  String get notificationUnknownSender => 'Neznámý';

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
  String get chatMessageForward => 'Přeposlat';

  @override
  String get forwardMessageTitle => 'Přeposlat zprávu';

  @override
  String get forwardSearchHint => 'Hledat kanály nebo přímé zprávy';

  @override
  String get forwardDirectMessagesSection => 'Přímé zprávy';

  @override
  String get forwardCommentHint => 'Přidat komentář (volitelné)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Odeslat ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nebyly nalezeny žádné kanály';

  @override
  String get forwardSuccessToast => 'Zpráva přeposlána';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentáře nejsou k dispozici, protože vybraný kanál má povolený režim zpomalení.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Čekání na vypršení pomalého režimu v jednom nebo více vybraných kanálech.';

  @override
  String get slowmodeRateLimitedTitle => 'Pomalý režim aktivní';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Pomalý režim je zapnutý – před odesláním další zprávy počkejte $duration.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Přímé nahrávání je během zpomaleného režimu zakázáno.';

  @override
  String get shareMediaTitle => 'Sdílet do';

  @override
  String get shareMediaMessageHint => 'Přidat volitelnou zprávu…';

  @override
  String get shareMediaSendButton => 'Odeslat';

  @override
  String get shareMediaSuccessToast => 'Média sdílena';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Sdíleno do $count cílů';
  }

  @override
  String get shareMediaFailedToast => 'Nepodařilo se sdílet média';

  @override
  String get forwardDestinationNoSendPermission =>
      'Zprávy sem nemůžete posílat';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Odkazy sem nemůžete vkládat';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Soubory sem nemůžete nahrávat';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'V této komunitě je odesílání zpráv zakázáno';

  @override
  String get forwardDestinationTimedOut =>
      'V této komunitě máte pozastavenou komunikaci';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Režim zpomalení – počkejte $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopírovat zprávu';

  @override
  String get chatMessageCopyEmbedText => 'Zkopírovat text vloženého obsahu';

  @override
  String get chatMessageTranslate => 'Přeložit';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Přeloženo z $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Zobrazit původní';

  @override
  String get chatMessageSeeTranslation => 'Zobrazit překlad';

  @override
  String get chatMessageTranslating => 'Překládá se…';

  @override
  String get chatMessageTranslateFailed =>
      'Nepodařilo se přeložit tuto zprávu.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Překlad není na tomto zařízení dostupný.';

  @override
  String get chatMessageSpeak => 'Přečíst zprávu nahlas';

  @override
  String get chatMessageStopSpeaking => 'Zastavit předčítání';

  @override
  String get chatMessagePin => 'Připnout zprávu';

  @override
  String get chatMessageUnpin => 'Odepnout zprávu';

  @override
  String get chatMessageUnpinIt => 'Odepnout';

  @override
  String get chatMessageBookmark => 'Uložit zprávu do záložek';

  @override
  String get chatMessageRemoveBookmark => 'Odebrat záložku';

  @override
  String get chatMessageMarkAsUnread => 'Označit jako nepřečtené';

  @override
  String get chatMessageCopyMessageLink => 'Kopírovat odkaz na zprávu';

  @override
  String get chatMessageOpenLink => 'Otevřít odkaz';

  @override
  String get chatMessageCopyLink => 'Kopírovat odkaz';

  @override
  String get chatMessageCopyMessageId => 'Kopírovat ID zprávy';

  @override
  String get chatMessageViewReactions => 'Zobrazit reakce';

  @override
  String get chatMessageRemoveAllReactions => 'Odebrat všechny reakce';

  @override
  String get chatMessageDebug => 'Ladit zprávu';

  @override
  String get messageAlertNote => 'Poznámka';

  @override
  String get messageAlertTip => 'Tip';

  @override
  String get messageAlertImportant => 'Důležité';

  @override
  String get messageAlertWarning => 'Upozornění';

  @override
  String get messageAlertCaution => 'Upozornění';

  @override
  String get chatMessageDebugSheetTitle => 'Ladit zprávu';

  @override
  String get chatMessageDebugCopyJson => 'Zkopírovat JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON zprávy zkopírován do schránky';

  @override
  String get chatReactionsSheetTitle => 'Reakce';

  @override
  String get chatReactionsSheetEmpty => 'Tímto emoji zatím nikdo nezareagoval.';

  @override
  String get chatReactionAddFailed => 'Nepodařilo se přidat reakci';

  @override
  String get chatReactionRemoveFailed => 'Nepodařilo se odebrat reakci';

  @override
  String get chatMessageReport => 'Nahlásit zprávu';

  @override
  String get reportFlowTitleMessage => 'Nahlásit zprávu';

  @override
  String get reportFlowTitleUserProfile => 'Nahlásit profil';

  @override
  String get reportFlowTitleCommunity => 'Nahlásit komunitu';

  @override
  String get reportFlowSummaryTitle => 'Zkontrolujte své nahlášení';

  @override
  String get reportFlowSummarySubtitle =>
      'Ujistěte se, že to před odesláním vypadá správně.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Nahlašujte jen to, o čem jste upřímně přesvědčeni, že porušuje pravidla. Zneužití nahlášení porušuje naše $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'pravidla komunity';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Nahlašujte jen to, o čem jste upřímně přesvědčeni, že porušuje pravidla, a prosím, neodesílejte stejné nahlášení dvakrát.';

  @override
  String get reportFlowSelectedMessage => 'Zpráva, kterou nahlašujete';

  @override
  String get reportFlowSelectedPerson => 'Osoba, kterou nahlašujete';

  @override
  String get reportFlowSelectedCommunity => 'Komunita, kterou nahlašujete';

  @override
  String get reportFlowReportCategory => 'Vaše odpovědi';

  @override
  String get reportFlowSubmit => 'Odeslat nahlášení';

  @override
  String get reportFlowBack => 'Zpět';

  @override
  String get reportFlowNext => 'Další';

  @override
  String get reportFlowDone => 'Hotovo';

  @override
  String get reportFlowThankYouTitle => 'Nahlášení odesláno';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Děkujeme, že jste na to upozornili';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Tým bezpečnosti $productName vaše nahlášení posoudí. Neprozradíme, že pochází od vás.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Vaše nahlášení posoudí správci této instance. Neprozradíme, že pochází od vás.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Děkujeme, že jste nám to oznámili. Samo o sobě to naše pravidla neporušuje, proto jsme neodeslali žádné nahlášení. Pokud to míří na někoho nebo obsahuje urážky, nahlaste to znovu a vyberte „Zneužívající nebo škodlivý obsah“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Děkujeme, že jste nám to oznámili. Samo o sobě to naše pravidla neporušuje, proto jsme neodeslali žádné nahlášení.';

  @override
  String get reportFlowMoreYouCanDo => 'Vaše možnosti';

  @override
  String reportFlowBlockName(String name) {
    return 'Blokovat uživatele $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Skryje zprávy od této osoby a zabrání jí posílat vám zprávy';

  @override
  String get reportFlowBlockButton => 'Blokovat';

  @override
  String get reportFlowBlockedButton => 'Blokováno';

  @override
  String get reportFlowUrgentBanner =>
      'Pokud je někdo v bezprostředním nebezpečí, nejprve kontaktujte místní záchranné složky.';

  @override
  String get reportFlowLoadFailed => 'Nepodařilo se načíst formulář nahlášení.';

  @override
  String get reportFlowTryAgain => 'Zkusit znovu';

  @override
  String get reportFlowOutdated =>
      'Formulář nahlášení se změnil. Začněte prosím znovu.';

  @override
  String get reportFlowAlreadyReported => 'Tuto zprávu jste již nahlásili.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Tento profil jste dnes již nahlásili.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Tuto komunitu jste již nahlásili.';

  @override
  String get reportFlowRateLimited =>
      'Odesíláte nahlášení příliš rychle. Zkuste to později.';

  @override
  String get reportFlowSubmitFailed =>
      'Nahlášení se nepodařilo odeslat. Zkuste to znovu.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Dokončete registraci účtu a ověřte svůj e-mail, abyste mohli odesílat nahlášení.';

  @override
  String get chatMessageSuppressEmbeds => 'Skrýt vložený obsah';

  @override
  String get chatMessageUnsuppressEmbeds => 'Zobrazit vložený obsah';

  @override
  String get chatMessageDelete => 'Smazat zprávu';

  @override
  String get chatMessageDeleteConfirmTitle => 'Smazat zprávu';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Opravdu chcete tuto zprávu smazat?';

  @override
  String get chatMessageDeleteAttachment => 'Smazat přílohu';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Opravdu chcete smazat tuto přílohu?';

  @override
  String get chatMessageEditAttachmentAltText => 'Upravit alternativní text';

  @override
  String get chatMessageMore => 'Více';

  @override
  String get chatEditingMessage => 'Úprava zprávy';

  @override
  String get chatReplyOriginalDeleted => 'Původní zpráva byla smazána';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Nepodařilo se načíst původní zprávu';

  @override
  String get chatReplyAttachedMedia => 'Zpráva obsahuje přiložená média';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zablokovaných zpráv',
      one: '1 zablokovaná zpráva',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potenciálně spamových zpráv',
      one: '1 potenciálně spamová zpráva',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Odpověď skryta, protože původní autor je zablokován.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Odpověď skryta, protože původní autor je označen jako spammer.';

  @override
  String get devMarkAsSpamLocally => 'Označit jako spam (jen pro mě)';

  @override
  String get devIgnoreSpamFlag => 'Ignorovat označení spamu';

  @override
  String get chatMessagesLoadError => 'Nepodařilo se načíst zprávy.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Zprávy se nepodařilo načíst';

  @override
  String get chatReplyMentionOverrideTitle => 'Ignorovat předvolbu zmínek?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname preferuje odpovědi s @zmínkou. Přesto odeslat bez zmínky?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname preferuje odpovědi bez @zmínky. Přesto odeslat se zmínkou?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignorovat předvolbu';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Kliknutím vypnete zmínku uživatele, kterému odpovídáte.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Kliknutím zapnete zmínku uživatele, kterému odpovídáte.';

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
      'Zmínit uživatele v odpovědi';

  @override
  String get chatReplyMentionOn => 'ZAP';

  @override
  String get chatReplyMentionOff => 'VYP';

  @override
  String chatReplyingTo(String authorName) {
    return 'Odpověď uživateli $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Přeposláno z $source';
  }

  @override
  String get chatForwardedLabel => 'Přeposláno';

  @override
  String get chatForwardedFromLabel => 'Přeposláno z';

  @override
  String get chatReplyCancel => 'Zrušit odpověď';

  @override
  String get chatEditMessageHint => 'Upravit zprávu';

  @override
  String get chatEditNoChanges => 'Žádné změny k uložení';

  @override
  String get chatEditFailed => 'Zprávu se nepodařilo aktualizovat';

  @override
  String get chatEditFailedEditAgain => 'Upravit znovu';

  @override
  String get chatChannelNotReady =>
      'Tento kanál ještě není připraven. Zkuste to za chvíli znovu.';

  @override
  String get chatMessageEdited => '(upraveno)';

  @override
  String get chatMessageSilent => 'Toto byla @silent zpráva.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Dnes v $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Včera v $time';
  }

  @override
  String get mediaViewerImagePreview => 'Náhled obrázku';

  @override
  String get mediaViewerClose => 'Zavřít prohlížeč médií';

  @override
  String get mediaViewerOpenInBrowser => 'Otevřít v prohlížeči';

  @override
  String get mediaViewerOptions => 'Možnosti médií';

  @override
  String get mediaViewerCopyLink => 'Kopírovat odkaz';

  @override
  String get mediaViewerForward => 'Přeposlat';

  @override
  String get mediaViewerZoomIn => 'Přiblížit';

  @override
  String get mediaViewerZoomOut => 'Oddálit';

  @override
  String get mediaViewerPreviousAttachment => 'Předchozí příloha';

  @override
  String get mediaViewerNextAttachment => 'Další příloha';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Příloha $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Zavřít';

  @override
  String get videoPlayerPlay => 'Přehrát';

  @override
  String get videoPlayerPause => 'Pozastavit';

  @override
  String get videoPlayerVolume => 'Hlasitost';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Rychlost přehrávání $speed×';
  }

  @override
  String get videoPlayerFullScreen => 'Celá obrazovka';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Přepnout ovládací prvky videa';

  @override
  String get chatAttachmentVideoMute => 'Ztlumit video';

  @override
  String get chatAttachmentVideoUnmute => 'Zrušit ztlumení videa';

  @override
  String get chatAttachmentVideoPlay => 'Přehrát video';

  @override
  String get chatAttachmentVideoPause => 'Pozastavit video';

  @override
  String get chatAttachmentVideoProgress => 'Průběh videa';

  @override
  String get chatVideoPlaybackFailed => 'Toto video se nepodařilo přehrát.';

  @override
  String get chatImageCouldNotLoad => 'Nepodařilo se načíst tento obrázek.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Upozornit uživatele s touto rolí, kteří mají oprávnění zobrazit tento kanál.';

  @override
  String get composerAutocompleteSuggestions => 'Návrhy';

  @override
  String get composerAutocompleteCommandsHeading => 'Příkazy';

  @override
  String get composerAutocompleteChoicesHeading => 'Volby';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Volitelné argumenty';

  @override
  String get composerAutocompleteStickersHeading => 'Samolepky';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIFy';

  @override
  String get composerAutocompleteNoGifs => 'Nebyly nalezeny žádné GIFy';

  @override
  String get composerCommandShrugDescription =>
      'Připojí ¯\\_(ツ)_/¯ k vaší zprávě.';

  @override
  String get composerCommandTableflipDescription =>
      'Připojí (╯°□°)╯︵ ┻━┻ k vaší zprávě.';

  @override
  String get composerCommandUnflipDescription =>
      'Připojí ┬─┬ ノ( ゜-゜ノ) k vaší zprávě.';

  @override
  String get composerCommandMeDescription =>
      'Odeslat zprávu popisující akci (zobrazí se kurzívou).';

  @override
  String get composerCommandSpoilerDescription =>
      'Odeslat zprávu se spoilerem (zabalí do značek spoileru).';

  @override
  String get composerCommandTtsDescription =>
      'Odeslat zprávu s převodem textu na řeč.';

  @override
  String get composerCommandNickDescription =>
      'Měnit svou přezdívku v této komunitě.';

  @override
  String get composerCommandKickDescription => 'Vyhodit člena z této komunity.';

  @override
  String get composerCommandBanDescription => 'Zabanovat člena této komunity.';

  @override
  String get composerCommandMsgDescription =>
      'Poslat soukromou zprávu uživateli.';

  @override
  String get composerCommandSavedDescription =>
      'Odeslat uloženou položku médií.';

  @override
  String get composerCommandStickerDescription => 'Odeslat samolepku.';

  @override
  String get composerCommandGifDescription => 'Vyhledejte a odešlete GIF.';

  @override
  String get composerCommandMemberOption => 'Cílový člen.';

  @override
  String get composerCommandReasonOption => 'Důvod (volitelné).';

  @override
  String get composerCommandMessageOption => 'Zpráva k odeslání.';

  @override
  String get composerCommandQueryOption => 'Co hledat.';

  @override
  String get composerCommandNicknameOption =>
      'Vaše nová přezdívka. Chcete-li ji zrušit, nechte pole prázdné.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Kolik z nedávné historie zpráv člena chcete smazat.';

  @override
  String get composerCommandDeleteMessagesNone => 'Žádné nemazat';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Předchozích $count dní';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Posledních 24 hodin';

  @override
  String get composerCommandOptionRequired =>
      'Tato možnost je povinná. Zadejte prosím hodnotu.';

  @override
  String get composerCommandClear => 'Vymazat příkaz';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Změnili jste si přezdívku v této komunitě z **$previousNickname** na **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Neznámý uživatel';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nepodařilo se odeslat zprávu uživateli **$username**. Možná má zakázané přímé zprávy nebo jste byl zablokován.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count další';
  }

  @override
  String get addGuildModalTitle => 'Přidat komunitu';

  @override
  String get addGuildModalLandingDescription =>
      'Vytvořit novou komunitu nebo se připojit k existující.';

  @override
  String get addGuildCreateCommunity => 'Vytvořit komunitu';

  @override
  String get addGuildJoinCommunity => 'Připojit se ke komunitě';

  @override
  String get addGuildImportDiscordTemplate => 'Importovat šablonu Discordu';

  @override
  String get addGuildJoinTitle => 'Připojit se ke komunitě';

  @override
  String get addGuildJoinDescription =>
      'Zadejte odkaz na pozvánku pro připojení ke komunitě.';

  @override
  String get addGuildInviteLinkLabel => 'Odkaz na pozvánku';

  @override
  String get addGuildJoinSubmit => 'Připojit se ke komunitě';

  @override
  String get addGuildInviteInvalid =>
      'Tato pozvánka je neplatná nebo vypršela.';

  @override
  String get addGuildCreateTitle => 'Vytvořit komunitu';

  @override
  String get addGuildCreateDescription =>
      'Vytvořte komunitu pro sebe a své přátele, kde si můžete povídat.';

  @override
  String get addGuildCreateNameLabel => 'Název komunity';

  @override
  String get addGuildCreateSubmit => 'Vytvořit komunitu';

  @override
  String get addGuildCreateFailed =>
      'Nepodařilo se vytvořit komunitu. Zkuste to prosím znovu.';

  @override
  String get addGuildCreateClaimTitle => 'Dokončit registraci účtu';

  @override
  String get addGuildCreateClaimDescription =>
      'Než budete moci vytvořit komunitu, musíte dokončit registraci svého účtu.';

  @override
  String get addGuildCreateVerifyTitle => 'Ověřte svůj e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Než budete moct vytvořit komunitu, musíte si ověřit e-mailovou adresu.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animované ikony nejsou podporovány při vytváření nové komunity. Použijte statický obrázek.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Vytvořením komunity souhlasíte s dodržováním a prosazováním našich ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Pokyny pro komunitu $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Tato instance je jediná komunita, takže nelze vytvářet další komunity.';

  @override
  String get addGuildCreateChangeIcon => 'Změnit ikonu';

  @override
  String get addGuildCreateIconLabel => 'Ikona komunity';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max 10 MB. Doporučeno: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Vložte URL šablony Discordu a importujte její strukturu do nové komunity.';

  @override
  String get addGuildImportUrlLabel => 'Adresa URL šablony';

  @override
  String get addGuildImportUrlInvalid =>
      'Zadejte platnou adresu URL šablony Discordu nebo kód.';

  @override
  String get addGuildImportFetchFailed =>
      'Nepodařilo se načíst šablonu komunity. Šablona nemusí existovat nebo je externí služba nedostupná.';

  @override
  String get addGuildImportInvalidResponse =>
      'Toto nevypadá jako platná odpověď šablony.';

  @override
  String get addGuildImportTemplateLabel => 'Šablona';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount textových, $voiceChannelCount hlasových, $categoryCount kategorií, $roleCount rolí';
  }

  @override
  String get addGuildImportRemoveIcon => 'Odebrat ikonu';

  @override
  String get addGuildImportTemplateInvalid =>
      'Data šablony komunity je neplatná nebo poškozená.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Odebrat všechny reakce';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Opravdu chcete odebrat všechny reakce z této zprávy?';

  @override
  String get chatMessagePinConfirm => 'Připnout';

  @override
  String get chatMessagePinConfirmDescription =>
      'Připnout tuto zprávu do kanálu, aby ji všichni viděli.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Odepnout zprávu';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Poslat tento připnutý příspěvek zpět v čase?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username připnul $messageLink do tohoto kanálu. Viz $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'zprávu';

  @override
  String get systemPinMessageAllPinsLink => 'všechny připnuté zprávy';

  @override
  String get channelPinsEmptyTitle => 'Žádné připnuté zprávy';

  @override
  String get channelPinsEmptyDescription => 'Připnuté zprávy se zobrazí zde.';

  @override
  String get channelDetailsFallbackTitle => 'Podrobnosti';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Skupinová zpráva · $count členů';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Zavřít konverzaci s $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Opustit $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Nastavení kanálu';

  @override
  String get channelDetailsGroupSettingsTitle => 'Nastavení skupiny';

  @override
  String get channelDetailsDmSettingsTitle => 'Nastavení přímých zpráv';

  @override
  String get channelDetailsInvitePeople => 'Pozvat lidi';

  @override
  String get channelDetailsCopyLink => 'Kopírovat odkaz';

  @override
  String get channelMenuCopyChannelLink => 'Kopírovat odkaz na kanál';

  @override
  String get channelMenuCopyRedirectLink => 'Zkopírovat odkaz přesměrování';

  @override
  String get channelDetailsAddFriendsToGroup => 'Přidat přátele do skupiny';

  @override
  String get channelDetailsGroupInvites => 'Pozvánky do skupiny';

  @override
  String get channelDetailsEditChannel => 'Upravit kanál';

  @override
  String get channelDetailsDeleteChannel => 'Smazat kanál';

  @override
  String get channelSettingsEditCategory => 'Upravit kategorii';

  @override
  String get channelSettingsTabOverview => 'Přehled';

  @override
  String get channelSettingsTabPermissions => 'Oprávnění';

  @override
  String get channelSettingsTabInvites => 'Pozvánky';

  @override
  String get channelSettingsTabWebhooks => 'Webhooky';

  @override
  String get channelSettingsDeleteChannel => 'Smazat kanál';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Opravdu chcete smazat kanál $channelName? Tuto akci nelze vrátit zpět.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Opravdu chcete smazat $categoryName? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Smazat kategorii';

  @override
  String get channelSettingsChannelUpdated => 'Kanál aktualizován';

  @override
  String get channelSettingsChannelName => 'Název kanálu';

  @override
  String get channelSettingsCategoryName => 'Název kategorie';

  @override
  String get channelSettingsMyCategory => 'Moje kategorie';

  @override
  String get categoryExpandCategory => 'Rozbalit kategorii';

  @override
  String get categoryCollapseCategory => 'Sbalit kategorii';

  @override
  String get categoryExpandAllCategories => 'Rozbalit všechny kategorie';

  @override
  String get categoryCollapseAllCategories => 'Sbalit všechny kategorie';

  @override
  String get categoryMuteCategory => 'Ztlumit kategorii';

  @override
  String get categoryUnmuteCategory => 'Zrušit ztlumení kategorie';

  @override
  String get categoryCopyCategoryId => 'Kopírovat ID kategorie';

  @override
  String get categoryIdCopied => 'ID kategorie zkopírováno';

  @override
  String get channelSettingsChannelNamePlaceholder => 'obecné';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://priklad.cz';

  @override
  String get channelSettingsTopic => 'Téma';

  @override
  String get channelSettingsTopicPlaceholder => 'Přidat téma k tomuto kanálu';

  @override
  String get channelSettingsInsertEmoji => 'Vložit emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Téma kanálu je příliš dlouhé.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Zkraťte téma a zkuste to znovu.';

  @override
  String get channelSettingsSlowmode => 'Pomalý režim';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Čas mezi zprávami. „$bypassSlowmodePermissionLabel“ jej může obejít.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Vypnuto';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minut';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours hodin';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour hodina';
  }

  @override
  String get channelSettingsVoiceQuality => 'Kvalita hlasu';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Vyšší datový tok = lepší kvalita a vyšší využití šířky pásma.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limit účastníků';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maximální počet členů, kteří se mohou připojit najednou. 0 znamená neomezeně.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count účastníků',
      one: '1 účastník',
      zero: '∞ Bez omezení',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limit připojení';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maximální počet aktivních připojení, které může mít jeden člen v tomto kanálu.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count připojení',
      one: '1 připojení',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Hlasový region';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Vyberte hlasovou oblast pro tento kanál. Automatická použije nejbližší oblast.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automaticky';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nepodařilo se načíst hlasové regiony';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Zkuste to znovu za chvíli.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Přepsat nastavení úrovně $scopeLevel pro tento kanál. Obsah pro dospělé se zobrazí za bránou před vstupem.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Dědit';

  @override
  String get channelSettingsMatureContentOn => 'Zapnuto';

  @override
  String get channelSettingsMatureContentOff => 'Vypnuto';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Označí tento kanál jako obsah pro dospělé.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Ponechat tento kanál bez omezení pro obsah pro dospělé.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Zděděno z $inheritedSourceLabel: zapnuto';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Vypnuto z $inheritedSourceLabel';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Komunita';

  @override
  String get channelSettingsContentWarningToggle =>
      'Zobrazit v tomto kanálu upozornění na obsah';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Zapne výzvu k souhlasu před vstupem do tohoto kanálu.';

  @override
  String get channelSettingsContentWarningText => 'Vlastní text upozornění';

  @override
  String get channelSettingsContentWarningDefault => 'Obsahuje citlivý obsah.';

  @override
  String get channelSettingsUnknownRole => 'Neznámá role';

  @override
  String get channelSettingsUnknownUser => 'Neznámý uživatel';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Vlastní oprávnění přístupu';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Upravit přístup pro $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Zpět na vlastní oprávnění';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Nastavit základní přístup pro tento kanál';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Nastavit vlastní oprávnění pro tuto roli';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Nastavit vlastní oprávnění pro tohoto člena';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Hledat oprávnění…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Přístup k kanálu aktualizován';

  @override
  String get channelSettingsPermissionsTitle => 'Správa přístupu';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Tento kanál je synchronizován s nadřazenou kategorií ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Tento kanál není synchronizován s nadřazenou kategorií ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchronizovat s kategorií';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanál synchronizován s nadřazenou kategorií';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Přidat vlastní oprávnění';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Hledat role nebo členy…';

  @override
  String get channelSettingsDeleteInvite => 'Smazat pozvánku';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Smazat tuto pozvánku? Nelze vrátit zpět.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopírovat kód pozvánky';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopírovat URL pozvánky';

  @override
  String get channelSettingsWebhookCreated => 'Webhook vytvořen';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Nepodařilo se vytvořit webhook';

  @override
  String get channelSettingsCreateWebhook => 'Vytvořit webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Spravujte odkazy na pozvánky pro tento kanál.';

  @override
  String get channelSettingsInvitesCreate => 'Vytvořit pozvánku';

  @override
  String get channelSettingsInvitesEmpty => 'Žádné odkazy na pozvánky';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Tento kanál zatím nemá žádné odkazy k pozvání. Vytvořte jeden a pozvěte lidi do tohoto kanálu.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Při načítání odkazů na pozvánky pro tento kanál došlo k chybě. Zkuste to znovu.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Spravovat příchozí webhooky, které mohou posílat zprávy do tohoto kanálu.';

  @override
  String get channelSettingsWebhooksEmpty => 'Žádné webhooky';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Pro tento kanál nejsou nakonfigurovány žádné webhooky. Vytvořte webhook, abyste externím aplikacím umožnili zveřejňovat zprávy.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Tento kanál nepodporuje webhooky.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'K zobrazení a úpravě webhooků pro tento kanál potřebujete oprávnění „$permission“.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nepodařilo se načíst webhooky';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Při načítání webhooků pro tento kanál došlo k chybě. Zkuste to znovu.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Vytvořil $creator dne $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Nahrát obrázek';

  @override
  String get channelSettingsWebhooksRemove => 'Odebrat';

  @override
  String get channelSettingsWebhooksName => 'Název';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Název webhooku';

  @override
  String get channelSettingsWebhooksChannel => 'Kanál';

  @override
  String get channelSettingsWebhooksUrl => 'Adresa URL webhooku';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopírovat URL webhooku';

  @override
  String get channelSettingsWebhooksDelete => 'Smazat webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nepodařilo se smazat tento webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Smazat tento webhook? Nelze vrátit zpět.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Zkuste to znovu za chvíli.';

  @override
  String get channelMenuOpenChat => 'Otevřít chat';

  @override
  String get channelMenuDuplicateChannel => 'Duplikovat kanál';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Nový kanál převezme oprávnění z kanálu $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Nový hlasový kanál převezme oprávnění, limit uživatelů a datový tok z kanálu $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Přesunout do kategorie';

  @override
  String get channelMenuNoCategory => 'Bez kategorie';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorie plná';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Tato kategorie již obsahuje maximální počet $maxChannelsPerCategory kanálů.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Resetovat stav souhlasu s obsahem pro dospělé';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Smazat vaše zprávy v tomto kanále?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Tímto trvale smažete všechny zprávy, které jste kdy odeslali v tomto kanálu. Tuto akci nelze vrátit zpět.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Smazat mé zprávy';

  @override
  String get channelMenuDeletedYourMessages => 'Smazali jste své zprávy';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Zprávy se nepodařilo smazat';

  @override
  String get channelDetailsSystemMessage => 'Systémová zpráva';

  @override
  String get channelDetailsTextChannel => 'Textový kanál';

  @override
  String get channelDetailsVoiceChannel => 'Hlasový kanál';

  @override
  String get channelDetailsCategory => 'Kategorie';

  @override
  String get channelDetailsLinkChannel => 'Propojit kanál';

  @override
  String get channelDetailsGenericChannel => 'Kanál';

  @override
  String get channelDetailsMutedConversation => 'Ztlumený chat';

  @override
  String get channelDetailsUnmutedConversation => 'Zrušeno ztišení konverzace';

  @override
  String get channelDetailsMutedChannel => 'Kanál ztlumen';

  @override
  String get channelDetailsUnmutedChannel => 'Kanál byl zrušen';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Nastavení oznámení aktualizováno';

  @override
  String get channelDetailsTabMembers => 'Členové';

  @override
  String get channelDetailsTabPins => 'Připnuté zprávy';

  @override
  String get channelDetailsActionMute => 'Ztlumit';

  @override
  String get channelDetailsActionUnmute => 'Zrušit ztlumení';

  @override
  String get channelDetailsActionSearch => 'Hledat';

  @override
  String get channelDetailsActionMore => 'Více';

  @override
  String get channelDetailsMembersEmptyTitle => 'Žádní členové k zobrazení';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Členové se zde zobrazí po načtení dat komunity.';

  @override
  String get memberListPermissionDeniedTitle => 'Členy nelze zobrazit';

  @override
  String get memberListPermissionDeniedBody =>
      'V této komunitě nemůžete zobrazit členy tohoto kanálu';

  @override
  String get memberListUnavailableTitle => 'Seznam členů není k dispozici';

  @override
  String get memberListUnavailableBody =>
      'Seznamy členů jsou v této komunitě dočasně nedostupné';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Nepodařilo se načíst připnuté zprávy';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Členové s oprávněním „Připnout zprávy“ mohou připnout zprávy, které uvidí všichni.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Zprávy v tomto chatu si můžete připnout, aby je viděli všichni.';

  @override
  String get channelDetailsPinsEndReached => 'Dostali jste se na konec';

  @override
  String get channelHeaderPinnedMessages => 'Připnuté zprávy';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Připnuté zprávy, nepřečtené';

  @override
  String get channelHeaderMemberList => 'Seznam členů';

  @override
  String get channelHeaderInbox => 'Doručené';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Nastavení oznámení, ztlumeno';

  @override
  String get channelHeaderOpenDetails => 'Otevřít podrobnosti kanálu';

  @override
  String get channelDetailsSearchTitle => 'Hledat';

  @override
  String get channelDetailsSearchHint => 'Hledat zprávy';

  @override
  String get channelDetailsSearchFilterFrom => 'Od';

  @override
  String get channelDetailsSearchFilterHas => 'Má';

  @override
  String get channelDetailsSearchFilterIn => 'V';

  @override
  String get channelDetailsSearchFilterMentions => 'Zmínky';

  @override
  String get channelDetailsSearchFilterMore => 'Více';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktivní';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanálů';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count uživatelů';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Uživatel';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtrovat podle kanálu';

  @override
  String get channelDetailsSearchChannelsHint => 'Hledat kanály';

  @override
  String get channelDetailsSearchChannelsEmpty =>
      'Nebyly nalezeny žádné kanály';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Připnuté';

  @override
  String get channelDetailsSearchPinnedTrue => 'Pouze připnuté';

  @override
  String get channelDetailsSearchPinnedFalse => 'Kromě připnutých';

  @override
  String get channelDetailsSearchClearFilter => 'Vymazat';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Typ autora';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Datum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Režim data';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Vyberte datum';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Odkaz na doménu';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Název souboru obsahuje';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Přípona souboru';

  @override
  String get channelDetailsSearchContentPoll => 'Anketa';

  @override
  String get channelDetailsSearchContentPollDescription => 'Zprávy s anketou';

  @override
  String get channelDetailsSearchContentForward => 'Přeposlat';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Přeposlané zprávy';

  @override
  String get channelDetailsSearchFilterSort => 'Seřadit';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtry vyhledávání';

  @override
  String get channelHeaderSearchRecentTitle => 'Nedávná hledání';

  @override
  String get channelHeaderSearchUsersTitle => 'Uživatelé';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanály';

  @override
  String get channelHeaderSearchValuesTitle => 'Hodnoty';

  @override
  String get channelHeaderSearchDatesTitle => 'Datumy';

  @override
  String get channelHeaderSearchDefaultBadge => 'Výchozí';

  @override
  String get channelHeaderSearchClearHistory => 'Vymazat';

  @override
  String get channelSearchRemoveRecent => 'Odebrat z nedávných hledání';

  @override
  String get channelSearchFiltersButton => 'Filtry';

  @override
  String get channelSearchFilterMenuTitle => 'Filtrovat výsledky';

  @override
  String get channelSearchFilterFromLabel => 'Od konkrétní osoby';

  @override
  String get channelSearchFilterMentionsLabel => 'Zmiňuje konkrétní osobu';

  @override
  String get channelSearchFilterHasLabel =>
      'Obsahuje odkaz, soubor nebo vložený obsah';

  @override
  String get channelSearchFilterInLabel => 'V konkrétním kanálu';

  @override
  String get channelSearchFilterDuringLabel => 'Odesláno v určitý den';

  @override
  String get channelSearchFilterBeforeLabel => 'Odesláno před datem';

  @override
  String get channelSearchFilterAfterLabel => 'Odesláno po datu';

  @override
  String get channelSearchFilterPinnedLabel => 'Připnuté nebo nepřipnuté';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Podle typu autora';

  @override
  String get channelSearchDateToday => 'Dnes';

  @override
  String get channelSearchDateYesterday => 'Včera';

  @override
  String get channelSearchTabMessages => 'Zprávy';

  @override
  String get channelSearchTabImages => 'Obrázky';

  @override
  String get channelSearchTabPins => 'Připnuté zprávy';

  @override
  String get channelSearchTabLinks => 'Odkazy';

  @override
  String get channelSearchTabFiles => 'Soubory';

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
  String get channelHeaderSearchFilterDescFrom => 'uživatel';

  @override
  String get channelHeaderSearchFilterDescMentions => 'uživatel';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'odkaz, vložené, obrázek, video, zvuk, soubor, samolepka, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'datum nebo rozmezí dat';

  @override
  String get channelHeaderSearchFilterDescOn => 'datum nebo rozmezí dat';

  @override
  String get channelHeaderSearchFilterDescDuring => 'datum nebo rozmezí dat';

  @override
  String get channelHeaderSearchFilterDescAfter => 'datum nebo rozmezí dat';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanál';

  @override
  String get channelHeaderSearchFilterDescPinned => 'pravda, nebo lež';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'uživatel, bot nebo webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'hostname, např. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'část názvu souboru přílohy';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'přípona souboru, např. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'časové razítko nebo relevance';

  @override
  String get channelHeaderSearchFilterDescOrder => 'vzestupně nebo sestupně';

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
      other: '$countString výsledků',
      one: '1 výsledek',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtrovat podle uživatele';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtrovat podle obsahu';

  @override
  String get channelDetailsSearchSortBy => 'Seřadit výsledky podle';

  @override
  String get channelDetailsSearchIn => 'Hledat v';

  @override
  String get channelDetailsSearchEmptyTitle => 'Hledat v této konverzaci';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Zadejte text, autora nebo filtr obsahu a najděte zprávy.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Zprávy se indexují';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Zkuste to brzy znovu, až se dokončí indexování tohoto rozsahu pro vyhledávání.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Žádné výsledky';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Zkuste jiná vyhledávací slova nebo filtry.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Vy';

  @override
  String get channelDetailsSearchUsersHint => 'Hledat uživatele';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Zadejte text pro vyhledání členů';

  @override
  String get channelDetailsSearchUsersEmpty => 'Žádní uživatelé nenalezeni';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Žádní uživatelé k dispozici';

  @override
  String get channelDetailsDone => 'Hotovo';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Zobrazit zprávy, které obsahují:';

  @override
  String get channelDetailsRetry => 'Zkusit znovu';

  @override
  String get channelDetailsPinnedMessageTitle => 'Připnutá zpráva';

  @override
  String get channelDetailsSearchResultTitle => 'Výsledek hledání';

  @override
  String get channelDetailsJumpToMessage => 'Přejít na zprávu';

  @override
  String get channelDetailsUnpinMessage => 'Odepnout zprávu';

  @override
  String get channelDetailsCopyMessageLink => 'Kopírovat odkaz na zprávu';

  @override
  String get channelDetailsCopyMessageId => 'Kopírovat ID zprávy';

  @override
  String get channelDetailsMessageUnpinned => 'Zpráva odepnuta';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Aktuální komunita';

  @override
  String get channelDetailsSearchScopeCurrentDm =>
      'Aktuální soukromá konverzace';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Všechny komunity';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Pouze všechny soukromé konverzace';

  @override
  String get channelDetailsSearchScopeAllDms => 'Všechny soukromé konverzace';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Pouze otevřené soukromé konverzace';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Otevřené soukromé konverzace';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Všechny soukromé konverzace + komunity';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Otevřené soukromé konverzace + komunity';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Hledat jen v této komunitě';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Hledat jen v této soukromé konverzaci';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Ve všech komunitách, ve kterých se právě nacházíte';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Pouze ve všech soukromých konverzacích, kterých jste se kdy účastnili';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Ve všech soukromých konverzacích, kterých jste se kdy účastnili';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Ve všech otevřených přímých zprávách, které momentálně máte';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Ve všech otevřených přímých zprávách';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Ve všech přímých zprávách, ve kterých jste kdy byli + ve všech komunitách, ve kterých jste aktuálně';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Ve všech otevřených přímých zprávách + ve všech komunitách, ve kterých právě jste';

  @override
  String get channelDetailsSearchSortNewest => 'Nejnovější nahoře';

  @override
  String get channelDetailsSearchSortOldest => 'Nejstarší napřed';

  @override
  String get channelDetailsSearchSortRelevance => 'Nejrelevantnější';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Zobrazit nejnovější zprávy jako první';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Nejprve zobrazit nejstarší zprávy';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Nejdřív zobrazit nejrelevantnější zprávy';

  @override
  String get channelDetailsSearchContentImage => 'Nahrání obrázku';

  @override
  String get channelDetailsSearchContentVideo => 'Nahrání videa';

  @override
  String get channelDetailsSearchContentAudio => 'Nahrávání zvuku';

  @override
  String get channelDetailsSearchContentFile => 'Nahrání souboru';

  @override
  String get channelDetailsSearchContentLink => 'Odkaz';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Náhled odkazu nebo vložený obsah';

  @override
  String get channelDetailsSearchContentSticker => 'Samolepka';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Pouze nahrané obrázky';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Pouze nahraná videa';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Pouze nahrané zvukové soubory';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Jakákoli nahraná příloha';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Napsaná URL v textu zprávy';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Načtené náhledy a bohatý vložený obsah, bez nahraných souborů';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Samolepka připojená ke zprávě';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typů';
  }

  @override
  String get personalNotesTitle => 'Osobní poznámky';

  @override
  String get personalNotesSubtitle =>
      'Váš soukromý prostor pro myšlenky a připomenutí';

  @override
  String groupDmWelcome(String displayName) {
    return 'Vítejte v konverzaci s $displayName. Přidejte přátele a rozjeďte to.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Upravit skupinu';

  @override
  String get groupDmWelcomeAddFriends => 'Přidat přátele do skupiny';

  @override
  String get dmGroupInvites => 'Pozvánky';

  @override
  String get groupDmEditTitle => 'Upravit skupinu';

  @override
  String get groupDmGroupName => 'Název skupiny';

  @override
  String get groupDmMyGroup => 'Moje skupina';

  @override
  String get groupDmGroupNameMaxLength =>
      'Název skupiny nesmí přesáhnout 100 znaků';

  @override
  String get groupDmGroupIcon => 'Ikona skupiny';

  @override
  String get groupDmUploadIcon => 'Nahrát ikonu';

  @override
  String get groupDmChangeIcon => 'Změnit ikonu';

  @override
  String get groupDmRemoveIcon => 'Odebrat ikonu';

  @override
  String get groupDmUpdated => 'Skupina aktualizována';

  @override
  String get groupDmUpdateFailed =>
      'Nepodařilo se aktualizovat skupinu. Zkuste to znovu.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animované ikony nejsou podporovány. Použijte statický obrázek.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animované ikony nejsou podporovány';

  @override
  String get groupDmIconFileTooLargeTitle => 'Soubor ikony je příliš velký';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Soubor s ikonou je příliš velký. Vyberte soubor menší než $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nepodporovaný formát ikony';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nepodporovaný typ souboru.';

  @override
  String get groupDmInvalidImage => 'Neplatný obrázek';

  @override
  String get groupDmInvalidImageBody => 'Obrázek je neplatný. Zkuste jiný.';

  @override
  String get groupDmAddFriends => 'Přidat';

  @override
  String get groupDmOrSendInvite => 'nebo pošlete pozvánku příteli:';

  @override
  String get groupDmGenerateInviteLink => 'Vygenerovat odkaz na pozvánku';

  @override
  String get groupDmCreateInvite => 'Vytvořit';

  @override
  String get groupDmInviteExpires24Hours => 'Vaše pozvánka vyprší za 24 hodin';

  @override
  String get groupDmAddFriendFailed =>
      'Nepodařilo se přidat tohoto přítele do skupiny. Zkuste to prosím znovu.';

  @override
  String get groupDmGroupFull =>
      'Tato skupina je plná. Než přidáte další lidi, někoho odeberte.';

  @override
  String get groupDmRateLimited =>
      'Postupujete příliš rychle. Chvíli počkejte a zkuste to znovu.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nepodařilo se vygenerovat odkaz na pozvánku. Zkuste to prosím znovu.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nepodařilo se vytvořit odkaz k pozvání. Zkuste to prosím znovu.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nemáš oprávnění vytvořit pozvánku v tomto kanálu.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Tato komunita dosáhla limitu pozvánek.';

  @override
  String get groupDmCopyInviteFailed =>
      'Odkaz na pozvánku se nepodařilo zkopírovat';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Pozvánky může spravovat pouze vlastník skupiny.';

  @override
  String get groupDmNoInvitesCreated => 'Žádné pozvánky nebyly vytvořeny';

  @override
  String get groupDmLoadingInvites => 'Načítání pozvánek...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nepodařilo se načíst pozvánky. Zkuste to znovu.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Zrušit tuto pozvánku? Nelze vrátit zpět.';

  @override
  String get groupDmInviteRevoked => 'Pozvánka zrušena';

  @override
  String get groupDmRemoveFromGroup => 'Odebrat ze skupiny';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Odebrat uživatele $userName ze skupiny?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Odebrat';

  @override
  String get groupDmRemovedFromGroup => 'Odebrán(a) ze skupiny';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName je stále ve skupině. Zkuste to za chvíli znovu.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Vytvořil $name. Vyprší za $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Toto je začátek $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Napište si zprávu';

  @override
  String channelComposerHint(String channelName) {
    return 'Napsat do #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Napsat @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Napsat do $groupName';
  }

  @override
  String get groupDmComposerHint => 'Skupina zpráv';

  @override
  String get composerHint => 'Zpráva';

  @override
  String get composerOpenExpressionPicker => 'Otevřít výběr emotikonů';

  @override
  String get composerShowKeyboard => 'Zobrazit klávesnici';

  @override
  String get composerCloseAttachmentPanel => 'Zavřít výběr příloh';

  @override
  String get composerSendMessage => 'Odeslat zprávu';

  @override
  String get chatAttachmentPanelPhotos => 'Fotky';

  @override
  String get chatAttachmentPanelFiles => 'Soubory';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Potřebujeme přístup k fotkám';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Povolit přístup k fotkám, abyste si mohli prohlížet a připojovat nedávné fotky a videa.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Otevřít nastavení';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Zobrazují se zde jen fotky a videa, které jste se rozhodli sdílet.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Spravovat';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', odesílá se';

  @override
  String get messageAccessibilityFailedSuffix => ', odeslání selhalo';

  @override
  String get messageAccessibilityAttachmentSummary => 'příloha';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count příloh';
  }

  @override
  String get messageAccessibilityImageSummary => 'obrázek';

  @override
  String get messageAccessibilityVideoSummary => 'video';

  @override
  String get messageAccessibilityAudioSummary => 'zvukový soubor';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'nálepka $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'soubor $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'příloha se spoilerem';

  @override
  String get messageAccessibilityEmbedSummary => 'vložené médium';

  @override
  String get messageAccessibilityEmptySummary => 'zpráva';

  @override
  String get personalNotesPrivateSpace => 'Váš soukromý prostor';

  @override
  String get purgePersonalNotes => 'Vymazat osobní poznámky';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Tímto trvale smažete každou zprávu a přílohu ve svých osobních poznámkách. Tuto akci nelze vzít zpět.';

  @override
  String get purgePersonalNotesConfirmButton => 'Vyčistit';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Smazáno $count zpráv z osobních poznámek';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Osobní poznámky už byly prázdné';

  @override
  String get purgePersonalNotesFailed =>
      'Osobní poznámky se nepodařilo vymazat';

  @override
  String get userSettingsGroupYourAccount => 'Váš účet';

  @override
  String get userSettingsGroupBilling => 'Platby';

  @override
  String get userSettingsGroupApplication => 'Aplikace';

  @override
  String get userSettingsGroupDeveloper => 'Vývojář';

  @override
  String get userSettingsGroupStaffOnly => 'Pouze pro tým';

  @override
  String get userSettingsSearchPlaceholder => 'Hledat nastavení...';

  @override
  String get userSettingsSearchClear => 'Vymazat hledání';

  @override
  String get userSettingsSearchNoResults => 'Nenalezena žádná nastavení';

  @override
  String get userSettingsCopyLinkToSection => 'Kopírovat odkaz na sekci';

  @override
  String get userSettingsCopyLinkToPage => 'Kopírovat odkaz na stránku';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Stránka $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Zabezpečení a přihlášení';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Dárky';

  @override
  String get giftSettingsClaimAccountTitle => 'Dokončit registraci účtu';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Uplatněte svůj účet k získání nebo správě dárkových kódů Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Uplatnit dárek';

  @override
  String get giftSettingsRedeemDescription =>
      'Zadejte dárkový kód pro uplatnění Plutonium pro váš účet.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Zadejte dárkový kód…';

  @override
  String get giftSettingsRedeemButton => 'Uplatnit';

  @override
  String get giftSettingsRedeemSuccess =>
      'Dárek byl úspěšně uplatněn. Užijte si Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Zakoupené dárky';

  @override
  String get giftSettingsPurchasedDescription =>
      'Spravujte své zakoupené dárkové kódy Plutonium. Sdílejte URL dárku s někým výjimečným nebo si jej uplatněte sami!';

  @override
  String get giftSettingsEmptyTitle => 'Zatím žádné dárky';

  @override
  String get giftSettingsEmptyDescription =>
      'Kupte dárek Plutonium v kartě Plutonium a sdílejte ho s přáteli.';

  @override
  String get giftSettingsGoToPlutonium => 'Přejít na Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nepodařilo se načíst inventář dárků';

  @override
  String get giftSettingsLoadFailedDescription => 'Zkuste to prosím později.';

  @override
  String get giftSettingsTryAgain => 'Zkusit znovu';

  @override
  String get giftSettingsGiftUrl => 'Odkaz na dárek';

  @override
  String get giftSettingsCopy => 'Kopírovat';

  @override
  String get giftSettingsCopied => 'Zkopírováno';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Zakoupeno $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Vyzvednuto $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Vykoupil/a $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Tento dárek byl uplatněn';

  @override
  String get giftSettingsRedeemForYourself => 'Uplatnit pro sebe';

  @override
  String get giftSettingsShareWithFriend => 'Sdílet s přítelem';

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
  String get premiumMonthly => 'Měsíčně';

  @override
  String get premiumYearly => 'Ročně';

  @override
  String get premiumBuyGift => 'Koupit dárek';

  @override
  String get premiumScrollPrompt =>
      'Přejděte dolů a zobrazte všechny výhody zahrnuté v Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Zdarma vs Plutonium';

  @override
  String get premiumFreeColumn => 'Zdarma';

  @override
  String get premiumGiftBannerOne => 'Čeká na vás nový dárkový kód!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Čeká na vás $count nových dárkových kódů!';
  }

  @override
  String get premiumViewGifts => 'Zobrazit dárky';

  @override
  String get premiumReadyToUpgrade => 'Chcete upgradovat?';

  @override
  String get premiumReadyToBuyGift => 'Chcete koupit dárek?';

  @override
  String get premiumManageSubscription => 'Spravovat předplatné';

  @override
  String get premiumRedeemGiftCode => 'Uplatnit dárkový kód';

  @override
  String get premiumGiftBadge => 'Dárek';

  @override
  String get premiumCancelSubscriptionTitle => 'Zrušit předplatné?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Výhody si ponecháte do data příštího obnovení. Poté máte dodatečnou lhůtu 3 dnů na obnovení předplatného a zachování jeho historie.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Zrušit předplatné';

  @override
  String get premiumPurchaseHistoryTitle => 'Historie nákupů';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Vaše nedávné faktury. Pokud chcete změnit způsob platby pro své předplatné, přidejte nebo vyberte jeden v platebním portálu a nastavte jej jako výchozí.';

  @override
  String get premiumManagePaymentMethods => 'Spravovat platební metody';

  @override
  String get premiumSelfServeRefundButton => 'Vrátit poslední nákup';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Zakoupením souhlasíte s <terms>Podmínkami služby</terms> a <privacy>Zásadami ochrany osobních údajů</privacy>.',
      'terms': 'Zakoupením souhlasíte s <terms>Podmínkami služby</terms>.',
      'other':
          'Zakoupením souhlasíte s <privacy>Zásadami ochrany osobních údajů</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Zakoupením jste souhlasili s <terms>Podmínkami služby</terms> a <privacy>Zásadami ochrany osobních údajů</privacy>.',
      'terms': 'Zakoupením jste souhlasili s <terms>Podmínkami služby</terms>.',
      'other':
          'Zakoupením jste souhlasili s <privacy>Zásadami ochrany osobních údajů</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Podmínky služby</terms> a <privacy>Zásady ochrany osobních údajů</privacy>',
      'terms': '<terms>Podmínky služby</terms>',
      'other': '<privacy>Zásady ochrany osobních údajů</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktivní do $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Ruší se';

  @override
  String premiumCancelsOn(String date) {
    return 'Zruší se k $date. Výhody zůstanou aktivní do té doby.';
  }

  @override
  String get premiumReactivateSubscription => 'Znovu aktivovat';

  @override
  String premiumGiftedUntil(String date) {
    return 'Darováno do $date. Automaticky se neobnovuje.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Čas vašeho dárku vypršel. Přihlaste se k odběru a zachovejte si Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Budeme vám účtovat ihned. Zbývající čas z dárku se přidá po placeném období, takže o nic nepřijdete.';

  @override
  String get premiumComparisonFeatureColumn => 'Funkce';

  @override
  String get premiumDisclaimerRefund =>
      'Samoobslužné vrácení peněz je k dispozici do 3 dnů od platby, jednou za 30 dní. Vrácením peněz za předplatné dojde k jeho zrušení. Kupující z EU/EHP se při placení vzdávají 14denního práva na odstoupení od smlouvy, aby získali okamžitý přístup k obsahu. Místo zpětného zúčtování použijte tlačítko pro vrácení peněz v aplikaci. Zpětné zúčtování může trvale omezit váš účet. Platby bezpečně zpracovává Stripe. Nikdy nevidíme celé číslo vaší karty.';

  @override
  String get premiumTermsOfService => 'Podmínky služby';

  @override
  String get premiumPrivacyPolicy => 'Zásady ochrany osobních údajů';

  @override
  String get premiumCheckoutStartFailedTitle => 'Nepodařilo se spustit platbu';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Při zahájení platby se něco pokazilo. Zkuste to prosím za chvíli znovu.';

  @override
  String get premiumPlanUnavailable =>
      'Tento tarif není k dispozici. Kontaktujte podporu.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Tento tarif není k dispozici. Kontaktujte správce této instance.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Ceny v této verzi aplikace jsou o něco vyšší, protože $percent z každé platby jde na náklady na její distribuci.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Dokončit platbu';

  @override
  String get premiumCompletePaymentBody =>
      'Nyní budete přesměrováni na Stripe k dokončení platby. Po dokončení se vraťte do Fluxeru.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Zvolte způsob platby';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Zaplaťte pomocí Pix automático a povolte opakované platby přímo z vaší brazilské banky. Nebo zvolte platbu kartou a zadejte údaje o kreditní kartě na další obrazovce Stripe.';

  @override
  String get premiumUsePix => 'Použít Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Zaplaťte pomocí UPI a nastavte si v bance v Indii e-příkaz v souladu s předpisy RBI. Nebo si vyberte platbu kartou a zadejte údaje o kreditní kartě na další obrazovce Stripe.';

  @override
  String get premiumUseUpi => 'Použít UPI';

  @override
  String get premiumUseCard => 'Použít kartu';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Portál pro platby se nepodařilo otevřít';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Při otevírání portálu pro platby se něco pokazilo. Zkuste to prosím za chvíli znovu.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Už máte Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary už zahrnuje trvalý přístup, takže opakované předplatné není potřeba. Stále můžete kupovat dárky pro ostatní.';

  @override
  String get premiumExistingSubscriptionTitle => 'Předplatné už existuje';

  @override
  String get premiumExistingSubscriptionBody =>
      'Našli jsme existující předplatné Fluxer Plutonium pro tento účel. Spravujte ho v zabezpečeném platebním portálu pro aktualizaci platebních údajů nebo kontrolu stavu obnovení. Pokud jste právě zaplatili, počkejte minutu a znovu otevřete tuto stránku.';

  @override
  String get premiumPurchasesDisabledTitle => 'Nákupy nejsou k dispozici';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Nákupy jsou pro tento účet zakázány. Pokud se vám to nezdá, kontaktujte $supportEmail.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Nákupy jsou pro tento účet zakázány. Pokud se vám to nezdá, kontaktujte správce této instance.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Získejte svůj účet a kupte si Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Před nákupem Fluxer Plutonium si musíte ověřit svůj e-mail.';

  @override
  String get premiumPerkCommunities => 'Komunity';

  @override
  String get premiumPerkMessageCharacterLimit => 'Limit znaků zprávy';

  @override
  String get premiumPerkFileUploadSize => 'Velikost nahrávaného souboru';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Používat animované emoji';

  @override
  String get premiumPerkVideoQuality => 'Kvalita videa';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animované avatary a bannery profilu';

  @override
  String get premiumPerkEarlyAccess => 'Předběžný přístup k novým funkcím';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Až 4K/60 sn./s';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly nebo $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'nebo';

  @override
  String get storePlutoniumManageHeading => 'Vaše předplatné';

  @override
  String get storePlutoniumCompareProfile =>
      'Samostatný profil pro každou komunitu';

  @override
  String get storePlutoniumCompareBadge =>
      'Odznak předplatitele na vašem profilu';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Video pozadí, která si můžete uložit';

  @override
  String get storePlutoniumCompareCommunities =>
      'Komunity, ke kterým se můžete připojit';

  @override
  String get storePlutoniumCompareCharacters => 'Znaků v jedné zprávě';

  @override
  String get storePlutoniumCompareUpload =>
      'Největší soubor, který můžete nahrát';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Používat animované emoji ve zprávách';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Používejte vlastní emoji a samolepky v jakékoli komunitě';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animovaný avatar a profilový banner';

  @override
  String get storePlutoniumCompareThemes => 'Vlastní motivy pro aplikaci';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Zjistěte více o Visionary.';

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
      'Vlastní emoji a samolepky v jakémkoli chatu';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animovaný profil, odznak a vybrané čtyřmístné číslo';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Samostatný profil pro každou komunitu';

  @override
  String get storePlutoniumHighlightsMore => 'A další';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Automaticky se obnovuje přes Google Play, dokud předplatné nezrušíte.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Automaticky se obnovuje přes App Store, dokud předplatné nezrušíte.';

  @override
  String get storePlutoniumAppleEula =>
      'Standardní podmínky použití Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Obnovit nákupy';

  @override
  String get storePlutoniumRestoreDone =>
      'Vaše předplatné Plutonium bylo obnoveno.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Pro tento Apple Account není k obnovení žádné předplatné Plutonium.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nákupy se nepodařilo obnovit. Zkuste to za chvíli znovu.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Už máte předplatné Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account na tomto zařízení už platí za Plutonium pro jiný účet Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium nebylo přidáno';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store váš nákup potvrdil, ale Plutonium se k tomuto účtu nepodařilo přidat. Klepnutím na „Obnovit nákupy“ to zkuste znovu, a pokud to ani pak nebude fungovat, kontaktujte podporu.';

  @override
  String get storePlutoniumWaiting =>
      'Nákup přijat. Plutonium se zde zobrazí, jakmile se aktivuje.';

  @override
  String get storePlutoniumApprovalPending =>
      'Váš nákup čeká na schválení. Plutonium bude přidáno k vašemu účtu, jakmile bude schválen.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plány Plutonium se nepodařilo načíst. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get storePlutoniumRetry => 'Zkusit znovu';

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
      'Visionary již zahrnuje trvalý přístup, takže opakované předplatné není potřeba.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Přehled ochrany soukromí';

  @override
  String get userSettingsNavAuthorizedApps => 'Autorizované aplikace';

  @override
  String get userSettingsNavBlockedUsers => 'Blokovaní uživatelé';

  @override
  String get userSettingsNavLinkedDevices => 'Propojená zařízení';

  @override
  String get userSettingsNavConnections => 'Propojení';

  @override
  String get userSettingsNavLookAndFeel => 'Vzhled';

  @override
  String get userSettingsNavAccessibility => 'Přístupnost';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Zvuk a video';

  @override
  String get userSettingsNavShortcuts => 'Zkratky';

  @override
  String get audioAndVideoAudioSectionTitle => 'Zvuk';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Nastavte si mikrofon, reproduktory a zpracování hlasu.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Nastavte kvalitu své kamery a sdílení obrazovky.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Chování během hovoru';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Ovládat výzvy k potvrzení během hlasových a videohovorů.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Vstupní zařízení';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Výstupní zařízení';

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
  String get audioAndVideoDefaultDeviceLabel => 'Výchozí';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Použít reproduktor';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Když je vypnuto, zvuk se přehrává přes sluchátko nebo připojená sluchátka.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Hlasitost vstupu';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Hlasitost výstupu';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Zpracování hlasu';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Hlas v popředí';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Doporučeno. Upravuje zvuk mikrofonu pro srozumitelnou řeč.';

  @override
  String get audioAndVideoDirectInputLabel => 'Přímý vstup';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Odesílá váš zvuk beze změn. Nejlepší, pokud používáte externí zvukový software.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Vlastní';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Upravte si každé nastavení sami: potlačení šumu, potlačení ozvěny a zesílení.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Potlačení šumu';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Žádné';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Potlačení ozvěny';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatické řízení zesílení';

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
  String get audioAndVideoMicTestSectionTitle => 'Test mikrofonu';

  @override
  String get audioAndVideoMicTestStartLabel => 'Spustit test mikrofonu';

  @override
  String get audioAndVideoMicTestStopLabel => 'Zastavit test mikrofonu';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Zrcadlit kameru';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kvalita kamery';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kvalita sdílení obrazovky';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Snímková frekvence';

  @override
  String get audioAndVideoFrameRate15Label => '15 snímků/s';

  @override
  String get audioAndVideoFrameRate30Label => '30 snímků/s';

  @override
  String get audioAndVideoFrameRate60Label => '60 snímků/s';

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
      'Neptej se, když skryji svou kameru';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Při skrývání mé obrazovky se neptat';

  @override
  String get userSettingsNavNotifications => 'Oznámení';

  @override
  String get notificationsGeneralSectionTitle => 'Obecné';

  @override
  String get notificationsEnableNotificationsLabel => 'Zapnout oznámení';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Dostávejte oznámení o nových zprávách. Možná budete muset povolit oznámení pro aplikaci $productName v nastavení zařízení. Ovládací prvky pro jednotlivé kanály/komunity najdete v nastavení oznámení v nabídce komunity.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Zapnout oznámení na počítači';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Používá oznamovací centrum OS. Pro nastavení oznámení pro jednotlivé kanály/komunity klikněte pravým tlačítkem na ikonu komunity a otevřete nastavení oznámení.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Doba neaktivity před zasíláním oznámení push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName neposílá push oznámení do vašich mobilních zařízení, když jste u počítače. Zvolte, jak dlouho musíte být na počítači neaktivní, než začnete dostávat push oznámení.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minut';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Předvolby zmínek';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Předvolby zmínek v odpovědích';

  @override
  String get notificationsMentionNoPreferenceName => 'Bez předvolby';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName =>
      'Preferovat odpovědi s @zmínkou';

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
      'Preferovat odpovědi bez @zmínky';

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
  String get notificationsTtsSectionTitle =>
      'Oznámení pomocí převodu textu na řeč';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Povolit přehrávání řeči /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Nechte /tts přečíst vaši zprávu nahlas. Vypnutím tohoto nastavení zůstanou tyto příkazy jako běžný text.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Upravit rychlost přehrávání v ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Přístupnost';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'Automatické čtení zpráv';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Převede příchozí obsah na řeč, bez ohledu na to, zda pochází z /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Všechny kanály';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Nechte si přečíst každou příchozí zprávu, bez ohledu na to, který kanál je otevřený.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Pouze aktivní kanál';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Předčítá pouze zprávy z kanálu, který si prohlížíte. Při přechodu do jiného kanálu se předčítání přesune s vámi.';

  @override
  String get notificationsTtsModeNeverName => 'Nikdy automaticky';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Zůstat zticha, pokud někdo nespustí /tts ručně.';

  @override
  String get notificationsTtsModeAriaLabel => 'Přečíst všechny zprávy nahlas';

  @override
  String get notificationsSoundsSectionTitle => 'Zvuky';

  @override
  String get notificationsMasterVolumeLabel => 'Hlavní hlasitost';

  @override
  String get notificationsMasterVolumeDescription =>
      'Nastaví hlasitost všech zvukových efektů. Zvuky s vlastní nastavenou hlasitostí se touto hodnotou neřídí.';

  @override
  String get notificationsResetToDefaultVolume => 'Obnovit výchozí hlasitost';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Vypnout všechny zvuky oznámení';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Vaše stávající nastavení zvuků oznámení zůstane zachováno.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Zobrazit více zvukových efektů';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Zobrazit méně zvukových efektů';

  @override
  String get notificationsPreviewSound => 'Přehrát zvuk';

  @override
  String get notificationsPerSoundVolumeTitle => 'Hlasitost jednotlivých zvuků';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Nastavte si vlastní hlasitost pro jednotlivé zvuky. Zvuky bez vlastního nastavení se řídí hlavní hlasitostí.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktivní vlastní nastavení hlasitosti zvuků: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Podle hlavního nastavení • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Resetovat $label na hlavní hlasitost';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Obnovit všechna vlastní nastavení';

  @override
  String notificationsMuteSound(String label) {
    return 'Ztlumit $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Zapnout zvuk: $label';
  }

  @override
  String get notificationsSoundMessage => 'Oznámení zpráv v komunitě';

  @override
  String get notificationsSoundDirectMessage => 'Oznámení přímých zpráv';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Oznámení zpráv aktuálního kanálu';

  @override
  String get notificationsSoundMute => 'Ztlumení mikrofonu';

  @override
  String get notificationsSoundUnmute => 'Zapnutí mikrofonu';

  @override
  String get notificationsSoundDeaf => 'Vypnutí zvuku hovoru';

  @override
  String get notificationsSoundUndeaf => 'Zapnutí zvuku hovoru';

  @override
  String get notificationsSoundUserJoin => 'Uživatel se připojí ke kanálu';

  @override
  String get notificationsSoundUserLeave => 'Uživatel opustí kanál';

  @override
  String get notificationsSoundUserMove => 'Uživatel přesunul kanál';

  @override
  String get notificationsSoundViewerJoin => 'Divák začne sledovat stream';

  @override
  String get notificationsSoundViewerLeave => 'Divák přestane sledovat stream';

  @override
  String get notificationsSoundVoiceDisconnect => 'Odpojení od hovoru';

  @override
  String get notificationsSoundIncomingRing => 'Příchozí hovor';

  @override
  String get notificationsSoundCameraOn => 'Kamera zapnuta';

  @override
  String get notificationsSoundCameraOff => 'Kamera vypnuta';

  @override
  String get notificationsSoundScreenShareStart => 'Spuštění sdílení obrazovky';

  @override
  String get notificationsSoundScreenShareStop => 'Ukončení sdílení obrazovky';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nepodařilo se aktualizovat časový limit oznámení. Zkuste to znovu.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nepodařilo se aktualizovat předvolbu zmínek. Zkuste to znovu.';

  @override
  String get notificationsPermissionDeniedTitle => 'Oznámení blokována';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nepodařilo se povolit oznámení. Pokračujte povolením oprávnění k oznámením.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Poskytovatel push oznámení';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nevybráno';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Vyberte distributora';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Změnit distributora push oznámení';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Brána';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel =>
      'Přenosový server Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Používá se';

  @override
  String get notificationsPushDeliveryRelayOff => 'Vypnuto';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nepoužívá se';

  @override
  String get notificationsPushRelaySectionTitle => 'Přenos push oznámení';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider doručuje push oznámení jen přes vlastní službu, takže oznámení pro toto zařízení procházejí přes přenos Fluxeru.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Používat push přenos Fluxeru';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Vypnutím se odstraní registrace push pro toto zařízení a zařízení přestane dostávat push oznámení.';

  @override
  String get pushRelayConsentTitle => 'Přenos push oznámení';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider doručuje push oznámení jen přes vlastní službu, takže oznámení pro toto zařízení procházejí přes přenos Fluxeru.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Odsouhlas ';

  @override
  String get pushRelayConsentNoticeLink => 'oznámení o soukromí push přenosu';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', abys na tomto zařízení zapnul push oznámení. Stačí odsouhlasit jednou na zařízení.';

  @override
  String get pushRelayConsentAgree => 'Souhlasím a pokračovat';

  @override
  String get pushRelayConsentDecline => 'Teď ne';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Jazyk a čas';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Jazyk rozhraní';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Vyberte jazyk používaný v celé aplikaci';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Formát času';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Zvolte, jak se má zobrazovat čas v celé aplikaci';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Výběr formátu času';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automaticky';

  @override
  String get languageAndTimeTimeFormat12Hour => '12hodinový';

  @override
  String get languageAndTimeTimeFormat24Hour => '24hodinový';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Čas podle jazyka aplikace: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Čas podle nastavení systému: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Použít systémové nastavení pro formát času';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nepodařilo se aktualizovat formát času';

  @override
  String get userSettingsNavDefaultApps => 'Výchozí aplikace';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webový prohlížeč';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Vyberte, který prohlížeč se otevře po klepnutí na odkaz.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Pokud je pro danou lokalitu nainstalovaná aplikace, odkazy se nejprve otevřou v ní.';

  @override
  String get defaultAppsWebBrowserInApp => 'Prohlížeč v aplikaci';

  @override
  String get defaultAppsWebBrowserExternal => 'Externí prohlížeč';

  @override
  String get userSettingsNavAppIcon => 'Ikona aplikace';

  @override
  String get appIconSectionTitle => 'Ikona aplikace';

  @override
  String get appIconSectionDescription =>
      'Vyberte, která ikona se zobrazí na vaší domovské obrazovce.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Vyberte, která ikona se zobrazí na domovské obrazovce. Změna ikony aplikaci restartuje.';

  @override
  String get appIconAndroidChangeTitle => 'Změnit ikonu aplikace?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer se restartuje, aby použil novou ikonu na domovské obrazovce.';

  @override
  String get appIconAndroidChangeConfirm => 'Změnit ikonu';

  @override
  String get appIconOptionDefault => 'Výchozí';

  @override
  String get appIconOptionStarfield => 'Hvězdné pole';

  @override
  String get appIconOptionSweden => 'Švédsko';

  @override
  String get appIconOptionGreyscale => 'Odstíny šedi';

  @override
  String get appIconOptionRainbow => 'Duha';

  @override
  String get appIconOptionWaves => 'Vlny';

  @override
  String get appIconOptionChromaticAberration => 'Chromatická aberace';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistická';

  @override
  String get appIconOptionGreyscaleBrutalist =>
      'Brutalistická v odstínech šedi';

  @override
  String get appIconUnsupported =>
      'Změna ikony aplikace není na tomto zařízení k dispozici.';

  @override
  String get userSettingsNavAdvanced => 'Pokročilé';

  @override
  String get advancedPerformanceReportingTitle => 'Hlášení o výkonu';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Pomozte Fluxeru opravovat chyby v této aplikaci sdílením dat o pádech a výkonu. Ve výchozím nastavení je to vypnuté.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Odesílat zprávy o pádech a výkonu';

  @override
  String get advancedCrashReportingDescription =>
      'Zprávy se odesílají do systému sledování chyb Fluxeru, i když jste přihlášeni k jiné instanci. Jsou propojené s náhodným ID této instalace a neobsahují ID vašeho účtu, názvy instancí ani obsah zpráv.';

  @override
  String get observabilityReportingConsentTitle => 'Pomozte opravit pády';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer se neočekávaně ukončil. Odesláním hlášení o pádu nám pomůžete problém rychleji najít a opravit.';

  @override
  String get observabilityReportingConsentBody =>
      'Hlášení obsahují protokoly pádů, chyby, údaje o výkonu, časování síťových požadavků a obrazovky a klepnutí, které k problému vedly, propojené s náhodným ID této instalace. Nikdy neobsahují obsah zpráv a odesílají se jen do vlastního systému sledování chyb Fluxeru. Kdykoli to můžete vypnout.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Později to zapnete v Nastavení → Pokročilé → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Odesílat zprávy o pádech';

  @override
  String get observabilityReportingConsentDecline => 'Už se neptat';

  @override
  String get observabilityReportingConsentNotNow => 'Teď ne';

  @override
  String get advancedSettingsConfigure => 'Nastavit';

  @override
  String get advancedSettingsCategoryPrivacy => 'Soukromí';

  @override
  String get advancedSettingsCategoryAppearance => 'Vzhled';

  @override
  String get advancedSettingsCategoryAccessibility => 'Přístupnost';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Média';

  @override
  String get advancedSettingsCategoryVoice => 'Hlas';

  @override
  String get advancedSettingsCategoryDeveloper => 'Vývojář';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'Povolit výběr textu';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Povolit výběr textu v aplikaci';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Povolit náhledy při posouvání videa';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatura nebo živý snímek při procházení videa';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptická odezva';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Zpětná vazba vibracemi pro klepnutí a akce. Nebude synchronizována mezi zařízeními.';

  @override
  String get advancedSettingShowNekoLabel => 'Zobrazit Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Kočka Neko, která honí váš kurzor';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Zobrazit Neko na vašem chatu';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animace přiblížení při spuštění';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Přiblížit logo při opouštění úvodní obrazovky';

  @override
  String get advancedSettingSplashQuotesLabel => 'Citáty na úvodní obrazovce';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Zobrazovat na úvodní obrazovce náhodný citát. Nesynchronizuje se mezi zařízeními.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Nápověda klávesnice';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Nápověda klávesových zkratek v popiscích';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Chování při připojení k hlasovému kanálu';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Potvrzení nebo dvojité kliknutí pro připojení k hlasovým kanálům komunity';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Vyžadovat dvojklik pro připojení k hlasovým kanálům';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Vyžadovat potvrzení před připojením k hlasovým kanálům';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Automaticky odesílat GIFy po výběru';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Automaticky odesílat GIFy z výběru bez potvrzení';

  @override
  String get advancedSettingMediaButtonsLabel => 'Tlačítka médií';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Přizpůsobte si, která tlačítka a indikátory se zobrazují na mediálních přílohách a vloženém obsahu';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Nahrávat přílohy před odesláním';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Začít nahrávat přílohy hned po přidání do pole pro psaní zprávy';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Odstranit parametry sledování z URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automaticky odstraňovat sledovací parametry z URL v odesílaných zprávách';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Důvěřovat všem externím odkazům';

  @override
  String get advancedSettingSearchEnginesLabel => 'Vyhledávače';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Nastavit vyhledávače používané pro vybraný text';

  @override
  String get advancedSettingTranslatorsLabel => 'Překladače';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Nastavit překladatelské služby používané pro vybraný text';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Vyhledávání podle obrázku';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Poskytovatelé vyhledávání podle obrázku';

  @override
  String get advancedSettingMessageActionBarLabel => 'Panel akcí zpráv';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Přizpůsobte si panel akcí, který se zobrazí při najetí myší na zprávy';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Automatické doplňování výrazů';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Vyberte, co se zobrazí po napsání dvojtečky do textového pole zprávy';

  @override
  String get advancedSettingInputButtonsLabel => 'Tlačítka pro zadávání zpráv';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Vyberte, která tlačítka se mají zobrazovat ve vstupním poli zpráv';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Po odeslání zprávy se posunout na konec';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Vyberte, jak se chat posune po odeslání zprávy';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Přeskočit potvrzení \"Označit vše jako přečtené\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Označit všechny nepřečtené kanály v doručených zprávách jako přečtené ihned, bez potvrzení';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Ve výchozím nastavení skrýt ztlumené kanály';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Skrýt ztlumené kanály z postranních panelů komunit';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Zobrazit indikátor GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Zobrazit indikátor vypršení přílohy';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Zobrazit tlačítko smazat';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Zobrazit tlačítko pro stažení';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Zobrazit tlačítko pro skrytí vloženého obsahu';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Zobrazit panel akcí zpráv';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Zobrazit jen tlačítko \"více\"';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Zobrazit rychlé reakce';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Povolit Shift pro rozbalení';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Zobrazovat výchozí emoji v automatickém doplňování výrazů';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Zobrazovat vlastní emoji v automatickém doplňování výrazů';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Zobrazovat samolepky v automatickém doplňování výrazů';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Zobrazit tlačítko GIFů';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Zobrazit tlačítko samolepek';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Zobrazit tlačítko emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Zobrazit tlačítko Odeslat';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Zobrazovat upozornění na nová zařízení';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Nabídnout přepnutí při připojení nového zvukového zařízení';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Ovládací prvky hlasitosti připojení';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Zobrazit posuvníky hlasitosti účastníků pro každé zařízení v nabídkách hlasu';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Chování náhledu sdílení obrazovky';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Chování náhledů, samostatných oken a miniatur streamů';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Kodek sdílení obrazovky';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Video kodek pro sdílení obrazovky';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automaticky (doporučeno)';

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
      'Pozastavit náhled sdílené obrazovky na pozadí';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Skrýt náhled mého streamu';

  @override
  String get advancedSettingDeveloperModeLabel => 'Zapnout režim pro vývojáře';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Zapnout režim pro vývojáře';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Výchozí vyhledávač';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Vyberte, který vyhledávač se bude používat ve výchozím nastavení při vyhledávání vybraného textu.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Vestavěné vyhledávače';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Zapněte nebo vypněte vestavěné vyhledávače. Zapnuté vyhledávače se zobrazují v kontextové nabídce zprávy po výběru textu.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Vlastní vyhledávače';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Přidejte si vlastní vyhledávače s vlastním vzorem URL. Použijte `$query` jako zástupný symbol pro vyhledávaný text.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Přidat vyhledávač';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Povolte alespoň jeden vyhledávač níže.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Odebrat vyhledávač';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Výchozí překladač';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Vyberte, který překladač se má použít jako výchozí při překladu vybraného textu.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Vestavěné překladače';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Zapněte nebo vypněte vestavěné překladače. Zapnuté překladače se zobrazují v kontextové nabídce zprávy po výběru textu.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Vlastní překladače';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Přidejte vlastní překladače pomocí vlastního vzoru URL. Použijte \'$query\' jako zástupný symbol pro text k překladu.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Přidat překladač';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Povolte alespoň jeden překladač níže.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Odebrat překladač';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Výchozí vyhledávání podle obrázku';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Vyberte výchozí službu pro vyhledávání podle obrázku.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Vestavěné vyhledávání podle obrázků';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Zapněte nebo vypněte vestavěné poskytovatele zpětného vyhledávání obrázků. Zapnutí poskytovatelé se zobrazí v možnostech obrázků.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Vlastní vyhledávání podle obrázku';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Přidejte si vlastní poskytovatele zpětného vyhledávání obrázků pomocí vlastního vzoru URL. Použijte \'$url\' jako zástupný symbol pro URL obrázku.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Přidat vyhledávání podle obrázku';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Hledat pomocí $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Přeložit pomocí $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Níže zapněte alespoň jednoho poskytovatele vyhledávání podle obrázku.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Odebrat vyhledávání podle obrázku';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Přidat vyhledávač';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Upravit vyhledávač';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Přidat poskytovatele překladu';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Upravit poskytovatele překladu';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Přidat vyhledávač pro vyhledávání podle obrázku';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Upravit vyhledávač pro vyhledávání podle obrázku';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Název';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Vzor URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Můj vyhledávač';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Můj překladač';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Moje vyhledávání podle obrázku';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Použijte \'$query\', kam se má vložit hledaný text.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Použijte \'$query\', kamkoli má být vložena přeložená textová část.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Použijte \'$url\' tam, kam má být vložena adresa URL obrázku.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Je potřeba zadat název.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Je vyžadován vzor URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Vzor URL musí obsahovat zástupný symbol „$query“.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Vzor URL musí obsahovat zástupný symbol $url.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Vzor URL musí být platná adresa URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Přidat';

  @override
  String get advancedSettingEditSearchProviderAction => 'Upravit';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Odebrat';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Opravdu chcete odebrat $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikace';

  @override
  String get userSettingsNavAppLogs => 'Protokoly aplikace';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Zásady ochrany osobních údajů aplikace Fluxer';

  @override
  String get userSettingsTitle => 'Nastavení';

  @override
  String get userSettingsCopyAppInfo => 'Kopírovat informace o aplikaci';

  @override
  String get userSettingsNavDeveloperTools => 'Nástroje pro vývojáře';

  @override
  String get userSettingsNavLimitsConfig => 'Konfigurace limitů';

  @override
  String get userSettingsNavFeatureFlags => 'Příznaky funkcí';

  @override
  String get userSettingsNavHelp => 'Nápověda a podpora';

  @override
  String get userSettingsNavWhatsNew => 'Co je nového';

  @override
  String get userSettingsJoinFluxerLabs => 'Připojte se k Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Poslat zpětnou vazbu';

  @override
  String get userSettingsNavAppLicenses => 'Licence aplikací';

  @override
  String get userSettingsAppLicensesDescription =>
      'Open-source software používaný touto aplikací. Tato aplikace je postavena na Flutteru.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nepodařilo se načíst licence aplikací.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencí',
      one: '1 licence',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Odhlásit se';

  @override
  String get userSettingsLogOutConfirmTitle => 'Odhlásit se?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Kdykoli se můžete znovu přihlásit.';

  @override
  String get quickSwitcherTabSearch => 'Hledat';

  @override
  String get quickSwitcherTabFriends => 'Přátelé';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Hledat kanály, lidi nebo komunity';

  @override
  String get quickSwitcherSearchFriends => 'Hledat přátele';

  @override
  String get quickSwitcherNoMatchesFound => 'Nic nebylo nalezeno';

  @override
  String get quickSwitcherEmptyHint =>
      'Zkuste jiné jméno nebo použijte předpony @ / # / ! / * k filtrování výsledků.';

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
  String get quickSwitcherSectionPeople => 'Lidé';

  @override
  String get quickSwitcherSectionTextChannels => 'Textové kanály';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Hlasové kanály';

  @override
  String get quickSwitcherSectionCommunities => 'Komunity';

  @override
  String get quickSwitcherHomeLabel => 'Domů';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Přímé zprávy';

  @override
  String get quickSwitcherUserSettingsLabel => 'Uživatelské nastavení';

  @override
  String get quickSwitcherNotificationsLabel => 'Oznámení';

  @override
  String get quickSwitcherBookmarksLabel => 'Záložky';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Odebrat záložku';

  @override
  String get savedMessagesAddedToast => 'Přidáno do záložek';

  @override
  String get savedMessagesRemovedToast => 'Odebráno ze záložek';

  @override
  String get quickSwitcherMentionsLabel => 'Zmínky';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Zatím žádní přátelé';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Přidejte si přítele a začněte.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Žádní přátelé neodpovídají hledání';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Zkuste jiné jméno.';

  @override
  String get uiClose => 'Zavřít';

  @override
  String get chatJumpToBottom => 'Přejít dolů';

  @override
  String get chatUnreadDividerNew => 'Nové';

  @override
  String get uiConfirm => 'Potvrdit';

  @override
  String get uiUnderstood => 'Rozumím';

  @override
  String get uiLoading => 'Načítání';

  @override
  String get uiSearch => 'Hledat';

  @override
  String get uiStartCall => 'Zahájit hovor';

  @override
  String get uiStartVideoCall => 'Zahájit videohovor';

  @override
  String get uiPlay => 'Přehrát';

  @override
  String get uiPause => 'Pozastavit';

  @override
  String get uiDownload => 'Stáhnout';

  @override
  String get uiMoreActions => 'Další akce';

  @override
  String get uiUnsavedChanges => 'Neuložené změny';

  @override
  String get uiReset => 'Resetovat';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Otevřít výběr barvy';

  @override
  String get uiSelectPlaceholder => 'Vybrat';

  @override
  String get uiSearchPlaceholder => 'Hledat';

  @override
  String get uiNoOptionsFound => 'Nebyly nalezeny žádné možnosti';

  @override
  String get uiDismissNotification => 'Zavřít oznámení';

  @override
  String get uiColorPickerTitle => 'Výběr barvy';

  @override
  String get mentionConfirmTitle => 'Zmínit všechny?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Tímto upozorníme $count členů. Pokračovat?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Tímto upozorníme $count online členů. Pokračovat?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Tímto upozorníme $count členů s rolí $roleName. Pokračovat?';
  }

  @override
  String get mentionConfirmButton => 'Zmínit';

  @override
  String get composerEmojiUnavailable => 'Tuto emotikonu zde nemůžete použít.';

  @override
  String get instanceUrlLabel => 'URL instance';

  @override
  String get instanceUrlPlaceholder =>
      'Zadejte URL instance (např. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Použijte fluxer.com pro oficiální instanci nebo přesnou URL instance hostované na vlastním serveru.';

  @override
  String get resetToDefaultInstance => 'Obnovit na Fluxer';

  @override
  String get instanceConnect => 'Připojit';

  @override
  String get instanceConnecting => 'Připojování…';

  @override
  String get instanceConnectFailed => 'Nepodařilo se připojit k instanci';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nepodařilo se připojit k $domain. Zkuste to znovu.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Konfiguraci této instance se nepodařilo načíst. Zkontrolujte adresu a zkuste to znovu.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Tato instance je pro tuto aplikaci zastaralá. Požádejte správce $domain, aby Fluxer aktualizoval.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain používá novější verzi Fluxeru než tato aplikace. Aktualizujte aplikaci a zkuste to znovu.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain nepoužívá zabezpečené připojení (https). Fluxer se přes http připojuje jen k instancím ve vaší místní síti.';
  }

  @override
  String get instanceCompatibilityTitle => 'Tuto instanci nelze použít';

  @override
  String get instanceCompatibilityRetry => 'Zkusit znovu';

  @override
  String get instanceCompatibilityUpdateApp => 'Aktualizovat aplikaci';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Aktuální informace najdete na stránce stavu.';

  @override
  String get instanceCompatibilityStatusPageLink => 'stránka stavu';

  @override
  String get recentInstances => 'Nedávné instance';

  @override
  String removeRecentInstance(String domain) {
    return 'Odebrat $domain z nedávných instancí';
  }

  @override
  String get instanceSheetTitle => 'Připojit k instanci';

  @override
  String get changeInstance => 'Změnit';

  @override
  String get instanceConnectionRequired =>
      'Pro přihlášení se připojte k instanci';

  @override
  String get guildNavbarDirectMessages => 'Přímé zprávy';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Prozkoumat komunity';

  @override
  String get discoveryExplore => 'Prozkoumat';

  @override
  String get discoveryExplorePublicCommunities => 'Prozkoumat veřejné komunity';

  @override
  String get discoveryListingSubheading =>
      'Chcete mít svou komunitu uvedenou zde? Požádejte o to, pokud splňujete požadavky v nastavení vaší komunity > Prozkoumat.';

  @override
  String get discoverySearchCommunities => 'Hledat komunity';

  @override
  String get discoveryFilterByLanguage => 'Filtrovat podle jazyka';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Všechny jazyky';

  @override
  String get discoveryAllCategories => 'Vše';

  @override
  String get discoveryCategoryGaming => 'Hraní';

  @override
  String get discoveryCategoryMusic => 'Hudba';

  @override
  String get discoveryCategoryEntertainment => 'Zábava';

  @override
  String get discoveryCategoryEducation => 'Vzdělávání';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Věda a technologie';

  @override
  String get discoveryCategoryContentCreator => 'Tvůrce obsahu';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime a manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmy a TV';

  @override
  String get discoveryCategoryOther => 'Jiné';

  @override
  String get discoveryNoCommunitiesMatch => 'Žádné komunity neodpovídají.';

  @override
  String get discoveryJoinCommunity => 'Připojit se ke komunitě';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Připojeno';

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
      other: '$countString členů',
      one: '1 člen',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Bez popisu.';

  @override
  String get discoveryCommunities => 'Komunity';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nepodařilo se připojit k této komunitě';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Něco se pokazilo. Zkuste to prosím za chvíli znovu.';

  @override
  String get discoveryJoinErrorFullTitle => 'Tato komunita je plná';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Tato komunita dosáhla limitu členů, takže se k ní teď nemůžete připojit.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Dosáhli jste limitu komunit';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Jste v maximálním počtu komunit. Opusťte jednu a zkuste to znovu.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'K této komunitě se nemůžete připojit';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'V této komunitě jste dostali ban.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Tato komunita již není k dispozici';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Komunita už možná není v sekci „Prozkoumat“ nebo nepřijímá nové členy. Obnovte stránku a už se vám nezobrazí.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Postupujete příliš rychle';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Počkejte chvíli a zkuste to znovu.';

  @override
  String get guildNavbarAddCommunity => 'Přidat komunitu';

  @override
  String get guildNavbarHelp => 'Nápověda';

  @override
  String get scrollIndicatorNew => 'Nové';

  @override
  String get scrollIndicatorNewMessages => 'Nové zprávy';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Sbalit složku $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'vybráno';

  @override
  String get guildNavbarGuildUnread => 'nepřečteno';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmínek',
      one: '1 zmínka',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'ztlumeno';

  @override
  String get authShowPassword => 'Zobrazit heslo';

  @override
  String get authHidePassword => 'Skrýt heslo';

  @override
  String get authCheckStillWorking => 'Ještě pracujeme…';

  @override
  String get authVerificationFailed =>
      'Ověření se nepodařilo dokončit. Zkuste to znovu.';

  @override
  String get chatLoadingMessages => 'Načítání zpráv';

  @override
  String get friendsMessageFriend => 'Zpráva';

  @override
  String get friendsFriendActions => 'Akce s přáteli';

  @override
  String get friendsAcceptRequest => 'Přijmout žádost o přátelství';

  @override
  String get friendsDeclineRequest => 'Odmítnout žádost o přátelství';

  @override
  String get friendsCancelRequest => 'Zrušit žádost o přátelství';

  @override
  String get friendsOpenInbox => 'Doručené';

  @override
  String get friendsPageTitle => 'Moji přátelé';

  @override
  String get friendsActiveNowTitle => 'Právě aktivní';

  @override
  String get friendsActiveNowEmptyTitle => 'Teď je tu klid...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Když jsou přátelé aktivní v hlasových kanálech, jejich aktivita se zobrazí zde.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Vše';

  @override
  String get friendsTabPending => 'Čekající';

  @override
  String get friendsTabBlocked => 'Blokováno';

  @override
  String get friendsSearchOnline => 'Hledat online přátele';

  @override
  String get friendsSearchAll => 'Hledat přátele';

  @override
  String get friendsSearchPending => 'Hledat čekající žádosti';

  @override
  String get friendsSearchBlocked => 'Hledat blokované uživatele';

  @override
  String get friendsEmptySearchTitle => 'Žádní přátelé neodpovídají hledání';

  @override
  String get friendsEmptySearchBody =>
      'Zkuste jiné jméno nebo zkontrolujte pravopis.';

  @override
  String get friendsEmptyOnlineTitle => 'Žádní přátelé nejsou online';

  @override
  String get friendsEmptyOnlineBody =>
      'Až budou online, zobrazí se přímo tady.';

  @override
  String get friendsEmptyAllTitle => 'Zatím žádní přátelé';

  @override
  String get friendsEmptyAllBody => 'Kam jdeme, tam potřebujeme víc přátel.';

  @override
  String get friendsEmptyPendingTitle => 'Žádné čekající žádosti';

  @override
  String get friendsEmptyPendingBody =>
      'Žádosti o přátelství čekající na vyřízení se zobrazí zde.';

  @override
  String get friendsEmptyBlockedBody => 'Nikoho jste nezablokovali.';

  @override
  String get friendsOutgoingStatus => 'Odeslaná žádost o přátelství';

  @override
  String get friendsBlockedStatus => 'Blokováno';

  @override
  String get profileRemoveFriend => 'Odebrat z přátel';

  @override
  String get profileUnblockUser => 'Odblokovat uživatele';

  @override
  String get profileAcceptFriendRequest => 'Přijmout žádost o přátelství';

  @override
  String get profileCancelFriendRequest => 'Zrušit žádost o přátelství';

  @override
  String get profileSendFriendRequest => 'Přidat přítele';

  @override
  String get accountOverflowMenu => 'Možnosti účtu';

  @override
  String get navHome => 'Domů';

  @override
  String get navNotifications => 'Oznámení';

  @override
  String get navYou => 'Vy';

  @override
  String get guildFolderSettingsTitle => 'Nastavení složky';

  @override
  String get guildFolderNameLabel => 'Název složky';

  @override
  String get guildFolderColorLabel => 'Barva složky';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Zobrazit ikonu po sbalení';

  @override
  String get guildFolderIconLabel => 'Ikona složky';

  @override
  String get guildFolderDelete => 'Smazat složku';

  @override
  String get guildFolderIconFolder => 'Složka';

  @override
  String get guildFolderIconStar => 'Hvězda';

  @override
  String get guildFolderIconHeart => 'Srdce';

  @override
  String get guildFolderIconBookmark => 'Záložka';

  @override
  String get guildFolderIconGameController => 'Herní ovladač';

  @override
  String get guildFolderIconShield => 'Štít';

  @override
  String get guildFolderIconMusicNote => 'Nota';

  @override
  String get guildFolderMarkAsRead => 'Označit složku jako přečtenou';

  @override
  String get guildBulkMuteCommunities => 'Ztlumit komunity';

  @override
  String get guildBulkUnmuteCommunities => 'Zrušit ztlumení komunit';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Nastavení oznámení komunity';

  @override
  String get guildBulkCommunityPrivacySettings => 'Nastavení soukromí komunity';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Povolit @everyone a @here';

  @override
  String get guildBulkAllowRoleMentions => 'Povolit zmínky rolí';

  @override
  String get guildBulkEnableMobilePush => 'Zapnout push oznámení na mobilu';

  @override
  String get guildBulkDisableMobilePush => 'Vypnout push oznámení na mobilu';

  @override
  String get guildBulkAllowDirectMessages => 'Povolit přímé zprávy';

  @override
  String get guildBulkBlockDirectMessages => 'Blokovat přímé zprávy';

  @override
  String get guildBulkAllowBotDirectMessages => 'Povolit přímé zprávy od botů';

  @override
  String get guildBulkBlockBotDirectMessages => 'Blokovat přímé zprávy od botů';

  @override
  String get guildNavbarGroupDm => 'Skupinová konverzace';

  @override
  String get guildNavbarCreateChannel => 'Vytvořit kanál';

  @override
  String get guildNavbarChannelType => 'Typ kanálu';

  @override
  String get guildNavbarTextChannel => 'Textový kanál';

  @override
  String get guildNavbarTextChannelDescription =>
      'Odesílejte zprávy, obrázky, GIFy a emotikony';

  @override
  String get guildNavbarVoiceChannel => 'Hlasový kanál';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Zůstaňte spolu hlasem, videem a sdílením obrazovky';

  @override
  String get guildNavbarLinkChannel => 'Odkaz na kanál';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Rychlý přístup k externí webové stránce nebo zdroji';

  @override
  String get guildNavbarNameLabel => 'Název';

  @override
  String get guildNavbarNewChannelHint => 'novy-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://priklad.cz';

  @override
  String get guildNavbarChannelTypeSelection => 'Výběr typu kanálu';

  @override
  String get guildNavbarPrivateChannel => 'Soukromý kanál';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Tento kanál si budou moci prohlédnout pouze vybraní členové a role.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Přidat členy nebo role';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Hledat členy nebo role';

  @override
  String get guildNavbarCreateCategory => 'Vytvořit kategorii';

  @override
  String get guildNavbarNewCategoryHint => 'Nová kategorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Pozvěte přátele do $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Příjemci budou přesměrováni do #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Hledat přátele';

  @override
  String get guildNavbarNoFriendsYet => 'Zatím žádní přátelé';

  @override
  String get guildNavbarNoResults => 'Žádné výsledky';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Nebo pošlete odkaz s pozvánkou příteli:';

  @override
  String get guildNavbarInviteLink => 'Odkaz na pozvánku';

  @override
  String get guildNavbarCopy => 'Kopírovat';

  @override
  String get guildNavbarCopied => 'Zkopírováno!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Váš odkaz s pozvánkou vyprší za 7 dní.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Tento odkaz na pozvánku nikdy nevyprší.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Váš odkaz s pozvánkou vyprší za $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Upravit odkaz na pozvánku';

  @override
  String get guildNavbarInviteLinkSettings => 'Nastavení odkazu na pozvánku';

  @override
  String get guildNavbarExpireAfter => 'Vyprší po';

  @override
  String get guildNavbarMaxUses => 'Max. počet použití';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Udělit dočasné členství';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Členové budou odstraněni, když přejdou do offline režimu, pokud není přiřazena role';

  @override
  String get guildNavbarCreateNewLink => 'Vytvořit nový odkaz';

  @override
  String get guildNavbarSent => 'Odesláno';

  @override
  String get guildNavbarInvite => 'Pozvat';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Opustit komunitu';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Opravdu chcete opustit tuto komunitu? Nebudete již moci zobrazit žádné zprávy.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Opustit komunitu';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Smazat vaše zprávy v této komunitě?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Trvale smažte každou zprávu, kterou jste zde poslali, napříč všemi kanály. Nelze vrátit zpět.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Smazat mé zprávy';

  @override
  String get guildNavbarDeletedYourMessages => 'Vaše zprávy byly smazány';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Zprávy se nepodařilo smazat';

  @override
  String get guildNavbarRemoveOverride => 'Odebrat vlastní nastavení';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Ztlumeno do $formattedDate';
  }

  @override
  String get channelMutedHint => 'Ztlumeno';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Přístupné pouze personálu $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Pozvánky jsou v této komunitě momentálně pozastaveny';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Pozvánky jsou pozastaveny po podezření na nájezd';

  @override
  String get guildNavbarDurationNever => 'nikdy';

  @override
  String get guildNavbarDuration30Minutes => '30 minut';

  @override
  String get guildNavbarDuration1Hour => '1 hodina';

  @override
  String get guildNavbarDuration6Hours => '6 hodin';

  @override
  String get guildNavbarDuration12Hours => '12 hodin';

  @override
  String get guildNavbarDuration1Day => '1 den';

  @override
  String get guildNavbarDuration7Days => '7 dní';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekund';
  }

  @override
  String get guildNavbarNever => 'Nikdy';

  @override
  String get guildNavbarNoLimit => 'Bez omezení';

  @override
  String get guildNavbarOneUse => '1 použití';

  @override
  String guildNavbarUses(int count) {
    return '$count použití';
  }

  @override
  String get guildMenuMarkAsRead => 'Označit jako přečtené';

  @override
  String get guildMenuInviteMembers => 'Pozvat členy';

  @override
  String get guildMenuCommunitySettings => 'Nastavení komunity';

  @override
  String get guildMenuEditCommunityProfile => 'Upravit profil v komunitě';

  @override
  String get guildMenuUnmuteCommunity => 'Zrušit ztlumení komunity';

  @override
  String get guildMenuMuteCommunity => 'Ztlumit komunitu';

  @override
  String get guildMenuHideMutedChannels => 'Skrýt ztlumené kanály';

  @override
  String get guildMenuDebugCommunity => 'Ladit komunitu';

  @override
  String get guildMenuCopyCommunityId => 'Kopírovat ID komunity';

  @override
  String get guildMenuReportCommunity => 'Nahlásit komunitu';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Do $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Obecné';

  @override
  String get guildMenuSettingsRoles => 'Role a oprávnění';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Samolepky';

  @override
  String get guildMenuSettingsSafetyModeration => 'Bezpečnost a moderování';

  @override
  String get guildMenuSettingsActivityLog => 'Historie aktivit';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooky';

  @override
  String get guildMenuSettingsDiscovery => 'Prozkoumat';

  @override
  String get guildMenuSettingsMembers => 'Členové';

  @override
  String get guildMenuSettingsInviteLinks => 'Pozvánky';

  @override
  String get guildMenuSettingsBans => 'Bany';

  @override
  String get guildMenuSettingsChannels => 'Kanály';

  @override
  String get guildSettingsNoPermission =>
      'Nemáte oprávnění zobrazit tuto kartu nastavení.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikona';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Název';

  @override
  String get guildSettingsOverviewNameHint => 'Moje úžasná komunita';

  @override
  String get guildSettingsCreateRole => 'Vytvořit roli';

  @override
  String get guildSettingsRolesListTitle => 'Role';

  @override
  String get guildSettingsRolesNewRole => 'Nová role';

  @override
  String get guildSettingsRolesDeleteRole => 'Smazat roli';

  @override
  String get guildSettingsRolesBackToRoles => 'Zpět na role';

  @override
  String get guildSettingsBackToSettings => 'Zpět do nastavení';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Upravit \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Upravit nastavení a oprávnění role';

  @override
  String get guildSettingsRolesDisplaySection => 'Zobrazení';

  @override
  String get guildSettingsRolesRoleName => 'Název role';

  @override
  String get guildSettingsRolesRoleColor => 'Barva role';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Zadejte barvu (hex, rgb(), hsl() nebo název) nebo použijte výběr.';

  @override
  String get guildSettingsRolesShowSeparately => 'Zobrazit tuto roli odděleně';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Zobrazuje členy s touto rolí v samostatné sekci v seznamu členů.';

  @override
  String get guildSettingsRolesAllowMentions => 'Povolit zmínky pro tuto roli';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Členové s oprávněním „$permission“ mohou role vždy zmínit bez ohledu na toto nastavení.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikona role';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Nahrajte obrázek nebo vyberte emoji. Vedle jména člena se zobrazí ikona jeho nejvyšší role, která ikonu má.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Alespoň $minimumSize, nejvýše $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Nahrát ikonu role';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Aktuální ikona role, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Aktuální ikona role, nahraný obrázek';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Vybrat emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Nahrát obrázek';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Odebrat ikonu';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animované ikony nejsou podporovány. Použijte statický obrázek.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Tento typ souboru není podporován. Podporované typy jsou $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Tento obrázek se nepodařilo načíst. Zkuste jiný.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Takto se zobrazují zprávy';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikona role, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Oříznout ikonu role';

  @override
  String get roleIconCropSave => 'Uložit ikonu';

  @override
  String get roleIconCropSkip => 'Přeskočit oříznutí';

  @override
  String get roleIconCropFailed =>
      'Nepodařilo se oříznout ikonu. Zkuste to znovu.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Přetažením změňte polohu ikony role. Kolečkem myši nebo gestem dvěma prsty upravte přiblížení. Doporučené minimální rozměry jsou $minimumWidth × $minimumHeight pixelů.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Tlačítkem rychle vymažete všechna oprávnění.';

  @override
  String get guildSettingsRolesClearPermissions => 'Vymazat oprávnění';

  @override
  String get guildSettingsRolesPermissionsSection => 'Oprávnění';

  @override
  String get guildSettingsRolesSearchPermissions => 'Hledat oprávnění';

  @override
  String get guildSettingsRolesDenseLayout => 'Zhuštěné rozvržení';

  @override
  String get guildSettingsRolesComfyLayout => 'Pohodlné rozvržení';

  @override
  String get guildSettingsRolesSingleColumn => 'Jeden sloupec';

  @override
  String get guildSettingsRolesTwoColumns => 'Dva sloupce';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Nenalezena žádná oprávnění';

  @override
  String get guildSettingsRolesHoistOrder => 'Pořadí zobrazení';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Obnovit výchozí';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Přetažením rolí si upravíte pořadí, ve kterém se zobrazují v seznamu členů.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Žádné samostatně zobrazené role. Aby se zde role zobrazila, zapněte u ní možnost „Zobrazit tuto roli samostatně“.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Potřebujete oprávnění „$permission“ k úpravě těchto oprávnění';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Nemůžete upravovat roli, která je na stejné úrovni nebo vyšší než vaše nejvyšší role';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Nemůžete udělit oprávnění, které sami nemáte';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Toto oprávnění nelze odebrat, protože byste ho odebrali sami sobě';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Role úspěšně aktualizovány';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Role byla úspěšně vytvořena';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Role úspěšně smazána';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Pořadí zobrazení bylo obnoveno na výchozí';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Název role je povinný';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Před uložením roli pojmenujte.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Nepodařilo se vytvořit roli';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nepodařilo se aktualizovat role';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Nepodařilo se smazat roli';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name“ se nepodařilo smazat. Zkuste to znovu.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nepodařilo se obnovit pořadí rolí v seznamu členů';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Zkuste to znovu za chvíli.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Opravdu chcete smazat roli $name? Všichni členové s touto rolí o ni přijdou.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Celá komunita';

  @override
  String get permissionCategoryMessagesMedia => 'Zprávy a média';

  @override
  String get permissionCategoryModeration => 'Moderování';

  @override
  String get permissionCategoryChannelAccess => 'Přístup k kanálu';

  @override
  String get permissionCategoryChannelManagement => 'Správa kanálů';

  @override
  String get permissionCategoryAudioVideo => 'Zvuk a video';

  @override
  String get permissionAdministrator => 'Administrátor';

  @override
  String get permissionAdministratorDescription =>
      'Uděluje všechna oprávnění a obchází omezení kanálů. Jde o vysoce citlivé oprávnění.';

  @override
  String get permissionViewActivityLog => 'Zobrazit protokol aktivit';

  @override
  String get permissionViewActivityLogDescription =>
      'Číst protokol aktivit komunity se změnami a moderátorskými zásahy.';

  @override
  String get permissionManageCommunity => 'Spravovat komunitu';

  @override
  String get permissionManageCommunityDescription =>
      'Upravit globální nastavení, jako je název, popis a ikona.';

  @override
  String get permissionManageRoles => 'Spravovat role';

  @override
  String get permissionManageRolesDescription =>
      'Vytvářet, upravovat nebo mazat role pod vaší nejvyšší rolí. Umožňuje také upravovat vlastní oprávnění kanálů.';

  @override
  String get permissionManageChannels => 'Spravovat kanály';

  @override
  String get permissionManageChannel => 'Spravovat kanál';

  @override
  String get permissionManageChannelDescription =>
      'Přejmenovat a upravit nastavení tohoto kanálu.';

  @override
  String get permissionManagePermissions => 'Spravovat oprávnění';

  @override
  String get permissionManagePermissionsDescription =>
      'Upravovat vlastní oprávnění rolí a členů v tomto kanálu.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Vytvářet, upravovat nebo mazat webhooky pro tento kanál.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Zobrazit seznam členů tohoto kanálu.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Spravujte odkazy na pozvánky pro tento kanál.';

  @override
  String get permissionOverwriteDeny => 'Odepřít';

  @override
  String get permissionOverwriteInherit => 'Neutrální (zdědit)';

  @override
  String get permissionOverwriteAllow => 'Povolit';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Pomocí těchto tlačítek rychle nastavíte všechna oprávnění.';

  @override
  String get permissionManageChannelsDescription =>
      'Vytvářet, upravovat nebo mazat kanály a kategorie.';

  @override
  String get permissionKickMembers => 'Vyhazovat členy';

  @override
  String get permissionBanMembers => 'Banovat členy';

  @override
  String get permissionCreateInviteLinks => 'Vytvářet odkazy na pozvánky';

  @override
  String get permissionChangeOwnNickname => 'Změnit vlastní přezdívku';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Upravit vlastní přezdívku.';

  @override
  String get permissionManageNicknames => 'Spravovat přezdívky';

  @override
  String get permissionManageNicknamesDescription =>
      'Měnit přezdívky ostatních členů.';

  @override
  String get permissionCreateEmojiStickers => 'Vytvářet emoji a samolepky';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Nahrávat nová emoji a samolepky a spravovat vlastní výtvory.';

  @override
  String get permissionManageEmojiStickers => 'Spravovat emoji a samolepky';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Upravovat nebo mazat emoji a samolepky vytvořené ostatními členy.';

  @override
  String get permissionManageWebhooks => 'Spravovat webhooky';

  @override
  String get permissionManageWebhooksDescription =>
      'Vytvářet, upravovat nebo mazat webhooky.';

  @override
  String get permissionSendMessages => 'Odesílat zprávy';

  @override
  String get permissionSendTtsMessages =>
      'Odesílat zprávy převodem textu na řeč';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Odesílat zprávy převodem textu na řeč.';

  @override
  String get permissionManageMessages => 'Spravovat zprávy';

  @override
  String get permissionManageMessagesDescription =>
      'Mazat zprávy ostatních členů. Připínání se ovládá zvlášť.';

  @override
  String get permissionPinMessages => 'Připínat zprávy';

  @override
  String get permissionEmbedLinks => 'Zobrazovat náhledy odkazů';

  @override
  String get permissionAttachFiles => 'Připojit soubory';

  @override
  String get permissionMentionEveryone => 'Použijte @everyone/@here a @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'Zmiňovat všechny nebo jakoukoli roli, i když u ní nejsou povoleny zmínky.';

  @override
  String get permissionUseExternalEmoji => 'Používat externí emoji';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Používat emoji z jiných komunit.';

  @override
  String get permissionUseExternalStickers => 'Používat externí samolepky';

  @override
  String get permissionAddReactions => 'Přidávat reakce';

  @override
  String get permissionAddReactionsDescription =>
      'Přidávat nové reakce ke zprávám.';

  @override
  String get permissionBypassSlowmode => 'Obejít pomalý režim';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignorovat omezení četnosti zpráv pro jednotlivé kanály.';

  @override
  String get permissionTimeOutMembers => 'Dočasně omezit členy';

  @override
  String get permissionTimeOutMembersDescription =>
      'Zabránit členům po určenou dobu odesílat zprávy, reagovat a připojovat se k hlasovým hovorům.';

  @override
  String get permissionViewChannel => 'Zobrazit kanál';

  @override
  String get permissionViewChannelMembers => 'Zobrazit členy kanálu';

  @override
  String get permissionViewChannelMembersDescription =>
      'Zobrazit seznam členů kanálů v této komunitě.';

  @override
  String get permissionConnect => 'Připojit';

  @override
  String get permissionSpeak => 'Mluvit';

  @override
  String get permissionStreamVideo => 'Streamovat video';

  @override
  String get permissionUseVoiceActivity => 'Používat hlasovou aktivitu';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bez tohoto oprávnění je nutné používat režim Stisknutím mluvit.';

  @override
  String get permissionPrioritySpeaker => 'Prioritní mluvčí';

  @override
  String get permissionMuteMembers => 'Ztlumovat mikrofony členům';

  @override
  String get permissionDeafenMembers => 'Vypínat zvuk členům';

  @override
  String get permissionMoveMembers => 'Přesouvat členy';

  @override
  String get permissionMoveMembersDescription =>
      'Přetáhněte členy mezi kanály, ke kterým mají přístup.';

  @override
  String get permissionSetVoiceRegion => 'Nastavit hlasový region';

  @override
  String get permissionManageThreads => 'Spravovat vlákna';

  @override
  String get permissionManageThreadsDescription =>
      'Přejmenovávat, archivovat, zamykat a mazat vlákna, nastavovat jejich pomalý režim a zobrazovat soukromá vlákna.';

  @override
  String get permissionCreatePublicThreads => 'Vytvářet veřejná vlákna';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Zakládat vlákna, která vidí každý, kdo může zobrazit kanál.';

  @override
  String get permissionCreatePrivateThreads => 'Vytvářet soukromá vlákna';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Zakládat vlákna jen pro pozvané.';

  @override
  String get permissionSendMessagesInThreads => 'Odesílat zprávy ve vláknech';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Posílat zprávy ve vláknech a příspěvcích ve fórech.';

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
  String get threadErrorArchived => 'Toto vlákno je archivované.';

  @override
  String get threadErrorLocked =>
      'Toto vlákno je zamčené. Psát do něj nebo ho znovu otevřít mohou jen moderátoři.';

  @override
  String get threadErrorAlreadyCreated => 'K této zprávě už vlákno existuje.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Tato komunita dosáhla limitu aktivních vláken.';

  @override
  String get threadErrorMaxMembers => 'Toto vlákno dosáhlo limitu členů.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'V tomto fóru může být připnutý jen jeden příspěvek.';

  @override
  String get threadErrorMaxForumTags => 'Fórum může mít nejvýše 20 štítků.';

  @override
  String get threadErrorTagNamesUnique => 'Názvy štítků musí být jedinečné.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Než začnete štítky vyžadovat, přidejte štítek, který může použít každý.';

  @override
  String get threadErrorTagRequired =>
      'Vyberte pro tento příspěvek alespoň jeden štítek.';

  @override
  String get threadErrorUnknownTag => 'Jeden z vybraných štítků už neexistuje.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Toto nastavení oznámení nelze pro vlákno použít.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Příspěvky se stále indexují. Zkuste to za chvíli znovu.';

  @override
  String get threadErrorInvalidChannelType =>
      'Tato akce v tomto kanálu není dostupná.';

  @override
  String get threadCreate => 'Vytvořit vlákno';

  @override
  String get threadName => 'Název vlákna';

  @override
  String get threadNameRequired => 'Pojmenujte vlákno.';

  @override
  String get threadNewThreadPlaceholder => 'Nové vlákno';

  @override
  String get threadPrivate => 'Soukromé vlákno';

  @override
  String get threadPrivateDescription =>
      'Toto vlákno uvidí pouze lidé, které pozvete, a moderátoři.';

  @override
  String get threadStarterMessage => 'Zpráva';

  @override
  String get threadStarterMessagePlaceholder =>
      'Zadejte zprávu a začněte konverzaci!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Další vlákno můžete založit za $seconds sekund.',
      many: 'Další vlákno můžete založit za $seconds sekundy.',
      few: 'Další vlákno můžete založit za $seconds sekundy.',
      one: 'Další vlákno můžete založit za 1 sekundu.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Vlákno se nepodařilo založit: $detail';
  }

  @override
  String get threadBrowserTitle => 'Vlákna';

  @override
  String get threadBrowserActive => 'Aktivní';

  @override
  String get threadBrowserArchived => 'Uzavřená';

  @override
  String get threadBrowserJoined => 'Připojená';

  @override
  String get threadBrowserOtherActive => 'Ostatní aktivní vlákna';

  @override
  String get threadBrowserPublic => 'Veřejná vlákna';

  @override
  String get threadBrowserPrivate => 'Soukromá vlákna';

  @override
  String get threadBrowserEmpty =>
      'Nejsou tu žádná vlákna. Vlákno je dočasný textový kanál, ve kterém se můžete soustředit na jednu konverzaci.';

  @override
  String get threadBrowserArchivedEmpty => 'Nejsou tu žádná uzavřená vlákna.';

  @override
  String get threadBrowserLoadMore => 'Načíst další';

  @override
  String get threadBrowserSearch => 'Hledat vlákna';

  @override
  String get threadBrowserSearchEmpty => 'Žádná vlákna neodpovídají';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Zkuste jiný název nebo se podívejte na druhou kartu.';

  @override
  String get threadBrowserSearchFailed =>
      'Nepodařilo se prohledat vlákna. Zkuste to později.';

  @override
  String get threadBrowserSearchIndexing =>
      'Vyhledávání se pro tuto komunitu připravuje. Za chvíli to zkusíme znovu…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zpráv',
      many: '$count zprávy',
      few: '$count zprávy',
      one: '1 zpráva',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Některé zmíněné role nebyly do tohoto vlákna přidány.';

  @override
  String get threadMembers => 'Členové vlákna';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count členů',
      many: '$count člena',
      few: '$count členové',
      one: '1 člen',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'K tomuto vláknu se zatím nikdo nepřipojil.';

  @override
  String threadRemoveMember(String name) {
    return 'Odebrat $name z vlákna';
  }

  @override
  String get threadJoin => 'Připojit se k vláknu';

  @override
  String get threadLeave => 'Opustit vlákno';

  @override
  String get threadJoinNotice =>
      'Připojte se k tomuto vláknu, abyste ho mohli sledovat v seznamu kanálů a dostávat oznámení.';

  @override
  String get threadArchivedNotice =>
      'Toto vlákno je uzavřené. Odesláním zprávy se znovu otevře.';

  @override
  String get threadLockedNotice =>
      'Toto vlákno je uzamčené. Zprávy mohou posílat pouze moderátoři.';

  @override
  String get threadArchive => 'Uzavřít vlákno';

  @override
  String get threadUnarchive => 'Znovu otevřít vlákno';

  @override
  String get threadLock => 'Zamknout vlákno';

  @override
  String get threadUnlock => 'Odemknout vlákno';

  @override
  String get threadDelete => 'Smazat vlákno';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Opravdu chcete smazat $threadName? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get threadDeleted => 'Vlákno smazáno';

  @override
  String get threadMarkAsRead => 'Označit jako přečtené';

  @override
  String get threadMute => 'Ztlumit vlákno';

  @override
  String get threadUnmute => 'Zrušit ztlumení vlákna';

  @override
  String get threadMuted => 'Vlákno ztlumeno';

  @override
  String get threadUnmuted => 'Ztlumení vlákna zrušeno';

  @override
  String get threadNotificationSettings => 'Nastavení oznámení';

  @override
  String get threadNotificationParentDefault =>
      'Použít výchozí nastavení kanálu';

  @override
  String get threadCopyLink => 'Kopírovat odkaz';

  @override
  String get threadCopyId => 'Kopírovat ID vlákna';

  @override
  String get threadMoreOptions => 'Další možnosti';

  @override
  String get threadSettings => 'Nastavení vlákna';

  @override
  String get threadSettingsSaved => 'Nastavení vlákna uloženo';

  @override
  String get threadAutoArchive => 'Skrýt po nečinnosti';

  @override
  String get threadAutoArchiveDescription =>
      'Po této době nečinnosti se vlákno přestane zobrazovat v seznamu kanálů.';

  @override
  String get threadDefaultAutoArchive => 'Výchozí skrytí po nečinnosti';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Po této době nečinnosti se nová vlákna přestanou zobrazovat v seznamu kanálů.';

  @override
  String get threadDefaultSlowmode => 'Výchozí pomalý režim vláken';

  @override
  String get threadAutoArchiveOneHour => '1 hodina';

  @override
  String get threadAutoArchiveOneDay => '24 hodin';

  @override
  String get threadAutoArchiveThreeDays => '3 dny';

  @override
  String get threadAutoArchiveOneWeek => '1 týden';

  @override
  String get threadInvitable => 'Povolit zvaní komukoli';

  @override
  String get threadInvitableDescription =>
      'Členové tohoto soukromého vlákna mohou přidávat další lidi.';

  @override
  String threadStartedBy(String name) {
    return 'Zahájeno uživatelem $name';
  }

  @override
  String get threadStarterDeleted => 'Původní zpráva byla smazána.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username založil(a) vlákno: $threadLink. Zobrazit $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'všechna vlákna';

  @override
  String get systemThreadCreatedThreadFallback => 'vlákno';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username založil(a) vlákno.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Zatím žádné vlastní emotikony.';

  @override
  String get guildSettingsStickersEmpty => 'Ještě žádné vlastní nálepky.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Ověření členů';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Zvolte, co musí mít členové, než budou moct přispívat nebo posílat přímé zprávy členům komunity.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Členové s rolemi mohou tyto kontroly obejít. Pro veřejné prostory doporučujeme povolit ověření.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Komunity uvedené v sekci „Prozkoumat“ potřebují alespoň ověření e-mailu. Dokud je vaše komunita uvedena v sekci „Prozkoumat“, nemůžete vybrat „Žádné“.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Obsah pro dospělé a upozornění na obsah';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Nastavte označování obsahu pro dospělé a volitelná varování před obsahem pro členy.';

  @override
  String get guildSettingsModerationMatureToggle => 'Obsah pro dospělé';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Označte tuto komunitu jako obsahující obsah pro dospělé.';

  @override
  String get guildSettingsVerificationNone => 'Žádné';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Ověření není vyžadováno.';

  @override
  String get guildSettingsVerificationLow => 'Nízká';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Vyžaduje ověřenou e-mailovou adresu.';

  @override
  String get guildSettingsVerificationMedium => 'Střední';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Vyžaduje ověřenou e-mailovou adresu a účet starý alespoň 5 minut.';

  @override
  String get guildSettingsVerificationHigh => 'Vysoká';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Vyžaduje vše ze střední úrovně a navíc členství v komunitě po dobu alespoň 10 minut.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Sledujte akce moderátorů napříč komunitou.';

  @override
  String get guildSettingsAuditLogEmpty => 'Zatím žádné záznamy';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Akce moderování a změny komunity se zobrazí zde.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Všichni uživatelé';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Všechny akce';

  @override
  String get guildSettingsAuditLogNoReason => 'Nebyl uveden žádný důvod.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Neznámý uživatel';

  @override
  String get guildSettingsAuditLogReason => 'Důvod';

  @override
  String get guildSettingsAuditLogSomeone => 'někdo';

  @override
  String get guildSettingsAuditLogSomething => 'něco';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'neznámá entita';

  @override
  String get guildSettingsAuditLogNothing => 'nic';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Neznámý cíl';

  @override
  String get auditLogActionGuildUpdate => 'Komunita aktualizována';

  @override
  String get auditLogActionChannelCreate => 'Kanál vytvořen';

  @override
  String get auditLogActionChannelUpdate => 'Kanál aktualizován';

  @override
  String get auditLogActionChannelDelete => 'Kanál smazán';

  @override
  String get auditLogActionThreadCreate => 'Vlákno vytvořeno';

  @override
  String get auditLogActionThreadUpdate => 'Vlákno aktualizováno';

  @override
  String get auditLogActionThreadDelete => 'Vlákno smazáno';

  @override
  String get auditLogActionChannelOverwriteCreate => 'Přepsání kanálu přidáno';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Přepsání kanálu aktualizováno';

  @override
  String get auditLogActionChannelOverwriteDelete => 'Přepsání kanálu odebráno';

  @override
  String get auditLogActionMemberKick => 'Člen vyhozen';

  @override
  String get auditLogActionMemberPrune => 'Členové pročištěni';

  @override
  String get auditLogActionMemberBanAdd => 'Člen zabanován';

  @override
  String get auditLogActionMemberBanRemove => 'Ban člena zrušen';

  @override
  String get auditLogActionMemberUpdate => 'Člen upraven';

  @override
  String get auditLogActionMemberRoleUpdate => 'Role člena upraveny';

  @override
  String get auditLogActionMemberMove => 'Člen přesunut';

  @override
  String get auditLogActionMemberDisconnect => 'Člen odpojen';

  @override
  String get auditLogActionBotAdd => 'Bot přidán';

  @override
  String get auditLogActionRoleCreate => 'Role vytvořena';

  @override
  String get auditLogActionRoleUpdate => 'Role aktualizována';

  @override
  String get auditLogActionRoleDelete => 'Role smazána';

  @override
  String get auditLogActionInviteCreate => 'Pozvánka vytvořena';

  @override
  String get auditLogActionInviteUpdate => 'Pozvánka aktualizována';

  @override
  String get auditLogActionInviteDelete => 'Pozvánka smazána';

  @override
  String get auditLogActionWebhookCreate => 'Webhook vytvořen';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook aktualizován';

  @override
  String get auditLogActionWebhookDelete => 'Webhook smazán';

  @override
  String get auditLogActionEmojiCreate => 'Emoji vytvořeno';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji aktualizováno';

  @override
  String get auditLogActionEmojiDelete => 'Emoji smazáno';

  @override
  String get auditLogActionStickerCreate => 'Samolepka vytvořena';

  @override
  String get auditLogActionStickerUpdate => 'Samolepka aktualizována';

  @override
  String get auditLogActionStickerDelete => 'Samolepka smazána';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Zpráva smazána';

  @override
  String get auditLogActionMessageBulkDelete => 'Zprávy smazány';

  @override
  String get auditLogActionMessagePin => 'Zpráva připnuta';

  @override
  String get auditLogActionMessageUnpin => 'Zpráva odepnuta';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor aktualizoval nastavení komunity.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor vytvořil kanál $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor aktualizoval kanál $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor smazal kanál $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor založil vlákno $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor aktualizoval vlákno $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor smazal vlákno $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor přidal oprávnění kanálu pro $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor přidal oprávnění kanálu pro $target v kanálu $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor aktualizoval oprávnění kanálu pro $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor aktualizoval oprávnění kanálu pro $target v kanálu $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor odebral oprávnění kanálu pro $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor odebral oprávnění kanálu pro $target v kanálu $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor vyhodil uživatele $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor zabanoval uživatele $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor zrušil ban uživatele $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor upravil uživatele $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor upravil role uživatele $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor pročistil neaktivní členy.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor pročistil členy neaktivní $days dní.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor přesunul uživatele $target do jiného hlasového kanálu.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor přesunul uživatele $target do kanálu $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor odpojil uživatele $target z hlasového kanálu.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor přidal bota $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor vytvořil roli $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor aktualizoval roli $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor smazal roli $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor vytvořil pozvánku $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor vytvořil pozvánku $target do kanálu $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor aktualizoval pozvánku $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor aktualizoval pozvánku $target do kanálu $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor smazal pozvánku $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor smazal pozvánku $target do kanálu $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor vytvořil webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor aktualizoval webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor odstranil webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor přidal emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor aktualizoval emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor odstranil emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor přidal samolepku $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor aktualizoval samolepku $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor odstranil samolepku $target.';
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
    return '$actor smazal zprávu.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor smazal zprávu v kanálu $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor smazal více zpráv.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor smazal $count zpráv.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor smazal více zpráv v kanálu $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor smazal $count zpráv v kanálu $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor připnul zprávu.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor připnul zprávu v kanálu $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor odepnul zprávu.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor odepnul zprávu v kanálu $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor provedl auditní akci na $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Aktualizováno $field z $oldValue na $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Nastaveno $field na $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Vymazáno $field (bylo $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Aktualizováno $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Přejmenováno společenství na $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Aktualizována ikona společenství.';

  @override
  String get auditLogChangePausedInvites => 'Pozvánky pozastaveny.';

  @override
  String get auditLogChangeResumedInvites => 'Pozvánky obnoveny.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Oddělený banner zapnut.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'Oddělený banner vypnut.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Povoleny flexibilní názvy textových kanálů.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Flexibilní názvy textových kanálů již nejsou povoleny.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Korunka vlastníka komunity skryta.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Korunka vlastníka komunity se opět zobrazuje.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Ostatním povoleno klonovat emoji této komunity.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Ostatní již nemohou klonovat emoji této komunity.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Ostatním povoleno klonovat samolepky této komunity.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Ostatní již nemohou klonovat samolepky této komunity.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Přejmenován kanál na $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Vymazáno téma.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Aktualizováno téma na $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Povoleno zralé obsah.';

  @override
  String get auditLogChangeDisabledMatureContent => 'Zakázáno zralé obsah.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Nastavena přezdívka na $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Odstraněna přezdívka $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Uživatel umlčen.';

  @override
  String get auditLogChangeUnmutedMember => 'Uživatel odmlčen.';

  @override
  String get auditLogChangeDeafenedMember => 'Uživatel ohlušen.';

  @override
  String get auditLogChangeUndeafenedMember => 'Uživatel odohlušen.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Přidány role $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Odebrány role $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Ikona role nastavena na $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Změněna ikona role z $oldEmoji na $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Odebrána ikona role';

  @override
  String get auditLogChangeRoleIconSet => 'Nastavena vlastní ikona role';

  @override
  String get auditLogChangeRoleIconChanged => 'Změněna vlastní ikona role';

  @override
  String get auditLogChangeRoleIconRemoved => 'Odebrána vlastní ikona role';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanál: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Zpráva: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Pozváno kým $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazány $count zprávy.',
      one: 'Smazána $count zpráva.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odstraněni $count členové.',
      one: 'Odstraněn $count člen.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'Toto pozvání nikdy nevyprší.';

  @override
  String get auditLogOptionTemporaryMembership => 'Uděluje dočasné členství.';

  @override
  String get auditLogOptionPermanentMembership => 'Uděluje trvalé členství.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Zobrazte a spravujte všechny webhooky nakonfigurované v rámci vaší komunity.';

  @override
  String get guildSettingsWebhooksEmpty => 'Žádné webhooky';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Tato komunita zatím nemá žádné webhooky. Přejděte na $channelSettingsPath a vytvořte jeden.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'K zobrazení a úpravě webhooků pro tuto komunitu potřebujete oprávnění „$permission“.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Nepodařilo se načíst webhooky';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Při načítání webhooků došlo k chybě. Zkuste to znovu.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooky aktualizovány';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nepodařilo se aktualizovat webhooky';

  @override
  String get guildSettingsUnknownChannel => 'Neznámý kanál';

  @override
  String get guildSettingsCopiedUrl => 'Adresa URL zkopírována do schránky';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Zařaďte svou komunitu do sekce „Prozkoumat“, aby ji ostatní mohli najít a připojit se k ní.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Nedostatek členů';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count členů',
      many: '$count člena',
      few: '$count členy',
      one: '$count člena',
    );
    return 'Vaše komunita musí mít alespoň $_temp0, aby mohla být uvedena v sekci „Prozkoumat“.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Stav:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Čekající';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Schváleno';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Odmítnuto';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Odebráno';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Důvod: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Vaše komunita je uvedena v sekci „Prozkoumat“. Níže můžete upravit údaje v záznamu nebo ho stažením odstranit.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Vaše žádost čeká na posouzení. Stále můžete upravovat údaje v záznamu nebo žádost stáhnout.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Vyberte kategorii, která nejlépe popisuje vaši komunitu. Můžete to kdykoli změnit.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Hlavní jazyk';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Jazyk, kterým mluví většina vaší komunity. Používá se k filtrování výsledků v sekci „Prozkoumat“.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Popis';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Popište, o čem je vaše komunita';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Je vyžadován popis.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Popis musí mít alespoň $minLength znaků.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Popis nesmí být delší než $maxLength znaků.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Vlastní štítky';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Až $maxTags štítků pomůže lidem najít vaši komunitu. Zobrazují se, když lidé vyhledávají v sekci „Prozkoumat“.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Přidejte štítek a stiskněte Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Přidat';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Odebrat značku $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Nepodařilo se přidat štítek';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Štítky musí mít 2 až $maxLength znaků a musí být alfanumerické.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Můžete přidat pouze $maxTags značek.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Použít';

  @override
  String get guildSettingsDiscoverySave => 'Uložit';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Stáhnout žádost';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Žádost o zařazení do sekce „Prozkoumat“ odeslána';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Záznam v sekci „Prozkoumat“ aktualizován';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Žádost o zařazení do sekce „Prozkoumat“ stažena';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Žádost se nepodařilo stáhnout';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Zkuste to znovu za chvíli.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Hledat podle uživatelského jména nebo ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count členů';
  }

  @override
  String get guildMembersRecentTitle => 'Nedávní členové';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Zobrazuje se $displayedCount z celkového počtu $totalCount členů';
  }

  @override
  String get guildMembersSort => 'Seřadit';

  @override
  String get guildSettingsMembersSortNewest => 'Nejnovější nahoře';

  @override
  String get guildMembersSortOldest => 'Nejstarší napřed';

  @override
  String get guildMembersColumnName => 'Název';

  @override
  String get guildMembersColumnMemberSince => 'Členem od';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Registrace ve službě $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Způsob připojení';

  @override
  String get guildMembersColumnRoles => 'Role';

  @override
  String get guildMembersFilterMemberSince => 'Filtrovat podle data připojení';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtrovat podle data vytvoření účtu';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filtrovat podle způsobu připojení';

  @override
  String get guildMembersFilterRoles => 'Filtrovat podle rolí';

  @override
  String get guildMembersFilterAll => 'Vše';

  @override
  String get guildMembersFilterPast1Hour => 'Poslední hodina';

  @override
  String get guildMembersFilterPast24Hours => 'Posledních 24 hodin';

  @override
  String get guildMembersFilterPast7Days => 'Posledních 7 dní';

  @override
  String get guildMembersFilterPast2Weeks => 'Poslední 2 týdny';

  @override
  String get guildMembersFilterPast3Weeks => 'Poslední 3 týdny';

  @override
  String get guildMembersFilterPast4Weeks => 'Poslední 4 týdny';

  @override
  String get guildMembersFilterPast3Months => 'Poslední 3 měsíce';

  @override
  String get guildMembersFilterCustomRange => 'Vlastní rozsah...';

  @override
  String get guildMembersDateRangeTitle => 'Vlastní rozmezí dat';

  @override
  String get guildMembersDateAfter => 'Po datu';

  @override
  String get guildMembersDateBefore => 'Před datem';

  @override
  String get guildMembersClearAll => 'Vymazat vše';

  @override
  String get guildMembersRowsPerPage => 'Řádků na stránku';

  @override
  String get guildMembersEmptySearch => 'Nikdo neodpovídá tomuto hledání.';

  @override
  String get guildMembersLoadError =>
      'Při načítání členů se něco pokazilo. Zkuste to prosím později.';

  @override
  String get guildMembersIndexing => 'Indexuji členy…';

  @override
  String get guildMembersJoinSourceCreator => 'Tvůrce komunity';

  @override
  String get guildMembersJoinSourceInvite => 'Pozvat';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Pozvánka ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Pozván/a od $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Vlastní odkaz na pozvánku';

  @override
  String get guildMembersJoinSourceBotInvite => 'Pozvánka bota';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Správce platformy';

  @override
  String get guildMembersJoinSourceDiscovery => 'Prozkoumat';

  @override
  String get guildMembersJoinMethodUnknown => 'Neznámý';

  @override
  String get guildMembersCommunityOwner => 'Vlastník komunity';

  @override
  String get guildMembersViewAllRoles => 'Zobrazit všechny role';

  @override
  String get guildMembersJoinedJustNow => 'Právě teď';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count minutami',
      one: 'před 1 minutou',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count hodinami',
      one: 'před hodinou',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Členové';

  @override
  String get guildSettingsInvitesTitle => 'Pozvánky';

  @override
  String get guildSettingsInvitesDescription =>
      'Zobrazit všechny pozvánky pro tuto komunitu. Chcete-li vytvořit novou pozvánku, přejděte na kanál a použijte tlačítko pozvat.';

  @override
  String get guildSettingsInvitesEmpty => 'Žádné odkazy na pozvánky';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Tato komunita zatím nemá žádné odkazy k pozvání. Přejděte na kanál a vytvořte pozvánku, abyste mohli pozvat lidi.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Nepodařilo se načíst pozvánky';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Při načítání pozvánek došlo k chybě. Zkuste to znovu.';

  @override
  String get guildSettingsInvitesTryAgain => 'Zkusit znovu';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Zobrazit datum vytvoření místo data vypršení platnosti';

  @override
  String get guildSettingsInvitesPauseInvites => 'Pozastavit pozvánky';

  @override
  String get guildSettingsInvitesEnableInvites => 'Povolit pozvánky';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Pozastavit pozvánky pro tuto komunitu';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Povolit pozvánky pro tuto komunitu';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Pozastavit pozvánky? Noví uživatelé se nebudou moct připojit přes odkazy na pozvánky, dokud je znovu nepovolíte. Stávající členové nebudou ovlivněni.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Povolit pozvánky? Uživatelé se budou moci znovu připojit k této komunitě pomocí odkazů na pozvánky.';

  @override
  String get guildSettingsInvitesPause => 'Pozastavit';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Pozvánky pro tuto komunitu jsou pozastaveny.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Pozvánky jsou pozastaveny, protože aplikace $productName zjistila možný nájezd. Noví uživatelé se teď nemohou připojit.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Autor pozvánky:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanál:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kód:';

  @override
  String get guildSettingsInvitesLabelUses => 'Použití:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Vytvořeno:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Vyprší:';

  @override
  String get guildSettingsInvitesUnknown => 'Neznámý';

  @override
  String get guildSettingsInvitesNoCategory => 'Bez kategorie';

  @override
  String get guildSettingsInvitesExpired => 'Vypršela platnost';

  @override
  String get guildSettingsInvitesNever => 'Nikdy';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopírovat odkaz na pozvánku';

  @override
  String get guildSettingsInvitesRevoke => 'Zrušit pozvánku';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nepodařilo se zrušit pozvánku';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Odkaz může být stále funkční. Zkuste to prosím za chvíli znovu.';

  @override
  String get guildSettingsBansDescription =>
      'Zobrazit a spravovat zabanované uživatele.';

  @override
  String get guildSettingsBansSearchHint => 'Hledat bany';

  @override
  String get guildSettingsBansEmpty => 'Žádní zabanovaní uživatelé.';

  @override
  String get guildSettingsBanExpiresLabel => 'Vyprší';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nebyly nalezeny žádné bany odpovídající vašemu hledání.';

  @override
  String get guildSettingsBanDetailsTitle => 'Podrobnosti o banu';

  @override
  String get guildSettingsBanViewDetails => 'Zobrazit podrobnosti';

  @override
  String get guildSettingsBannedOn => 'Ban udělen dne';

  @override
  String get guildSettingsBannedBy => 'Ban udělil(a)';

  @override
  String get guildSettingsRevokeBanTitle => 'Zrušit ban';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Opravdu chcete zrušit ban pro $displayName? Bude se moci znovu připojit ke komunitě.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Ban pro $displayName zrušen';
  }

  @override
  String get guildSettingsCommunitySettings => 'Nastavení komunity';

  @override
  String get guildSettingsDeleteCommunity => 'Smazat komunitu';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Opravdu chcete smazat tuto komunitu? Tuto akci nelze vrátit zpět. Všechny kanály, zprávy a nastavení budou trvale smazány.';

  @override
  String get guildSettingsCommunityDeleted => 'Komunita smazána';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nepodařilo se smazat tuto komunitu';

  @override
  String get guildSettingsCategoryExpressions => 'Výrazy';

  @override
  String get guildSettingsCategoryCommunity => 'Komunita';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrace';

  @override
  String get guildSettingsCategoryPeople => 'Lidé';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Vizuální identita';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Aktualizujte ikonu, název, banner a pozadí pozvánky';

  @override
  String get guildSettingsOverviewBannerUpload => 'Nahrát banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Nastavení neaktivity';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Nastavit AFK kanál a časový limit';

  @override
  String get guildSettingsOverviewSystemTitle => 'Systém a uvítání';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Vybrat cíl pro systémové a uvítací zprávy';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Výchozí oznámení';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Komunity s více než 250 lidmi jsou automaticky přepnuty na nastavení „Pouze zmínky“. Původní nastavení se zachová a obnoví se, pokud počet členů komunity klesne pod 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Povolit flexibilní názvy textových kanálů';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Skrýt korunku vlastníka komunity';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Odpojený banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Zobrazí banner v samostatné sekci pod záhlavím komunity.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Nahrát ikonu';

  @override
  String get guildSettingsOverviewRemoveImage => 'Odebrat';

  @override
  String get guildSettingsOverviewSplashTitle => 'Pozadí pozvánky';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Pozadí vložené pozvánky v chatu';

  @override
  String get guildSettingsOverviewUploadBackground => 'Nahrát pozadí';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Žádný banner komunity';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Žádné pozadí pozvánky';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Náhled';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Podívejte se, jak vaše pozvánka vypadá pro návštěvníky.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Názvy textových kanálů';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Korunka vlastníka komunity';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Nastavte, zda se vedle vlastníka komunity zobrazí ikona koruny';

  @override
  String get guildSettingsSplashCardAlignment => 'Zarovnání karty';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Na střed';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Vlevo';

  @override
  String get guildSettingsSplashAlignmentRight => 'Vpravo';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Platí pouze na dostatečně širokých obrazovkách.';

  @override
  String get permissionReadMessageHistory => 'Číst historii zpráv';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Změnit, co mohou vidět uživatelé bez oprávnění „$permission“';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Použijte vyhrazené modální okno k nastavení prahu historie zpráv pro členy, kteří nemají oprávnění $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Otevřít nastavení časové hranice historie zpráv';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Časová hranice historie zpráv';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Zapnout časovou hranici historie zpráv';

  @override
  String get guildSettingsMessageHistoryThresholdDate =>
      'Datum zpřístupnění historie';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Členové bez oprávnění Číst historii zpráv si mohou prohlížet zprávy odeslané po tomto datu.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Časová hranice historie zpráv aktualizována';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Povolit velká písmena a mezery v názvech textových kanálů. Při vypnutí mohou názvy obsahovat pouze malá písmena, spojovníky a podtržítka.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Skryje ikonu koruny vedle vlastníka komunity na všech místech.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animované ikony vyžadují funkci komunity Animovaná ikona.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animované bannery vyžadují funkci komunity Animovaný banner.';

  @override
  String get guildSettingsAfkChannel => 'Kanál pro neaktivní uživatele (AFK)';

  @override
  String get guildSettingsAfkChannelHint =>
      'Přesunout členy do tohoto kanálu, když jsou AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Žádný AFK kanál';

  @override
  String get guildSettingsAfkTimeout => 'Časový limit neaktivity';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuta';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minut';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minut';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minut';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 hodina';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get guildSettingsSystemChannel => 'Cílový kanál';

  @override
  String get guildSettingsSystemChannelHint =>
      'Zprávy s uvítáním a systémové zprávy se zobrazí zde.';

  @override
  String get guildSettingsNoSystemChannel => 'Žádný systémový kanál';

  @override
  String get guildSettingsHideJoinMessages => 'Skrýt zprávy o připojení';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Potlačí zprávy o připojení v cílovém kanálu.';

  @override
  String get guildSettingsDefaultNotifications => 'Výchozí nastavení oznámení';

  @override
  String get guildSettingsNotificationsAll => 'Všechny zprávy';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Upozornit na všechny zprávy';

  @override
  String get guildSettingsNotificationsMentions => 'Pouze zmínky';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Upozornit pouze na zmínky';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max 10 MB. Minimum: 960×540 px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max 10 MB. Minimum: 960×540 px (16:9). Zobrazuje se ve vkládaných odkazech v chatu.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtrování obsahu';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Automaticky kontrolovat zprávy na explicitní obsah v kanálech, které nejsou označeny jako určené pro dospělé.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Komunity uvedené v sekci „Prozkoumat“ musí kontrolovat zprávy všech členů. Dokud je vaše komunita uvedena v sekci „Prozkoumat“, toto nastavení nemůžete změnit.';

  @override
  String get guildSettingsContentFilterOff => 'Vypnuto';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Nechte komunitu, ať se moderuje sama';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Filtrovat zprávy členů bez rolí';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Doporučeno pro většinu komunit';

  @override
  String get guildSettingsContentFilterAll => 'Filtrovat zprávy všech členů';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maximální ochrana pro prostory vhodné pro rodiny';

  @override
  String get guildSettingsContentWarningToggle =>
      'Zobrazit upozornění na obsah';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Přepíná výzvu k souhlasu před vstupem do jakéhokoli kanálu.';

  @override
  String get guildSettingsContentWarningText => 'Vlastní text upozornění';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Obsahuje citlivý obsah.';

  @override
  String get guildSettingsModeration2faTitle => 'Požadavek na 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Vyžadujte dvoufaktorové ověření pro moderátory, než budou moci zabanovat, vyhodit, ztlumit nebo odstranit zprávy.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Vyžadovat dvoufaktorové ověřování pro moderátorské zásahy';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Pro změnu tohoto nastavení zapněte na svém účtu dvoufaktorové ověřování';

  @override
  String get guildSettingsEmojiSearchHint => 'Hledat emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Nahrát emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Sloty na emoji';

  @override
  String get guildSettingsEmojiDropZone => 'Přetáhněte sem soubory emoji';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nepodařilo se načíst emoji. Zkuste to prosím později.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nebylo nalezeno žádné emoji odpovídající vašemu hledání.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Dosáhli jste maximálního počtu emoji. Chcete-li uvolnit místo, odstraňte některé stávající emoji.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Názvy emoji musí mít alespoň 2 znaky a mohou obsahovat písmena, čísla a podtržítka. Emoji musí být menší než $maxSize. Statické obrázky se automaticky zmenší na 128 × 128 pixelů a zkomprimují. Animované emoji a soubory SVG musí limit splňovat už před nahráním.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Některé emoji nebylo možné přidat';

  @override
  String get guildSettingsEmojiRenameTitle => 'Přejmenovat emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 znaků, písmena, čísla, podtržítka.';

  @override
  String get guildSettingsEmojiColumnName => 'Název';

  @override
  String get guildSettingsEmojiColumnUploader => 'Nahráno uživatelem';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Smazat emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Smazat :$name:? Nelze vrátit zpět.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Vymazat toto emoji z úložiště a CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Název emoji musí mít alespoň 2 znaky';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Název emoji může mít maximálně 32 znaků';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Neplatný název emoji';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nepodařilo se přejmenovat toto emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Toto emoji se nepodařilo smazat';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Povolit ostatním klonovat vaše emoji';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Když je tato funkce zapnutá, členové jiných komunit můžou používat zkratku \"Klonovat\" na jedno kliknutí u vašich vlastních emoji. To jim ale nezabrání v tom, aby si obrázek uložili a nahráli ho sami.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Povolit ostatním klonovat vaše nálepky';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Když je tato funkce zapnutá, členové jiných komunit můžou použít zkratku \"Klonovat\" jedním kliknutím v aplikaci na vaše vlastní nálepky. To jim ale nebrání v tom, aby si obrázek uložili a nahráli ho sami.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Tuto možnost mohou změnit pouze členové s oprávněním „$permission“.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nepodařilo se aktualizovat klonování emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nepodařilo se aktualizovat klonování samolepek';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Neanimované emotikony ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animované emotikony ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Hledat samolepky';

  @override
  String get guildSettingsStickerSlotsTitle => 'Místa pro samolepky';

  @override
  String get guildSettingsStickerUploadTitle => 'Nahrát samolepku';

  @override
  String get guildSettingsStickerDropZone =>
      'Přetáhněte sem soubor se samolepkou (vždy jen jeden)';

  @override
  String get guildSettingsStickerDensity => 'Hustota samolepek';

  @override
  String get guildSettingsStickerDensityCozy => 'Útulné';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompaktní';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Nepodařilo se načíst samolepky';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Při načítání samolepek došlo k chybě. Zkuste to znovu.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nebyly nalezeny žádné samolepky odpovídající vašemu hledání.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Dosáhli jste maximálního počtu samolepek. Chcete-li uvolnit místo, smažte některé stávající samolepky.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Samolepky jsou uloženy ve velikosti 320x320 pixelů a musí být menší než $maxSize. Statické obrázky se automaticky upraví a komprimují. Animované samolepky a SVG soubory musí již odpovídat limitu.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Přidat samolepku';

  @override
  String get guildSettingsStickerEditTitle => 'Upravit samolepku';

  @override
  String get guildSettingsStickerNameLabel => 'Název';

  @override
  String get guildSettingsStickerNameHint => 'Moje super samolepka';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Popis';

  @override
  String get guildSettingsStickerDescriptionHint => 'Popište samolepku';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Štítky ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Přidat štítek';

  @override
  String get guildSettingsStickerTagAdd => 'Přidat';

  @override
  String get guildSettingsStickerNameRequired => 'Je potřeba zadat název';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Název musí mít alespoň 2 znaky';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Název musí mít maximálně 30 znaků';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Popis musí mít maximálně 500 znaků';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nepodařilo se vytvořit tuto samolepku';

  @override
  String get guildSettingsStickerDeleteTitle => 'Smazat samolepku';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Smazat „$name“? Nelze vrátit zpět.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Vymazat tuto samolepku z úložiště a CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nepodařilo se odstranit tento sticker';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Chcete-li vytvořit webhook, otevřete $channelSettingsPath. Všechny existující webhooky můžete zde stále upravovat a organizovat.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Zabanovaní uživatelé';

  @override
  String get guildSettingsInvitesTableInviter => 'Autor pozvánky';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanál';

  @override
  String get guildSettingsInvitesTableCode => 'Kód';

  @override
  String get guildSettingsInvitesTableUses => 'Použití';

  @override
  String get guildSettingsInvitesTableCreated => 'Vytvořeno';

  @override
  String get guildSettingsInvitesTableExpires => 'Vyprší';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtrovat podle uživatele';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtrovat podle akce';

  @override
  String get createDm => 'Vytvořit soukromou konverzaci';

  @override
  String get createGroupDm => 'Vytvořit skupinovou konverzaci';

  @override
  String get createDmNewMessage => 'Nová zpráva';

  @override
  String get createDmSelectFriends => 'Vybrat přátele';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Vyberte přátele, kterým chcete poslat zprávu.';

  @override
  String get createDmSearchFriends => 'Hledat přátele';

  @override
  String get createDmNoFriendsFound => 'Žádní přátelé nenalezeni';

  @override
  String get createDmNoFriendsYet => 'Ještě nemáte žádné přátele';

  @override
  String get createDmClaimToStartDms =>
      'Pro zahájení soukromých konverzací dokončete registraci účtu.';

  @override
  String get createDmVerifyToStartDms =>
      'Ověřte svůj e-mail, abyste mohli zahajovat soukromé konverzace.';

  @override
  String get createDmVerifyYourEmail => 'Ověřte svůj e-mail';

  @override
  String get createDmNewGroup => 'Nová skupina';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Vytvořit novou skupinu s uživatelem $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Potvrdit novou skupinu';

  @override
  String get createDmCreateNewGroup => 'Vytvořit novou skupinu';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Odebrat účet $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Už máte skupinu s těmito uživateli. Opravdu chcete vytvořit novou? To je taky v pořádku!';

  @override
  String get createDmNoActivityYet => 'Zatím žádná aktivita';

  @override
  String get createDmSomeUsersCantBeAdded => 'Některé uživatele nelze přidat';

  @override
  String get createDmCreateWithoutThem => 'Vytvořit bez nich';

  @override
  String get createDmUnaddableIntro =>
      'Tyto osoby nelze přidat do této skupinové konverzace:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Vytvořit skupinový DM se zbývajícími $count příjemci a ostatní přeskočit?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nezůstali žádní příjemci, se kterými by bylo možné vytvořit skupinovou konverzaci.';

  @override
  String get createDmUnaddableUserNotFound => 'Uživatel nenalezen';

  @override
  String get createDmUnaddableBlocked =>
      'Tomuto uživateli nemůžete poslat zprávu';

  @override
  String get createDmUnaddableNotFriends => 'Není ve vašem seznamu přátel';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Nepovoluje přidání do skupinových konverzací';

  @override
  String get dmListMessagesTitle => 'Zprávy';

  @override
  String get dmListDirectMessagesTitle => 'Přímé zprávy';

  @override
  String get dmListFriendsButton => 'Přátelé';

  @override
  String get keybindsSearchShortcuts => 'Hledat zkratky';

  @override
  String get keybindSectionDefaults => 'Výchozí';

  @override
  String get keybindSectionMessages => 'Zprávy';

  @override
  String get keybindSectionNavigation => 'Navigace';

  @override
  String get keybindSectionDragAndDrop => 'Přetáhnout';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Zvuk a video';

  @override
  String get keybindSectionMisc => 'Různé';

  @override
  String get keybindActionShowShortcutsList =>
      'Zobrazit seznam klávesových zkratek';

  @override
  String get keybindActionCopyText => 'Kopírovat text';

  @override
  String get keybindActionMarkUnread => 'Označit jako nepřečtené';

  @override
  String get keybindActionFocusTextarea => 'Přesunout fokus do textového pole';

  @override
  String get keybindActionSwitchCommunities => 'Přepínat mezi komunitami';

  @override
  String get keybindActionSwitchChannels => 'Přepínat mezi kanály';

  @override
  String get keybindActionHistoryBack =>
      'Přejít zpět v historii zobrazených kanálů';

  @override
  String get keybindActionHistoryForward =>
      'Přejít vpřed v historii zobrazených kanálů';

  @override
  String get keybindActionJumpUnreadChannels => 'Přejít na nepřečtené kanály';

  @override
  String get keybindActionJumpMentionChannels =>
      'Přejít mezi nepřečtenými kanály se zmínkami';

  @override
  String get keybindActionJumpCurrentCall => 'Přejít na aktuální hovor';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Přepínat mezi poslední komunitou a Přímými zprávami';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Přepnout na předchozí komunitu nebo Přímé zprávy';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Přepnout na další komunitu nebo Přímé zprávy';

  @override
  String get keybindActionGoToDms => 'Přejít na přímé zprávy';

  @override
  String get keybindActionGoToFirstCommunity => 'Přejít na první komunitu';

  @override
  String get keybindActionGoToSecondCommunity => 'Přejít na druhou komunitu';

  @override
  String get keybindActionGoToThirdCommunity => 'Přejít na třetí komunitu';

  @override
  String get keybindActionGoToFourthCommunity => 'Přejít na čtvrtou komunitu';

  @override
  String get keybindActionGoToFifthCommunity => 'Přejít na pátou komunitu';

  @override
  String get keybindActionGoToSixthCommunity => 'Přejít na šestou komunitu';

  @override
  String get keybindActionGoToSeventhCommunity => 'Přejít na sedmou komunitu';

  @override
  String get keybindActionGoToEighthCommunity => 'Přejít na osmou komunitu';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Zobrazit nebo skrýt rychlé přepínání';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Vytvořit komunitu nebo se k nějaké připojit';

  @override
  String get keybindActionStartDragAndDrop => 'Spustit přetažení';

  @override
  String get keybindActionMove => 'Přesunout';

  @override
  String get keybindActionDropItem => 'Pustit položku';

  @override
  String get keybindActionCancel => 'Zrušit';

  @override
  String get keybindActionMarkCommunityRead =>
      'Označit komunitu jako přečtenou';

  @override
  String get keybindActionMarkChannelRead => 'Označit kanál jako přečtený';

  @override
  String get keybindActionStartGroupDm => 'Založit skupinovou konverzaci';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Zobrazit nebo skrýt připnuté zprávy';

  @override
  String get keybindActionToggleInbox => 'Zobrazit nebo skrýt panel Doručené';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Označit první kanál v doručených zprávách jako přečtený';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Označit všechny kanály v doručených zprávách jako přečtené';

  @override
  String get keybindActionToggleMemberList =>
      'Přepnout seznam členů nebo hlasový chat';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Zobrazit nebo skrýt výběr emoji';

  @override
  String get keybindActionToggleGifPicker => 'Zobrazit nebo skrýt výběr GIFů';

  @override
  String get keybindActionToggleStickerPicker =>
      'Zobrazit nebo skrýt výběr samolepek';

  @override
  String get keybindActionScrollChatUp => 'Posunout chat nahoru';

  @override
  String get keybindActionScrollChatDown => 'Posunout chat dolů';

  @override
  String get keybindActionJumpOldestUnread =>
      'Přejít na nejstarší nepřečtenou zprávu';

  @override
  String get keybindActionFocusComposer => 'Přesunout fokus do textového pole';

  @override
  String get keybindActionUploadFile => 'Nahrát soubor';

  @override
  String get keybindActionCopyChannelLink => 'Kopírovat odkaz na kanál';

  @override
  String get keybindActionSendVoiceMessage => 'Odeslat hlasovou zprávu';

  @override
  String get keybindActionAnswerCall => 'Přijmout příchozí hovor';

  @override
  String get keybindActionDeclineCall => 'Odmítnout příchozí hovor';

  @override
  String get keybindActionStartDmCall =>
      'Zahájit hovor v soukromé nebo skupinové konverzaci';

  @override
  String get keybindActionToggleSoundboard =>
      'Zobrazit nebo skrýt zvukový panel';

  @override
  String get keybindActionToggleCompactCallView =>
      'Rozbalit nebo sbalit kompaktní zobrazení hovoru';

  @override
  String get keybindActionPushToTalkPriority => 'Stisknutím mluvit (priorita)';

  @override
  String get keybindActionVoiceActivityPriority => 'Priorita hlasové aktivity';

  @override
  String get keybindActionOpenHelp => 'Otevřít nápovědu';

  @override
  String get keybindActionSearchMessages => 'Hledat zprávy';

  @override
  String get keybindActionOpenContextMenu => 'Otevřít kontextovou nabídku';

  @override
  String get keybindActionOpenSettings => 'Otevřít nastavení';

  @override
  String get keybindActionOpenThemeStudio =>
      'Otevřít studio motivů v samostatném okně';

  @override
  String get keybindActionZoomIn => 'Přiblížit';

  @override
  String get keybindActionZoomOut => 'Oddálit';

  @override
  String get keybindActionZoomReset => 'Obnovit přiblížení';

  @override
  String get clipboardPasteFailed =>
      'Nepodařilo se vložit. Schránka byla prázdná nebo pro tuto aplikaci zablokovaná.';

  @override
  String get homeQuickActionDms => 'Zprávy';

  @override
  String get assistantNeedsLogin => 'Nejprve otevřete Fluxer a přihlaste se.';

  @override
  String get assistantNotInVoice => 'Nejste v hovoru.';

  @override
  String get assistantNotFound => 'Fluxer to nenašel.';

  @override
  String get assistantDmsDisabled =>
      'Přímé zprávy jsou na této instanci zakázány.';

  @override
  String get assistantFailed => 'Fluxer to nemohl dokončit.';

  @override
  String get assistantOkMuted => 'Mikrofon ztlumen.';

  @override
  String get assistantOkUnmuted => 'Ztlumení mikrofonu zrušeno.';

  @override
  String get assistantOkLeftVoice => 'Opustili jste hlasový kanál.';

  @override
  String get assistantOkJoinedVoice => 'Připojuji se k hlasovému kanálu.';

  @override
  String get assistantOkStartedCall => 'Zahajuji hovor.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Stav nastaven na $status.';
  }

  @override
  String get assistantOkOpened => 'Otevírám Fluxer.';

  @override
  String get assistantOkMessageSent => 'Zpráva odeslána.';

  @override
  String get assistantOkCustomStatusSet => 'Vlastní stav aktualizován.';

  @override
  String get assistantOkCustomStatusCleared => 'Vlastní stav vymazán.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kanál s oznámeními';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Zveřejňujte aktualizace, které mohou ostatní komunity sledovat ve svých vlastních kanálech';

  @override
  String get channelDetailsAnnouncementChannel => 'Kanál s oznámeními';

  @override
  String get channelSettingsAnnouncementChannel => 'Kanál s oznámeními';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Umožní ostatním komunitám sledovat tento kanál a dostávat kopie toho, co publikujete.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Přestat být kanálem s oznámeními?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanálů sleduje tento kanál. Převodem na textový kanál se tato sledování zruší.',
      many:
          '$count kanálu sleduje tento kanál. Převodem na textový kanál se tato sledování zruší.',
      few:
          '$count kanály sledují tento kanál. Převodem na textový kanál se tato sledování zruší.',
      one:
          '$count kanál sleduje tento kanál. Převodem na textový kanál se toto sledování zruší.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Převodem tohoto kanálu na textový kanál se zruší sledování všech kanálů, které ho sledují.';

  @override
  String get channelSettingsConvertChannel => 'Převést';

  @override
  String get channelSettingsConvertFailed =>
      'Nepodařilo se převést tento kanál';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Tento kanál stále sledují jiné kanály. Před převodem tato sledování odstraňte.';

  @override
  String get channelMenuFollow => 'Sledovat kanál';

  @override
  String get channelFollowTitle => 'Sledovat tento kanál';

  @override
  String get channelFollowBody =>
      'Vyberte, kam se mají publikované zprávy odesílat. Kdykoli se můžete odhlásit v nastavení komunity → Webhooky.';

  @override
  String get channelFollowCommunity => 'Komunita';

  @override
  String get channelFollowChannel => 'Kanál';

  @override
  String get channelFollowAgeWarning =>
      'Toto je kanál s věkovým omezením. Aktualizace mohou jít pouze do kanálů s věkovým omezením.';

  @override
  String get channelFollowContentWarning =>
      'Tento kanál má varování o obsahu. Aktualizace lze posílat pouze do kanálů s varováním o obsahu nebo věkovým omezením.';

  @override
  String get channelFollowHiddenHint =>
      'Komunity a kanály, kde nemůžete spravovat webhooky, jsou skryté.';

  @override
  String get channelFollowEmpty =>
      'Nemůžete spravovat webhooky v žádné komunitě. Požádejte administrátora, aby tento kanál sledoval.';

  @override
  String get channelFollowSubmit => 'Sledovat';

  @override
  String get channelFollowFailed => 'Nepodařilo se sledovat tento kanál.';

  @override
  String get channelFollowSuccessTitle => 'Aktualizace jsou na cestě!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Zprávy publikované v $sourceName se zobrazí v #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Rozumím!';

  @override
  String get channelFollowBarrier =>
      'Sledujte tento kanál a dostávejte tato oznámení do kanálu, který si vyberete.';

  @override
  String get channelHeaderFollow => 'Sledovat kanál';

  @override
  String get chatMessagePublish => 'Publikovat';

  @override
  String get chatMessagePublished => 'Publikováno';

  @override
  String get chatMessagePublishConfirmTitle => 'Publikovat zprávu?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Tím se odešle kopie do každého kanálu, který sleduje tento kanál.';

  @override
  String get chatMessagePublishedToast => 'Zpráva publikována';

  @override
  String get chatMessageAlreadyPublished => 'Tato zpráva je již publikována.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nepodařilo se publikovat tuto zprávu';

  @override
  String get chatMessagePublishFailedBody =>
      'Něco se pokazilo. Zkuste to za chvíli znovu.';

  @override
  String get chatMessagePublishLimitTitle => 'Zpomalte';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Znovu můžete publikovat za $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Publikujete příliš rychle. Zkuste to za chvíli znovu.';

  @override
  String get chatMessageDeletePublished =>
      'Tím se také odstraní kopie, které byly odeslány do kanálů, které tento kanál sledují.';

  @override
  String get chatMessageEditPublishedTitle => 'Upravit publikovanou zprávu?';

  @override
  String get chatMessageEditPublishedBody =>
      'Tím se aktualizují kopie, které byly odeslány do kanálů, které tento kanál sledují.';

  @override
  String get chatMessageEditPublishedSave => 'Uložit';

  @override
  String get chatMessageEditLimitTitle => 'Zpomalte';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Tuto zveřejněnou zprávu můžete znovu upravit za $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Tuto publikovanou zprávu upravujete příliš rychle. Zkuste to znovu za chvíli.';

  @override
  String get chatMessageOriginalDeleted => '[Původní zpráva smazána]';

  @override
  String get userTagCommunity => 'Komunita';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username nastavil(a) tento kanál, aby sledoval $source. Zprávy publikované tam se zobrazí zde.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username nastavil(a) tento kanál, aby sledoval $source.';
  }

  @override
  String get publishNudgeNotSent => 'Ještě neodesláno sledujícím.';

  @override
  String get publishNudgeHideForever => 'Znovu nezobrazovat';

  @override
  String get publishNudgeDismiss => 'Zavřít';

  @override
  String get channelSettingsFollowedChannels => 'Sledované kanály';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Kanály s oznámeními, které tento kanál sleduje. Přestaňte sledovat, abyste přestali dostávat kopie.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kanály s oznámeními, které sledují kanály v této komunitě.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Z $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Aktualizace jsou pozastaveny, protože zdrojový kanál již není k dispozici.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Přestat sledovat $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Tento kanál přestane přijímat kopie z daného kanálu s oznámeními.';

  @override
  String get channelSettingsUnfollow => 'Přestat sledovat';

  @override
  String get crosspostCommunityTitle => 'Komunita';

  @override
  String get crosspostGoToCommunity => 'Přejít do komunity';

  @override
  String get crosspostJoinCommunity => 'Připojit se ke komunitě';

  @override
  String get crosspostSourceFailed =>
      'Nepodařilo se načíst tuto komunitu. Zkuste to za chvíli znovu.';

  @override
  String crosspostMembers(int count) {
    return '$count členů';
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
      other: '$count minut',
      many: '$count minuty',
      few: '$count minuty',
      one: '$count minuta',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekund',
      many: '$count sekundy',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nepodporovaný typ kanálu';

  @override
  String get channelUnsupportedBody =>
      'Tato verze aplikace nepodporuje tento typ kanálu.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nepodporovaný kanál';

  @override
  String get forumChannelTypeForum => 'Fórum';

  @override
  String get forumChannelTypeForumDescription =>
      'Příspěvky uspořádané podle témat a štítků';

  @override
  String get forumChannelTypeMedia => 'Média';

  @override
  String get forumChannelTypeMediaDescription =>
      'Příspěvky zaměřené na obrázky a videa';

  @override
  String get forumNewPost => 'Nový příspěvek';

  @override
  String get forumNewMediaPost => 'Nový mediální příspěvek';

  @override
  String get forumSearchPosts => 'Hledat příspěvky';

  @override
  String get forumViewOptions => 'Řazení a zobrazení';

  @override
  String get forumSearchIndexing =>
      'Vyhledávání se pro tuto komunitu ještě připravuje. Příspěvky se tu zobrazí, jakmile bude připraveno.';

  @override
  String get forumNoPosts => 'Zatím tu nejsou žádné příspěvky';

  @override
  String get forumNoPostsHint => 'Buďte první, kdo tu zahájí konverzaci.';

  @override
  String get forumNoSearchResults =>
      'Žádné příspěvky neodpovídají vašemu vyhledávání';

  @override
  String get forumNoSearchResultsHint =>
      'Zkuste jiná slova nebo zrušte filtr štítků.';

  @override
  String get forumCreateFirstPost => 'Vytvořit první příspěvek';

  @override
  String get forumOlderPosts => 'Starší příspěvky';

  @override
  String get forumPostsLoadFailed => 'Příspěvky se nepodařilo načíst.';

  @override
  String get forumRetry => 'Zkusit znovu';

  @override
  String get forumPostPinned => 'Připnuto';

  @override
  String get forumPostLocked => 'Uzamčeno';

  @override
  String get forumPostArchived => 'Archivováno';

  @override
  String get forumPostNewBadge => 'Nové';

  @override
  String get forumPostStarterDeleted => 'Původní zpráva byla smazána.';

  @override
  String get forumPostBlockedAuthor =>
      'Příspěvek od někoho, koho jste zablokovali';

  @override
  String get threadBlockedAuthor => 'Vlákno od někoho, koho jste zablokovali';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nových zpráv',
      one: '$count nová zpráva',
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
  String get forumPostReact => 'Přidat výchozí reakci';

  @override
  String get forumOpenPost => 'Otevřít příspěvek';

  @override
  String get forumEditTags => 'Upravit štítky';

  @override
  String get forumSaveTags => 'Uložit štítky';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyberte nejvýše $count štítků.',
      few: 'Vyberte nejvýše $count štítky.',
      one: 'Vyberte nejvýše 1 štítek.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Připnout příspěvek';

  @override
  String get forumUnpinPost => 'Odepnout příspěvek';

  @override
  String get forumMarkPostRead => 'Označit jako přečtené';

  @override
  String get forumReportPost => 'Nahlásit příspěvek';

  @override
  String get forumCopyPostLink => 'Kopírovat odkaz';

  @override
  String get forumPostGuidelines => 'Pravidla pro příspěvky';

  @override
  String get forumGuidelinesPlaceholder =>
      'Napište lidem, co sem mají přidávat a jak.';

  @override
  String get forumPostTitle => 'Název';

  @override
  String get forumPostMessage => 'Zpráva';

  @override
  String get forumPostMessagePlaceholder =>
      'Napište první zprávu svého příspěvku';

  @override
  String get forumPostMediaPlaceholder => 'Přidat popisek';

  @override
  String get forumPostTags => 'Štítky';

  @override
  String get forumPostTagsRequired => 'Štítky (povinné)';

  @override
  String get forumPostAddMedia => 'Přidat média';

  @override
  String get forumPostAddFile => 'Přidat soubor';

  @override
  String get forumPostRemoveAttachment => 'Odebrat přílohu';

  @override
  String get forumPostSubmit => 'Zveřejnit';

  @override
  String get forumPostTitleRequired => 'Zadejte název příspěvku.';

  @override
  String get forumPostMediaRequired =>
      'Abyste sem mohli přidat příspěvek, přidejte alespoň jeden obrázek nebo video.';

  @override
  String get forumPostContentRequired => 'Napište zprávu nebo přidejte soubor.';

  @override
  String get forumSortLatestActivity => 'Nedávno aktivní';

  @override
  String get forumSortCreationTime => 'Datum zveřejnění';

  @override
  String get forumLayoutList => 'Zobrazení seznamu';

  @override
  String get forumLayoutGallery => 'Zobrazení galerie';

  @override
  String get forumNewPostsUnread => 'Označovat nové příspěvky jako nepřečtené';

  @override
  String get forumNewPostsUnreadDescription =>
      'Označit tento kanál jako nepřečtený, když někdo vytvoří příspěvek.';

  @override
  String get forumPostSlowmode => 'Pomalý režim příspěvků';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Prodleva mezi vytvářením příspěvků. Členové s oprávněním „$bypassSlowmodePermissionLabel“ ji mohou obejít.';
  }

  @override
  String get forumMessageSlowmode => 'Pomalý režim zpráv v příspěvcích';

  @override
  String get forumMessageSlowmodeDescription =>
      'Pomalý režim použitý na zprávy v nových příspěvcích.';

  @override
  String get forumDefaultAutoArchive => 'Skrýt po nečinnosti';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nové příspěvky se archivují po této době bez aktivity.';

  @override
  String get forumDefaultReaction => 'Výchozí reakce';

  @override
  String get forumSetDefaultReaction => 'Vyberte emoji';

  @override
  String get forumChangeDefaultReaction => 'Změnit';

  @override
  String get forumRemoveDefaultReaction => 'Odebrat';

  @override
  String get forumDefaultSortOrder => 'Výchozí řazení';

  @override
  String get forumDefaultLayout => 'Výchozí rozložení';

  @override
  String get forumTagMatchSetting => 'Filtr štítků';

  @override
  String get forumTagMatchSome => 'Odpovídá kterémukoli vybranému štítku';

  @override
  String get forumTagMatchAll => 'Odpovídá všem vybraným štítkům';

  @override
  String get forumRequireTag => 'Vyžadovat štítky';

  @override
  String get forumRequireTagDescription =>
      'Při vytváření příspěvku musí lidé vybrat alespoň jeden štítek.';

  @override
  String get forumHideMediaDownloads => 'Skrýt možnosti stahování médií';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Skrýt stažení, otevření v prohlížeči a kopírování odkazu u obrázků a videí v příspěvcích.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Štítky ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Štítky pomáhají lidem hledat a filtrovat příspěvky. Moderované štítky mohou přidávat jen moderátoři.';

  @override
  String get forumCreateTag => 'Vytvořit štítek';

  @override
  String get forumEditTag => 'Upravit štítek';

  @override
  String get forumSaveTag => 'Uložit štítek';

  @override
  String get forumDeleteTag => 'Smazat štítek';

  @override
  String get forumTagName => 'Název štítku';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Odebrat emoji';

  @override
  String get forumTagModerated => 'Přidávat mohou jen moderátoři';

  @override
  String get forumTagModeratedDescription =>
      'Tento štítek mohou přidat nebo odebrat jen členové, kteří mohou spravovat vlákna.';

  @override
  String get forumTagModeratedBadge => 'Moderovaný';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Další příspěvek můžete přidat za $seconds sekund.',
      few: 'Další příspěvek můžete přidat za $seconds sekundy.',
      one: 'Další příspěvek můžete přidat za 1 sekundu.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Začít v režimu P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Zvuk a video jdou přímo mezi účastníky s nižší latencí. Ostatní účastníci uvidí vaši IP adresu. Zúčastnit se může až $maxParticipants lidí. Kdo se nemůže připojit přímo, nemůže se zúčastnit, dokud někdo nepřepne na standardní hovor.';
  }

  @override
  String get voiceP2pStartConfirm => 'Začít v režimu P2P';

  @override
  String get voiceP2pStartStandard => 'Začít standardní hovor';

  @override
  String get voiceP2pJoinTitle => 'Připojit se k P2P hovoru?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Tento hovor spojuje účastníky přímo. Ostatní účastníci uvidí vaši IP adresu. Zúčastnit se může až $maxParticipants lidí. Pokud se nemůžete připojit přímo, nemůžete se zúčastnit, dokud někdo nepřepne na standardní hovor.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Tento kanál povoluje pouze P2P hovory. Účastníci se spojují přímo a uvidí vaši IP adresu. Zúčastnit se může až $maxParticipants lidí. Pokud se nemůžete připojit přímo, nemůžete se zúčastnit.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Připojit se';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Už se neptat a vždy souhlasit';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Vždy souhlasit s připojením k P2P hovorům';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Připojovat se k P2P hovorům bez dotazu. Ostatní účastníci uvidí vaši IP adresu.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Přímé spojení. Média jsou mezi účastníky šifrována.';

  @override
  String get voiceP2pSwitchToStandard => 'Přepnout na standardní hovor';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Všichni v hovoru přejdou na standardní hovor přes server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Přímé spojení se nepodařilo navázat. Opusťte hovor nebo přepněte všechny na standardní hovor.';

  @override
  String get voiceP2pUnavailableError => 'Hovory P2P teď nejsou k dispozici.';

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
      'Tento hovor je P2P a k připojení je potřeba váš souhlas.';

  @override
  String get voiceChannelFullError => 'Tento hovor je plný.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Sdílení obrazovky z tohoto zařízení není v P2P hovorech k dispozici.';

  @override
  String get channelMenuJoinP2p => 'Začít P2P hovor';

  @override
  String get channelSettingsRtcP2pLabel => 'Jen hovory P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Účastníci se spojují přímo a vidí navzájem své IP adresy. Před připojením musí každý souhlasit. Zúčastnit se může až $maxParticipants lidí.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nelze se přímo připojit k $name';
  }

  @override
  String get favoritesRenameCategory => 'Přejmenovat kategorii';

  @override
  String get friendAcceptFailedTitle =>
      'Nepodařilo se přijmout žádost o přátelství';

  @override
  String get friendAcceptUnavailable =>
      'Tato žádost o přátelství již není k dispozici. Obnovte stránku a zkuste to znovu.';

  @override
  String get friendAcceptClaimToAccept =>
      'Dokončete registraci, abyste mohli přijímat žádosti o přátelství.';

  @override
  String get friendAcceptFailedMessage =>
      'Nepodařilo se přijmout žádost o přátelství. Zkuste to znovu.';

  @override
  String get friendCancelFailedTitle =>
      'Nepodařilo se zrušit žádost o přátelství';

  @override
  String get friendIgnoreFailedTitle =>
      'Nepodařilo se ignorovat žádost o přátelství';

  @override
  String get friendIgnoreFailedMessage =>
      'Nepodařilo se ignorovat žádost o přátelství. Zkuste to znovu.';

  @override
  String get friendRemoveFailedTitle => 'Nepodařilo se odebrat přítele';

  @override
  String get friendRemoveFailedMessage =>
      'Nepodařilo se odebrat tohoto přítele. Zkuste to znovu.';

  @override
  String get userBlockFailedTitle => 'Uživatele se nepodařilo zablokovat';

  @override
  String get userBlockSystemAccount => 'Tento účet nelze zablokovat.';

  @override
  String get userBlockFailedMessage =>
      'Uživatele se nepodařilo zablokovat. Zkuste to znovu.';

  @override
  String get userUnblockFailedTitle => 'Uživatele se nepodařilo odblokovat';

  @override
  String get userUnblockFailedMessage =>
      'Nepodařilo se odblokovat tohoto uživatele. Zkuste to znovu.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Zrušit žádost o přátelství pro uživatele $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Něco se pokazilo';

  @override
  String get errorUnexpectedTryAgain =>
      'Vyskytla se neočekávaná chyba. Zkuste to znovu.';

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
  String get errorMessagingPausedTitle => 'Posílání zpráv je na pauze';

  @override
  String get errorMessagingPausedMessage =>
      'U vašeho účtu je posílání zpráv na pauze. Podívejte se do e-mailu: stačí jeden rychlý krok a můžete pokračovat.';

  @override
  String get errorFeatureDisabledTitle => 'Funkce dočasně vypnuta';

  @override
  String get errorFeatureDisabledMessage =>
      'Tato funkce je pozastavená. Zkuste to znovu později.';

  @override
  String get dmErrorStartConversationTitle =>
      'Konverzaci se nepodařilo zahájit';

  @override
  String get dmErrorCannotMessageMessage =>
      'Tento uživatel od vás možná nepřijímá zprávy nebo už nemáte společnou komunitu.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Tento uživatel již neexistuje. Obnovte stránku a zkuste to znovu.';

  @override
  String get dmErrorClaimMessage =>
      'Než budete moci zahájit soukromou konverzaci, musíte dokončit registraci svého účtu.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Než budete moci zahájit soukromou konverzaci, musíte ověřit svou e-mailovou adresu.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Tato skupina má příliš mnoho lidí';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Přidali jste více lidí, než kolik skupinová konverzace umožňuje. Některé odeberte a zkuste to znovu.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Dosáhli jste limitu skupinových konverzací';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Vy nebo někdo, koho přidáváte, už má otevřený maximální počet skupinových konverzací. Opusťte jednu a zkuste to znovu.';

  @override
  String get groupDmAddFailedTitle => 'Nepodařilo se přidat do skupiny';

  @override
  String get groupDmInviteFailedTitle =>
      'Nepodařilo se vytvořit odkaz na pozvánku';

  @override
  String get dmCloseFailedTitle => 'Nepodařilo se zavřít soukromou konverzaci';

  @override
  String get groupDmLeaveFailedTitle => 'Nepodařilo se opustit skupinu';

  @override
  String get inviteJoinFailedTitle => 'Nepodařilo se připojit ke komunitě';

  @override
  String get inviteErrorPausedMessage =>
      'Správci pozastavili pozvánky – momentálně se nemůžete připojit.';

  @override
  String get inviteErrorAtCapacityTitle => 'Komunita je plná';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Tato komunita dosáhla maximálního počtu členů a momentálně nepřijímá nové členy.';

  @override
  String get inviteErrorPresenceTitle => 'Vyžaduje se připojení k bráně';

  @override
  String get inviteErrorPresenceMessage =>
      'Dočasné pozvánky vyžadují aktivní připojení. Zkontrolujte své připojení a zkuste to znovu.';

  @override
  String get inviteErrorBannedTitle => 'Máte ban';

  @override
  String get inviteErrorBannedMessage =>
      'V této komunitě máte ban a nemůžete se připojit.';

  @override
  String get inviteErrorIpBannedTitle => 'Vaše IP adresa je zablokovaná';

  @override
  String get inviteErrorIpBannedMessage =>
      'Vaše IP adresa je v této komunitě zablokovaná a nemůžete se připojit.';

  @override
  String get inviteErrorClaimTitle => 'Je potřeba ověřit účet';

  @override
  String get inviteErrorClaimMessage =>
      'Nejprve si k účtu přidejte e-mail a heslo.';

  @override
  String get leaveCommunityFailedTitle => 'Nepodařilo se opustit komunitu';

  @override
  String get leaveCommunityFailedMessage =>
      'Teď se nepodařilo odejít. Zkuste to za chvíli znovu.';

  @override
  String get chatSendFailedTitle => 'Zpráva se neodeslala';

  @override
  String get chatSendFailedMessage => 'Zkuste zprávu odeslat znovu.';

  @override
  String get chatSendTooQuickTitle => 'Posíláte zprávy příliš rychle';

  @override
  String get chatRateLimitedMessage => 'Zpomalte – zkuste to znovu za chvíli.';

  @override
  String get chatMatureContentTitle => 'Obsah pro dospělé není povolen';

  @override
  String get chatMatureContentGuildMessage =>
      'Tento kanál není označen jako kanál pro dospělé. Obsah pro dospělé lze odesílat pouze do takto označených kanálů. Pokud je to vhodné, požádejte moderátora o změnu nastavení kanálu.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Vy nebo osoba, se kterou si píšete, jste se rozhodli blokovat citlivý obsah v přímých zprávách. Každý z vás to může změnit v nastavení $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Tato skupina není označena pro obsah pro dospělé. Vlastník skupiny může v nastavení skupiny zapnout „Obsah pro dospělé“, pokud je všem ve skupině alespoň 18 let.';

  @override
  String get chatFileTooLargeTitle => 'Soubor je příliš velký';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Jeden nebo více souborů, které se snažíte nahrát, překračuje maximální limit velikosti $maxSize na soubor.';
  }

  @override
  String get chatHeavyTitle => 'Jejda, to je nálož';

  @override
  String get chatReactionsHeavyMessage =>
      'Tahle zpráva už je reakcemi přeplněná. Než přidáte další, je potřeba některé odebrat.';

  @override
  String get chatReactionTimedOut =>
      'Během dočasného omezení nemůžete přidávat nové reakce.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      few: '$count soubory',
      one: '$count soubor',
    );
    return 'Najednou můžete nahrát nejvýše $_temp0. Zkuste to znovu s menším počtem souborů.';
  }

  @override
  String get chatEditTooQuickTitle => 'Zprávy upravujete příliš rychle';

  @override
  String get chatEditFailedMessage => 'Zkuste zprávu upravit znovu.';

  @override
  String get chatDeleteTooQuickTitle => 'Mažete zprávy příliš rychle';

  @override
  String get chatDeleteTooQuickMessage =>
      'Před smazáním dalších zpráv chvíli počkejte.';

  @override
  String get chatDeleteFailedTitle => 'Zprávu se nepodařilo smazat';

  @override
  String get chatDeleteFailedMessage => 'Zkuste zprávu smazat znovu.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Přílohu se nepodařilo smazat';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Zkuste tuto přílohu smazat znovu.';

  @override
  String get chatAltTextFailedTitle =>
      'Nepodařilo se aktualizovat alternativní text';

  @override
  String get chatAltTextUnknownMessage => 'Tato zpráva již neexistuje.';

  @override
  String get chatAltTextNoPermission => 'Tuto zprávu nemůžete upravit.';

  @override
  String get chatAltTextUnavailable =>
      'Úpravy jsou dočasně nedostupné. Zkuste to prosím později.';

  @override
  String get chatAltTextFailedMessage =>
      'Nepodařilo se aktualizovat alternativní text. Zkuste to prosím znovu.';

  @override
  String get chatPinFailedTitle => 'Zprávu se nepodařilo připnout';

  @override
  String get chatUnpinFailedTitle => 'Zprávu se nepodařilo odepnout';

  @override
  String get chatPinFailedMessage =>
      'Něco se pokazilo. Zkuste to prosím později.';

  @override
  String get chatPinBlockedMessage =>
      'S tímto uživatelem teď nemůžete komunikovat.';

  @override
  String get bookmarkLimitTitle => 'Dosažen limit záložek';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záložek',
      few: '$count záložky',
      one: '$count záložku',
    );
    return 'Máte $_temp0. Pokud chcete přidat další, jednu odeberte.';
  }

  @override
  String get errorContentBlockedTitle => 'Obsah zablokován';

  @override
  String get errorContentBlockedMessage =>
      'Vaši akci se nepodařilo dokončit, protože byla označena našimi bezpečnostními systémy. Pokud se domníváte, že jde o chybu, kontaktujte prosím podporu.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Vaši akci se nepodařilo dokončit, protože byla označena našimi bezpečnostními systémy. Pokud se domníváte, že jde o chybu, kontaktujte prosím správce této instance.';

  @override
  String get channelDeletedToast => 'Kanál smazán';

  @override
  String get categoryDeletedToast => 'Kategorie smazána';

  @override
  String get channelDeleteNoPermissionTitle => 'Nemůžete to smazat';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nemáte oprávnění smazat tento kanál.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nemáte oprávnění smazat tuto kategorii.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Již smazáno';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Tento kanál již neexistuje. Je možné, že již byl smazán.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Tato kategorie již neexistuje. Je možné, že již byla smazána.';

  @override
  String get channelDeleteFailedChannelTitle => 'Kanál se nepodařilo smazat';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nepodařilo se smazat tuto kategorii';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nepodařilo se aktualizovat oprávnění kanálu';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nastavení kanálu se nepodařilo uložit';

  @override
  String get emojiSlotsFullTitle => 'Žádné volné sloty pro emoji';

  @override
  String get stickerSlotsFullTitle => 'Žádné volné sloty pro samolepky';

  @override
  String get emojiSomeFailedMessage =>
      'Zkontrolujte tyto soubory a zkuste to znovu s menšími nebo jednoduššími obrázky.';

  @override
  String get emojiNameInvalidCharacters =>
      'Názvy emoji mohou obsahovat pouze písmena, číslice a podtržítka.';

  @override
  String get emojiErrorGoneTitle => 'Toto emoji již neexistuje';

  @override
  String get emojiRenameGoneMessage =>
      'Možná byla položka smazána. Název byl obnoven na původní.';

  @override
  String get emojiRenameNoPermissionTitle => 'Toto emoji nemůžete přejmenovat';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nemáte oprávnění přejmenovat toto emoji. Název byl vrácen na původní.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Počkejte chvíli a zkuste přejmenování znovu.';

  @override
  String get emojiRenameFailedMessage =>
      'Název byl vrácen na původní. Zkuste to prosím za chvíli znovu.';

  @override
  String get emojiDeleteGoneMessage =>
      'Vypadá to, že tato položka už byla smazána.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Toto emoji nemůžete smazat';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nemáte oprávnění smazat toto emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Počkejte chvíli a zkuste smazání znovu.';

  @override
  String get stickerTooLargeTitle => 'Samolepka je příliš velká';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Služba pro nahrávání odmítla tuto samolepku, protože je větší než $maxSize. Zkuste menší soubor, jednodušší obrázek nebo kratší animaci.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Při přípravě této samolepky se něco pokazilo. Zkuste jiný soubor nebo to zkuste znovu za chvíli.';

  @override
  String get stickerUpdateFailedTitle => 'Tuto samolepku se nepodařilo upravit';

  @override
  String get moderationTimeoutFailed =>
      'Nepodařilo se dočasně omezit člena. Zkuste to znovu.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nepodařilo se zrušit dočasné omezení. Zkuste to znovu.';

  @override
  String get moderationKickFailed =>
      'Člena se nepodařilo vyhodit. Zkuste to znovu.';

  @override
  String get moderationBanFailed =>
      'Člena se nepodařilo zabanovat. Zkuste to znovu.';

  @override
  String get transferOwnershipFailedTitle =>
      'Nepodařilo se převést vlastnictví';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Vlastnictví se teď nepodařilo převést na $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nepodařilo se zrušit ban';

  @override
  String get voiceModerationNoPermissionTitle => 'To nemůžete udělat';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nemáte oprávnění provést tuto akci u tohoto člena.';

  @override
  String get voiceModerationLeftTitle => 'Uživatel opustil hovor';

  @override
  String get voiceModerationLeftMessage =>
      'Tento člen už není připojen k hlasovému chatu.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Člen nenalezen';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Tento člen již není v komunitě. Obnovte stránku a zkuste to znovu.';

  @override
  String get voiceJoinTimedOut =>
      'Během dočasného omezení se nemůžete připojit.';

  @override
  String get voiceJoinClaimAccount =>
      'Dokončete registraci účtu, abyste se mohli připojit k tomuto hlasovému kanálu.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Dokončete registraci účtu, abyste mohli zahajovat hovory mezi dvěma lidmi nebo se k nim připojovat.';

  @override
  String get voiceJoinUserLimit =>
      'Tento hlasový kanál dosáhl limitu uživatelů. Zkuste to znovu později nebo se připojte k jinému kanálu.';

  @override
  String get voiceJoinConnectionLimit =>
      'Dosáhli jste limitu připojení pro tento hlasový kanál.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Tento hlasový kanál již není k dispozici.';

  @override
  String get avatarUploadFailedTitle => 'Nepodařilo se nahrát avatar';

  @override
  String get bannerUploadFailedTitle => 'Nepodařilo se nahrát banner';

  @override
  String get animatedImageUseStatic => 'Nahrajte místo toho statický obrázek.';

  @override
  String get passkeyDeleteFailedTitle => 'Nepodařilo se smazat přístupový klíč';

  @override
  String get premiumPaymentsUnavailableTitle => 'Platby nejsou k dispozici';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Platby jsou dočasně nedostupné. Zkuste to prosím za chvíli znovu.';

  @override
  String get premiumNoSubscriptionTitle => 'Žádné aktivní předplatné';

  @override
  String get premiumNoSubscriptionMessage =>
      'Na tomto účtu jsme nenašli aktivní předplatné. Obnovte stránku a zkuste to znovu.';

  @override
  String get premiumAlreadyCancelingTitle => 'Zrušení je již naplánováno';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Vaše předplatné je již nastaveno na zrušení na konci fakturačního období.';

  @override
  String get premiumNotCancelingTitle =>
      'Zrušení předplatného není naplánované';

  @override
  String get premiumNotCancelingMessage =>
      'Vaše předplatné není nastaveno ke zrušení, takže není co znovu aktivovat.';

  @override
  String get premiumCancelFailedTitle => 'Předplatné se nepodařilo zrušit';

  @override
  String get premiumCancelFailedMessage =>
      'Při rušení předplatného došlo k chybě. Zkuste to prosím za chvíli znovu.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nepodařilo se znovu aktivovat vaše předplatné';

  @override
  String get premiumReactivateFailedMessage =>
      'Při opětovné aktivaci vašeho předplatného se něco pokazilo. Zkuste to prosím za chvíli znovu.';

  @override
  String get premiumRefundConfirmTitle =>
      'Chcete vrátit peníze za poslední nákup?';

  @override
  String get premiumRefundConfirmBody =>
      'Vrátí se vám peníze za poslední fakturu a zruší se případné související předplatné. Další samoobslužné vrácení peněz bude možné až za 30 dní.';

  @override
  String get premiumRefundConfirm => 'Vrátit platbu';

  @override
  String get premiumRefundIssuedToast =>
      'Vrácení peněz bylo zadáno. Připsání částky může trvat několik pracovních dnů.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Mimo lhůtu pro vrácení peněz';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Lhůta pro vrácení peněz za váš poslední nákup již uplynula. S problémy s fakturací se obraťte na podporu.';

  @override
  String get premiumRefundCooldownTitle =>
      'Nedávno jste provedli vrácení peněz';

  @override
  String get premiumRefundCooldownMessage =>
      'Nedávno jste již využili samoobslužné vrácení peněz. Další bude možné po skončení čekací doby.';

  @override
  String get premiumRefundNothingTitle => 'Žádné platby k vrácení';

  @override
  String get premiumRefundNothingMessage =>
      'Na tomto účtu jsme nenašli žádný nedávný nákup k vrácení peněz.';

  @override
  String get premiumRefundFailedTitle =>
      'Nepodařilo se vrátit peníze za tento nákup';

  @override
  String get premiumRefundFailedMessage =>
      'Při vracení peněz se něco pokazilo. Pokud se to bude opakovat, kontaktujte podporu.';

  @override
  String get premiumVerifyEmailTitle => 'Nejprve ověřte svůj e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Než si budete moci zakoupit $productName, musíte ověřit svůj e-mail.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Nákup není k dispozici';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Nákup je pro tento účet zablokován. Pokud potřebujete pomoc, napište na $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Nákup je pro tento účet zablokován.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nelze se připojit k $domain. Zkontrolujte připojení k internetu a zkuste to znovu.';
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
