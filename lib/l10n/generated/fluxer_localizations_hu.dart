// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class FluxerLocalizationsHu extends FluxerLocalizations {
  FluxerLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get chatJumpToPresent => 'Ugrás a jelenlegi üzenetekhez';

  @override
  String get chatViewingOlderMessages => 'Régebbi üzeneteket nézel';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Ugrás az első olvasatlan üzenetre';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Megjelölés olvasottként';

  @override
  String get chatNewMessagesBarMarkRead => 'Megjelölés olvasottként';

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

    return '$unreadCountString+ új üzenet $compactTime óta';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount új üzenet',
      one: '$unreadCount új üzenet',
    );
    return '$_temp0 $compactTime óta';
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

    return '$unreadCountString+ új üzenet $shortTime óta';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount új üzenet',
      one: '$unreadCount új üzenet',
    );
    return '$_temp0 $shortTime óta';
  }

  @override
  String get reconnectingBody =>
      'Valami hiba történt az instanciával.\nHamarosan javítjuk!';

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
  String get gatewayReconnectingToast => 'Újracsatlakozás…';

  @override
  String get gatewayReconnectTryAgain => 'Újra';

  @override
  String get gatewayConnectedToast => 'Csatlakoztatva';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Nincs internetkapcsolat. A Fluxer újracsatlakozik, amint újra online leszel.';

  @override
  String get sessionExpiredToast =>
      'A munkamenet lejárt. Kérlek, jelentkezz be újra.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'A fiókod $date napján törlődik. Ha előtte bejelentkezel, a törlés megszakad.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'A fiókod törlése ütemezve van. Ha a törlés napja előtt bejelentkezel, a törlés megszakad.';

  @override
  String get accountDeletionImmediateNotice =>
      'Most töröljük a fiókodat. Ha a fiókodhoz tartozik e-mail-cím, e-mailt küldünk, amikor elkészült.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Most töröljük a fiókodat.';

  @override
  String get accountDisabledNotice =>
      'A fiókod inaktiválva van. Jelentkezz be újra, amikor használni szeretnéd.';

  @override
  String splashStartupFailed(String error) {
    return 'Indítás sikertelen: $error';
  }

  @override
  String get retry => 'Újrapróbálkozás';

  @override
  String get splashConnectionLost => 'Kapcsolat megszakadt';

  @override
  String get splashViewOnStatusPage => 'Megtekintés az állapotoldalon';

  @override
  String get splashConnectionIssuesPrompt => 'Kapcsolódási problémák?';

  @override
  String get splashStatusPageLink => 'Állapotoldal';

  @override
  String get splashReadIncident => 'Incidens megtekintése';

  @override
  String get splashIncidentHistory => 'Incidens előzmények';

  @override
  String get nagbarLearnMore => 'További információ';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Karbantartás ütemezve ekkorra: $localizedTime. Várható időtartam: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Karbantartás folyamatban. Várható időtartam: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'A karbantartás befejeződött.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Szia, $displayName! Fejezd be a fiókod regisztrációját, hogy ne veszítsd el a hozzáférésedet.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Szia, $displayName! Erősítsd meg az e-mail-címedet.';
  }

  @override
  String get verificationResendEmail => 'E-mail újraküldése';

  @override
  String get verificationEmailSent =>
      'Ellenőrző e-mail elküldve. Nézd meg a beérkező üzeneteidet.';

  @override
  String get verificationEmailRateLimited =>
      'Túl sok ellenőrző e-mailt kértél. Kérjük, várj egy kicsit, majd próbáld újra.';

  @override
  String get nagbarOpenSettings => 'Beállítások megnyitása';

  @override
  String get systemPermissionSettingsTitle => 'Engedélyezze az engedélyt';

  @override
  String get systemPermissionSettingsOpenSettings => 'Beállítások megnyitása';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'A(z) $productName nem fér hozzá a mikrofonodhoz. Engedélyezheted az eszköz adatvédelmi beállításaiban.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'A(z) $productName nem fér hozzá a kamerádhoz. Engedélyezheted az eszköz adatvédelmi beállításaiban.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'A(z) $productName nem fér hozzá a fotókönyvtáradhoz. Engedélyezheted az eszközöd adatvédelmi beállításaiban.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'A(z) $productName nem rendelkezik értesítések küldésére vonatkozó engedéllyel. Ezt az eszközöd beállításaiban engedélyezheted.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Előfizetésed nem újult meg, de továbbra is élvezheted a(z) $productName előnyeit $graceDate-ig. Cselekedj most, különben elveszíted az összes előnyt.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'A(z) $productName előfizetésed nem újult meg. A(z) $productName előnyeid $graceDate napjáig megmaradnak.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'A(z) $productName előfizetésed lejárt. Újítsd meg most, hogy megtartsd a kedvezményeket.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'A(z) $productName előfizetésed lejárt.';
  }

  @override
  String get nagbarManageSubscription => 'Előfizetés kezelése';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Üdvözöljük a(z) $productFullName szolgáltatásban! Fedezze fel $productName előnyeit, és kezelje előfizetését.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Tekintsd meg a $productName funkcióit';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Van egy új ajándékkódod az ajándéklistádon.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return '$count új ajándékkód vár a tárhelyeden.';
  }

  @override
  String get nagbarViewGiftInventory => 'Ajándékok megtekintése';

  @override
  String get nagbarVisionaryMfa =>
      'Engedélyezd a kétfaktoros hitelesítést a Visionary-fiókod védelméhez.';

  @override
  String get nagbarEnableMfa => 'Engedélyezd a 2FA-t';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Engedélyezd az értesítéseket, hogy ne maradj le az üzenetekről és a megemlítésekről.';

  @override
  String get nagbarEnableNotifications => 'Értesítések engedélyezése';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Kérjük, adj meg érvényes e-mail címet.';

  @override
  String get password => 'Jelszó';

  @override
  String get forgotPassword => 'Elfelejtetted a jelszavad?';

  @override
  String get logIn => 'Bejelentkezés';

  @override
  String get logInWithPasskey => 'Bejelentkezés kulcstartóval';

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
          'A bejelentkezéssel elfogadod a <terms>Szolgáltatási feltételeket</terms> és az <privacy>Adatvédelmi irányelveket</privacy>.',
      'terms':
          'A bejelentkezéssel elfogadod a <terms>Szolgáltatási feltételeket</terms>.',
      'other':
          'A bejelentkezéssel elfogadod az <privacy>Adatvédelmi irányelveket</privacy>.',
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
    return 'Folytatás a(z) $provider szolgáltatással';
  }

  @override
  String get organizationSsoProvider =>
      'Jelentkezz be a szervezeted egységes bejelentkezési szolgáltatójával.';

  @override
  String get failedToStartSso =>
      'Nem sikerült elindítani az egységes bejelentkezést (SSO)';

  @override
  String get ssoCancelled => 'Az SSO bejelentkezés megszakítva';

  @override
  String preferSso(String provider) {
    return 'Inkább az SSO-t használnád? Folytatás a(z) $provider szolgáltatással.';
  }

  @override
  String get needAccountPrompt => 'Nincs még fiókod? ';

  @override
  String get register => 'Regisztráció';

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
  String get orDivider => 'VAGY';

  @override
  String get cancel => 'Mégse';

  @override
  String get ipAuthCheckEmail => 'Ellenőrizd az e-mailjeidet';

  @override
  String ipAuthDescription(String email) {
    return 'Küldtünk egy e-mailt a bejelentkezés engedélyezéséhez. Kérjük, nyisd meg a(z) $email postafiókodat.';
  }

  @override
  String get ipAuthConnectionLost => 'Kapcsolat megszakadt';

  @override
  String get ipAuthConnectionLostDescription =>
      'Elvesztettük a kapcsolatot az engedélyezésre várva. Kérjük, próbáld újra.';

  @override
  String get ipAuthLinkExpired => 'A bejelentkezési link lejárt';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ez az engedélyezési link lejárt. Kérjük, jelentkezz be újra.';

  @override
  String get ipAuthResendEmail => 'E-mail újraküldése';

  @override
  String get ipAuthResent => 'Újraküldve';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds mp';
  }

  @override
  String get back => 'Vissza';

  @override
  String get next => 'Tovább';

  @override
  String get create => 'Létrehozás';

  @override
  String get mfaTitle => 'Kétlépcsős azonosítás';

  @override
  String get mfaChooseMethod => 'Válassz egy ellenőrzési módszert';

  @override
  String get mfaMethodTotp => 'Hitelesítő alkalmazás';

  @override
  String get mfaMethodWebauthn => 'Biztonsági kulcs / jelszókulcs';

  @override
  String get mfaTotpDescription =>
      'Add meg a 6 számjegyű kódot a hitelesítő alkalmazásodból, vagy az egyik biztonsági mentési kódodat.';

  @override
  String get mfaCodeLabel => 'Kód';

  @override
  String get mfaTryAnotherMethod => 'Próbálj másik módszert';

  @override
  String get mfaPasskeyUnavailable =>
      'Ennek a példánynak a jelszókulcsai nem működnek ebben az alkalmazásban, és a fiókodhoz nincs más ellenőrzési mód. Jelentkezz be inkább a weben.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Biztonsági kulcs vagy jelszókulcs használata';

  @override
  String get mfaUseBackupCode => 'Biztonsági mentési kód használata';

  @override
  String get mfaUseAuthenticatorCode =>
      'Kód használata a hitelesítő alkalmazásból';

  @override
  String get accountSelectorTitle => 'Fiók kiválasztása';

  @override
  String get accountSelectorDescription =>
      'Válassz egy fiókot a folytatáshoz, vagy adj hozzá egy másikat.';

  @override
  String get accountAdd => 'Fiók hozzáadása';

  @override
  String get accountRemoveDescription =>
      'Ezzel eltávolítja a mentett munkamenetet ehhez a fiókhoz.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Kijelentkezel a(z) $identifier fiókból?';
  }

  @override
  String get accountExpired => 'Lejárt';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'A(z) $name munkameneted lejárt. Jelentkezz be újra.';
  }

  @override
  String get accountManageTitle => 'Fiókok kezelése';

  @override
  String get accountSwitchFailed =>
      'Nem sikerült fiókot váltani. Próbáld újra.';

  @override
  String get profileTabMenuSwitchAccounts => 'Fiókváltás';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Állapot beállítása';

  @override
  String get statusOnlineStatusSection => 'Online állapot';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inaktív';

  @override
  String get statusDnd => 'Ne zavarj';

  @override
  String get statusInvisible => 'Láthatatlan';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Amíg meg nem változtatom';

  @override
  String get statusDontClear => 'Ne töröld';

  @override
  String get statusFor10Seconds => '10 másodpercig';

  @override
  String get statusClearAfter10Seconds => '10 másodperc';

  @override
  String get statusClearAfter15Minutes => '15 perc';

  @override
  String get statusClearAfter30Minutes => '30 perc';

  @override
  String get statusClearAfter1Hour => '1 óra';

  @override
  String get statusClearAfter3Hours => '3 óra';

  @override
  String get statusClearAfter4Hours => '4 óra';

  @override
  String get statusClearAfter8Hours => '8 óra';

  @override
  String get statusClearAfter24Hours => '24 óra';

  @override
  String get statusClearAfter3Days => '3 nap';

  @override
  String get statusDndDescription =>
      'Nem fogsz értesítéseket kapni az asztali gépen';

  @override
  String get statusInvisibleDescription =>
      'Offline állapotban fogsz megjelenni';

  @override
  String get customStatusSetTitle => 'Egyéni állapot beállítása';

  @override
  String get customStatusCurrentHint => 'Egyéni állapot';

  @override
  String get customStatusClear => 'Egyéni állapot törlése';

  @override
  String get customStatusPlaceholder => 'Mi újság?';

  @override
  String get customStatusChooseEmoji => 'Válassz emojit';

  @override
  String get customStatusClearAfter => 'Törlés ennyi idő után';

  @override
  String get customStatusSave => 'Mentés';

  @override
  String get accountActive => 'Aktív fiók';

  @override
  String get signOut => 'Kijelentkezés';

  @override
  String get suspendedTemporaryTitle => 'Fiók felfüggesztve';

  @override
  String get suspendedBannedTitle => 'Fiók véglegesen felfüggesztve';

  @override
  String get suspendedClosedTitle => 'Fiók lezárva';

  @override
  String get suspendedWhatHappened => 'Mi történt';

  @override
  String get suspendedWhy => 'Miért';

  @override
  String get suspendedHowWeDecided => 'Hogyan döntöttünk';

  @override
  String get suspendedHowToAppeal => 'Így fellebbezhetsz';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Megjegyzés a csapatunktól: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Döntésazonosító: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Szabály: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Ha úgy gondolod, hogy tévedtünk, írj e-mailt ide: $email, és add meg a felhasználónevedet.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Ha úgy gondolod, hogy tévedtünk, írj e-mailt ide: $email, legkésőbb $deadline napjáig. Add meg a döntésazonosítót és a felhasználónevedet. A fellebbezés ingyenes, és mindegyiket egy ember vizsgálja meg.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Ha úgy gondolod, hogy tévedtünk, írj e-mailt ide: $email, legkésőbb $deadline napjáig. Ha tudsz, a fiókodhoz tartozó e-mail-címről írj, és add meg a döntésazonosítót. A fellebbezés ingyenes, és mindegyiket egy ember vizsgálja meg.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Ha azt szeretnéd, hogy töröljük a fiókodat és az adataidat, írj e-mailt ide: $email a fiókodhoz tartozó címről.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Ha azt szeretnéd, hogy töröljük a fiókodat és az adataidat, írj e-mailt ide: $email, és add meg a felhasználónevedet.';
  }

  @override
  String get suspendedBackToLogin => 'Vissza a bejelentkezéshez';

  @override
  String get forgotPasswordTitle => 'Elfelejtetted a jelszavad?';

  @override
  String get forgotPasswordDescription =>
      'Add meg az e-mail-címedet, és küldünk egy linket a jelszavad visszaállításához.';

  @override
  String get forgotPasswordSubmit => 'Jelszó-visszaállító link küldése';

  @override
  String get forgotPasswordSentTitle => 'Ellenőrizd az e-mailjeidet';

  @override
  String get forgotPasswordSentDescription =>
      'Küldtünk egy e-mailt a jelszavad visszaállításához. Kérjük, ellenőrizd a beérkezett üzeneteidet, és kövesd a linket a jelszavad visszaállításához.';

  @override
  String get forgotPasswordBackToLogin => 'Vissza a bejelentkezéshez';

  @override
  String get resetPasswordTitle => 'Új jelszó beállítása';

  @override
  String get resetPasswordDescription =>
      'Add meg az új jelszavadat az alábbi mezőbe a visszaállítási folyamat befejezéséhez.';

  @override
  String get resetPasswordNewPassword => 'Új jelszó';

  @override
  String get resetPasswordConfirm => 'Új jelszó megerősítése';

  @override
  String get resetPasswordSubmit => 'Jelszó visszaállítása';

  @override
  String get resetPasswordMismatch => 'A jelszavak nem egyeznek.';

  @override
  String get recoverAccountTitle => 'Fiókod helyreállítása';

  @override
  String get recoverAccountDescription =>
      'Add meg a felhasználónevedet és a helyreállítási kulcsodat a helyreállítási csomagodból, majd válassz egy új jelszót.';

  @override
  String get recoverAccountNoKit =>
      'Nincs helyreállító csomagod? Kérj jelszó-visszaállítási linket az instanciád rendszergazdájától.';

  @override
  String get recoveryKitTitle => 'A helyreállító készleted';

  @override
  String get recoveryKitCreatedDescription =>
      'Ha elfelejted a jelszavadat, ez a készlet az egyetlen módja a fiókodba való visszajutásnak. Tárold biztonságos helyen, például jelszókezelőben vagy kinyomtatva.';

  @override
  String get recoveryKitReplacedDescription =>
      'A régi helyreállító kulcsod már nem működik. Tárold ezt az újat biztonságos helyen.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Jelszavad vissza lett állítva. A régi visszaállító kulcsod már nem érvényes. Tárold ezt az újat biztonságos helyen.';

  @override
  String get recoveryKitWarning =>
      'Aki birtokolja ezt a kulcsot, visszaállíthatja a jelszavát. Soha ne oszd meg senkivel.';

  @override
  String get recoveryKitKeyLabel => 'Helyreállítási kulcs';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName visszaállítási csomag';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Őrizd meg ezt az oldalt biztonságos helyen. Ha elfelejtenéd a jelszavadat, ezzel léphetsz be újra a fiókodba. Bárki, aki birtokolja ezt a visszaállítási kulcsot, visszaállíthatja a jelszavadat, ezért soha ne oszd meg senkivel.';

  @override
  String get recoveryKitInstanceLabel => 'Példány';

  @override
  String get recoveryKitCreatedAtLabel => 'Létrehozva';

  @override
  String get recoveryKitQrCaption =>
      'A beolvasással megnyithatod a helyreállítási oldalt, amelyen az adataid már ki vannak töltve.';

  @override
  String get recoveryKitStepsTitle => 'Fiókod helyreállításának módja';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Menj a(z) $recoverUrl címre, vagy olvasd be a QR-kódot.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Add meg a felhasználónevedet és ezt a helyreállítási kulcsot.';

  @override
  String get recoveryKitStepPassword =>
      'Válassz új jelszót. Új helyreállítási készletet kapsz, és ez a készlet nem fog működni.';

  @override
  String get recoveryKitBackupCodesTitle => 'Kétfaktoros biztonsági kódok';

  @override
  String get recoveryKitBackupCodesNote =>
      'Minden kód egyszer használható az automatikus hitelesítő alkalmazásod helyett.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nem sikerült betölteni a biztonsági mentési kódokat.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'A kétlépcsős azonosítás tartalékkódjaim szerepeljenek a mentett képen';

  @override
  String get recoveryKitCopy => 'Másolás';

  @override
  String get recoveryKitCopied => 'Helyreállítási kulcs másolva';

  @override
  String get recoveryKitSaveImage => 'Kép mentése';

  @override
  String get recoveryKitSaved => 'Helyreállítási csomag mentve';

  @override
  String get recoveryKitSavedToPhotos =>
      'Helyreállítási csomag mentve a fotók közé';

  @override
  String get recoveryKitSaveFailed =>
      'Nem sikerült menteni a helyreállítási csomagot. Próbáld újra, vagy másold ki inkább a kulcsot.';

  @override
  String get recoveryKitAcknowledge =>
      'Elmentettem a helyreállító készletemet egy biztonságos helyre';

  @override
  String get recoveryKitCreateFailed =>
      'Nem sikerült létrehozni a helyreállító csomagot. Később is létrehozhatsz egyet a fiókbeállításaidban.';

  @override
  String get recoveryKitSectionTitle => 'Helyreállítási készlet';

  @override
  String get recoveryKitSectionDescription =>
      'Lehetővé teszi a jelszavad visszaállítását, ha elfelejtenéd.';

  @override
  String get recoveryKitNone => 'Még nincs helyreállítási csomagod';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Létrehozva: $time';
  }

  @override
  String get recoveryKitCreate => 'Helyreállítási készlet létrehozása';

  @override
  String get recoveryKitCreateNew => 'Új készlet létrehozása';

  @override
  String get recoveryKitReplaceTitle => 'Új helyreállítókészletet hoz létre?';

  @override
  String get recoveryKitReplaceDescription =>
      'Az aktuális készleted azonnal használhatatlanná válik, amint létrehozol egy újat.';

  @override
  String get recoveryKitReminderTitle =>
      'Helyezz el egy helyreállító készletet';

  @override
  String get recoveryKitReminderBody =>
      'Fiókodhoz nincs hozzárendelve e-mail cím. Ha elfelejted a jelszavadat, csak egy helyreállítási csomaggal tudsz visszajutni. Csak egy percet vesz igénybe.';

  @override
  String get registerUsernameSignInHint =>
      'Ezzel a felhasználónévvel jelentkezel be. Válassz egyet, amit meg fogsz jegyezni.';

  @override
  String get registerUsernameTaken => 'Ez a felhasználónév már foglalt';

  @override
  String get registerUsernameAvailable => 'Ez a felhasználónév szabad';

  @override
  String get claimAccountUsernameDescription =>
      'Foglald le a fiókodat egy felhasználónév és jelszó kiválasztásával. Ezekkel jelentkezel be, ezért olyanokat válassz, amiket meg fogsz jegyezni.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'A fiókod még nincs igényelve. Felhasználónév és jelszó nélkül nem tudsz bejelentkezni más eszközökről, és elveszítheted a hozzáférést a fiókodhoz. Igényeld a fiókodat most, hogy biztosítsd.';

  @override
  String get registerTitle => 'Fiók létrehozása';

  @override
  String get registerDisplayName => 'Megjelenítendő név (opcionális)';

  @override
  String get registerDisplayNameHint => 'Hogyan szólítsanak?';

  @override
  String get registerUsername => 'Felhasználónév (opcionális)';

  @override
  String get registerUsernameHint =>
      'Hagyd üresen, ha véletlenszerű felhasználónevet szeretnél';

  @override
  String get registerUsernameTagHint =>
      'Egy 4 számjegyű címke automatikusan hozzáadásra kerül az egyediség biztosítása érdekében';

  @override
  String get registerDateOfBirth => 'Születési dátum';

  @override
  String get registerDateOfBirthDone => 'Kész';

  @override
  String get registerDateOfBirthNotSet => 'Nincs beállítva';

  @override
  String get registerMonth => 'Hónap';

  @override
  String get registerDay => 'Nap';

  @override
  String get registerYear => 'Év';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Elfogadom a <terms>Szolgáltatási feltételeket</terms> és az <privacy>Adatvédelmi irányelveket</privacy>',
      'terms': 'Elfogadom a <terms>Szolgáltatási feltételeket</terms>',
      'other': 'Elfogadom az <privacy>Adatvédelmi irányelveket</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Elfogadom, hogy ez a példány nem tűri a kifogásolható tartalmakat és a bántalmazó felhasználókat, és hogy az adminisztrátorai eltávolíthatják az e szabályokat megszegő tartalmakat és fiókokat.';

  @override
  String get registerConfirmPassword => 'Jelszó megerősítése';

  @override
  String get registerSubmit => 'Fiók létrehozása';

  @override
  String get registerHaveAccount => 'Már van fiókod? ';

  @override
  String get registerPendingApproval =>
      'A fiókkérelmed jóváhagyásra vár. Bejelentkezhetsz, miután egy admin jóváhagyta.';

  @override
  String get registerClosed =>
      'A regisztráció jelenleg zárva van. Fiók létrehozásához használj egy admintól kapott regisztrációs hivatkozást.';

  @override
  String get passkeyNoCredentials =>
      'Nincsenek hitelesítő adatok ehhez az alkalmazáshoz. Jelentkezz be inkább e-maillel és jelszóval.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Ezen az eszközön nincs jelszókulcs ehhez a fiókhoz. Használd azt az eszközt vagy jelszókezelőt, ahová elmentetted.';

  @override
  String get passkeyDeviceNotSupported =>
      'A jelszavak nem támogatottak ezen az eszközön.';

  @override
  String get passkeyDomainNotAssociated =>
      'A jelszavak nincsenek konfigurálva ehhez az alkalmazáshoz. Jelentkezz be inkább e-maillel és jelszóval.';

  @override
  String get passkeyTimeout =>
      'A jelszó-hitelesítés időtúllépése. Kérjük, próbáld újra.';

  @override
  String get passkeyFailed =>
      'A jelszóazonosító hitelesítése sikertelen volt. Kérjük, próbálkozzon újra.';

  @override
  String get errorUnableToCreateAccount =>
      'Nem sikerült létrehozni a fiókot. Kérjük, próbálkozzon újra.';

  @override
  String get errorUnableToSignIn =>
      'Jelenleg nem tudunk bejelentkezni. Kérjük, próbálkozzon újra.';

  @override
  String get errorServiceUnavailable =>
      'Ez az példány átmenetileg nem elérhető. Próbálkozzon újra egy pillanat múlva.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Érvénytelen e-mail cím vagy jelszó.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Érvénytelen felhasználónév vagy jelszó.';

  @override
  String get errorUnableToSendResetLink =>
      'Nem sikerült elküldeni az alaphelyzetbe állító linket. Kérjük, próbálkozzon újra.';

  @override
  String get errorUnableToResetPassword =>
      'Nem sikerült alaphelyzetbe állítani a jelszót. Kérjük, próbálkozzon újra.';

  @override
  String get embedInviteJoin => 'Csatlakozás a közösséghez';

  @override
  String get embedInviteGoTo => 'Ugrás a közösséghez';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount tag';
  }

  @override
  String get embedInviteUnknownTitle => 'Ismeretlen meghívó';

  @override
  String get embedInviteUnknownSubtitle => 'Próbálj meg új meghívót kérni.';

  @override
  String get embedInviteUnavailable => 'Meghívó nem elérhető';

  @override
  String get embedInviteJoinGroup => 'Csatlakozás a csoporthoz';

  @override
  String get embedInviteAlreadyJoined => 'Már csatlakoztál';

  @override
  String get embedInviteDisabled => 'Meghívók letiltva';

  @override
  String get embedInvitePaused => 'A meghívók szünetelnek ebben a közösségben.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName potenciális támadást észlelt, ezért az új felhasználók most nem csatlakozhatnak.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ez a közösség szünetelteti a meghívókat. Később újra próbálkozhatsz.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName potenciális támadást észlelt ebben a közösségben. A meghívók szünetelnek, így az új felhasználók jelenleg nem csatlakozhatnak.';
  }

  @override
  String get inviteAcceptTitle => 'Meghívtak, hogy csatlakozz';

  @override
  String get inviteAcceptJoinButton => 'Csatlakozás a közösséghez';

  @override
  String get inviteAcceptGoToButton => 'Ugrás a közösséghez';

  @override
  String get inviteAcceptInvitesPaused => 'Meghívók szüneteltetve';

  @override
  String get inviteAcceptNotFoundTitle => 'Érvénytelen meghívó';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Ez a meghívó lejárt vagy érvénytelen lehet.';

  @override
  String get invalidDeepLinkTitle => 'A hivatkozás nem nyitható meg';

  @override
  String get invalidDeepLinkDescription =>
      'Lehet, hogy ez a hivatkozás hibás, csak webes böngészőben érhető el, vagy nincs hozzáférésed. Ellenőrizd a hivatkozást, és próbáld meg újra.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ugrás a kezdőoldalra';

  @override
  String get inviteAcceptJoinGroupButton => 'Csatlakozás a csoporthoz';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Meghívást kaptál egy csoportos DM-be $inviterName által';
  }

  @override
  String get inviteAcceptSomeone => 'valaki';

  @override
  String get mentionUnknownChannel => 'ismeretlen-csatorna';

  @override
  String get channelAccessDeniedTitle => 'Csatorna-hozzáférés megtagadva';

  @override
  String get channelAccessDeniedDescription =>
      'Nincs hozzáférésed ahhoz a csatornához, ahová ezt az üzenetet küldték.';

  @override
  String get messageJumpLinkNoAccess => 'Nincs hozzáférés';

  @override
  String get okay => 'Rendben';

  @override
  String get embedThemeTitle => 'Megosztott téma';

  @override
  String get embedThemeWebOnly =>
      'Témákat csak weben vagy asztali gépen importálhatsz.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Látnok (élethossziglan $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap $productName előfizetésből',
      one: '1 nap $productName előfizetésből',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hét $productName',
      one: '1 hét $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hónap $productName',
      one: '1 hónap $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count év $productName',
      one: '1 év $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Küldte: $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Kattints az ajándékod beváltásához!';

  @override
  String get embedGiftAlreadyRedeemed => 'Már beváltva';

  @override
  String get embedGiftClaimAccountHelp =>
      'Az ajándék beváltásához fejezd be a fiókod regisztrációját.';

  @override
  String get embedGiftClaim => 'Ajándék beváltása';

  @override
  String get embedGiftClaimAccount =>
      'A beváltáshoz fejezd be a fiókregisztrációt';

  @override
  String get embedGiftUnknownTitle => 'Ismeretlen ajándék';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ez az ajándékkód érvénytelen vagy már felhasználták.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Aktiváld a $productName előfizetésedet az ajándékod igénylésével!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ezt az ajándékot már beváltották.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Ez az ajándék nem igényelhető az iOS-alkalmazásban. Az asztali alkalmazásban igényelheted.';

  @override
  String get giftAcceptMaybeLater => 'Talán később';

  @override
  String get giftRedeemedToast => 'Ajándék beváltva!';

  @override
  String get giftRedeemInvalidTitle => 'Érvénytelen ajándékkód';

  @override
  String get giftRedeemInvalidMessage =>
      'Ez a kód érvénytelen vagy már felhasználták.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Az ajándék már be lett váltva';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Ez a kód már be lett váltva.';

  @override
  String get giftRedeemNotFoundTitle => 'Az ajándék nem található';

  @override
  String get giftRedeemNotFoundMessage => 'Ez a kód nem létezik.';

  @override
  String get giftRedeemFailedTitle => 'Ajándék beváltása sikertelen';

  @override
  String get giftRedeemFailedMessage =>
      'Nem sikerült beváltani az ajándékot. Próbáld újra.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Nem váltható be ez az ajándék';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'A Visionary fiókok nem tudják beváltani a Plutonium ajándékokat. Másold a linket, hogy megosztd a barátaiddal.';

  @override
  String get giftCopyLink => 'Ajándéklink másolása';

  @override
  String get privacySettings => 'Adatvédelmi beállítások';

  @override
  String get privacyDirectMessages => 'Közvetlen üzenetek';

  @override
  String get privacyDirectMessagesDescription =>
      'Engedélyezze a névtelen üzeneteket más tagoktól ebben a közösségben';

  @override
  String get privacyBotDirectMessages => 'Botok közvetlen üzenetei';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Engedélyezze, hogy a közösség botjai névtelen üzeneteket küldjenek neked';

  @override
  String get privacyMutualDmsDisabled =>
      'A közösség rendszergazdái letiltották a kizárólag kölcsönös tagoktól érkező névtelen üzenetek fogadását ebben a közösségben.';

  @override
  String get communityDebug => 'Közösségi hibakeresés';

  @override
  String get copiedToClipboard => 'Vágólapra másolva';

  @override
  String get notificationSettings => 'Értesítési beállítások';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName némítása';
  }

  @override
  String get notificationMuteDescription =>
      'Egy közösség némítása megakadályozza a jelöletlen üzenetek és értesítések megjelenését, hacsak nem említettek téged.';

  @override
  String get notificationCommunitySettings =>
      'Közösségi értesítési beállítások';

  @override
  String get notificationAllMessages => 'Összes üzenet';

  @override
  String get notificationOnlyMentions => 'Csak említések';

  @override
  String get notificationNothing => 'Semmi';

  @override
  String get notificationSuppressEveryone => '@everyone és @here elnyomása';

  @override
  String get notificationSuppressRoles => 'Elnyom minden szerep @említést';

  @override
  String get notificationMobilePush => 'Mobilos pushértesítések';

  @override
  String get notificationOverrides => 'Egyéni értesítési beállítások';

  @override
  String get notificationSelectChannel => 'Válassz csatornát vagy kategóriát';

  @override
  String get notificationOnlyAtMentions => 'Csak @említések';

  @override
  String get notificationMuteChannel => 'Csatorna némítása';

  @override
  String get notificationUnmuteChannel => 'Csatorna némításának feloldása';

  @override
  String get notificationUseCategoryDefault =>
      'Kategória alapértelmezésének használata';

  @override
  String get notificationUseCommunityDefault =>
      'A közösség alapértelmezett beállításainak használata';

  @override
  String get notificationNoCategory => 'Nincs kategória';

  @override
  String get dmMarkAsRead => 'Megjelölés olvasottként';

  @override
  String get dmMuteConversation => 'DM némítása';

  @override
  String get dmUnmuteConversation => 'DM némításának feloldása';

  @override
  String get dmPinDm => 'DM rögzítése';

  @override
  String get dmUnpinDm => 'DM rögzítésének feloldása';

  @override
  String get dmAlwaysShowInSidebar => 'Mindig megjelenít a sávban';

  @override
  String get dmRemoveFromAlwaysShown => 'Eltávolítás a mindig láthatókból';

  @override
  String get dmCloseDm => 'Közvetlen beszélgetés bezárása';

  @override
  String get dmCloseDmConfirmTitle => 'Közvetlen beszélgetés bezárása';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Biztosan bezárod a(z) $username felhasználóval folytatott DM-et? Később bármikor újra megnyithatod.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Törlöd az üzeneteidet ebből a beszélgetésből?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Ez véglegesen törli az összes üzenetet, amit valaha küldtél ebben a beszélgetésben. Ez nem vonható vissza.';

  @override
  String get dmCopyChannelId => 'Csatornaazonosító másolása';

  @override
  String get dmChannelIdCopied => 'Csatornaazonosító kimásolva';

  @override
  String get dmCopyUserId => 'Felhasználói azonosító másolása';

  @override
  String get dmUserIdCopied => 'Felhasználói azonosító másolva';

  @override
  String get dmViewProfile => 'Profil megtekintése';

  @override
  String get dmVoiceCall => 'Hanghívás indítása';

  @override
  String get incomingVoiceCallTitle => 'Bejövő hanghívás';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Elfogadás';

  @override
  String get incomingVoiceCallDecline => 'Elutasítás';

  @override
  String get incomingVoiceCallLabel => 'Bejövő hívás';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Elutasítás';

  @override
  String get directVoiceCallNotEligible =>
      'Ez a hívás jelenleg nem indítható el. Próbáld meg később.';

  @override
  String get voiceJoinCallFailed =>
      'Nem sikerült csatlakozni ehhez a híváshoz. Ellenőrizd a kapcsolatodat, és próbáld meg újra.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nem sikerült csatlakozni ehhez a híváshoz. Ellenőrizd a kapcsolatodat, és próbáld meg újra.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nem sikerült frissíteni ezt a hívást a szerveren. Ellenőrizd a kapcsolatodat, és próbáld meg újra.';

  @override
  String get dmAddNote => 'Jegyzet hozzáadása';

  @override
  String get dmEditGroup => 'Csoport szerkesztése';

  @override
  String get dmInviteToCommunity => 'Meghívás közösségbe';

  @override
  String get dmBlock => 'Letiltás';

  @override
  String get dmLeaveGroup => 'Csoport elhagyása';

  @override
  String dmInviteSentFor(String communityName) {
    return 'A(z) $communityName közösségbe szóló meghívó elküldve';
  }

  @override
  String get dmInviteSendFailed =>
      'Nem sikerült elküldeni a meghívót. Próbáld újra.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count tag';
  }

  @override
  String get dmMuteFor15Min => '15 percre';

  @override
  String get dmMuteFor30Min => '30 percre';

  @override
  String get dmMuteFor1Hour => '1 órára';

  @override
  String get dmMuteFor3Hours => '3 órára';

  @override
  String get dmMuteFor4Hours => '4 órára';

  @override
  String get dmMuteFor8Hours => '8 órára';

  @override
  String get dmMuteFor24Hours => '24 órára';

  @override
  String get dmMuteFor3Days => '3 napra';

  @override
  String get dmMuteForever => 'Amíg vissza nem kapcsolom';

  @override
  String get dmPinGroupDm => 'Csoportos beszélgetés rögzítése';

  @override
  String get dmUnpinGroupDm => 'Csoportos beszélgetés rögzítésének feloldása';

  @override
  String get dmUnnamedGroup => 'Névtelen csoport';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName csoportja';
  }

  @override
  String get dmChangeFriendNickname => 'Ismerős becenevének módosítása';

  @override
  String get dmRemoveFriend => 'Eltávolítás az ismerősök közül';

  @override
  String get dmAddFriend => 'Ismerős hozzáadása';

  @override
  String get dmAcceptFriendRequest => 'Ismerősjelölés elfogadása';

  @override
  String get dmIgnoreFriendRequest => 'Ismerősjelölés mellőzése';

  @override
  String get dmFriendRequestSent => 'Ismerősjelölés elküldve';

  @override
  String get dmUnblock => 'Tiltás feloldása';

  @override
  String get dmDebugUser => 'Felhasználó hibakeresése';

  @override
  String get dmDebugChannel => 'Csatorna hibakeresése';

  @override
  String get dmDebugCategory => 'Kategória hibakeresése';

  @override
  String get dmPinned => 'Rögzített DM';

  @override
  String get dmUnpinned => 'Rögzítés feloldva (közvetlen üzenet)';

  @override
  String get dmMuted => 'Némított DM';

  @override
  String get dmUnmuted => 'Némítatlan DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Eltávolítás az ismerősök közül';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Biztosan eltávolítod $username barátként?';
  }

  @override
  String get dmBlockConfirmTitle => 'Felhasználó letiltása';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Biztosan blokkolni szeretnéd $username felhasználót? Nem tud majd üzenetet küldeni neked, és nem küldhet barát kéréseket.';
  }

  @override
  String get dmFriendRequestSentToast => 'Ismerősjelölés elküldve';

  @override
  String get dmAddFriends => 'Ismerősök hozzáadása';

  @override
  String get addFriendSheetTitle => 'Ismerős hozzáadása';

  @override
  String get addFriendUsernameLabel => 'Ismerős felhasználóneve';

  @override
  String get addFriendSendRequest => 'Kérés küldése';

  @override
  String get addFriendNoUserFound =>
      'Nem található felhasználó ezzel a felhasználónévvel.';

  @override
  String get addFriendInvalidUsername =>
      'Adjon meg érvényes felhasználónevet (Felhasználónév#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Ismerősjelölés elküldve';

  @override
  String get addFriendClaimTitle => 'Fejezd be a fiókod regisztrációját';

  @override
  String get addFriendClaimDescription =>
      'Fejezd be a fiókod regisztrációját, hogy ismerősjelöléseket küldhess.';

  @override
  String get addFriendVerifyTitle => 'E-mail-cím megerősítése';

  @override
  String get addFriendVerifyDescription =>
      'Ismerősjelölések küldése előtt meg kell erősítened az e-mail-címedet.';

  @override
  String get addFriendVerifyEmail => 'E-mail-cím megerősítése';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Bejövő barát kérések ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Kimenő barát kérések ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Bejövő ismerősjelölés';

  @override
  String get addFriendOutgoingStatus => 'Ismerősjelölés elküldve';

  @override
  String get addFriendViewProfile => 'Profil megtekintése';

  @override
  String get addFriendAccept => 'Elfogadás';

  @override
  String get addFriendIgnore => 'Elutasítás';

  @override
  String get addFriendAcceptTitle => 'Ismerősjelölés elfogadása';

  @override
  String get addFriendIgnoreTitle => 'Ismerősjelölés mellőzése';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Elfogadod $userName ismerősjelölését?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayName ismerősjelölésének mellőzése?';
  }

  @override
  String get addFriendCancelRequest => 'Kérelem visszavonása';

  @override
  String get addFriendCancelRequestFailed =>
      'Nem sikerült visszavonni az ismerősjelölést. Próbáld újra.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Jelenleg nem fogad ismerősjelöléseket.';

  @override
  String get addFriendUnblockFirst =>
      'Ismerősjelölés küldéséhez előbb oldd fel a letiltását.';

  @override
  String get addFriendCannotSendToSelf =>
      'Nem küldhetsz magadnak ismerősjelölést.';

  @override
  String get addFriendAlreadyFriends =>
      'Már ismerősök vagytok ezzel a felhasználóval.';

  @override
  String get addFriendClaimToSend =>
      'Fejezd be a regisztrációt, hogy ismerősjelöléseket küldhess.';

  @override
  String get addFriendVerifyToSend =>
      'Ismerősjelölések küldése előtt erősítsd meg az e-mail-címedet.';

  @override
  String get addFriendFriendsListFull =>
      'Megtelt az ismerőslistád vagy az övé. Távolíts el valakit, és próbáld újra.';

  @override
  String get addFriendSendFailedTitle =>
      'Nem sikerült elküldeni az ismerősjelölést';

  @override
  String get addFriendSendFailedMessage =>
      'Nem sikerült elküldeni az ismerősjelölést. Próbáld újra.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Rendszer';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Keresd meg álmaid emojiját';

  @override
  String get emojiSearchEmpty =>
      'Nincs olyan emoji, ami megfelelne a keresésednek';

  @override
  String get emojiAutocompleteDefaultLabel => 'Alapértelmezett emoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Ez egy alapértelmezett emoji a $productName alkalmazásban.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Ez az emojit ebből a közösségből származik. Bárhol használhatod.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Ez egy közösség egyéni emojija.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Ez egy közösségi egyéni hangulatjel. Kérd el a szerzőtől a meghívót, hogy használni tudd.';

  @override
  String get emojiInfoFromHeader => 'Ez az emoji innen származik:';

  @override
  String get emojiInfoDiscoverableCommunity => 'Szerepel a Felfedezésben';

  @override
  String get emojiInfoPrivateCommunity => 'Privát közösség';

  @override
  String get emojiInfoVerifiedCommunity => 'Ellenőrzött közösség';

  @override
  String get emojiFrequentlyUsed => 'Gyakran használt';

  @override
  String get emojiTabGifs => 'GIF-ek';

  @override
  String get emojiTabStickers => 'Matricák';

  @override
  String get emojiTabEmojis => 'Emojik';

  @override
  String get gifPickerSearch => 'GIF-ek keresése';

  @override
  String get gifPickerSearchKlipy => 'Klipy keresése';

  @override
  String get gifPickerSearchTenor => 'Tenor keresése';

  @override
  String get gifPickerFavorites => 'Kedvencek';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Még nincsenek kedvenc GIF-ek';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Felkapott GIF-ek';

  @override
  String get gifPickerNoResultsTitle => 'Nincs találat';

  @override
  String get gifPickerNoResultsDescription => 'Próbálj másik keresőkifejezést';

  @override
  String get gifPickerLoadFailedTitle => 'Nem sikerült betölteni a GIF-eket';

  @override
  String get gifPickerLoadFailedBody =>
      'Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get emojiCategoryPeople => 'Személyek';

  @override
  String get emojiCategoryNature => 'Természet';

  @override
  String get emojiCategoryFood => 'Étel és ital';

  @override
  String get emojiCategoryActivity => 'Tevékenységek';

  @override
  String get emojiCategoryTravel => 'Utazás és helyek';

  @override
  String get emojiCategoryObjects => 'Tárgyak';

  @override
  String get emojiCategorySymbols => 'Szimbólumok';

  @override
  String get emojiCategoryFlags => 'Zászlók';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return '$emojiCount darab emojit oldhatsz fel $communityCount közösségből a Plutoniummal.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Ne mutasd többé';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count egyéni emojit',
      one: '1 egyéni emojit',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count közösséget',
      one: '1 közösséget',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Találd meg a tökéletes matricát';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Nincsenek elérhető matricák';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Csatlakozz egy matricákkal rendelkező közösséghez, hogy itt használhasd őket.';

  @override
  String get stickerPickerEmptyHereTitle => 'Nincsenek elérhető matricák';

  @override
  String get stickerPickerEmptyHereBody =>
      'Ebben a beszélgetésben nincsenek elérhető matricák.';

  @override
  String get stickerPickerNoResultsTitle => 'Nem található matrica';

  @override
  String get stickerPickerNoResultsBody =>
      'Próbálj meg egy másik keresőkifejezést.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Oldd fel a Plutoniummal: $stickerCount $communityCount kínálatából.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matrica',
      one: '1 matrica',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Figyelmeztetés külső hivatkozásnál';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Elhagyod a(z) $productName alkalmazást';
  }

  @override
  String get externalLinkWarningDescription =>
      'A külső hivatkozások veszélyesek lehetnek. Kérjük, légy óvatos.';

  @override
  String get externalLinkWarningDestinationUrl => 'Cél URL:';

  @override
  String get externalLinksSectionTitle => 'Külső hivatkozások';

  @override
  String get externalLinksSectionDescription =>
      'Konfiguráld, hogyan kezelje a rendszer a külső hivatkozásokra vonatkozó figyelmeztetéseket.';

  @override
  String get externalLinkWarningTrustPrefix => 'Mindig megbízik ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — kihagyja ezt a figyelmeztetést a következő alkalommal';

  @override
  String get externalLinkVisitSite => 'Webhely felkeresése';

  @override
  String get externalLinkTrustAllLabel =>
      'Minden külső link megjelölése megbízhatóként';

  @override
  String get externalLinkStripTrackingLabel =>
      'Követési paraméterek eltávolítása az URL-ekből';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automatikusan eltávolítja a követési paramétereket (például utm_source, fbclid, gclid) az elküldött üzenetekben lévő URL-ekből. A linket megtisztítja, mielőtt az bárki máshoz eljutna.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Megbízol minden külső hivatkozásban?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Ez megbízhatónak jelöl minden külső hivatkozást, és kihagyja a figyelmeztetést minden domain esetében. A meglévő megbízható domainjeid felülíródnak. Ez kevésbé biztonságos.';

  @override
  String get externalLinkTrustAllConfirmAction =>
      'Összes megjelölése megbízhatóként';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Minden link megbízhatóságának megszüntetése?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'A külső hivatkozásokra vonatkozó figyelmeztetések újra megjelennek. A megbízható domaineket egyenként kell hozzáadnod.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Minden hivatkozás automatikus elfogadásának kikapcsolása';

  @override
  String get externalLinkTrustedAllDescription =>
      'Minden külső hivatkozás megbízható. A figyelmeztetések nem jelennek meg.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count megbízható domain van megadva. Továbbiakat a jelölőnégyzet bepipálásával adhatsz hozzá, amikor külső hivatkozásokat tekintesz meg.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Ha engedélyezve van, nem jelennek meg figyelmeztetések a külső hivatkozásokra. Ez kevésbé biztonságos.';

  @override
  String get imageFileTooLarge =>
      'A képfájl túl nagy. Válassz kisebb, 10 MB alatti fájlt.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Az animált avatarokhoz Plutonium szükséges';

  @override
  String get animatedBannersRequirePlutonium =>
      'Az animált bannerekhez Plutonium szükséges';

  @override
  String get animatedAvifNotSupported => 'Animált AVIF nem támogatott';

  @override
  String get animatedAvifNotSupportedBody =>
      'Az animált AVIF fájlok vágása és forgatása még nem támogatott. Ha folytatod, az eredeti formájában lesz feltöltve.';

  @override
  String get uploadAsIs => 'Feltöltés változatlanul';

  @override
  String get croppingAnimatedNotSupported =>
      'Az animált képek vágása még nem támogatott. Az eredeti feltöltés kerül felhasználásra.';

  @override
  String get cropAvatar => 'Profilkép körbevágása';

  @override
  String get cropBanner => 'Borítókép körbevágása';

  @override
  String get skip => 'Kihagyás';

  @override
  String get crop => 'Vágás';

  @override
  String get cropTouchHint => 'Csippentéssel nagyíthatsz, húzással mozgathatod';

  @override
  String get cropMouseHint =>
      'A sarkok húzásával átméretezhetsz, belül húzva mozgathatod';

  @override
  String get changeYourFluxerTag => 'Felhasználónév módosítása';

  @override
  String get fluxerTagDescriptionBase =>
      'A felhasználónevek csak betűket (a-z, A-Z), számokat (0-9) és aláhúzásjeleket tartalmazhatnak. A felhasználónevek nem különböztetik meg a kis- és nagybetűket.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'A felhasználónevek csak betűket (a-z, A-Z), számokat (0-9) és aláhúzásjeleket tartalmazhatnak. A felhasználónevek nem érzékenyek a kis- és nagybetűk megkülönböztetésére. Bármilyen elérhető 4 számjegyű taget választhatsz a #0000-tól a #9999-ig.';

  @override
  String get fluxerTagDescriptionPremium =>
      'A felhasználónevek csak betűket (a-z, A-Z), számokat (0-9) és aláhúzásjeleket tartalmazhatnak. A felhasználónevek nem érzékenyek a kis- és nagybetűk megkülönböztetésére. Bármilyen elérhető 4 számjegyű taget választhatsz a #0001-től a #9999-ig.';

  @override
  String validationLengthRange(int min, int max) {
    return '$min és $max karakter között';
  }

  @override
  String get validationAllowedChars =>
      'Csak betűk (a-z, A-Z), számok (0-9) és aláhúzásjelek (_)';

  @override
  String get fluxerTagAlreadyTaken => 'A felhasználónév már foglalt';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'A(z) $username#$discriminator Felhasználónév már foglalt. A folytatás automatikusan újragenerálja a megkülönböztető jeledet.';
  }

  @override
  String get customTagIsTemporary => 'Egyéni tag ideiglenes';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Az egyéni 4 számjegyű tagod csak akkor érhető el, amíg a Plutonium előfizetésed aktív. Amikor az előfizetésed lejár $date napon, a tagod egy véletlenszerűen hozzárendelt számra változik egy 3 napos türelmi idő után.';
  }

  @override
  String get customTagTemporaryBody =>
      'Az egyéni 4 számjegyű tagod csak akkor érhető el, amíg a Plutonium előfizetésed aktív. Amikor az előfizetésed lejár, a tagod egy véletlenszerűen hozzárendelt számra változik egy 3 napos türelmi idő után.';

  @override
  String get iUnderstandContinue => 'Értem, folytatás';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Ha elmented ezt a Felhasználónév-et, az egyéni 4 számjegyű tagod véletlenszerű számra változik, amikor a Plutonium előfizetésed véget ér. Ha az előfizetésed nem újul meg, 3 napos türelmi időd lesz, mielőtt a tag megváltozik.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Az egyéni 4 számjegyű tagod (#$discriminator) aktív, amíg a Plutonium előfizetésed aktív. Ha az előfizetésed véget ér, vagy nem újul meg egy 3 napos türelmi idő után, a tagod véletlenszerű számra változik.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Szabd testre a 4 számjegyű tagodat, vagy tartsd meg a felhasználóneved módosításakor';

  @override
  String get fluxerTagUpdated => 'Felhasználónév frissítve';

  @override
  String get fluxerTagUpdateFailed =>
      'A Felhasználónév frissítése sikertelen. Kérlek, próbáld újra.';

  @override
  String get continueAction => 'Folytatás';

  @override
  String get profileCustomizationTitle => 'Profil testreszabása';

  @override
  String get profileCustomizationDescription =>
      'Profilod megjelenésének szerkesztése és élő előnézet megtekintése';

  @override
  String get usernameLabel => 'Felhasználónév';

  @override
  String get claimAccountToChangeFluxerTag =>
      'A felhasználóneved megváltoztatásához fejezd be a fiókod regisztrációját';

  @override
  String get changeFluxerTag => 'Felhasználónév módosítása';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Tetszés szerint alakítsd 4 számjegyű Felhasználónév (#$discriminator) Plutoniummal';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Felhasználónév és 4 számjegyű tag módosítása';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Az egyéni tagged (#$discriminator) Plutonium előfizetésedhez kötődik, és véletlenszerű tagra vált, ha lejár.';
  }

  @override
  String get displayNameLabel => 'Megjelenítendő név';

  @override
  String get pronounsLabel => 'Névmások';

  @override
  String get avatarLabel => 'Profilkép';

  @override
  String get changeAvatar => 'Profilkép módosítása';

  @override
  String get removeAvatar => 'Profilkép eltávolítása';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Ajánlott: 512×512px';

  @override
  String get bannerLabel => 'Borítókép';

  @override
  String get changeBanner => 'Borítókép módosítása';

  @override
  String get removeBanner => 'Borítókép eltávolítása';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Kiemelőszín';

  @override
  String get accentColorDescription =>
      'A profilod szegélyének és borítóképének színét szabályozza';

  @override
  String get aboutMeLabel => 'Rólam';

  @override
  String get aboutMeHelperText =>
      'Használhatsz linkeket, emojikat és Markdown-formázást.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Jelvények';

  @override
  String get profileBadgesSettingsDescription =>
      'Válaszd ki, mely jelvényeket látják mások a profilodon.';

  @override
  String get profileBadgesSettingsEmpty => 'Még nincs egy jelvényed sem.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Nem sikerült betölteni a jelvényeidet.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '$badgeLabel megjelenítése a profilodon';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Az összes jelvény megjelenítése';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count további jelvény, az összes megjelenítése',
      one: '+$count további jelvény, az összes megjelenítése',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Csak akkor látszik, ha a Visionary-jelvényed látható, és nem normál előfizetésként jelenik meg.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium jelvény adatvédelme';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Szabályozd, hogyan jelenjen meg a Plutonium jelvényed mások számára';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutonium jelvény teljes elrejtése';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Teljesen rejtsd el a Plutonium jelvényedet más felhasználók elől';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Plutonium vásárlási dátumának elrejtése';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium vásárlási dátumának elrejtése ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Távolítsd el a Plutonium vásárlásának dátumát a jelvényedről';

  @override
  String get maskVisionaryAsSubscription =>
      'A Visionary megjelenítése normál előfizetésként';

  @override
  String get maskVisionaryDescription =>
      'A Visionary-előfizetés megjelenítése normál előfizetésként';

  @override
  String get hideVisionaryIdBadge =>
      'Visionary-azonosító jelvényének elrejtése';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Látnok azonosító jelvény elrejtése (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Visionary-azonosító jelvényének eltávolítása';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass ezóta: $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Jelvény megjelenítése a profilomon';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Annak elrejtése, mikor kaptad meg az $operatorPassName-t';
  }

  @override
  String get operatorPassHideCount =>
      'Annak elrejtése, hány Operator Passod van';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max. 10 MB. Ajánlott: 512×512px. Animált profilképek (GIF) Plutoniumot igényelnek.';

  @override
  String get bannerPlutoniumUpsell =>
      'Tedd egyedivé a profilodat egy álló vagy animált borítóképével, hogy kitűnjön.';

  @override
  String get getPlutonium => 'Plutonium beszerzése';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'A Plutonium nem vásárolható meg az alkalmazás ezen verziójában.';

  @override
  String get profilePreviewLabel => 'Előnézet';

  @override
  String get profilePreviewMessage => 'Üzenet';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName-tagság kezdete';
  }

  @override
  String get unclaimedAccountTitle => 'Befejezetlen regisztrációjú fiók';

  @override
  String get unclaimedAccountDescription =>
      'A fiókod még nincs igényelve. E-mail és jelszó nélkül elveszítheted a hozzáférést. Igényeld a fiókodat most a biztonság érdekében.';

  @override
  String get claimAccount => 'Fiókregisztráció befejezése';

  @override
  String get profileTypeLabel => 'Profiltípus';

  @override
  String get profileTypeGlobal => 'Globális profil';

  @override
  String get profileTypeGuildDescription =>
      'A közösségi profilodat szerkeszted. Ez a profil csak ebben a közösségben lesz látható, és felülírja a globális profilodat.';

  @override
  String get communityNicknameLabel => 'Közösségi becenév';

  @override
  String get perGuildPremiumUpsellText =>
      'A borítóképed, a kiemelőszíned és a bemutatkozásod közösségenkénti testreszabásához Plutonium szükséges. Közösségi becenevet, profilképet és névmásokat mindenki ingyen beállíthat. Az animált profilképekhez Plutonium szükséges.';

  @override
  String get avatarModeInherit => 'Globális profil használata';

  @override
  String get avatarModeCustom => 'Egyéni kép használata';

  @override
  String get avatarModeUnset => 'Ne mutasd';

  @override
  String get profileSavedToast => 'Profil frissítve';

  @override
  String get sudoTitle => 'Hitelesítsd az adataidat';

  @override
  String get sudoDescription =>
      'Ez a művelet hitelesítést igényel a folytatáshoz.';

  @override
  String get sudoAuthenticatorCode => 'Hitelesítő kód';

  @override
  String get sudoMethodPassword => 'Jelszó';

  @override
  String get sudoMethodTotp => 'Hitelesítő';

  @override
  String get sudoVerificationFailed =>
      'A hitelesítés sikertelen volt. Kérlek, próbáld újra.';

  @override
  String get sudoWrongPassword => 'A jelszó helytelen. Próbáld újra.';

  @override
  String get sudoEmailCodeSend => 'Küldj egy kódot e-mailben';

  @override
  String get sudoEmailCodeSent =>
      'Elküldtünk egy 6 jegyű kódot az e-mail-címedre.';

  @override
  String get sudoEmailCodeLabel => 'Az e-mailben kapott kód';

  @override
  String get sudoEmailCodeResend => 'Küldj egy új kódot';

  @override
  String get sudoSsoReauthHint =>
      'Jelentkezz be újra, hogy megerősítsd, hogy te vagy az.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Jelentkezz be újra';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Bejelentkezés ezzel: $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Egy másik fiókba jelentkeztél be. Azzal a fiókkal jelentkezz be, amelyet itt használsz.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ennek a példánynak a jelszókulcsai nem működnek ebben az alkalmazásban. Használd a hitelesítő alkalmazásodat vagy egy biztonsági kódot, vagy erősítsd meg a weben.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Fiók';

  @override
  String get securityAccountDescription =>
      'Kezeld az e-mail címedet, jelszavadat és fiókbeállításaidat';

  @override
  String get securitySectionTitle => 'Biztonság';

  @override
  String get securitySectionDescription =>
      'Védje meg fiókodat kétfaktoros hitelesítéssel és jelszavaimáddal';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Védd meg a fiókodat kétfaktoros hitelesítéssel';

  @override
  String get securityLoginEmailSectionTitle => 'E-mail beállítások';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Kezeld azt az e-mail címet, amellyel bejelentkezel a $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-mail-cím';

  @override
  String get securityLoginNoEmailSet => 'Nincs beállítva e-mail-cím';

  @override
  String get securityLoginChangeEmail => 'E-mail-cím módosítása';

  @override
  String get securityLoginAddEmail => 'E-mail-cím hozzáadása';

  @override
  String get securityLoginReveal => 'Felfedés';

  @override
  String get securityLoginHide => 'Elrejtés';

  @override
  String get securityLoginPasswordSectionTitle => 'Jelszó';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Változtasd meg a jelszavadat a fiókod biztonságban tartása érdekében';

  @override
  String get securityLoginCurrentPasswordLabel => 'Jelenlegi jelszó';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Utoljára módosítva: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Utoljára módosítva: Soha';

  @override
  String get securityLoginNoPasswordSet => 'Nincs beállítva jelszó';

  @override
  String get securityLoginChangePassword => 'Jelszó módosítása';

  @override
  String get securityLoginSetPassword => 'Jelszó beállítása';

  @override
  String get passwordChangeTitle => 'Jelszó módosítása';

  @override
  String get passwordChangeIntroDescription =>
      'Elküldünk egy ellenőrző kódot az e-mail címedre, hogy megerősítsük személyazonosságodat, mielőtt módosítanánk a jelszavadat.';

  @override
  String get passwordChangeStart => 'Kezdés';

  @override
  String get passwordChangeVerifyTitle => 'E-mail-cím megerősítése';

  @override
  String get passwordChangeVerifyDescription =>
      'Add meg az e-mail címedre küldött ellenőrző kódot.';

  @override
  String get passwordChangeVerificationCode => 'Ellenőrző kód';

  @override
  String get passwordChangeVerify => 'Ellenőrzés';

  @override
  String get passwordChangeNewPasswordTitle => 'Új jelszó beállítása';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Add meg az új jelszavadat lent.';

  @override
  String get passwordChangeNewPassword => 'Új jelszó';

  @override
  String get passwordChangeConfirmPassword => 'Új jelszó megerősítése';

  @override
  String get passwordChangeSubmit => 'Jelszó módosítása';

  @override
  String get passwordChangeSuccess => 'Jelszó megváltoztatva';

  @override
  String get passwordChangePasswordsDoNotMatch => 'A jelszavak nem egyeznek';

  @override
  String get passwordChangeInvalidCode => 'Érvénytelen vagy lejárt kód';

  @override
  String get emailChangeTitle => 'E-mail-cím módosítása';

  @override
  String get emailChangeIntroDescription =>
      'Az e-mail cím megváltoztatása előtt ellenőrző kódokat küldünk az Ön személyazonosságának igazolásához.';

  @override
  String get emailChangeStart => 'Kezdés';

  @override
  String get emailChangeVerifyOriginalTitle =>
      'Jelenlegi e-mail cím ellenőrzése';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Adja meg az aktuális e-mail címére küldött ellenőrző kódot.';

  @override
  String get emailChangeNewEmailTitle => 'Új e-mail-cím megadása';

  @override
  String get emailChangeNewEmailDescription =>
      'Adja meg az új e-mail címet, amelyet használni szeretne.';

  @override
  String get emailChangeNewEmailLabel => 'Új e-mail-cím';

  @override
  String get emailChangeNewEmailSubmit => 'Ellenőrző kód küldése';

  @override
  String get emailChangeVerifyNewTitle => 'Új e-mail cím ellenőrzése';

  @override
  String get emailChangeVerifyNewDescription =>
      'Adja meg az új e-mail címére küldött ellenőrző kódot.';

  @override
  String get emailChangeSuccess => 'E-mail-cím megváltoztatva';

  @override
  String get emailChangeInvalidCode => 'Érvénytelen vagy lejárt kód';

  @override
  String get resend => 'Újraküldés';

  @override
  String resendCountdown(int seconds) {
    return 'Újraküldés ($seconds mp)';
  }

  @override
  String get verificationCode => 'Ellenőrző kód';

  @override
  String get verify => 'Ellenőrzés';

  @override
  String get enable => 'Engedélyezés';

  @override
  String get disable => 'Kikapcsolás';

  @override
  String get delete => 'Törlés';

  @override
  String get save => 'Mentés';

  @override
  String get securityTfaSectionTitle => 'Kétlépcsős azonosítás';

  @override
  String get securityTfaSectionDescription =>
      'Tedd még biztonságosabbá a fiókodat';

  @override
  String get securityTfaAuthenticatorApp => 'Hitelesítő alkalmazás';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'A kétlépcsős azonosítás engedélyezve van';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Használj hitelesítő alkalmazást a kétlépcsős azonosításhoz szükséges kódok generálásához';

  @override
  String get securityTfaBackupCodes => 'Biztonsági kódok';

  @override
  String get securityTfaBackupCodesDescription =>
      'Fiók-helyreállító biztonsági kódok megtekintése és kezelése';

  @override
  String get securityTfaViewCodes => 'Kódok megtekintése';

  @override
  String get securityPasskeysSectionTitle => 'Jelszókulcsok';

  @override
  String get securityPasskeysSectionDescription =>
      'Használjon jelszó nélküli kulcsokat a jelszó nélküli bejelentkezéshez és a kétfaktoros hitelesítéshez';

  @override
  String get securityPasskeysRegistered => 'Regisztrált jelszókulcsok';

  @override
  String get securityPasskeysNone =>
      'Nincsenek regisztrált jelszó nélküli kulcsok';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jelszó nélküli kulcs',
      one: 'jelszó nélküli kulcs',
    );
    return '$count $_temp0 regisztrálva (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Jelszókulcs hozzáadása';

  @override
  String securityPasskeysAdded(String date) {
    return 'Hozzáadva: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Utoljára használva: $date';
  }

  @override
  String get securityPasskeysRename => 'Átnevezés';

  @override
  String get securityPasskeysDeleteTitle => 'Jelszókulcs törlése';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Biztosan törölni szeretné a(z) „$name” jelszó nélküli kulcsot?';
  }

  @override
  String get securityPasskeyNameTitle => 'Jelszókulcs elnevezése';

  @override
  String get securityPasskeyNameLabel => 'Jelszókulcs neve';

  @override
  String get securityPasskeyNameHint =>
      'pl. YubiKey, iPhone, munkahelyi számítógép';

  @override
  String get securityClaimTitle => 'Biztonsági funkciók';

  @override
  String get securityClaimDescription =>
      'Fejezd be a fiókod regisztrációját, hogy hozzáférhess a biztonsági funkciókhoz, például a kétlépcsős azonosításhoz és a jelszókulcsokhoz.';

  @override
  String get securityVerifyEmailRequired =>
      'E-mail címedet igazolnod kell, mielőtt beállíthatod a kétfaktoros hitelesítést vagy a jelszómentes belépést.';

  @override
  String get totpEnableTitle => 'Hitelesítő alkalmazás beállítása';

  @override
  String get totpEnableDescription =>
      'Olvassa be a QR-kódot a hitelesítő alkalmazásoddal, hogy kódokat generáljon a kétfaktoros hitelesítéshez.';

  @override
  String get totpEnableCodeLabel => 'Kód';

  @override
  String get totpEnableCodeHint =>
      'Add meg a 6 számjegyű kódot a hitelesítő alkalmazásodból';

  @override
  String get totpEnableSuccess => 'A kétfaktoros hitelesítés engedélyezve lett';

  @override
  String get totpDisableTitle => 'Hitelesítő alkalmazás eltávolítása';

  @override
  String get totpDisableDescription =>
      'Add meg a 6 számjegyű kódot a hitelesítő alkalmazásodból a kétfaktoros hitelesítés letiltásához.';

  @override
  String get totpDisableSuccess => 'Kétlépcsős azonosítás kikapcsolva';

  @override
  String get backupCodesTitle => 'Biztonsági kódok';

  @override
  String get backupCodesWarning =>
      'Ha elveszíted a hozzáférést a hitelesítő alkalmazásodhoz, és nincsenek meg ezek a kódok, akkor véglegesen kizáródsz a fiókodból. Töltsd le vagy másold ki őket most, és tárold őket biztonságos helyen.';

  @override
  String get backupCodesCopy => 'Másolás';

  @override
  String get backupCodesCopied =>
      'A biztonsági mentési kódok a vágólapra másolva';

  @override
  String get backupCodesAcknowledge =>
      'Letöltöttem vagy kimásoltam a biztonsági mentési kódjaimat, és biztonságos helyen tároltam őket.';

  @override
  String get backupCodesDone => 'Kész';

  @override
  String get dangerZoneSectionTitle => 'Veszélyzóna';

  @override
  String get dangerZoneSectionDescription =>
      'Visszavonhatatlan és pusztító műveletek';

  @override
  String get dangerZoneDisableTitle => 'Fiók inaktiválása';

  @override
  String get dangerZoneDisableDescription =>
      'Ideiglenesen inaktiválhatod a fiókodat. Később újraaktiválhatod, ha bejelentkezel.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Fiókod és személyes adataid törlése. Az üzeneteidet is törölheted.';

  @override
  String get dangerZoneDeleteIntro =>
      'A fiókod, a profilod és a személyes adataid törlődnek. Azok az üzenetek, amelyeket nem törölsz, ott maradnak, ahová küldted őket, a neved és a profilod nélkül.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Az üzeneteim törlése is';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'A fiókoddal együtt törli az összes üzenetet, amelyet DM-ekben, csoportos beszélgetésekben és közösségekben küldtél.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Ha meg szeretnél tartani egy másolatot az adataidról, előbb kérj exportot itt: $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Törlés 14 nap múlva';

  @override
  String get dangerZoneDeleteLaterHint =>
      'A 14 nap alatt bejelentkezéssel megszakíthatod a törlést.';

  @override
  String get dangerZoneDeleteSchedule => 'Törlés ütemezése';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'A fiókod a példány várakozási ideje után törlődik. Ha előtte bejelentkezel, a törlés megszakad.';

  @override
  String get dangerZoneDeleteNow => 'Törlés most';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Most törlöd a fiókodat?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'A fiókod azonnal törlődik, és nem állítható vissza.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'A Plutonium-előfizetésedet az Apple számlázza. A fiókod törlése nem mondja le, ezért előbb mondd le az App Store-ban.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'A Plutonium-előfizetésedet a Google Play számlázza. A fiókod törlése nem mondja le, ezért előbb mondd le a Google Playen.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'A fiókod letiltása minden munkamenetből kiléptet. Bármikor újra aktiválhatod a fiókodat, ha újra bejelentkezel.';

  @override
  String get dangerZoneDeleteTitle => 'Fiók törlése';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'A fiók nem törölhető';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Ezeknek a közösségeknek te vagy a tulajdonosa. A fiókod törlése előtt mindegyiket töröld, vagy add át egy másik tagnak.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Koppints egy közösségre a beállításai megnyitásához. A „Közösség törlése” legalul található. Az átadáshoz nyisd meg a „Tagok” részt, koppints egy tagra, koppints a profilján a három pontra, és válaszd a „Tulajdonjog átruházása” lehetőséget.';

  @override
  String get claimAccountTitle => 'Fejezd be a fiókod regisztrációját';

  @override
  String get claimAccountDescription =>
      'Fejezd be a fiókod regisztrációját egy e-mail-cím és jelszó megadásával. A befejezés előtt ellenőrző kódot küldünk az e-mail-címed megerősítéséhez.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Jelszó';

  @override
  String get claimAccountSendCode => 'Kód küldése';

  @override
  String get claimAccountVerifyDescription =>
      'Add meg az e-mail-címedre küldött kódot az ellenőrzéshez. A jelszavad a kód megerősítése után lesz beállítva.';

  @override
  String get claimAccountSuccess => 'A fiókregisztráció sikeresen befejeződött';

  @override
  String get genericError => 'Hiba történt';

  @override
  String get networkErrorMessage =>
      'Valami hiba történt. Kérlek, próbáld újra.';

  @override
  String get invalidCode => 'Érvénytelen kód';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éve',
      one: '1 éve',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hónapja',
      one: '1 hónapja',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count napja',
      one: '1 napja',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count órája',
      one: '1 órája',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perce',
      one: '1 perce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hete',
      one: '1 hete',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc múlva',
      one: '1 perc múlva',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count órán belül',
      one: '1 órán belül',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap múlva',
      one: '1 nap múlva',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hét múlva',
      one: '1 hét múlva',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hónap múlva',
      one: '1 hónap múlva',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éven belül',
      one: '1 éven belül',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'épp most';

  @override
  String get authorizedAppsTitle => 'Engedélyezett alkalmazások';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Ezek az alkalmazások kaptak hozzáférést a $productName-fiókodhoz.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Nincsenek engedélyezett alkalmazások';

  @override
  String get authorizedAppsEmptyDescription =>
      'Még egyetlen alkalmazásnak sem adtál hozzáférést a fiókodhoz.';

  @override
  String get authorizedAppsLoadError =>
      'Nem sikerült betölteni az engedélyezett alkalmazásokat';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$date napon engedélyezve';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Engedélyek megadva';

  @override
  String get authorizedAppsRevoke => 'Visszavonás';

  @override
  String get authorizedAppsRevokeTitle =>
      'Alkalmazás hozzáférésének visszavonása';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Biztosan vissza akarod vonni a hozzáférést a(z) $appName számára? Ez az alkalmazás ezután nem fér hozzá a fiókodhoz.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Hozzáférés az alapvető profiladataidhoz (felhasználónév, profilkép stb.)';

  @override
  String get authorizedAppsScopeEmail => 'E-mail-címed megtekintése';

  @override
  String get authorizedAppsScopeGuilds =>
      'Azoknak a közösségeknek a megtekintése, amelyeknek tagja vagy';

  @override
  String get authorizedAppsScopeConnections => 'Kapcsolt fiókok megtekintése';

  @override
  String get authorizedAppsScopeBot =>
      'Bot hozzáadása egy közösséghez a kért jogosultságokkal';

  @override
  String get authorizedAppsScopeAdmin => 'Adminisztratív végpontok elérése';

  @override
  String get applicationsTitle => 'Alkalmazások';

  @override
  String get applicationsCreate => 'Alkalmazás létrehozása';

  @override
  String get applicationsCreateSubmit => 'Létrehozás';

  @override
  String get applicationsCreateClaimTooltip =>
      'Alkalmazások létrehozásához fejezd be a fiókod regisztrációját.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Dokumentáció olvasása ($domain)';
  }

  @override
  String get applicationsLoadError =>
      'Nem sikerült betölteni az alkalmazásokat';

  @override
  String get applicationsLoadErrorDescription =>
      'Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get applicationsEmptyTitle => 'Még nincsenek alkalmazások';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Hozd létre az első alkalmazásodat a(z) $apiName használatához.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Létrehozva: $date';
  }

  @override
  String get applicationsName => 'Alkalmazás neve';

  @override
  String get applicationsNameHint => 'Saját alkalmazás';

  @override
  String get applicationsNameRequired => 'Az alkalmazás neve kötelező';

  @override
  String get applicationsBackToList => 'Vissza a listához';

  @override
  String get applicationsDetailLoadError =>
      'Nem sikerült betölteni az alkalmazást';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Próbáld újra, vagy térj vissza az alkalmazások listájához.';

  @override
  String get applicationsId => 'Alkalmazásazonosító';

  @override
  String get applicationsCopyId => 'Azonosító másolása';

  @override
  String get applicationsSecretsTitle => 'Titkos kulcsok és tokenek';

  @override
  String get applicationsSecretsDescription =>
      'Őrizd meg őket biztonságosan. Az újragenerálás működésképtelenné teszi a meglévő integrációkat.';

  @override
  String get applicationsClientSecret => 'Kliens titkos kulcsa';

  @override
  String get applicationsBotToken => 'Bottoken';

  @override
  String get applicationsRegenerate => 'Újragenerálás';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Újragenerálod a kliens titkos kulcsát?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Újragenerálod a bot tokenjét?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Az újragenerálás érvényteleníti a jelenlegi titkos kulcsot. Frissítsd az összes kódot, amely a régi értéket használja.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Az újragenerálás érvényteleníti az aktuális tokent. Frissítsd az összes kódot, amely a régi értéket használja.';

  @override
  String get applicationsClientSecretRegenerated =>
      'A kliens titkos kulcsa újra lett generálva. Frissítsd az összes kódot, amely a régi kulcsot használja.';

  @override
  String get applicationsBotTokenRegenerated =>
      'A bottoken újra lett generálva. Frissítsd az összes kódot, amely a régi tokent használja.';

  @override
  String get applicationsRegenerateFailed =>
      'Nem sikerült újra létrehozni a titkos kulcsot';

  @override
  String get applicationsInfoTitle => 'Alkalmazás adatai';

  @override
  String get applicationsInfoDescription =>
      'Alapbeállítások és engedélyezett átirányítási URI-k.';

  @override
  String get applicationsPublicBot => 'Nyilvános bot';

  @override
  String get applicationsPublicBotDescription =>
      'Engedélyezi, hogy bárki meghívhassa ezt a botot a közösségeibe.';

  @override
  String get applicationsRequireCodeGrant =>
      'OAuth2 engedélyezési kód megkövetelése';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'A bot meghívásához átirányítási URI és engedélyezési kód szükséges.';

  @override
  String get applicationsRedirectUris => 'Átirányítási URI-k';

  @override
  String get applicationsAddRedirect => 'Átirányítás hozzáadása';

  @override
  String get applicationsDeleteRedirect => 'Átirányítási URI törlése';

  @override
  String get applicationsBotProfileTitle => 'Botprofil';

  @override
  String get applicationsBotProfileDescription =>
      'A botod profilképe, címkéje és részletes profiladatai.';

  @override
  String get applicationsBotAvatar => 'Bot profilképe';

  @override
  String get applicationsUsernameRequired => 'Felhasználónév megadása kötelező';

  @override
  String get applicationsUsernameTooLong =>
      'A felhasználónév legfeljebb 32 karakterből állhat';

  @override
  String get applicationsUsernameInvalid =>
      'A felhasználónév csak betűket, számokat és aláhúzásjeleket tartalmazhat';

  @override
  String get applicationsBotUsername => 'Bot felhasználóneve';

  @override
  String get applicationsDiscriminator => 'Számazonosító';

  @override
  String get applicationsBotBio => 'Bot bemutatkozása';

  @override
  String get applicationsBotBioHint =>
      'Egy segítőkész bot, ami csodálatos dolgokra képes!';

  @override
  String get applicationsNoBotBanner => 'A botnak nincs borítóképe';

  @override
  String get applicationsFriendlyBot => 'Barátságos bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'A felhasználók kézi jóváhagyást igénylő ismerősjelöléseket küldhetnek ennek a botnak.';

  @override
  String get applicationsManualFriendApproval =>
      'Ismerősjelölések kézi jóváhagyásának megkövetelése';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'A botnak küldött ismerősjelöléseket kézzel kell jóváhagyni.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URL-készítő';

  @override
  String get applicationsOauthBuilderDescription =>
      'Hozz létre egy engedélyezési URL-t hatókörökkel és jogosultságokkal.';

  @override
  String get applicationsScopes => 'Hatókörök';

  @override
  String get applicationsRedirectUri => 'Átirányítási URI';

  @override
  String get applicationsSelectRedirectUri => 'Átirányítási URI kiválasztása';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Átirányítási URI szükséges, mert ez a bot OAuth2 engedélyezési kódot igényel.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Átirányítási URI szükséges, ha a bot hatókörön kívül más hatókört is használsz.';

  @override
  String get applicationsBotPermissions => 'Botjogosultságok';

  @override
  String get applicationsAuthorizeUrl => 'URL engedélyezése';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Hatókörök kiválasztása (és átirányítási URI, ha szükséges)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Engedélyezési URL másolása';

  @override
  String get applicationsCopiedUrl => 'URL kimásolva a vágólapra';

  @override
  String get applicationsDangerTitle => 'Veszélyzóna';

  @override
  String get applicationsDangerSubtitle =>
      'Ezt nem lehet visszavonni. Az alkalmazás eltávolítása a botját is törli.';

  @override
  String get applicationsDangerHelper =>
      'Törlés után az alkalmazás és a hitelesítő adatai véglegesen eltávolításra kerülnek.';

  @override
  String get applicationsDelete => 'Alkalmazás törlése';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Biztosan törölni szeretnéd a(z) $name alkalmazást? Ez a művelet nem vonható vissza. Minden kapcsolódó adat, beleértve a botfelhasználót is, véglegesen törlődik.';
  }

  @override
  String get applicationsDeleteFailed => 'Nem sikerült törölni az alkalmazást';

  @override
  String get applicationsUpdated => 'Alkalmazás sikeresen frissítve';

  @override
  String get applicationsNoChanges => 'Nincs menthető változás';

  @override
  String get applicationsSearchBots => 'Alkalmazások és botok';

  @override
  String get applicationsSearchBotsDescription =>
      'Alkalmazások és botok létrehozása és kezelése a fiókodhoz';

  @override
  String get applicationsSearchInfoDescription =>
      'Alapvető alkalmazásadatok és átirányítási URI-k szerkesztése';

  @override
  String get applicationsSearchBotProfileDescription =>
      'A bot profilképének, címkéjének, bemutatkozásának, borítóképének és ismerősjelölési beállításainak szerkesztése';

  @override
  String get applicationsSearchOauthDescription =>
      'Engedélyezési URL létrehozása hatókörökkel, átirányításokkal és botjogosultságokkal';

  @override
  String get applicationsSearchSecretsDescription =>
      'Kliensek titkos kulcsainak és bottokeneknek a megtekintése és újragenerálása';

  @override
  String get applicationsSearchBotsKeyword => 'Botok';

  @override
  String get applicationsSearchDocumentation => 'Dokumentáció';

  @override
  String get blockedUsersTitle => 'Letiltott felhasználók';

  @override
  String get blockedUsersDescription =>
      'A letiltott felhasználók nem küldhetnek neked ismerősjelölést vagy közvetlen üzenetet.';

  @override
  String get blockedUsersEmptyTitle => 'Nincsenek letiltott felhasználók';

  @override
  String get blockedUsersEmptyDescription => 'Még senkit sem tiltottál le.';

  @override
  String get blockedUsersLoadError =>
      'Nem sikerült betölteni a letiltott felhasználókat';

  @override
  String get blockedUsersUnblock => 'Tiltás feloldása';

  @override
  String get blockedUsersUnblockTitle => 'Felhasználó letiltásának feloldása';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Biztosan fel akarod oldani a(z) $username letiltását?';
  }

  @override
  String get blockedUsersCopyTag => 'Felhasználónév másolása';

  @override
  String get blockedUsersCopyId => 'Felhasználói azonosító másolása';

  @override
  String get userProfileLoadError => 'Nem sikerült betölteni a profil';

  @override
  String get userProfileLoading => 'Profil betöltése';

  @override
  String get userProfileRetry => 'Újrapróbálkozás';

  @override
  String get userProfileMessage => 'Üzenet';

  @override
  String get userProfileVoiceCall => 'Hanghívás';

  @override
  String get userProfileVideoCall => 'Videóhívás';

  @override
  String get userProfileEditProfile => 'Profil szerkesztése';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName munkatárs';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName Közösségi Csapat';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName hibavadász';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName előfizető $date óta';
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
    return '$productName Visionary $date óta';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID: $sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Közös ismerősök ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Közös közösségek ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Közös ismerősök';

  @override
  String get userProfileMutualCommunitiesTitle => 'Közös közösségek';

  @override
  String get userProfileNoMutualFriends => 'Nincsenek közös ismerősök.';

  @override
  String get userProfileNoMutualCommunities => 'Nincsenek közös közösségek.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Becenév: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM megnyitása';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Letiltottad $username felhasználót. Nem tudsz üzenetet küldeni, amíg fel nem oldod a tiltást.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Tiltás feloldása';

  @override
  String get userProfileOpenDm => 'DM megnyitása';

  @override
  String get userProfileNoteTitle => 'Megjegyzés';

  @override
  String get userProfileNoteVisibility => '(csak te láthatod)';

  @override
  String get userProfileNoteSave => 'Mentés';

  @override
  String get userProfileNoteDelete => 'Törlés';

  @override
  String get userProfileMemberSince => 'Tag ekkortól';

  @override
  String get userProfileAboutMe => 'Rólam';

  @override
  String get userProfileRoles => 'Szerepkörök';

  @override
  String get memberRoleAdd => 'Szerepkör hozzáadása';

  @override
  String memberRoleRemove(String roleName) {
    return '$roleName szerepkör eltávolítása';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Ennek a felhasználónak nincsenek szerepkörei ebben a közösségben.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Még nincsenek szerepkörök. Szerepkörök hozzáadása itt: $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Nincsenek elérhető szerepkörök';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Ebben a közösségben jelenleg nincsenek kiosztható szerepkörök, de létrehozhatsz egy újat itt: $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Közösségi beállítások';

  @override
  String get guildSettingsRolesTab => 'Szerepkörök';

  @override
  String get memberRolesConfirmOk => 'Rendben';

  @override
  String get userProfileLocalTime => 'Helyi idő';

  @override
  String get profileLocalTimeSettingsTitle => 'Profil helyi ideje';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Állítsd be egyszer az időzónádat, hogy a(z) $productName a nyári időszámítás változásakor is naprakészen tarthassa az UTC-eltolódásodat. Mások csak az UTC-eltolódásodat látják, a pontos időzóna-azonosítódat nem.';
  }

  @override
  String get profileLocalTimeEditButton => 'Helyi idő szerkesztése';

  @override
  String get profileLocalTimeTimezoneLabel => 'Időzóna';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Válaszd ki, melyik időzóna alapján számolja ki a(z) $productName a profilodon megjelenő helyi idő UTC-eltolását.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Időzónák keresése';

  @override
  String get profileLocalTimeNotSet => 'Nincs beállítva';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Ha megosztod a helyi időt a profilodon, mások csak az aktuális UTC-eltolódásodat látják. A pontos időzóna-azonosítót, például ezt: $timezoneIdentifierExample, nem látják. A(z) $productName csak azért tárolja ezt az azonosítót, hogy az eltolódás a nyári időszámítás változásakor automatikusan frissülhessen.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Mindenki';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Bárki láthatja a helyi idődet, aki megtekintheti a teljes profilodat';

  @override
  String get profileLocalTimePrivacyFriends => 'Ismerősök';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Az ismerőseid láthatják a helyi idődet';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Közösségi tagok';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'A közösségeid tagjai láthatják a helyi idődet';

  @override
  String get userProfileSameTimeAsYou => 'Ugyanannyi az idő, mint nálad';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Időeltérés hozzád képest: +$duration';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Időeltérés hozzád képest: −$duration';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours óra',
      one: '1 óra',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc',
      one: '1 perc',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours óra',
      one: '1 óra',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc',
      one: '1 perc',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Felhasználónév másolása';

  @override
  String get userProfileCopyUserId => 'Felhasználói azonosító másolása';

  @override
  String get userProfileViewMainProfile => 'Fő profil megtekintése';

  @override
  String get userProfileViewCommunityProfile => 'Közösségi profil megtekintése';

  @override
  String get userProfileBlockUser => 'Felhasználó letiltása';

  @override
  String get userProfileUnblockUser => 'Felhasználó letiltásának feloldása';

  @override
  String get userProfileRemoveFriend => 'Eltávolítás az ismerősök közül';

  @override
  String get userProfileBlockConfirmTitle => 'Felhasználó letiltása';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Biztosan le szeretnéd tiltani $username felhasználót?';
  }

  @override
  String get userProfileUnblockConfirmTitle =>
      'Felhasználó letiltásának feloldása';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Biztosan fel szeretnéd oldani $username felhasználó tiltását?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle =>
      'Eltávolítás az ismerősök közül';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Biztosan el szeretnéd távolítani $username ismerőseid közül?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nem sikerült menteni a jegyzetet';

  @override
  String get userProfileChangeNickname => 'Becenév módosítása';

  @override
  String get userProfileKick => 'Kirúgás';

  @override
  String get userProfileBan => 'Kitiltás';

  @override
  String get userProfileTimeout => 'Ideiglenes korlátozás';

  @override
  String get userProfileRemoveTimeout => 'Ideiglenes korlátozás feloldása';

  @override
  String get userProfileTransferOwnership => 'Tulajdonjog átruházása';

  @override
  String get userProfileReportMessage => 'Üzenet bejelentése';

  @override
  String get userProfileReportUserProfile => 'Profil bejelentése';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username kirúgása?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Biztosan ki szeretnéd rúgni $username felhasználót? Új meghívóval újra csatlakozhat.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Eltávolítod a némítást?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'A némítás eltávolítása lehetővé teszi $username számára, hogy újra üzeneteket küldjön, reagáljon és csatlakozzon hangcsatornákhoz.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Átadod a tulajdonjogot?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Átadod ennek a közösségnek a tulajdonjogát $username számára? Ez visszafordíthatatlan, és elveszíted az összes tulajdonosi jogosultságot.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username kitiltása';
  }

  @override
  String get userProfileBanDurationLabel => 'Kitiltás időtartama';

  @override
  String get userProfileBanCustomSecondsLabel => 'Egyéni időtartam (másodperc)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Bármilyen érték $min és $max másodperc között';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Üzenetelőzmények törlése';

  @override
  String get userProfileBanDeleteNone => 'Ne törölj semmit';

  @override
  String get userProfileBanDelete24h => 'Előző 24 óra';

  @override
  String get userProfileBanDelete7d => 'Előző 7 nap';

  @override
  String get userProfileBanReasonLabel => 'Ok (opcionális)';

  @override
  String get userProfileBanReasonHint => 'Add meg a kitiltás okát';

  @override
  String get userProfileBanSubmit => 'Tag kitiltása';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username némítása';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Ideiglenes korlátozás időtartama';

  @override
  String get userProfileTimeoutSubmit => 'Tag némítása';

  @override
  String get userProfileNicknameLabel => 'Becenév';

  @override
  String get userProfileNicknameHint => 'Adj meg egy becenevet';

  @override
  String get userProfileNicknameSave => 'Mentés';

  @override
  String userProfileKickSuccess(String username) {
    return '$username eltávolítva';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username kitiltva';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username némítva';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Eltávolítva a némítás $username számára';
  }

  @override
  String get userProfileNicknameSuccess => 'Becenév frissítve';

  @override
  String get userProfileTransferSuccess => 'Tulajdonjog átruházva';

  @override
  String get durationPermanent => 'Végleges';

  @override
  String get duration60Seconds => '60 másodperc';

  @override
  String get duration5Minutes => '5 perc';

  @override
  String get duration10Minutes => '10 perc';

  @override
  String get duration1Hour => '1 óra';

  @override
  String get duration12Hours => '12 óra';

  @override
  String get duration1Day => '1 nap';

  @override
  String get duration3Days => '3 nap';

  @override
  String get duration5Days => '5 nap';

  @override
  String get duration1Week => '1 hét';

  @override
  String get duration2Weeks => '2 hét';

  @override
  String get duration1Month => '1 hónap';

  @override
  String get durationCustom => 'Egyéni…';

  @override
  String typingIndicatorOne(String name) {
    return '$name ír...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 és $name2 írnak...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 és $name3 írnak...';
  }

  @override
  String get typingIndicatorMultiple => 'Többen is épp írnak...';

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
      'Egy maréknyi billentyűzet-harcos gyülekezik...';

  @override
  String get typingIndicatorSymphony =>
      'A billentyűk koppanásának szimfóniája zajlik...';

  @override
  String get typingIndicatorFiesta => 'Itt teljes kiőrlésű író-parti zajlik';

  @override
  String get typingIndicatorApocalypse => 'Hú, ez egy írói apokalipszis';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Örülünk, hogy itt vagy, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Üdv, $username! Érezd magad otthon.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Szia, $username! Örülünk, hogy itt vagy.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Szia, $username! Csatlakozz, amikor készen állsz.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Szia $username, örülünk, hogy itt vagy!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Szia, $username! Reméljük, jól érzed magad nálunk.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Szia, $username, üdv a fedélzeten!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Örülünk, hogy itt vagy, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Üdv, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Üdv, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Üdv, $username! Örülünk, hogy itt vagy.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Üdv, $username! Reméljük, jól érzed magad nálunk.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Üdv, $username! A következő beszélgetésed itt kezdődik.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Üdvözlünk, $username! Örülünk, hogy itt vagy.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Örülünk, hogy látunk, $username! Üdv a fedélzeten.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Szia, $username! Örülünk, hogy velünk vagy.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Megérkeztél, $username! Kezdjünk is hozzá.';
  }

  @override
  String get relativeTimeShortNow => 'most';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}p',
      one: '1p',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countó',
      one: '1ó',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}n',
      one: '1n',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}h',
      one: '1h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$counté',
      one: '1é',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Saját eszközök';

  @override
  String get linkedDevicesDescription =>
      'Tekintsd meg az összes eszközt, amely jelenleg be van jelentkezve a fiókodba. Vonj vissza minden olyan munkamenetet, amelyet nem ismersz fel.';

  @override
  String get linkedDevicesCurrentDevice => 'Jelenlegi eszköz';

  @override
  String get linkedDevicesOtherDevices => 'Egyéb eszközök';

  @override
  String get linkedDevicesEnterSelection => 'Kiválasztás mód bekapcsolása';

  @override
  String get linkedDevicesExitSelection => 'Kiválasztás mód kikapcsolása';

  @override
  String get linkedDevicesSelectAll => 'Összes kijelölése';

  @override
  String get linkedDevicesClearSelection => 'Kijelölés törlése';

  @override
  String get linkedDevicesRevokeTooltip => 'Eszköz visszavonása';

  @override
  String get linkedDevicesSignOutAll =>
      'Kijelentkezés az összes többi eszközről';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jelentkeztess ki $count eszközt',
      one: 'Jelentkeztess ki 1 eszközt',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jelentkeztess ki $count eszközt',
      one: 'Jelentkeztess ki 1 eszközt',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Kijelentkezés az összes többi eszközről';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ez kijelentkezteti a kijelölt eszközöket a fiókodból. Újra be kell jelentkezned azokon az eszközökön.',
      one:
          'Ez kijelentkezteti a kijelölt eszközt a fiókodból. Újra be kell jelentkezned azon az eszközön.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Ez kijelentkezteti a kijelölt eszközöket a fiókodból. Újra be kell jelentkezned azokon az eszközökön.';

  @override
  String get linkedDevicesSignOutConfirm => 'Folytatás';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Minden kijelentkeztetett eszközön újra be kell jelentkezned';

  @override
  String get linkedDevicesLoadErrorTitle => 'Hálózati hiba';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Problémáink vannak a tér-idő kontinuumhoz való kapcsolódással. Kérjük, ellenőrizd a kapcsolatodat, és próbáld újra.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eszközök visszavonva',
      one: 'Eszköz visszavonva',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nem sikerült kijelentkeztetni. Próbáld újra.';

  @override
  String get linkedDevicesUnknownOs => 'Ismeretlen operációs rendszer';

  @override
  String get linkedDevicesUnknownPlatform => 'Ismeretlen platform';

  @override
  String get linkedDevicesViewDetails => 'Részletek megtekintése';

  @override
  String get linkedDevicesDetailsTitle => 'Eszköz részletei';

  @override
  String get linkedDevicesDetailsDevice => 'Eszköz';

  @override
  String get linkedDevicesDetailsClient => 'Kliens';

  @override
  String get linkedDevicesDetailsLocation => 'Hely';

  @override
  String get linkedDevicesDetailsIp => 'IP-cím';

  @override
  String get linkedDevicesDetailsLastUsed => 'Utolsó használat';

  @override
  String get linkedDevicesCurrentSession => 'Jelenlegi munkamenet';

  @override
  String get linkedDevicesUnknown => 'Ismeretlen';

  @override
  String get slowmodeStatusEnabled => 'A lassú mód be van kapcsolva';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Lassú mód aktív ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'A lassú mód $durationLabel értékre van állítva, de te mentesülsz alóla.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'A lassú mód $durationLabel értékre van állítva. Várj, mielőtt újabb üzenetet küldenél.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'A lassú mód $durationLabel értékre van állítva ezen a csatornán.';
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
      'Ebben a csatornában nem küldhetsz üzeneteket.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Rendszerüzenetek a(z) $productName munkatársaitól. Itt nem válaszolhatsz.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Az üzenetküldés átmenetileg szünetel ebben a közösségben.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Ideiglenes korlátozás alatt állsz. A lejártáig nem küldhetsz üzeneteket, nem reagálhatsz és nem csatlakozhatsz hangbeszélgetéshez.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Ahhoz, hogy ebben a közösségben üzeneteket küldhess, be kell fejezned a fiókod regisztrációját.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Ahhoz, hogy üzeneteket küldhess ebben a közösségben, igazolnod kell az e-mail-címedet.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'A fiókod túl új ahhoz, hogy üzeneteket küldj ebben a közösségben.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Még nem vagy elég régóta tagja ennek a közösségnek ahhoz, hogy üzeneteket küldhess.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-mail-cím megerősítése';

  @override
  String get accountLimitedNotice =>
      'Az üzenetküldés jelenleg szünetel a fiókodban. Nézd meg az e-mailjeidet: egy gyors lépés, és folytathatod.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Nem ment át az SMS-em';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Írj a(z) $supportEmail címre, és egy munkatársunk átnézi a fiókodat. Arra az e-mailre is válaszolhatsz, amit küldtünk neked.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Ország, ahol vagy';

  @override
  String get messagingPausedHelpCopyDetails => 'Adatok másolása';

  @override
  String get messagingPausedHelpEmailSupport => 'Írj az ügyfélszolgálatnak';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Fiókazonosító: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Felhasználónév: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Fiók létrehozva: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Ország: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Ezek a fájlok túl nagyok ahhoz, hogy együtt elküldhetők legyenek';

  @override
  String get chatAttachmentDropToUpload => 'Húzd ide a fájlokat a feltöltéshez';

  @override
  String get chatAttachmentDropToSend =>
      'Húzd ide a fájlokat az azonnali küldéshez';

  @override
  String get voiceMessageTitle => 'Hangüzenet';

  @override
  String get voiceMessageHoldHint =>
      'Tartsd lenyomva a rögzítéshez. Húzd a kukába a törléshez, csúsztasd felfelé a zároláshoz, vagy engedd el a küldéshez.';

  @override
  String get voiceMessageDiscard => 'Hangüzenet elvetése';

  @override
  String get voiceMessageSend => 'Hangüzenet küldése';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nem sikerült elindítani a felvételt. Engedélyezd a mikrofonhoz való hozzáférést.';

  @override
  String get voiceMessageMicInUse =>
      'Hagyd el a hanghívást a hangüzenet rögzítéséhez.';

  @override
  String get voiceMessageRecordingFailed =>
      'A felvétel sikertelen. Próbáld újra.';

  @override
  String get voiceMessageSendFailed =>
      'Nem sikerült elküldeni a hangüzenetet. Próbáld újra.';

  @override
  String get voiceMessagePlay => 'Lejátszás';

  @override
  String get voiceMessagePause => 'Szüneteltetés';

  @override
  String get voiceMessageSeekForward => 'Ugrás előre';

  @override
  String get voiceMessageSeekBackward => 'Vissza tekerés';

  @override
  String get chatAttachmentEditTitle => 'Melléklet szerkesztése';

  @override
  String get chatAttachmentFilenameLabel => 'Fájlnév';

  @override
  String get chatAttachmentDescriptionLabel => 'Leírás';

  @override
  String get chatAttachmentDescriptionHint => 'Opcionális alternatív szöveg';

  @override
  String get chatAttachmentSpoilerLabel => 'Megjelölés spoilerként';

  @override
  String get chatAttachmentRemove => 'Melléklet eltávolítása';

  @override
  String get chatAttachmentDownload => 'Letöltés';

  @override
  String get chatAttachmentDownloadedToast => 'Mentve a fotók közé';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nem sikerült letölteni a mellékletet';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'A(z) $productName alkalmazásnak hozzá kell férnie a fotókönyvtáradhoz a melléklet mentéséhez.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'A melléklet lejárt';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kibontás ($count sor)',
      one: 'Kibontás ($count sor)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Összecsukás ($count sor)',
      one: 'Összecsukás ($count sor)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bontás ($count sor)',
      one: 'Bontás ($count sor)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Összecsukás ($count sor)',
      one: 'Összecsukás ($count sor)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count sor maradt)',
      one: '... ($count sor maradt)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count sor maradt)',
      one: '... ($count sor maradt)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Teljes fájl megtekintése';

  @override
  String get chatTextualPreviewChangeLanguage => 'Nyelv módosítása';

  @override
  String get chatTextualPreviewSearchLanguage => 'Nyelv keresése…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Szintaxiskiemelés';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Nincs találat';

  @override
  String get chatTextualPreviewMoreOptions => 'További lehetőségek';

  @override
  String get chatTextualPreviewWrapText => 'Szövegtörés';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'A fájl túl nagy a beágyazott előnézethez (korlát: $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Nem sikerült betölteni az előnézetet.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Egyszerű szöveg';

  @override
  String get chatTextualPreviewCopy => 'Másolás';

  @override
  String get chatAttachmentSourceGallery => 'Galéria';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Fájlok tallózása';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler felfedése';

  @override
  String get matureMediaRevealButton => 'Felfedés';

  @override
  String get matureMediaRevealLabel => 'Érzékeny média felfedése';

  @override
  String get matureMediaAppLockedLabel =>
      'Az érzékeny média rejtve van iPhone-on és iPaden.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Az érzékeny média rejtve van a fiókod számára.';

  @override
  String get matureContentTitle => 'Felnőtt tartalom';

  @override
  String get matureCommunityTitle => 'Felnőtt tartalmú közösség';

  @override
  String get matureCategoryTitle => 'Felnőtt tartalmú kategória';

  @override
  String get matureChannelTitle => 'Felnőtt tartalmú csatorna';

  @override
  String get communityContentWarningTitle =>
      'Közösségi tartalomra vonatkozó figyelmeztetés';

  @override
  String get categoryContentWarningTitle =>
      'A kategória tartalmára vonatkozó figyelmeztetés';

  @override
  String get channelContentWarningTitle =>
      'A csatorna tartalmára vonatkozó figyelmeztetés';

  @override
  String get defaultContentWarningBody => 'Ez érzékeny tartalmat tartalmaz.';

  @override
  String get matureCommunityBody =>
      'Ez a közösség felnőtt tartalomként van megjelölve, és olyan anyagokat tartalmazhat, amelyek egyes felhasználók számára nem megfelelőek.';

  @override
  String get matureCategoryBody =>
      'Ez a kategória felnőtt tartalommal van megjelölve, és olyan anyagokat tartalmazhat, amelyek egyes felhasználók számára nem megfelelőek.';

  @override
  String get matureChannelBody =>
      'Ez a csatorna felnőtt tartalommal van megjelölve, és olyan anyagokat tartalmazhat, amelyek egyes felhasználók számára nem megfelelőek.';

  @override
  String get matureVoiceChannelBody =>
      'Ez a hangcsatorna felnőtt tartalommal van megjelölve, és olyan anyagokat tartalmazhat, amelyek egyes felhasználók számára nem megfelelőek.';

  @override
  String get matureLinkChannelBody =>
      'Ez a linkcsatorna felnőtt tartalomként van megjelölve, és olyan anyagokat nyithat meg, amelyek egyes felhasználók számára nem megfelelőek.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ez a felnőtt tartalmú közösség nem érhető el a fiókod számára.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ez a felnőtt tartalmú kategória nem érhető el a fiókod számára.';

  @override
  String get matureChannelUnavailableBody =>
      'Ez a felnőtt tartalmú csatorna nem érhető el a fiókod számára.';

  @override
  String get matureContentAppLockedBody =>
      'A 18+ tartalom ki van kapcsolva iPhone-on és iPaden. Ha itt szeretnéd megtekinteni a 18+ jelölésű közösségeket és csatornákat, nyisd meg a Fluxert a weben vagy asztali gépen, a beállításaidban lépj az „Adatvédelem” részre, és kapcsold be a „18+ tartalom engedélyezése iPhone-on és iPaden” lehetőséget.';

  @override
  String get matureMessageHiddenPreview => 'Üzenet egy 18+ csatornában';

  @override
  String get ageRangeUnderMinimumTitle =>
      'A Fluxer nem érhető el ezen a fiókon';

  @override
  String get ageRangeUnderMinimumBody =>
      'Az Apple Account által megosztott korcsoport 13 év alatti. A Fluxer csak 13 éves és idősebb személyeknek szól.';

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
  String get matureContentProceedButton => 'Tovább';

  @override
  String get matureContentUnderstandButton => 'Értem';

  @override
  String get matureContentOpenLinkButton => 'Link megnyitása';

  @override
  String get sensitiveContentFriendDmLabel => 'Közvetlen üzenetek ismerősöktől';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Közvetlen üzenetek másoktól';

  @override
  String get sensitiveContentGuildLabel => 'Üzenetek közösségi csatornákon';

  @override
  String get sensitiveContentFilterShow => 'Megjelenítés';

  @override
  String get sensitiveContentFilterBlur => 'Elmosás';

  @override
  String get sensitiveContentFilterBlock => 'Letiltás';

  @override
  String get sensitiveContentResetButton => 'Visszaállítás';

  @override
  String get sensitiveContentSaveButton => 'Mentés';

  @override
  String get sensitiveContentAppLockedHint =>
      'Ha itt a „Megjelenítés” lehetőséget szeretnéd választani, nyisd meg a Fluxert a weben vagy asztali gépen, a beállításaidban lépj az „Adatvédelem” részre, és kapcsold be a „18+ tartalom engedélyezése iPhone-on és iPaden” lehetőséget.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl',
      one: '1 fájl',
    );
    return '$_temp0 feltöltése folyamatban';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Lejár ekkor: $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Lejárat: $start és $end között';
  }

  @override
  String get connectionsTitle => 'Kapcsolatok';

  @override
  String connectionsDescription(String productName) {
    return 'Külső fiókok és domainek összekapcsolása a $productName profiloddal. A hitelesített kapcsolatok megjelennek a profilodon, hogy mások is láthassák őket.';
  }

  @override
  String get connectionsEmptyTitle => 'Még nincsenek összekapcsolt fiókok';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Kapcsold össze a Bluesky-fiókodat, vagy hitelesítsd a domain tulajdonjogát, hogy megjelenjenek a profilodon.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Hitelesítsd a domain tulajdonjogát, hogy megjelenjen a profilodon.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domain';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky kapcsolat hozzáadása';

  @override
  String get connectionsAddDomainAriaLabel => 'Domainkapcsolat hozzáadása';

  @override
  String get connectionEdit => 'Szerkesztés';

  @override
  String get connectionRemove => 'Eltávolítás';

  @override
  String get connectionVerifiedLabel => 'Ez a kapcsolat ellenőrizve lett.';

  @override
  String get connectionUnverifiedLabel =>
      'Ez a kapcsolat még nincs ellenőrizve.';

  @override
  String get connectionAddTitle => 'Kapcsolat hozzáadása';

  @override
  String get connectionTypeLabel => 'Kapcsolat típusa';

  @override
  String get connectionHandleLabel => 'Azonosító';

  @override
  String get connectionDomainLabel => 'Domain';

  @override
  String get connectionHandlePlaceholder => 'felhasznalonev.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'pelda.hu';

  @override
  String get connectionAlreadyExists => 'Ez a kapcsolat már megvan.';

  @override
  String get connectionConnectBluesky => 'Csatlakozás Bluesky-val';

  @override
  String get connectionContinue => 'Folytatás';

  @override
  String get connectionVerifyTitle => 'Kapcsolat ellenőrzése';

  @override
  String get connectionVerifyInstructions =>
      'Használd az alábbi rekordot a tartomány tulajdonjogának igazolásához.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT rekord';

  @override
  String get connectionDnsHostLabel => 'Gazda';

  @override
  String get connectionDnsValueLabel => 'Érték';

  @override
  String get connectionCopyHost => 'Gazdagép másolása';

  @override
  String get connectionCopyValue => 'Érték másolása';

  @override
  String get connectionCopied => 'Másolva!';

  @override
  String get connectionTokenFileTitle => 'Tokenfájl kiszolgálása';

  @override
  String get connectionTokenFileDescription =>
      'Töltsd le a **fluxer-verification** fájlt, és helyezd el a **.well-known** mappába, hogy érvényesíteni tudjuk a tartományt.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification letöltése';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'A fájl tartalmazza az ellenőrző tokent, amelyet a **$dnsUrl** címről fogunk lekérni.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification mentése';

  @override
  String get connectionVerifyButton => 'Ellenőrzés';

  @override
  String get connectionBack => 'Vissza';

  @override
  String get connectionEditTitle => 'Kapcsolat szerkesztése';

  @override
  String get connectionEditDescription =>
      'Válaszd ki, ki láthatja ezt a kapcsolatot a profilodon.';

  @override
  String get connectionVisibilityEveryone => 'Mindenki';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Bárki láthatja ezt a kapcsolatot a profilodon';

  @override
  String get connectionVisibilityFriends => 'Ismerősök';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Engedélyezd, hogy az ismerőseid lássák ezt a kapcsolatot';

  @override
  String get connectionVisibilityCommunityMembers => 'Közösségi tagok';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'A közösségeid tagjai láthatják ezt a kapcsolatot';

  @override
  String get connectionRemoveTitle => 'Fiók összekapcsolásának megszüntetése';

  @override
  String get connectionRemoveDescription =>
      'Biztosan el akarod távolítani ezt a kapcsolatot? Ez a művelet nem vonható vissza.';

  @override
  String get connectionRemoveConfirm => 'Eltávolítás';

  @override
  String get connectionsLoadError => 'A kapcsolatok betöltése sikertelen';

  @override
  String get connectionsReorderError => 'A sorrend frissítése sikertelen';

  @override
  String get connectionInitiateFailed =>
      'Nem sikerült elindítani az ellenőrzést. Próbáld újra.';

  @override
  String get connectionVerifyFailed =>
      'Nem sikerült ellenőrizni. Ellenőrizd a DNS rekordodat, és próbáld újra.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nem sikerült elindítani a Bluesky engedélyezést.';

  @override
  String get connectionUpdateFailed => 'Nem sikerült frissíteni a kapcsolatot';

  @override
  String get connectionRemoveFailed =>
      'Nem sikerült eltávolítani a kapcsolatot';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification mentve';

  @override
  String get connectionTokenSaveFailedToast => 'Nem sikerült a fájl mentése';

  @override
  String get connectionEnterHandle => 'Adjon meg egy Bluesky felhasználónevet.';

  @override
  String get connectionEnterDomain => 'Adjon meg egy tartományt.';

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
  String get lookAndFeelThemeSectionTitle => 'Téma';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Válassz a rendszer, a sötét, a szénszínű vagy a világos megjelenés között.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Nagy dinamikatartomány';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Állítsd be, hogyan jelenjenek meg a HDR-képek a HDR-képes monitorokon.';

  @override
  String get lookAndFeelHdrFullName => 'Teljes dinamikatartomány';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR-képek megjelenítése teljes fényerővel és színskálával.';

  @override
  String get lookAndFeelHdrStandardName => 'Normál tartomány';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'A HDR képek tónusleképezése normál tartományba, csökkentve a csúcsfényerőt.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Nagy dinamikatartományú megjelenítési mód';

  @override
  String get lookAndFeelThemeDark => 'Sötét téma';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Sötét (régi) téma';

  @override
  String get lookAndFeelThemeCoal => 'Szén téma';

  @override
  String get lookAndFeelThemeLight => 'Világos téma';

  @override
  String get lookAndFeelThemeSystem => 'Rendszertéma';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Téma szinkronizálása az eszközökön';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Ha engedélyezve van, a téma módosításai szinkronizálódnak az összes eszközöddel. Ha le van tiltva, ez az eszköz a saját téma-beállítását használja.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'A Rendszer téma automatikusan letiltja a szinkronizálást, hogy ezen az eszközön kövesse a rendszered preferenciáit.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nem sikerült szinkronizálni a témát a fiókoddal. Kérlek, próbáld újra.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Témaszínek';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Egyes témaszínek testreszabása ezen az eszközön.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Szerkesztés: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme Studio-szinkronizálás';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Színek használata a Theme Studióból';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Ha be van kapcsolva, az asztali Theme Studióban végzett színmódosítások ezen az eszközön is érvényesek. Ha ki van kapcsolva, ez az eszköz megtartja a saját színeit.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Színmódosítások küldése a Theme Studióba';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Ha be van kapcsolva, az itt módosított színek szinkronizálódnak a Theme Studióval a többi eszközödön. Ha ki van kapcsolva, az asztali Theme Studio megtartja a saját színeit.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Az asztali Theme Studio színmódosításai nem lesznek érvényesek ezen az eszközön.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Alapvető színek';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ha be van állítva csevegési háttérkép, ezt a színt nem fogod látni.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Minden szín visszaállítása: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Visszaállítod a témaszíneket?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Ezzel eltávolítod az egyéni színbeállításaidat ($mode) ezen az eszközön.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Márka és gombok';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Csevegés és üzenetek';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Oldalsávok és navigáció';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Szöveg';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Fejlécek';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Állapot';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Beágyazások és említések';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Kiemelések és figyelmeztetések';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Felületek és vezérlők';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Csevegés betűméretezése';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'A betűméret módosítása a csevegőfelületen.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Csevegés betűmérete';

  @override
  String get lookAndFeelAppZoomTitle => 'Alkalmazás nagyítási szintje';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Az alkalmazás nagyítási szintjének beállítása.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Csevegés háttere';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Válassz hátteret a csevegéshez. Ez az eszközön marad.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Ez a beállítás ezen az eszközön marad';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'A csevegés háttere csak ezen az eszközön van mentve, és nem szinkronizálódik más eszközökre.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Alapértelmezett';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Egyéni kép';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Csillagmező';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Szín $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradiens $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Háttérkép elsötétítése';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nem sikerült beállítani ezt a képet háttérképként.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Üzenetek';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Válaszd ki, hogyan jelenjenek meg az üzenetek a csevegőcsatornákon.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Térköz az üzenetcsoportok között';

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
      'Üzenetek megjelenítési módja';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Kényelmes';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Tágas elrendezés, világos vizuális elkülönítéssel az üzenetek között.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Sűrű';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Maximalizálja a látható üzenetek számát minimális térközzel.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Felhasználói profilképek elrejtése';

  @override
  String get lookAndFeelInterfaceTitle => 'Felület';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Felület elemeinek és viselkedésének testreszabása.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'A csatornalista gépelésjelzői';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Válaszd ki, hogyan jelenjenek meg a gépelési jelzők a csatornalistában, amikor valaki gépel egy csatornában.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Gépelésjelző + profilképek';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Gépelésjelző megjelenítése profilképekkel a csatornalistában';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Csak gépelésjelző';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Csak a gépelésjelző megjelenítése, profilképek nélkül';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Rejtett';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Ne jelenjenek meg a gépelési jelzők a csatornalistában';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Gépelés mutatása a kiválasztott csatornán';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Ha le van tiltva (alapértelmezett), a gépelési jelzők nem jelennek meg az éppen megtekintett csatornán.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'általános';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Billentyűzetsúgók';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Szabályozd, hogy a billentyűparancs-tippek megjelenjenek-e az eszköztippekben.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Billentyűzet tippek elrejtése az eszköztippekben';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Ha engedélyezve van, a parancsikonok elrejtésre kerülnek az eszköztippekben.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Kiszolgáló oldalsáv';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfiguráld, hogyan jelenítse meg a kiszolgáló oldalsáv a közvetlen üzeneteket.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count közösség átmenetileg nem elérhető egy fluxus kondenzátor meghibásodása miatt.',
      one:
          '1 közösség átmenetileg nem elérhető egy fluxus kondenzátor meghibásodása miatt.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'A közösség átmenetileg nem elérhető';

  @override
  String get guildUnavailableDescription =>
      'Valami hiba történt. Dolgozunk rajta.';

  @override
  String get guildNotFoundTitle => 'Ez nem az a közösség, amit keresel.';

  @override
  String get guildNotFoundDescription =>
      'Lehet, hogy a keresett közösséget törölték, vagy nincs hozzáférésed.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'A(z) $communityName jelenleg csak a(z) $productName munkatársai számára érhető el';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'átmenetileg nem elérhető';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DM-ek összecsukása mappába';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Ha engedélyezve van, az olvasatlan DM-ek a kiszolgáló oldalsávban a $productName gomb mappájába lesznek összecsukva. Kattints a $productName gombra a DM-ek oldalon a mappa kibontásához vagy összecsukásához.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Közösségek megnyitása az utolsó csatornánál';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Egy közösségre koppintva közvetlenül az ott utoljára megtekintett csatornára jutsz. Jobbra húzva láthatod a csatornalistáját.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Csatornalista';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'A némított csatornák olvasatlanjelzőjének viselkedése a csatornalistákban.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Olvasatlan jelzése némított csatornákon';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Ha engedélyezve van, a némított csatornák halvány olvasatlan jelzőt mutatnak a bal oldalon. Az említések továbbra is megjelennek e beállításoktól függetlenül.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Most aktívak';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Szabályozd, hogyan jelenjen meg a Most aktív az alkalmazásban.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Most aktívak megjelenítése a kezdőképernyőn';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Jelenítsd meg a Most aktívak részt a kezdőképernyőn, hogy lásd a hangbeszélgetésekben részt vevő ismerőseidet. Előnézetet kapsz, láthatod a csatornát és a résztvevőket, és gyorsan csatlakozhatsz.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Szabályozd a kedvencek láthatóságát az alkalmazásban.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Ha engedélyezve van, csatornákat kedvelhetsz meg, és azok megjelennek a Kedvencek részben. Ha le van tiltva, az összes kedvencekkel kapcsolatos UI elem (gombok, menüelemek) el lesz rejtve. Meglévő kedvenceid megmaradnak.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Jelöld a csatornákat a csevegés fejlécében, hogy itt tartsd őket.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Személyes tered, ahol gyorsan elérheted a kedvenc csatornáidat, közvetlen üzeneteidet és csoportjaidat. Nyomd meg a csillagot bármelyik csatornán, hogy hozzáadd ide.';

  @override
  String get favoritesWelcomeTip => 'Nem neked való? Bármikor kikapcsolhatod.';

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
  String get favoritesCreateCategory => 'Kategória létrehozása';

  @override
  String get favoritesCategoryNameLabel => 'Kategória neve';

  @override
  String get favoritesHideMutedChannels => 'Némított csatornák elrejtése';

  @override
  String get favoritesShowMutedChannels => 'Némított csatornák megjelenítése';

  @override
  String get favoritesSetNickname => 'Becenév beállítása';

  @override
  String get favoritesNicknameLabel => 'Becenév';

  @override
  String get favoritesSaveNickname => 'Becenév mentése';

  @override
  String get favoritesMoveToCategory => 'Áthelyezés kategóriába';

  @override
  String get favoritesUncategorized => 'Besorolatlan';

  @override
  String get favoritesOtherCategory => 'Egyéb';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Ez elrejti az összes kedvencekkel kapcsolatos UI elemet, beleértve a gombokat és menüelemeket. Meglévő kedvenceid megmaradnak, és bármikor újra engedélyezheted őket a Beállítások > Speciális > Megjelenés menüpontban.';

  @override
  String get favoritesDirectMessageSubtitle => 'Közvetlen üzenet';

  @override
  String get messagesMediaDisplayGroupTitle => 'Megjelenítés';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Szabályozd, hogyan jelenjenek meg az üzenetek, média és egyéb tartalmak.';

  @override
  String get messagesMediaMediaGroupTitle => 'Média';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Szabja testre a média méretére és gombjaira vonatkozó beállításokat.';

  @override
  String get messagesMediaInputGroupTitle => 'Bevitel';

  @override
  String get messagesMediaInputGroupDescription =>
      'Szabja testre az üzenetbeviteli beállításokat.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Oldalsáv';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfigurálja a közösségi oldalsáv megjelenítését.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Némított csatornák elrejtése alapértelmezetten';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automatikus némított csatornák elrejtése az oldalsávban, amikor új közösségekhez csatlakozol';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Alapértelmezés szerint elrejted a némított csatornákat?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Azokban a közösségekben, amelyekhez ezután csatlakozol, a némított csatornák automatikusan rejtve lesznek. Szeretnéd ezt a beállítást az összes meglévő közösségedre is alkalmazni?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Kikapcsolod a némított csatornák alapértelmezett elrejtését?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Azokban a közösségekben, amelyekhez ezután csatlakozol, a némított csatornák többé nem lesznek automatikusan elrejtve. Szeretnéd az összes meglévő közösségedben is megjeleníteni a némított csatornákat?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Alkalmazás az összes közösségre';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Megjelenítés az összes közösségben';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Csak új közösségek';

  @override
  String get messagesMediaDisplaySectionTitle => 'Média megjelenítése';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Szabályozd, hogyan jelenjenek meg a képek, videók és egyéb médiaelemek. Minden média átméretezésre és konvertálásra kerül. Az extrém nagy fájlok, amelyeket nem lehet előnézetbe tömöríteni, nem lesznek beágyazva, függetlenül ezektől a beállításoktól.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Amikor linkként van közzétéve a csevegésben';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Közvetlenül a(z) $productName felületére történő feltöltéskor';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Linkelőnézetek';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Szabályozd, hogyan jelenjenek meg a weboldal linkek előnézetei a csevegésben';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Beágyazott tartalmak és webhelylinkek előnézetének megjelenítése';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakciók';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Emoji reakciók beállítása üzenetekhez';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Emojireakciók megjelenítése az üzeneteken';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoilertartalom';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'A rejtett tartalom megjelenítésének szabályozása';

  @override
  String get messagesMediaSpoilersRadioLabel =>
      'Rejtett tartalom megjelenítése';

  @override
  String get messagesMediaSpoilersOnClickName => 'Kattintásra';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Spoiler tartalom megjelenítése kattintásra';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Az általam moderált csatornákon';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Mindig jelenítse meg a rejtett tartalmat azokon a csatornákon, ahol \"Üzenetek kezelése\" engedéllyel rendelkezik';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Mindig';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'A spoilertartalom mindig legyen látható';

  @override
  String get messagesMediaSizeSectionTitle => 'Média méretpreferenciák';

  @override
  String get messagesMediaSizeSectionDescription =>
      'A beágyazott és mellékelt média maximális megjelenítési méretének testreszabása. A kisebb méretek kevesebb helyet foglalnak, míg a nagyobbak több részletet mutatnak.';

  @override
  String get messagesMediaSizeEmbedLabel =>
      'Hivatkozásokból származó média (beágyazások)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Feltöltött mellékletek';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Kisebb média méret';

  @override
  String get messagesMediaSizeComfortableName => 'Kényelmes (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Nagyobb média méret, több részlettel';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF viselkedés';

  @override
  String get messagesMediaGifsSectionDescription =>
      'A GIF-ek csevegésbe való beszúrásának szabályozása';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'GIF-ek automatikus küldése kiválasztáskor';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kameraképek feltöltése';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Válaszd ki, hogy az alkalmazáson belüli kamerával készített fényképek és videók megmaradjanak-e az eszközödön';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Mentés eszközre';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Kifejezés automatikus kiegészítése (kettőspontos kiegészítés)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Szabályozza, hogy mi jelenjen meg a kifejezés automatikus kiegészítésében, amikor kettőspontot ír. Testreszabhatja, hogy mely javaslatok jelenjenek meg a preferenciáinak megfelelően.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Alapértelmezett emojik megjelenítése a kifejezés-automatikus kiegészítésben';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Egyéni emojik megjelenítése az automatikus kiegészítésben';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Matricák megjelenítése az automatikus kiegészítésben';

  @override
  String get accessibilitySaturationTitle => 'Telítettség';

  @override
  String get accessibilityVisualGroupTitle => 'Vizuális';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Mindig aláhúzza a hivatkozásokat';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Alternatív szöveg megjelenítése a képeken';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Alternatív szöveg megjelenítése a képek alatt, ha elérhető.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Áthúzott szöveg halványítása';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM-üzenetek előnézete';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'DM-üzenetek előnézeti módja';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Összes üzenet';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Üzenetelőnézetek megjelenítése minden közvetlen beszélgetésnél';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Csak olvasatlan DM-ek';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Üzenetelőnézetek megjelenítése csak az olvasatlan üzeneteket tartalmazó közvetlen beszélgetéseknél';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Nincs';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Ne jelenjenek meg üzenetelőnézetek a DM-listában';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Képernyőolvasó';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Vezérlés, hogyan működik a(z) $productName a képernyőolvasókkal.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Új üzenetek bemondása';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'A képernyőolvasók felolvassák az új üzeneteket, amint azok megérkeznek a megnyitott csatornára. Az értesítési hangok változatlanok maradnak.';

  @override
  String get accessibilityTtsGroupTitle => 'Szövegfelolvasás';

  @override
  String get accessibilityTtsGroupDescription =>
      'Válaszd ki a felolvasás sebességét.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Beszédlejátszás sebessége';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Minta lejátszása';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Minta elnémítása';

  @override
  String get accessibilityPreviewButtonLabel => 'Előnézet gomb';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Így jelennek meg a hivatkozások: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Előnézeti felhasználó';

  @override
  String get accessibilityKeyboardGroupTitle => 'Billentyűzet';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Fókuszgyűrű megjelenítése a csevegés szövegmezőjén';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Az Esc billentyűvel léphetsz ki a billentyűzetes módból';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Billentyűparancsok megjelenítése a helyi menüben';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Megerősítés hívás indítása előtt';

  @override
  String get accessibilityAnimationGroupTitle => 'Animáció';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'A csökkentett mozgás be van kapcsolva, így a tartalmi animációk alapértelmezetten szünetelnek. Ettől függetlenül bármelyiket újra bekapcsolhatod a lejátszáshoz.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Animált emojik lejátszása';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'GIF-ek automatikus lejátszása';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'GIF-ek automatikus lejátszása, ha a(z) $productName fókuszban van';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Lejátszás a csökkentett mozgás ellenére.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'A csökkentett mozgás miatt szünetel. Kapcsold be az animált emojik folyamatos lejátszásához.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'A csökkentett mozgás miatt szünetel. Kapcsold be a GIF-ek folyamatos lejátszásához.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Matricaanimációk';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Matricaanimáció beállításai';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Folyamatos animáció';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'A matricák mindig animálva lesznek';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animálás interakciókor';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'A matricák megnyomásra animálódnak';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'A matricák animálódnak, ha föléjük viszed az egeret, vagy interakcióba lépsz velük';

  @override
  String get accessibilityStickerNeverAnimateName => 'Soha ne animáljon';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'A matricák sosem fognak animálódni';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Mindig animált, a csökkentett mozgás ellenére.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'A csökkentett mozgás korlátozza a matricák animálását interakcióra. Az „mindig animálja” választásával felülbírálhatja.';

  @override
  String get accessibilityMotionGroupTitle => 'Mozgás';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Rendszer mozgáscsökkentési beállításainak szinkronizálása';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Használd az eszközöd rendszerének mozgáscsökkentési beállítását, vagy szabd testre alább.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Mozgás csökkentése';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Animációk és átmenetek letiltása. Jelenleg a rendszerbeállítások vezérlik.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Animációk és átmenetek kikapcsolása az alkalmazásban.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Az animált emojik, GIF-ek és matricák működését az Animáció lapon szabályozhatod.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Hívás indítása?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Biztosan el akarod indítani ezt a hívást?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Hívás indítása';

  @override
  String get accessibilityTtsSampleDescription =>
      'Hallgasd meg a mintamondatot a kiválasztott sebességgel.';

  @override
  String get accessibilityTtsSampleText =>
      'Doki, a jövőből jöttem. Azzal az időgéppel érkeztem, amit te találtál fel. Most a segítségedre van szükségem, hogy visszajussak 1985-be.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'A szövegbeszéd nem érhető el ezen az eszközön.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'A beszédlejátszás sikertelen. Próbáld újra, vagy ellenőrizd, hogy működik-e a hangkimenet.';

  @override
  String get ttsSubstitutionUnknownUser => 'ismeretlen felhasználó';

  @override
  String get ttsSubstitutionUnknownRole => 'ismeretlen szerepkör';

  @override
  String get ttsSubstitutionUnknownChannel => 'ismeretlen csatorna';

  @override
  String get ttsSubstitutionCodeBlock => 'kódblokk';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '$emojiName emoji';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '/$commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName mondta: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName üzenetére válaszolva $authorName ezt mondta: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'matricát küldött';

  @override
  String get ttsSentAttachment => 'mellékletet küldött';

  @override
  String ttsSentAttachments(int count) {
    return 'elküldött $count melléklet';
  }

  @override
  String get ttsSentEmbed => 'beágyazott tartalmat küldött';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author küldött: $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Mellékletet küldött';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username üzenetet rögzített ebben a csatornában.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username hozzáadta $userName felhasználót a csoporthoz.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username hozzáadott valakit a csoporthoz.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username elhagyta a csoportot.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username eltávolította $userName felhasználót a csoportból.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username eltávolított valakit a csoportból.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username megváltoztatta a csatorna nevét: $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username megváltoztatta a csatorna nevét.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username megváltoztatta a csatorna ikonját.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username hívást indított.';
  }

  @override
  String get systemCallJoinTheCall => 'Csatlakozás a híváshoz';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username indított egy hívást, amely $duration ideig tartott.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Lekésteél egy hívást $username-tól, amely $duration ideig tartott.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Lekésted a hívást erről: $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'néhány másodperc';

  @override
  String get systemCallDurationMinute => 'egy perc';

  @override
  String get systemCallDurationOneYear => '1 év';

  @override
  String get systemCallDurationOneMonth => '1 hónap';

  @override
  String get systemCallDurationOneWeek => '1 hét';

  @override
  String get systemCallDurationOneDay => '1 nap';

  @override
  String get systemCallDurationOneHour => '1 óra';

  @override
  String systemCallDurationYears(int count) {
    return '$count év';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count hónap';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count hét';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count nap';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count óra';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count perc';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Az üzenet megtekintéséhez frissítsd a(z) $productName alkalmazást.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Hangkapcsolat megerősítése';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Már $count másik eszközről csatlakoztál ehhez a hangcsatornához. Mit szeretnél tenni?',
      one:
          'Már 1 másik eszközről csatlakoztál ehhez a hangcsatornához. Mit szeretnél tenni?',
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
  String get voiceConnectionConfirmSwitch => 'Váltás erre az eszközre';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Csatlakozás (egyéb kapcsolatok megtartása)';

  @override
  String get voiceConnectionConfirmDoNothing => 'Nem csatlakozom';

  @override
  String get voiceJoinFailedTitle => 'Nem sikerült csatlakozni a hanghíváshoz';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nem tudtuk leválasztani a többi eszközödet. Próbáld meg újra egy pillanat múlva.';

  @override
  String get voiceChannelJoin => 'Csatlakozás a hangcsatornához';

  @override
  String get voiceCallJoin => 'Csatlakozás a híváshoz';

  @override
  String get voiceChannelJoinConnect => 'Csatlakozás hangcsatornához';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nincs jogosultságod csatlakozni ehhez a hangcsatornához';

  @override
  String get voiceChannelE2eeEncrypted =>
      'A mikrofon-, kamera- és képernyőmegosztás során továbbított adatok végpontok közötti titkosítással vannak védve.';

  @override
  String get voiceCallE2eeEncrypted =>
      'A mikrofon-, kamera- és képernyőmegosztás során továbbított adatok végpontok közötti titkosítással vannak védve.';

  @override
  String get voiceChannelE2eeBroken =>
      'A végpontok közötti titkosítás nem érhető el, mert a hangcsatorna egyik résztvevőjének kliense nem támogatja.';

  @override
  String get voiceCallE2eeBroken =>
      'A végpontok közötti titkosítás nem érhető el, mert a hívás egyik résztvevőjének kliense nem támogatja.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ezt az klienst frissíteni kell a titkosított hívásba való belépés előtt.';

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
      'Nem sikerült elindítani a mikrofont. Továbbra is a hívásban vagy.';

  @override
  String get voiceChannelStatusConnecting => 'Csatlakozás…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobileszköz';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Asztali eszköz';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Közösség némította le';

  @override
  String get voiceParticipantTooltipMuted => 'Némítva';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Közösség süketítette le';

  @override
  String get voiceParticipantTooltipDeafened => 'Hang kikapcsolva';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Kapcsolat: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résztvevő',
      one: '1 résztvevő',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Kilépés';

  @override
  String get voiceControlMute => 'Némítás';

  @override
  String get voiceControlUnmute => 'Némítás feloldása';

  @override
  String get voiceControlDeafen => 'Hang kikapcsolása';

  @override
  String get voiceControlUndeafen => 'Hang visszakapcsolása';

  @override
  String get voiceControlVideo => 'Videó';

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
  String get voiceControlFlipCamera => 'Kamera váltása';

  @override
  String get voiceControlScreenShare => 'Képernyőmegosztás';

  @override
  String get voiceScreenShareNotificationText => 'Megosztod a képernyődet.';

  @override
  String get voiceControlDisconnect => 'Kapcsolat bontása';

  @override
  String get voiceInChat => 'Hangcsevegésben';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Kapcsolat nem sikerült';

  @override
  String get voiceConnectionRetry => 'Újra';

  @override
  String get voiceConnectionDismiss => 'Elvetés';

  @override
  String get voiceCallControlsSheetLabel => 'Hanghívás vezérlői';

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
  String get voiceConnectionDisconnected => 'Kapcsolat megszakadt';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Késleltetés mérése...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Ugrás ide: $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Oldalpanel átméretezése';

  @override
  String get voiceConnectionTitle => 'Hangkapcsolat';

  @override
  String get voiceConnectionAdvancedStats => 'Speciális';

  @override
  String get voiceShowCallAvatars =>
      'Hívásban lévők profilképeinek megjelenítése';

  @override
  String get voiceShowConnectionId => 'Kapcsolatazonosító megjelenítése';

  @override
  String get voiceAudioProcessing => 'Hangfeldolgozás';

  @override
  String get voiceConnectionSessionSection => 'Munkamenet';

  @override
  String get voiceConnectionDurationLabel => 'Időtartam';

  @override
  String get voiceConnectionParticipantsLabel => 'Résztvevők';

  @override
  String get voiceConnectionNetworkSection => 'Hálózat';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Küldés';

  @override
  String get voiceConnectionReceiveLabel => 'Vétel';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes p $seconds mp';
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
  String get userAreaMuteMicrophone => 'Mikrofon némítása';

  @override
  String get userAreaUnmuteMicrophone => 'Mikrofon némításának feloldása';

  @override
  String get userAreaUserSettings => 'Felhasználói beállítások';

  @override
  String get voiceParticipantMenuViewProfile => 'Profil megtekintése';

  @override
  String get voiceParticipantMenuReport => 'Bejelentés';

  @override
  String get voiceParticipantMenuFocus => 'Felhasználó kiemelése';

  @override
  String get voiceParticipantMenuUnfocus => 'Kiemelés megszüntetése';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Mikrofon némítása közösségi szinten';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Hang kikapcsolása közösségi szinten';

  @override
  String get voiceParticipantMenuUserVolume => 'Felhasználó hangereje';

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
  String get voiceParticipantMenuStreamVolume => 'Stream hangereje';

  @override
  String get voiceParticipantMenuStopStreaming => 'Streamelés leállítása';

  @override
  String get voiceControlChat => 'Csevegés';

  @override
  String get voiceCallViewModeLabel => 'Megtekintés';

  @override
  String get voiceCallViewModeGrid => 'Rács';

  @override
  String get voiceCallViewModeFocus => 'Fókusz';

  @override
  String get voicePanelSettingsSectionTitle => 'Hangbeállítások';

  @override
  String get voicePanelUseEarpieceLabel =>
      'Hangszóró helyett a telefon hangszóróját használja';

  @override
  String get voiceOutputRouteSpeaker => 'Hangszóró';

  @override
  String get voiceOutputRouteEarpiece => 'Beszédhangszóró';

  @override
  String get voiceOutputRouteHeadset => 'Fejhallgató';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Hangkimenet módosítása';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Csak a videók megjelenítése';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Csak azokat a résztvevőket jeleníti meg, akik bekapcsolták a kamerájukat.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Saját kamera megjelenítése';

  @override
  String get voicePrioritizeSpeakersLabel => 'Beszélők előtérbe helyezése';

  @override
  String get voiceTextChatShow => 'Csevegés megjelenítése';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olvasatlan üzenet',
      one: '$count olvasatlan üzenet',
    );
    return 'Csevegés megjelenítése $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'A videóhoz kamerahasználati engedély szükséges.';

  @override
  String get voiceMicPermissionRequired =>
      'Engedélyezd a mikrofonhoz való hozzáférést, hogy feloldhasd a némítást ebben a hívásban.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nem sikerült elindítani a képernyőmegosztást. Kérlek, próbáld újra.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'A képernyőmegosztási engedély megtagadva.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'A képernyőmegosztás nem érhető el ezen az eszközön.';

  @override
  String get voiceWatchStream => 'Adás megtekintése';

  @override
  String get voiceStopWatching => 'Nézés leállítása';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Leállítja az aktuális stream megtekintését';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Teljes képernyő';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Kilépés a teljes képernyőből';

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
    return 'Nagyítás: $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Te közvetítesz';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'A streamed élőben látható a résztvevők számára.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Videó egy általad letiltott személytől';

  @override
  String get voiceLiveBadge => 'Élő';

  @override
  String get dmVoiceViewCall => 'Hívás megtekintése';

  @override
  String get dmVoiceCallFullScreen => 'Teljes képernyő';

  @override
  String get dmVoiceCallFullScreenTooltip =>
      'Hívás megnyitása teljes képernyőn';

  @override
  String get dmVoiceStripStatusConnecting => 'Csatlakozás…';

  @override
  String get dmVoiceStripStatusInCall => 'Hívásban';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Hanghívás';

  @override
  String get dmVoiceCallBarConnecting => 'Csatlakozás…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Közvetlen hívás';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Csoportos hívás';

  @override
  String get dmVoiceCallBarIssueFallback => 'Hangprobléma';

  @override
  String get dmVoiceFullscreenTitle => 'Hang';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Hangkapcsolat létrejött';

  @override
  String get notificationsPageTitle => 'Értesítések';

  @override
  String get notificationsFilterUnreads => 'Olvasatlanok';

  @override
  String get notificationsFilterMentions => 'Említések';

  @override
  String get notificationsBookmarksTooltip => 'Mentett üzenetek';

  @override
  String get notificationsMentionFilterTooltip => 'Említések szűrése';

  @override
  String get notificationsMentionFiltersTitle => 'Említésszűrők';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Tartalmazza a @everyone és @here említéseket';

  @override
  String get notificationsMentionIncludeRoles =>
      'Tartalmazza a szerepkör említéseket';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Összes közösségi említés belefoglalása';

  @override
  String get notificationsNoUnreadTitle => 'Nincsenek olvasatlan üzenetek';

  @override
  String get notificationsNoUnreadBody => 'Mindent elolvastál.';

  @override
  String get notificationsNoMentionsTitle => 'Nincsenek legutóbbi említések';

  @override
  String get notificationsNoMentionsBody =>
      'Minden, ami téged említ, itt jelenik meg 7 napig.';

  @override
  String get notificationsMentionsEndTitle => 'Elérted a végét';

  @override
  String get notificationsMentionsEndBody =>
      'Láttad az összes új említésedet. Ne aggódj, hamarosan újabbak jelennek meg itt.';

  @override
  String get notificationsJump => 'Ugrás';

  @override
  String get notificationsRemoveMentionTooltip => 'Említés eltávolítása';

  @override
  String get notificationsViewAllUnread => 'Összes olvasatlan megtekintése';

  @override
  String get notificationsMarkAsRead => 'Megjelölés olvasottként';

  @override
  String get notificationsExpand => 'Kibontás';

  @override
  String get notificationsCollapse => 'Összecsukás';

  @override
  String get notificationsMessageUnavailable => 'Az üzenet nem tölthető be.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author megemlített ($place):';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author válaszolt neked ($place):';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author megemlített:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author válaszolt neked:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Válasz küldése';

  @override
  String get notificationsRecentActivity => 'Legutóbbi tevékenység';

  @override
  String get notificationsRemoveNotification => 'Értesítés eltávolítása';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining karakter maradt';
  }

  @override
  String get characterCounterTooLong => 'Az üzenet túl hosszú';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Az üzenetek legfeljebb $maxLengthString karakteresek lehetnek. Rövidítsd le ezt az üzenetet, hogy elküldhesd.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining karakter maradt. Szerezd meg a(z) $productName terméket, hogy akár $premiumMaxLength karaktert írhass.';
  }

  @override
  String get chatMessageFailedToSend => 'Az üzenet küldése sikertelen';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nem sikerült elküldeni az üzenetet. Érintsd meg a lehetőségekért.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Az üzenetedet nem lehetett kézbesíteni. Ez általában azért van, mert nem osztasz meg közösséget a címzettel, vagy a címzett csak a barátaitól fogad közvetlen üzeneteket. Lehet, hogy a saját közvetlen üzenetküldési adatvédelmi beállításaidat is módosítanod kell a(z) $settingsPath oldalon.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Az üzenetedet nem sikerült kézbesíteni. Közvetlen üzenetek küldéséhez fejezd be a fiókod regisztrációját.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Az üzenetedet nem sikerült kézbesíteni. Üzenetek küldéséhez fejezd be a fiókod regisztrációját.';

  @override
  String get chatSendFailureContentBlocked =>
      'Az üzenetedet nem sikerült kézbesíteni, mert a biztonsági rendszereink megjelölték. Ha úgy gondolod, ez tévedés, kérjük, vedd fel a kapcsolatot az ügyfélszolgálattal.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Az üzenetedet nem sikerült kézbesíteni, mert a biztonsági rendszereink megjelölték. Ha úgy gondolod, ez tévedés, kérjük, vedd fel a kapcsolatot ennek a példánynak az adminisztrátoraival.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Az üzenetedet nem lehetett kézbesíteni, mert olyan felnőtt tartalmú hangulatjeleket vagy matricákat tartalmaz, amelyek ebben a kontextusban nem engedélyezettek.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Csak te láthatod ezt az üzenetet.';

  @override
  String get chatClientSystemDismiss => 'Elvetés';

  @override
  String get privacyDashboardCommunicationSection => 'Kommunikáció';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profil adatvédelme';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Ismerősök és közvetlen üzenetek';

  @override
  String get privacyDashboardActivitySharingSection => 'Tevékenységmegosztás';

  @override
  String get privacyDashboardSensitiveContentSection => 'Érzékeny tartalom';

  @override
  String get privacyDashboardDataExportSection => 'Adatexportálás';

  @override
  String get privacyDashboardDataDeletionSection => 'Adattörlés';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Ki láthatja a teljes profilodat';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Ismerősök és minden közösség';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'A teljes profilod látható az ismerőseid és a közösségeid összes tagja számára';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Csak ismerősök és kis közösségek';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'A teljes profilod látható az ismerőseid és a 200 vagy annál kevesebb tagot számláló közösségeid tagjai számára';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Csak ismerősök';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'A teljes profilod csak az ismerőseid számára látható';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Ismerősjelölések';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Mindenki';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Ismerősök ismerősei';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Közösségi tagok';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Közvetlen üzenetek';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Közvetlen üzenetek engedélyezése a közösség tagjaitól';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Közvetlen üzenetek engedélyezése közösségi botoktól';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Bejövő hívások';

  @override
  String get privacyDashboardAllowedCallers => 'Engedélyezett hívók';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Minden bejövő hívás letiltása';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Csak a barátaid hívhassanak (ajánlott)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Engedélyezd a barátoknak és további, általad választott csoportoknak';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Engedélyezd bárkinek, hogy felhívjon, akár idegeneknek is';

  @override
  String get privacyDashboardAdditionalGroups => 'További csoportok';

  @override
  String get privacyDashboardRingBehavior => 'Csengetés működése';

  @override
  String get privacyDashboardSilentCalls =>
      'Csengetés nélküli hívások mindenkitől';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Ki vehet fel csoportos beszélgetésekbe';

  @override
  String get privacyDashboardAllowedInvites => 'Engedélyezett meghívások';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Senki se vehessen fel csoportos csevegésekbe kérés nélkül';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Csak a barátaid adhatnak hozzá kérés nélkül (ajánlott)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Engedélyezd barátoknak és további csoportoknak, hogy hozzáadjanak';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Bárki hozzáadhat csoportos csevegésekhez anélkül, hogy engedélyt kérne';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Hangtevékenység a Most aktívak részben';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Hangtevékenység megosztása ismerősökkel';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Megosztod a hangtevékenységedet az összes ismerősöddel?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Leállítod a hangtevékenységed megosztását az összes ismerősöddel?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Megosztod a hangtevékenységedet az összes ismerősöddel, a később hozzáadottakkal is. Erről mindannyian frissítést kapnak, és a beállítást csak 24 óra múlva módosíthatod újra.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Leállítod a hangtevékenységed megosztását az összes ismerősöddel, a később hozzáadottakkal is. Erről mindannyian frissítést kapnak, és a beállítást csak 24 óra múlva módosíthatod újra.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Igen, megosztás az összes ismerőssel';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Igen, leállítom a megosztást';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Újra elérhető $time múlva';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Hangtevékenység megosztása frissítve';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Nem sikerült frissíteni a hangtevékenység megosztását';

  @override
  String get privacyDashboardDataExportDesc =>
      'Készíts letölthető archívumot a fiókadataidról, beleértve az üzeneteket és a mellékletek URL-jeit. A legtöbben mindent szeretnének exportálni, de alább szűkítheted a kört.';

  @override
  String get privacyDashboardExportMyData => 'Adataim exportálása';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Véglegesen törli a közvetlen és csoportos beszélgetésekben, valamint a közösségekben küldött üzeneteidet. A folyamat a háttérben fut, és közvetlen üzenetben értesítünk, ha elkészült.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Üzeneteim törlése';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Engedélyezed a közvetlen üzeneteket a közösség tagjaitól?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Letiltod a közvetlen üzeneteket a közösség tagjaitól?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Engedélyezed, hogy a botok közvetlen üzeneteket küldjenek neked?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Megtiltod, hogy a botok közvetlen üzeneteket küldjenek neked?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Szeretnéd engedélyezni a közvetlen üzeneteket a meglévő közösségeid tagjaitól is?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Szeretnéd letiltani a közvetlen üzeneteket a meglévő közösségeid tagjaitól is?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Szeretnéd, hogy a meglévő közösségeid botjai is küldhessenek neked közvetlen üzeneteket?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Szeretnéd blokkolni a botokat a meglévő közösségeidből is?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Ezt a beállítást közösségenként is módosíthatod, ha hosszan nyomod a közösség nevét, és kiválasztod az Adatvédelmi beállítások lehetőséget.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Engedélyezés minden közösség számára';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'Letiltás minden közösségben';

  @override
  String get privacyDashboardDmConfirmSkip => 'Lépés kihagyása';

  @override
  String get privacyDashboardDataRequestGoBack => 'Vissza';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Adataim exportálása';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Üzeneteim törlése';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'A lehető leghamarabb feldolgozzuk. E-mailt kapsz, ha az archívumod elkészült.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'A lehető leghamarabb feldolgozzuk. Ha elkészültünk, DM-et kapsz tőlünk.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Mit tartalmazzon';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Mindent';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exportáld az összes valaha elküldött üzenetedet, valamint az összes fiókbeállításodat, tagságodat és metaadatodat.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Egyéni kiválasztás';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Válaszd ki, mely beszélgetéstípusokat, közösségeket és időszakot szeretnéd belefoglalni az archívumba.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Válaszd ki, mit szeretnél belefoglalni';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Válaszd ki, mely beszélgetéstípusok üzeneteit szeretnéd törölni.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Csak azok a helyek, amikhez már nincs hozzáférésem';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Csak azokból a közösségekből és csoportos beszélgetésekből törölje az üzeneteidet, amelyeket elhagytál, vagy amelyekből eltávolítottak.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Mely beszélgetések';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Válaszd ki, milyen típusú beszélgetéseket szeretnél belefoglalni.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Nyitott közvetlen üzenetek';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Bezárt közvetlen beszélgetések';

  @override
  String get privacyDashboardDataRequestKindGroupDms =>
      'Csoportos beszélgetések';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Közösségek';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Mely közösségek';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Közösségi szűrő';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Minden, kivéve a kijelölteket';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Csak a kiválasztottak';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Jelenleg nem vagy tagja egyetlen közösségnek sem.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Időtartomány';

  @override
  String get privacyDashboardDataRequestDateMode => 'Időtartomány';

  @override
  String get privacyDashboardDataRequestAllTime => 'Teljes időszak';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Egyéni időtartomány';

  @override
  String get privacyDashboardDataRequestStartDate => 'Kezdő dátum';

  @override
  String get privacyDashboardDataRequestEndDate => 'Befejezés dátuma';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Hagyd üresen bármelyik mezőt, ha a tartomány adott végét nem szeretnéd korlátozni.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Válassz ki legalább egy beszélgetéstípust, amelyre a művelet kiterjedjen.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'A kezdő dátumnak korábbinak kell lennie, mint a befejező dátum.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Áttekintés és megerősítés';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Letölthető archívumot készítünk az összes valaha elküldött üzenetedből, és e-mailben értesítünk, ha elkészült. Az e-mailben található letöltési link 7 nap után lejár.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Létrehozunk egy letölthető archívumot az alábbi szűrők alapján, és e-mailben értesítünk, ha elkészült. Az e-mailben található letöltési link 7 nap múlva lejár.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Véglegesen törli az alábbi szűrőknek megfelelő üzeneteket. Ez a művelet nem vonható vissza.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Ha elindult, már nincs visszaút. DM-ben értesítünk, ha elkészült.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Exportálás kérése';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Üzenetek törlése';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Hatókör';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Beszélgetések';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Közösségek';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Időtartomány';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Nincs';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Ettől: $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Eddig: $end';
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
      other: '$count közösséget',
      one: '$count közösséget',
    );
    return 'Összes, kivéve $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count közösség',
      one: '$count közösség',
    );
    return 'Csak $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Nyitott közvetlen üzenetek';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Bezárt közvetlen beszélgetések';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Közvetlen beszélgetések (megnyitottak és bezártak)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms =>
      'Csoportos beszélgetések';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Közösségek';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours óra',
      one: '$hours óra',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc',
      one: '$minutes perc',
    );
    return '$_temp0 és $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours óra',
      one: '$hours óra',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc',
      one: '$minutes perc',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds másodperc',
      one: '$seconds másodperc',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'A titoktartási beállítások betöltése sikertelen';

  @override
  String get privacyDashboardRetry => 'Újrapróbálkozás';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nem sikerült menteni az érzékeny tartalom beállításait.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'A kérés teljesítése sikertelen.';

  @override
  String get chatMessageDeleteFailed => 'Törlés sikertelen';

  @override
  String get chatMessageAddReaction => 'Reakció hozzáadása';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint =>
      'Koppints duplán egy üzenetre, hogy reagálj ezzel:';

  @override
  String get doubleTapEditHint =>
      'Koppints duplán a saját üzenetedre a szerkesztéséhez';

  @override
  String get doubleTapReactionEdit => 'Szerkesztés';

  @override
  String get doubleTapReactionEditTitle => 'Alapértelmezett szerkesztése';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Válassz dupla koppintásos emojit';

  @override
  String get messagesMediaGesturesSectionTitle => 'Kézmozdulatok';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Az üzeneteken végzett dupla koppintás és húzás beállítása.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reakcióemoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Akkor használatos, ha a dupla koppintás reakció hozzáadására van állítva.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Dupla koppintás művelete';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Reakció hozzáadása';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Hozzáadja az alapértelmezett dupla koppintásos emojidat reakcióként.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Üzenet szerkesztése';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Megnyitja a szerkesztőt az általad küldött üzeneteken. Más üzenetekre nincs hatással.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Semmi';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'A dupla koppintás ki van kapcsolva.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Húzás jobbról balra';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Válasz húzással';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Húzz el egy üzenetet a válaszhoz, a saját üzeneteidet pedig nyomva tartással szerkesztheted.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Csatornaadatok megjelenítése';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Húzz el egy üzenetet, vagy koppints a csatorna fejlécére, hogy oldalpanelen megnyisd a csatorna adatait.';

  @override
  String get chatMessageEdit => 'Üzenet szerkesztése';

  @override
  String get chatMessageReply => 'Válasz';

  @override
  String get notificationReplyPlaceholder => 'Üzenet';

  @override
  String get notificationReplyFailed => 'Nem sikerült elküldeni a választ';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Üzenetek';

  @override
  String get notificationChannelDirectMessages => 'Közvetlen üzenetek';

  @override
  String get notificationChannelForumPosts => 'Új fórumbejegyzések';

  @override
  String get notificationChannelMessagesSilent => 'Üzenetek hang nélkül';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Közvetlen üzenetek hang nélkül';

  @override
  String get notificationChannelDescription => 'Üzenetek és figyelmeztetések';

  @override
  String get notificationNewMessageFallback => 'Új üzenet';

  @override
  String get notificationLocalUserName => 'Én';

  @override
  String get notificationGroupDmTitle => 'Csoportos üzenet';

  @override
  String get notificationUnknownSender => 'Ismeretlen';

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
  String get chatMessageForward => 'Továbbítás';

  @override
  String get forwardMessageTitle => 'Üzenet továbbítása';

  @override
  String get forwardSearchHint => 'Csatornák vagy DM-ek keresése';

  @override
  String get forwardDirectMessagesSection => 'Közvetlen üzenetek';

  @override
  String get forwardCommentHint => 'Megjegyzés hozzáadása (opcionális)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Küldés ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nem található csatorna';

  @override
  String get forwardSuccessToast => 'Üzenet továbbítva';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Megjegyzések nem érhetők el, mert a kiválasztott csatornán be van kapcsolva a lassú mód.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Várakozás, amíg a lassú mód lejár egy vagy több kiválasztott csatornán.';

  @override
  String get slowmodeRateLimitedTitle => 'Lassú mód aktív';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'A lassú mód be van kapcsolva – várj $duration mielőtt újat küldenél.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Közvetlen feltöltés nem engedélyezett lassú módban.';

  @override
  String get shareMediaTitle => 'Megosztás';

  @override
  String get shareMediaMessageHint => 'Adj hozzá egy opcionális üzenetet…';

  @override
  String get shareMediaSendButton => 'Küldés';

  @override
  String get shareMediaSuccessToast => 'Média megosztva';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Megosztva $count célállomásra';
  }

  @override
  String get shareMediaFailedToast => 'Média megosztása sikertelen';

  @override
  String get forwardDestinationNoSendPermission =>
      'Nem küldhetsz ide üzeneteket';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Nem tudsz ide linkeket beágyazni';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Nem tudsz ide fájlokat csatolni';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Az üzenetküldés le van tiltva ebben a közösségben';

  @override
  String get forwardDestinationTimedOut =>
      'Időkérésben vagy ebben a közösségben';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Lassú mód – várj $remaining';
  }

  @override
  String get chatMessageCopyText => 'Üzenet másolása';

  @override
  String get chatMessageCopyEmbedText => 'Embed szövegének másolása';

  @override
  String get chatMessageTranslate => 'Fordítás';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Fordítva innen: $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Eredeti megtekintése';

  @override
  String get chatMessageSeeTranslation => 'Fordítás megtekintése';

  @override
  String get chatMessageTranslating => 'Fordítás…';

  @override
  String get chatMessageTranslateFailed =>
      'Nem sikerült lefordítani ezt az üzenetet.';

  @override
  String get chatMessageTranslateUnavailable =>
      'A fordítás nem érhető el ezen az eszközön.';

  @override
  String get chatMessageSpeak => 'Üzenet felolvasása';

  @override
  String get chatMessageStopSpeaking => 'Felolvasás leállítása';

  @override
  String get chatMessagePin => 'Üzenet rögzítése';

  @override
  String get chatMessageUnpin => 'Üzenet rögzítésének feloldása';

  @override
  String get chatMessageUnpinIt => 'Rögzítés feloldása';

  @override
  String get chatMessageBookmark => 'Üzenet mentése';

  @override
  String get chatMessageRemoveBookmark =>
      'Eltávolítás a mentett üzenetek közül';

  @override
  String get chatMessageMarkAsUnread => 'Olvasatlanként jelölés';

  @override
  String get chatMessageCopyMessageLink => 'Üzenetlink másolása';

  @override
  String get chatMessageOpenLink => 'Link megnyitása';

  @override
  String get chatMessageCopyLink => 'Link másolása';

  @override
  String get chatMessageCopyMessageId => 'Üzenetazonosító másolása';

  @override
  String get chatMessageViewReactions => 'Reakciók megtekintése';

  @override
  String get chatMessageRemoveAllReactions => 'Összes reakció eltávolítása';

  @override
  String get chatMessageDebug => 'Üzenet hibakeresése';

  @override
  String get messageAlertNote => 'Megjegyzés';

  @override
  String get messageAlertTip => 'Tipp';

  @override
  String get messageAlertImportant => 'Fontos';

  @override
  String get messageAlertWarning => 'Figyelem';

  @override
  String get messageAlertCaution => 'Figyelem';

  @override
  String get chatMessageDebugSheetTitle => 'Üzenet hibakeresése';

  @override
  String get chatMessageDebugCopyJson => 'JSON másolása';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Üzenet JSON másolva a vágólapra';

  @override
  String get chatReactionsSheetTitle => 'Reakciók';

  @override
  String get chatReactionsSheetEmpty => 'Még senki sem reagált így.';

  @override
  String get chatReactionAddFailed => 'Reakció hozzáadása sikertelen';

  @override
  String get chatReactionRemoveFailed => 'A reakció eltávolítása sikertelen';

  @override
  String get chatMessageReport => 'Üzenet bejelentése';

  @override
  String get reportFlowTitleMessage => 'Üzenet bejelentése';

  @override
  String get reportFlowTitleUserProfile => 'Profil bejelentése';

  @override
  String get reportFlowTitleCommunity => 'Közösség bejelentése';

  @override
  String get reportFlowSummaryTitle => 'A bejelentésed ellenőrzése';

  @override
  String get reportFlowSummarySubtitle =>
      'Ellenőrizd, hogy minden rendben van-e, mielőtt elküldöd.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Csak olyat jelents be, amiről őszintén úgy gondolod, hogy megszegi a szabályokat. A bejelentésekkel való visszaélés ellentétes a $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'közösségi irányelvek';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Csak olyat jelents be, amiről őszintén úgy gondolod, hogy megszegi a szabályokat, és kérjük, ne küldd el ugyanazt a bejelentést kétszer.';

  @override
  String get reportFlowSelectedMessage => 'Az általad bejelentett üzenet';

  @override
  String get reportFlowSelectedPerson => 'Az általad bejelentett személy';

  @override
  String get reportFlowSelectedCommunity => 'Az általad bejelentett közösség';

  @override
  String get reportFlowReportCategory => 'A válaszaid';

  @override
  String get reportFlowSubmit => 'Bejelentés küldése';

  @override
  String get reportFlowBack => 'Vissza';

  @override
  String get reportFlowNext => 'Tovább';

  @override
  String get reportFlowDone => 'Kész';

  @override
  String get reportFlowThankYouTitle => 'Bejelentés elküldve';

  @override
  String get reportFlowThankYouNoReportTitle => 'Köszönjük, hogy jelezted';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'A(z) $productName biztonsági csapata áttekinti a bejelentésedet. Nem fogjuk felfedni, hogy tőled érkezett.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'A példány adminisztrátorai áttekintik a bejelentésedet. Nem fogjuk felfedni, hogy tőled érkezett.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Köszönjük, hogy szóltál. Ez önmagában nem sérti a szabályainkat, ezért nem küldtünk bejelentést. Ha valakit célba vesz, vagy gyalázkodó szavakat használ, jelentsd be újra, és válaszd a „Bántalmazó vagy káros tartalom” lehetőséget.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Köszönjük, hogy szóltál. Ez önmagában nem sérti a szabályainkat, ezért nem küldtünk bejelentést.';

  @override
  String get reportFlowMoreYouCanDo => 'A lehetőségeid';

  @override
  String reportFlowBlockName(String name) {
    return '$name letiltása';
  }

  @override
  String get reportFlowBlockDescription =>
      'Elrejti az üzeneteit, és megakadályozza, hogy üzenetet küldjön neked';

  @override
  String get reportFlowBlockButton => 'Letiltás';

  @override
  String get reportFlowBlockedButton => 'Letiltva';

  @override
  String get reportFlowUrgentBanner =>
      'Ha valaki azonnali veszélyben van, először vedd fel a kapcsolatot a helyi segélyhívóval.';

  @override
  String get reportFlowLoadFailed =>
      'Nem sikerült betölteni a bejelentési űrlapot.';

  @override
  String get reportFlowTryAgain => 'Újra';

  @override
  String get reportFlowOutdated =>
      'A bejelentési űrlap megváltozott. Kérjük, kezdd újra.';

  @override
  String get reportFlowAlreadyReported => 'Már bejelentetted ezt az üzenetet.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Ezt a profilt ma már bejelentetted.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Már bejelentetted ezt a közösséget.';

  @override
  String get reportFlowRateLimited =>
      'Túl gyorsan küldöd a bejelentéseket. Próbáld újra később.';

  @override
  String get reportFlowSubmitFailed =>
      'A bejelentésedet nem sikerült elküldeni. Próbáld újra.';

  @override
  String get reportFlowAccountSetupRequired =>
      'A bejelentések küldéséhez fejezd be a fiókod regisztrációját, és erősítsd meg az e-mail-címedet.';

  @override
  String get chatMessageSuppressEmbeds => 'Beágyazott tartalmak elrejtése';

  @override
  String get chatMessageUnsuppressEmbeds =>
      'Beágyazott tartalmak megjelenítése';

  @override
  String get chatMessageDelete => 'Üzenet törlése';

  @override
  String get chatMessageDeleteConfirmTitle => 'Üzenet törlése';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Biztosan törölni szeretnéd ezt az üzenetet?';

  @override
  String get chatMessageDeleteAttachment => 'Melléklet törlése';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Biztosan törölni szeretnéd ezt a mellékletet?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Alternatív szöveg szerkesztése';

  @override
  String get chatMessageMore => 'Továbbiak';

  @override
  String get chatEditingMessage => 'Üzenet szerkesztése';

  @override
  String get chatReplyOriginalDeleted => 'Az eredeti üzenet törölve lett';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Az eredeti üzenet betöltése sikertelen';

  @override
  String get chatReplyAttachedMedia => 'Az üzenet médiamellékletet tartalmaz';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count letiltott üzenet',
      one: '1 letiltott üzenet',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potenciális spammelő üzenet',
      one: '1 potenciális spammelő üzenet',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'A válasz elrejtve, mert az eredeti szerző le van tiltva.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'A válasz elrejtve, mert az eredeti szerző spammerként van megjelölve.';

  @override
  String get devMarkAsSpamLocally => 'Jelölés spamként (csak nálam)';

  @override
  String get devIgnoreSpamFlag => 'Spamjelzés figyelmen kívül hagyása';

  @override
  String get chatMessagesLoadError => 'Nem sikerült betölteni az üzeneteket.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Az üzenetek betöltése sikertelen';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Felülbírálod az említési beállítást?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname szeretné, ha @említést kapna a válaszokban. Mégis elküldöd említés nélkül?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname nem szeretné, ha @említéssel válaszolnának neki. Elküldöd az említéssel együtt?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Beállítás mellőzése';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Kattints ide, ha nem szeretnéd értesíteni a felhasználót, akinek válaszolsz.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Kattints ide, hogy értesítést küldj annak a felhasználónak, akinek válaszolsz.';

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
      'Válaszolt felhasználó említése';

  @override
  String get chatReplyMentionOn => 'BE';

  @override
  String get chatReplyMentionOff => 'KI';

  @override
  String chatReplyingTo(String authorName) {
    return 'Válasz neki: $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Továbbítva innen: $source';
  }

  @override
  String get chatForwardedLabel => 'Továbbítva';

  @override
  String get chatForwardedFromLabel => 'Továbbítva innen:';

  @override
  String get chatReplyCancel => 'Válasz visszavonása';

  @override
  String get chatEditMessageHint => 'Üzenet szerkesztése';

  @override
  String get chatEditNoChanges => 'Nincs menthető változás';

  @override
  String get chatEditFailed => 'Az üzenet frissítése sikertelen';

  @override
  String get chatEditFailedEditAgain => 'Újraszerkesztés';

  @override
  String get chatChannelNotReady =>
      'Ez a csatorna még nem áll készen. Próbáld meg később.';

  @override
  String get chatMessageEdited => '(szerkesztve)';

  @override
  String get chatMessageSilent => 'Ez egy @silent üzenet volt.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Ma $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Tegnap $time';
  }

  @override
  String get mediaViewerImagePreview => 'Kép előnézete';

  @override
  String get mediaViewerClose => 'Médiafájl-nézegető bezárása';

  @override
  String get mediaViewerOpenInBrowser => 'Megnyitás böngészőben';

  @override
  String get mediaViewerOptions => 'Médiaopciók';

  @override
  String get mediaViewerCopyLink => 'Link másolása';

  @override
  String get mediaViewerForward => 'Továbbítás';

  @override
  String get mediaViewerZoomIn => 'Nagyítás';

  @override
  String get mediaViewerZoomOut => 'Kicsinyítés';

  @override
  String get mediaViewerPreviousAttachment => 'Előző melléklet';

  @override
  String get mediaViewerNextAttachment => 'Következő melléklet';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Melléklet $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Elvetés';

  @override
  String get videoPlayerPlay => 'Lejátszás';

  @override
  String get videoPlayerPause => 'Szüneteltetés';

  @override
  String get videoPlayerVolume => 'Hangerő';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Lejátszási sebesség: ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Teljes képernyő';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Videóvezérlők megjelenítése/elrejtése';

  @override
  String get chatAttachmentVideoMute => 'Videó némítása';

  @override
  String get chatAttachmentVideoUnmute => 'Videó hangosítása';

  @override
  String get chatAttachmentVideoPlay => 'Videó lejátszása';

  @override
  String get chatAttachmentVideoPause => 'Videó szüneteltetése';

  @override
  String get chatAttachmentVideoProgress => 'Videó előrehaladása';

  @override
  String get chatVideoPlaybackFailed => 'A videó nem játszható le.';

  @override
  String get chatImageCouldNotLoad => 'Nem sikerült betölteni a képet.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Az ezzel a szerepkörrel rendelkező, a csatorna megtekintésére jogosult felhasználók értesítése.';

  @override
  String get composerAutocompleteSuggestions => 'Javaslatok';

  @override
  String get composerAutocompleteCommandsHeading => 'Parancsok';

  @override
  String get composerAutocompleteChoicesHeading => 'Választási lehetőségek';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Opcionális argumentumok';

  @override
  String get composerAutocompleteStickersHeading => 'Matricák';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojik';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-ek';

  @override
  String get composerAutocompleteNoGifs => 'Nem található GIF';

  @override
  String get composerCommandShrugDescription =>
      'Hozzáfűzi a ¯\\_(ツ)_/¯ jelet az üzenetedhez.';

  @override
  String get composerCommandTableflipDescription =>
      'Ezt fűzi hozzá az üzenetedhez: (╯°□°)╯︵ ┻━┻.';

  @override
  String get composerCommandUnflipDescription =>
      'Ezt fűzi hozzá az üzenetedhez: ┬─┬ ノ( ゜-゜ノ).';

  @override
  String get composerCommandMeDescription =>
      'Műveleti üzenet küldése (dőlt betűvel).';

  @override
  String get composerCommandSpoilerDescription =>
      'Spoilerüzenet küldése (spoilerjelölők közé zárva).';

  @override
  String get composerCommandTtsDescription => 'Szövegfelolvasó üzenet küldése.';

  @override
  String get composerCommandNickDescription =>
      'Változtasd meg a beceneved ebben a közösségben.';

  @override
  String get composerCommandKickDescription =>
      'Tag kirúgása ebből a közösségből.';

  @override
  String get composerCommandBanDescription =>
      'Tag kitiltása ebből a közösségből.';

  @override
  String get composerCommandMsgDescription =>
      'Közvetlen üzenet küldése egy felhasználónak.';

  @override
  String get composerCommandSavedDescription => 'Mentett médiaelem küldése.';

  @override
  String get composerCommandStickerDescription => 'Matrica küldése.';

  @override
  String get composerCommandGifDescription => 'GIF keresése és küldése.';

  @override
  String get composerCommandMemberOption => 'A célzott tag.';

  @override
  String get composerCommandReasonOption => 'Indoklás (nem kötelező).';

  @override
  String get composerCommandMessageOption => 'Az üzenet, amit elküldesz.';

  @override
  String get composerCommandQueryOption => 'Mit keress.';

  @override
  String get composerCommandNicknameOption =>
      'Az új beceneved, vagy hagyd üresen az alapértelmezés visszaállításához.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'A tag legutóbbi üzeneteiből törlendő időszak.';

  @override
  String get composerCommandDeleteMessagesNone => 'Ne törölj semmit';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Előző $count nap';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Előző 24 óra';

  @override
  String get composerCommandOptionRequired =>
      'Ez az opció kötelező. Kérlek, adj meg egy értéket.';

  @override
  String get composerCommandClear => 'Parancs törlése';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Megváltoztattad a becenevedet ebben a közösségben. Korábbi becenév: **$previousNickname**. Új becenév: **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Ismeretlen felhasználó';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nem sikerült üzenetet küldeni **$username** számára. Lehetséges, hogy kikapcsolta az üzenetküldést, vagy blokkolva lettél.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count további';
  }

  @override
  String get addGuildModalTitle => 'Közösség hozzáadása';

  @override
  String get addGuildModalLandingDescription =>
      'Új közösség létrehozása vagy csatlakozás egy meglévőhöz.';

  @override
  String get addGuildCreateCommunity => 'Közösség létrehozása';

  @override
  String get addGuildJoinCommunity => 'Csatlakozás a közösséghez';

  @override
  String get addGuildImportDiscordTemplate => 'Discord sablon importálása';

  @override
  String get addGuildJoinTitle => 'Csatlakozás közösséghez';

  @override
  String get addGuildJoinDescription =>
      'Írd be a meghívólinket a közösséghez való csatlakozáshoz.';

  @override
  String get addGuildInviteLinkLabel => 'Meghívólink';

  @override
  String get addGuildJoinSubmit => 'Csatlakozás a közösséghez';

  @override
  String get addGuildInviteInvalid => 'Ez a meghívó érvénytelen, vagy lejárt.';

  @override
  String get addGuildCreateTitle => 'Közösség létrehozása';

  @override
  String get addGuildCreateDescription =>
      'Hozz létre egy közösséget, ahol az ismerőseiddel cseveghetsz.';

  @override
  String get addGuildCreateNameLabel => 'Közösség neve';

  @override
  String get addGuildCreateSubmit => 'Közösség létrehozása';

  @override
  String get addGuildCreateFailed =>
      'Nem sikerült létrehozni a közösséget. Kérlek, próbáld újra.';

  @override
  String get addGuildCreateClaimTitle => 'Fejezd be a fiókod regisztrációját';

  @override
  String get addGuildCreateClaimDescription =>
      'Közösség létrehozása előtt be kell fejezned a fiókod regisztrációját.';

  @override
  String get addGuildCreateVerifyTitle => 'E-mail-cím megerősítése';

  @override
  String get addGuildCreateVerifyDescription =>
      'Közösség létrehozása előtt meg kell erősítened az e-mail-címedet.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Új közösség létrehozásakor nem támogatottak az animált ikonok. Használj statikus képet.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'A közösség létrehozásával beleegyezel, hogy betartod a ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName közösségi irányelveket';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Ez a példány egyetlen közösség, így további közösségek nem hozhatók létre.';

  @override
  String get addGuildCreateChangeIcon => 'Ikon módosítása';

  @override
  String get addGuildCreateIconLabel => 'Közösség ikonja';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max 10MB. Javasolt: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Illessz be egy Discord sablon URL-t, hogy annak struktúráját importáld egy új közösségbe.';

  @override
  String get addGuildImportUrlLabel => 'Sablon URL-je';

  @override
  String get addGuildImportUrlInvalid =>
      'Adj meg egy érvényes Discord sablon URL-t vagy kódot.';

  @override
  String get addGuildImportFetchFailed =>
      'Nem sikerült lekérni a közösségsablont. Lehetséges, hogy a sablon nem létezik, vagy a külső szolgáltatás nem érhető el.';

  @override
  String get addGuildImportInvalidResponse =>
      'Ez nem tűnik érvényes sablonválasznak.';

  @override
  String get addGuildImportTemplateLabel => 'Sablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount szöveges, $voiceChannelCount hang, $categoryCount kategória, $roleCount szerepkör';
  }

  @override
  String get addGuildImportRemoveIcon => 'Ikon eltávolítása';

  @override
  String get addGuildImportTemplateInvalid =>
      'A közösségsablon adatai érvénytelenek vagy hibásan formázottak.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Összes reakció eltávolítása';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Biztosan el szeretné távolítani az összes reakciót erről az üzenetről?';

  @override
  String get chatMessagePinConfirm => 'Rögzítés';

  @override
  String get chatMessagePinConfirmDescription =>
      'Rögzítsd ezt az üzenetet a csatornában, hogy mindenki láthassa.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Üzenet rögzítésének feloldása';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Visszaküldöd ezt a rögzítést az időben?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username rögzítette $messageLink ebben a csatornában. Lásd: $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'egy üzenetet';

  @override
  String get systemPinMessageAllPinsLink => 'az összes rögzített üzenetet';

  @override
  String get channelPinsEmptyTitle => 'Nincsenek rögzített üzenetek';

  @override
  String get channelPinsEmptyDescription =>
      'A rögzített üzenetek itt jelennek meg.';

  @override
  String get channelDetailsFallbackTitle => 'Részletek';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Csoportos DM · $count tag';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Bezárja a beszélgetést ezzel: $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Elhagyod a(z) $name csoportot?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Csatornabeállítások';

  @override
  String get channelDetailsGroupSettingsTitle => 'Csoportbeállítások';

  @override
  String get channelDetailsDmSettingsTitle => 'DM-beállítások';

  @override
  String get channelDetailsInvitePeople => 'Emberek meghívása';

  @override
  String get channelDetailsCopyLink => 'Link másolása';

  @override
  String get channelMenuCopyChannelLink => 'Csatornalink másolása';

  @override
  String get channelMenuCopyRedirectLink => 'Átirányítási hivatkozás másolása';

  @override
  String get channelDetailsAddFriendsToGroup =>
      'Ismerősök hozzáadása a csoporthoz';

  @override
  String get channelDetailsGroupInvites => 'Csoportmeghívók';

  @override
  String get channelDetailsEditChannel => 'Csatorna szerkesztése';

  @override
  String get channelDetailsDeleteChannel => 'Csatorna törlése';

  @override
  String get channelSettingsEditCategory => 'Kategória szerkesztése';

  @override
  String get channelSettingsTabOverview => 'Áttekintés';

  @override
  String get channelSettingsTabPermissions => 'Jogosultságok';

  @override
  String get channelSettingsTabInvites => 'Meghívók';

  @override
  String get channelSettingsTabWebhooks => 'Webhookok';

  @override
  String get channelSettingsDeleteChannel => 'Csatorna törlése';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Biztosan törölni szeretnéd a(z) $channelName csatornát? Ezt nem lehet visszavonni.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Biztosan törölni szeretnéd a(z) $categoryName kategóriát? Ezt nem lehet visszavonni.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Kategória törlése';

  @override
  String get channelSettingsChannelUpdated => 'A csatorna frissítve';

  @override
  String get channelSettingsChannelName => 'Csatornanév';

  @override
  String get channelSettingsCategoryName => 'Kategória neve';

  @override
  String get channelSettingsMyCategory => 'Saját kategória';

  @override
  String get categoryExpandCategory => 'Kategória kibontása';

  @override
  String get categoryCollapseCategory => 'Kategória összecsukása';

  @override
  String get categoryExpandAllCategories => 'Összes kategória kibontása';

  @override
  String get categoryCollapseAllCategories => 'Összes kategória összecsukása';

  @override
  String get categoryMuteCategory => 'Kategória némítása';

  @override
  String get categoryUnmuteCategory => 'Kategória némításának feloldása';

  @override
  String get categoryCopyCategoryId => 'Kategóriaazonosító másolása';

  @override
  String get categoryIdCopied => 'Kategóriaazonosító másolva';

  @override
  String get channelSettingsChannelNamePlaceholder => 'általános';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://pelda.hu';

  @override
  String get channelSettingsTopic => 'Téma';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Adj hozzá témát ehhez a csatornához';

  @override
  String get channelSettingsInsertEmoji => 'Emoji beszúrása';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'A csatorna témája túl hosszú.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Rövidítsd le a témát, és próbáld újra.';

  @override
  String get channelSettingsSlowmode => 'Lassú mód';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Üzenetek közötti várakozási idő. A \"$bypassSlowmodePermissionLabel\" felülbírálhatja ezt.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Ki';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds másodperc';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours óra';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute perc';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour óra';
  }

  @override
  String get channelSettingsVoiceQuality => 'Hangminőség';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Nagyobb bitráta = jobb minőség és nagyobb sávszélesség-használat.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Résztvevők korlátja';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Legfeljebb ennyi tag csatlakozhat egyszerre. A 0 korlátlan.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résztvevő',
      one: '1 résztvevő',
      zero: '∞ Nincs korlátozás',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Kapcsolatkorlát';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Egy tag által ebben a csatornában fenntartható maximális aktív kapcsolatok száma.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapcsolat',
      one: '1 kapcsolat',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Hangrégió';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Válassz hangrégiót ehhez a csatornához. Az Automatikus a legközelebbi régiót használja.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatikus';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nem sikerült betölteni a hangrégiókat';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Próbáld újra egy kis idő múlva.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'A csatornára vonatkozó, $scopeLevel szintű beállítás felülbírálása. Az érett tartalom belépés előtt kapu mögött jelenik meg.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Öröklés';

  @override
  String get channelSettingsMatureContentOn => 'Be';

  @override
  String get channelSettingsMatureContentOff => 'Ki';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Megjelöli ezt a csatornát, mint amely felnőtteknek szóló tartalmat jelenít meg.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Hagyd ezt a csatornát felnőtt tartalomra megnyitva.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Örökölt: $inheritedSourceLabel: bekapcsolva';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Örökölt: $inheritedSourceLabel: ki';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategória';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Közösség';

  @override
  String get channelSettingsContentWarningToggle =>
      'Tartalmi figyelmeztetés megjelenítése ebben a csatornában';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Bekapcsol egy hozzájárulási felszólítást, mielőtt belépnél ebbe a csatornába.';

  @override
  String get channelSettingsContentWarningText => 'Egyéni figyelmeztető szöveg';

  @override
  String get channelSettingsContentWarningDefault =>
      'Ez érzékeny tartalmat tartalmaz.';

  @override
  String get channelSettingsUnknownRole => 'Ismeretlen szerepkör';

  @override
  String get channelSettingsUnknownUser => 'Ismeretlen felhasználó';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Egyéni hozzáférési jogosultságok';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Hozzáférés szerkesztése ehhez: $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Vissza az egyéni jogosultságokhoz';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Alapértelmezett hozzáférés beállítása ehhez a csatornához';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Egyéni jogosultságok beállítása ehhez a szerepkörhöz';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Egyéni jogosultságok beállítása ehhez a taghoz';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Jogosultságok keresése…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Csatorna-hozzáférés frissítve';

  @override
  String get channelSettingsPermissionsTitle => 'Hozzáférések kezelése';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ez a csatorna szinkronizálva van a szülő kategóriával ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ez a csatorna nincs szinkronizálva a szülő kategóriával ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Szinkronizálás kategóriával';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'A csatorna szinkronizálva van a szülőkategóriával';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Egyéni jogosultságok hozzáadása';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Szerepkörök vagy tagok keresése…';

  @override
  String get channelSettingsDeleteInvite => 'Meghívó törlése';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Törlöd ezt a meghívót? A művelet nem vonható vissza.';

  @override
  String get channelSettingsCopyInviteCode => 'Meghívókód másolása';

  @override
  String get channelSettingsCopyInviteUrl => 'Meghívó URL-jének másolása';

  @override
  String get channelSettingsWebhookCreated => 'Webhook létrehozva';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Nem sikerült létrehozni a webhookot';

  @override
  String get channelSettingsCreateWebhook => 'Webhook létrehozása';

  @override
  String get channelSettingsInvitesDescription =>
      'A csatorna meghívólinkjeinek kezelése.';

  @override
  String get channelSettingsInvitesCreate => 'Meghívó létrehozása';

  @override
  String get channelSettingsInvitesEmpty => 'Nincsenek meghívólinkek';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ennek a csatornának még nincsenek meghívólinkjei. Hozz létre egyet, hogy meghívhass embereket a csatornára.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Hiba történt a csatorna meghívólinkjeinek betöltésekor. Próbáld újra.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Bejövő webhookok kezelése, amelyek üzeneteket tehetnek közzé ezen a csatornán.';

  @override
  String get channelSettingsWebhooksEmpty => 'Nincsenek webhookok';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Ehhez a csatornához nincsenek konfigurálva webhookok. Hozz létre egy webhookot, hogy külső alkalmazások üzeneteket küldhessenek.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ez a csatorna nem támogatja a webhookokat.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Ehhez a csatornához tartozó webhookok megtekintéséhez és szerkesztéséhez a(z) „$permission” engedélyre van szükséged.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nem sikerült betölteni a webhookokat';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Hiba történt a csatorna webhookjainak betöltésekor. Próbáld újra.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Létrehozta: $creator ekkor: $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Profilkép';

  @override
  String get channelSettingsWebhooksUploadImage => 'Kép feltöltése';

  @override
  String get channelSettingsWebhooksRemove => 'Eltávolítás';

  @override
  String get channelSettingsWebhooksName => 'Név';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhook neve';

  @override
  String get channelSettingsWebhooksChannel => 'Csatorna';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook URL-jének másolása';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook törlése';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nem sikerült törölni a webhookot';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Töröljem ezt a webhookot? Nem vonható vissza.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Próbáld újra egy kis idő múlva.';

  @override
  String get channelMenuOpenChat => 'Csevegés megnyitása';

  @override
  String get channelMenuDuplicateChannel => 'Csatorna duplikálása';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Az új csatorna átveszi a(z) $channelName csatorna jogosultságait.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Az új hangcsatorna átveszi a(z) $channelName csatorna jogosultságait, felhasználói korlátját és bitrátáját.';
  }

  @override
  String get channelMenuMoveToCategory => 'Áthelyezés kategóriába';

  @override
  String get channelMenuNoCategory => 'Nincs kategória';

  @override
  String get channelMoveCategoryFullTitle => 'Kategória megtelt';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Ez a kategória már tartalmazza a maximális $maxChannelsPerCategory csatornát.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Felnőtt tartalomra vonatkozó beleegyezés állapotának visszaállítása';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Törlöd az üzeneteidet ebből a csatornából?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Ez véglegesen törli az összes üzenetet, amit valaha küldtél ebben a csatornában. Ez a művelet nem vonható vissza.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Üzeneteim törlése';

  @override
  String get channelMenuDeletedYourMessages => 'Törölted az üzeneteidet';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nem sikerült törölni az üzeneteket';

  @override
  String get channelDetailsSystemMessage => 'Rendszerüzenet';

  @override
  String get channelDetailsTextChannel => 'Szöveges csatorna';

  @override
  String get channelDetailsVoiceChannel => 'Hangcsatorna';

  @override
  String get channelDetailsCategory => 'Kategória';

  @override
  String get channelDetailsLinkChannel => 'Csatorna linkelése';

  @override
  String get channelDetailsGenericChannel => 'Csatorna';

  @override
  String get channelDetailsMutedConversation => 'Némított beszélgetés';

  @override
  String get channelDetailsUnmutedConversation =>
      'Beszélgetés némításának feloldása';

  @override
  String get channelDetailsMutedChannel => 'Csatorna némítva';

  @override
  String get channelDetailsUnmutedChannel => 'Csatorna némítása megszüntetve';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Értesítési beállítások frissítve';

  @override
  String get channelDetailsTabMembers => 'Tagok';

  @override
  String get channelDetailsTabPins => 'Rögzítettek';

  @override
  String get channelDetailsActionMute => 'Némítás';

  @override
  String get channelDetailsActionUnmute => 'Némítás feloldása';

  @override
  String get channelDetailsActionSearch => 'Keresés';

  @override
  String get channelDetailsActionMore => 'Továbbiak';

  @override
  String get channelDetailsMembersEmptyTitle => 'Nincsenek tagok';

  @override
  String get channelDetailsMembersEmptyBody =>
      'A tagok itt jelennek meg, amint a közösség adatai betöltődtek.';

  @override
  String get memberListPermissionDeniedTitle => 'Nem tekintheted meg a tagokat';

  @override
  String get memberListPermissionDeniedBody =>
      'Nem tekintheted meg a csatorna tagjait ebben a közösségben';

  @override
  String get memberListUnavailableTitle => 'A taglista nem érhető el';

  @override
  String get memberListUnavailableBody =>
      'A taglisták átmenetileg nem érhetők el ebben a közösségben';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'A tűzések nem tölthetők be';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Az \"Üzenetek rögzítése\" engedéllyel rendelkező tagok rögzíthetik az üzeneteket, hogy mindenki láthassa.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Ebben a beszélgetésben üzeneteket tűzhetsz ki, hogy mindenki lássa őket.';

  @override
  String get channelDetailsPinsEndReached => 'Elérted a végét';

  @override
  String get channelHeaderPinnedMessages => 'Rögzített üzenetek';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Közvetlen üzenetek, olvasatlan';

  @override
  String get channelHeaderMemberList => 'Taglista';

  @override
  String get channelHeaderInbox => 'Beérkezett üzenetek';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Értesítési beállítások, némítva';

  @override
  String get channelHeaderOpenDetails => 'Csatorna részleteinek megnyitása';

  @override
  String get channelDetailsSearchTitle => 'Keresés';

  @override
  String get channelDetailsSearchHint => 'Üzenetek keresése';

  @override
  String get channelDetailsSearchFilterFrom => 'Feladó';

  @override
  String get channelDetailsSearchFilterHas => 'Tartalmazza';

  @override
  String get channelDetailsSearchFilterIn => 'Ebben';

  @override
  String get channelDetailsSearchFilterMentions => 'Említések';

  @override
  String get channelDetailsSearchFilterMore => 'Továbbiak';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktív';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count csatorna';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count felhasználó';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Felhasználó';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Szűrés csatorna szerint';

  @override
  String get channelDetailsSearchChannelsHint => 'Csatornák keresése';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nem található csatorna';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Rögzített';

  @override
  String get channelDetailsSearchPinnedTrue => 'Csak bejelöltek';

  @override
  String get channelDetailsSearchPinnedFalse => 'A rögzítettek kivétele';

  @override
  String get channelDetailsSearchClearFilter => 'Törlés';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Szerző típusa';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Dátum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Dátummód';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Válassz egy dátumot';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Hivatkozás gazdagép';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'A fájlnév tartalmazza a következőt';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Fájltípus';

  @override
  String get channelDetailsSearchContentPoll => 'Szavazás';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Üzenetek szavazással';

  @override
  String get channelDetailsSearchContentForward => 'Továbbítás';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Továbbított üzenetek';

  @override
  String get channelDetailsSearchFilterSort => 'Rendezés';

  @override
  String get channelHeaderSearchFiltersTitle => 'Keresési szűrők';

  @override
  String get channelHeaderSearchRecentTitle => 'Legutóbbi keresések';

  @override
  String get channelHeaderSearchUsersTitle => 'Felhasználók';

  @override
  String get channelHeaderSearchChannelsTitle => 'Csatornák';

  @override
  String get channelHeaderSearchValuesTitle => 'Értékek';

  @override
  String get channelHeaderSearchDatesTitle => 'Dátumok';

  @override
  String get channelHeaderSearchDefaultBadge => 'Alapértelmezett';

  @override
  String get channelHeaderSearchClearHistory => 'Törlés';

  @override
  String get channelSearchRemoveRecent =>
      'Eltávolítás a legutóbbi keresések közül';

  @override
  String get channelSearchFiltersButton => 'Szűrők';

  @override
  String get channelSearchFilterMenuTitle => 'Találatok szűrése';

  @override
  String get channelSearchFilterFromLabel => 'Egy adott személytől';

  @override
  String get channelSearchFilterMentionsLabel => 'Egy adott személyt említ';

  @override
  String get channelSearchFilterHasLabel =>
      'Linket, fájlt vagy beágyazást tartalmaz';

  @override
  String get channelSearchFilterInLabel => 'Egy adott csatornában';

  @override
  String get channelSearchFilterDuringLabel => 'Egy adott napon küldve';

  @override
  String get channelSearchFilterBeforeLabel => 'Egy adott dátum előtt küldve';

  @override
  String get channelSearchFilterAfterLabel => 'Egy adott dátum után küldve';

  @override
  String get channelSearchFilterPinnedLabel => 'Rögzített vagy nem rögzített';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Szerző típusa szerint';

  @override
  String get channelSearchDateToday => 'Ma';

  @override
  String get channelSearchDateYesterday => 'Tegnap';

  @override
  String get channelSearchTabMessages => 'Üzenetek';

  @override
  String get channelSearchTabImages => 'Képek';

  @override
  String get channelSearchTabPins => 'Rögzítettek';

  @override
  String get channelSearchTabLinks => 'Linkek';

  @override
  String get channelSearchTabFiles => 'Fájlok';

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
  String get channelHeaderSearchFilterDescFrom => 'egy felhasználó';

  @override
  String get channelHeaderSearchFilterDescMentions => 'egy felhasználó';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, beágyazás, kép, videó, hang, fájl, matrica, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'dátum vagy dátumtartomány';

  @override
  String get channelHeaderSearchFilterDescOn => 'dátum vagy dátumtartomány';

  @override
  String get channelHeaderSearchFilterDescDuring => 'dátum vagy dátumtartomány';

  @override
  String get channelHeaderSearchFilterDescAfter => 'dátum vagy dátumtartomány';

  @override
  String get channelHeaderSearchFilterDescIn => 'egy csatorna';

  @override
  String get channelHeaderSearchFilterDescPinned => 'igaz vagy hamis';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'felhasználó, bot vagy webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'egy hosztnév, pl. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'a melléklet fájlnevének része';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'fájlkiterjesztés, pl. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'idő vagy relevancia';

  @override
  String get channelHeaderSearchFilterDescOrder => 'növekvő vagy csökkenő';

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
      other: '$countString eredmény',
      one: '1 eredmény',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Szűrés felhasználó szerint';

  @override
  String get channelDetailsSearchFilterByContent => 'Szűrés tartalom szerint';

  @override
  String get channelDetailsSearchSortBy => 'Eredmények rendezése';

  @override
  String get channelDetailsSearchIn => 'Keresés itt';

  @override
  String get channelDetailsSearchEmptyTitle => 'Keresés ebben a beszélgetésben';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Írj be szöveget, szerzőt vagy tartalom-szűrőt az üzenetek kereséséhez.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Az üzenetek indexelése folyamatban van';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Próbáld meg később, amint a keresés befejezi az indexelést ezen a hatókörön.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Nincs találat';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Próbálj más keresési kifejezéseket vagy szűrőket.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Te';

  @override
  String get channelDetailsSearchUsersHint => 'Felhasználók keresése';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Írj be a tagok kereséséhez';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nem található felhasználó';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Nincsenek elérhető felhasználók';

  @override
  String get channelDetailsDone => 'Kész';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Az alábbiakat tartalmazó üzenetek megjelenítése:';

  @override
  String get channelDetailsRetry => 'Újrapróbálkozás';

  @override
  String get channelDetailsPinnedMessageTitle => 'Rögzített üzenet';

  @override
  String get channelDetailsSearchResultTitle => 'Keresési eredmény';

  @override
  String get channelDetailsJumpToMessage => 'Ugrás az üzenethez';

  @override
  String get channelDetailsUnpinMessage => 'Üzenet rögzítésének feloldása';

  @override
  String get channelDetailsCopyMessageLink => 'Üzenetlink másolása';

  @override
  String get channelDetailsCopyMessageId => 'Üzenetazonosító másolása';

  @override
  String get channelDetailsMessageUnpinned => 'Üzenet rögzítése feloldva';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Jelenlegi közösség';

  @override
  String get channelDetailsSearchScopeCurrentDm =>
      'Aktuális közvetlen beszélgetés';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Összes közösség';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Csak közvetlen beszélgetések';

  @override
  String get channelDetailsSearchScopeAllDms => 'Összes közvetlen beszélgetés';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Csak nyitott DM-ek';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Nyitott közvetlen üzenetek';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Összes közvetlen beszélgetés + közösség';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Nyitott DM-ek + közösségek';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Keresés csak az aktuális közösségben';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Keresés csak az aktuális közvetlen beszélgetésben';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Az összes, jelenleg tagja általad elért közösségben';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Csak az összes közvetlen beszélgetésben, amelyben valaha részt vettél';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Az összes közvetlen beszélgetésben, amelyben valaha részt vettél';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Minden megnyitott privát üzenetedben';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Minden megnyitott privát üzenetedben';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Minden DM-ben, ahol valaha voltál + minden Közösségben, ahol jelenleg vagy';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Minden megnyitott privát üzenetben + minden csatlakozott Közösségben';

  @override
  String get channelDetailsSearchSortNewest => 'Legújabb elöl';

  @override
  String get channelDetailsSearchSortOldest => 'Először a legrégebbiek';

  @override
  String get channelDetailsSearchSortRelevance => 'Legrelevánsabb';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Legutóbbi üzenetek elöl';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Először a legrégebbi üzenetek mutatása';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'A legrelevánsabb üzenetek jelenjenek meg először';

  @override
  String get channelDetailsSearchContentImage => 'Képfeltöltés';

  @override
  String get channelDetailsSearchContentVideo => 'Videófeltöltés';

  @override
  String get channelDetailsSearchContentAudio => 'Hangfeltöltés';

  @override
  String get channelDetailsSearchContentFile => 'Fájlfeltöltés';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Linkelőnézet vagy beágyazott tartalom';

  @override
  String get channelDetailsSearchContentSticker => 'Matrica';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Csak feltöltött képfájlok';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Csak feltöltött videófájlok';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Csak feltöltött hangfájlok';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Bármely feltöltött melléklet';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL beírva az üzenet szövegébe';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Lekért előnézetek és részletes beágyazott tartalmak, feltöltések nélkül';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Matrica csatolva az üzenethez';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count típus';
  }

  @override
  String get personalNotesTitle => 'Személyes jegyzetek';

  @override
  String get personalNotesSubtitle =>
      'A privát tered gondolatokhoz és emlékeztetőkhöz';

  @override
  String groupDmWelcome(String displayName) {
    return 'Üdvözöljük itt: $displayName. Hívj meg barátokat, hogy elkezdődjön a társalgás.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Csoport szerkesztése';

  @override
  String get groupDmWelcomeAddFriends => 'Ismerősök hozzáadása a csoporthoz';

  @override
  String get dmGroupInvites => 'Meghívók';

  @override
  String get groupDmEditTitle => 'Csoport szerkesztése';

  @override
  String get groupDmGroupName => 'Csoport neve';

  @override
  String get groupDmMyGroup => 'Saját csoportom';

  @override
  String get groupDmGroupNameMaxLength =>
      'A csoport neve legfeljebb 100 karakterből állhat';

  @override
  String get groupDmGroupIcon => 'Csoport ikonja';

  @override
  String get groupDmUploadIcon => 'Ikon feltöltése';

  @override
  String get groupDmChangeIcon => 'Ikon módosítása';

  @override
  String get groupDmRemoveIcon => 'Ikon eltávolítása';

  @override
  String get groupDmUpdated => 'Csoport frissítve';

  @override
  String get groupDmUpdateFailed =>
      'Nem sikerült frissíteni a csoportot. Próbáld újra.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Az animált ikonok nem támogatottak. Használj statikus képet.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Az animált ikonok nem támogatottak';

  @override
  String get groupDmIconFileTooLargeTitle => 'Az ikonfájl túl nagy';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'A fájl mérete túl nagy. Válassz ennél kisebb fájlt: $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nem támogatott ikonformátum';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nem támogatott fájltípus.';

  @override
  String get groupDmInvalidImage => 'Érvénytelen kép';

  @override
  String get groupDmInvalidImageBody =>
      'Ez a kép érvénytelen. Próbálj másikat.';

  @override
  String get groupDmAddFriends => 'Hozzáadás';

  @override
  String get groupDmOrSendInvite => 'vagy küldj meghívót egy ismerősödnek:';

  @override
  String get groupDmGenerateInviteLink => 'Meghívólink generálása';

  @override
  String get groupDmCreateInvite => 'Létrehozás';

  @override
  String get groupDmInviteExpires24Hours => 'A meghívód 24 óra múlva lejár';

  @override
  String get groupDmAddFriendFailed =>
      'Nem sikerült hozzáadni ezt az ismerőst a csoporthoz. Kérjük, próbáld újra.';

  @override
  String get groupDmGroupFull =>
      'Ez a csoport megtelt. Távolíts el valakit, mielőtt további személyeket adnál hozzá.';

  @override
  String get groupDmRateLimited =>
      'Túl gyorsan haladsz. Várj egy pillanatot, és próbáld újra.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nem sikerült meghívólinket létrehozni. Kérjük, próbáld újra.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nem sikerült meghívó linket létrehozni. Kérlek, próbáld újra.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nincs engedélyed meghívót létrehozni ebben a csatornában.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ez a közösség elérte a meghívási limitet.';

  @override
  String get groupDmCopyInviteFailed =>
      'Nem sikerült kimásolni a meghívólinket';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Csak a csoport tulajdonosa kezelheti a meghívókat.';

  @override
  String get groupDmNoInvitesCreated => 'Még nincsenek meghívók létrehozva';

  @override
  String get groupDmLoadingInvites => 'Meghívók betöltése…';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nem sikerült betölteni a meghívókat. Próbáld újra.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Visszavonod ezt a meghívót? Ez nem vonható vissza.';

  @override
  String get groupDmInviteRevoked => 'Meghívó visszavonva';

  @override
  String get groupDmRemoveFromGroup => 'Eltávolítás a csoportból';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Eltávolítod a(z) $userName felhasználót a csoportból?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Eltávolítás';

  @override
  String get groupDmRemovedFromGroup => 'Eltávolítva a csoportból';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName még mindig a csoportban van. Próbáld újra egy kicsit később.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Létrehozta: $name. Lejár: $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Ez a(z) $channelName eleje.';
  }

  @override
  String get personalNotesComposerHint => 'Írj magadnak üzenetet';

  @override
  String channelComposerHint(String channelName) {
    return 'Üzenet ide: #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Üzenet ide: @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Üzenet ide: $groupName';
  }

  @override
  String get groupDmComposerHint => 'Üzenetcsoport';

  @override
  String get composerHint => 'Üzenet';

  @override
  String get composerOpenExpressionPicker =>
      'Emoji és médiaválasztó megnyitása';

  @override
  String get composerShowKeyboard => 'Billentyűzet megjelenítése';

  @override
  String get composerCloseAttachmentPanel => 'Mellékletválasztó bezárása';

  @override
  String get composerSendMessage => 'Üzenet küldése';

  @override
  String get chatAttachmentPanelPhotos => 'Képek';

  @override
  String get chatAttachmentPanelFiles => 'Fájlok';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'A fotótár eléréséhez engedély szükséges';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Engedélyezze a fotókönyvtár elérését a legutóbbi fotók és videók böngészéséhez és csatolásához.';

  @override
  String get chatAttachmentLibraryPermissionSettings =>
      'Beállítások megnyitása';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Itt csak azok a fotók és videók jelennek meg, amelyeket megosztásra kiválasztottál.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Kezelés';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => 'küldés alatt';

  @override
  String get messageAccessibilityFailedSuffix => ', küldés sikertelen';

  @override
  String get messageAccessibilityAttachmentSummary => 'egy melléklet';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count melléklet';
  }

  @override
  String get messageAccessibilityImageSummary => 'egy kép';

  @override
  String get messageAccessibilityVideoSummary => 'egy videó';

  @override
  String get messageAccessibilityAudioSummary => 'egy hangfájl';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'matrica $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'fájl: $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'egy rejtett melléklet';

  @override
  String get messageAccessibilityEmbedSummary => 'beágyazás';

  @override
  String get messageAccessibilityEmptySummary => 'egy üzenet';

  @override
  String get personalNotesPrivateSpace => 'A privát tered';

  @override
  String get purgePersonalNotes => 'Személyes jegyzetek törlése';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Ez véglegesen törölni fog minden üzenetet és mellékletet a személyes jegyzeteidből. Ezt nem lehet visszavonni.';

  @override
  String get purgePersonalNotesConfirmButton => 'Törlés';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count üzenet törölve a személyes jegyzeteidből';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'A személyes jegyzetek már üresek voltak';

  @override
  String get purgePersonalNotesFailed =>
      'Nem sikerült törölni a személyes jegyzeteket';

  @override
  String get userSettingsGroupYourAccount => 'A számlád';

  @override
  String get userSettingsGroupBilling => 'Számlázás';

  @override
  String get userSettingsGroupApplication => 'Alkalmazás';

  @override
  String get userSettingsGroupDeveloper => 'Fejlesztő';

  @override
  String get userSettingsGroupStaffOnly => 'Csak munkatársaknak';

  @override
  String get userSettingsSearchPlaceholder => 'Beállítások keresése...';

  @override
  String get userSettingsSearchClear => 'Keresés törlése';

  @override
  String get userSettingsSearchNoResults => 'Nem található beállítás';

  @override
  String get userSettingsCopyLinkToSection =>
      'A szakasz hivatkozásának másolása';

  @override
  String get userSettingsCopyLinkToPage => 'Az oldal hivatkozásának másolása';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName oldal';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Biztonság és bejelentkezés';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Ajándékok';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Fejezd be a fiókod regisztrációját';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Foglald le a fiókodat a Plutonium ajándékkódok beváltásához vagy kezeléséhez.';

  @override
  String get giftSettingsRedeemTitle => 'Ajándék beváltása';

  @override
  String get giftSettingsRedeemDescription =>
      'Adj meg egy ajándékkódot, hogy Plutoniumot válts be a fiókodban.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Ajándékkód megadása…';

  @override
  String get giftSettingsRedeemButton => 'Beváltás';

  @override
  String get giftSettingsRedeemSuccess =>
      'Ajándék sikeresen beváltva. Jó szórakozást a Plutoniummal!';

  @override
  String get giftSettingsPurchasedTitle => 'Megvásárolt ajándékok';

  @override
  String get giftSettingsPurchasedDescription =>
      'Kezeld a megvásárolt Plutonium ajándékkódjaidat. Oszd meg az ajándék URL-t valakivel, akit szeretsz, vagy váltsd be magadnak!';

  @override
  String get giftSettingsEmptyTitle => 'Még nincsenek ajándékok';

  @override
  String get giftSettingsEmptyDescription =>
      'Vásárolj Plutonium ajándékot a Plutonium fülön, hogy megoszd a barátaiddal.';

  @override
  String get giftSettingsGoToPlutonium => 'Ugrás a Plutoniumra';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nem sikerült betölteni az ajándékokat';

  @override
  String get giftSettingsLoadFailedDescription => 'Próbáld újra később.';

  @override
  String get giftSettingsTryAgain => 'Újra';

  @override
  String get giftSettingsGiftUrl => 'Ajándék URL-je';

  @override
  String get giftSettingsCopy => 'Másolás';

  @override
  String get giftSettingsCopied => 'Másolva';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Megvásárolva: $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Beváltva: $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Beváltotta: $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ez az ajándék már be lett váltva';

  @override
  String get giftSettingsRedeemForYourself => 'Beváltás magadnak';

  @override
  String get giftSettingsShareWithFriend => 'Megosztás egy ismerőssel';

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
  String get premiumMonthly => 'Havi';

  @override
  String get premiumYearly => 'Éves';

  @override
  String get premiumBuyGift => 'Ajándék vásárlása';

  @override
  String get premiumScrollPrompt =>
      'Görgess lefelé, hogy megtekintsd a Plutonium összes előnyét';

  @override
  String get premiumFreeVsPlutonium => 'Ingyenes vs. Plutonium';

  @override
  String get premiumFreeColumn => 'Ingyenes';

  @override
  String get premiumGiftBannerOne => 'Új ajándékkód vár rád!';

  @override
  String premiumGiftBannerMany(int count) {
    return '$count új ajándékkód vár rád!';
  }

  @override
  String get premiumViewGifts => 'Ajándékok megtekintése';

  @override
  String get premiumReadyToUpgrade => 'Készen állsz a csomagváltásra?';

  @override
  String get premiumReadyToBuyGift => 'Készen állsz egy ajándék vásárlására?';

  @override
  String get premiumManageSubscription => 'Előfizetés kezelése';

  @override
  String get premiumRedeemGiftCode => 'Ajándékkód beváltása';

  @override
  String get premiumGiftBadge => 'Ajándék';

  @override
  String get premiumCancelSubscriptionTitle => 'Előfizetés lemondása?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Az előnyöket a következő megújítási dátumig megtartod. Ezután 3 napos türelmi időszak áll rendelkezésedre, hogy újra előfizess és megőrizd az előfizetői előzményeidet.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Előfizetés lemondása';

  @override
  String get premiumPurchaseHistoryTitle => 'Vásárlási előzmények';

  @override
  String get premiumPurchaseHistoryDescription =>
      'A legutóbbi számláid. Az előfizetésed fizetési módjának módosításához adj hozzá vagy válassz ki egyet a számlázási portálon, és állítsd be alapértelmezettként.';

  @override
  String get premiumManagePaymentMethods => 'Fizetési módok kezelése';

  @override
  String get premiumSelfServeRefundButton =>
      'Legutóbbi vásárlás visszatérítése';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'A vásárlással elfogadod a <terms>Szolgáltatási feltételeket</terms> és az <privacy>Adatvédelmi irányelveket</privacy>.',
      'terms':
          'A vásárlással elfogadod a <terms>Szolgáltatási feltételeket</terms>.',
      'other':
          'A vásárlással elfogadod az <privacy>Adatvédelmi irányelveket</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'A vásárlással elfogadtad a <terms>Szolgáltatási feltételeket</terms> és az <privacy>Adatvédelmi irányelveket</privacy>.',
      'terms':
          'A vásárlással elfogadtad a <terms>Szolgáltatási feltételeket</terms>.',
      'other':
          'A vásárlással elfogadtad az <privacy>Adatvédelmi irányelveket</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Szolgáltatási feltételek</terms> és <privacy>Adatvédelmi irányelvek</privacy>',
      'terms': '<terms>Szolgáltatási feltételek</terms>',
      'other': '<privacy>Adatvédelmi irányelvek</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktív: $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Lemondás folyamatban';

  @override
  String premiumCancelsOn(String date) {
    return 'Lemondás: $date. A kedvezmények addig maradnak érvényben.';
  }

  @override
  String get premiumReactivateSubscription => 'Újraaktiválás';

  @override
  String premiumGiftedUntil(String date) {
    return 'Ajándékba kapott, $date-ig. Nem újul meg automatikusan.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Ajándékidőszakod lejárt. Iratkozz fel, hogy megtarthasd a(z) Plutonium előfizetést.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Most terhelünk. A fennmaradó ajándékidő a fizetett időszak után kerül hozzáadásra, így nem vész el.';

  @override
  String get premiumComparisonFeatureColumn => 'Funkció';

  @override
  String get premiumDisclaimerRefund =>
      'A fizetéstől számított 3 napon belül, 30 naponta egyszer önkiszolgáló visszatérítés kérhető. Az előfizetés visszatérítése megszünteti az előfizetést. Az EU/EGT vásárlói fizetéskor lemondanak a 14 napos elállási jogukról, hogy azonnal hozzáférhessenek a tartalomhoz. Banki visszaterhelés helyett használd az alkalmazáson belüli visszatérítési gombot. A banki visszaterhelés a fiókod végleges korlátozását eredményezheti. A fizetést a Stripe biztonságosan kezeli. A teljes kártyaszámodat soha nem látjuk.';

  @override
  String get premiumTermsOfService => 'Szolgáltatási feltételek';

  @override
  String get premiumPrivacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Nem sikerült elindítani a fizetést';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Hiba történt a fizetés elindításakor. Próbáld újra egy kis idő múlva.';

  @override
  String get premiumPlanUnavailable =>
      'Ez a csomag nem elérhető. Vedd fel a kapcsolatot az ügyfélszolgálattal.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ez a csomag nem elérhető. Vedd fel a kapcsolatot ennek a példánynak az adminisztrátoraival.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Az alkalmazás ezen verziójában az árak kicsit magasabbak, mert minden fizetés $percent-a a terjesztés költségeit fedezi.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Fizetés befejezése';

  @override
  String get premiumCompletePaymentBody =>
      'Most a rendszer átirányít a Stripe oldalára a fizetés befejezéséhez. Miután befejezted, térj vissza a Fluxerbe.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Fizetési mód kiválasztása';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Fizess automatikus Pix-szel, hogy jóváhagyd az ismétlődő terheléseket közvetlenül a brazil bankszámládról. Vagy válaszd a kártyás fizetést, hogy megadd a hitelkártya adataidat a Stripe következő képernyőjén.';

  @override
  String get premiumUsePix => 'Használj Pixet';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Fizess UPI-vel, hogy RBI-kompatibilis e-felhatalmazást állíts be indiai bankszámládról. Vagy válaszd a kártyás fizetést, és add meg a hitelkártya adataidat a Stripe következő képernyőjén.';

  @override
  String get premiumUseUpi => 'UPI használata';

  @override
  String get premiumUseCard => 'Kártya használata';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nem sikerült megnyitni a számlázási portált';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Hiba történt a számlázási portál megnyitásakor. Próbáld újra egy kis idő múlva.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Már Visionary vagy';

  @override
  String get premiumAlreadyVisionaryBody =>
      'A Visionary már tartalmazza az állandó hozzáférést, így nincs szükség ismétlődő előfizetésre. Továbbra is vásárolhatsz ajándékokat másoknak.';

  @override
  String get premiumExistingSubscriptionTitle => 'Az előfizetés már létezik';

  @override
  String get premiumExistingSubscriptionBody =>
      'Már találtunk egy meglévő Fluxer Plutonium előfizetést ehhez a fiókhoz. Kezeld a biztonságos számlázási portálon a fizetési adatok frissítéséhez vagy az újítási állapot ellenőrzéséhez. Ha most fizettél, várj egy percet, és nyisd meg újra ezt az oldalt.';

  @override
  String get premiumPurchasesDisabledTitle => 'Vásárlások nem elérhetők';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'A vásárlások le vannak tiltva ehhez a fiókhoz. Ha úgy gondolod, hogy ez hiba, lépj kapcsolatba a $supportEmail címmel.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'A vásárlások le vannak tiltva ehhez a fiókhoz. Ha úgy gondolod, hogy ez hiba, lépj kapcsolatba ennek a példánynak az adminisztrátoraival.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Igényeld a fiókodat a Fluxer Plutonium megvásárlásához.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'A Fluxer Plutonium megvásárlásához először igazolnod kell az e-mail címedet.';

  @override
  String get premiumPerkCommunities => 'Közösségek';

  @override
  String get premiumPerkMessageCharacterLimit => 'Üzenet karakterkorlátja';

  @override
  String get premiumPerkFileUploadSize => 'Fájlfeltöltés mérete';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Animált emojik használata';

  @override
  String get premiumPerkVideoQuality => 'Videó minősége';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animált profilképek és borítóképek';

  @override
  String get premiumPerkEarlyAccess => 'Korai hozzáférés az új funkciókhoz';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Akár 4K/60fps felbontásig';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly vagy $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'vagy';

  @override
  String get storePlutoniumManageHeading => 'Az előfizetésed';

  @override
  String get storePlutoniumCompareProfile => 'Külön profil minden közösséghez';

  @override
  String get storePlutoniumCompareBadge => 'Előfizetői jelvény a profilodon';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Elmenthető videohívási háttérképek';

  @override
  String get storePlutoniumCompareCommunities => 'Csatlakozható közösségek';

  @override
  String get storePlutoniumCompareCharacters => 'Karakterek egyetlen üzenetben';

  @override
  String get storePlutoniumCompareUpload => 'Legnagyobb feltölthető fájl';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Animált emojik használata az üzenetekben';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Használj egyéni emojikat és matricákat bármelyik közösségben';

  @override
  String get storePlutoniumCompareAvatar => 'Animált avatár és profilbanner';

  @override
  String get storePlutoniumCompareThemes => 'Egyéni témák az alkalmazáshoz';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Tudj meg többet a Visionaryról.';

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
      'Egyéni emojik és matricák bármely csevegésben';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animált profil, jelvény és egyedi 4 számjegyű szám';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Külön profil minden közösséghez';

  @override
  String get storePlutoniumHighlightsMore => 'És még sok más';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'A lemondásig automatikusan megújul a Google Playen keresztül.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Az App Store-on keresztül automatikusan megújul, amíg le nem mondod.';

  @override
  String get storePlutoniumAppleEula =>
      'Az Apple általános felhasználási feltételei (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Vásárlások visszaállítása';

  @override
  String get storePlutoniumRestoreDone =>
      'A Plutonium-előfizetésed visszaállítva.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Ehhez az Apple Accounthoz nincs visszaállítható Plutonium-előfizetés.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nem sikerült visszaállítani a vásárlásokat. Próbáld újra egy kicsit később.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Már van Fluxer Plutonium előfizetésed.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Az ezen az eszközön lévő Apple Account már egy másik Fluxer-fiók Plutonium-előfizetését fizeti.';

  @override
  String get storePlutoniumClaimFailedTitle => 'A Plutonium nem lett hozzáadva';

  @override
  String get storePlutoniumClaimFailedBody =>
      'Az App Store megerősítette a vásárlásodat, de a Plutoniumot nem sikerült hozzáadni ehhez a fiókhoz. Az újrapróbáláshoz koppints a „Vásárlások visszaállítása” gombra, vagy ha továbbra sem működik, lépj kapcsolatba az ügyfélszolgálattal.';

  @override
  String get storePlutoniumWaiting =>
      'Vásárlás megérkezett. A Plutonium itt jelenik meg, amint aktiválódik.';

  @override
  String get storePlutoniumApprovalPending =>
      'A vásárlásod jóváhagyásra vár. A jóváhagyás után a Plutonium hozzáadódik a fiókodhoz.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nem sikerült betölteni a Plutonium-csomagokat. Ellenőrizd a kapcsolatodat, és próbáld újra.';

  @override
  String get storePlutoniumRetry => 'Újra';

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
      'A Visionary már tartalmazza az állandó hozzáférést, így nincs szükség ismétlődő előfizetésre.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Adatvédelmi irányítópult';

  @override
  String get userSettingsNavAuthorizedApps => 'Engedélyezett alkalmazások';

  @override
  String get userSettingsNavBlockedUsers => 'Letiltott felhasználók';

  @override
  String get userSettingsNavLinkedDevices => 'Összekapcsolt eszközök';

  @override
  String get userSettingsNavConnections => 'Kapcsolatok';

  @override
  String get userSettingsNavLookAndFeel => 'Megjelenés';

  @override
  String get userSettingsNavAccessibility => 'Kisegítő lehetőségek';

  @override
  String get userSettingsNavChat => 'Csevegés';

  @override
  String get userSettingsNavAudioAndVideo => 'Hang és videó';

  @override
  String get userSettingsNavShortcuts => 'Billentyűparancsok';

  @override
  String get audioAndVideoAudioSectionTitle => 'Hang';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Állítsd be a mikrofonodat, hangszóróidat és a hangfeldolgozást.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Videó';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Állítsd be a kamerádat és a képernyőmegosztás minőségét.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Hívás közbeni viselkedés';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Megerősítő üzenetek megjelenítése hang- és videohívások közben.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Bemeneti eszköz';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Kimeneti eszköz';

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
  String get audioAndVideoDefaultDeviceLabel => 'Alapértelmezett';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Hangszóró használata';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Amikor ki van kapcsolva, akkor a hang a beszédhangszórón vagy a csatlakoztatott fejhallgatón játszódik le.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Bemeneti hangerő';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Kimeneti hangerő';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Hangfeldolgozás';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Beszédkiemelés';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Ajánlott. Megtisztítja a mikrofon hangját az érthető beszédhez.';

  @override
  String get audioAndVideoDirectInputLabel => 'Közvetlen bemenet';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Érintetlenül küldi a hangot. Akkor a legjobb, ha külső audioszoftvert használsz.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Egyéni';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Állítsd be az egyes beállításokat magad: zajszűrés, visszhangszűrés és erősítés.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Zajszűrés';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Nincs';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Visszhangszűrés';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatikus erősítésszabályozás';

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
  String get audioAndVideoMicTestSectionTitle => 'Mikrofonteszt';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mikrofonteszt indítása';

  @override
  String get audioAndVideoMicTestStopLabel => 'Mikrofonteszt leállítása';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Kamera tükrözése';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kamera minősége';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Képernyőmegosztás minősége';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Képkockasebesség';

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
      'Ne kérdezze, ha elrejtem a kamerámat';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Ne kérdezze, amikor elrejtem a képernyőmegosztásomat';

  @override
  String get userSettingsNavNotifications => 'Értesítések';

  @override
  String get notificationsGeneralSectionTitle => 'Általános';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Értesítések engedélyezése';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Értesítést kapsz, ha üzeneteket fogadsz. Lehet, hogy engedélyezned kell az értesítéseket a(z) $productName számára az eszközöd beállításaiban. A csatornánkénti/közösségenkénti vezérlőkhöz nyisd meg az értesítési beállításokat egy közösség menüjéből.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Asztali értesítések engedélyezése';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Az operációs rendszer értesítési központját használja. A csatornánkénti és közösségenkénti beállításokhoz kattints jobb gombbal egy közösség ikonjára, és nyisd meg az értesítési beállításokat.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Pushértesítésekhez szükséges inaktivitási idő';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return 'A(z) $productName nem küld pushértesítéseket a mobileszközeidre, amikor a számítógépednél vagy. Válaszd ki, mennyi ideig kell inaktívnak lenned a számítógépen ahhoz, hogy pushértesítéseket kapj.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute perc';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Említés beállításai';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Említési beállítás válaszokhoz';

  @override
  String get notificationsMentionNoPreferenceName => 'Nincs preferencia';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName =>
      '@említés előnyben részesítése';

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
      'Említés mellőzésének előnyben részesítése';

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
  String get notificationsTtsSectionTitle => 'Értesítések szövegfelolvasással';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'A /tts paranccsal küldött szöveg felolvasásának engedélyezése';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'A /tts felolvassa az üzenetedet. A beállítás kikapcsolásával ezek a parancsok sima szövegként jelennek meg.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Lejátszási sebesség beállítása a következőben ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Kisegítő lehetőségek';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Üzenetek automatikus felolvasása';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'A bejövő tartalmat beszéddé alakítja, függetlenül attól, hogy a /tts paranccsal érkezett-e.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Minden csatorna';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Minden bejövő üzenet felolvasása, függetlenül attól, hogy melyik csatorna van megnyitva.';

  @override
  String get notificationsTtsModeCurrentChannelName =>
      'Csak az aktív csatornán';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Csak az éppen megtekintett csatorna üzeneteit olvassa fel. A felolvasás a csatornaváltásokat is követi.';

  @override
  String get notificationsTtsModeNeverName => 'Soha ne automatikusan';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Maradjon csendben, hacsak valaki manuálisan nem futtatja a /tts parancsot.';

  @override
  String get notificationsTtsModeAriaLabel => 'Összes üzenet felolvasása';

  @override
  String get notificationsSoundsSectionTitle => 'Hangok';

  @override
  String get notificationsMasterVolumeLabel => 'Fő hangerő';

  @override
  String get notificationsMasterVolumeDescription =>
      'Beállítja az összes hangeffekt hangerőszintjét. Az egyes hangokhoz megadott egyéni hangerő figyelmen kívül hagyja ezt.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Alapértelmezett hangerő visszaállítása';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Összes értesítési hang kikapcsolása';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'A meglévő értesítési hangbeállításaid megmaradnak.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Több hangeffektus megjelenítése';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Kevesebb hangeffektus megjelenítése';

  @override
  String get notificationsPreviewSound => 'Hang előnézete';

  @override
  String get notificationsPerSoundVolumeTitle => 'Hangonkénti hangerő';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Egyéni hangerő beállítása az egyes hangokhoz. Egyéni beállítás nélkül a hangok a fő hangerőt követik.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktív egyéni hangerő-beállítások: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Fő beállítás követése • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'A(z) $label visszaállítása a fő hangerőre';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Összes felülbírálás visszaállítása';

  @override
  String notificationsMuteSound(String label) {
    return '$label némítása';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$label némításának feloldása';
  }

  @override
  String get notificationsSoundMessage => 'Közösségi üzenetek értesítései';

  @override
  String get notificationsSoundDirectMessage =>
      'Közvetlen üzenetek értesítései';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Az aktuális csatorna üzenetértesítései';

  @override
  String get notificationsSoundMute => 'Mikrofon némítása';

  @override
  String get notificationsSoundUnmute => 'Mikrofon némításának feloldása';

  @override
  String get notificationsSoundDeaf => 'Bejövő hang kikapcsolása';

  @override
  String get notificationsSoundUndeaf => 'Bejövő hang visszakapcsolása';

  @override
  String get notificationsSoundUserJoin =>
      'Felhasználó csatlakozik a csatornához';

  @override
  String get notificationsSoundUserLeave => 'Felhasználó elhagyja a csatornát';

  @override
  String get notificationsSoundUserMove => 'Felhasználó áthelyezte a csatornát';

  @override
  String get notificationsSoundViewerJoin =>
      'Néző csatlakozott az élő közvetítéshez';

  @override
  String get notificationsSoundViewerLeave =>
      'A néző elhagyja az élő közvetítést';

  @override
  String get notificationsSoundVoiceDisconnect => 'Hanghívás megszakadt';

  @override
  String get notificationsSoundIncomingRing => 'Bejövő hívás';

  @override
  String get notificationsSoundCameraOn => 'Kamera bekapcsolva';

  @override
  String get notificationsSoundCameraOff => 'Kamera kikapcsolva';

  @override
  String get notificationsSoundScreenShareStart => 'Képernyőmegosztás indítása';

  @override
  String get notificationsSoundScreenShareStop =>
      'Képernyőmegosztás leállítása';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nem sikerült frissíteni a push értesítések időtúllépését. Próbáld újra.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nem sikerült frissíteni az említés beállításait. Próbálja újra.';

  @override
  String get notificationsPermissionDeniedTitle => 'Értesítések letiltva';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nem sikerült engedélyezni az értesítéseket. Engedélyezze az értesítési hozzáférést a folytatáshoz.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Push-szolgáltató';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Disztribútor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nincs kiválasztva';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Disztribútor kiválasztása';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Push-disztribútor módosítása';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Átjáró';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push-továbbító';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Használatban';

  @override
  String get notificationsPushDeliveryRelayOff => 'Ki';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nincs használatban';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Push-értesítések továbbítója';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return 'A(z) $pushProvider csak a saját szolgáltatásán keresztül kézbesít push-értesítéseket, ezért az eszköz értesítései a Fluxer továbbítóján haladnak át.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'A Fluxer push-továbbítójának használata';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Ha ezt kikapcsolod, az eszköz push-regisztrációja törlődik, és az eszköz nem kap több push-értesítést.';

  @override
  String get pushRelayConsentTitle => 'Push-értesítések továbbítója';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return 'A(z) $pushProvider csak a saját szolgáltatásán keresztül kézbesít push-értesítéseket, ezért az eszköz értesítései a Fluxer továbbítóján haladnak át.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Fogadd el a ';

  @override
  String get pushRelayConsentNoticeLink =>
      'push-továbbító adatvédelmi tájékoztatóját';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', hogy bekapcsold a push-értesítéseket ezen az eszközön. Eszközönként csak egyszer kell elfogadnod.';

  @override
  String get pushRelayConsentAgree => 'Elfogadom és folytatom';

  @override
  String get pushRelayConsentDecline => 'Most nem';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Nyelv és idő';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Felület nyelve';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Válaszd ki az alkalmazásban használt nyelvet';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Időformátum';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Válaszd ki, hogyan jelenjenek meg az időpontok az alkalmazásban';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Időformátum kiválasztása';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatikus';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 órás';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 órás';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Alkalmazás nyelvének időformátuma: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Rendszer időformátuma: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Rendszer területi beállításainak használata az időformátumhoz';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'A formátum frissítése sikertelen';

  @override
  String get userSettingsNavDefaultApps => 'Alapértelmezett alkalmazások';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webböngésző';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Válaszd ki, melyik böngésző nyissa meg a hivatkozásokat.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Ha egy webhelyhez telepítettél egy alkalmazást, a hivatkozások először abban az alkalmazásban nyílnak meg.';

  @override
  String get defaultAppsWebBrowserInApp => 'Alkalmazáson belüli böngésző';

  @override
  String get defaultAppsWebBrowserExternal => 'Külső böngésző';

  @override
  String get userSettingsNavAppIcon => 'Alkalmazásikon';

  @override
  String get appIconSectionTitle => 'Alkalmazásikon';

  @override
  String get appIconSectionDescription =>
      'Válaszd ki, melyik ikon jelenjen meg a kezdőképernyődön.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Válaszd ki, melyik ikon jelenjen meg a kezdőképernyőn. Az ikon módosítása újraindítja az alkalmazást.';

  @override
  String get appIconAndroidChangeTitle => 'Módosítod az alkalmazásikont?';

  @override
  String get appIconAndroidChangeDescription =>
      'A Fluxer újraindul, hogy alkalmazza az új kezdőképernyő-ikont.';

  @override
  String get appIconAndroidChangeConfirm => 'Ikon módosítása';

  @override
  String get appIconOptionDefault => 'Alapértelmezett';

  @override
  String get appIconOptionStarfield => 'Csillagmező';

  @override
  String get appIconOptionSweden => 'Svédország';

  @override
  String get appIconOptionGreyscale => 'Szürkeárnyalatos';

  @override
  String get appIconOptionRainbow => 'Szivárvány';

  @override
  String get appIconOptionWaves => 'Hullámok';

  @override
  String get appIconOptionChromaticAberration => 'Kromatikus aberráció';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalista';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Szürkeárnyalatos brutalista';

  @override
  String get appIconUnsupported =>
      'Az alkalmazásikon megváltoztatása nem érhető el ezen az eszközön.';

  @override
  String get userSettingsNavAdvanced => 'Speciális';

  @override
  String get advancedPerformanceReportingTitle => 'Teljesítményjelentés';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Segíts a Fluxernek kijavítani az alkalmazás hibáit az összeomlási és teljesítményadatok megosztásával. Ez alapértelmezetten ki van kapcsolva.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Küldj hiba- és teljesítményjelentéseket';

  @override
  String get advancedCrashReportingDescription =>
      'A jelentések a Fluxer hibakövetőjébe kerülnek, akkor is, ha egy másik példányba vagy bejelentkezve. Egy ehhez a telepítéshez tartozó véletlenszerű azonosítóhoz kapcsolódnak, és nem tartalmazzák a fiókod azonosítóját, a példányneveket vagy az üzenettartalmat.';

  @override
  String get observabilityReportingConsentTitle =>
      'Segíts az összeomlások javításában';

  @override
  String get observabilityReportingConsentSubtitle =>
      'A Fluxer váratlanul bezárult. Egy összeomlási jelentés elküldésével segítesz nekünk gyorsabban megtalálni és kijavítani a problémát.';

  @override
  String get observabilityReportingConsentBody =>
      'A jelentések összeomlási naplókat, hibákat, teljesítményadatokat, hálózati kérések időzítéseit, valamint a problémához vezető képernyőket és koppintásokat tartalmaznak, ehhez a telepítéshez tartozó véletlenszerű azonosítóhoz kapcsolva. Üzenettartalmat soha nem tartalmaznak, és csak a Fluxer saját hibakövető rendszerébe kerülnek. Ezt bármikor kikapcsolhatod.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Ha később szeretnéd bekapcsolni, nyisd meg a Beállítások → Speciális → $reportingToggle menüt.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Összeomlási jelentések küldése';

  @override
  String get observabilityReportingConsentDecline => 'Ne kérdezze többet';

  @override
  String get observabilityReportingConsentNotNow => 'Most nem';

  @override
  String get advancedSettingsConfigure => 'Beállítás';

  @override
  String get advancedSettingsCategoryPrivacy => 'Adatvédelem';

  @override
  String get advancedSettingsCategoryAppearance => 'Megjelenés';

  @override
  String get advancedSettingsCategoryAccessibility => 'Kisegítő lehetőségek';

  @override
  String get advancedSettingsCategoryChat => 'Csevegés';

  @override
  String get advancedSettingsCategoryMedia => 'Média';

  @override
  String get advancedSettingsCategoryVoice => 'Hang';

  @override
  String get advancedSettingsCategoryDeveloper => 'Fejlesztő';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Szövegkijelölés engedélyezése';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Szöveg kijelölésének engedélyezése az alkalmazásban';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Videótekerési bélyegképek engedélyezése';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Bélyegkép vagy aktuális képkocka videótekerés közben';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Rezgés visszajelzés';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Rezgés visszajelzés koppintásokra és műveletekre. Nem szinkronizálódik az eszközök között.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko megjelenítése';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko macska, amely követi az egérmutatót';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Mutasd a Neko-t a csevegőbeíráskor';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Csobbanás nagyítás animáció';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'A logó kicsinyítése a kezdőképernyőről való kilépéskor';

  @override
  String get advancedSettingSplashQuotesLabel => 'Idézetek az indítóképernyőn';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Egy véletlenszerű idézet megjelenítése az indítóképernyőn. Nem szinkronizálódik az eszközök között.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Billentyűzetsúgók';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Billentyűparancsok jelzése a buboréksúgókban';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Csatlakozási viselkedés hangcsatornán';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Megerősítés vagy dupla kattintás a közösségi hangcsatornákhoz való csatlakozáshoz.';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Dupla kattintás szükséges a hangcsatornákhoz való csatlakozáshoz';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Megerősítés hangcsatornákhoz való csatlakozás előtt';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'GIF-ek automatikus küldése kiválasztáskor';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIF-ek automatikus küldése a választóból megerősítés nélkül';

  @override
  String get advancedSettingMediaButtonsLabel => 'Médiagombok';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Állítsd be, mely gombok és jelzők jelenjenek meg a médiamellékleteken és a beágyazott tartalmakon';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Mellékletek feltöltése küldés előtt';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Mellékletek feltöltésének indítása, amint hozzáadod őket az üzenetbeviteli mezőhöz';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Követési paraméterek eltávolítása az URL-ekből';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automatikusan eltávolítja a követési paramétereket az elküldött üzenetekben lévő URL-ekből';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Minden külső link megjelölése megbízhatóként';

  @override
  String get advancedSettingSearchEnginesLabel => 'Keresőmotorok';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Kijelölt szöveg kereséséhez használt keresőmotorok beállítása';

  @override
  String get advancedSettingTranslatorsLabel => 'Fordítók';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Kijelölt szöveg fordításához használt szolgáltatók beállítása';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Képek fordított keresése';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Fordított képkereső szolgáltatók';

  @override
  String get advancedSettingMessageActionBarLabel => 'Üzenetműveletek sávja';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Az üzenet fölé vitt egérmutatónál megjelenő műveletsáv testreszabása';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Kifejezés-automatikus kiegészítés';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Válaszd ki, mi jelenjen meg, amikor kettőspontot írsz az üzenetbeviteli mezőbe';

  @override
  String get advancedSettingInputButtonsLabel => 'Üzenetbeviteli gombok';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Válaszd ki, mely gombok jelenjenek meg az üzenetbeviteli mezőben';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Görgetés az aljára üzenetküldéskor';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Válaszd ki, hogyan görgessen a csevegés az üzenet elküldése után';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      '„Összes megjelölése olvasottként” megerősítés kihagyása';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'A beérkezett üzenetek összes olvasatlan csatornájának azonnali megjelölése olvasottként, megerősítés nélkül';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Némított csatornák elrejtése alapértelmezetten';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'A némított csatornák elrejtése a közösségi oldalsávokból';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF-jelző megjelenítése';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Melléklet lejárati jelzőjének megjelenítése';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Törlés gomb megjelenítése';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Letöltés gomb megjelenítése';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Beágyazott tartalmak elrejtésére szolgáló gomb megjelenítése';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Üzenetműveletek sávjának megjelenítése';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Csak a további gomb megjelenítése';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Gyorsreakciók megjelenítése';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Shift billentyűvel kibontás engedélyezése';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Alapértelmezett emojik megjelenítése a kifejezés-automatikus kiegészítésben';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Egyéni emojik megjelenítése az automatikus kiegészítésben';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Matricák megjelenítése az automatikus kiegészítésben';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF-gomb megjelenítése';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Matricák gomb megjelenítése';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Emojigomb megjelenítése';

  @override
  String get advancedSettingShowSendButtonLabel => 'Küldés gomb megjelenítése';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Új eszközre vonatkozó riasztások megjelenítése';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Rákérdezés új hangeszközök csatlakoztatásakor';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Kapcsolati hangerőszabályzók';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Résztvevőnként és eszközönként külön hangerőcsúszkák megjelenítése a hangmenükben';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Képernyőmegosztás előnézetének viselkedése';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Előnézetek, külön ablakok és streambélyegképek működése';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Képernyőmegosztási kodek';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videokodek képernyőmegosztáshoz';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatikus (ajánlott)';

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
      'A képernyőmegosztás előnézetének szüneteltetése a háttérben';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Saját stream előnézeti bélyegképének elrejtése';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Fejlesztői mód engedélyezése';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Fejlesztői mód engedélyezése';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Alapértelmezett keresőmotor';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Válaszd ki, melyik keresőmotort használja az alkalmazás alapértelmezés szerint a kijelölt szöveg keresésekor.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Beépített keresőmotorok';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Beépített keresőmotorok engedélyezése vagy letiltása. Az engedélyezett keresőmotorok megjelennek az üzenet helyi menüjében, amikor szöveget jelölsz ki.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Egyéni keresőmotorok';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Saját keresőmotorok hozzáadása egyéni URL-mintával. Használd a(z) „$query” kifejezést a keresési szöveg helyőrzőjeként.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Keresőmotor hozzáadása';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Engedélyezz legalább egy keresőmotort az alábbiak közül.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Keresőmotor eltávolítása';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Alapértelmezett fordító';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Válaszd ki, melyik fordító legyen az alapértelmezett a kijelölt szöveg fordításakor.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Beépített fordítók';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Beépített fordítók engedélyezése vagy letiltása. Az engedélyezett fordítók megjelennek az üzenet helyi menüjében, amikor szöveget jelölsz ki.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Egyéni fordítók';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Fordíts le saját fordítókat egyéni URL-mintával. Használd a „$query” kifejezést a lefordítandó szöveg helyőrzőjeként.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Fordító hozzáadása';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Engedélyezz legalább egy fordítót az alábbiak közül.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Fordító eltávolítása';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Alapértelmezett fordított képkeresés';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Válaszd ki, melyik fordított képkereső szolgáltatást használja az alkalmazás alapértelmezetten, amikor képet keresel.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Beépített fordított képkeresés';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'A beépített fordított képkereső szolgáltatók be- vagy kikapcsolása. A bekapcsolt szolgáltatók a képek beállításai között jelennek meg.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Egyéni fordított képkeresés';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Adjon hozzá saját fordított képkereső szolgáltatókat egyéni URL-mintával. Használja a \'$url\' helyőrzőt a kép URL-jéhez.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Fordított képkeresés hozzáadása';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Keresés ezzel: $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Fordítás ezzel: $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Engedélyezz legalább egy fordított képkereső szolgáltatót alább.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Fordított képkeresés eltávolítása';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Keresőmotor hozzáadása';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Keresőmotor szerkesztése';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Fordítószolgáltató hozzáadása';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Fordításszolgáltató szerkesztése';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Fordított képkereső hozzáadása';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Fordított képkereső szerkesztése';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Név';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-minta';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Saját keresőmotor';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Saját fordító';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Saját fordított képkeresés';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Használd a(z) „$query” kifejezést, ahová a keresési szöveget be kell illeszteni.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Használd a(z) „$query” kifejezést, ahol a lefordítandó szövegnek kell megjelennie.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Használd a(z) \'$url\' kifejezést, ahová a kép URL-jét be kell illeszteni.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Név megadása kötelező.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-minta megadása kötelező.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'A URL mintának tartalmaznia kell a(z) „$query” helyőrzőt.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'A URL mintának tartalmaznia kell a(z) „$url” helyőrzőt.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Az URL-mintának érvényes URL-nek kell lennie.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Hozzáadás';

  @override
  String get advancedSettingEditSearchProviderAction => 'Szerkesztés';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Eltávolítás';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Biztosan el szeretnéd távolítani a(z) $engineName keresőmotort?';
  }

  @override
  String get userSettingsNavApplications => 'Alkalmazások';

  @override
  String get userSettingsNavAppLogs => 'Alkalmazásnaplók';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'A Fluxer alkalmazás adatvédelmi irányelvei';

  @override
  String get userSettingsTitle => 'Beállítások';

  @override
  String get userSettingsCopyAppInfo => 'Alkalmazásadatok másolása';

  @override
  String get userSettingsNavDeveloperTools => 'Fejlesztői eszközök';

  @override
  String get userSettingsNavLimitsConfig => 'Korlátok konfigurálása';

  @override
  String get userSettingsNavFeatureFlags => 'Funkciójelzők';

  @override
  String get userSettingsNavHelp => 'Súgó és támogatás';

  @override
  String get userSettingsNavWhatsNew => 'Újdonságok';

  @override
  String get userSettingsJoinFluxerLabs => 'Csatlakozz a Fluxer Labshoz';

  @override
  String get userSettingsGiveFeedback => 'Visszajelzés küldése';

  @override
  String get userSettingsNavAppLicenses => 'Alkalmazáslicencek';

  @override
  String get userSettingsAppLicensesDescription =>
      'A szoftver nyílt forráskódú komponenseket használ. Ez az alkalmazás Flutterrel készült.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nem sikerült betölteni az alkalmazáslicenceket.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenc',
      one: '1 licenc',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Kijelentkezés';

  @override
  String get userSettingsLogOutConfirmTitle => 'Kijelentkezés?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Bármikor újra bejelentkezhetsz.';

  @override
  String get quickSwitcherTabSearch => 'Keresés';

  @override
  String get quickSwitcherTabFriends => 'Ismerősök';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Csatornák, személyek vagy közösségek keresése';

  @override
  String get quickSwitcherSearchFriends => 'Ismerősök keresése';

  @override
  String get quickSwitcherNoMatchesFound => 'Nincs találat';

  @override
  String get quickSwitcherEmptyHint =>
      'Próbálj meg egy másik nevet, vagy használj @ / # / ! / * előtagokat az eredmények szűréséhez.';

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
  String get quickSwitcherSectionPeople => 'Személyek';

  @override
  String get quickSwitcherSectionTextChannels => 'Szöveges csatornák';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Hangcsatornák';

  @override
  String get quickSwitcherSectionCommunities => 'Közösségek';

  @override
  String get quickSwitcherHomeLabel => 'Kezdőlap';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Közvetlen üzenetek';

  @override
  String get quickSwitcherUserSettingsLabel => 'Felhasználói beállítások';

  @override
  String get quickSwitcherNotificationsLabel => 'Értesítések';

  @override
  String get quickSwitcherBookmarksLabel => 'Mentett üzenetek';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip =>
      'Eltávolítás a mentett üzenetek közül';

  @override
  String get savedMessagesAddedToast => 'Hozzáadva a mentett üzenetekhez';

  @override
  String get savedMessagesRemovedToast =>
      'Eltávolítva a mentett üzenetek közül';

  @override
  String get quickSwitcherMentionsLabel => 'Említések';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Még nincsenek ismerőseid';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Kezdéshez vegyél fel egy ismerőst.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Nincs a keresésnek megfelelő ismerős';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Próbálj meg egy másik nevet.';

  @override
  String get uiClose => 'Bezárás';

  @override
  String get chatJumpToBottom => 'Ugrás alulra';

  @override
  String get chatUnreadDividerNew => 'Új';

  @override
  String get uiConfirm => 'Megerősítés';

  @override
  String get uiUnderstood => 'Értem';

  @override
  String get uiLoading => 'Betöltés';

  @override
  String get uiSearch => 'Keresés';

  @override
  String get uiStartCall => 'Hívás indítása';

  @override
  String get uiStartVideoCall => 'Videóhívás indítása';

  @override
  String get uiPlay => 'Lejátszás';

  @override
  String get uiPause => 'Szüneteltetés';

  @override
  String get uiDownload => 'Letöltés';

  @override
  String get uiMoreActions => 'További műveletek';

  @override
  String get uiUnsavedChanges => 'Nem mentett változások';

  @override
  String get uiReset => 'Visszaállítás';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Színválasztó megnyitása';

  @override
  String get uiSelectPlaceholder => 'Kiválasztás';

  @override
  String get uiSearchPlaceholder => 'Keresés';

  @override
  String get uiNoOptionsFound => 'Nincs találat';

  @override
  String get uiDismissNotification => 'Értesítés elvetése';

  @override
  String get uiColorPickerTitle => 'Színválasztó';

  @override
  String get mentionConfirmTitle => 'Mindenkit említesz?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Ez $count tagot értesít. Folytatod?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Ez $count online tagot értesít. Folytatod?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Ez értesíteni fogja a(z) $count tagokat a(z) $roleName szerepkörrel. Folytatja?';
  }

  @override
  String get mentionConfirmButton => 'Említés';

  @override
  String get composerEmojiUnavailable => 'Nem használhatod ezt az emojit itt.';

  @override
  String get instanceUrlLabel => 'Példány URL';

  @override
  String get instanceUrlPlaceholder =>
      'Add meg a példány URL-jét (pl. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Használd a fluxer.com címet a hivatalos példányhoz, vagy egy saját üzemeltetésű példány pontos URL-jét.';

  @override
  String get resetToDefaultInstance => 'Visszaállítás Fluxer-re';

  @override
  String get instanceConnect => 'Csatlakozás';

  @override
  String get instanceConnecting => 'Csatlakozás…';

  @override
  String get instanceConnectFailed => 'Nem sikerült csatlakozni az instanchoz';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nem sikerült csatlakozni a(z) $domain szolgáltatáshoz. Próbáld újra.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nem sikerült beolvasni a példány konfigurációját. Ellenőrizd a címet, és próbáld újra.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Ez a példány elavult ehhez az alkalmazáshoz. Kérd meg a(z) $domain üzemeltetőjét, hogy frissítse a Fluxert.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return 'A(z) $domain a Fluxer újabb verzióját futtatja, mint ez az alkalmazás. Frissítsd az alkalmazást, majd próbáld újra.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return 'A(z) $domain nem használ biztonságos kapcsolatot (https). A Fluxer csak a helyi hálózatodon lévő példányokhoz csatlakozik http-n keresztül.';
  }

  @override
  String get instanceCompatibilityTitle => 'Ez a példány nem használható';

  @override
  String get instanceCompatibilityRetry => 'Újra';

  @override
  String get instanceCompatibilityUpdateApp => 'Alkalmazás frissítése';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'A frissítésekért nézd meg az állapotoldalt.';

  @override
  String get instanceCompatibilityStatusPageLink => 'állapotoldal';

  @override
  String get recentInstances => 'Legutóbbi instanciák';

  @override
  String removeRecentInstance(String domain) {
    return '$domain eltávolítása a legutóbbi instanciák közül';
  }

  @override
  String get instanceSheetTitle => 'Csatlakozás instanchoz';

  @override
  String get changeInstance => 'Váltás';

  @override
  String get instanceConnectionRequired =>
      'Csatlakozz az instanchoz a bejelentkezéshez';

  @override
  String get guildNavbarDirectMessages => 'Közvetlen üzenetek';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Közösségek felfedezése';

  @override
  String get discoveryExplore => 'Felfedezés';

  @override
  String get discoveryExplorePublicCommunities =>
      'Nyilvános közösségek felfedezése';

  @override
  String get discoveryListingSubheading =>
      'Szeretnéd, hogy a közösséged itt szerepeljen? Jelentkezz, ha megfelelsz a követelményeknek a közösséged beállításaiban > Felfedezés.';

  @override
  String get discoverySearchCommunities => 'Közösségek keresése';

  @override
  String get discoveryFilterByLanguage => 'Szűrés nyelv szerint';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Összes nyelv';

  @override
  String get discoveryAllCategories => 'Összes';

  @override
  String get discoveryCategoryGaming => 'Játék';

  @override
  String get discoveryCategoryMusic => 'Zene';

  @override
  String get discoveryCategoryEntertainment => 'Szórakozás';

  @override
  String get discoveryCategoryEducation => 'Oktatás';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Tudomány és technológia';

  @override
  String get discoveryCategoryContentCreator => 'Tartalomkészítő';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime és manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmek és TV';

  @override
  String get discoveryCategoryOther => 'Egyéb';

  @override
  String get discoveryNoCommunitiesMatch => 'Nincs egyező közösség.';

  @override
  String get discoveryJoinCommunity => 'Csatlakozás a közösséghez';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Csatlakoztál';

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
      other: '$countString tag',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Nincs leírás.';

  @override
  String get discoveryCommunities => 'Közösségek';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nem sikerült csatlakozni ehhez a közösséghez';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Hiba történt. Próbáld újra egy kis idő múlva.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ez a közösség megtelt';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ez a közösség elérte a taglétszám-korlátját, így most nem tudsz csatlakozni.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Elérted a közösségek számának korlátját';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'A maximális számú közösségben vagy. Hagyj el egyet, és próbáld újra.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Nem csatlakozhatsz ehhez a közösséghez';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Ki lettél tiltva ebből a közösségből.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ez a közösség már nem elérhető';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Lehet, hogy már nem szerepel a Felfedezésben, vagy letiltotta az új csatlakozásokat. Frissítsd az oldalt, és többé nem fogod látni.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Túl gyors vagy';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Kérjük, várj egy pillanatot, majd próbáld újra.';

  @override
  String get guildNavbarAddCommunity => 'Közösség hozzáadása';

  @override
  String get guildNavbarHelp => 'Súgó';

  @override
  String get scrollIndicatorNew => 'Új';

  @override
  String get scrollIndicatorNewMessages => 'Új üzenetek';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName összecsukása';
  }

  @override
  String get guildNavbarGuildSelected => 'kiválasztva';

  @override
  String get guildNavbarGuildUnread => 'olvasatlan';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count említés',
      one: '1 említés',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'némítva';

  @override
  String get authShowPassword => 'Jelszó megjelenítése';

  @override
  String get authHidePassword => 'Jelszó elrejtése';

  @override
  String get authCheckStillWorking => 'Még dolgozunk rajta…';

  @override
  String get authVerificationFailed =>
      'Nem sikerült befejezni az ellenőrzést. Próbáld újra.';

  @override
  String get chatLoadingMessages => 'Üzenetek betöltése';

  @override
  String get friendsMessageFriend => 'Üzenet küldése';

  @override
  String get friendsFriendActions => 'Barát műveletek';

  @override
  String get friendsAcceptRequest => 'Ismerősjelölés elfogadása';

  @override
  String get friendsDeclineRequest => 'Meghívás elutasítása';

  @override
  String get friendsCancelRequest => 'Ismerősjelölés visszavonása';

  @override
  String get friendsOpenInbox => 'Beérkezett üzenetek';

  @override
  String get friendsPageTitle => 'Ismerőseim';

  @override
  String get friendsActiveNowTitle => 'Most aktívak';

  @override
  String get friendsActiveNowEmptyTitle => 'Most csend van...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Amikor az ismerősök aktívak a hangcsatornákon, a tevékenységük itt fog megjelenni.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Összes';

  @override
  String get friendsTabPending => 'Függőben';

  @override
  String get friendsTabBlocked => 'Letiltva';

  @override
  String get friendsSearchOnline => 'Online ismerősök keresése';

  @override
  String get friendsSearchAll => 'Ismerősök keresése';

  @override
  String get friendsSearchPending => 'Függőben lévő ismerősjelölések keresése';

  @override
  String get friendsSearchBlocked => 'Letiltott felhasználók keresése';

  @override
  String get friendsEmptySearchTitle => 'Nincs a keresésnek megfelelő ismerős';

  @override
  String get friendsEmptySearchBody =>
      'Próbálj meg egy másik nevet, vagy ellenőrizd a helyesírást.';

  @override
  String get friendsEmptyOnlineTitle => 'Nincs online ismerős';

  @override
  String get friendsEmptyOnlineBody =>
      'Amikor online lesznek, itt fognak megjelenni.';

  @override
  String get friendsEmptyAllTitle => 'Még nincsenek ismerőseid';

  @override
  String get friendsEmptyAllBody =>
      'Ahová tartunk, ott több ismerősre lesz szükségünk.';

  @override
  String get friendsEmptyPendingTitle =>
      'Nincsenek függőben lévő ismerősjelölések';

  @override
  String get friendsEmptyPendingBody =>
      'A függőben lévő ismerősjelölések itt jelennek meg.';

  @override
  String get friendsEmptyBlockedBody => 'Még senkit sem tiltottál le.';

  @override
  String get friendsOutgoingStatus => 'Kimenő ismerősjelölés';

  @override
  String get friendsBlockedStatus => 'Letiltva';

  @override
  String get profileRemoveFriend => 'Eltávolítás az ismerősök közül';

  @override
  String get profileUnblockUser => 'Felhasználó letiltásának feloldása';

  @override
  String get profileAcceptFriendRequest => 'Ismerősjelölés elfogadása';

  @override
  String get profileCancelFriendRequest => 'Ismerősjelölés visszavonása';

  @override
  String get profileSendFriendRequest => 'Ismerős hozzáadása';

  @override
  String get accountOverflowMenu => 'Fiókbeállítások';

  @override
  String get navHome => 'Kezdőlap';

  @override
  String get navNotifications => 'Értesítések';

  @override
  String get navYou => 'Te';

  @override
  String get guildFolderSettingsTitle => 'Mappa beállításai';

  @override
  String get guildFolderNameLabel => 'Mappanév';

  @override
  String get guildFolderColorLabel => 'Mappa színe';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Ikon megjelenítése összecsukott állapotban';

  @override
  String get guildFolderIconLabel => 'Mappa ikonja';

  @override
  String get guildFolderDelete => 'Mappa törlése';

  @override
  String get guildFolderIconFolder => 'Mappa';

  @override
  String get guildFolderIconStar => 'Csillag';

  @override
  String get guildFolderIconHeart => 'Szív';

  @override
  String get guildFolderIconBookmark => 'Könyvjelző';

  @override
  String get guildFolderIconGameController => 'Játékvezérlő';

  @override
  String get guildFolderIconShield => 'Pajzs';

  @override
  String get guildFolderIconMusicNote => 'Zenei hangjegy';

  @override
  String get guildFolderMarkAsRead => 'Mappa megjelölése olvasottként';

  @override
  String get guildBulkMuteCommunities => 'Közösségek némítása';

  @override
  String get guildBulkUnmuteCommunities => 'Közösségek némításának feloldása';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Közösségi értesítési beállítások';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Közösségi adatvédelmi beállítások';

  @override
  String get guildBulkAllowEveryoneAndHere =>
      'Engedélyezze az @everyone és az @here használatát';

  @override
  String get guildBulkAllowRoleMentions => 'Szerepkör-említések engedélyezése';

  @override
  String get guildBulkEnableMobilePush => 'Mobilértesítések engedélyezése';

  @override
  String get guildBulkDisableMobilePush => 'Mobilértesítések kikapcsolása';

  @override
  String get guildBulkAllowDirectMessages => 'Közvetlen üzenetek engedélyezése';

  @override
  String get guildBulkBlockDirectMessages => 'Közvetlen üzenetek letiltása';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Botok közvetlen üzeneteinek engedélyezése';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Botok közvetlen üzeneteinek letiltása';

  @override
  String get guildNavbarGroupDm => 'Csoportos beszélgetés';

  @override
  String get guildNavbarCreateChannel => 'Csatorna létrehozása';

  @override
  String get guildNavbarChannelType => 'Csatornatípus';

  @override
  String get guildNavbarTextChannel => 'Szöveges csatorna';

  @override
  String get guildNavbarTextChannelDescription =>
      'Üzenetek, képek, GIF-ek és emojik küldése';

  @override
  String get guildNavbarVoiceChannel => 'Hangcsatorna';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Lógj együtt hanggal, videóval és képernyőmegosztással';

  @override
  String get guildNavbarLinkChannel => 'Hivatkozás csatorna';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Gyors hozzáférés egy külső webhelyhez vagy erőforráshoz';

  @override
  String get guildNavbarNameLabel => 'Név';

  @override
  String get guildNavbarNewChannelHint => 'uj-csatorna';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://pelda.hu';

  @override
  String get guildNavbarChannelTypeSelection => 'Csatornatípus kiválasztása';

  @override
  String get guildNavbarPrivateChannel => 'Privát csatorna';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Csak a kiválasztott tagok és szerepkörök láthatják ezt a csatornát.';

  @override
  String get guildNavbarAddMembersOrRoles =>
      'Tagok vagy szerepkörök hozzáadása';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Tagok vagy szerepkörök keresése';

  @override
  String get guildNavbarCreateCategory => 'Kategória létrehozása';

  @override
  String get guildNavbarNewCategoryHint => 'Új kategória';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Hívj meg barátokat ide: $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'A címzetteket ide irányítjuk: #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Ismerősök keresése';

  @override
  String get guildNavbarNoFriendsYet => 'Még nincsenek ismerőseid';

  @override
  String get guildNavbarNoResults => 'Nincs találat';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Vagy küldj meghívó linket egy barátnak:';

  @override
  String get guildNavbarInviteLink => 'Meghívólink';

  @override
  String get guildNavbarCopy => 'Másolás';

  @override
  String get guildNavbarCopied => 'Kimásolva!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'A meghívó linked 7 nap múlva lejár.';

  @override
  String get guildNavbarInviteNeverExpires => 'Ez a meghívólink sosem jár le.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'A meghívó linked ennyi idő múlva jár le: $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Meghívólink szerkesztése';

  @override
  String get guildNavbarInviteLinkSettings => 'Meghívólink beállításai';

  @override
  String get guildNavbarExpireAfter => 'Lejárati idő';

  @override
  String get guildNavbarMaxUses => 'Felhasználások maximális száma';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Ideiglenes tagság megadása';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'A tagokat eltávolítjuk, amikor offline állapotba kerülnek, hacsak nincs hozzárendelve szerepkör';

  @override
  String get guildNavbarCreateNewLink => 'Új hivatkozás létrehozása';

  @override
  String get guildNavbarSent => 'Elküldve';

  @override
  String get guildNavbarInvite => 'Meghívás';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Közösség elhagyása';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Biztosan el akarod hagyni ezt a közösséget? Többé nem láthatsz üzeneteket.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Közösség elhagyása';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Törlöd az üzeneteidet ebből a közösségből?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Véglegesen töröl minden itt, minden csatornában küldött üzenetedet. Nem vonható vissza.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Üzeneteim törlése';

  @override
  String get guildNavbarDeletedYourMessages => 'Törölte az üzeneteidet';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nem sikerült törölni az üzeneteket';

  @override
  String get guildNavbarRemoveOverride => 'Egyéni beállítás eltávolítása';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Némítva eddig: $formattedDate';
  }

  @override
  String get channelMutedHint => 'Némítva';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Csak a $productName személyzetének hozzáférhető';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'A meghívók jelenleg szünetelnek ebben a közösségben';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Meghívók szüneteltetve feltételezett összehangolt támadás után';

  @override
  String get guildNavbarDurationNever => 'soha';

  @override
  String get guildNavbarDuration30Minutes => '30 perc';

  @override
  String get guildNavbarDuration1Hour => '1 óra';

  @override
  String get guildNavbarDuration6Hours => '6 óra';

  @override
  String get guildNavbarDuration12Hours => '12 óra';

  @override
  String get guildNavbarDuration1Day => '1 nap';

  @override
  String get guildNavbarDuration7Days => '7 nap';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count másodperc';
  }

  @override
  String get guildNavbarNever => 'Soha';

  @override
  String get guildNavbarNoLimit => 'Nincs korlát';

  @override
  String get guildNavbarOneUse => '1 használat';

  @override
  String guildNavbarUses(int count) {
    return '$count használat';
  }

  @override
  String get guildMenuMarkAsRead => 'Megjelölés olvasottként';

  @override
  String get guildMenuInviteMembers => 'Tagok meghívása';

  @override
  String get guildMenuCommunitySettings => 'Közösségi beállítások';

  @override
  String get guildMenuEditCommunityProfile => 'Közösségi profil szerkesztése';

  @override
  String get guildMenuUnmuteCommunity => 'Közösség némításának feloldása';

  @override
  String get guildMenuMuteCommunity => 'Közösség némítása';

  @override
  String get guildMenuHideMutedChannels => 'Némított csatornák elrejtése';

  @override
  String get guildMenuDebugCommunity => 'Közösség hibakeresése';

  @override
  String get guildMenuCopyCommunityId => 'Közösségi azonosító másolása';

  @override
  String get guildMenuReportCommunity => 'Közösség bejelentése';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTime-ig';
  }

  @override
  String get guildMenuSettingsGeneral => 'Általános';

  @override
  String get guildMenuSettingsRoles => 'Szerepkörök és engedélyek';

  @override
  String get guildMenuSettingsEmoji => 'Emojik';

  @override
  String get guildMenuSettingsStickers => 'Matricák';

  @override
  String get guildMenuSettingsSafetyModeration => 'Biztonság és moderálás';

  @override
  String get guildMenuSettingsActivityLog => 'Tevékenységnapló';

  @override
  String get guildMenuSettingsWebhooks => 'Webhookok';

  @override
  String get guildMenuSettingsDiscovery => 'Felfedezés';

  @override
  String get guildMenuSettingsMembers => 'Tagok';

  @override
  String get guildMenuSettingsInviteLinks => 'Meghívók';

  @override
  String get guildMenuSettingsBans => 'Kitiltások';

  @override
  String get guildMenuSettingsChannels => 'Csatornák';

  @override
  String get guildSettingsNoPermission =>
      'Nincs engedélyed megtekinteni ezt a beállítások lapot.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikon';

  @override
  String get guildSettingsOverviewBannerTitle => 'Borítókép';

  @override
  String get guildSettingsOverviewNameTitle => 'Név';

  @override
  String get guildSettingsOverviewNameHint => 'Szuper közösségem';

  @override
  String get guildSettingsCreateRole => 'Szerepkör létrehozása';

  @override
  String get guildSettingsRolesListTitle => 'Szerepkörök';

  @override
  String get guildSettingsRolesNewRole => 'Új szerepkör';

  @override
  String get guildSettingsRolesDeleteRole => 'Szerepkör törlése';

  @override
  String get guildSettingsRolesBackToRoles => 'Vissza a szerepkörökhöz';

  @override
  String get guildSettingsBackToSettings => 'Vissza a beállításokhoz';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Szerkesztés: „$name”';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Szerepkör-beállítások és jogosultságok megadása';

  @override
  String get guildSettingsRolesDisplaySection => 'Megjelenítés';

  @override
  String get guildSettingsRolesRoleName => 'Szerepkör neve';

  @override
  String get guildSettingsRolesRoleColor => 'Szerepkör színe';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Írj be egy színt (hex, rgb(), hsl() vagy név) vagy használd a színválasztót.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Szerepkör külön megjelenítése';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Az ezzel a szerepkörrel rendelkező tagokat külön szakaszban jeleníti meg a taglistában.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Említések engedélyezése ehhez a szerepkörhöz';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'A(z) „$permission” engedéllyel rendelkező tagok mindig megemlíthetnek szerepköröket, függetlenül ettől a beállítástól.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Szerepkör ikonja';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Tölts fel egy képet, vagy válassz egy emojit. A tagoknál a legmagasabb olyan szerepkörük ikonja látszik, amelynek van ikonja.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Legalább $minimumSize, legfeljebb $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Szerepkör ikonjának feltöltése';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'A szerepkör jelenlegi ikonja, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'A szerepkör jelenlegi ikonja, feltöltött kép';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji kiválasztása';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Kép feltöltése';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Ikon eltávolítása';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Az animált ikonok nem támogatottak. Használj statikus képet.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ez a fájltípus nem támogatott. Támogatott típusok: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Ezt a képet nem sikerült betölteni. Próbálj meg egy másikat.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Így jelennek meg az üzenetek';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Szerepkör ikonja, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Szerepkör ikonjának körbevágása';

  @override
  String get roleIconCropSave => 'Ikon mentése';

  @override
  String get roleIconCropSkip => 'Körbevágás kihagyása';

  @override
  String get roleIconCropFailed =>
      'Nem sikerült körbevágni az ikont. Próbáld újra.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Húzd a szerepkör ikonját az áthelyezéshez, és használd a görgőt vagy a csippentést a nagyításhoz. Az ajánlott minimális méret $minimumWidth×$minimumHeight képpont.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Ezzel a gombbal gyorsan törölheted az összes jogosultságot.';

  @override
  String get guildSettingsRolesClearPermissions => 'Jogosultságok törlése';

  @override
  String get guildSettingsRolesPermissionsSection => 'Jogosultságok';

  @override
  String get guildSettingsRolesSearchPermissions => 'Jogosultságok keresése';

  @override
  String get guildSettingsRolesDenseLayout => 'Sűrű elrendezés';

  @override
  String get guildSettingsRolesComfyLayout => 'Kényelmes elrendezés';

  @override
  String get guildSettingsRolesSingleColumn => 'Egy oszlop';

  @override
  String get guildSettingsRolesTwoColumns => 'Két oszlop';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Nem található jogosultság';

  @override
  String get guildSettingsRolesHoistOrder =>
      'Külön megjelenített szerepkörök sorrendje';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Alaphelyzetbe állítás';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Húzd a szerepköröket a taglistában megjelenő sorrendjük beállításához.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Nincsenek külön megjelenített szerepkörök. Kapcsold be egy szerepkörnél a „Szerepkör külön megjelenítése” beállítást, hogy itt megjelenjen.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Ehhez a engedélyek szerkesztéséhez a(z) „$permission” engedélyre van szükséged';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Nem szerkeszthetsz a legmagasabb szerepköröddel azonos vagy annál magasabb szintű szerepkört';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Nem adhatsz meg olyan jogosultságot, amellyel te sem rendelkezel';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Nem távolíthatod el ezt az engedélyt, mert akkor magadtól is elvennéd';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Szerepkörök sikeresen frissítve';

  @override
  String get guildSettingsRolesCreatedSuccess =>
      'Szerepkör sikeresen létrehozva';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Szerepkör sikeresen törölve';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'A külön megjelenített szerepkörök sorrendje visszaállítva az alapértelmezettre';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Szerepkör neve kötelező';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Adj nevet a szerepkörnek mentés előtt.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Nem sikerült létrehozni a szerepkört';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nem sikerült frissíteni a szerepköröket';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Nem sikerült törölni a szerepkört';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name” nem törölhető. Próbáld újra.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nem sikerült visszaállítani a külön megjelenített szerepkörök sorrendjét';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Próbáld újra egy kis idő múlva.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Biztosan törölni szeretnéd a(z) $name szerepkört? Az ezzel a szerepkörrel rendelkező tagok elveszítik azt.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Egész közösség';

  @override
  String get permissionCategoryMessagesMedia => 'Üzenetek és média';

  @override
  String get permissionCategoryModeration => 'Moderálás';

  @override
  String get permissionCategoryChannelAccess => 'Csatorna-hozzáférés';

  @override
  String get permissionCategoryChannelManagement => 'Csatornakezelés';

  @override
  String get permissionCategoryAudioVideo => 'Hang és videó';

  @override
  String get permissionAdministrator => 'Rendszergazda';

  @override
  String get permissionAdministratorDescription =>
      'Minden jogosultságot megad, és megkerüli a csatornakorlátozásokat. Különösen érzékeny jogosultság.';

  @override
  String get permissionViewActivityLog => 'Tevékenységnapló megtekintése';

  @override
  String get permissionViewActivityLogDescription =>
      'A közösség módosításait és moderálási műveleteit rögzítő tevékenységnapló megtekintése.';

  @override
  String get permissionManageCommunity => 'Közösség kezelése';

  @override
  String get permissionManageCommunityDescription =>
      'Globális beállítások szerkesztése, például név, leírás és ikon.';

  @override
  String get permissionManageRoles => 'Szerepkörök kezelése';

  @override
  String get permissionManageRolesDescription =>
      'A legmagasabb szerepkörödnél alacsonyabb szerepkörök létrehozása, szerkesztése vagy törlése. Az egyéni csatornajogosultságok szerkesztését is lehetővé teszi.';

  @override
  String get permissionManageChannels => 'Csatornák kezelése';

  @override
  String get permissionManageChannel => 'Csatorna kezelése';

  @override
  String get permissionManageChannelDescription =>
      'A csatorna átnevezése és beállításainak szerkesztése.';

  @override
  String get permissionManagePermissions => 'Jogosultságok kezelése';

  @override
  String get permissionManagePermissionsDescription =>
      'Szerepkörök és tagok egyéni jogosultságainak szerkesztése ebben a csatornában.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Webhookok létrehozása, szerkesztése vagy törlése ehhez a csatornához.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'A csatorna taglistájának megtekintése.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'A csatorna meghívólinkjeinek kezelése.';

  @override
  String get permissionOverwriteDeny => 'Elutasítás';

  @override
  String get permissionOverwriteInherit => 'Semleges (örökölt)';

  @override
  String get permissionOverwriteAllow => 'Engedélyezés';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Ezekkel a gombokkal gyorsan beállíthatod az összes jogosultságot.';

  @override
  String get permissionManageChannelsDescription =>
      'Csatornák és kategóriák létrehozása, szerkesztése vagy törlése.';

  @override
  String get permissionKickMembers => 'Tagok kirúgása';

  @override
  String get permissionBanMembers => 'Tagok kitiltása';

  @override
  String get permissionCreateInviteLinks => 'Meghívólinkek létrehozása';

  @override
  String get permissionChangeOwnNickname => 'Saját becenév módosítása';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Szerkeszd a saját beceneved.';

  @override
  String get permissionManageNicknames => 'Becenevek kezelése';

  @override
  String get permissionManageNicknamesDescription =>
      'Más tagok becenevének módosítása.';

  @override
  String get permissionCreateEmojiStickers => 'Emojik és matricák létrehozása';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Új emojik és matricák feltöltése, valamint saját alkotások kezelése.';

  @override
  String get permissionManageEmojiStickers => 'Emojik és matricák kezelése';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Más tagok által létrehozott emojik és matricák szerkesztése vagy törlése.';

  @override
  String get permissionManageWebhooks => 'Webhookok kezelése';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhookok létrehozása, szerkesztése vagy törlése.';

  @override
  String get permissionSendMessages => 'Üzenetek küldése';

  @override
  String get permissionSendTtsMessages => 'TTS-üzenetek küldése';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Szöveges üzenetek küldése szövegből beszéddé alakítással.';

  @override
  String get permissionManageMessages => 'Üzenetek kezelése';

  @override
  String get permissionManageMessagesDescription =>
      'Más tagok üzeneteinek törlése. A rögzítés külön szabályozható.';

  @override
  String get permissionPinMessages => 'Üzenetek rögzítése';

  @override
  String get permissionEmbedLinks => 'Hivatkozások beágyazása';

  @override
  String get permissionAttachFiles => 'Fájlok csatolása';

  @override
  String get permissionMentionEveryone =>
      'Használj @everyone/@here és @szerepkör';

  @override
  String get permissionMentionEveryoneDescription =>
      'Mindenki vagy bármelyik szerepkör megemlítése (akkor is, ha a szerepkör nincs beállítva megemlíthetőként).';

  @override
  String get permissionUseExternalEmoji => 'Külső emojik használata';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Más közösségek emojijainak használata.';

  @override
  String get permissionUseExternalStickers => 'Külső matricák használata';

  @override
  String get permissionAddReactions => 'Reakciók hozzáadása';

  @override
  String get permissionAddReactionsDescription =>
      'Új reakciók hozzáadása az üzenetekhez.';

  @override
  String get permissionBypassSlowmode => 'Lassú mód megkerülése';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Csatornánkénti üzenetküldési korlátok figyelmen kívül hagyása.';

  @override
  String get permissionTimeOutMembers => 'Tagok ideiglenes korlátozása';

  @override
  String get permissionTimeOutMembersDescription =>
      'Megakadályozza, hogy a tagok üzeneteket küldjenek, reakciókat használjanak és hanghívásokhoz csatlakozzanak egy bizonyos ideig.';

  @override
  String get permissionViewChannel => 'Csatorna megtekintése';

  @override
  String get permissionViewChannelMembers => 'Csatornatagok megtekintése';

  @override
  String get permissionViewChannelMembersDescription =>
      'A közösség csatornáihoz tartozó taglisták megtekintése.';

  @override
  String get permissionConnect => 'Csatlakozás';

  @override
  String get permissionSpeak => 'Beszéd';

  @override
  String get permissionStreamVideo => 'Videó streamelése';

  @override
  String get permissionUseVoiceActivity => 'Beszédérzékelés használata';

  @override
  String get permissionUseVoiceActivityDescription =>
      'E jogosultság nélkül adásgombot kell használni.';

  @override
  String get permissionPrioritySpeaker => 'Elsőbbségi beszélő';

  @override
  String get permissionMuteMembers => 'Tagok mikrofonjának némítása';

  @override
  String get permissionDeafenMembers => 'Hang kikapcsolása a tagoknál';

  @override
  String get permissionMoveMembers => 'Tagok áthelyezése';

  @override
  String get permissionMoveMembersDescription =>
      'Húzd át a tagokat az általuk elérhető csatornák között.';

  @override
  String get permissionSetVoiceRegion => 'Hangrégió beállítása';

  @override
  String get permissionManageThreads => 'Szálak kezelése';

  @override
  String get permissionManageThreadsDescription =>
      'Szálak átnevezése, archiválása, zárolása és törlése, lassú módjuk beállítása, valamint a privát szálak megtekintése.';

  @override
  String get permissionCreatePublicThreads => 'Nyilvános szálak létrehozása';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Olyan szálak indítása, amelyeket mindenki láthat, aki látja a csatornát.';

  @override
  String get permissionCreatePrivateThreads => 'Privát szálak létrehozása';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Csak meghívással elérhető szálak indítása.';

  @override
  String get permissionSendMessagesInThreads => 'Üzenetek küldése szálakban';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Üzenetek küldése szálakban és fórumbejegyzésekben.';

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
  String get threadErrorArchived => 'Ez a szál archiválva van.';

  @override
  String get threadErrorLocked =>
      'Ez a szál zárolva van. Csak a moderátorok írhatnak bele vagy nyithatják meg újra.';

  @override
  String get threadErrorAlreadyCreated =>
      'Ehhez az üzenethez már létezik szál.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ez a közösség elérte az aktív szálak maximális számát.';

  @override
  String get threadErrorMaxMembers =>
      'Ez a szál elérte a tagok maximális számát.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Ebben a fórumban csak egy bejegyzés rögzíthető.';

  @override
  String get threadErrorMaxForumTags =>
      'Egy fórumnak legfeljebb 20 címkéje lehet.';

  @override
  String get threadErrorTagNamesUnique =>
      'A címkék nevének egyedinek kell lennie.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Mielőtt kötelezővé teszed a címkéket, adj hozzá egy olyan címkét, amelyet mindenki használhat.';

  @override
  String get threadErrorTagRequired =>
      'Válassz legalább egy címkét ehhez a bejegyzéshez.';

  @override
  String get threadErrorUnknownTag =>
      'Az egyik kiválasztott címke már nem létezik.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Ezek az értesítési beállítások nem érvényesek egy szálhoz.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'A bejegyzések indexelése még folyamatban van. Próbáld újra egy kicsit később.';

  @override
  String get threadErrorInvalidChannelType =>
      'Ez a művelet nem érhető el ebben a csatornában.';

  @override
  String get threadCreate => 'Szál létrehozása';

  @override
  String get threadName => 'Szál neve';

  @override
  String get threadNameRequired => 'Adj nevet a szálnak.';

  @override
  String get threadNewThreadPlaceholder => 'Új szál';

  @override
  String get threadPrivate => 'Privát szál';

  @override
  String get threadPrivateDescription =>
      'Ezt a szálat csak a meghívott személyek és a moderátorok láthatják.';

  @override
  String get threadStarterMessage => 'Üzenet';

  @override
  String get threadStarterMessagePlaceholder =>
      'Írj egy üzenetet a beszélgetés elindításához!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds másodperc múlva indíthatsz újabb szálat.',
      one: '1 másodperc múlva indíthatsz újabb szálat.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nem sikerült elindítani a szálat: $detail';
  }

  @override
  String get threadBrowserTitle => 'Szálak';

  @override
  String get threadBrowserActive => 'Aktív';

  @override
  String get threadBrowserArchived => 'Zárt';

  @override
  String get threadBrowserJoined => 'Csatlakozott';

  @override
  String get threadBrowserOtherActive => 'Egyéb aktív szálak';

  @override
  String get threadBrowserPublic => 'Nyilvános szálak';

  @override
  String get threadBrowserPrivate => 'Privát szálak';

  @override
  String get threadBrowserEmpty =>
      'Nincsenek szálak. Egy szállal, azaz ideiglenes szöveges csatornával egy beszélgetésre koncentrálhatsz.';

  @override
  String get threadBrowserArchivedEmpty => 'Nincsenek lezárt szálak.';

  @override
  String get threadBrowserLoadMore => 'Továbbiak betöltése';

  @override
  String get threadBrowserSearch => 'Szálak keresése';

  @override
  String get threadBrowserSearchEmpty => 'Nincs egyező szál';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Próbálj ki egy másik nevet, vagy nézd meg a másik lapot.';

  @override
  String get threadBrowserSearchFailed =>
      'Nem sikerült a szálak keresése. Próbáld meg később.';

  @override
  String get threadBrowserSearchIndexing =>
      'A keresés még előkészítés alatt áll ebben a közösségben. Hamarosan újra próbálkozunk…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet',
      one: '1 üzenet',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Néhány említett szerepkör nem lett hozzáadva ehhez a szálhoz.';

  @override
  String get threadMembers => 'Szál tagjai';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Még senki sem csatlakozott ehhez a szálhoz.';

  @override
  String threadRemoveMember(String name) {
    return '$name eltávolítása a szálból';
  }

  @override
  String get threadJoin => 'Csatlakozás a szálhoz';

  @override
  String get threadLeave => 'Kilépés a szálból';

  @override
  String get threadJoinNotice =>
      'Csatlakozz ehhez a szálhoz, hogy követhesd a csatornalistádban, és értesítéseket kapj.';

  @override
  String get threadArchivedNotice =>
      'Ez a szál le van zárva. Üzenet küldésével újra megnyílik.';

  @override
  String get threadLockedNotice =>
      'Ez a szál zárolva van. Csak a moderátorok küldhetnek üzeneteket.';

  @override
  String get threadArchive => 'Szál lezárása';

  @override
  String get threadUnarchive => 'Szál újranyitása';

  @override
  String get threadLock => 'Szál zárolása';

  @override
  String get threadUnlock => 'Szál zárolásának feloldása';

  @override
  String get threadDelete => 'Szál törlése';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Biztosan törölni szeretnéd a(z) $threadName szálat? Ez nem vonható vissza.';
  }

  @override
  String get threadDeleted => 'Szál törölve';

  @override
  String get threadMarkAsRead => 'Megjelölés olvasottként';

  @override
  String get threadMute => 'Szál némítása';

  @override
  String get threadUnmute => 'Szál némításának feloldása';

  @override
  String get threadMuted => 'Szál némítva';

  @override
  String get threadUnmuted => 'Szál némítása feloldva';

  @override
  String get threadNotificationSettings => 'Értesítési beállítások';

  @override
  String get threadNotificationParentDefault =>
      'A csatorna alapértelmezésének használata';

  @override
  String get threadCopyLink => 'Link másolása';

  @override
  String get threadCopyId => 'Szálazonosító másolása';

  @override
  String get threadMoreOptions => 'További lehetőségek';

  @override
  String get threadSettings => 'Szál beállításai';

  @override
  String get threadSettingsSaved => 'Szálbeállítások mentve';

  @override
  String get threadAutoArchive => 'Elrejtés inaktivitás után';

  @override
  String get threadAutoArchiveDescription =>
      'A szál ennyi idő inaktivitás után eltűnik a csatornalistából.';

  @override
  String get threadDefaultAutoArchive =>
      'Alapértelmezett elrejtés inaktivitás után';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Az új szálak ennyi idő inaktivitás után eltűnnek a csatornalistából.';

  @override
  String get threadDefaultSlowmode => 'Alapértelmezett lassú mód a szálakhoz';

  @override
  String get threadAutoArchiveOneHour => '1 óra';

  @override
  String get threadAutoArchiveOneDay => '24 óra';

  @override
  String get threadAutoArchiveThreeDays => '3 nap';

  @override
  String get threadAutoArchiveOneWeek => '1 hét';

  @override
  String get threadInvitable => 'Mindenki meghívhat';

  @override
  String get threadInvitableDescription =>
      'A privát szál tagjai más személyeket is hozzáadhatnak.';

  @override
  String threadStartedBy(String name) {
    return 'Indította: $name';
  }

  @override
  String get threadStarterDeleted => 'Az eredeti üzenetet törölték.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username szálat indított: $threadLink. Lásd: $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'az összes szál';

  @override
  String get systemThreadCreatedThreadFallback => 'egy szál';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username szálat indított.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Még nincsenek egyéni hangulatjelek.';

  @override
  String get guildSettingsStickersEmpty => 'Még nincsenek egyéni matricák.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Tagellenőrzés';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Válaszd ki, hogy a tagoknak mivel kell rendelkezniük, mielőtt bejegyzéseket tehetnek közzé vagy közvetlen üzenetet küldhetnek a közösség tagjainak.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'A szerepkörrel rendelkező tagok megkerülhetik ezeket az ellenőrzéseket. Nyilvános terek esetén javasoljuk az ellenőrzés engedélyezését.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'A Felfedezésben szereplő közösségeknek legalább e-mail-cím-megerősítést kell megkövetelniük. Amíg a közösséged szerepel a Felfedezésben, nem választhatod a „Nincs” lehetőséget.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Felnőtt tartalom és tartalmi figyelmeztetések';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfiguráld a felnőtt tartalom címkézését és az opcionális figyelmeztetéseket a tagok számára.';

  @override
  String get guildSettingsModerationMatureToggle => 'Felnőtt tartalom';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Jelöld meg ezt a közösséget felnőtt tartalommal.';

  @override
  String get guildSettingsVerificationNone => 'Nincs';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Nincs szükség ellenőrzésre.';

  @override
  String get guildSettingsVerificationLow => 'Alacsony';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Megerősített e-mail-cím szükséges.';

  @override
  String get guildSettingsVerificationMedium => 'Közepes';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Ellenőrzött e-mail címet és legalább 5 perces fiókot igényel.';

  @override
  String get guildSettingsVerificationHigh => 'Magas';

  @override
  String get guildSettingsVerificationHighDescription =>
      'A közepes szint minden feltételét megköveteli, továbbá legalább 10 perces közösségi tagságot.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Kövesd nyomon a moderátori műveleteket a közösségben.';

  @override
  String get guildSettingsAuditLogEmpty => 'Még nincsenek naplók';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Itt jelennek meg a moderálási műveletek és a közösségi változások.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Minden felhasználó';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Minden művelet';

  @override
  String get guildSettingsAuditLogNoReason => 'Nem adott meg okot.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Ismeretlen felhasználó';

  @override
  String get guildSettingsAuditLogReason => 'Ok (indoklás)';

  @override
  String get guildSettingsAuditLogSomeone => 'valaki';

  @override
  String get guildSettingsAuditLogSomething => 'valami';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'ismeretlen entitás';

  @override
  String get guildSettingsAuditLogNothing => 'semmi';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Ismeretlen célpont';

  @override
  String get auditLogActionGuildUpdate => 'Közösség frissítve';

  @override
  String get auditLogActionChannelCreate => 'Csatorna létrehozva';

  @override
  String get auditLogActionChannelUpdate => 'A csatorna frissítve';

  @override
  String get auditLogActionChannelDelete => 'Csatorna törölve';

  @override
  String get auditLogActionThreadCreate => 'Szál létrehozva';

  @override
  String get auditLogActionThreadUpdate => 'Szál frissítve';

  @override
  String get auditLogActionThreadDelete => 'Szál törölve';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Csatorna felülírás hozzáadva';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Csatorna felülírás frissítve';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Csatorna felülírás eltávolítva';

  @override
  String get auditLogActionMemberKick => 'Tag kirúgva';

  @override
  String get auditLogActionMemberPrune => 'Tagok törölve';

  @override
  String get auditLogActionMemberBanAdd => 'Tag kitiltva';

  @override
  String get auditLogActionMemberBanRemove => 'Tag kitiltása feloldva';

  @override
  String get auditLogActionMemberUpdate => 'Tag frissítve';

  @override
  String get auditLogActionMemberRoleUpdate => 'Tag szerepkörei frissítve';

  @override
  String get auditLogActionMemberMove => 'Tag áthelyezve';

  @override
  String get auditLogActionMemberDisconnect => 'Tag leválasztva';

  @override
  String get auditLogActionBotAdd => 'Bot hozzáadva';

  @override
  String get auditLogActionRoleCreate => 'Szerepkör létrehozva';

  @override
  String get auditLogActionRoleUpdate => 'Szerepkör frissítve';

  @override
  String get auditLogActionRoleDelete => 'Szerepkör törölve';

  @override
  String get auditLogActionInviteCreate => 'Meghívó létrehozva';

  @override
  String get auditLogActionInviteUpdate => 'Meghívó frissítve';

  @override
  String get auditLogActionInviteDelete => 'Meghívó törölve';

  @override
  String get auditLogActionWebhookCreate => 'Webhook létrehozva';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook frissítve';

  @override
  String get auditLogActionWebhookDelete => 'Webhook törölve';

  @override
  String get auditLogActionEmojiCreate => 'Emoji létrehozva';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji frissítve';

  @override
  String get auditLogActionEmojiDelete => 'Emoji törölve';

  @override
  String get auditLogActionStickerCreate => 'Matrica létrehozva';

  @override
  String get auditLogActionStickerUpdate => 'Matrica frissítve';

  @override
  String get auditLogActionStickerDelete => 'Matrica törölve';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Üzenet törölve';

  @override
  String get auditLogActionMessageBulkDelete => 'Üzenetek törölve';

  @override
  String get auditLogActionMessagePin => 'Üzenet rögzítve';

  @override
  String get auditLogActionMessageUnpin => 'Üzenet rögzítése feloldva';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor frissítette a közösség beállításait.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor létrehozta a(z) $target csatornát.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target csatornát.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor törölte a(z) $target csatornát.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor elindította a(z) $target szálat.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target szálat.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor törölte a(z) $target szálat.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor csatornaengedélyeket adott $target számára.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor csatornaengedélyeket adott $target számára a(z) $channel csatornában.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor frissítette a csatornaengedélyeket $target számára.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor frissítette a csatornaengedélyeket $target számára a(z) $channel csatornában.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor eltávolította a csatornaengedélyeket $target számára.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor eltávolította a csatornaengedélyeket $target számára a(z) $channel csatornában.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor kirúgta $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor kitiltotta $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor feloldotta $target kitiltását.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor frissítette $target adatait.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor frissítette $target szerepköreit.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor eltávolította az inaktív tagokat.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor eltávolította az inaktív tagokat $days nap után.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor áthelyezte $target egy másik hangcsatornába.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor áthelyezte $target a(z) $channel csatornába.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor leválasztotta $target a hangkapcsolatról.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor hozzáadta a(z) $target botot.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor létrehozta a(z) $target szerepkört.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target szerepkört.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor törölte a(z) $target szerepkört.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor létrehozta a(z) $target meghívót.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor létrehozta a(z) $target meghívót a(z) $channel csatornához.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target meghívót.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor frissítette a(z) $target meghívót a(z) $channel csatornához.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor törölte a(z) $target meghívót.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor törölte a(z) $target meghívót a(z) $channel csatornához.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor létrehozta a(z) $target webhookot.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target webhookot.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor törölte a(z) $target webhookot.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor hozzáadta a(z) $target emojit.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target emojit.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor törölte a(z) $target emojit.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor hozzáadta a(z) $target matricát.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor frissítette a(z) $target matricát.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor törölte a(z) $target matricát.';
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
    return '$actor törölt egy üzenetet.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor törölt egy üzenetet itt: $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor több üzenetet törölt.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor $count üzenetet törölt.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor több üzenetet törölt itt: $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor $count üzenetet törölt itt: $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor bekapcsolt egy üzenetet.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor bekapcsolt egy üzenetet itt: $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor kikapcsolt egy üzenetet.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor kikapcsolt egy üzenetet itt: $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor auditálási műveletet hajtott végre a(z) $target elemmel.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field frissítve erről: $oldValue, erre: $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field beállítva erre: $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field törölve (ez volt: $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field frissítve.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'A közösség átnevezve erre: $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'A közösség ikonja frissítve.';

  @override
  String get auditLogChangePausedInvites => 'Szüneteltette a meghívókat.';

  @override
  String get auditLogChangeResumedInvites => 'Újra engedélyezte a meghívókat.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Bekapcsolta a különálló borítóképet.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Kikapcsolta a különálló borítóképet.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Engedélyezte a rugalmas szöveges csatornaneveket.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Már nem engedélyezi a rugalmas szöveges csatornaneveket.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Elrejtette a közösség tulajdonosának koronáját.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Már nem rejti el a közösség tulajdonosának koronáját.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Engedélyezte másoknak a közösség emojijainak klónozását.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Már nem engedélyezi másoknak a közösség emojijainak klónozását.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Engedélyezte másoknak a közösség matricáinak klónozását.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Már nem engedélyezi másoknak a közösség matricáinak klónozását.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'A csatorna átnevezve erre: $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'A téma törölve.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'A téma frissítve erre: $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Érett tartalom engedélyezve.';

  @override
  String get auditLogChangeDisabledMatureContent => 'Érett tartalom letiltva.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Becenév beállítva erre: $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Becenév eltávolítva: $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'A tag némítva.';

  @override
  String get auditLogChangeUnmutedMember => 'A tag némítása feloldva.';

  @override
  String get auditLogChangeDeafenedMember => 'A tag süketítve.';

  @override
  String get auditLogChangeUndeafenedMember => 'A tag süketítése feloldva.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles hozzáadva.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles eltávolítva.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'A szerepkör ikonja erre lett beállítva: $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Megváltoztatta a szerepkör ikonját erről: $oldEmoji erre: $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Eltávolítva a szerepkör ikonja';

  @override
  String get auditLogChangeRoleIconSet =>
      'Beállított egy egyéni szerepkörikont';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Megváltoztatta az egyéni szerepkör ikonját';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Eltávolítva az egyéni szerepkör ikonja';

  @override
  String auditLogOptionChannel(String value) {
    return 'Csatorna: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Üzenet: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Meghívta: $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Törölve $count üzenet.',
      one: 'Törölve 1 üzenet.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eltávolítva $count tag.',
      one: 'Eltávolítva 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Ez a meghívó soha nem jár le.';

  @override
  String get auditLogOptionTemporaryMembership => 'Ideiglenes tagságot ad.';

  @override
  String get auditLogOptionPermanentMembership => 'Állandó tagságot ad.';

  @override
  String get guildSettingsWebhooksDescription =>
      'A közösségedben beállított összes webhook megtekintése és kezelése.';

  @override
  String get guildSettingsWebhooksEmpty => 'Nincsenek webhookok';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Ebben a közösségben még nincsenek webhookok. Hozzon létre egyet a(z) $channelSettingsPath oldalon.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'A közösség webhookjainak megtekintéséhez és szerkesztéséhez a(z) \"$permission\" engedélyre van szükséged.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Nem sikerült betölteni a webhookokat';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Hiba történt a webhookok betöltésekor. Próbáld újra.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhookok frissítve';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nem sikerült frissíteni a webhookokat';

  @override
  String get guildSettingsUnknownChannel => 'Ismeretlen csatorna';

  @override
  String get guildSettingsCopiedUrl => 'URL vágólapra másolva';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Tedd közzé a közösségedet a Felfedezésben, hogy mások is megtalálhassák és csatlakozhassanak hozzá.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Nincs elég tag';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagra',
      one: '$count tagra',
    );
    return 'A közösségednek legalább $_temp0 van szüksége ahhoz, hogy megjelenhessen a Felfedezésben.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Állapot:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Függőben';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Jóváhagyva';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Elutasítva';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Eltávolítva';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Ok: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'A közösséged szerepel a Felfedezésben. Alább frissítheted a bejegyzés adatait, vagy visszavonhatod, hogy eltávolítsd.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'A jelentkezésed felülvizsgálatra vár. Addig is frissítheted a bejegyzésed adatait, vagy visszavonhatod a jelentkezést.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategória';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Válaszd ki a kategóriát, amely a legjobban leírja a közösségedet. Ezt bármikor megváltoztathatod.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Elsődleges nyelv';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'A közösségedben leggyakrabban használt nyelv. Ezzel szűrhetők a találatok a Felfedezésben.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Leírás';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Írd le, miről szól a közösséged';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Leírás megadása kötelező.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'A leírásnak legalább $minLength karakter hosszúnak kell lennie.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'A leírás legfeljebb $maxLength karakter hosszú lehet.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Egyéni címkék';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Akár $maxTags címke is segíthet az embereknek megtalálni a közösségedet. Akkor jelennek meg, amikor valaki a Felfedezésben keres.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Adj meg egy címkét, majd nyomd meg az Entert';

  @override
  String get guildSettingsDiscoveryAddTag => 'Hozzáadás';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return '$tag címke eltávolítása';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Nem sikerült hozzáadni a címkét';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'A címkéknek 2–$maxLength karakter hosszúságúaknak és alfanumerikusaknak kell lenniük.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Legfeljebb $maxTags címkét adhatsz hozzá.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Alkalmazás';

  @override
  String get guildSettingsDiscoverySave => 'Mentés';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Visszavonás';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'A Felfedezésbe való jelentkezés elküldve';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'A Felfedezésben szereplő bejegyzés frissítve';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'A Felfedezésbe való jelentkezés visszavonva';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nem sikerült visszavonni a jelentkezést';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Próbáld újra egy kis idő múlva.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Keresés felhasználónév vagy azonosító alapján';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count tag';
  }

  @override
  String get guildMembersRecentTitle => 'Legutóbbi tagok';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '$displayedCount a(z) $totalCount tagból';
  }

  @override
  String get guildMembersSort => 'Rendezés';

  @override
  String get guildSettingsMembersSortNewest => 'Legújabb elöl';

  @override
  String get guildMembersSortOldest => 'Először a legrégebbiek';

  @override
  String get guildMembersColumnName => 'Név';

  @override
  String get guildMembersColumnMemberSince => 'Tag ekkortól';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Csatlakozott a(z) $productName szolgáltatáshoz';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Csatlakozási mód';

  @override
  String get guildMembersColumnRoles => 'Szerepkörök';

  @override
  String get guildMembersFilterMemberSince => 'Szűrés tagság kezdete szerint';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Szűrés fióklétrehozás dátuma szerint';

  @override
  String get guildMembersFilterJoinMethod => 'Szűrés csatlakozási mód szerint';

  @override
  String get guildMembersFilterRoles => 'Szűrés szerepkörök szerint';

  @override
  String get guildMembersFilterAll => 'Összes';

  @override
  String get guildMembersFilterPast1Hour => 'Elmúlt 1 óra';

  @override
  String get guildMembersFilterPast24Hours => 'Elmúlt 24 óra';

  @override
  String get guildMembersFilterPast7Days => 'Elmúlt 7 nap';

  @override
  String get guildMembersFilterPast2Weeks => 'Elmúlt 2 hét';

  @override
  String get guildMembersFilterPast3Weeks => 'Elmúlt 3 hét';

  @override
  String get guildMembersFilterPast4Weeks => 'Elmúlt 4 hét';

  @override
  String get guildMembersFilterPast3Months => 'Elmúlt 3 hónap';

  @override
  String get guildMembersFilterCustomRange => 'Egyéni tartomány...';

  @override
  String get guildMembersDateRangeTitle => 'Egyéni dátumtartomány';

  @override
  String get guildMembersDateAfter => 'Dátum után';

  @override
  String get guildMembersDateBefore => 'Dátum előtt';

  @override
  String get guildMembersClearAll => 'Összes törlése';

  @override
  String get guildMembersRowsPerPage => 'Sorok száma oldalanként';

  @override
  String get guildMembersEmptySearch => 'Senki sem felel meg a keresésnek.';

  @override
  String get guildMembersLoadError =>
      'Hiba történt a tagok betöltésekor. Próbáld újra később.';

  @override
  String get guildMembersIndexing => 'Tagok indexelése…';

  @override
  String get guildMembersJoinSourceCreator => 'Közösség létrehozója';

  @override
  String get guildMembersJoinSourceInvite => 'Meghívás';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Meghívás ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Meghívta: $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Egyéni meghívólink';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bot meghívása';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Platformadmin';

  @override
  String get guildMembersJoinSourceDiscovery => 'Felfedezés';

  @override
  String get guildMembersJoinMethodUnknown => 'Ismeretlen';

  @override
  String get guildMembersCommunityOwner => 'Közösség tulajdonosa';

  @override
  String get guildMembersViewAllRoles => 'Összes szerepkör megtekintése';

  @override
  String get guildMembersJoinedJustNow => 'Most';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perce',
      one: '1 perce',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count órája',
      one: '1 órája',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Tagok';

  @override
  String get guildSettingsInvitesTitle => 'Meghívók';

  @override
  String get guildSettingsInvitesDescription =>
      'A közösség összes meghívójának megtekintése. Új meghívó létrehozásához nyiss meg egy csatornát, és használd a meghívás gombot.';

  @override
  String get guildSettingsInvitesEmpty => 'Nincsenek meghívólinkek';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ennek a közösségnek még nincsenek meghívólinkjei. Menj egy csatornára, és hozz létre egy meghívót, hogy meghívhass embereket.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Meghívók betöltése sikertelen';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Hiba történt a meghívók betöltésekor. Próbáld újra.';

  @override
  String get guildSettingsInvitesTryAgain => 'Újra';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Létrehozás dátumának megjelenítése a lejárati dátum helyett';

  @override
  String get guildSettingsInvitesPauseInvites => 'Meghívók szüneteltetése';

  @override
  String get guildSettingsInvitesEnableInvites => 'Meghívók engedélyezése';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Meghívók szüneteltetése ebben a közösségben';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Meghívók engedélyezése ehhez a közösséghez';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Szünetelteted a meghívókat? Az új felhasználók nem tudnak csatlakozni meghívólinken keresztül, amíg újra nem engedélyezed. A meglévő tagokat ez nem érinti.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Meghívók engedélyezése? A felhasználók ismét meghívólinkeken keresztül csatlakozhatnak ehhez a közösséghez.';

  @override
  String get guildSettingsInvitesPause => 'Szüneteltetés';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'A meghívók szünetelnek ebben a közösségben.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'A meghívók szünetelnek, mert a(z) $productName potenciális támadást észlelt. Az új felhasználók jelenleg nem csatlakozhatnak.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Meghívó felhasználó:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Csatorna:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kód:';

  @override
  String get guildSettingsInvitesLabelUses => 'Használat:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Létrehozva:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Lejár:';

  @override
  String get guildSettingsInvitesUnknown => 'Ismeretlen';

  @override
  String get guildSettingsInvitesNoCategory => 'Nincs kategória';

  @override
  String get guildSettingsInvitesExpired => 'Lejárt';

  @override
  String get guildSettingsInvitesNever => 'Soha';

  @override
  String get guildSettingsInvitesCopyLink => 'Meghívólink másolása';

  @override
  String get guildSettingsInvitesRevoke => 'Meghívó visszavonása';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nem sikerült visszavonni a meghívót';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Lehet, hogy a link még működik. Próbáld meg újra egy pillanat múlva.';

  @override
  String get guildSettingsBansDescription =>
      'Kitiltott felhasználók megtekintése és kezelése.';

  @override
  String get guildSettingsBansSearchHint => 'Kitiltások keresése';

  @override
  String get guildSettingsBansEmpty => 'Nincsenek letiltott felhasználók.';

  @override
  String get guildSettingsBanExpiresLabel => 'Lejár';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nincs a keresésnek megfelelő kitiltás.';

  @override
  String get guildSettingsBanDetailsTitle => 'Kitiltás részletei';

  @override
  String get guildSettingsBanViewDetails => 'Részletek megtekintése';

  @override
  String get guildSettingsBannedOn => 'Kitiltva ekkor';

  @override
  String get guildSettingsBannedBy => 'Kitiltotta';

  @override
  String get guildSettingsRevokeBanTitle => 'Kitiltás visszavonása';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Biztos vagy benne, hogy vissza akarod vonni $displayName letiltását? Újra csatlakozhat a közösséghez.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName letiltása visszavonva';
  }

  @override
  String get guildSettingsCommunitySettings => 'Közösségi beállítások';

  @override
  String get guildSettingsDeleteCommunity => 'Közösség törlése';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Biztosan törölni szeretnéd ezt a közösséget? Ez a művelet nem vonható vissza. Minden csatorna, üzenet és beállítás véglegesen törlődik.';

  @override
  String get guildSettingsCommunityDeleted => 'Közösség törölve';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nem sikerült törölni ezt a közösséget';

  @override
  String get guildSettingsCategoryExpressions => 'Kifejezések';

  @override
  String get guildSettingsCategoryCommunity => 'Közösség';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrációk';

  @override
  String get guildSettingsCategoryPeople => 'Személyek';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Arculat';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Profilkép, név, banner és meghívó háttér frissítése';

  @override
  String get guildSettingsOverviewBannerUpload => 'Borítókép feltöltése';

  @override
  String get guildSettingsOverviewIdleTitle => 'Inaktivitási beállítások';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK csatorna és időtúllépés konfigurálása';

  @override
  String get guildSettingsOverviewSystemTitle => 'Rendszer és üdvözlés';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Rendszer- és üdvözlő üzenetek célállomásának kiválasztása';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Alapértelmezett értesítések';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'A 250 főnél nagyobb közösségekben kötelező a „Csak említések” beállítás. Az eredeti beállításod megmarad, és visszaáll, ha a közösség létszáma 250 alá csökken.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Rugalmas szöveges csatornanevek engedélyezése';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Közösségtulajdonosi korona elrejtése';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Különálló borítókép';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'A borítóképet külön szakaszban jeleníti meg a közösség fejléce alatt.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Ikon feltöltése';

  @override
  String get guildSettingsOverviewRemoveImage => 'Eltávolítás';

  @override
  String get guildSettingsOverviewSplashTitle => 'Meghívó háttere';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Csevegésbe ágyazott tartalom háttere';

  @override
  String get guildSettingsOverviewUploadBackground => 'Háttér feltöltése';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Nincs közösségi borítókép';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Nincs meghívó-háttérkép';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Előnézet';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Nézd meg, hogyan néz ki a meghívód a látogatók számára.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Szöveges csatornák nevei';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Közösségtulajdonosi korona';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Konfigurálja, hogy a korona ikonja megjelenjen-e a közösség tulajdonosa mellett';

  @override
  String get guildSettingsSplashCardAlignment => 'Kártya igazítása';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Középre';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Balra';

  @override
  String get guildSettingsSplashAlignmentRight => 'Jobbra';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Csak széles képernyőn jelenik meg.';

  @override
  String get permissionReadMessageHistory => 'Üzenetelőzmények olvasása';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Állítsa be, mit láthatnek a(z) \"$permission\" engedéllyel nem rendelkező felhasználók';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Használjon egy külön ablakot az üzenetelőzmények küszöb dátumának beállításához azoknak a tagoknak, akik nem rendelkeznek a(z) $permission engedéllyel.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Üzenetelőzmények küszöbértékének megnyitása';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Üzenetelőzmények küszöbértéke';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Üzenetelőzmények kezdődátumának engedélyezése';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Küszöbdátum';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Az Üzenetelőzmények olvasása engedéllyel nem rendelkező tagok e dátum után küldött üzeneteket tekinthetik meg.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Üzenetelőzmények küszöbértéke frissítve';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'A szöveges csatornanevek tartalmazhatnak nagybetűket és szóközöket. Kikapcsolva a nevek kisbetűsek, kötőjelekkel és aláhúzásokkal.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Elrejti a korona ikont a közösség tulajdonosa mellett minden felületen.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Az animált ikonokhoz az Animált ikon közösségi funkció szükséges.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Az animált bannerekhez az Animált banner közösségi funkció szükséges.';

  @override
  String get guildSettingsAfkChannel =>
      'AFK-csatorna / inaktív tagok csatornája';

  @override
  String get guildSettingsAfkChannelHint =>
      'Mozgassa a tagokat ebbe a csatornába, ha AFK-ban vannak.';

  @override
  String get guildSettingsNoAfkChannel => 'Nincs AFK-csatorna';

  @override
  String get guildSettingsAfkTimeout => 'AFK-időkorlát';

  @override
  String get guildSettingsAfkTimeout1Min => '1 perc';

  @override
  String get guildSettingsAfkTimeout5Min => '5 perc';

  @override
  String get guildSettingsAfkTimeout15Min => '15 perc';

  @override
  String get guildSettingsAfkTimeout30Min => '30 perc';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 óra';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds másodperc';
  }

  @override
  String get guildSettingsSystemChannel => 'Célcsatorna';

  @override
  String get guildSettingsSystemChannelHint =>
      'Az üdvözlő és rendszerüzenetek itt jelennek meg.';

  @override
  String get guildSettingsNoSystemChannel => 'Nincs rendszerüzenet-csatorna';

  @override
  String get guildSettingsHideJoinMessages => 'Csatlakozási üzenetek elrejtése';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Elrejti a csatlakozási üzeneteket a célcsatornában.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Alapértelmezett értesítési beállítások';

  @override
  String get guildSettingsNotificationsAll => 'Összes üzenet';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Értesítés minden üzenetről';

  @override
  String get guildSettingsNotificationsMentions => 'Csak említések';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Értesítés csak említésekről';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimum: 960×540px (16:9). Megjelenik a meghívó beágyazásokban a csevegésben.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Tartalomszűrés';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Automatikusan ellenőrzi, hogy tartalmaznak-e explicit tartalmat a felnőtt tartalomra nem megjelölt csatornák üzenetei.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'A Felfedezésben szereplő közösségeknek minden tag üzeneteit ellenőrizniük kell. Amíg a közösséged szerepel a Felfedezésben, ez a beállítás nem módosítható.';

  @override
  String get guildSettingsContentFilterOff => 'Ki';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Engedd, hogy a közösség önmagát moderálja';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Szerepkör nélküli tagok üzeneteinek szűrése';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'A legtöbb közösség számára ajánlott';

  @override
  String get guildSettingsContentFilterAll => 'Minden tag üzeneteinek szűrése';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maximális védelem a családbarát tereknek';

  @override
  String get guildSettingsContentWarningToggle =>
      'Tartalmi figyelmeztetés megjelenítése';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Bekapcsol egy beleegyezési felszólítást, mielőtt bármelyik csatornába belépnél.';

  @override
  String get guildSettingsContentWarningText => 'Egyéni figyelmeztető szöveg';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Ez érzékeny tartalmat tartalmaz.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-követelmény';

  @override
  String get guildSettingsModeration2faDescription =>
      'Követeld meg a moderátoroktól a kétfaktoros hitelesítést, mielőtt kitilthatnak, eltávolíthatnak, időtúllépést adhatnak, vagy törölhetnek üzeneteket.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Kétlépcsős azonosítás megkövetelése a moderálási műveletekhez';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'A beállítás módosításához engedélyezd a kétlépcsős azonosítást a fiókodon';

  @override
  String get guildSettingsEmojiSearchHint => 'Emojik keresése';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji feltöltése';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emojihelyek';

  @override
  String get guildSettingsEmojiDropZone => 'Húzd ide az emojifájlokat';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nem sikerült betölteni az emojikat. Próbáld újra később.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nincs a keresésnek megfelelő emoji.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Elérted az emojik maximális számát. Törölj néhány meglévő emojit, hogy helyet szabadíts fel.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Az emojik nevének legalább 2 karakterből kell állnia, és betűket, számokat és aláhúzásjeleket tartalmazhat. Az emojik méretének $maxSize alatt kell lennie. A statikus képeket automatikusan 128×128 képpontosra méretezzük és tömörítjük. Az animált emojiknak és az SVG-knek már feltöltéskor meg kell felelniük a méretkorlátnak.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Néhány emojit nem sikerült hozzáadni';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emoji átnevezése';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 karakter, betűk, számok, aláhúzások.';

  @override
  String get guildSettingsEmojiColumnName => 'Név';

  @override
  String get guildSettingsEmojiColumnUploader => 'Feltöltötte';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emoji törlése';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Törlés: $name?: Ez nem vonható vissza.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Emoji törlése a tárhelyről és a CDN-ről';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Az emoji nevének legalább 2 karakter hosszúnak kell lennie';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Az emoji neve legfeljebb 32 karakter hosszú lehet';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Érvénytelen emojinév';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nem sikerült átnevezni ezt az emojit';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nem sikerült törölni ezt az emojit';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Engedélyezd másoknak az emojid klónozását';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Ha engedélyezve van, más közösségek tagjai is használhatják az alkalmazáson belüli egykattintásos \"Klónozás\" parancsikont az egyéni emojijaidon. Ez nem akadályozza meg őket abban, hogy elmentsék a képet, és maguk töltsék fel.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Engedélyezi, hogy mások klónozzák a matricáit';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Ha engedélyezve van, más közösségek tagjai is használhatják az alkalmazáson belüli egykattintásos \"Klónozás\" parancsikont az egyéni matricáidon. Ez nem akadályozza meg őket abban, hogy elmentsék a képet, és maguk töltsék fel.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Csak a(z) \"$permission\" engedéllyel rendelkező tagok módosíthatják ezt.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nem sikerült frissíteni az emoji másolási beállítását';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nem sikerült frissíteni a matrica másolási beállítását';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Nem animált emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animált emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Matricák keresése';

  @override
  String get guildSettingsStickerSlotsTitle => 'Matricahelyek';

  @override
  String get guildSettingsStickerUploadTitle => 'Matrica feltöltése';

  @override
  String get guildSettingsStickerDropZone =>
      'Húzz ide egy matricafájlt (egyet egyszerre)';

  @override
  String get guildSettingsStickerDensity => 'Matricasűrűség';

  @override
  String get guildSettingsStickerDensityCozy => 'Hangulatos';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'A matricák betöltése sikertelen';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Hiba történt a matricák betöltésekor. Próbáld újra.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nincsenek a keresésnek megfelelő matricák.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Elérted a matricák maximális számát. Törölj néhány meglévő matricát, hogy helyet szabadíts fel.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'A matricákat 320x320 képpontban mentjük, és a méretüknek $maxSize alatt kell lennie. A statikus képeket automatikusan átméretezzük és tömörítjük. Az animált matricáknak és SVG-knek már feltöltéskor bele kell férniük a korlátba.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Matrica hozzáadása';

  @override
  String get guildSettingsStickerEditTitle => 'Matrica szerkesztése';

  @override
  String get guildSettingsStickerNameLabel => 'Név';

  @override
  String get guildSettingsStickerNameHint => 'Szuper matricám';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Leírás';

  @override
  String get guildSettingsStickerDescriptionHint => 'Matrica leírása';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Címkék ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Címke hozzáadása';

  @override
  String get guildSettingsStickerTagAdd => 'Hozzáadás';

  @override
  String get guildSettingsStickerNameRequired => 'Név megadása kötelező';

  @override
  String get guildSettingsStickerNameTooShort =>
      'A névnek legalább 2 karakter hosszúnak kell lennie';

  @override
  String get guildSettingsStickerNameTooLong =>
      'A név legfeljebb 30 karakterből állhat';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'A leírás legfeljebb 500 karakter lehet';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nem sikerült létrehozni a matricát';

  @override
  String get guildSettingsStickerDeleteTitle => 'Matrica törlése';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Törlés „$name”? Nem vonható vissza.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Matrica törlése a tárhelyről és a CDN-ről';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nem sikerült törölni ezt a matricát';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Webhook létrehozásához nyissa meg a(z) $channelSettingsPath oldalt. Itt továbbra is szerkeszthet és rendszerezhet minden létező webhookot.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Kitiltott felhasználók';

  @override
  String get guildSettingsInvitesTableInviter => 'Meghívó felhasználó';

  @override
  String get guildSettingsInvitesTableChannel => 'Csatorna';

  @override
  String get guildSettingsInvitesTableCode => 'Kód';

  @override
  String get guildSettingsInvitesTableUses => 'Használatok';

  @override
  String get guildSettingsInvitesTableCreated => 'Létrehozva';

  @override
  String get guildSettingsInvitesTableExpires => 'Lejár';

  @override
  String get guildSettingsAuditLogFilterUser => 'Szűrés felhasználó szerint';

  @override
  String get guildSettingsAuditLogFilterAction => 'Szűrés művelet szerint';

  @override
  String get createDm => 'Közvetlen beszélgetés létrehozása';

  @override
  String get createGroupDm => 'Csoportos beszélgetés létrehozása';

  @override
  String get createDmNewMessage => 'Új üzenet';

  @override
  String get createDmSelectFriends => 'Ismerősök kiválasztása';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Válassz ismerősöket az üzenetküldéshez.';

  @override
  String get createDmSearchFriends => 'Ismerősök keresése';

  @override
  String get createDmNoFriendsFound => 'Nem található ismerős';

  @override
  String get createDmNoFriendsYet => 'Még nincsenek ismerőseid';

  @override
  String get createDmClaimToStartDms =>
      'Fejezd be a fiókod regisztrációját, hogy közvetlen beszélgetéseket kezdeményezhess.';

  @override
  String get createDmVerifyToStartDms =>
      'Közvetlen beszélgetések indításához erősítsd meg az e-mail-címedet.';

  @override
  String get createDmVerifyYourEmail => 'E-mail-cím megerősítése';

  @override
  String get createDmNewGroup => 'Új csoport';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Új csoport létrehozása $userName felhasználóval';
  }

  @override
  String get createDmConfirmNewGroup => 'Új csoport megerősítése';

  @override
  String get createDmCreateNewGroup => 'Új csoport létrehozása';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName eltávolítása';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Már van egy csoportod ezekkel a felhasználókkal. Biztosan újat szeretnél létrehozni? Az is rendben van!';

  @override
  String get createDmNoActivityYet => 'Még nincs aktivitás';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Néhány felhasználó nem adható hozzá';

  @override
  String get createDmCreateWithoutThem => 'Létrehozás nélkülük';

  @override
  String get createDmUnaddableIntro =>
      'A következő személyek nem adhatók hozzá ehhez a csoportos beszélgetéshez:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Hozza létre a csoportos DM-et a fennmaradó $count címzettel, és hagyja figyelmen kívül a többit?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nincs több címzett, akivel csoportos beszélgetést hozhatnál létre.';

  @override
  String get createDmUnaddableUserNotFound => 'A felhasználó nem található';

  @override
  String get createDmUnaddableBlocked =>
      'Ezt a felhasználót nem tudod üzenetben elérni';

  @override
  String get createDmUnaddableNotFriends => 'Nincs az ismerőseid között';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Nem engedi, hogy csoportos beszélgetésekhez adják';

  @override
  String get dmListMessagesTitle => 'Üzenetek';

  @override
  String get dmListDirectMessagesTitle => 'Közvetlen üzenetek';

  @override
  String get dmListFriendsButton => 'Ismerősök';

  @override
  String get keybindsSearchShortcuts => 'Billentyűparancsok keresése';

  @override
  String get keybindSectionDefaults => 'Alapértelmezett';

  @override
  String get keybindSectionMessages => 'Üzenetek';

  @override
  String get keybindSectionNavigation => 'Navigáció';

  @override
  String get keybindSectionDragAndDrop => 'Fogd és vidd';

  @override
  String get keybindSectionChat => 'Csevegés';

  @override
  String get keybindSectionVoiceAndVideo => 'Hang és videó';

  @override
  String get keybindSectionMisc => 'Egyéb';

  @override
  String get keybindActionShowShortcutsList =>
      'Billentyűparancsok listájának megjelenítése';

  @override
  String get keybindActionCopyText => 'Szöveg másolása';

  @override
  String get keybindActionMarkUnread => 'Olvasatlanként jelölés';

  @override
  String get keybindActionFocusTextarea => 'Fókuszálás a szövegmezőre';

  @override
  String get keybindActionSwitchCommunities => 'Váltás a közösségek között';

  @override
  String get keybindActionSwitchChannels => 'Váltás a csatornák között';

  @override
  String get keybindActionHistoryBack =>
      'Visszalépés a megtekintett csatornaelőzményekben';

  @override
  String get keybindActionHistoryForward =>
      'Előre a megtekintett csatornaelőzményekben';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Ugrás az olvasatlan csatornák között';

  @override
  String get keybindActionJumpMentionChannels =>
      'Ugrás az olvasatlan, említéseket tartalmazó csatornák között';

  @override
  String get keybindActionJumpCurrentCall => 'Ugrás az aktuális híváshoz';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Váltás az utolsó közösség és a közvetlen üzenetek között';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Váltás az előző közösségre vagy DM-ekre';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Váltás a következő közösségre vagy DM-re';

  @override
  String get keybindActionGoToDms => 'Ugrás a közvetlen üzenetekhez';

  @override
  String get keybindActionGoToFirstCommunity => 'Ugrás az első közösséghez';

  @override
  String get keybindActionGoToSecondCommunity => 'Ugrás a második közösséghez';

  @override
  String get keybindActionGoToThirdCommunity => 'Ugrás a harmadik közösséghez';

  @override
  String get keybindActionGoToFourthCommunity => 'Ugrás a negyedik közösséghez';

  @override
  String get keybindActionGoToFifthCommunity => 'Ugrás az ötödik közösséghez';

  @override
  String get keybindActionGoToSixthCommunity => 'Ugrás a hatodik közösséghez';

  @override
  String get keybindActionGoToSeventhCommunity => 'Ugrás a hetedik közösséghez';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Ugrás a nyolcadik közösséghez';

  @override
  String get keybindActionToggleQuickSwitcher => 'Gyorsváltó be/ki kapcsolása';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Közösség létrehozása vagy csatlakozás';

  @override
  String get keybindActionStartDragAndDrop => 'Húzás és ejtés indítása';

  @override
  String get keybindActionMove => 'Áthelyezés';

  @override
  String get keybindActionDropItem => 'Elem eldobása';

  @override
  String get keybindActionCancel => 'Mégse';

  @override
  String get keybindActionMarkCommunityRead =>
      'Közösség megjelölése olvasottként';

  @override
  String get keybindActionMarkChannelRead =>
      'Csatorna megjelölése olvasottként';

  @override
  String get keybindActionStartGroupDm => 'Csoportos beszélgetés indítása';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Rögzített üzenetek megjelenítése/elrejtése';

  @override
  String get keybindActionToggleInbox =>
      'Beérkezett üzenetek megjelenítése/elrejtése';

  @override
  String get keybindActionMarkTopInboxRead =>
      'A beérkezett üzenetek legfelső csatornájának megjelölése olvasottként';

  @override
  String get keybindActionMarkAllInboxRead =>
      'A beérkezett üzenetek összes csatornájának megjelölése olvasottként';

  @override
  String get keybindActionToggleMemberList =>
      'Taglista vagy hangcsevegés be/ki kapcsolása';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Emojiválasztó megnyitása/bezárása';

  @override
  String get keybindActionToggleGifPicker => 'GIF-választó megnyitása/bezárása';

  @override
  String get keybindActionToggleStickerPicker =>
      'Matricaválasztó megnyitása/bezárása';

  @override
  String get keybindActionScrollChatUp => 'Csevegés görgetése felfelé';

  @override
  String get keybindActionScrollChatDown => 'Csevegés görgetése lefelé';

  @override
  String get keybindActionJumpOldestUnread =>
      'Ugrás a legrégebbi olvasatlan üzenetre';

  @override
  String get keybindActionFocusComposer => 'Fókuszálj a szövegmezőre';

  @override
  String get keybindActionUploadFile => 'Fájl feltöltése';

  @override
  String get keybindActionCopyChannelLink => 'Csatornalink másolása';

  @override
  String get keybindActionSendVoiceMessage => 'Hangüzenet küldése';

  @override
  String get keybindActionAnswerCall => 'Bejövő hívás fogadása';

  @override
  String get keybindActionDeclineCall => 'Bejövő hívás elutasítása';

  @override
  String get keybindActionStartDmCall =>
      'Hívás indítása DM-ben vagy csoportban';

  @override
  String get keybindActionToggleSoundboard => 'Hangpanel megnyitása/bezárása';

  @override
  String get keybindActionToggleCompactCallView =>
      'Kompakt hívásnézet kibontása vagy összecsukása';

  @override
  String get keybindActionPushToTalkPriority => 'Adásgomb (elsőbbségi)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Beszédérzékelés elsőbbséggel';

  @override
  String get keybindActionOpenHelp => 'Súgó megnyitása';

  @override
  String get keybindActionSearchMessages => 'Üzenetek keresése';

  @override
  String get keybindActionOpenContextMenu => 'A helyi menü megnyitása';

  @override
  String get keybindActionOpenSettings => 'Beállítások megnyitása';

  @override
  String get keybindActionOpenThemeStudio =>
      'Témastúdió felugró ablakának megnyitása';

  @override
  String get keybindActionZoomIn => 'Nagyítás';

  @override
  String get keybindActionZoomOut => 'Kicsinyítés';

  @override
  String get keybindActionZoomReset => 'Nagyítás visszaállítása';

  @override
  String get clipboardPasteFailed =>
      'Nem sikerült beilleszteni. A vágólap üres volt, vagy az alkalmazás nem férhetett hozzá.';

  @override
  String get homeQuickActionDms => 'Személyes üzenetek';

  @override
  String get assistantNeedsLogin =>
      'Először nyisd meg a Fluxert, és jelentkezz be.';

  @override
  String get assistantNotInVoice => 'Nem vagy hívásban.';

  @override
  String get assistantNotFound => 'A Fluxer nem találta.';

  @override
  String get assistantDmsDisabled =>
      'A közvetlen üzenetek le vannak tiltva ezen a példányon.';

  @override
  String get assistantFailed => 'A Fluxer nem tudta befejezni.';

  @override
  String get assistantOkMuted => 'Mikrofon némítva.';

  @override
  String get assistantOkUnmuted => 'Mikrofon némítása feloldva.';

  @override
  String get assistantOkLeftVoice => 'Elhagytad a hangcsatornát.';

  @override
  String get assistantOkJoinedVoice => 'Csatlakozás a hangcsatornához.';

  @override
  String get assistantOkStartedCall => 'Hívás indítása.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Állapot beállítva: $status.';
  }

  @override
  String get assistantOkOpened => 'Fluxer megnyitása.';

  @override
  String get assistantOkMessageSent => 'Üzenet elküldve.';

  @override
  String get assistantOkCustomStatusSet => 'Egyéni állapot frissítve.';

  @override
  String get assistantOkCustomStatusCleared => 'Egyéni állapot törölve.';

  @override
  String get guildNavbarAnnouncementChannel => 'Bejelentési csatorna';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Tegyél közzé frissítéseket, amelyeket más közösségek is követhetnek a saját csatornáikon';

  @override
  String get channelDetailsAnnouncementChannel => 'Bejelentési csatorna';

  @override
  String get channelSettingsAnnouncementChannel => 'Bejelentési csatorna';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Más közösségek is követhetik ezt a csatornát, és másolatot kaphatnak a közzétett tartalmakról.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Ne legyen többé bejelentési csatorna?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count csatorna követi ezt a csatornát. Szöveges csatornává alakítva megszűnnek ezek a követések.',
      one:
          '1 csatorna követi ezt a csatornát. Szöveges csatornává alakítva megszűnik ez a követés.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Ha szöveges csatornává alakítod ezt a csatornát, egyetlen csatorna sem fogja tovább követni.';

  @override
  String get channelSettingsConvertChannel => 'Átalakítás';

  @override
  String get channelSettingsConvertFailed =>
      'Nem sikerült átalakítani ezt a csatornát';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Ezt a csatornát még más csatornák követik. Az átalakítás előtt szüntesd meg ezeket a követéseket.';

  @override
  String get channelMenuFollow => 'Csatorna követése';

  @override
  String get channelFollowTitle => 'Kövesd ezt a csatornát';

  @override
  String get channelFollowBody =>
      'Válaszd ki, hová kerüljenek a közzétett üzenetei. A követést bármikor megszüntetheted a Közösségi beállítások → Webhookok menüpontban.';

  @override
  String get channelFollowCommunity => 'Közösség';

  @override
  String get channelFollowChannel => 'Csatorna';

  @override
  String get channelFollowAgeWarning =>
      'Ez egy korhatáros csatorna. Frissítések csak korhatáros csatornákra küldhetők.';

  @override
  String get channelFollowContentWarning =>
      'Ez a csatorna tartalmaz egy tartalomra vonatkozó figyelmeztetést. Frissítések csak tartalomra vonatkozó figyelmeztetéssel vagy korhatáros besorolással rendelkező csatornákra küldhetők.';

  @override
  String get channelFollowHiddenHint =>
      'A közösségek és csatornák, ahol nem tudsz webhookokat kezelni, el vannak rejtve.';

  @override
  String get channelFollowEmpty =>
      'Nem tudsz webhookokat kezelni egyetlen közösségben sem. Kérj meg egy rendszergazdát, hogy kövesse ezt a csatornát.';

  @override
  String get channelFollowSubmit => 'Követés';

  @override
  String get channelFollowFailed => 'Nem sikerült követni ezt a csatornát.';

  @override
  String get channelFollowSuccessTitle => 'A frissítések úton vannak!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'A(z) $sourceName csatornán közzétett üzenetek megjelennek a(z) #$targetName csatornán.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Értettem!';

  @override
  String get channelFollowBarrier =>
      'Kövesd ezt a csatornát, hogy ezeket a bejelentéseket egy általad választott csatornán kapd meg.';

  @override
  String get channelHeaderFollow => 'Csatorna követése';

  @override
  String get chatMessagePublish => 'Közzététel';

  @override
  String get chatMessagePublished => 'Közzétéve';

  @override
  String get chatMessagePublishConfirmTitle => 'Üzenet közzététele?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Ez másolatot küld minden csatornára, amely ezt a csatornát követi.';

  @override
  String get chatMessagePublishedToast => 'Üzenet közzétéve';

  @override
  String get chatMessageAlreadyPublished => 'Ez az üzenet már közzé van téve.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nem sikerült közzétenni ezt az üzenetet';

  @override
  String get chatMessagePublishFailedBody =>
      'Valami hiba történt. Próbáld újra egy pillanat múlva.';

  @override
  String get chatMessagePublishLimitTitle => 'Lassíts';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Újra közzéteheted $duration múlva.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Túl gyorsan teszel közzé. Próbáld újra egy pillanat múlva.';

  @override
  String get chatMessageDeletePublished =>
      'Ez azokat a másolatokat is eltávolítja, amelyeket az ezt a csatornát követő csatornákra küldtünk.';

  @override
  String get chatMessageEditPublishedTitle => 'Közzétett üzenet szerkesztése?';

  @override
  String get chatMessageEditPublishedBody =>
      'Ez frissíti azokat a másolatokat, amelyeket az ezt a csatornát követő csatornákra küldtünk.';

  @override
  String get chatMessageEditPublishedSave => 'Mentés';

  @override
  String get chatMessageEditLimitTitle => 'Lassíts';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Ezt a közzétett üzenetet újra szerkesztheted $duration múlva.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Túl gyorsan szerkeszted ezt a közzétett üzenetet. Próbáld újra egy pillanat múlva.';

  @override
  String get chatMessageOriginalDeleted => '[Eredeti üzenet törölve]';

  @override
  String get userTagCommunity => 'Közösség';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username beállította, hogy ez a csatorna kövesse ezt: $source. Az ott közzétett üzenetek itt jelennek meg.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username beállította, hogy ez a csatorna kövesse ezt: $source.';
  }

  @override
  String get publishNudgeNotSent => 'Még nem lett elküldve a követőknek.';

  @override
  String get publishNudgeHideForever => 'Ne mutasd újra';

  @override
  String get publishNudgeDismiss => 'Elvetés';

  @override
  String get channelSettingsFollowedChannels => 'Követett csatornák';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Bejelentési csatornák, amelyeket ez a csatorna követ. Szüntesd meg a követést, ha nem szeretnél több másolatot kapni.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'A közösség csatornái által követett bejelentési csatornák.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Forrás: $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'A frissítések szünetelnek, mert a forráscsatorna már nem elérhető.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Megszünteted a(z) $name követését?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ez a csatorna többé nem kap másolatokat attól a bejelentési csatornától.';

  @override
  String get channelSettingsUnfollow => 'Követés megszüntetése';

  @override
  String get crosspostCommunityTitle => 'Közösség';

  @override
  String get crosspostGoToCommunity => 'Ugrás a közösséghez';

  @override
  String get crosspostJoinCommunity => 'Csatlakozás a közösséghez';

  @override
  String get crosspostSourceFailed =>
      'Nem sikerült betölteni ezt a közösséget. Próbáld meg később újra.';

  @override
  String crosspostMembers(int count) {
    return '$count tag';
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
      other: '$count perc',
      one: '1 perc',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count másodperc',
      one: '1 másodperc',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nem támogatott csatornatípus';

  @override
  String get channelUnsupportedBody =>
      'Az alkalmazás ezen verziója nem támogatja ezt a csatornatípust.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nem támogatott csatorna';

  @override
  String get forumChannelTypeForum => 'Fórum';

  @override
  String get forumChannelTypeForumDescription =>
      'Témák és címkék szerint rendezett bejegyzések';

  @override
  String get forumChannelTypeMedia => 'Média';

  @override
  String get forumChannelTypeMediaDescription =>
      'Képekre és videókra épülő bejegyzések';

  @override
  String get forumNewPost => 'Új bejegyzés';

  @override
  String get forumNewMediaPost => 'Új médiabejegyzés';

  @override
  String get forumSearchPosts => 'Bejegyzések keresése';

  @override
  String get forumViewOptions => 'Rendezés és nézet';

  @override
  String get forumSearchIndexing =>
      'A keresés még előkészítés alatt áll ebben a közösségben. A bejegyzések itt jelennek meg, amint elkészül.';

  @override
  String get forumNoPosts => 'Még nincsenek bejegyzések';

  @override
  String get forumNoPostsHint => 'Indíts itt elsőként beszélgetést.';

  @override
  String get forumNoSearchResults =>
      'Nem található bejegyzés a keresésed alapján';

  @override
  String get forumNoSearchResultsHint =>
      'Próbálj más szavakat, vagy töröld a címkeszűrőt.';

  @override
  String get forumCreateFirstPost => 'Az első bejegyzés létrehozása';

  @override
  String get forumOlderPosts => 'Régebbi bejegyzések';

  @override
  String get forumPostsLoadFailed => 'Nem sikerült betölteni a bejegyzéseket.';

  @override
  String get forumRetry => 'Újra';

  @override
  String get forumPostPinned => 'Rögzített';

  @override
  String get forumPostLocked => 'Zárolva';

  @override
  String get forumPostArchived => 'Archiválva';

  @override
  String get forumPostNewBadge => 'Új';

  @override
  String get forumPostStarterDeleted => 'Az eredeti üzenetet törölték.';

  @override
  String get forumPostBlockedAuthor =>
      'Bejegyzés egy általad letiltott személytől';

  @override
  String get threadBlockedAuthor => 'Szál egy általad letiltott személytől';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count új üzenet',
      one: '$count új üzenet',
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
  String get forumPostReact => 'Alapértelmezett reakció hozzáadása';

  @override
  String get forumOpenPost => 'Bejegyzés megnyitása';

  @override
  String get forumEditTags => 'Címkék szerkesztése';

  @override
  String get forumSaveTags => 'Címkék mentése';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Legfeljebb $count címkét választhatsz.',
      one: 'Legfeljebb 1 címkét választhatsz.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Bejegyzés rögzítése';

  @override
  String get forumUnpinPost => 'Bejegyzés rögzítésének feloldása';

  @override
  String get forumMarkPostRead => 'Megjelölés olvasottként';

  @override
  String get forumReportPost => 'Bejegyzés bejelentése';

  @override
  String get forumCopyPostLink => 'Link másolása';

  @override
  String get forumPostGuidelines => 'Közzétételi irányelvek';

  @override
  String get forumGuidelinesPlaceholder =>
      'Írd le, mit és hogyan lehet ide közzétenni.';

  @override
  String get forumPostTitle => 'Cím';

  @override
  String get forumPostMessage => 'Üzenet';

  @override
  String get forumPostMessagePlaceholder =>
      'Írd meg a bejegyzésed első üzenetét';

  @override
  String get forumPostMediaPlaceholder => 'Képaláírás hozzáadása';

  @override
  String get forumPostTags => 'Címkék';

  @override
  String get forumPostTagsRequired => 'Címkék (kötelező)';

  @override
  String get forumPostAddMedia => 'Média hozzáadása';

  @override
  String get forumPostAddFile => 'Fájl hozzáadása';

  @override
  String get forumPostRemoveAttachment => 'Melléklet eltávolítása';

  @override
  String get forumPostSubmit => 'Közzététel';

  @override
  String get forumPostTitleRequired => 'Adj címet a bejegyzésednek.';

  @override
  String get forumPostMediaRequired =>
      'Adj hozzá legalább egy képet vagy videót, hogy itt közzétehesd a bejegyzést.';

  @override
  String get forumPostContentRequired =>
      'Írj egy üzenetet, vagy adj hozzá egy fájlt.';

  @override
  String get forumSortLatestActivity => 'Legutóbb aktív';

  @override
  String get forumSortCreationTime => 'Közzététel dátuma';

  @override
  String get forumLayoutList => 'Listanézet';

  @override
  String get forumLayoutGallery => 'Galérianézet';

  @override
  String get forumNewPostsUnread => 'Új bejegyzések jelzése olvasatlanként';

  @override
  String get forumNewPostsUnreadDescription =>
      'A csatorna olvasatlannak jelölése, amikor valaki bejegyzést hoz létre.';

  @override
  String get forumPostSlowmode => 'Lassú mód bejegyzésekhez';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Várakozási idő a bejegyzések létrehozása között. A(z) „$bypassSlowmodePermissionLabel” engedéllyel rendelkezők megkerülhetik.';
  }

  @override
  String get forumMessageSlowmode => 'Lassú mód üzenetekhez a bejegyzésekben';

  @override
  String get forumMessageSlowmodeDescription =>
      'Az új bejegyzések üzeneteire alkalmazott lassú mód.';

  @override
  String get forumDefaultAutoArchive => 'Elrejtés inaktivitás után';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Az új bejegyzések ennyi idő tétlenség után archiválódnak.';

  @override
  String get forumDefaultReaction => 'Alapértelmezett reakció';

  @override
  String get forumSetDefaultReaction => 'Válassz egy emojit';

  @override
  String get forumChangeDefaultReaction => 'Módosítás';

  @override
  String get forumRemoveDefaultReaction => 'Eltávolítás';

  @override
  String get forumDefaultSortOrder => 'Alapértelmezett rendezési sorrend';

  @override
  String get forumDefaultLayout => 'Alapértelmezett elrendezés';

  @override
  String get forumTagMatchSetting => 'Címkeszűrő';

  @override
  String get forumTagMatchSome => 'Bármelyik kiválasztott címkének megfelel';

  @override
  String get forumTagMatchAll => 'Az összes kiválasztott címkének megfelel';

  @override
  String get forumRequireTag => 'Címkék megkövetelése';

  @override
  String get forumRequireTagDescription =>
      'Bejegyzés létrehozásakor legalább egy címkét ki kell választani.';

  @override
  String get forumHideMediaDownloads => 'Médialetöltési lehetőségek elrejtése';

  @override
  String get forumHideMediaDownloadsDescription =>
      'A letöltés, a böngészőben való megnyitás és a link másolása elrejtése a bejegyzésekben lévő képeknél és videóknál.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Címkék ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'A címkék segítenek megtalálni és szűrni a bejegyzéseket. Moderált címkéket csak moderátorok adhatnak hozzá.';

  @override
  String get forumCreateTag => 'Címke létrehozása';

  @override
  String get forumEditTag => 'Címke szerkesztése';

  @override
  String get forumSaveTag => 'Címke mentése';

  @override
  String get forumDeleteTag => 'Címke törlése';

  @override
  String get forumTagName => 'Címke neve';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emoji eltávolítása';

  @override
  String get forumTagModerated => 'Csak moderátorok adhatják hozzá';

  @override
  String get forumTagModeratedDescription =>
      'Ezt a címkét csak a szálakat kezelni tudó tagok adhatják hozzá vagy távolíthatják el.';

  @override
  String get forumTagModeratedBadge => 'Moderált';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds másodperc múlva tehetsz közzé újabb bejegyzést.',
      one: '1 másodperc múlva tehetsz közzé újabb bejegyzést.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Indítás P2P módban?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'A hang és a videó közvetlenül a résztvevők között halad, kisebb késleltetéssel. A többi résztvevő láthatja az IP-címedet. Legfeljebb $maxParticipants ember vehet részt. Aki nem tud közvetlenül csatlakozni, nem vehet részt, amíg valaki át nem vált normál hívásra.';
  }

  @override
  String get voiceP2pStartConfirm => 'Indítás P2P módban';

  @override
  String get voiceP2pStartStandard => 'Normál hívás indítása';

  @override
  String get voiceP2pJoinTitle => 'Csatlakozol egy P2P híváshoz?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Ez a hívás közvetlenül köti össze a résztvevőket. A többi résztvevő láthatja az IP-címedet. Legfeljebb $maxParticipants ember vehet részt. Ha nem tudsz közvetlenül csatlakozni, nem vehetsz részt, amíg valaki át nem vált normál hívásra.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ez a csatorna csak P2P hívásokat engedélyez. A résztvevők közvetlenül kapcsolódnak, és láthatják az IP-címedet. Legfeljebb $maxParticipants ember vehet részt. Ha nem tudsz közvetlenül csatlakozni, nem vehetsz részt.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Csatlakozás';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Ne kérdezzen újra, mindig beleegyezem';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'P2P hívásokhoz való csatlakozás automatikus elfogadása';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Csatlakozás P2P hívásokhoz rákérdezés nélkül. A többi résztvevő láthatja az IP-címedet.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Közvetlen kapcsolat. A média titkosítva van a résztvevők között.';

  @override
  String get voiceP2pSwitchToStandard => 'Átváltás normál hívásra';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'A hívás minden résztvevője átkerül egy szerveren keresztüli normál hívásba.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Nem sikerült közvetlen kapcsolatot létrehozni. Lépj ki a hívásból, vagy válts át mindenkit normál hívásra.';

  @override
  String get voiceP2pUnavailableError =>
      'A P2P hívások jelenleg nem elérhetők.';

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
      'Ez egy P2P hívás, a csatlakozáshoz a beleegyezésed szükséges.';

  @override
  String get voiceChannelFullError => 'Ez a hívás megtelt.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Erről az eszközről P2P hívásokban nem érhető el a képernyőmegosztás.';

  @override
  String get channelMenuJoinP2p => 'P2P hívás indítása';

  @override
  String get channelSettingsRtcP2pLabel => 'Csak P2P hívások';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'A résztvevők közvetlenül kapcsolódnak, és látják egymás IP-címét. Csatlakozás előtt mindenkinek bele kell egyeznie. Legfeljebb $maxParticipants ember vehet részt.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nem lehet közvetlenül kapcsolódni hozzá: $name';
  }

  @override
  String get favoritesRenameCategory => 'Kategória átnevezése';

  @override
  String get friendAcceptFailedTitle =>
      'Nem sikerült elfogadni az ismerősjelölést';

  @override
  String get friendAcceptUnavailable =>
      'Ez az ismerősjelölés már nem érhető el. Frissítsd az oldalt, és próbáld újra.';

  @override
  String get friendAcceptClaimToAccept =>
      'Fejezd be a regisztrációt az ismerősjelölések elfogadásához.';

  @override
  String get friendAcceptFailedMessage =>
      'Nem sikerült elfogadni az ismerősjelölést. Próbáld újra.';

  @override
  String get friendCancelFailedTitle =>
      'Nem sikerült visszavonni az ismerősjelölést';

  @override
  String get friendIgnoreFailedTitle =>
      'Nem sikerült figyelmen kívül hagyni az ismerősjelölést';

  @override
  String get friendIgnoreFailedMessage =>
      'Nem sikerült figyelmen kívül hagyni az ismerősjelölést. Próbáld újra.';

  @override
  String get friendRemoveFailedTitle => 'Nem sikerült eltávolítani az ismerőst';

  @override
  String get friendRemoveFailedMessage =>
      'Nem sikerült eltávolítani ezt az ismerőst. Próbáld újra.';

  @override
  String get userBlockFailedTitle => 'Nem sikerült letiltani a felhasználót';

  @override
  String get userBlockSystemAccount => 'Ez a fiók nem tiltható le.';

  @override
  String get userBlockFailedMessage =>
      'Nem sikerült letiltani a felhasználót. Próbáld újra.';

  @override
  String get userUnblockFailedTitle =>
      'Nem sikerült feloldani a felhasználó letiltását';

  @override
  String get userUnblockFailedMessage =>
      'Nem sikerült feloldani a felhasználó letiltását. Próbáld újra.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Visszavonod a(z) $userName részére küldött ismerősjelölésedet?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Valami hiba történt';

  @override
  String get errorUnexpectedTryAgain => 'Váratlan hiba történt. Próbáld újra.';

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
  String get errorMessagingPausedTitle => 'Az üzenetküldés szünetel';

  @override
  String get errorMessagingPausedMessage =>
      'Az üzenetküldés jelenleg szünetel a fiókodban. Nézd meg az e-mailjeidet: egy gyors lépés, és folytathatod.';

  @override
  String get errorFeatureDisabledTitle => 'Funkció átmenetileg letiltva';

  @override
  String get errorFeatureDisabledMessage =>
      'Ez a funkció szünetel. Próbáld újra később.';

  @override
  String get dmErrorStartConversationTitle =>
      'Nem sikerült elindítani ezt a beszélgetést';

  @override
  String get dmErrorCannotMessageMessage =>
      'Lehet, hogy nem fogad tőled üzeneteket, vagy már nincs közös közösségetek.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Ez a felhasználó már nem létezik. Frissítsd az oldalt, és próbáld újra.';

  @override
  String get dmErrorClaimMessage =>
      'Közvetlen beszélgetés indítása előtt be kell fejezned a fiókod regisztrációját.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Közvetlen beszélgetés indítása előtt meg kell erősítened az e-mail-címedet.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Túl sokan vannak ebben a csoportban';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Több személyt adtál hozzá, mint amennyit egy csoportos beszélgetés engedélyez. Távolíts el néhányat, és próbáld újra.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Elérted a csoportos beszélgetések maximális számát';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Te vagy valamelyik hozzáadandó felhasználó már elérte a nyitott csoportos beszélgetések maximális számát. Lépj ki az egyikből, majd próbáld újra.';

  @override
  String get groupDmAddFailedTitle => 'Nem sikerült hozzáadni a csoporthoz';

  @override
  String get groupDmInviteFailedTitle =>
      'Nem sikerült meghívólinket létrehozni';

  @override
  String get dmCloseFailedTitle =>
      'Nem sikerült bezárni a közvetlen beszélgetést';

  @override
  String get groupDmLeaveFailedTitle => 'Nem sikerült elhagyni a csoportot';

  @override
  String get inviteJoinFailedTitle => 'Nem sikerült csatlakozni a közösséghez';

  @override
  String get inviteErrorPausedMessage =>
      'Az adminok szüneteltetik a meghívókat – most nem tudsz csatlakozni.';

  @override
  String get inviteErrorAtCapacityTitle => 'Közösség betelt';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ez a közösség elérte a maximális taglétszámot, és jelenleg nem fogad új tagokat.';

  @override
  String get inviteErrorPresenceTitle => 'Átjárókapcsolat szükséges';

  @override
  String get inviteErrorPresenceMessage =>
      'Az ideiglenes meghívókhoz élő kapcsolatra van szükség. Ellenőrizd a kapcsolatodat, és próbáld újra.';

  @override
  String get inviteErrorBannedTitle => 'Ki vagy tiltva';

  @override
  String get inviteErrorBannedMessage =>
      'Ki lettél tiltva ebből a közösségből, és nem csatlakozhatsz.';

  @override
  String get inviteErrorIpBannedTitle => 'Az IP-címed ki van tiltva';

  @override
  String get inviteErrorIpBannedMessage =>
      'Az IP-címed ki van tiltva ebből a közösségből, ezért nem csatlakozhatsz.';

  @override
  String get inviteErrorClaimTitle => 'Fiókellenőrzés szükséges';

  @override
  String get inviteErrorClaimMessage =>
      'Először adj meg egy e-mail-címet és jelszót a fiókodhoz.';

  @override
  String get leaveCommunityFailedTitle => 'Nem sikerült elhagyni a közösséget';

  @override
  String get leaveCommunityFailedMessage =>
      'Most nem sikerült kilépni. Próbáld meg újra egy pillanat múlva.';

  @override
  String get chatSendFailedTitle => 'Az üzenet küldése sikertelen';

  @override
  String get chatSendFailedMessage => 'Próbáld meg újra elküldeni az üzenetet.';

  @override
  String get chatSendTooQuickTitle => 'Túl gyorsan küldesz üzeneteket';

  @override
  String get chatRateLimitedMessage =>
      'Lassíts – várj egy pillanatot, mielőtt újra megpróbálnád.';

  @override
  String get chatMatureContentTitle => 'Felnőtt tartalom nem engedélyezett';

  @override
  String get chatMatureContentGuildMessage =>
      'Ez a csatorna nincs felnőtt tartalomként megjelölve. Felnőtt tartalom csak a felnőtt tartalomként megjelölt csatornákon küldhető. Ha indokolt, kérj meg egy moderátort, hogy módosítsa ezt a csatornát.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Te vagy a beszélgetőpartnered letiltotta az érzékeny médiát a közvetlen üzenetekben. Ezt bármelyikőtök módosíthatja itt: $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ez a csoport nincs felnőtt tartalomként megjelölve. A csoport tulajdonosa bekapcsolhatja a Felnőtt tartalom opciót a csoportbeállításokban, ha a csoport minden tagja 18 éves vagy idősebb.';

  @override
  String get chatFileTooLargeTitle => 'Túl nagy fájlméret';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Egy vagy több feltölteni kívánt fájl meghaladja a(z) $maxSize maximális fájlméretet.';
  }

  @override
  String get chatHeavyTitle => 'Hú, ez durva';

  @override
  String get chatReactionsHeavyMessage =>
      'Ez egy elég „nehéz” üzenet. Előbb el kell távolítanod néhány reakciót, mielőtt újakat adhatnál hozzá.';

  @override
  String get chatReactionTimedOut =>
      'Az ideiglenes korlátozás alatt nem adhatsz hozzá új reakciókat.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájlt',
      one: '$count fájlt',
    );
    return 'Egyszerre legfeljebb $_temp0 tölthetsz fel. Próbáld újra kevesebb fájllal.';
  }

  @override
  String get chatEditTooQuickTitle => 'Túl gyorsan szerkeszted az üzeneteket';

  @override
  String get chatEditFailedMessage =>
      'Próbáld meg újra szerkeszteni az üzenetedet.';

  @override
  String get chatDeleteTooQuickTitle => 'Túl gyorsan törlöd az üzeneteket';

  @override
  String get chatDeleteTooQuickMessage =>
      'Várj egy pillanatot, mielőtt további üzeneteket törölsz.';

  @override
  String get chatDeleteFailedTitle => 'Nem sikerült törölni az üzenetet';

  @override
  String get chatDeleteFailedMessage => 'Próbáld meg újra törölni az üzenetet.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Nem sikerült törölni a mellékletet';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Próbáld meg újra törölni a mellékletet.';

  @override
  String get chatAltTextFailedTitle =>
      'Nem sikerült frissíteni az alternatív szöveget';

  @override
  String get chatAltTextUnknownMessage => 'Ez az üzenet már nem létezik.';

  @override
  String get chatAltTextNoPermission => 'Nem szerkesztheted ezt az üzenetet.';

  @override
  String get chatAltTextUnavailable =>
      'A szerkesztés átmenetileg nem érhető el. Próbáld újra később.';

  @override
  String get chatAltTextFailedMessage =>
      'Nem sikerült frissíteni az alternatív szöveget. Próbáld újra.';

  @override
  String get chatPinFailedTitle => 'Az üzenet rögzítése sikertelen';

  @override
  String get chatUnpinFailedTitle =>
      'Nem sikerült feloldani az üzenet rögzítését';

  @override
  String get chatPinFailedMessage => 'Hiba történt. Próbáld újra később.';

  @override
  String get chatPinBlockedMessage =>
      'Jelenleg nem tudsz kapcsolatba lépni ezzel a felhasználóval.';

  @override
  String get bookmarkLimitTitle => 'Elérted a mentett üzenetek korlátját';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentett üzenetes',
      one: '$count mentett üzenetes',
    );
    return 'Elérted a $_temp0 korlátot. Távolíts el egyet, hogy újat adhass hozzá.';
  }

  @override
  String get errorContentBlockedTitle => 'Tartalom blokkolva';

  @override
  String get errorContentBlockedMessage =>
      'A műveletet nem sikerült végrehajtani, mert a biztonsági rendszereink megjelölték. Ha úgy gondolod, ez tévedés, vedd fel a kapcsolatot az ügyfélszolgálattal.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'A műveletet nem sikerült végrehajtani, mert a biztonsági rendszereink megjelölték. Ha úgy gondolod, ez tévedés, vedd fel a kapcsolatot ennek a példánynak az adminisztrátoraival.';

  @override
  String get channelDeletedToast => 'Csatorna törölve';

  @override
  String get categoryDeletedToast => 'Kategória törölve';

  @override
  String get channelDeleteNoPermissionTitle => 'Nem törölheted';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nincs jogosultságod törölni ezt a csatornát.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nincs jogosultságod törölni ezt a kategóriát.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Már törölve';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ez a csatorna már nem létezik. Lehet, hogy már törölték.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ez a kategória már nem létezik. Lehet, hogy már törölték.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Nem sikerült törölni ezt a csatornát';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nem sikerült törölni ezt a kategóriát';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nem sikerült frissíteni a csatornajogosultságokat';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nem sikerült menteni a csatorna beállításait';

  @override
  String get emojiSlotsFullTitle => 'Nincs szabad emojihely';

  @override
  String get stickerSlotsFullTitle => 'Nincs szabad matricahely';

  @override
  String get emojiSomeFailedMessage =>
      'Nézd át ezeket a fájlokat, és próbáld újra kisebb vagy egyszerűbb képekkel.';

  @override
  String get emojiNameInvalidCharacters =>
      'Az emojinevek csak betűket, számokat és aláhúzásjeleket tartalmazhatnak.';

  @override
  String get emojiErrorGoneTitle => 'Ez az emoji már nem létezik';

  @override
  String get emojiRenameGoneMessage =>
      'Lehet, hogy törölték. A név visszaállt az eredetire.';

  @override
  String get emojiRenameNoPermissionTitle => 'Nem nevezheted át ezt az emojit';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nincs jogosultságod az emoji átnevezéséhez. A név visszaállt az eredetire.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Várj egy pillanatot, majd próbáld újra az átnevezést.';

  @override
  String get emojiRenameFailedMessage =>
      'A név visszaállt az előző értékére. Próbáld újra egy kis idő múlva.';

  @override
  String get emojiDeleteGoneMessage => 'Úgy tűnik, már törölték.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Nem törölheted ezt az emojit';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nincs jogosultságod törölni ezt az emojit.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Várj egy pillanatot, majd próbáld újra a törlést.';

  @override
  String get stickerTooLargeTitle => 'A matrica túl nagy';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'A feltöltési szolgáltatás elutasította ezt a matricát, mert nagyobb, mint $maxSize. Próbálj meg egy kisebb fájlt, egy egyszerűbb képet vagy egy rövidebb animációt.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Hiba történt a matrica előkészítése során. Próbálj meg egy másik fájlt, vagy próbáld újra később.';

  @override
  String get stickerUpdateFailedTitle =>
      'Nem sikerült frissíteni ezt a matricát';

  @override
  String get moderationTimeoutFailed =>
      'Nem sikerült ideiglenes korlátozást alkalmazni a tagra. Próbáld újra.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nem sikerült feloldani az ideiglenes korlátozást. Próbáld újra.';

  @override
  String get moderationKickFailed =>
      'Nem sikerült kirúgni a tagot. Próbáld újra.';

  @override
  String get moderationBanFailed =>
      'Nem sikerült kitiltani a tagot. Próbáld újra.';

  @override
  String get transferOwnershipFailedTitle =>
      'Nem sikerült átruházni a tulajdonjogot';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'A tulajdonjogot jelenleg nem sikerült átruházni a következő felhasználóra: $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nem sikerült visszavonni a kitiltást';

  @override
  String get voiceModerationNoPermissionTitle => 'Ezt nem teheted meg';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nincs jogosultságod ehhez a művelethez ennél a tagnál.';

  @override
  String get voiceModerationLeftTitle => 'Kilépett a hívásból';

  @override
  String get voiceModerationLeftMessage => 'Ez a tag már nincs hanghívásban.';

  @override
  String get voiceModerationUnknownMemberTitle => 'A tag nem található';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Ez a tag már nincs a közösségben. Frissítsd, és próbáld újra.';

  @override
  String get voiceJoinTimedOut =>
      'Az ideiglenes korlátozás alatt nem csatlakozhatsz.';

  @override
  String get voiceJoinClaimAccount =>
      'Fejezd be a fiókod regisztrációját, hogy csatlakozhass ehhez a hangcsatornához.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Fejezd be a fiókod regisztrációját, hogy kétszemélyes hívásokat indíthass vagy csatlakozhass hozzájuk.';

  @override
  String get voiceJoinUserLimit =>
      'Ez a hangcsatorna elérte a felhasználói korlátját. Próbáld újra később, vagy csatlakozz másik csatornához.';

  @override
  String get voiceJoinConnectionLimit =>
      'Elérted ennek a hangcsatornának a kapcsolati korlátját.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ez a hangcsatorna már nem elérhető.';

  @override
  String get avatarUploadFailedTitle => 'Nem sikerült feltölteni a profilképet';

  @override
  String get bannerUploadFailedTitle => 'Nem sikerült feltölteni a borítóképet';

  @override
  String get animatedImageUseStatic => 'Tölts fel helyette egy állóképet.';

  @override
  String get passkeyDeleteFailedTitle => 'Nem sikerült törölni a jelszókulcsot';

  @override
  String get premiumPaymentsUnavailableTitle => 'A fizetés nem elérhető';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'A fizetés átmenetileg nem érhető el. Próbáld újra egy kis idő múlva.';

  @override
  String get premiumNoSubscriptionTitle => 'Nincs aktív előfizetés';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nem találtunk aktív előfizetést ezen a fiókon. Frissítsd, majd próbáld újra.';

  @override
  String get premiumAlreadyCancelingTitle => 'Már be van állítva a lemondás';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Az előfizetésed lemondása már a számlázási időszak végére van ütemezve.';

  @override
  String get premiumNotCancelingTitle =>
      'Az előfizetés lemondása nincs ütemezve';

  @override
  String get premiumNotCancelingMessage =>
      'Az előfizetésed nincs lemondásra állítva, így nincs mit újraaktiválni.';

  @override
  String get premiumCancelFailedTitle =>
      'Nem sikerült lemondani az előfizetést';

  @override
  String get premiumCancelFailedMessage =>
      'Hiba történt az előfizetésed lemondásakor. Próbáld újra egy kis idő múlva.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nem sikerült újraaktiválni az előfizetésedet';

  @override
  String get premiumReactivateFailedMessage =>
      'Hiba történt az előfizetésed újraaktiválásakor. Próbáld újra egy kis idő múlva.';

  @override
  String get premiumRefundConfirmTitle =>
      'Visszatérítést kérsz a legutóbbi vásárlásodra?';

  @override
  String get premiumRefundConfirmBody =>
      'Ez visszatéríti a legutóbbi számlád összegét, és megszünteti a hozzá kapcsolódó előfizetést. Ezután 30 napig nem kérhetsz újabb önkiszolgáló visszatérítést.';

  @override
  String get premiumRefundConfirm => 'Vásárlás visszatérítése';

  @override
  String get premiumRefundIssuedToast =>
      'Visszatérítés elindítva. Néhány munkanapba telhet, amíg megjelenik.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Visszatérítési időszakon kívül';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'A legutóbbi vásárlásod már kívül esik a visszatérítési időszakon. Számlázási problémák esetén vedd fel a kapcsolatot az ügyfélszolgálattal.';

  @override
  String get premiumRefundCooldownTitle => 'Nemrég már kaptál visszatérítést';

  @override
  String get premiumRefundCooldownMessage =>
      'Nemrég már igénybe vettél önkiszolgáló visszatérítést. A várakozási idő letelte után kérhetsz újra.';

  @override
  String get premiumRefundNothingTitle => 'Nincs visszatéríthető tétel';

  @override
  String get premiumRefundNothingMessage =>
      'Nem találtunk visszatéríthető vásárlást ezen a fiókon.';

  @override
  String get premiumRefundFailedTitle =>
      'Nem sikerült visszatéríteni a vásárlás árát';

  @override
  String get premiumRefundFailedMessage =>
      'Valami hiba történt a visszatérítés feldolgozása során. Ha ez továbbra is előfordul, vedd fel a kapcsolatot az ügyfélszolgálattal.';

  @override
  String get premiumVerifyEmailTitle => 'Előbb erősítsd meg az e-mail-címedet';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Meg kell erősítened az e-mail-címedet, mielőtt megvásárolhatnád a(z) $productName terméket.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'A fizetés nem elérhető';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Ennél a fióknál le van tiltva a fizetés. Ha segítségre van szükséged, írj erre a címre: $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Ennél a fióknál le van tiltva a fizetés.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nem sikerült csatlakozni ehhez: $domain. Ellenőrizd az internetkapcsolatot, és próbáld újra.';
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
