// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class FluxerLocalizationsFi extends FluxerLocalizations {
  FluxerLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get chatJumpToPresent => 'Siirry nykyhetkeen';

  @override
  String get chatViewingOlderMessages => 'Katselet vanhempia viestejä';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Siirry ensimmäiseen lukemattomaan viestiin';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Merkitse luetuksi';

  @override
  String get chatNewMessagesBarMarkRead => 'Merkitse luetuksi';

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

    return '$unreadCountString+ uutta viestiä $compactTime alkaen';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount uutta viestiä',
      one: '$unreadCount uusi viesti',
    );
    return '$_temp0 $compactTime alkaen';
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

    return '$unreadCountString+ uutta viestiä $shortTime alkaen';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount uutta viestiä',
      one: '$unreadCount uusi viesti',
    );
    return '$_temp0 $shortTime alkaen';
  }

  @override
  String get reconnectingBody =>
      'Jotain on vialla tässä instanssissa.\nPitäisi korjaantua hetken kuluttua!';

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
  String get gatewayReconnectingToast => 'Yhdistetään uudelleen…';

  @override
  String get gatewayReconnectTryAgain => 'Yritä uudelleen';

  @override
  String get gatewayConnectedToast => 'Yhdistetty';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Olet offline-tilassa. Fluxer yhdistää uudelleen, kun olet taas verkossa.';

  @override
  String get sessionExpiredToast =>
      'Istuntosi on vanhentunut. Kirjaudu sisään uudelleen.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Tilisi poistetaan $date. Jos kirjaudut sisään ennen sitä, poisto peruuntuu.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Tilisi on ajastettu poistettavaksi. Jos kirjaudut sisään ennen poistopäivää, poisto peruuntuu.';

  @override
  String get accountDeletionImmediateNotice =>
      'Poistamme tiliäsi nyt. Jos tililläsi on sähköpostiosoite, lähetämme sinulle sähköpostia, kun poisto on valmis.';

  @override
  String get accountDeletionImmediateNoticeNoEmail => 'Poistamme tiliäsi nyt.';

  @override
  String get accountDisabledNotice =>
      'Tilisi on poistettu käytöstä. Kirjaudu uudelleen sisään, kun haluat käyttää sitä.';

  @override
  String splashStartupFailed(String error) {
    return 'Käynnistys epäonnistui: $error';
  }

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get splashConnectionLost => 'Yhteys katkesi';

  @override
  String get splashViewOnStatusPage => 'Näytä tilasivulla';

  @override
  String get splashConnectionIssuesPrompt => 'Yhteysongelmia?';

  @override
  String get splashStatusPageLink => 'Tilasivu';

  @override
  String get splashReadIncident => 'Lue tapahtumasta';

  @override
  String get splashIncidentHistory => 'Tapahtumahistoria';

  @override
  String get nagbarLearnMore => 'Lue lisää';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Huoltokatko alkaa $localizedTime. Arvioitu kesto: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Huoltokatko käynnissä. Arvioitu kesto: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Huoltokatko on päättynyt.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hei $displayName, viimeistele tilisi rekisteröinti, jotta et menetä käyttöoikeuttasi.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hei $displayName, vahvista sähköpostiosoitteesi.';
  }

  @override
  String get verificationResendEmail => 'Lähetä sähköposti uudelleen';

  @override
  String get verificationEmailSent =>
      'Vahvistussähköposti lähetetty. Tarkista saapuneet-kansiosi.';

  @override
  String get verificationEmailRateLimited =>
      'Olet pyytänyt liian monta vahvistussähköpostia. Odota hetki ja yritä uudelleen.';

  @override
  String get nagbarOpenSettings => 'Avaa asetukset';

  @override
  String get systemPermissionSettingsTitle => 'Ota käyttöön lupa';

  @override
  String get systemPermissionSettingsOpenSettings => 'Avaa asetukset';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName ei pääse käyttämään mikrofonia. Voit ottaa sen käyttöön laitteesi yksityisyysasetuksissa.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName ei pääse käyttämään kameraasi. Voit ottaa sen käyttöön laitteesi yksityisyysasetuksissa.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName ei pääse käyttämään kuvakirjastoasi. Voit ottaa sen käyttöön laitteesi yksityisyysasetuksista.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName ei saa lähettää ilmoituksia. Voit ottaa sen käyttöön laitteesi asetuksista.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Tilauksesi uusiminen epäonnistui, mutta sinulla on vielä pääsy $productName etuihin $graceDate asti. Toimi nyt, tai menetät kaikki edut.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName-tilauksesi uusiminen epäonnistui. Säilytät $productName-etusi $graceDate asti.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Tilauksesi $productName on päättynyt. Uusi tilaus nyt säilyttääksesi edut.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productName-tilauksesi on päättynyt.';
  }

  @override
  String get nagbarManageSubscription => 'Hallinnoi tilausta';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Tervetuloa $productFullName:een. Tutustu $productName-etuusiisi ja hallinnoi tilaustasi.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Katso $productName-ominaisuudet';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Sinulla on uusi lahjakoodi odottamassa lahjavarastossasi.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Sinulla on $count uutta lahjakoodia odottamassa lahjainventaariossasi.';
  }

  @override
  String get nagbarViewGiftInventory => 'Näytä lahjavarasto';

  @override
  String get nagbarVisionaryMfa =>
      'Ota kaksivaiheinen tunnistautuminen käyttöön suojataksesi Visionary-tilisi.';

  @override
  String get nagbarEnableMfa => 'Ota 2FA käyttöön';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Ota käyttöön ilmoitukset, niin et missaa viestejä ja mainintoja.';

  @override
  String get nagbarEnableNotifications => 'Ota ilmoitukset käyttöön';

  @override
  String get email => 'Sähköposti';

  @override
  String get emailInvalid => 'Anna kelvollinen sähköpostiosoite.';

  @override
  String get password => 'Salasana';

  @override
  String get forgotPassword => 'Unohditko salasanasi?';

  @override
  String get logIn => 'Kirjaudu sisään';

  @override
  String get logInWithPasskey => 'Kirjaudu sisään tunnusavaimella';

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
          'Kirjautumalla sisään hyväksyt <terms>käyttöehdot</terms> ja <privacy>tietosuojakäytännön</privacy>.',
      'terms': 'Kirjautumalla sisään hyväksyt <terms>käyttöehdot</terms>.',
      'other':
          'Kirjautumalla sisään hyväksyt <privacy>tietosuojakäytännön</privacy>.',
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
    return 'Jatka tunnuksella $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Kirjaudu sisään organisaatiosi kertakirjautumispalvelun kautta.';

  @override
  String get failedToStartSso => 'SSO-kirjautumisen aloitus epäonnistui';

  @override
  String get ssoCancelled => 'SSO-kirjautuminen peruutettiin';

  @override
  String preferSso(String provider) {
    return 'Haluatko käyttää SSO:ta? Jatka tunnuksella $provider.';
  }

  @override
  String get needAccountPrompt => 'Tarvitsetko tilin? ';

  @override
  String get register => 'Rekisteröidy';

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
  String get orDivider => 'TAI';

  @override
  String get cancel => 'Peruuta';

  @override
  String get ipAuthCheckEmail => 'Tarkista sähköpostisi';

  @override
  String ipAuthDescription(String email) {
    return 'Lähetimme sähköpostitse linkin tämän kirjautumisen valtuuttamiseksi. Avaa postilaatikkosi osoitteessa $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Yhteys katkesi';

  @override
  String get ipAuthConnectionLostDescription =>
      'Yhteys katkesi valtuutusta odotellessa. Yritä uudelleen.';

  @override
  String get ipAuthLinkExpired => 'Kirjautumislinkki vanhentui';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Tämä valtuutuslinkki vanhentui. Kirjaudu sisään uudelleen.';

  @override
  String get ipAuthResendEmail => 'Lähetä sähköposti uudelleen';

  @override
  String get ipAuthResent => 'Lähetetty uudelleen';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Takaisin';

  @override
  String get next => 'Seuraava';

  @override
  String get create => 'Luo';

  @override
  String get mfaTitle => 'Kaksivaiheinen todennus';

  @override
  String get mfaChooseMethod => 'Valitse vahvistusmenetelmä';

  @override
  String get mfaMethodTotp => 'Tunnistussovellus';

  @override
  String get mfaMethodWebauthn => 'Turva-avain / pääsyavain';

  @override
  String get mfaTotpDescription =>
      'Syötä 6-numeroinen koodi tunnistussovelluksestasi tai yksi varmuuskoodistasi.';

  @override
  String get mfaCodeLabel => 'Koodi';

  @override
  String get mfaTryAnotherMethod => 'Kokeile toista menetelmää';

  @override
  String get mfaPasskeyUnavailable =>
      'Tämän instanssin pääsyavaimet eivät toimi tässä sovelluksessa, eikä tililläsi ole muuta vahvistustapaa. Kirjaudu sen sijaan sisään verkossa.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Käytä mieluummin turva-avainta tai pääsyavainta';

  @override
  String get mfaUseBackupCode => 'Käytä varakoodia';

  @override
  String get mfaUseAuthenticatorCode => 'Käytä tunnistussovelluksen koodia';

  @override
  String get accountSelectorTitle => 'Valitse tili';

  @override
  String get accountSelectorDescription =>
      'Valitse tili jatkaaksesi tai lisää toinen.';

  @override
  String get accountAdd => 'Lisää tili';

  @override
  String get accountRemoveDescription =>
      'Tämä poistaa tallennetun istunnon tältä tililtä.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Kirjaudutaanko ulos tililtä $identifier?';
  }

  @override
  String get accountExpired => 'Vanhentunut';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Istuntosi tilille $name vanheni. Kirjaudu uudelleen.';
  }

  @override
  String get accountManageTitle => 'Hallinnoi tilejä';

  @override
  String get accountSwitchFailed =>
      'Tilien vaihtaminen epäonnistui. Yritä uudelleen.';

  @override
  String get profileTabMenuSwitchAccounts => 'Vaihda tiliä';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Aseta tila';

  @override
  String get statusOnlineStatusSection => 'Online-tila';

  @override
  String get statusOnline => 'Paikalla';

  @override
  String get statusIdle => 'Inaktiivinen';

  @override
  String get statusDnd => 'Älä häiritse';

  @override
  String get statusInvisible => 'Näkymätön';

  @override
  String get statusOffline => 'Poissa verkosta';

  @override
  String get statusUntilIChangeIt => 'Kunnes muutan sen';

  @override
  String get statusDontClear => 'Älä tyhjennä';

  @override
  String get statusFor10Seconds => '10 sekunniksi';

  @override
  String get statusClearAfter10Seconds => '10 sekuntia';

  @override
  String get statusClearAfter15Minutes => '15 minuuttia';

  @override
  String get statusClearAfter30Minutes => '30 minuuttia';

  @override
  String get statusClearAfter1Hour => '1 tunti';

  @override
  String get statusClearAfter3Hours => '3 tuntia';

  @override
  String get statusClearAfter4Hours => '4 tuntia';

  @override
  String get statusClearAfter8Hours => '8 tuntia';

  @override
  String get statusClearAfter24Hours => '24 tuntia';

  @override
  String get statusClearAfter3Days => '3 päivää';

  @override
  String get statusDndDescription => 'Et saa ilmoituksia työpöytäsovellukseen';

  @override
  String get statusInvisibleDescription => 'Näyt offline-tilassa';

  @override
  String get customStatusSetTitle => 'Aseta mukautettu tila';

  @override
  String get customStatusCurrentHint => 'Mukautettu tila';

  @override
  String get customStatusClear => 'Tyhjennä oma tila';

  @override
  String get customStatusPlaceholder => 'Mitä kuuluu?';

  @override
  String get customStatusChooseEmoji => 'Valitse emoji';

  @override
  String get customStatusClearAfter => 'Tyhjennä ajan kuluttua';

  @override
  String get customStatusSave => 'Tallenna';

  @override
  String get accountActive => 'Aktiivinen tili';

  @override
  String get signOut => 'Kirjaudu ulos';

  @override
  String get suspendedTemporaryTitle => 'Tili estetty';

  @override
  String get suspendedBannedTitle => 'Tili jäädytetty pysyvästi';

  @override
  String get suspendedClosedTitle => 'Tili suljettu';

  @override
  String get suspendedWhatHappened => 'Mitä tapahtui';

  @override
  String get suspendedWhy => 'Miksi';

  @override
  String get suspendedHowWeDecided => 'Miten päätimme';

  @override
  String get suspendedHowToAppeal => 'Näin valitat päätöksestä';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Tiimimme huomautus: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Päätöksen tunnus: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Sääntö: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jos uskot, että teimme virheen, lähetä sähköpostia osoitteeseen $email ja mainitse käyttäjänimesi.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jos uskot, että teimme virheen, lähetä sähköpostia osoitteeseen $email viimeistään $deadline. Mainitse päätöksen tunnus ja käyttäjänimesi. Valittaminen on maksutonta, ja ihminen käy jokaisen valituksen läpi.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jos uskot, että teimme virheen, lähetä sähköpostia osoitteeseen $email viimeistään $deadline. Lähetä viesti tilisi sähköpostiosoitteesta, jos voit, ja mainitse päätöksen tunnus. Valittaminen on maksutonta, ja ihminen käy jokaisen valituksen läpi.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Jos haluat pyytää meitä poistamaan tilisi ja tietosi, lähetä sähköpostia osoitteeseen $email tilisi sähköpostiosoitteesta.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Jos haluat pyytää meitä poistamaan tilisi ja tietosi, lähetä sähköpostia osoitteeseen $email ja mainitse käyttäjänimesi.';
  }

  @override
  String get suspendedBackToLogin => 'Takaisin kirjautumiseen';

  @override
  String get forgotPasswordTitle => 'Unohditko salasanasi?';

  @override
  String get forgotPasswordDescription =>
      'Anna sähköpostiosoitteesi, niin lähetämme sinulle linkin salasanan vaihtamista varten.';

  @override
  String get forgotPasswordSubmit => 'Lähetä linkki salasanan vaihtamiseen';

  @override
  String get forgotPasswordSentTitle => 'Tarkista sähköpostisi';

  @override
  String get forgotPasswordSentDescription =>
      'Olemme lähettäneet ohjeet salasanan vaihtamiseksi sähköpostiosoitteeseesi. Tarkista postilaatikkosi ja seuraa linkkiä salasanan vaihtamiseksi.';

  @override
  String get forgotPasswordBackToLogin => 'Palaa kirjautumiseen';

  @override
  String get resetPasswordTitle => 'Aseta uusi salasana';

  @override
  String get resetPasswordDescription =>
      'Syötä uusi salasanasi alla oleviin kenttiin suorittaaksesi salasanan vaihtamisen.';

  @override
  String get resetPasswordNewPassword => 'Uusi salasana';

  @override
  String get resetPasswordConfirm => 'Vahvista uusi salasana';

  @override
  String get resetPasswordSubmit => 'Palauta salasana';

  @override
  String get resetPasswordMismatch => 'Salasanat eivät täsmää.';

  @override
  String get recoverAccountTitle => 'Palauta tilisi';

  @override
  String get recoverAccountDescription =>
      'Syötä käyttäjänimesi ja palautusavaimesi palautuspaketistasi ja valitse sitten uusi salasana.';

  @override
  String get recoverAccountNoKit =>
      'Ei palautussarjaa? Pyydä tämän instanssin ylläpitäjältä linkkiä salasanan vaihtamiseksi.';

  @override
  String get recoveryKitTitle => 'Palautussarjanne';

  @override
  String get recoveryKitCreatedDescription =>
      'Jos unohdat salasanasi, tämä paketti on ainoa tapa päästä takaisin tilillesi. Säilytä se turvallisessa paikassa, kuten salasananhallintaohjelmassa tai tulosteena.';

  @override
  String get recoveryKitReplacedDescription =>
      'Vanha palautussarja ei toimi enää. Säilytä tämä uusi turvallisessa paikassa.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Salasanasi on nollattu. Vanha palautussarjasi ei toimi enää. Säilytä tämä uusi turvallisessa paikassa.';

  @override
  String get recoveryKitWarning =>
      'Kuka tahansa tällä avaimella voi nollata salasanasi. Älä koskaan jaa sitä.';

  @override
  String get recoveryKitKeyLabel => 'Palautusavain';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName-palautussarja';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Säilytä tämä sivu turvallisessa paikassa. Jos unohdat salasanasi, voit käyttää sitä kirjautuaksesi takaisin tilillesi. Kuka tahansa, jolla on tämä palautusavain, voi nollata salasanasi, joten älä koskaan jaa sitä.';

  @override
  String get recoveryKitInstanceLabel => 'Instanssi';

  @override
  String get recoveryKitCreatedAtLabel => 'Luotu';

  @override
  String get recoveryKitQrCaption =>
      'Skannaa avataksesi palautussivun täytettyine tietojesi kanssa.';

  @override
  String get recoveryKitStepsTitle => 'Näin palautat tilisi';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Siirry osoitteeseen $recoverUrl tai skannaa QR-koodi.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Syötä käyttäjänimesi ja tämä palautusavain.';

  @override
  String get recoveryKitStepPassword =>
      'Valitse uusi salasana. Saat uuden palautussarjan, ja tämä lakkaa toimimasta.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Varmuuskopion kaksivaiheiset koodit';

  @override
  String get recoveryKitBackupCodesNote =>
      'Jokainen koodi toimii kerran autentikointisovelluksesi sijasta.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Varmuuskoodien lataaminen epäonnistui.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Sisällytä kaksivaiheisen tunnistautumisen varakoodini tallennettuun kuvaan';

  @override
  String get recoveryKitCopy => 'Kopioi';

  @override
  String get recoveryKitCopied => 'Palautusavain kopioitu';

  @override
  String get recoveryKitSaveImage => 'Tallenna kuva';

  @override
  String get recoveryKitSaved => 'Palautuspaketti tallennettu';

  @override
  String get recoveryKitSavedToPhotos => 'Palautuspaketti tallennettu kuviin';

  @override
  String get recoveryKitSaveFailed =>
      'Palautuspakettia ei voitu tallentaa. Yritä uudelleen tai kopioi avain.';

  @override
  String get recoveryKitAcknowledge =>
      'Olen tallentanut palautussarjani turvalliseen paikkaan';

  @override
  String get recoveryKitCreateFailed =>
      'Et voitu luoda palautussarjaasi. Voit luoda sen myöhemmin tiliasetuksistasi.';

  @override
  String get recoveryKitSectionTitle => 'Palautussarja';

  @override
  String get recoveryKitSectionDescription =>
      'Mahdollistaa salasanasi nollaamisen, jos unohdat sen.';

  @override
  String get recoveryKitNone => 'Sinulla ei ole vielä palautussarjaa';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Luotu $time';
  }

  @override
  String get recoveryKitCreate => 'Luo palautussarja';

  @override
  String get recoveryKitCreateNew => 'Luo uusi paketti';

  @override
  String get recoveryKitReplaceTitle => 'Luo uusi palautussarja?';

  @override
  String get recoveryKitReplaceDescription =>
      'Nykyinen pakettisi lakkaa toimimasta heti, kun uusi luodaan.';

  @override
  String get recoveryKitReminderTitle => 'Tallenna palautussarja';

  @override
  String get recoveryKitReminderBody =>
      'Tililläsi ei ole sähköpostiosoitetta. Jos unohdat salasanasi, palautussarja on ainoa tapa päästä takaisin sisään. Se vie vain minuutin.';

  @override
  String get registerUsernameSignInHint =>
      'Kirjaudut sisään tällä käyttäjänimellä. Valitse sellainen, jonka muistat.';

  @override
  String get registerUsernameTaken => 'Tämä käyttäjänimi on jo käytössä';

  @override
  String get registerUsernameAvailable => 'Tämä käyttäjänimi on vapaana';

  @override
  String get claimAccountUsernameDescription =>
      'Lunasta tilisi valitsemalla käyttäjänimi ja salasana. Kirjaudut niillä sisään, joten valitse sellaiset, jotka muistat.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Tiliäsi ei ole vielä lunastettu. Ilman käyttäjätunnusta ja salasanaa et voi kirjautua sisään muilta laitteilta ja saatat menettää pääsyn tiliisi. Lunasta tilisi nyt varmistaaksesi sen.';

  @override
  String get registerTitle => 'Luo tili';

  @override
  String get registerDisplayName => 'Näyttönimi (valinnainen)';

  @override
  String get registerDisplayNameHint => 'Millä nimellä sinua kutsutaan?';

  @override
  String get registerUsername => 'Käyttäjänimi (valinnainen)';

  @override
  String get registerUsernameHint =>
      'Jätä tyhjäksi, jos haluat satunnaisen käyttäjänimen';

  @override
  String get registerUsernameTagHint =>
      '4-numeroinen tunniste lisätään automaattisesti yksilöllisyyden varmistamiseksi';

  @override
  String get registerDateOfBirth => 'Syntymäaika';

  @override
  String get registerDateOfBirthDone => 'Valmis';

  @override
  String get registerDateOfBirthNotSet => 'Ei asetettu';

  @override
  String get registerMonth => 'Kuukausi';

  @override
  String get registerDay => 'Päivä';

  @override
  String get registerYear => 'Vuosi';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Hyväksyn <terms>käyttöehdot</terms> ja <privacy>tietosuojakäytännön</privacy>',
      'terms': 'Hyväksyn <terms>käyttöehdot</terms>',
      'other': 'Hyväksyn <privacy>tietosuojakäytännön</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Hyväksyn, että tämä instanssi ei suvaitse lainkaan loukkaavaa sisältöä tai häiriköiviä käyttäjiä ja että sen ylläpitäjät voivat poistaa näitä sääntöjä rikkovaa sisältöä ja tilejä.';

  @override
  String get registerConfirmPassword => 'Vahvista salasana';

  @override
  String get registerSubmit => 'Luo tili';

  @override
  String get registerHaveAccount => 'Onko sinulla jo tili? ';

  @override
  String get registerPendingApproval =>
      'Tilipyyntösi odottaa hyväksyntää. Voit kirjautua sisään, kun ylläpitäjä on hyväksynyt sen.';

  @override
  String get registerClosed =>
      'Rekisteröityminen on tällä hetkellä suljettu. Luo tili käyttämällä ylläpitäjältä saatua rekisteröitymislinkkiä.';

  @override
  String get passkeyNoCredentials =>
      'Tälle sovellukselle ei löytynyt passkey-tunnuksia. Kirjaudu sisään sähköpostilla ja salasanalla.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Tällä laitteella ei ole pääsyavainta tälle tilille. Käytä laitetta tai salasanojen hallintaa, johon tallensit sen.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkey-tunnuksia ei tueta tällä laitteella.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkey-tunnuksia ei ole määritetty tälle sovellukselle. Kirjaudu sisään sähköpostilla ja salasanalla.';

  @override
  String get passkeyTimeout =>
      'Passkey-tunnistautuminen aikakatkaistiin. Yritä uudelleen.';

  @override
  String get passkeyFailed =>
      'Salasanatunnuksen tunnistautuminen epäonnistui. Yritä uudelleen.';

  @override
  String get errorUnableToCreateAccount =>
      'Tilin luominen ei onnistunut. Yritä uudelleen.';

  @override
  String get errorUnableToSignIn =>
      'Kirjautuminen ei onnistu tällä hetkellä. Yritä uudelleen.';

  @override
  String get errorServiceUnavailable =>
      'Tämä instanssi ei ole väliaikaisesti käytettävissä. Yritä uudelleen hetken kuluttua.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Virheellinen sähköpostiosoite tai salasana.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Virheellinen käyttäjänimi tai salasana.';

  @override
  String get errorUnableToSendResetLink =>
      'Nollauslinkin lähettäminen ei onnistunut. Yritä uudelleen.';

  @override
  String get errorUnableToResetPassword =>
      'Salasanan nollaaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get embedInviteJoin => 'Liity yhteisöön';

  @override
  String get embedInviteGoTo => 'Siirry yhteisöön';

  @override
  String embedInviteOnline(String count) {
    return '$count verkossa';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount jäsentä',
      one: '$formattedCount jäsen',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Tuntematon kutsu';

  @override
  String get embedInviteUnknownSubtitle => 'Pyydä uutta kutsua.';

  @override
  String get embedInviteUnavailable => 'Kutsu ei ole käytettävissä';

  @override
  String get embedInviteJoinGroup => 'Liity ryhmään';

  @override
  String get embedInviteAlreadyJoined => 'Olet jo jäsen';

  @override
  String get embedInviteDisabled => 'Kutsut poissa käytöstä';

  @override
  String get embedInvitePaused => 'Kutsut tähän yhteisöön on keskeytetty.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName havaitsi mahdollisen hyökkäyksen, joten uudet käyttäjät eivät voi liittyä juuri nyt.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Yhteisö on keskeyttänyt kutsut. Voit yrittää myöhemmin uudelleen.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName havaitsi mahdollisen hyökkäyksen tässä yhteisössä. Kutsut on keskeytetty, joten uudet käyttäjät eivät voi liittyä juuri nyt.';
  }

  @override
  String get inviteAcceptTitle => 'Sinut on kutsuttu liittymään';

  @override
  String get inviteAcceptJoinButton => 'Liity yhteisöön';

  @override
  String get inviteAcceptGoToButton => 'Siirry yhteisöön';

  @override
  String get inviteAcceptInvitesPaused => 'Kutsut keskeytetty';

  @override
  String get inviteAcceptNotFoundTitle => 'Kutsu virheellinen';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Tämä kutsu saattaa olla vanhentunut tai virheellinen.';

  @override
  String get invalidDeepLinkTitle => 'Linkkiä ei voitu avata';

  @override
  String get invalidDeepLinkDescription =>
      'Tämä linkki saattaa olla rikki, saatavilla vain verkossa tai sinulla ei ehkä ole siihen käyttöoikeutta. Tarkista linkki ja yritä uudelleen.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Siirry etusivulle';

  @override
  String get inviteAcceptJoinGroupButton => 'Liity ryhmään';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Sinut on kutsunut ryhmäkeskusteluun $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'joku';

  @override
  String get mentionUnknownChannel => 'tuntematon-kanava';

  @override
  String get channelAccessDeniedTitle => 'Kanavan käyttö estetty';

  @override
  String get channelAccessDeniedDescription =>
      'Sinulla ei ole pääsyä kanavalle, jolle tämä viesti lähetettiin.';

  @override
  String get messageJumpLinkNoAccess => 'Ei käyttöoikeutta';

  @override
  String get okay => 'Selvä';

  @override
  String get embedThemeTitle => 'Jaettu teema';

  @override
  String get embedThemeWebOnly =>
      'Voit tuoda teemoja vain verkossa tai työpöydällä.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (elämänikäinen $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää $productName -käyttöaikaa',
      one: '1 päivä $productName -käyttöaikaa',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viikkoa palvelua $productName',
      one: '1 viikko palvelua $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuukautta $productName',
      one: '1 kuukausi $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vuotta $productName',
      one: '1 vuosi $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Lähettäjä: $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Lunasta lahjasi napsauttamalla!';

  @override
  String get embedGiftAlreadyRedeemed => 'Jo lunastettu';

  @override
  String get embedGiftClaimAccountHelp =>
      'Viimeistele tilisi rekisteröinti, jotta voit lunastaa tämän lahjan.';

  @override
  String get embedGiftClaim => 'Lunasta lahja';

  @override
  String get embedGiftClaimAccount => 'Viimeistele rekisteröinti lunastaaksesi';

  @override
  String get embedGiftUnknownTitle => 'Tuntematon lahja';

  @override
  String get embedGiftUnknownSubtitle =>
      'Tämä lahjakoodi on virheellinen tai jo käytetty.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Lunasta lahjasi aktivoidaksesi $productName -tilauksesi!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Tämä lahja on jo lunastettu.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Tätä lahjaa ei voi lunastaa iOS-sovelluksessa. Voit lunastaa sen työpöytäsovelluksessa.';

  @override
  String get giftAcceptMaybeLater => 'Ehkä myöhemmin';

  @override
  String get giftRedeemedToast => 'Lahja lunastettu!';

  @override
  String get giftRedeemInvalidTitle => 'Virheellinen lahjakoodi';

  @override
  String get giftRedeemInvalidMessage =>
      'Koodi on virheellinen tai jo käytetty.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Lahja on jo lunastettu';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Tämä koodi on jo lunastettu.';

  @override
  String get giftRedeemNotFoundTitle => 'Lahjaa ei löydy';

  @override
  String get giftRedeemNotFoundMessage => 'Koodia ei ole olemassa.';

  @override
  String get giftRedeemFailedTitle => 'Lahjan lunastus epäonnistui';

  @override
  String get giftRedeemFailedMessage =>
      'Lahjan lunastus epäonnistui. Yritä uudelleen.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Tämän lahjan lunastus ei onnistu';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary-tilit eivät voi lunastaa Plutonium-lahjoja. Kopioi linkki ja jaa se ystävällesi sen sijaan.';

  @override
  String get giftCopyLink => 'Kopioi lahjalinkki';

  @override
  String get privacySettings => 'Tietosuoja-asetukset';

  @override
  String get privacyDirectMessages => 'Yksityisviestit';

  @override
  String get privacyDirectMessagesDescription =>
      'Salli muiden yhteisön jäsenten suorat viestit tähän yhteisöön';

  @override
  String get privacyBotDirectMessages => 'Bottien yksityisviestit';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Salli tämän yhteisön botteja lähettää sinulle suoria viestejä';

  @override
  String get privacyMutualDmsDisabled =>
      'Yhteisön ylläpitäjät ovat poistaneet käytöstä suorien viestien vastaanottamisen vain tämän yhteisön keskinäisiltä jäseniltä.';

  @override
  String get communityDebug => 'Yhteisön virheenkorjaus';

  @override
  String get copiedToClipboard => 'Kopioitu leikepöydälle';

  @override
  String get notificationSettings => 'Ilmoitusasetukset';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Mykistä $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Yhteisön mykistäminen estää lukemattomien merkkien ja ilmoitusten ilmestymisen, ellet ole mainittu';

  @override
  String get notificationCommunitySettings => 'Yhteisön ilmoitusasetukset';

  @override
  String get notificationAllMessages => 'Kaikki viestit';

  @override
  String get notificationOnlyMentions => 'Vain maininnat';

  @override
  String get notificationNothing => 'Ei mitään';

  @override
  String get notificationSuppressEveryone =>
      'Estä @everyone- ja @here-maininnat';

  @override
  String get notificationSuppressRoles => 'Vaimenna kaikki roolimerkinnät';

  @override
  String get notificationMobilePush => 'Mobiili-ilmoitukset';

  @override
  String get notificationOverrides => 'Ilmoitusten ohitukset';

  @override
  String get notificationSelectChannel => 'Valitse kanava tai kategoria';

  @override
  String get notificationOnlyAtMentions => 'Vain @maininnat';

  @override
  String get notificationMuteChannel => 'Mykistä kanava';

  @override
  String get notificationUnmuteChannel => 'Poista kanavan mykistys';

  @override
  String get notificationUseCategoryDefault =>
      'Käytä kategorian oletusasetusta';

  @override
  String get notificationUseCommunityDefault =>
      'Käytä yhteisön oletusasetuksia';

  @override
  String get notificationNoCategory => 'Ei kategoriaa';

  @override
  String get dmMarkAsRead => 'Merkitse luetuksi';

  @override
  String get dmMuteConversation => 'Mykistä yksityisviesti';

  @override
  String get dmUnmuteConversation => 'Poista yksityisviestin mykistys';

  @override
  String get dmPinDm => 'Kiinnitä yksityisviesti';

  @override
  String get dmUnpinDm => 'Poista yksityisviestin kiinnitys';

  @override
  String get dmAlwaysShowInSidebar => 'Näytä aina sivupalkissa';

  @override
  String get dmRemoveFromAlwaysShown => 'Poista aina näytettävistä';

  @override
  String get dmCloseDm => 'Sulje yksityisviesti';

  @override
  String get dmCloseDmConfirmTitle => 'Sulje yksityisviesti';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Haluatko varmasti sulkea yksityisviestisi käyttäjän $username kanssa? Voit avata sen uudelleen myöhemmin.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Poistetaanko viestisi tästä keskustelusta?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Tämä poistaa pysyvästi kaikki viestit, jotka olet lähettänyt tässä keskustelussa. Toimintoa ei voi kumota.';

  @override
  String get dmCopyChannelId => 'Kopioi kanavan tunnus';

  @override
  String get dmChannelIdCopied => 'Kanavan tunnus kopioitu';

  @override
  String get dmCopyUserId => 'Kopioi käyttäjätunnus';

  @override
  String get dmUserIdCopied => 'Käyttäjätunnus kopioitu';

  @override
  String get dmViewProfile => 'Näytä profiili';

  @override
  String get dmVoiceCall => 'Aloita äänipuhelu';

  @override
  String get incomingVoiceCallTitle => 'Saapuva äänipuhelu';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Vastaa';

  @override
  String get incomingVoiceCallDecline => 'Hylkää';

  @override
  String get incomingVoiceCallLabel => 'Saapuva puhelu';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ohita';

  @override
  String get directVoiceCallNotEligible =>
      'Tätä puhelua ei voi aloittaa juuri nyt. Yritä uudelleen hetken kuluttua.';

  @override
  String get voiceJoinCallFailed =>
      'Yhteyttä tähän puheluun ei voitu muodostaa. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Puheluun ei voitu liittyä. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Puhelun tilapäivitys palvelimelle epäonnistui. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get dmAddNote => 'Lisää muistiinpano';

  @override
  String get dmEditGroup => 'Muokkaa ryhmää';

  @override
  String get dmInviteToCommunity => 'Kutsu yhteisöön';

  @override
  String get dmBlock => 'Estä';

  @override
  String get dmLeaveGroup => 'Poistu ryhmästä';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Kutsu yhteisöön $communityName lähetetty';
  }

  @override
  String get dmInviteSendFailed => 'Kutsua ei voitu lähettää. Yritä uudelleen.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäsentä',
      one: '$count jäsen',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => '15 minuutiksi';

  @override
  String get dmMuteFor30Min => '30 minuutiksi';

  @override
  String get dmMuteFor1Hour => '1 tunniksi';

  @override
  String get dmMuteFor3Hours => '3 tunniksi';

  @override
  String get dmMuteFor4Hours => '4 tunniksi';

  @override
  String get dmMuteFor8Hours => '8 tunniksi';

  @override
  String get dmMuteFor24Hours => '24 tunniksi';

  @override
  String get dmMuteFor3Days => '3 päiväksi';

  @override
  String get dmMuteForever => 'Kunnes laitan sen takaisin päälle';

  @override
  String get dmPinGroupDm => 'Kiinnitä ryhmäkeskustelu';

  @override
  String get dmUnpinGroupDm => 'Poista ryhmäkeskustelun kiinnitys';

  @override
  String get dmUnnamedGroup => 'Nimetön ryhmä';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Ryhmä: $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Vaihda kaverin lempinimi';

  @override
  String get dmRemoveFriend => 'Poista kaveri';

  @override
  String get dmAddFriend => 'Lisää kaveri';

  @override
  String get dmAcceptFriendRequest => 'Hyväksy kaveripyyntö';

  @override
  String get dmIgnoreFriendRequest => 'Ohita kaveripyyntö';

  @override
  String get dmFriendRequestSent => 'Kaveripyyntö lähetetty';

  @override
  String get dmUnblock => 'Poista esto';

  @override
  String get dmDebugUser => 'Käyttäjän virheenkorjaus';

  @override
  String get dmDebugChannel => 'Kanavan virheenkorjaus';

  @override
  String get dmDebugCategory => 'Debuggaa kategoria';

  @override
  String get dmPinned => 'Kiinnitetty yksityisviesti';

  @override
  String get dmUnpinned => 'Yksityisviestin kiinnitys poistettu';

  @override
  String get dmMuted => 'Mykistetty keskustelu';

  @override
  String get dmUnmuted => 'Keskustelun mykistys poistettu';

  @override
  String get dmRemoveFriendConfirmTitle => 'Poista kaveri';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Haluatko varmasti poistaa $username kaverilistaltasi?';
  }

  @override
  String get dmBlockConfirmTitle => 'Estä käyttäjä';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Haluatko varmasti estää käyttäjän $username? Hän ei voi lähettää sinulle viestejä tai kaveripyyntöjä.';
  }

  @override
  String get dmFriendRequestSentToast => 'Kaveripyyntö lähetetty';

  @override
  String get dmAddFriends => 'Lisää kavereita';

  @override
  String get addFriendSheetTitle => 'Lisää kaveri';

  @override
  String get addFriendUsernameLabel => 'Kaverin käyttäjänimi';

  @override
  String get addFriendSendRequest => 'Lähetä pyyntö';

  @override
  String get addFriendNoUserFound =>
      'Käyttäjää ei löydy kyseisellä käyttäjänimellä.';

  @override
  String get addFriendInvalidUsername =>
      'Anna kelvollinen käyttäjänimi (Käyttäjänimi#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Kaveripyyntö lähetetty';

  @override
  String get addFriendClaimTitle => 'Viimeistele tilisi rekisteröinti';

  @override
  String get addFriendClaimDescription =>
      'Viimeistele tilisi rekisteröinti, jotta voit lähettää kaveripyyntöjä.';

  @override
  String get addFriendVerifyTitle => 'Vahvista sähköpostiosoitteesi';

  @override
  String get addFriendVerifyDescription =>
      'Vahvista sähköpostiosoitteesi, ennen kuin voit lähettää kaveripyyntöjä.';

  @override
  String get addFriendVerifyEmail => 'Vahvista sähköposti';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Saapuneet kaveripyynnöt ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Lähetetyt kaveripyynnöt ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Saapuva kaveripyyntö';

  @override
  String get addFriendOutgoingStatus => 'Kaveripyyntö lähetetty';

  @override
  String get addFriendViewProfile => 'Näytä profiili';

  @override
  String get addFriendAccept => 'Hyväksy';

  @override
  String get addFriendIgnore => 'Ohita';

  @override
  String get addFriendAcceptTitle => 'Hyväksy kaveripyyntö';

  @override
  String get addFriendIgnoreTitle => 'Ohita kaveripyyntö';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Hyväksytkö kaveripyynnön käyttäjältä $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ohita kaveripyyntö käyttäjältä $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Peruuta pyyntö';

  @override
  String get addFriendCancelRequestFailed =>
      'Kaveripyyntöä ei voitu peruuttaa. Yritä uudelleen.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Hän ei hyväksy kaveripyyntöjä juuri nyt.';

  @override
  String get addFriendUnblockFirst =>
      'Poista esto ensin, jotta voit lähettää kaveripyynnön.';

  @override
  String get addFriendCannotSendToSelf =>
      'Et voi lähettää itsellesi kaveripyyntöä.';

  @override
  String get addFriendAlreadyFriends => 'Olet jo tämän käyttäjän kaveri.';

  @override
  String get addFriendClaimToSend =>
      'Viimeistele rekisteröityminen lähettääksesi kaveripyyntöjä.';

  @override
  String get addFriendVerifyToSend =>
      'Vahvista sähköpostiosoitteesi ennen kaveripyyntöjen lähettämistä.';

  @override
  String get addFriendFriendsListFull =>
      'Kaverilistasi on täynnä, tai sitten heidän listansa. Poista joku ja yritä uudelleen.';

  @override
  String get addFriendSendFailedTitle => 'Kaveripyyntöä ei voitu lähettää';

  @override
  String get addFriendSendFailedMessage =>
      'Kaveripyyntöä ei voitu lähettää. Yritä uudelleen.';

  @override
  String get userTagBot => 'BOTTI';

  @override
  String get userTagSystem => 'Järjestelmä';

  @override
  String get userTagOp => 'AP';

  @override
  String get emojiSearchPlaceholder => 'Etsi unelmiesi emoji';

  @override
  String get emojiSearchEmpty => 'Yhtään emojia ei löytynyt hakusanallasi';

  @override
  String get emojiAutocompleteDefaultLabel => 'Oletusemoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Tämä on oletusemoji palvelussa $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Tämä emoji on tästä yhteisöstä. Voit käyttää sitä kaikkialla.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Tämä on yhteisön mukautettu emoji.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Tämä on yhteisön mukautettu emoji. Pyydä emojin tekijältä kutsua, jotta voit käyttää sitä.';

  @override
  String get emojiInfoFromHeader => 'Tämä emoji on peräisin';

  @override
  String get emojiInfoDiscoverableCommunity => 'Listattu osioon ”Tutustu”';

  @override
  String get emojiInfoPrivateCommunity => 'Yksityinen yhteisö';

  @override
  String get emojiInfoVerifiedCommunity => 'Vahvistettu yhteisö';

  @override
  String get emojiFrequentlyUsed => 'Usein käytetyt';

  @override
  String get emojiTabGifs => 'GIFit';

  @override
  String get emojiTabStickers => 'Tarrat';

  @override
  String get emojiTabEmojis => 'Emojit';

  @override
  String get gifPickerSearch => 'Hae GIFejä';

  @override
  String get gifPickerSearchKlipy => 'Hae Klipystä';

  @override
  String get gifPickerSearchTenor => 'Hae Tenorista';

  @override
  String get gifPickerFavorites => 'Suosikit';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Ei vielä suosikki-GIFejä';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Suositut GIFit';

  @override
  String get gifPickerNoResultsTitle => 'Ei hakutuloksia';

  @override
  String get gifPickerNoResultsDescription => 'Kokeile toista hakusanaa';

  @override
  String get gifPickerLoadFailedTitle => 'GIF-tiedostojen lataus epäonnistui';

  @override
  String get gifPickerLoadFailedBody =>
      'Tarkista verkkoyhteytesi ja yritä uudelleen.';

  @override
  String get emojiCategoryPeople => 'Ihmiset';

  @override
  String get emojiCategoryNature => 'Luonto';

  @override
  String get emojiCategoryFood => 'Ruoka ja juoma';

  @override
  String get emojiCategoryActivity => 'Aktiviteetit';

  @override
  String get emojiCategoryTravel => 'Matkailu ja paikat';

  @override
  String get emojiCategoryObjects => 'Esineet';

  @override
  String get emojiCategorySymbols => 'Symbolit';

  @override
  String get emojiCategoryFlags => 'Liput';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Avaa $emojiCount $communityCount Plutoniumilla.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Älä näytä tätä uudelleen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mukautettua emojia',
      one: '1 mukautettu emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteisöä',
      one: '1 yhteisö',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Etsi täydellinen tarra';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Tarroja ei ole saatavilla';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Liity yhteisöön, jossa on tarroja, niin voit käyttää niitä täällä.';

  @override
  String get stickerPickerEmptyHereTitle => 'Tarroja ei ole saatavilla';

  @override
  String get stickerPickerEmptyHereBody =>
      'Tässä keskustelussa ei ole käytettävissä tarroja.';

  @override
  String get stickerPickerNoResultsTitle => 'Tarroja ei löytynyt';

  @override
  String get stickerPickerNoResultsBody => 'Kokeile toista hakusanaa.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutoniumilla käyttöösi avautuu $stickerCount ($communityCount).';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarraa',
      one: '1 tarra',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Varoitus ulkoisesta linkistä';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Olet aikeissa poistua palvelusta $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Ulkoiset linkit voivat olla vaarallisia. Ole varovainen.';

  @override
  String get externalLinkWarningDestinationUrl => 'Kohde-URL:';

  @override
  String get externalLinksSectionTitle => 'Ulkoiset linkit';

  @override
  String get externalLinksSectionDescription =>
      'Määritä, miten ulkoisten linkkien varoituksia käsitellään.';

  @override
  String get externalLinkWarningTrustPrefix => 'Luota aina ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — ohita tämä varoitus seuraavalla kerralla';

  @override
  String get externalLinkVisitSite => 'Siirry sivustolle';

  @override
  String get externalLinkTrustAllLabel => 'Luota kaikkiin ulkoisiin linkkeihin';

  @override
  String get externalLinkStripTrackingLabel =>
      'Poista seurantaparametrit URL-osoitteista';

  @override
  String get externalLinkStripTrackingDescription =>
      'Poista seurantaparametrit (kuten utm_source, fbclid, gclid) automaattisesti lähettämiesi viestien URL-osoitteista. Linkki puhdistetaan ennen kuin se tavoittaa vastaanottajan.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Luotetaanko kaikkiin ulkoisiin linkkeihin?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Tämä merkitsee kaikki ulkoiset linkit luotetuiksi ja ohittaa varoituksen jokaisella verkkotunnuksella. Nykyiset luotetut verkkotunnuksesi korvataan. Tämä on vähemmän turvallista.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Luota kaikkiin';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Lopetetaanko kaikkiin linkkeihin luottaminen?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Ulkoisten linkkien varoitukset näytetään uudelleen. Sinun on lisättävä luotetut verkkotunnukset yksitellen.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Poista Luota kaikkiin -asetus käytöstä';

  @override
  String get externalLinkTrustedAllDescription =>
      'Kaikki ulkoiset linkit ovat luotettuja. Varoituksia ei näytetä.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Sinulla on $count luotettua verkkotunnusta. Lisää lisää valitsemalla ruutu vieraillessasi ulkoisissa linkeissä.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Kun tämä on käytössä, ulkoisia linkkejä koskevia varoituksia ei näytetä. Tämä on vähemmän turvallista.';

  @override
  String get imageFileTooLarge =>
      'Kuvatiedosto on liian suuri. Valitse tiedosto, joka on pienempi kuin 10 Mt.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animoituja avatareja varten tarvitset Plutoniumin';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animoituja bannereita varten tarvitset Plutoniumin';

  @override
  String get animatedAvifNotSupported => 'Animoitu AVIF ei tuettu';

  @override
  String get animatedAvifNotSupportedBody =>
      'Animoitujen AVIF-tiedostojen rajaaminen ja kiertäminen ei ole vielä tuettua. Jos jatkat, se ladataan alkuperäisessä muodossaan.';

  @override
  String get uploadAsIs => 'Lataa sellaisenaan';

  @override
  String get croppingAnimatedNotSupported =>
      'Animoitujen kuvien rajaaminen ei ole vielä tuettua. Käytetään alkuperäistä latausta.';

  @override
  String get cropAvatar => 'Rajaa avatar';

  @override
  String get cropBanner => 'Rajaa banneri';

  @override
  String get skip => 'Ohita';

  @override
  String get crop => 'Rajaa';

  @override
  String get cropTouchHint => 'Zoomaa nipistämällä, siirrä vetämällä';

  @override
  String get cropMouseHint =>
      'Muuta kokoa vetämällä kulmista, siirrä vetämällä sisältä';

  @override
  String get changeYourFluxerTag => 'Vaihda käyttäjänimesi';

  @override
  String get fluxerTagDescriptionBase =>
      'Käyttäjänimet voivat sisältää vain kirjaimia (a-z, A-Z), numeroita (0-9) ja alaviivoja. Käyttäjänimissä ei huomioida kirjainkokoa.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Käyttäjänimet voivat sisältää vain kirjaimia (a-z, A-Z), numeroita (0-9) ja alaviivoja. Käyttäjänimet eivät erota isoja ja pieniä kirjaimia. Voit valita minkä tahansa saatavilla olevan 4-numeroisen tunnisteen väliltä #0000–#9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Käyttäjänimet voivat sisältää vain kirjaimia (a-z, A-Z), numeroita (0-9) ja alaviivoja. Käyttäjänimet eivät erota isoja ja pieniä kirjaimia. Voit valita minkä tahansa saatavilla olevan 4-numeroisen tunnisteen väliltä #0001–#9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Välillä $min ja $max merkkiä';
  }

  @override
  String get validationAllowedChars =>
      'Vain kirjaimet (a-z, A-Z), numerot (0-9) ja alaviivat (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Käyttäjänimi on jo varattu';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Käyttäjänimi $username#$discriminator on jo käytössä. Jatkamalla numeroarvosi arvotaan automaattisesti uudelleen.';
  }

  @override
  String get customTagIsTemporary => 'Mukautettu tunniste on väliaikainen';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Mukautettu 4-numeroinen tunniste on käytettävissä vain Plutonium-tilauksesi ollessa aktiivinen. Kun tilauksesi päättyy $date, tunnisteesi palautuu satunnaisesti arvottuun numeroon 3 päivän armonaikaa jälkeen.';
  }

  @override
  String get customTagTemporaryBody =>
      'Mukautettu 4-numeroinen tunniste on käytettävissä vain Plutonium-tilauksesi ollessa aktiivinen. Kun tilauksesi päättyy, tunnisteesi palautuu satunnaisesti arvottuun numeroon 3 päivän armonaikaa jälkeen.';

  @override
  String get iUnderstandContinue => 'Ymmärrän, jatka';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jos tallennat tämän Käyttäjänimi, mukautettu 4-numeroinen tunnisteesi palautuu satunnaiseksi numeroksi Plutonium-tilauksesi päättyessä. Jos tilauksesi ei uusiudu, sinulla on 3 päivän armonaika ennen kuin tunniste muuttuu.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Mukautettu 4-numeroinen tunnisteesi (#$discriminator) on aktiivinen Plutonium-tilauksesi ollessa aktiivinen. Jos tilauksesi päättyy tai ei uusiudu 3 päivän armonaikaa jälkeen, tunnisteesi palautuu satunnaiseksi numeroksi.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Mukauta 4-numeroista tunnisteesi tai säilytä se muuttaessasi käyttäjänimeäsi';

  @override
  String get fluxerTagUpdated => 'Käyttäjänimi päivitetty';

  @override
  String get fluxerTagUpdateFailed =>
      'Käyttäjänimi päivitys epäonnistui. Yritä uudelleen.';

  @override
  String get continueAction => 'Jatka';

  @override
  String get profileCustomizationTitle => 'Profiilin muokkaus';

  @override
  String get profileCustomizationDescription =>
      'Muokkaa profiilisi ulkoasua ja katso esikatselua reaaliajassa';

  @override
  String get usernameLabel => 'Käyttäjänimi';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Viimeistele tilisi rekisteröinti, jotta voit vaihtaa käyttäjänimesi';

  @override
  String get changeFluxerTag => 'Vaihda käyttäjänimi';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Mukauta 4-numeroinen tunnuksesi (#$discriminator) Plutoniumilla';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Vaihda käyttäjänimesi ja 4-numeroinen tunnuksesi';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Mukautettu tunnuksesi (#$discriminator) on sidottu Plutonium-tilaukseesi ja palautuu satunnaiseksi tunnukseksi, jos se vanhenee.';
  }

  @override
  String get displayNameLabel => 'Näyttönimi';

  @override
  String get pronounsLabel => 'Pronominit';

  @override
  String get avatarLabel => 'Profiilikuva';

  @override
  String get changeAvatar => 'Vaihda profiilikuva';

  @override
  String get removeAvatar => 'Poista profiilikuva';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max 10MB. Suositus: 512×512px';

  @override
  String get bannerLabel => 'Banneri';

  @override
  String get changeBanner => 'Vaihda banneri';

  @override
  String get removeBanner => 'Poista banneri';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max 10MB. Vähintään: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Korostusväri';

  @override
  String get accentColorDescription =>
      'Mukauttaa profiilisi reunan ja bannerin väriä';

  @override
  String get aboutMeLabel => 'Tietoja minusta';

  @override
  String get aboutMeHelperText =>
      'Voit käyttää linkkejä, emojeita ja Markdownia.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Hymiöt';

  @override
  String get profileBadgesSettingsTitle => 'Merkit';

  @override
  String get profileBadgesSettingsDescription =>
      'Valitse, mitkä merkit muut näkevät profiilissasi.';

  @override
  String get profileBadgesSettingsEmpty => 'Sinulla ei ole vielä merkkejä.';

  @override
  String get profileBadgesSettingsLoadFailed => 'Merkkejäsi ei voitu ladata.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Näytä $badgeLabel profiilissasi';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Näytä kaikki merkit';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count merkkiä lisää, näytä kaikki',
      one: '+$count merkki lisää, näytä kaikki',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Näkyy vain, kun Visionary-merkkisi on näkyvissä eikä näy tavallisena tilauksena.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium-merkin yksityisyys';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Hallitse, miten Plutonium-merkkisi näytetään muille';

  @override
  String get hidePlutoniumBadgeLabel => 'Piilota Plutonium-merkki kokonaan';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Piilota Plutonium-merkkisi kokonaan muilta käyttäjiltä';

  @override
  String get hidePlutoniumPurchaseDate => 'Piilota Plutonium-ostopäivämäärä';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Piilota Plutonium-ostopäivämäärä ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Poista Plutoniumin ostopäivämäärä merkistäsi';

  @override
  String get maskVisionaryAsSubscription =>
      'Näytä Visionary tavallisena tilauksena';

  @override
  String get maskVisionaryDescription =>
      'Näytä Visionary sen sijaan tavallisena tilauksena';

  @override
  String get hideVisionaryIdBadge => 'Piilota Visionary ID -merkki';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Piilota Visionary ID -merkki (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Poista Visionary ID -merkki';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass $since alkaen';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Näytä merkki profiilissani';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Piilota, milloin sait $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Piilota Operator Passiesi määrä';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max 10MB. Suositus: 512×512px. Animoitu avatar (GIF) vaatii Plutoniumin.';

  @override
  String get bannerPlutoniumUpsell =>
      'Mukauta profiiliasi staattisella tai animoidulla bannerikuvalla, jotta se erottuu.';

  @override
  String get getPlutonium => 'Hanki Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutoniumia ei voi ostaa tässä sovellusversiossa.';

  @override
  String get profilePreviewLabel => 'Esikatselu';

  @override
  String get profilePreviewMessage => 'Viesti';

  @override
  String profilePreviewMemberSince(String productName) {
    return '${productName}in jäsen alkaen';
  }

  @override
  String get unclaimedAccountTitle => 'Lunastamaton tili';

  @override
  String get unclaimedAccountDescription =>
      'Tiliäsi ei ole vielä lunastettu. Ilman sähköpostia ja salasanaa saatat menettää pääsyn. Lunasta tilisi nyt varmistaaksesi sen.';

  @override
  String get claimAccount => 'Viimeistele tilisi rekisteröinti';

  @override
  String get profileTypeLabel => 'Profiilityyppi';

  @override
  String get profileTypeGlobal => 'Globaali profiili';

  @override
  String get profileTypeGuildDescription =>
      'Muokkaat yhteisökohtaista profiiliasi. Tämä profiili näkyy vain tässä yhteisössä ja ohittaa globaalin profiilisi.';

  @override
  String get communityNicknameLabel => 'Yhteisön lempinimi';

  @override
  String get perGuildPremiumUpsellText =>
      'Bannerin, korostusvärin ja esittelytekstin mukauttaminen yhteisökohtaisesti edellyttää Plutonium-tilausta. Yhteisökohtaiset lempinimet, profiilikuvat ja pronominit ovat ilmaisia kaikille. Animoidut profiilikuvat edellyttävät Plutonium-tilausta.';

  @override
  String get avatarModeInherit => 'Käytä globaalia profiilia';

  @override
  String get avatarModeCustom => 'Käytä omaa kuvaa';

  @override
  String get avatarModeUnset => 'Älä näytä';

  @override
  String get profileSavedToast => 'Profiili päivitetty';

  @override
  String get sudoTitle => 'Vahvista henkilöllisyytesi';

  @override
  String get sudoDescription =>
      'Tämä toiminto vaatii vahvistuksen jatkaaksesi.';

  @override
  String get sudoAuthenticatorCode => 'Todennuskoodi';

  @override
  String get sudoMethodPassword => 'Salasana';

  @override
  String get sudoMethodTotp => 'Todennussovellus';

  @override
  String get sudoVerificationFailed =>
      'Vahvistus epäonnistui. Yritä uudelleen.';

  @override
  String get sudoWrongPassword => 'Salasana on väärä. Yritä uudelleen.';

  @override
  String get sudoEmailCodeSend => 'Lähetä minulle koodi sähköpostitse';

  @override
  String get sudoEmailCodeSent =>
      'Lähetimme 6-numeroisen koodin sähköpostiosoitteeseesi.';

  @override
  String get sudoEmailCodeLabel => 'Sähköpostin koodi';

  @override
  String get sudoEmailCodeResend => 'Lähetä uusi koodi';

  @override
  String get sudoSsoReauthHint =>
      'Vahvista henkilöllisyytesi kirjautumalla uudelleen sisään.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Kirjaudu uudelleen sisään';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Kirjaudu palvelulla $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Kirjauduit eri tilille. Kirjaudu tilillä, jota käytät täällä.';

  @override
  String get sudoPasskeyUnavailable =>
      'Tämän instanssin pääsyavaimet eivät toimi tässä sovelluksessa. Käytä tunnistussovellusta tai varmuuskoodia tai vahvista verkossa.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Tili';

  @override
  String get securityAccountDescription =>
      'Hallitse sähköpostiasi, salasanaasi ja tilisi asetuksia';

  @override
  String get securitySectionTitle => 'Turvallisuus';

  @override
  String get securitySectionDescription =>
      'Suojaa tilisi kaksivaiheisella todennuksella ja tunnistautumisavaimilla';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Suojaa tilisi kaksivaiheisella todennuksella';

  @override
  String get securityLoginEmailSectionTitle => 'Sähköpostiasetukset';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Hallitse sähköpostiosoitetta, jolla kirjaudut $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Sähköpostiosoite';

  @override
  String get securityLoginNoEmailSet => 'Sähköpostiosoitetta ei ole asetettu';

  @override
  String get securityLoginChangeEmail => 'Vaihda sähköpostiosoite';

  @override
  String get securityLoginAddEmail => 'Lisää sähköpostiosoite';

  @override
  String get securityLoginReveal => 'Näytä';

  @override
  String get securityLoginHide => 'Piilota';

  @override
  String get securityLoginPasswordSectionTitle => 'Salasana';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Vaihda salasanasi pitääksesi tilisi turvassa';

  @override
  String get securityLoginCurrentPasswordLabel => 'Nykyinen salasana';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Viimeksi vaihdettu: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Viimeksi vaihdettu: Ei koskaan';

  @override
  String get securityLoginNoPasswordSet => 'Salasanaa ei ole asetettu';

  @override
  String get securityLoginChangePassword => 'Vaihda salasana';

  @override
  String get securityLoginSetPassword => 'Aseta salasana';

  @override
  String get passwordChangeTitle => 'Vaihda salasana';

  @override
  String get passwordChangeIntroDescription =>
      'Lähetämme vahvistuskoodin sähköpostiosoitteeseesi henkilöllisyytesi vahvistamiseksi ennen salasanan vaihtamista.';

  @override
  String get passwordChangeStart => 'Aloita';

  @override
  String get passwordChangeVerifyTitle => 'Vahvista sähköpostiosoitteesi';

  @override
  String get passwordChangeVerifyDescription =>
      'Syötä sähköpostiosoitteeseesi lähetetty vahvistuskoodi.';

  @override
  String get passwordChangeVerificationCode => 'Vahvistuskoodi';

  @override
  String get passwordChangeVerify => 'Vahvista';

  @override
  String get passwordChangeNewPasswordTitle => 'Aseta uusi salasana';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Syötä uusi salasanasi alla.';

  @override
  String get passwordChangeNewPassword => 'Uusi salasana';

  @override
  String get passwordChangeConfirmPassword => 'Vahvista uusi salasana';

  @override
  String get passwordChangeSubmit => 'Vaihda salasana';

  @override
  String get passwordChangeSuccess => 'Salasana vaihdettu';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Salasanat eivät täsmää';

  @override
  String get passwordChangeInvalidCode => 'Virheellinen tai vanhentunut koodi';

  @override
  String get emailChangeTitle => 'Vaihda sähköpostiosoite';

  @override
  String get emailChangeIntroDescription =>
      'Lähetämme vahvistuskoodeja henkilöllisyytesi varmistamiseksi ennen sähköpostiosoitteen vaihtamista.';

  @override
  String get emailChangeStart => 'Aloita';

  @override
  String get emailChangeVerifyOriginalTitle => 'Varmista nykyinen sähköposti';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Syötä nykyiseen sähköpostiisi lähetetty vahvistuskoodi.';

  @override
  String get emailChangeNewEmailTitle => 'Anna uusi sähköpostiosoite';

  @override
  String get emailChangeNewEmailDescription =>
      'Syötä uusi sähköpostiosoite, jota haluat käyttää.';

  @override
  String get emailChangeNewEmailLabel => 'Uusi sähköpostiosoite';

  @override
  String get emailChangeNewEmailSubmit => 'Lähetä vahvistuskoodi';

  @override
  String get emailChangeVerifyNewTitle => 'Varmista uusi sähköposti';

  @override
  String get emailChangeVerifyNewDescription =>
      'Syötä uuteen sähköpostiisi lähetetty vahvistuskoodi.';

  @override
  String get emailChangeSuccess => 'Sähköpostiosoite vaihdettu';

  @override
  String get emailChangeInvalidCode => 'Virheellinen tai vanhentunut koodi';

  @override
  String get resend => 'Lähetä uudelleen';

  @override
  String resendCountdown(int seconds) {
    return 'Lähetä uudelleen ($seconds s)';
  }

  @override
  String get verificationCode => 'Vahvistuskoodi';

  @override
  String get verify => 'Vahvista';

  @override
  String get enable => 'Ota käyttöön';

  @override
  String get disable => 'Poista käytöstä';

  @override
  String get delete => 'Poista';

  @override
  String get save => 'Tallenna';

  @override
  String get securityTfaSectionTitle => 'Kaksivaiheinen todennus';

  @override
  String get securityTfaSectionDescription =>
      'Lisää tilillesi ylimääräinen suojauskerros';

  @override
  String get securityTfaAuthenticatorApp => 'Tunnistussovellus';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Kaksivaiheinen todennus on käytössä';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Käytä todennussovellusta luodaksesi koodeja kaksivaiheiseen todennukseen';

  @override
  String get securityTfaBackupCodes => 'Varakoodit';

  @override
  String get securityTfaBackupCodesDescription =>
      'Näytä ja hallinnoi varakoodejasi tilin palauttamista varten';

  @override
  String get securityTfaViewCodes => 'Näytä koodit';

  @override
  String get securityPasskeysSectionTitle => 'Pääsyavaimet';

  @override
  String get securityPasskeysSectionDescription =>
      'Käytä passiavaimia salasanattomaan kirjautumiseen ja kaksivaiheiseen tunnistautumiseen';

  @override
  String get securityPasskeysRegistered => 'Rekisteröidyt pääsyavaimet';

  @override
  String get securityPasskeysNone => 'Ei rekisteröityjä passiavaimia';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passavainta',
      one: 'passavain',
    );
    return '$count $_temp0 rekisteröity (max 10)';
  }

  @override
  String get securityPasskeysAdd => 'Lisää pääsyavain';

  @override
  String securityPasskeysAdded(String date) {
    return 'Lisätty: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Viimeksi käytetty: $date';
  }

  @override
  String get securityPasskeysRename => 'Nimeä uudelleen';

  @override
  String get securityPasskeysDeleteTitle => 'Poista pääsyavain';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Haluatko varmasti poistaa passiavaimen \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'Nimeä pääsyavain';

  @override
  String get securityPasskeyNameLabel => 'Pääsyavaimen nimi';

  @override
  String get securityPasskeyNameHint => 'esim. YubiKey, iPhone, työkone';

  @override
  String get securityClaimTitle => 'Turvallisuusominaisuudet';

  @override
  String get securityClaimDescription =>
      'Viimeistele tilisi rekisteröinti, niin saat käyttöösi suojausominaisuuksia, kuten kaksivaiheisen todennuksen ja pääsyavaimet.';

  @override
  String get securityVerifyEmailRequired =>
      'Sinun on vahvistettava sähköpostiosoitteesi ennen kuin voit ottaa käyttöön kaksivaiheisen tunnistautumisen tai passkey-avaimet.';

  @override
  String get totpEnableTitle => 'Ota käyttöön todennussovellus';

  @override
  String get totpEnableDescription =>
      'Skannaa QR-koodi todennussovelluksellasi luodaksesi koodeja kaksivaiheista tunnistautumista varten.';

  @override
  String get totpEnableCodeLabel => 'Koodi';

  @override
  String get totpEnableCodeHint =>
      'Syötä 6-numeroinen koodi todennussovelluksestasi';

  @override
  String get totpEnableSuccess =>
      'Kaksivaiheinen tunnistautuminen on otettu käyttöön';

  @override
  String get totpDisableTitle => 'Poista todennussovellus';

  @override
  String get totpDisableDescription =>
      'Poista kaksivaiheinen tunnistautuminen käytöstä syöttämällä 6-numeroinen koodi todennussovelluksestasi.';

  @override
  String get totpDisableSuccess => 'Kaksivaiheinen todennus poistettu käytöstä';

  @override
  String get backupCodesTitle => 'Varakoodit';

  @override
  String get backupCodesWarning =>
      'Jos menetät pääsyn todennussovellukseesi etkä löydä näitä koodeja, tilisi lukittuu pysyvästi. Lataa tai kopioi ne nyt ja säilytä ne turvallisessa paikassa.';

  @override
  String get backupCodesCopy => 'Kopioi';

  @override
  String get backupCodesCopied => 'Varmuuskoodit kopioitu leikepöydälle';

  @override
  String get backupCodesAcknowledge =>
      'Olen ladannut tai kopioinut varmuuskoodini ja tallentanut ne turvalliseen paikkaan.';

  @override
  String get backupCodesDone => 'Valmis';

  @override
  String get dangerZoneSectionTitle => 'Vaaravyöhyke';

  @override
  String get dangerZoneSectionDescription =>
      'Peruuttamattomat ja tuhoisat toiminnot';

  @override
  String get dangerZoneDisableTitle => 'Poista tili käytöstä';

  @override
  String get dangerZoneDisableDescription =>
      'Poista tilisi käytöstä väliaikaisesti. Voit ottaa sen uudelleen käyttöön kirjautumalla sisään myöhemmin.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Poista tilisi ja henkilötietosi. Voit poistaa myös viestisi.';

  @override
  String get dangerZoneDeleteIntro =>
      'Tilisi, profiilisi ja henkilötietosi poistetaan. Viestit, joita et poista, jäävät sinne, minne lähetit ne, ilman nimeäsi tai profiiliasi.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Poista myös viestini';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Poistaa tilisi mukana jokaisen viestin, jonka olet lähettänyt yksityisviesteissä, ryhmäkeskusteluissa ja yhteisöissä.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Jos haluat säilyttää kopion tiedoistasi, pyydä ensin tietojen vienti kohdassa $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Poista 14 päivän kuluttua';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Voit perua poiston kirjautumalla sisään näiden 14 päivän aikana.';

  @override
  String get dangerZoneDeleteSchedule => 'Ajasta poisto';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Tilisi poistetaan tämän instanssin odotusajan jälkeen. Jos kirjaudut sisään ennen sitä, poisto peruuntuu.';

  @override
  String get dangerZoneDeleteNow => 'Poista nyt';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Poistetaanko tilisi nyt?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Tilisi poistetaan heti, eikä sitä voi palauttaa.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Plutonium-tilauksesi laskuttaa Apple. Tilin poistaminen ei peru tilausta, joten peru se ensin App Storessa.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Plutonium-tilauksesi laskuttaa Google Play. Tilin poistaminen ei peru tilausta, joten peru se ensin Google Playssa.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Tilin käytöstä poistaminen kirjaa sinut ulos kaikista istunnoista. Voit ottaa tilisi uudelleen käyttöön milloin tahansa kirjautumalla sisään uudelleen.';

  @override
  String get dangerZoneDeleteTitle => 'Poista tili';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Tiliä ei voi poistaa';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Omistat nämä yhteisöt. Poista jokainen niistä tai anna se toiselle jäsenelle ennen kuin poistat tilisi.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Avaa yhteisön asetukset napauttamalla yhteisöä. ”Poista yhteisö” on alareunassa. Jos haluat antaa yhteisön pois, avaa ”Jäsenet”, napauta jäsentä, napauta hänen profiilinsa kolmea pistettä ja valitse ”Siirrä omistajuus”.';

  @override
  String get claimAccountTitle => 'Viimeistele tilisi rekisteröinti';

  @override
  String get claimAccountDescription =>
      'Viimeistele tilisi rekisteröinti lisäämällä sähköpostiosoite ja salasana. Lähetämme sähköpostiisi vahvistuskoodin ennen kuin rekisteröinti on valmis.';

  @override
  String get claimAccountEmailLabel => 'Sähköposti';

  @override
  String get claimAccountPasswordLabel => 'Salasana';

  @override
  String get claimAccountSendCode => 'Lähetä koodi';

  @override
  String get claimAccountVerifyDescription =>
      'Vahvista sähköpostiosoitteesi antamalla siihen lähettämämme koodi. Salasanasi asetetaan, kun koodi on vahvistettu.';

  @override
  String get claimAccountSuccess => 'Tili lunastettu';

  @override
  String get genericError => 'Tapahtui virhe';

  @override
  String get networkErrorMessage => 'Tapahtui virhe. Yritä uudelleen.';

  @override
  String get invalidCode => 'Virheellinen koodi';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vuotta sitten',
      one: '1 vuosi sitten',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuukautta sitten',
      one: '1 kuukausi sitten',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää sitten',
      one: '1 päivä sitten',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuntia sitten',
      one: '1 tunti sitten',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuuttia sitten',
      one: '1 minuutti sitten',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viikkoa sitten',
      one: '1 viikko sitten',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuutin kuluttua',
      one: 'minuutin kuluttua',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tunnin kuluttua',
      one: 'tunnin kuluttua',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count päivän kuluttua',
      one: 'päivän kuluttua',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count viikon kuluttua',
      one: 'viikon kuluttua',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuukauden kuluttua',
      one: 'kuukauden kuluttua',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vuoden kuluttua',
      one: 'vuoden kuluttua',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'juuri nyt';

  @override
  String get authorizedAppsTitle => 'Valtuutetut sovellukset';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Näille sovelluksille on myönnetty pääsy $productName-tiliisi.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Ei valtuutettuja sovelluksia';

  @override
  String get authorizedAppsEmptyDescription =>
      'Et ole valtuuttanut yhtään sovellusta käyttämään tiliäsi.';

  @override
  String get authorizedAppsLoadError =>
      'Valtuutettujen sovellusten lataaminen epäonnistui';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Valtuutettu $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Myönnetyt käyttöoikeudet';

  @override
  String get authorizedAppsRevoke => 'Mitätöi';

  @override
  String get authorizedAppsRevokeTitle => 'Peruuta sovelluksen käyttöoikeus';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Haluatko varmasti peruuttaa $appName:n käyttöoikeuden? Tämä sovellus ei enää pääse käyttämään tiliäsi.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Käyttää profiilisi perustietoja (käyttäjänimi, avatar jne.)';

  @override
  String get authorizedAppsScopeEmail => 'Näytä sähköpostiosoitteesi';

  @override
  String get authorizedAppsScopeGuilds =>
      'Näytä yhteisöt, joissa olet jäsenenä';

  @override
  String get authorizedAppsScopeConnections => 'Näytä yhdistetyt tilisi';

  @override
  String get authorizedAppsScopeBot =>
      'Lisätä botin yhteisöön pyydetyillä käyttöoikeuksilla';

  @override
  String get authorizedAppsScopeAdmin => 'Käytä hallintapäätepisteitä';

  @override
  String get applicationsTitle => 'Sovellukset';

  @override
  String get applicationsCreate => 'Luo sovellus';

  @override
  String get applicationsCreateSubmit => 'Luo';

  @override
  String get applicationsCreateClaimTooltip =>
      'Viimeistele tilisi rekisteröinti, jotta voit luoda sovelluksia.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Lue dokumentaatio ($domain)';
  }

  @override
  String get applicationsLoadError => 'Sovellusten lataaminen epäonnistui';

  @override
  String get applicationsLoadErrorDescription =>
      'Tarkista verkkoyhteytesi ja yritä uudelleen.';

  @override
  String get applicationsEmptyTitle => 'Ei vielä sovelluksia';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Luo ensimmäinen sovelluksesi ja aloita $apiName:n käyttö.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Luotu $date';
  }

  @override
  String get applicationsName => 'Sovelluksen nimi';

  @override
  String get applicationsNameHint => 'Oma sovellukseni';

  @override
  String get applicationsNameRequired => 'Sovelluksen nimi on pakollinen';

  @override
  String get applicationsBackToList => 'Takaisin luetteloon';

  @override
  String get applicationsDetailLoadError => 'Sovellusta ei voitu ladata';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Yritä uudelleen tai palaa sovellusluetteloon.';

  @override
  String get applicationsId => 'Sovelluksen tunnus';

  @override
  String get applicationsCopyId => 'Kopioi tunnus';

  @override
  String get applicationsSecretsTitle => 'Salaisuudet ja tunnukset';

  @override
  String get applicationsSecretsDescription =>
      'Pidä nämä turvassa. Uuden luominen rikkoo olemassa olevat integraatiot.';

  @override
  String get applicationsClientSecret => 'Asiakassalaisuus';

  @override
  String get applicationsBotToken => 'Bottitunnus';

  @override
  String get applicationsRegenerate => 'Luo uudelleen';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Luodaanko uusi asiakassalaisuus?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Luodaanko bottitunnus uudelleen?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Uudelleenluonti mitätöi nykyisen salaisuuden. Päivitä kaikki koodi, joka käyttää vanhaa arvoa.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Uudelleenluonti mitätöi nykyisen tunnuksen. Päivitä kaikki koodi, joka käyttää vanhaa arvoa.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Asiakassalaisuus luotu uudelleen. Päivitä kaikki koodi, joka käyttää vanhaa salaisuutta.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Botin tunnus luotiin uudelleen. Päivitä kaikki vanhaa tunnusta käyttävä koodi.';

  @override
  String get applicationsRegenerateFailed =>
      'Salaisuuden luominen uudelleen epäonnistui';

  @override
  String get applicationsInfoTitle => 'Sovelluksen tiedot';

  @override
  String get applicationsInfoDescription =>
      'Perusasetukset ja sallitut uudelleenohjaus-URI:t.';

  @override
  String get applicationsPublicBot => 'Julkinen botti';

  @override
  String get applicationsPublicBotDescription =>
      'Salli kenen tahansa kutsua tämä botti yhteisöihinsä.';

  @override
  String get applicationsRequireCodeGrant => 'Vaadi OAuth2-koodivaltuutus';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Vaatii uudelleenohjaus-URI:n ja valtuutuskoodin, kun tämä botti kutsutaan.';

  @override
  String get applicationsRedirectUris => 'Uudelleenohjauksen URI:t';

  @override
  String get applicationsAddRedirect => 'Lisää uudelleenohjaus';

  @override
  String get applicationsDeleteRedirect => 'Poista uudelleenohjauksen URI';

  @override
  String get applicationsBotProfileTitle => 'Botin profiili';

  @override
  String get applicationsBotProfileDescription =>
      'Botin profiilikuva, tunniste ja kattavat profiilitiedot.';

  @override
  String get applicationsBotAvatar => 'Botin profiilikuva';

  @override
  String get applicationsUsernameRequired => 'Käyttäjänimi on pakollinen';

  @override
  String get applicationsUsernameTooLong =>
      'Käyttäjänimen pituus saa olla enintään 32 merkkiä';

  @override
  String get applicationsUsernameInvalid =>
      'Käyttäjänimi voi sisältää vain kirjaimia, numeroita ja alaviivoja';

  @override
  String get applicationsBotUsername => 'Botin käyttäjänimi';

  @override
  String get applicationsDiscriminator => 'Tunnistenumero';

  @override
  String get applicationsBotBio => 'Botin kuvaus';

  @override
  String get applicationsBotBioHint =>
      'Auttavainen botti, joka tekee uskomattomia asioita!';

  @override
  String get applicationsNoBotBanner => 'Ei bottibanneria';

  @override
  String get applicationsFriendlyBot => 'Ystävällinen botti';

  @override
  String get applicationsFriendlyBotDescription =>
      'Salli käyttäjien lähettää tälle botille kaveripyyntöjä manuaalista hyväksyntää varten.';

  @override
  String get applicationsManualFriendApproval =>
      'Vaadi kaveripyyntöjen manuaalinen hyväksyntä';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Tälle botille lähetetyt kaveripyynnöt vaativat manuaalisen hyväksynnän.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2-URL-muodostin';

  @override
  String get applicationsOauthBuilderDescription =>
      'Muodosta valtuutus-URL, jossa on scopet ja käyttöoikeudet.';

  @override
  String get applicationsScopes => 'Käyttöoikeudet';

  @override
  String get applicationsRedirectUri => 'Uudelleenohjauksen URI';

  @override
  String get applicationsSelectRedirectUri => 'Valitse uudelleenohjaus-URI';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Uudelleenohjauksen URI tarvitaan, koska tämä botti edellyttää OAuth2-valtuutuskoodin myöntämistä.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Uudelleenohjauksen URI vaaditaan, jos bot-käyttöoikeus ei ole ainoa käyttöoikeus.';

  @override
  String get applicationsBotPermissions => 'Botin käyttöoikeudet';

  @override
  String get applicationsAuthorizeUrl => 'Valtuutus-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Valitse käyttöoikeudet (ja tarvittaessa uudelleenohjaus-URI)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopioi valtuutus-URL';

  @override
  String get applicationsCopiedUrl => 'URL-osoite kopioitu leikepöydälle';

  @override
  String get applicationsDangerTitle => 'Vaaravyöhyke';

  @override
  String get applicationsDangerSubtitle =>
      'Tätä toimintoa ei voi kumota. Sovelluksen poistaminen poistaa myös sen botin.';

  @override
  String get applicationsDangerHelper =>
      'Kun sovellus ja sen tunnistetiedot on poistettu, niitä ei voi enää palauttaa.';

  @override
  String get applicationsDelete => 'Poista sovellus';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Haluatko varmasti poistaa sovelluksen $name? Tätä toimintoa ei voi kumota. Kaikki siihen liittyvät tiedot, mukaan lukien bottikäyttäjä, poistetaan pysyvästi.';
  }

  @override
  String get applicationsDeleteFailed => 'Sovelluksen poistaminen epäonnistui';

  @override
  String get applicationsUpdated => 'Sovellus päivitetty';

  @override
  String get applicationsNoChanges => 'Ei tallennettavia muutoksia';

  @override
  String get applicationsSearchBots => 'Sovellukset ja botit';

  @override
  String get applicationsSearchBotsDescription =>
      'Luo ja hallinnoi tilisi sovelluksia ja botteja';

  @override
  String get applicationsSearchInfoDescription =>
      'Muokkaa sovelluksen perustietoja ja uudelleenohjaus-URI-osoitteita';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Muokkaa botin avataria, tunnistetta, kuvausta, banneria ja kaveripyyntöjen toimintaa';

  @override
  String get applicationsSearchOauthDescription =>
      'Muodosta valtuutus-URL käyttöoikeuksilla, uudelleenohjauksilla ja bottiluvilla';

  @override
  String get applicationsSearchSecretsDescription =>
      'Näytä ja luo uudelleen asiakassalaisuudet ja bottitunnukset';

  @override
  String get applicationsSearchBotsKeyword => 'Botit';

  @override
  String get applicationsSearchDocumentation => 'Dokumentaatio';

  @override
  String get blockedUsersTitle => 'Estetyt käyttäjät';

  @override
  String get blockedUsersDescription =>
      'Estetyt käyttäjät eivät voi lähettää sinulle kaveripyyntöjä eivätkä yksityisviestejä.';

  @override
  String get blockedUsersEmptyTitle => 'Ei estettyjä käyttäjiä';

  @override
  String get blockedUsersEmptyDescription => 'Et ole estänyt vielä ketään.';

  @override
  String get blockedUsersLoadError =>
      'Estettyjen käyttäjien lataaminen epäonnistui';

  @override
  String get blockedUsersUnblock => 'Poista esto';

  @override
  String get blockedUsersUnblockTitle => 'Poista esto';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Haluatko varmasti poistaa $username:n eston?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopioi käyttäjänimi';

  @override
  String get blockedUsersCopyId => 'Kopioi käyttäjätunnus';

  @override
  String get userProfileLoadError => 'Profiilin lataaminen epäonnistui';

  @override
  String get userProfileLoading => 'Ladataan profiilia';

  @override
  String get userProfileRetry => 'Yritä uudelleen';

  @override
  String get userProfileMessage => 'Viesti';

  @override
  String get userProfileVoiceCall => 'Äänipuhelu';

  @override
  String get userProfileVideoCall => 'Videopuhelu';

  @override
  String get userProfileEditProfile => 'Muokkaa profiilia';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-henkilöstö';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName-yhteisötiimi';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-kumppani';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName-buginmetsästäjä';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName-tilaaja $date alkaen';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName-visionääri';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Visionary vuodesta $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary-tunnus #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Yhteiset kaverit ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Yhteiset yhteisöt ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Yhteiset kaverit';

  @override
  String get userProfileMutualCommunitiesTitle => 'Yhteiset yhteisöt';

  @override
  String get userProfileNoMutualFriends => 'Yhteisiä kavereita ei löytynyt.';

  @override
  String get userProfileNoMutualCommunities =>
      'Yhteisiä yhteisöjä ei löytynyt.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Lempinimi: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Avaa yksityisviesti';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Estit käyttäjän $username. Et voi lähettää viestejä, ellet poista estoa.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Poista esto';

  @override
  String get userProfileOpenDm => 'Avaa yksityisviesti';

  @override
  String get userProfileNoteTitle => 'Huomautus';

  @override
  String get userProfileNoteVisibility => '(näkyy vain sinulle)';

  @override
  String get userProfileNoteSave => 'Tallenna';

  @override
  String get userProfileNoteDelete => 'Poista';

  @override
  String get userProfileMemberSince => 'Jäsenenä alkaen';

  @override
  String get userProfileAboutMe => 'Tietoja minusta';

  @override
  String get userProfileRoles => 'Roolit';

  @override
  String get memberRoleAdd => 'Lisää rooli';

  @override
  String memberRoleRemove(String roleName) {
    return 'Poista rooli $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Tällä käyttäjällä ei ole rooleja tässä yhteisössä.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ei vielä rooleja. Lisää rooleja täältä: $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Ei rooleja saatavilla';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Tässä yhteisössä ei ole tällä hetkellä rooleja määritettävänä, mutta voit luoda uuden roolin osoitteessa $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Yhteisön asetukset';

  @override
  String get guildSettingsRolesTab => 'Roolit';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Paikallinen aika';

  @override
  String get profileLocalTimeSettingsTitle => 'Profiilin paikallinen aika';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Aseta aikavyöhykkeesi kerran, niin $productName pitää UTC-siirtymäsi ajan tasalla kesäajan vaihtuessa. Muut näkevät vain UTC-siirtymäsi, eivät tarkkaa aikavyöhyketunnustasi.';
  }

  @override
  String get profileLocalTimeEditButton =>
      'Muokkaa profiilin paikallista aikaa';

  @override
  String get profileLocalTimeTimezoneLabel => 'Aikavyöhyke';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Valitse aikavyöhyke, jota $productName käyttää laskiessaan UTC-ajan siirtymää profiilisi paikallista aikaa varten.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Hae aikavyöhykkeitä';

  @override
  String get profileLocalTimeNotSet => 'Ei asetettu';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Muut näkevät vain nykyisen UTC-siirtymäsi, kun valitset jakavasi profiilisi paikallisen ajan. He eivät näe tarkkaa aikavyöhyketunnustasi, kuten $timezoneIdentifierExample. $productName tallentaa tunnuksen vain siksi, että siirtymä voidaan päivittää automaattisesti kesäajan vaihtuessa.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Kaikki';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Salli paikallisen aikasi näyttäminen kaikille, jotka näkevät koko profiilisi';

  @override
  String get profileLocalTimePrivacyFriends => 'Kaverit';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Salli kavereidesi nähdä paikallinen aikasi';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Yhteisön jäsenet';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Salli yhteisöjesi jäsenten nähdä paikallinen aikasi';

  @override
  String get userProfileSameTimeAsYou => 'Sama aika kuin sinulla';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration sinua edellä';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration sinua jäljessä';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours tuntia',
      one: '1 tunti',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuuttia',
      one: '1 minuutti',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours tuntia',
      one: '1 tunti',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuuttia',
      one: '1 minuutti',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopioi käyttäjänimi';

  @override
  String get userProfileCopyUserId => 'Kopioi käyttäjätunnus';

  @override
  String get userProfileViewMainProfile => 'Näytä pääprofiili';

  @override
  String get userProfileViewCommunityProfile => 'Näytä yhteisön profiili';

  @override
  String get userProfileBlockUser => 'Estä käyttäjä';

  @override
  String get userProfileUnblockUser => 'Poista esto';

  @override
  String get userProfileRemoveFriend => 'Poista kaveri';

  @override
  String get userProfileBlockConfirmTitle => 'Estä käyttäjä';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Haluatko varmasti estää käyttäjän $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Poista esto';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Haluatko varmasti poistaa käyttäjän $username eston?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Poista kaveri';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Haluatko varmasti poistaa $username ystävistäsi?';
  }

  @override
  String get userProfileFailedSaveNote =>
      'Muistiinpanon tallentaminen epäonnistui';

  @override
  String get userProfileChangeNickname => 'Vaihda lempinimi';

  @override
  String get userProfileKick => 'Poista yhteisöstä';

  @override
  String get userProfileBan => 'Anna porttikielto';

  @override
  String get userProfileTimeout => 'Anna jäähy';

  @override
  String get userProfileRemoveTimeout => 'Poista jäähy';

  @override
  String get userProfileTransferOwnership => 'Siirrä omistajuus';

  @override
  String get userProfileReportMessage => 'Ilmoita viestistä';

  @override
  String get userProfileReportUserProfile => 'Ilmoita profiilista';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Poista $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Haluatko varmasti poistaa käyttäjän $username? Hän voi liittyä uudelleen uudella kutsulla.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Poistetaanko mykistys?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Mykistyksen poistaminen sallii käyttäjän $username lähettää viestejä, reagoida ja liittyä äänikanaville uudelleen.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Siirretäänkö omistajuus?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Siirretäänkö tämän yhteisön omistajuus käyttäjälle $username? Tämä on peruuttamaton, ja menetät kaikki omistajan oikeudet.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Estä käyttäjä $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Porttikiellon kesto';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Mukautettu kesto (sekunteina)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Mikä tahansa arvo $min ja $max sekunnin välillä';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Poista viestihistoria';

  @override
  String get userProfileBanDeleteNone => 'Älä poista mitään';

  @override
  String get userProfileBanDelete24h => 'Edelliset 24 tuntia';

  @override
  String get userProfileBanDelete7d => 'Edelliset 7 päivää';

  @override
  String get userProfileBanReasonLabel => 'Syy (valinnainen)';

  @override
  String get userProfileBanReasonHint => 'Anna syy porttikiellolle';

  @override
  String get userProfileBanSubmit => 'Anna porttikielto jäsenelle';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Mykistä käyttäjä $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Jäähyn kesto';

  @override
  String get userProfileTimeoutSubmit => 'Mykistä jäsen';

  @override
  String get userProfileNicknameLabel => 'Lempinimi';

  @override
  String get userProfileNicknameHint => 'Syötä lempinimi';

  @override
  String get userProfileNicknameSave => 'Tallenna';

  @override
  String userProfileKickSuccess(String username) {
    return 'Käyttäjä $username poistettu';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Käyttäjä $username estetty';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Käyttäjä $username mykistetty';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Käyttäjän $username mykistys poistettu';
  }

  @override
  String get userProfileNicknameSuccess => 'Lempinimi päivitetty';

  @override
  String get userProfileTransferSuccess => 'Omistajuus siirretty';

  @override
  String get durationPermanent => 'Pysyvä';

  @override
  String get duration60Seconds => '60 sekuntia';

  @override
  String get duration5Minutes => '5 minuuttia';

  @override
  String get duration10Minutes => '10 minuuttia';

  @override
  String get duration1Hour => '1 tunti';

  @override
  String get duration12Hours => '12 tuntia';

  @override
  String get duration1Day => '1 päivä';

  @override
  String get duration3Days => '3 päivää';

  @override
  String get duration5Days => '5 päivää';

  @override
  String get duration1Week => '1 viikko';

  @override
  String get duration2Weeks => '2 viikkoa';

  @override
  String get duration1Month => '1 kuukausi';

  @override
  String get durationCustom => 'Mukautettu…';

  @override
  String typingIndicatorOne(String name) {
    return 'Käyttäjä $name kirjoittaa...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Käyttäjät $name1 ja $name2 kirjoittavat...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Käyttäjät $name1, $name2 ja $name3 kirjoittavat...';
  }

  @override
  String get typingIndicatorMultiple => 'Useita henkilöitä kirjoittaa...';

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
      'Kourallinen näppäimistösotureita kokoontuu...';

  @override
  String get typingIndicatorSymphony =>
      'Näppäinten kilinän sinfonia on käynnissä...';

  @override
  String get typingIndicatorFiesta => 'Täällä on täysi kirjoitusjuhla';

  @override
  String get typingIndicatorApocalypse => 'Vau, mikä kirjoitusapokalypsi';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Kiva, että olet täällä, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Tervetuloa, $username! Tee olostasi mukava.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hei, $username! Mukava, että olet täällä.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hei, $username! Hyppää mukaan, kun olet valmis.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hei $username, kiva nähdä sinut täällä!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hei, $username! Toivottavasti viihdyt täällä.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hei, $username, tervetuloa mukaan!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Kiva, että pääsit mukaan, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Tervetuloa joukkoon, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Tervetuloa, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Tervetuloa, $username! Kiva, että olet täällä.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Tervetuloa, $username! Toivottavasti viihdyt täällä.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Tervetuloa, $username! Seuraava keskustelusi alkaa tästä.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Tervetuloa, $username. Mukava saada sinut mukaan.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Mukava nähdä, $username! Tervetuloa mukaan.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Täällä ollaan, $username! Mukava saada sinut mukaan.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Tervetuloa, $username! Aloitetaan.';
  }

  @override
  String get relativeTimeShortNow => 'nyt';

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
      other: '$count t',
      one: '1 t',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pv',
      one: '1 pv',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kk',
      one: '1 kk',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count v',
      one: '1 v',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Omat laitteet';

  @override
  String get linkedDevicesDescription =>
      'Näet kaikki laitteet, jotka ovat tällä hetkellä kirjautuneena tilillesi. Peruuta kaikki tunnistamattomat istunnot.';

  @override
  String get linkedDevicesCurrentDevice => 'Tämä laite';

  @override
  String get linkedDevicesOtherDevices => 'Muut laitteet';

  @override
  String get linkedDevicesEnterSelection => 'Siirry valintatilaan';

  @override
  String get linkedDevicesExitSelection => 'Poistu valintatilasta';

  @override
  String get linkedDevicesSelectAll => 'Valitse kaikki';

  @override
  String get linkedDevicesClearSelection => 'Tyhjennä valinta';

  @override
  String get linkedDevicesRevokeTooltip => 'Poista laitteen käyttöoikeus';

  @override
  String get linkedDevicesSignOutAll =>
      'Kirjaudu ulos kaikilta muilta laitteilta';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kirjaa ulos $count laitetta',
      one: 'Kirjaa ulos 1 laite',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kirjaa ulos $count laitetta',
      one: 'Kirjaa ulos 1 laite',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Kirjaudu ulos kaikilta muilta laitteilta';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tämä kirjaa valitut laitteet ulos tililtäsi. Sinun on kirjauduttava uudelleen sisään kyseisillä laitteilla.',
      one:
          'Tämä kirjaa valitun laitteen ulos tililtäsi. Sinun on kirjauduttava uudelleen sisään kyseisellä laitteella.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Tämä kirjaa valitut laitteet ulos tililtäsi. Sinun on kirjauduttava uudelleen sisään kyseisillä laitteilla.';

  @override
  String get linkedDevicesSignOutConfirm => 'Jatka';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Sinun on kirjauduttava uudelleen sisään kaikilla ulos kirjatuilla laitteilla';

  @override
  String get linkedDevicesLoadErrorTitle => 'Verkkovirhe';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Yhteyden muodostamisessa aikakauttajatkumoon on ongelmia. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laitteet peruutettu',
      one: 'Laite peruutettu',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Uloskirjautuminen epäonnistui. Yritä uudelleen.';

  @override
  String get linkedDevicesUnknownOs => 'Tuntematon käyttöjärjestelmä';

  @override
  String get linkedDevicesUnknownPlatform => 'Tuntematon alusta';

  @override
  String get linkedDevicesViewDetails => 'Näytä tiedot';

  @override
  String get linkedDevicesDetailsTitle => 'Laitteen tiedot';

  @override
  String get linkedDevicesDetailsDevice => 'Laite';

  @override
  String get linkedDevicesDetailsClient => 'Asiakasohjelma';

  @override
  String get linkedDevicesDetailsLocation => 'Sijainti';

  @override
  String get linkedDevicesDetailsIp => 'IP-osoite';

  @override
  String get linkedDevicesDetailsLastUsed => 'Viimeksi käytetty';

  @override
  String get linkedDevicesCurrentSession => 'Nykyinen istunto';

  @override
  String get linkedDevicesUnknown => 'Tuntematon';

  @override
  String get slowmodeStatusEnabled => 'Hidas tila käytössä';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Hidas tila käytössä ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Hitaan tilan viive on $durationLabel, mutta se ei koske sinua.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Hitaan tilan viive on $durationLabel. Odota ennen kuin lähetät uuden viestin.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Tämän kanavan hitaan tilan viive on $durationLabel.';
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
      'Et voi lähettää viestejä tällä kanavalla.';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName-henkilökunnan järjestelmäilmoituksia. Tähän ei voi vastata.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Viestintä on tilapäisesti keskeytetty tässä yhteisössä.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Sinulla on jäähy. Viestit, reaktiot ja puhe ovat keskeytettyinä, kunnes jäähy päättyy.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Sinun on viimeisteltävä tilisi rekisteröinti, jotta voit lähettää viestejä tässä yhteisössä.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Sinun on vahvistettava sähköpostiosoitteesi lähettääksesi viestejä tässä yhteisössä.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Tilisi on liian uusi viestien lähettämiseen tässä yhteisössä.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Et ole ollut tämän yhteisön jäsen tarpeeksi kauan lähettääksesi viestejä.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Vahvista sähköposti';

  @override
  String get accountLimitedNotice =>
      'Viestien lähettäminen on tililläsi tauolla. Löydät sähköpostistasi yhden nopean vaiheen, jolla pääset jatkamaan.';

  @override
  String get messagingPausedTextDidNotGoThrough =>
      'Tekstiviestini ei mennyt perille';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Lähetä sähköpostia osoitteeseen $supportEmail, niin ihminen tarkistaa tilisi. Voit myös vastata sähköpostiin, jonka lähetimme sinulle.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Maa, jossa olet';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopioi tiedot';

  @override
  String get messagingPausedHelpEmailSupport => 'Lähetä sähköpostia tukeen';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Tilin tunnus: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Käyttäjänimi: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Tili luotu: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Maa: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Nämä tiedostot ovat liian suuria lähetettäväksi yhdessä';

  @override
  String get chatAttachmentDropToUpload => 'Pudota tiedostot ladattavaksi';

  @override
  String get chatAttachmentDropToSend => 'Pudota tiedostot lähetettäväksi nyt';

  @override
  String get voiceMessageTitle => 'Ääniviesti';

  @override
  String get voiceMessageHoldHint =>
      'Pidä pohjassa tallentaaksesi. Vedä roskakoriin poistaaksesi, liu\'uta ylös lukitaksesi tai vapauta lähettääksesi.';

  @override
  String get voiceMessageDiscard => 'Hylkää ääniviesti';

  @override
  String get voiceMessageSend => 'Lähetä ääniviesti';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Tallennusta ei voi aloittaa. Salli mikrofonin käyttö.';

  @override
  String get voiceMessageMicInUse =>
      'Poistu äänipuhelusta tallentaaksesi ääniviestin.';

  @override
  String get voiceMessageRecordingFailed =>
      'Nauhoitus epäonnistui. Yritä uudelleen.';

  @override
  String get voiceMessageSendFailed =>
      'Ääniviestin lähetys epäonnistui. Yritä uudelleen.';

  @override
  String get voiceMessagePlay => 'Toista';

  @override
  String get voiceMessagePause => 'Keskeytä';

  @override
  String get voiceMessageSeekForward => 'Siirry eteenpäin';

  @override
  String get voiceMessageSeekBackward => 'Siirry taaksepäin';

  @override
  String get chatAttachmentEditTitle => 'Muokkaa liitettä';

  @override
  String get chatAttachmentFilenameLabel => 'Tiedostonimi';

  @override
  String get chatAttachmentDescriptionLabel => 'Kuvaus';

  @override
  String get chatAttachmentDescriptionHint =>
      'Valinnainen vaihtoehtoinen teksti';

  @override
  String get chatAttachmentSpoilerLabel => 'Merkitse spoileriksi';

  @override
  String get chatAttachmentRemove => 'Poista liite';

  @override
  String get chatAttachmentDownload => 'Lataa';

  @override
  String get chatAttachmentDownloadedToast => 'Tallennettu kuviin';

  @override
  String get chatAttachmentDownloadFailedToast => 'Liitteen lataus epäonnistui';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName tarvitsee pääsyn kuvakirjastoosi tallentaakseen tämän liitteen.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Liite vanhentunut';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Näytä ($count riviä)',
      one: 'Näytä ($count rivi)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kutista ($count riviä)',
      one: 'Kutista ($count rivi)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Näytä ($count riviä)',
      one: 'Näytä ($count rivi)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kutista ($count riviä)',
      one: 'Kutista ($count rivi)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count riviä jäljellä)',
      one: '... ($count rivi jäljellä)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count riviä jäljellä)',
      one: '... ($count rivi jäljellä)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Näytä koko tiedosto';

  @override
  String get chatTextualPreviewChangeLanguage => 'Vaihda kieltä';

  @override
  String get chatTextualPreviewSearchLanguage => 'Etsi kieli…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaksikorostus';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Ei tuloksia';

  @override
  String get chatTextualPreviewMoreOptions => 'Lisää vaihtoehtoja';

  @override
  String get chatTextualPreviewWrapText => 'Rivitä teksti';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Tiedosto on liian suuri esikatseltavaksi (raja $previewLimitKb kt).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Esikatselua ei voi ladata.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Pelkkä teksti';

  @override
  String get chatTextualPreviewCopy => 'Kopioi';

  @override
  String get chatAttachmentSourceGallery => 'Galleria';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Selaa tiedostoja';

  @override
  String get chatAttachmentSpoiler => 'Spoileri';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILERI';

  @override
  String get chatMediaSpoilerRevealLabel => 'Näytä spoileri';

  @override
  String get matureMediaRevealButton => 'Näytä';

  @override
  String get matureMediaRevealLabel => 'Näytä arkaluonteinen media';

  @override
  String get matureMediaAppLockedLabel =>
      'Arkaluonteinen media on piilotettu iPhonessa ja iPadissa.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Arkaluonteinen media on piilotettu tililtäsi.';

  @override
  String get matureContentTitle => 'Aikuisille tarkoitettu sisältö';

  @override
  String get matureCommunityTitle => 'Aikuisille tarkoitettu yhteisö';

  @override
  String get matureCategoryTitle => 'Aikuisille tarkoitettu kategoria';

  @override
  String get matureChannelTitle => 'Aikuisille tarkoitettu kanava';

  @override
  String get communityContentWarningTitle => 'Yhteisön sisältövaroitus';

  @override
  String get categoryContentWarningTitle => 'Kategorian sisältövaroitus';

  @override
  String get channelContentWarningTitle => 'Kanavan sisältövaroitus';

  @override
  String get defaultContentWarningBody => 'Sisältää arkaluonteista sisältöä.';

  @override
  String get matureCommunityBody =>
      'Tämä yhteisö on merkitty aikuisille tarkoitetuksi sisällöksi, ja se voi sisältää materiaalia, joka voi olla sopimatonta joillekin käyttäjille.';

  @override
  String get matureCategoryBody =>
      'Tämä kategoria on merkitty aikuisille tarkoitetuksi sisällöksi, ja se voi sisältää materiaalia, joka voi olla sopimatonta joillekin käyttäjille.';

  @override
  String get matureChannelBody =>
      'Tämä kanava on merkitty aikuisille tarkoitetuksi sisällöksi, ja se voi sisältää materiaalia, joka voi olla sopimatonta joillekin käyttäjille.';

  @override
  String get matureVoiceChannelBody =>
      'Tämä äänikanava on merkitty aikuisille tarkoitetuksi sisällöksi, ja se saattaa sisältää materiaalia, joka ei sovi kaikille käyttäjille.';

  @override
  String get matureLinkChannelBody =>
      'Tämä linkkikanava on merkitty aikuisille tarkoitetuksi sisällöksi, ja se voi avata materiaalia, joka voi olla sopimatonta joillekin käyttäjille.';

  @override
  String get matureCommunityUnavailableBody =>
      'Tämä aikuisille tarkoitettu yhteisö ei ole käytettävissä tililläsi.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Tämä aikuisille tarkoitettu kategoria ei ole käytettävissä tililläsi.';

  @override
  String get matureChannelUnavailableBody =>
      'Tämä aikuisille tarkoitettu kanava ei ole käytettävissä tililläsi.';

  @override
  String get matureContentAppLockedBody =>
      '18+-sisältö on pois päältä iPhonessa ja iPadissa. Jos haluat nähdä 18+-merkittyjä yhteisöjä ja kanavia täällä, avaa Fluxer verkossa tai työpöytäsovelluksessa, siirry asetuksissa kohtaan ”Tietosuoja” ja ota käyttöön ”Salli 18+-sisältö iPhonessa ja iPadissa”.';

  @override
  String get matureMessageHiddenPreview => 'Viesti 18+-kanavalla';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer ei ole käytettävissä tällä tilillä';

  @override
  String get ageRangeUnderMinimumBody =>
      'Apple Accountisi jakama ikäryhmä on alle 13 vuotta. Fluxer on tarkoitettu vain 13 vuotta täyttäneille.';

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
  String get matureContentProceedButton => 'Jatka';

  @override
  String get matureContentUnderstandButton => 'Ymmärrän';

  @override
  String get matureContentOpenLinkButton => 'Avaa linkki';

  @override
  String get sensitiveContentFriendDmLabel => 'Yksityisviestit kavereilta';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Yksityisviestit muilta';

  @override
  String get sensitiveContentGuildLabel => 'Viestit yhteisökanavilla';

  @override
  String get sensitiveContentFilterShow => 'Näytä';

  @override
  String get sensitiveContentFilterBlur => 'Sumenna';

  @override
  String get sensitiveContentFilterBlock => 'Estä';

  @override
  String get sensitiveContentResetButton => 'Palauta';

  @override
  String get sensitiveContentSaveButton => 'Tallenna';

  @override
  String get sensitiveContentAppLockedHint =>
      'Jos haluat valita täällä ”Näytä”, avaa Fluxer verkossa tai työpöytäsovelluksessa, siirry asetuksissa kohtaan ”Tietosuoja” ja ota käyttöön ”Salli 18+-sisältö iPhonessa ja iPadissa”.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa',
      one: '1 tiedosto',
    );
    return 'Ladataan $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Vanhenee $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Vanhenee välillä $start ja $end';
  }

  @override
  String get connectionsTitle => 'Yhteydet';

  @override
  String connectionsDescription(String productName) {
    return 'Linkitä ulkoisia tilejä ja verkkotunnuksia $productName-profiiliisi. Vahvistetut yhteydet näytetään profiilissasi muiden nähtävillä.';
  }

  @override
  String get connectionsEmptyTitle => 'Ei vielä yhteyksiä';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Linkitä Bluesky-tilisi tai vahvista verkkotunnuksen omistajuus näyttääksesi ne profiilissasi.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Vahvista verkkotunnuksen omistajuus näyttääksesi sen profiilissasi.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Verkkotunnus';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Lisää Bluesky-yhteys';

  @override
  String get connectionsAddDomainAriaLabel => 'Lisää verkkotunnusyhteys';

  @override
  String get connectionEdit => 'Muokkaa';

  @override
  String get connectionRemove => 'Poista';

  @override
  String get connectionVerifiedLabel => 'Yhteys on vahvistettu.';

  @override
  String get connectionUnverifiedLabel => 'Yhteyttä ei ole vahvistettu.';

  @override
  String get connectionAddTitle => 'Lisää yhteys';

  @override
  String get connectionTypeLabel => 'Yhteyden tyyppi';

  @override
  String get connectionHandleLabel => 'Käyttäjätunnus';

  @override
  String get connectionDomainLabel => 'Verkkotunnus';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Tämä yhteys on jo olemassa.';

  @override
  String get connectionConnectBluesky => 'Yhdistä Blueskyllä';

  @override
  String get connectionContinue => 'Jatka';

  @override
  String get connectionVerifyTitle => 'Vahvista yhteys';

  @override
  String get connectionVerifyInstructions =>
      'Käytä alla olevaa tietoa verkkotunnuksen omistajuuden todistamiseen.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT -tietue';

  @override
  String get connectionDnsHostLabel => 'Isäntä';

  @override
  String get connectionDnsValueLabel => 'Arvo';

  @override
  String get connectionCopyHost => 'Kopioi isäntä';

  @override
  String get connectionCopyValue => 'Kopioi arvo';

  @override
  String get connectionCopied => 'Kopioitu!';

  @override
  String get connectionTokenFileTitle => 'Julkaise tunnustiedosto';

  @override
  String get connectionTokenFileDescription =>
      'Lataa **fluxer-verification** ja sijoita se **.well-known** -kansioosi, jotta voimme vahvistaa verkkotunnuksen.';

  @override
  String get connectionTokenFileDownload => 'Lataa fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Tiedosto sisältää vahvistustunnisteen, jonka haemme osoitteesta **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Tallenna fluxer-verification';

  @override
  String get connectionVerifyButton => 'Vahvista';

  @override
  String get connectionBack => 'Takaisin';

  @override
  String get connectionEditTitle => 'Muokkaa yhteyttä';

  @override
  String get connectionEditDescription =>
      'Valitse, kuka voi nähdä tämän yhteyden profiilissasi.';

  @override
  String get connectionVisibilityEveryone => 'Kaikki';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Salli kenen tahansa nähdä tämä yhteys profiilissasi';

  @override
  String get connectionVisibilityFriends => 'Kaverit';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Salli kavereidesi nähdä tämä yhteys';

  @override
  String get connectionVisibilityCommunityMembers => 'Yhteisön jäsenet';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Salli yhteisöjesi jäsenten nähdä tämä yhteys';

  @override
  String get connectionRemoveTitle => 'Poista yhteys';

  @override
  String get connectionRemoveDescription =>
      'Haluatko varmasti poistaa tämän yhteyden? Tätä toimintoa ei voi peruuttaa.';

  @override
  String get connectionRemoveConfirm => 'Poista';

  @override
  String get connectionsLoadError => 'Yhteyksien lataaminen epäonnistui';

  @override
  String get connectionsReorderError => 'Järjestyksen päivitys epäonnistui';

  @override
  String get connectionInitiateFailed =>
      'Vahvistuksen aloittaminen epäonnistui. Yritä uudelleen.';

  @override
  String get connectionVerifyFailed =>
      'Vahvistaminen epäonnistui. Tarkista DNS-tietueesi ja yritä uudelleen.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Bluesky-valtuutuksen aloittaminen epäonnistui.';

  @override
  String get connectionUpdateFailed => 'Yhteyden päivittäminen epäonnistui';

  @override
  String get connectionRemoveFailed => 'Yhteyden poistaminen epäonnistui';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification tallennettu';

  @override
  String get connectionTokenSaveFailedToast =>
      'Tiedoston tallentaminen epäonnistui';

  @override
  String get connectionEnterHandle => 'Syötä Bluesky-käyttäjätunnus.';

  @override
  String get connectionEnterDomain => 'Syötä verkkotunnus.';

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
  String get lookAndFeelThemeSectionTitle => 'Teema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Valitse järjestelmän, tumman, hiilenmustan tai vaalean ulkoasun välillä.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Laaja dynaaminen alue';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Hallitse, miten HDR-kuvat näkyvät HDR-yhteensopivilla näytöillä.';

  @override
  String get lookAndFeelHdrFullName => 'Täysi dynaaminen alue';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Näytä HDR-kuvat täydellä kirkkaudella ja väriskaalalla.';

  @override
  String get lookAndFeelHdrStandardName => 'Vakioalue';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Sovita HDR-kuvat vakiokirkkausalueelle, mikä laskee huippukirkkautta.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR-näyttötila';

  @override
  String get lookAndFeelThemeDark => 'Tumma teema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tumma (vanha) teema';

  @override
  String get lookAndFeelThemeCoal => 'Hiiliteema';

  @override
  String get lookAndFeelThemeLight => 'Vaalea teema';

  @override
  String get lookAndFeelThemeSystem => 'Järjestelmän teema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synkronoi teema laitteiden välillä';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Kun käytössä teeman muutokset synkronoidaan kaikkiin laitteisiisi. Kun poissa käytöstä, tämä laite käyttää omaa teema-asetustaan.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Järjestelmäteema poistaa synkronoinnin automaattisesti käytöstä seuratakseen järjestelmäsi asetusta tällä laitteella.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Teeman synkronointi tiliisi epäonnistui. Yritä uudelleen.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Teeman värit';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Mukauta teeman yksittäisiä värejä tällä laitteella.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Muokataan: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme Studio -synkronointi';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Käytä Theme Studion värejä';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Kun käytössä, työpöydän Theme Studiossa tehdyt värimuutokset tulevat käyttöön tällä laitteella. Kun poissa käytöstä, tämä laite säilyttää omat värinsä.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Lähetä värimuutokset Theme Studioon';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Kun käytössä, täällä muuttamasi värit synkronoidaan Theme Studioon muilla laitteillasi. Kun poissa käytöstä, työpöydän Theme Studio säilyttää omat värinsä.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Työpöydän Theme Studion värimuutokset eivät tule käyttöön tällä laitteella.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Tärkeimmät värit';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jos olet asettanut keskustelulle taustakuvan, et näe tätä väriä.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Palauta kaikki värit: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Palautetaanko teeman värit?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Tämä poistaa mukautetut värisi teemalle $mode tällä laitteella.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Brändi ja painikkeet';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat ja viestit';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Sivupalkit ja navigointi';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Teksti';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Otsakkeet';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Tila';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Upotukset ja maininnat';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Korostukset ja hälytykset';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Pinnat ja säätimet';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Keskustelun fonttikoko';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Säädä fonttikokoa keskustelualueella.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Keskustelun fonttikoko';

  @override
  String get lookAndFeelAppZoomTitle => 'Sovelluksen zoomaustaso';

  @override
  String get lookAndFeelAppZoomDescription => 'Säädä sovelluksen zoomaustasoa.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Keskustelun taustakuva';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Valitse tausta keskustelulle. Tämä pysyy tällä laitteella.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Tämä asetus pysyy tällä laitteella';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Keskustelun taustakuva tallennetaan vain tähän laitteeseen eikä synkronoidu muihin laitteisiin.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Oletus';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Mukautettu kuva';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Tähtikenttä';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Väri $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Liukuväri $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Himmennä taustakuva';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Kuvan asettaminen taustakuvaksi epäonnistui.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Viestit';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Valitse, miten viestit näytetään chat-kanavilla.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'Viestiryhmien väli';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Viestien näyttötila';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Väljä';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Tilava asettelu, jossa viestit erottuvat selkeästi toisistaan.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Tiivis';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Mahdollisimman monta viestiä näkyviin mahdollisimman pienellä välistyksellä.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Piilota käyttäjien avatarit';

  @override
  String get lookAndFeelInterfaceTitle => 'Käyttöliittymä';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Mukauta käyttöliittymän osia ja toimintoja.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Kanavaluettelon kirjoitusilmaisimet';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Valitse, miten kirjoitusilmaisimet näkyvät kanavalistassa, kun joku kirjoittaa kanavalla.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Kirjoitusilmaisin + avatarit';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Näytä kirjoitusilmaisin ja käyttäjien profiilikuvat kanavaluettelossa';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Vain kirjoitusilmaisin';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Näytä vain kirjoitusilmaisin ilman profiilikuvia';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Piilotettu';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Älä näytä kirjoitusilmaisimia kanavaluettelossa';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Näytä kirjoitus valitussa kanavassa';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Kun poissa käytöstä (oletus), kirjoitusilmaisimia ei näytetä kanavalla, jota katsot parhaillaan.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'yleinen';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Näppäimistövihjeet';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Hallitse, näkyvätkö näppäimistön pikakuvakeohjeet työkaluvihjeissä.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Piilota näppäimistöohjeet työkaluvihjeissä';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Kun käytössä, pikakuvakeilmaisimet piilotetaan työkaluvihjeiden ponnahdusikkunoissa.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Palvelinvalikko';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Määritä, miten palvelinvalikko näyttää suorat viestit.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count yhteisöä ei ole väliaikaisesti käytettävissä flux capacitor -vian vuoksi.',
      one:
          '1 yhteisö ei ole väliaikaisesti käytettävissä flux capacitor -vian vuoksi.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Yhteisö tilapäisesti pois käytöstä';

  @override
  String get guildUnavailableDescription =>
      'Jokin meni pieleen. Korjaamme ongelmaa.';

  @override
  String get guildNotFoundTitle => 'Tämä ei ole etsimäsi yhteisö.';

  @override
  String get guildNotFoundDescription =>
      'Etsimääsi yhteisöä ei ehkä enää ole tai sinulla ei ole siihen pääsyä.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName on tällä hetkellä vain $productName-henkilöstön jäsenten käytettävissä';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'väliaikaisesti ei käytettävissä';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Kokoa yksityisviestit kansioon';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Kun käytössä, lukemattomat yksityisviestit palvelinvalikossa kootaan $productName-painikkeen kansioon. Napsauta $productName-painiketta DM-sivulla laajentaaksesi tai kootaksesi kansion.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Avaa yhteisöt viimeisimmälle kanavalle';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Yhteisön napauttaminen vie sinut suoraan kanavalle, jota katsoit siellä viimeksi. Pyyhkäise oikealle nähdäksesi sen kanavaluettelon.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanavaluettelo';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Hallitse mykistettyjen kanavien lukemattomien viestien ilmaisimia kanavaluetteloissa.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Näytä lukemattomien viestien ilmaisin mykistetyillä kanavilla';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Kun käytössä, mykistetyt kanavat näyttävät himmeän lukemattomien ilmaisimen vasemmalla puolella. Maininnat näkyvät edelleen tämän asetuksen mukaisesti.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktiiviset nyt';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Hallitse, miten Nyt aktiiviset näkyvät sovelluksessa.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Näytä Aktiiviset nyt -paneeli aloitusnäytöllä';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Näytä Aktiiviset nyt -paneeli aloitusnäytöllä, niin löydät äänikanavilla aktiiviset kaverit. Näet esikatselun, kanavan kontekstin, ketkä ovat jo paikalla ja nopean tavan liittyä mukaan.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Hallitse suosikkien näkyvyyttä kaikkialla sovelluksessa.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Kun käytössä, voit lisätä kanavia suosikkeihin ja ne näkyvät Suosikit-osiossa. Kun poissa käytöstä, kaikki suosikkeihin liittyvät käyttöliittymäelementit (painikkeet, valikkokohteet) piilotetaan. Nykyiset suosikkisi säilytetään.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Tähtää kanavia chat-otsikosta pitääksesi ne täällä.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Henkilökohtainen tilasi, josta löydät nopeasti suosikkikanavasi, -yksityisviestisi ja -ryhmäsi. Lisää kanava tähän napsauttamalla sen vieressä olevaa tähteä.';

  @override
  String get favoritesWelcomeTip =>
      'Eikö ole sinua varten? Voit poistaa sen käytöstä milloin tahansa.';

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
  String get favoritesCreateCategory => 'Luo kategoria';

  @override
  String get favoritesCategoryNameLabel => 'Kategorian nimi';

  @override
  String get favoritesHideMutedChannels => 'Piilota mykistetyt kanavat';

  @override
  String get favoritesShowMutedChannels => 'Näytä mykistetyt kanavat';

  @override
  String get favoritesSetNickname => 'Aseta lempinimi';

  @override
  String get favoritesNicknameLabel => 'Lempinimi';

  @override
  String get favoritesSaveNickname => 'Tallenna lempinimi';

  @override
  String get favoritesMoveToCategory => 'Siirrä kategoriaan';

  @override
  String get favoritesUncategorized => 'Luokittelematon';

  @override
  String get favoritesOtherCategory => 'Muu';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Tämä piilottaa kaikki suosikkeihin liittyvät käyttöliittymäelementit, mukaan lukien painikkeet ja valikkokohteet. Nykyiset suosikkisi säilytetään ja ne voidaan ottaa uudelleen käyttöön milloin tahansa kohdasta Asetukset > Lisäasetukset > Ulkoasu.';

  @override
  String get favoritesDirectMessageSubtitle => 'Yksityisviesti';

  @override
  String get messagesMediaDisplayGroupTitle => 'Näyttö';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Hallitse viestien, median ja muun sisällön näyttämistä.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Mukauta median kokomieltymyksiä ja painikkeita.';

  @override
  String get messagesMediaInputGroupTitle => 'Syöttö';

  @override
  String get messagesMediaInputGroupDescription =>
      'Mukauta viestinsyötön asetuksia.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Sivupalkki';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Määritä, miten yhteisön sivupalkki näytetään.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Piilota mykistetyt kanavat oletuksena';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Piilota mykistetyt kanavat automaattisesti sivupalkista, kun liityt uusiin yhteisöihin';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Piilotetaanko mykistetyt kanavat oletuksena?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Uusissa yhteisöissä, joihin liityt, mykistetyt kanavat piilotetaan automaattisesti. Haluatko ottaa tämän asetuksen käyttöön myös kaikissa nykyisissä yhteisöissäsi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Lopetetaanko mykistettyjen kanavien piilottaminen oletuksena?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Uusissa yhteisöissä, joihin liityt, mykistetyt kanavat eivät enää piiloudu automaattisesti. Haluatko näyttää mykistetyt kanavat myös kaikissa nykyisissä yhteisöissäsi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Käytä kaikissa yhteisöissä';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Näytä kaikissa yhteisöissä';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Vain uudet yhteisöt';

  @override
  String get messagesMediaDisplaySectionTitle => 'Median näyttäminen';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Hallitse kuvien, videoiden ja muun median näyttämistä. Kaikki media skaalataan ja muunnetaan. Erittäin suuria tiedostoja, joita ei voida pakata esikatseluun, ei upoteta näistä asetuksista riippumatta.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Kun lähetetty linkkeinä chattiin';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Kun media ladataan suoraan palveluun $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Linkkien esikatselu';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Hallitse, miten verkkosivustolinkit esikatsellaan chatissa';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Näytä upotukset ja verkkosivujen esikatselut';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaktiot';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Määritä hymiö-reaktiot viesteihin';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Näytä emojireaktiot viesteissä';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoilerisisältö';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Hallitse spoilerisisällön näyttämistä';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Näytä spoilerisisältö';

  @override
  String get messagesMediaSpoilersOnClickName => 'Napsautettaessa';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Näytä spoilerisisältö napsautettaessa';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Kanavilla, joita moderoin';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Näytä aina spoilerisisältö kanavilla, joissa sinulla on \"Hallitse viestejä\" -oikeus';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Aina';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Näytä spoilereiden sisältö aina';

  @override
  String get messagesMediaSizeSectionTitle => 'Median kokomääritykset';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Mukauta upotetun ja liitetyn median enimmäisnäyttökokoa. Pienemmät koot käyttävät vähemmän näyttötilaa, kun taas suuremmat koot näyttävät enemmän yksityiskohtia.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Linkkien media (upotukset)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Ladattujen liitteiden media';

  @override
  String get messagesMediaSizeCompactName => 'Tiivis (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Pienempi median koko';

  @override
  String get messagesMediaSizeComfortableName => 'Mukava (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Suurempi median koko enemmän yksityiskohtia';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-toiminta';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Hallitse GIF-tiedostojen lisäämistä chat-keskusteluun';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Lähetä GIF-kuvat automaattisesti, kun ne on valittu';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kameran lataukset';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Valitse, säilytetäänkö laitteellasi sovelluksen sisäisellä kameralla otetut kuvat ja videot';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Tallenna laitteeseen';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Ilmeiden automaattinen täydennys (kaksoispisteen automaattinen täydennys)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Hallitse, mitä ilmeiden automaattisessa täydennyksessä näkyy, kun kirjoitat kaksoispisteen. Mukauta, mitä ehdotuksia näytetään mieltymystesi mukaan.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Näytä oletusemojit ilmaisujen automaattisessa täydennyksessä';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Näytä mukautetut emojit ilmaisujen automaattisessa täydennyksessä';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Näytä tarrat ilmaisujen automaattisessa täydennyksessä';

  @override
  String get accessibilitySaturationTitle => 'Kylläisyys';

  @override
  String get accessibilityVisualGroupTitle => 'Visuaaliset asetukset';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'Alleviivaa linkit aina';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Näytä kuvien vaihtoehtoinen teksti';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Näytä kuvien alla vaihtoehtoinen teksti, jos se on saatavilla.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Himmennä yliviivattua tekstiä';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Yksityisviestien esikatselut';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Yksityisviestien esikatselutila';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Kaikki viestit';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Näytä viestien esikatselut kaikissa yksityisviesteissä';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Vain lukemattomat yksityisviestit';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Näytä viestien esikatselut vain yksityisviesteissä, joissa on lukemattomia viestejä';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Ei mitään';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Älä näytä viestien esikatseluja yksityisviestiluettelossa';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Näytönlukuohjelma';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Määritä, miten $productName toimii ruudunlukijoiden kanssa.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Ilmoita uusista viesteistä';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Anna ruudunlukijoiden ilmoittaa uusista viesteistä niiden saapuessa avoinna olevalle kanavalle. Ilmoitusääniin tämä ei vaikuta.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekstistä puheeksi';

  @override
  String get accessibilityTtsGroupDescription =>
      'Valitse puhutun tekstin nopeus.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'Puheen toistonopeus';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Toista näyte';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Hiljennä näyte';

  @override
  String get accessibilityPreviewButtonLabel => 'Esikatselupainike';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Näin linkit näkyvät: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Esikatselukäyttäjä';

  @override
  String get accessibilityKeyboardGroupTitle => 'Näppäimistö';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Näytä kohdistuskehys chat-tekstikentässä';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Esc-näppäin sulkee näppäimistötilan';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Näytä pikavalikon pikanäppäimet';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Vahvista ennen puhelun aloittamista';

  @override
  String get accessibilityAnimationGroupTitle => 'Animaatio';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Vähennetty liike on käytössä, joten sisältöanimaatiot on oletusarvoisesti keskeytetty. Voit silti ottaa minkä tahansa niistä takaisin käyttöön, jotta se jatkaa toistoa.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Toista animoituja emojeita';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Toista GIF-kuvat automaattisesti';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Toista GIF-kuvat automaattisesti, kun $productName on aktiivinen';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Toistetaan, vaikka vähennetty liike on käytössä.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Keskeytetty vähennetyn liikkeen vuoksi. Ota käyttöön, jotta animoidut emojit jatkavat toistoa.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Keskeytetty vähennetyn liikkeen vuoksi. Ota käyttöön, jotta GIF-kuvat jatkavat toistoa.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Tarra-animaatiot';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Tarra-animaatioiden asetus';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Animoi aina';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Tarrat animoituvat aina';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animoi napautettaessa';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Tarrat animoituvat, kun napautat niitä';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Tarrat animoituvat, kun viet hiiren niiden päälle tai käytät niitä';

  @override
  String get accessibilityStickerNeverAnimateName => 'Älä koskaan animoi';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Tarrat eivät koskaan animoidu';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Aina animoitu, vaikka liikkeen vähennys on käytössä.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Vähennetty liike rajoittaa tarrat animoitumaan vain vuorovaikutuksessa. Valitse ”animoi aina” ohittaaksesi tämän.';

  @override
  String get accessibilityMotionGroupTitle => 'Liike';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synkronoi liikkeen vähennys järjestelmän kanssa';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Käytä tämän laitteen järjestelmän vähennetyn liikkeen asetusta tai mukauta sitä alla.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Vähennä liikettä';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Poista animaatiot ja siirtymät käytöstä. Ohjataan tällä hetkellä järjestelmäasetuksistasi.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Poista animaatiot ja siirtymät käytöstä koko sovelluksessa.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animoidut emojit, GIF-kuvat ja tarrat pysyvät hallinnassasi Animaatio-välilehdellä.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Aloitetaanko puhelu?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Haluatko varmasti aloittaa tämän puhelun?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Aloita puhelu';

  @override
  String get accessibilityTtsSampleDescription =>
      'Kuule esimerkkilause valitsemallasi nopeudella.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, tulin tulevaisuudesta. Saavuin tänne aikakoneella, jonka sinä keksit. Nyt tarvitsen apuasi päästäkseni takaisin vuoteen 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Puhesynteesi ei ole käytettävissä tässä laitteessa.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Puheen toisto epäonnistui. Yritä uudelleen tai tarkista, että ääni toimii.';

  @override
  String get ttsSubstitutionUnknownUser => 'tuntematon käyttäjä';

  @override
  String get ttsSubstitutionUnknownRole => 'tuntematon rooli';

  @override
  String get ttsSubstitutionUnknownChannel => 'tuntematon kanava';

  @override
  String get ttsSubstitutionCodeBlock => 'koodilohko';

  @override
  String get ttsSubstitutionSpoiler => 'spoileri';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'kauttaviiva $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName sanoi: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$authorName vastasi käyttäjälle $replyAuthorName: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'lähetti tarran';

  @override
  String get ttsSentAttachment => 'lähetti liitteen';

  @override
  String ttsSentAttachments(int count) {
    return 'lähetetty $count liitettä';
  }

  @override
  String get ttsSentEmbed => 'lähetti upotuksen';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author lähetti viestin $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Liite lähetetty';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username kiinnitti viestin tälle kanavalle.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username lisäsi käyttäjän $userName ryhmään.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username lisäsi jonkun ryhmään.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username on poistunut ryhmästä.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username poisti käyttäjän $userName ryhmästä.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username poisti jonkun ryhmästä.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username vaihtoi kanavan nimeksi $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username vaihtoi kanavan nimen.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username vaihtoi kanavan kuvakkeen.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username aloitti puhelun.';
  }

  @override
  String get systemCallJoinTheCall => 'Liity puheluun';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username aloitti puhelun, joka kesti $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Missasit puhelun käyttäjältä $username, joka kesti $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Missasit puhelun käyttäjältä $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'muutama sekunti';

  @override
  String get systemCallDurationMinute => 'minuutti';

  @override
  String get systemCallDurationOneYear => '1 vuosi';

  @override
  String get systemCallDurationOneMonth => '1 kuukausi';

  @override
  String get systemCallDurationOneWeek => '1 viikko';

  @override
  String get systemCallDurationOneDay => '1 päivä';

  @override
  String get systemCallDurationOneHour => '1 tunti';

  @override
  String systemCallDurationYears(int count) {
    return '$count vuotta';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count kuukautta';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count viikkoa';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count päivää';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count tuntia';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minuuttia';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Päivitä $productName, jotta voit tarkastella tätä viestiä.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Ääniyhteyden vahvistus';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Olet jo yhdistetty tähän äänikanavaan $count muusta laitteesta. Mitä haluat tehdä?',
      one:
          'Olet jo yhdistetty tähän äänikanavaan 1 muusta laitteesta. Mitä haluat tehdä?',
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
  String get voiceConnectionConfirmSwitch => 'Vaihda tähän laitteeseen';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Liity vain (säilytä muut yhteydet)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Älä tee mitään, en halua liittyä';

  @override
  String get voiceJoinFailedTitle => 'Ei voitu liittyä äänipuheluun';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Et voi erottaa muita laitteitasi. Yritä uudelleen hetken kuluttua.';

  @override
  String get voiceChannelJoin => 'Liity äänikanavalle';

  @override
  String get voiceCallJoin => 'Liity puheluun';

  @override
  String get voiceChannelJoinConnect => 'Yhdistä äänikanavaan';

  @override
  String get voiceChannelNoConnectPermission =>
      'Sinulla ei ole oikeutta liittyä tälle äänikanavalle';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofoni-, kamera- ja näytönjakosisältö on päästä päähän -salattua.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofoni-, kamera- ja näytönjakosisältö on päästä päähän -salattua.';

  @override
  String get voiceChannelE2eeBroken =>
      'Päästä päähän -salaus ei ole käytettävissä, koska tässä äänikanavassa on osallistuja, jota ei tueta.';

  @override
  String get voiceCallE2eeBroken =>
      'Päästä päähän -salaus ei ole käytettävissä, koska puhelussa on osallistuja, jota ei tueta.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Tämä asiakasohjelma on päivitettävä ennen tähän salattuun puheluun liittymistä.';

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
      'Mikrofonin käynnistäminen epäonnistui. Olet edelleen puhelussa.';

  @override
  String get voiceChannelStatusConnecting => 'Yhdistetään…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobiililaite';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Työpöytälaite';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Yhteisön mykistämä';

  @override
  String get voiceParticipantTooltipMuted => 'Mykistetty';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Yhteisön kuurottama';

  @override
  String get voiceParticipantTooltipDeafened => 'Äänet mykistetty';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Yhteys: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osallistujaa',
      one: '1 osallistuja',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Poistu';

  @override
  String get voiceControlMute => 'Mykistä';

  @override
  String get voiceControlUnmute => 'Poista mykistys';

  @override
  String get voiceControlDeafen => 'Mykistä äänet';

  @override
  String get voiceControlUndeafen => 'Palauta äänet';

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
  String get voiceControlFlipCamera => 'Vaihda kameraa';

  @override
  String get voiceControlScreenShare => 'Näytön jako';

  @override
  String get voiceScreenShareNotificationText => 'Näyttösi jaetaan.';

  @override
  String get voiceControlDisconnect => 'Katkaise yhteys';

  @override
  String get voiceInChat => 'Äänichatissa';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Yhteyttä ei voitu muodostaa';

  @override
  String get voiceConnectionRetry => 'Yritä uudelleen';

  @override
  String get voiceConnectionDismiss => 'Poista';

  @override
  String get voiceCallControlsSheetLabel => 'Puhelun hallinta';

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
  String get voiceConnectionDisconnected => 'Yhteys katkaistu';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mitataan viivettä...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Siirry kohtaan $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Muuta sivupalkin kokoa';

  @override
  String get voiceConnectionTitle => 'Ääniyhteys';

  @override
  String get voiceConnectionAdvancedStats => 'Lisäasetukset';

  @override
  String get voiceShowCallAvatars => 'Näytä puhelun profiilikuvat';

  @override
  String get voiceShowConnectionId => 'Näytä yhteyden tunnus';

  @override
  String get voiceAudioProcessing => 'Äänenkäsittely';

  @override
  String get voiceConnectionSessionSection => 'Istunto';

  @override
  String get voiceConnectionDurationLabel => 'Kesto';

  @override
  String get voiceConnectionParticipantsLabel => 'Osallistujat';

  @override
  String get voiceConnectionNetworkSection => 'Verkko';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Viiveen vaihtelu';

  @override
  String get voiceConnectionSendLabel => 'Lähetä';

  @override
  String get voiceConnectionReceiveLabel => 'Vastaanota';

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
    return '$bandwidth kt/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Mykistä mikrofoni';

  @override
  String get userAreaUnmuteMicrophone => 'Poista mikrofonin mykistys';

  @override
  String get userAreaUserSettings => 'Käyttäjäasetukset';

  @override
  String get voiceParticipantMenuViewProfile => 'Näytä profiili';

  @override
  String get voiceParticipantMenuReport => 'Ilmoita';

  @override
  String get voiceParticipantMenuFocus => 'Kohdista tähän henkilöön';

  @override
  String get voiceParticipantMenuUnfocus => 'Poista kohdistus';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Mykistä mikrofoni yhteisössä';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Mykistä äänet yhteisössä';

  @override
  String get voiceParticipantMenuUserVolume => 'Käyttäjän äänenvoimakkuus';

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
  String get voiceParticipantMenuStreamVolume => 'Striimin äänenvoimakkuus';

  @override
  String get voiceParticipantMenuStopStreaming => 'Lopeta striimaus';

  @override
  String get voiceControlChat => 'Keskustelu';

  @override
  String get voiceCallViewModeLabel => 'Näytä';

  @override
  String get voiceCallViewModeGrid => 'Ruudukko';

  @override
  String get voiceCallViewModeFocus => 'Kohdistus';

  @override
  String get voicePanelSettingsSectionTitle => 'Ääniasetukset';

  @override
  String get voicePanelUseEarpieceLabel => 'Käytä kuuloketta';

  @override
  String get voiceOutputRouteSpeaker => 'Kaiutin';

  @override
  String get voiceOutputRouteEarpiece => 'Kuuloke';

  @override
  String get voiceOutputRouteHeadset => 'Kuulokkeet';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Vaihda äänilähtöä';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Näytä vain videot';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Näytä vain osallistujat, joilla on kamera päällä.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Näytä oma kamerani';

  @override
  String get voicePrioritizeSpeakersLabel => 'Priorisoi puhujat';

  @override
  String get voiceTextChatShow => 'Näytä chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukematonta viestiä',
      one: '$count lukematon viesti',
    );
    return 'Näytä chat, jossa on $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Kameran käyttöoikeus vaaditaan videota varten.';

  @override
  String get voiceMicPermissionRequired =>
      'Salli mikrofonin käyttö, jotta voit poistaa mykistyksen tässä puhelussa.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Näytönjaon käynnistäminen epäonnistui. Yritä uudelleen.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Näytönjaon käyttöoikeus evättiin.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Näytönjako ei ole käytettävissä tässä laitteessa.';

  @override
  String get voiceWatchStream => 'Katso lähetystä';

  @override
  String get voiceStopWatching => 'Lopeta katselu';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Lopeta nykyisen striimin katselu';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Koko näyttö';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Poistu koko näytöstä';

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
    return 'Zoomaus $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Lähetät';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Striimisi on livenä osallistujille.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video käyttäjältä, jonka olet estänyt';

  @override
  String get voiceLiveBadge => 'LIVE';

  @override
  String get dmVoiceViewCall => 'Näytä puhelu';

  @override
  String get dmVoiceCallFullScreen => 'Koko näyttö';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Avaa puhelu koko näytölle';

  @override
  String get dmVoiceStripStatusConnecting => 'Yhdistetään…';

  @override
  String get dmVoiceStripStatusInCall => 'Puhelussa';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Äänipuhelu';

  @override
  String get dmVoiceCallBarConnecting => 'Yhdistetään…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Suora puhelu';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Ryhmäpuhelu';

  @override
  String get dmVoiceCallBarIssueFallback => 'Ääniongelma';

  @override
  String get dmVoiceFullscreenTitle => 'Ääni';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Ääni yhdistetty';

  @override
  String get notificationsPageTitle => 'Ilmoitukset';

  @override
  String get notificationsFilterUnreads => 'Lukemattomat';

  @override
  String get notificationsFilterMentions => 'Maininnat';

  @override
  String get notificationsBookmarksTooltip => 'Kirjanmerkit';

  @override
  String get notificationsMentionFilterTooltip => 'Suodata mainintoja';

  @override
  String get notificationsMentionFiltersTitle => 'Mainintasuodattimet';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Sisällytä @kaikki- ja @tässä-maininnat';

  @override
  String get notificationsMentionIncludeRoles => 'Sisällytä roolien maininnat';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Sisällytä kaikki yhteisömaininnat';

  @override
  String get notificationsNoUnreadTitle => 'Ei lukemattomia viestejä';

  @override
  String get notificationsNoUnreadBody => 'Olet lukenut kaikki.';

  @override
  String get notificationsNoMentionsTitle => 'Ei viimeaikaisia mainintoja';

  @override
  String get notificationsNoMentionsBody =>
      'Kaikki sinua koskevat @maininnat näkyvät täällä 7 päivän ajan.';

  @override
  String get notificationsMentionsEndTitle => 'Ei enempää näytettävää.';

  @override
  String get notificationsMentionsEndBody =>
      'Olet nähnyt kaikki viimeaikaiset mainintasi. Älä huoli, lisää ilmestyy pian.';

  @override
  String get notificationsJump => 'Siirry';

  @override
  String get notificationsRemoveMentionTooltip => 'Poista maininta';

  @override
  String get notificationsViewAllUnread => 'Näytä kaikki lukemattomat';

  @override
  String get notificationsMarkAsRead => 'Merkitse luetuksi';

  @override
  String get notificationsExpand => 'Laajenna';

  @override
  String get notificationsCollapse => 'Tiivistä';

  @override
  String get notificationsMessageUnavailable => 'Tätä viestiä ei voitu ladata.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author mainitsi sinut ($place):';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author vastasi sinulle ($place):';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author mainitsi sinut:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author vastasi sinulle:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Lähetä vastaus';

  @override
  String get notificationsRecentActivity => 'Viimeaikainen toiminta';

  @override
  String get notificationsRemoveNotification => 'Poista ilmoitus';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining merkkiä jäljellä';
  }

  @override
  String get characterCounterTooLong => 'Viesti on liian pitkä';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Viestin enimmäispituus on $maxLengthString merkkiä. Lyhennä tätä viestiä, jotta voit lähettää sen.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining merkkiä jäljellä. Hanki $productName kirjoittaaksesi jopa $premiumMaxLength merkkiä.';
  }

  @override
  String get chatMessageFailedToSend => 'Viestin lähettäminen epäonnistui';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Viestin lähettäminen epäonnistui. Napauta valintojen näyttämiseksi.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Viestiäsi ei voitu toimittaa. Tämä johtuu yleensä siitä, että et jaa yhteisöä vastaanottajan kanssa tai vastaanottaja hyväksyy suoria viestejä vain ystäviltä. Saatat myös joutua säätämään omia suorien viestien yksityisyysasetuksiasi kohdassa $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Viestiäsi ei voitu toimittaa. Sinun on viimeisteltävä tilisi rekisteröinti, jotta voit lähettää yksityisviestejä.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Viestiäsi ei voitu toimittaa. Sinun on viimeisteltävä tilisi rekisteröinti, jotta voit lähettää viestejä.';

  @override
  String get chatSendFailureContentBlocked =>
      'Viestiäsi ei voitu toimittaa, koska turvajärjestelmämme merkitsivät sen. Jos uskot tämän olevan virhe, ota yhteyttä tukeen.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Viestiäsi ei voitu toimittaa, koska turvajärjestelmämme merkitsivät sen. Jos uskot tämän olevan virhe, ota yhteyttä tämän instanssin ylläpitäjiin.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Viestiäsi ei voitu toimittaa, koska se sisälsi aikuisille tarkoitettuja hymiöitä tai tarroja, joita ei sallita tässä yhteydessä.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Vain sinä näet tämän viestin.';

  @override
  String get chatClientSystemDismiss => 'Hylkää';

  @override
  String get privacyDashboardCommunicationSection => 'Viestintä';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profiilin yksityisyys';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Kaverit ja yksityisviestit';

  @override
  String get privacyDashboardActivitySharingSection => 'Aktiviteetin jakaminen';

  @override
  String get privacyDashboardSensitiveContentSection =>
      'Arkaluonteinen sisältö';

  @override
  String get privacyDashboardDataExportSection => 'Tietojen vienti';

  @override
  String get privacyDashboardDataDeletionSection => 'Tietojen poistaminen';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Kuka voi nähdä koko profiilisi';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Kaverit ja kaikki yhteisöt';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Koko profiilisi näkyy kavereillesi ja kaikille yhteisöjesi jäsenille';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Vain kaverit ja pienet yhteisöt';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Koko profiilisi näkyy kavereillesi ja niiden yhteisöjesi jäsenille, joissa on enintään 200 jäsentä';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Vain kaverit';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Koko profiilisi näkyy vain kavereillesi';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Kaveripyynnöt';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Kaikki';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Kaverien kaverit';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Yhteisön jäsenet';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Yksityisviestit';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Salli yksityisviestit yhteisön jäseniltä';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Salli yhteisöbottien lähettämät yksityisviestit';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Saapuvat puhelut';

  @override
  String get privacyDashboardAllowedCallers => 'Sallitut soittajat';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Estä kaikki saapuvat puhelut';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Salli vain ystävien soittaa sinulle (suositus)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Salli ystävät sekä lisäryhmät, jotka valitset';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Salli kenen tahansa soittaa sinulle, myös tuntemattomien';

  @override
  String get privacyDashboardAdditionalGroups => 'Lisäryhmät';

  @override
  String get privacyDashboardRingBehavior => 'Soittoasetukset';

  @override
  String get privacyDashboardSilentCalls => 'Äänettömät puhelut kaikilta';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Ketkä voivat lisätä sinut ryhmäkeskusteluihin';

  @override
  String get privacyDashboardAllowedInvites => 'Sallitut kutsut';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Älä anna kenenkään lisätä sinua ryhmäkeskusteluihin kysymättä';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Salli vain ystävien lisätä sinut ilman pyyntöä (suositeltu)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Salli ystävien ja lisäryhmien lisätä sinut';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Salli kenen tahansa lisätä sinut ryhmäkeskusteluihin kysymättä';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Puheaktiivisuus Aktiiviset nyt -osiossa';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Jaa äänitoimintasi kavereiden kanssa';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Jaetaanko äänitoiminta kaikkien kavereiden kanssa?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Lopetetaanko puheaktiivisuuden jakaminen kaikille kavereille?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Olet aloittamassa puheaktiivisuutesi jakamisen kaikkien nykyisten ja tulevien kavereidesi kanssa. Tästä lähetetään päivitys heille kaikille, ja asetusta voi muuttaa uudelleen vasta 24 tunnin kuluttua.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Olet lopettamassa puheaktiivisuutesi jakamisen kaikkien nykyisten ja tulevien kavereidesi kanssa. Tästä lähetetään päivitys heille kaikille, ja asetusta voi muuttaa uudelleen vasta 24 tunnin kuluttua.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Kyllä, jaa kaikille kavereille';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Kyllä, lopeta jakaminen';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Käytettävissä uudelleen, kun $time on kulunut';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Puheaktiivisuuden jakaminen päivitetty';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Puheaktiivisuuden jakamista ei voitu päivittää juuri nyt';

  @override
  String get privacyDashboardDataExportDesc =>
      'Luo ladattava arkisto tilitiedoistasi, mukaan lukien viestit ja liitteiden URL-osoitteet. Useimmat haluavat kaiken, mutta voit rajata sisältöä alla.';

  @override
  String get privacyDashboardExportMyData => 'Vie tietoni';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Poista pysyvästi lähettämäsi viestit yksityisviesteistä, ryhmäkeskusteluista ja yhteisöistä. Toiminto suoritetaan taustalla, ja saat yksityisviestin, kun se on valmis.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Poista viestini';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Sallitaanko yksityisviestit yhteisön jäseniltä?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Estetäänkö yhteisön jäsenten yksityisviestit?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Sallitaanko bottien lähettää sinulle yksityisviestejä?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Estetäänkö botteja lähettämästä sinulle yksityisviestejä?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Haluatko sallia yksityisviestit myös nykyisten yhteisöjesi jäseniltä?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Haluatko estää myös yksityisviestit nykyisten yhteisöjesi jäseniltä?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Haluatko sallia yksityisviestit myös nykyisten yhteisöjesi boteilta?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Haluatko estää botit myös nykyisistä yhteisöistäsi?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Voit muuttaa tätä asetusta myös yhteisökohtaisesti painamalla yhteisön nimeä pitkään ja valitsemalla Tietosuoja-asetukset.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Salli kaikille yhteisöille';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'Estä kaikissa yhteisöissä';

  @override
  String get privacyDashboardDmConfirmSkip => 'Ohita tämä vaihe';

  @override
  String get privacyDashboardDataRequestGoBack => 'Takaisin';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Vie tietoni';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Poista viestini';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Käsittelemme tämän mahdollisimman pian. Saat sähköpostin, kun arkistosi on valmis.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Käsittelemme tämän mahdollisimman pian. Saat meiltä yksityisviestin, kun se on valmis.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Mitä sisällytetään';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Kaikki';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Vie kaikki lähettämäsi viestit sekä kaikki tilisi asetukset, jäsenyydet ja metatiedot.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Mukautettu valinta';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Valitse arkistoon sisällytettävät keskustelutyypit, yhteisöt ja aikaväli.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Valitse sisällytettävät kohteet';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Valitse, millaisia keskusteluja haluat siivota.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Vain paikat, joihin minulla ei ole enää pääsyä';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Poista viestejä vain yhteisöistä ja ryhmäkeskusteluista, joista olet lähtenyt tai joista sinut on poistettu.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Mitkä keskustelut';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Valitse keskustelutyypit, jotka haluat sisällyttää.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Avoimet yksityisviestit';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Suljetut yksityisviestit';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Ryhmäkeskustelut';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Yhteisöt';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Mitkä yhteisöt';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Yhteisösuodatin';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Sisällytä kaikki valittuja lukuun ottamatta';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Vain valitut';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Et ole tällä hetkellä missään yhteisössä.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Aikaväli';

  @override
  String get privacyDashboardDataRequestDateMode => 'Aikaväli';

  @override
  String get privacyDashboardDataRequestAllTime => 'Koko ajalta';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Mukautettu aikaväli';

  @override
  String get privacyDashboardDataRequestStartDate => 'Alkamispäivä';

  @override
  String get privacyDashboardDataRequestEndDate => 'Päättymispäivä';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Jätä toinen kenttä tyhjäksi, jos et halua asettaa rajaa kyseiseen ajanjakson päähän.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Valitse vähintään yksi sisällytettävä keskustelutyyppi.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Alkamispäivän on oltava ennen päättymispäivää.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Tarkista ja vahvista';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Luomme ladattavan arkiston kaikista lähettämistäsi viesteistä ja lähetämme sinulle sähköpostin, kun se on valmis. Sähköpostin latauslinkki vanhenee 7 päivän kuluttua.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Luomme ladattavan arkiston, joka vastaa alla olevia suodattimia, ja lähetämme sinulle sähköpostin, kun se on valmis. Sähköpostissa oleva latauslinkki vanhenee 7 päivän kuluttua.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Poista pysyvästi alla olevia suodattimia vastaavat viestit. Tätä toimintoa ei voi kumota.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Tätä toimintoa ei voi peruuttaa, kun se on aloitettu. Ilmoitamme sinulle yksityisviestillä, kun se on valmis.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Pyydä vientiä';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Poista viestit';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Hakualue';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Keskustelut';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Yhteisöt';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Aikaväli';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Ei mitään';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Alkaen $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$end asti';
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
      other: '$count yhteisöä',
      one: '$count yhteisö',
    );
    return 'Kaikki paitsi $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteisöä',
      one: '$count yhteisö',
    );
    return 'Vain $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Avoimet yksityisviestit';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Suljetut yksityisviestit';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Yksityisviestit (avoimet ja suljetut)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Ryhmäkeskustelut';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Yhteisöt';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours tuntia',
      one: '$hours tunti',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuuttia',
      one: '$minutes minuutti',
    );
    return '$_temp0 ja $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours tuntia',
      one: '$hours tunti',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuuttia',
      one: '$minutes minuutti',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekuntia',
      one: '$seconds sekunti',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Yksityisyysasetusten lataaminen epäonnistui';

  @override
  String get privacyDashboardRetry => 'Yritä uudelleen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Asetusten tallentaminen arkaluontoisiin sisältöihin epäonnistui.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Pyynnön suorittaminen epäonnistui.';

  @override
  String get chatMessageDeleteFailed => 'Viestin poisto epäonnistui';

  @override
  String get chatMessageAddReaction => 'Lisää reaktio';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Kaksoisnapauta viestiä reagoidaksesi';

  @override
  String get doubleTapEditHint =>
      'Muokkaa omaa viestiäsi kaksoisnapauttamalla sitä';

  @override
  String get doubleTapReactionEdit => 'Muokkaa';

  @override
  String get doubleTapReactionEditTitle => 'Muokkaa oletusta';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Valitse kaksoisnapautuksen emoji';

  @override
  String get messagesMediaGesturesSectionTitle => 'Eleet';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Määritä viestien kaksoisnapautus ja pyyhkäisy.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reaktioemoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Käytetään, kun kaksoisnapautus lisää reaktion.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Kaksoisnapautuksen toiminto';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Lisää reaktio';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Lisää oletusarvoisen kaksoisnapautusemojisi reaktioksi.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Muokkaa viestiä';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Avaa muokkaimen lähettämissäsi viesteissä. Muihin viesteihin se ei vaikuta.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Ei mitään';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Kaksoisnapautus on poistettu käytöstä.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Pyyhkäisy oikealta vasemmalle';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Vastaa pyyhkäisemällä';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Vastaa viestiin pyyhkäisemällä ja muokkaa omia viestejäsi pitkällä painalluksella.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Näytä kanavan tiedot';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Avaa kanavan tiedot sivupaneeliin pyyhkäisemällä viestiä tai napauttamalla kanavan otsaketta.';

  @override
  String get chatMessageEdit => 'Muokkaa viestiä';

  @override
  String get chatMessageReply => 'Vastaa';

  @override
  String get notificationReplyPlaceholder => 'Viesti';

  @override
  String get notificationReplyFailed => 'Vastauksen lähettäminen epäonnistui';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Viestit';

  @override
  String get notificationChannelDirectMessages => 'Yksityisviestit';

  @override
  String get notificationChannelForumPosts => 'Uudet foorumijulkaisut';

  @override
  String get notificationChannelMessagesSilent => 'Viestit ilman ääntä';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Yksityisviestit ilman ääntä';

  @override
  String get notificationChannelDescription => 'Viestit ja hälytykset';

  @override
  String get notificationNewMessageFallback => 'Uusi viesti';

  @override
  String get notificationLocalUserName => 'Minä';

  @override
  String get notificationGroupDmTitle => 'Ryhmäviesti';

  @override
  String get notificationUnknownSender => 'Tuntematon';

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
  String get chatMessageForward => 'Välitä';

  @override
  String get forwardMessageTitle => 'Välitä viesti';

  @override
  String get forwardSearchHint => 'Hae kanavia tai yksityisviestejä';

  @override
  String get forwardDirectMessagesSection => 'Yksityisviestit';

  @override
  String get forwardCommentHint => 'Lisää kommentti (valinnainen)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Lähetä ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Kanavia ei löytynyt';

  @override
  String get forwardSuccessToast => 'Viesti välitetty';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Kommentit eivät ole käytettävissä, koska valitussa kanavassa on hidastila käytössä.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Odotetaan hitaan tilan päättymistä yhdessä tai useammassa valitussa kanavassa.';

  @override
  String get slowmodeRateLimitedTitle => 'Hidas tila käytössä';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Hidas tila on käytössä – odota $duration ennen kuin lähetät uuden viestin.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Suora lataus on poissa käytöstä hidastuksen aikana.';

  @override
  String get shareMediaTitle => 'Jaa kohteeseen';

  @override
  String get shareMediaMessageHint => 'Lisää valinnainen viesti…';

  @override
  String get shareMediaSendButton => 'Lähetä';

  @override
  String get shareMediaSuccessToast => 'Media jaettu';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Jaettu kohteeseen $count kohteeseen';
  }

  @override
  String get shareMediaFailedToast => 'Median jakaminen epäonnistui';

  @override
  String get forwardDestinationNoSendPermission =>
      'Et voi lähettää viestejä tänne';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Et voi upottaa linkkejä tänne';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Et voi liittää tiedostoja tänne';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Viestien lähettäminen on poistettu käytöstä tässä yhteisössä';

  @override
  String get forwardDestinationTimedOut =>
      'Olet aikakatkaistuna tässä yhteisössä';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Hidastila – odota $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopioi viesti';

  @override
  String get chatMessageCopyEmbedText => 'Kopioi upotuksen teksti';

  @override
  String get chatMessageTranslate => 'Käännä';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Käännetty kielestä $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Näytä alkuperäinen';

  @override
  String get chatMessageSeeTranslation => 'Näytä käännös';

  @override
  String get chatMessageTranslating => 'Kääntää…';

  @override
  String get chatMessageTranslateFailed => 'Viestiä ei voitu kääntää.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Käännös ei ole saatavilla tässä laitteessa.';

  @override
  String get chatMessageSpeak => 'Lue viesti ääneen';

  @override
  String get chatMessageStopSpeaking => 'Lopeta kuuntelu';

  @override
  String get chatMessagePin => 'Kiinnitä viesti';

  @override
  String get chatMessageUnpin => 'Poista viestin kiinnitys';

  @override
  String get chatMessageUnpinIt => 'Irrota kiinnitys';

  @override
  String get chatMessageBookmark => 'Lisää viesti kirjanmerkkeihin';

  @override
  String get chatMessageRemoveBookmark => 'Poista kirjanmerkki';

  @override
  String get chatMessageMarkAsUnread => 'Merkitse lukemattomaksi';

  @override
  String get chatMessageCopyMessageLink => 'Kopioi viestin linkki';

  @override
  String get chatMessageOpenLink => 'Avaa linkki';

  @override
  String get chatMessageCopyLink => 'Kopioi linkki';

  @override
  String get chatMessageCopyMessageId => 'Kopioi viestin tunnus';

  @override
  String get chatMessageViewReactions => 'Näytä reaktiot';

  @override
  String get chatMessageRemoveAllReactions => 'Poista kaikki reaktiot';

  @override
  String get chatMessageDebug => 'Viestin virheenkorjaus';

  @override
  String get messageAlertNote => 'Huomautus';

  @override
  String get messageAlertTip => 'Vinkki';

  @override
  String get messageAlertImportant => 'Tärkeää';

  @override
  String get messageAlertWarning => 'Varoitus';

  @override
  String get messageAlertCaution => 'Huomio';

  @override
  String get chatMessageDebugSheetTitle => 'Viestin virheenkorjaus';

  @override
  String get chatMessageDebugCopyJson => 'Kopioi JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Viestin JSON kopioitu leikepöydälle';

  @override
  String get chatReactionsSheetTitle => 'Reaktiot';

  @override
  String get chatReactionsSheetEmpty => 'Kukaan ei ole vielä reagoinut tällä.';

  @override
  String get chatReactionAddFailed => 'Reaktion lisääminen epäonnistui';

  @override
  String get chatReactionRemoveFailed => 'Reaktion poistaminen epäonnistui';

  @override
  String get chatMessageReport => 'Ilmoita viestistä';

  @override
  String get reportFlowTitleMessage => 'Ilmoita viestistä';

  @override
  String get reportFlowTitleUserProfile => 'Ilmoita profiilista';

  @override
  String get reportFlowTitleCommunity => 'Ilmoita yhteisöstä';

  @override
  String get reportFlowSummaryTitle => 'Tarkista ilmoituksesi';

  @override
  String get reportFlowSummarySubtitle =>
      'Tarkista, että tämä näyttää oikealta ennen lähettämistä.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Ilmoita vain se, minkä uskot vilpittömästi rikkovan sääntöjä. Ilmoitusten väärinkäyttö on vastoin $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'yhteisön sääntöjä';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Ilmoita vain se, minkä uskot vilpittömästi rikkovan sääntöjä, äläkä lähetä samaa ilmoitusta kahdesti.';

  @override
  String get reportFlowSelectedMessage => 'Viesti, josta ilmoitat';

  @override
  String get reportFlowSelectedPerson => 'Henkilö, josta ilmoitat';

  @override
  String get reportFlowSelectedCommunity => 'Yhteisö, josta ilmoitat';

  @override
  String get reportFlowReportCategory => 'Vastauksesi';

  @override
  String get reportFlowSubmit => 'Lähetä ilmoitus';

  @override
  String get reportFlowBack => 'Takaisin';

  @override
  String get reportFlowNext => 'Seuraava';

  @override
  String get reportFlowDone => 'Valmis';

  @override
  String get reportFlowThankYouTitle => 'Ilmoitus lähetetty';

  @override
  String get reportFlowThankYouNoReportTitle => 'Kiitos ilmoituksesta';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName-turvatiimi tarkistaa ilmoituksesi. Emme paljasta, että se tuli sinulta.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Tämän instanssin ylläpitäjät tarkistavat ilmoituksesi. Emme paljasta, että se tuli sinulta.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Kiitos, että kerroit meille. Tämä ei itsessään riko sääntöjämme, joten emme lähettäneet ilmoitusta. Jos se kohdistuu johonkuhun tai sisältää herjasanoja, ilmoita siitä uudelleen ja valitse ”Haitallinen tai loukkaava sisältö”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Kiitos, että kerroit meille. Tämä ei itsessään riko sääntöjämme, joten emme lähettäneet ilmoitusta.';

  @override
  String get reportFlowMoreYouCanDo => 'Vaihtoehtosi';

  @override
  String reportFlowBlockName(String name) {
    return 'Estä $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Piilottaa hänen viestinsä ja estää häntä lähettämästä sinulle viestejä';

  @override
  String get reportFlowBlockButton => 'Estä';

  @override
  String get reportFlowBlockedButton => 'Estetty';

  @override
  String get reportFlowUrgentBanner =>
      'Jos joku on välittömässä vaarassa, ota ensin yhteyttä paikallisiin hätäpalveluihin.';

  @override
  String get reportFlowLoadFailed =>
      'Ilmoituslomakkeen lataaminen epäonnistui.';

  @override
  String get reportFlowTryAgain => 'Yritä uudelleen';

  @override
  String get reportFlowOutdated => 'Ilmoituslomake muuttui. Aloita alusta.';

  @override
  String get reportFlowAlreadyReported =>
      'Olet jo ilmoittanut tästä viestistä.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Olet jo ilmoittanut tästä profiilista tänään.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Olet jo ilmoittanut tästä yhteisöstä.';

  @override
  String get reportFlowRateLimited =>
      'Lähetät ilmoituksia liian nopeasti. Yritä uudelleen myöhemmin.';

  @override
  String get reportFlowSubmitFailed =>
      'Ilmoituksesi ei mennyt perille. Yritä uudelleen.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Viimeistele tilisi rekisteröinti ja vahvista sähköpostiosoitteesi, niin voit lähettää ilmoituksia.';

  @override
  String get chatMessageSuppressEmbeds => 'Piilota upotukset';

  @override
  String get chatMessageUnsuppressEmbeds => 'Näytä upotukset';

  @override
  String get chatMessageDelete => 'Poista viesti';

  @override
  String get chatMessageDeleteConfirmTitle => 'Poista viesti';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Haluatko varmasti poistaa tämän viestin?';

  @override
  String get chatMessageDeleteAttachment => 'Poista liite';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Haluatko varmasti poistaa tämän liitteen?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Muokkaa vaihtoehtoista tekstiä';

  @override
  String get chatMessageMore => 'Lisää';

  @override
  String get chatEditingMessage => 'Muokataan viestiä';

  @override
  String get chatReplyOriginalDeleted => 'Alkuperäinen viesti poistettiin';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Alkuperäisen viestin lataus epäonnistui';

  @override
  String get chatReplyAttachedMedia => 'Viesti sisältää liitteitä';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estettyä viestiä',
      one: '1 estetty viesti',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potentiaalista roskapostiviestiä',
      one: '1 potentiaalinen roskapostiviesti',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Vastaus piilotettu, koska alkuperäinen kirjoittaja on estetty.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Vastaus piilotettu, koska alkuperäinen kirjoittaja on merkitty roskapostittajaksi.';

  @override
  String get devMarkAsSpamLocally => 'Merkitse roskapostiksi paikallisesti';

  @override
  String get devIgnoreSpamFlag => 'Ohita roskapostimerkintä';

  @override
  String get chatMessagesLoadError => 'Viestien lataaminen epäonnistui.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Viestien lataus epäonnistui';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Ohitetaanko mainintojen asetukset?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname haluaa, että hänet mainitaan vastauksissa. Lähetetäänkö silti ilman mainintaa?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname ei halua vastauksiin @-mainintaa. Lähetetäänkö maininnalla silti?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ohita asetus';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Napsauta, niin et pingaa käyttäjää, jolle vastaat.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Napsauta, niin pingaat käyttäjää, jolle vastaat.';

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
  String get chatReplyMentionAccessibilityLabel => 'Mainitse vastattu käyttäjä';

  @override
  String get chatReplyMentionOn => 'PÄÄLLÄ';

  @override
  String get chatReplyMentionOff => 'POIS';

  @override
  String chatReplyingTo(String authorName) {
    return 'Vastataan käyttäjälle $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Välitetty kohteesta $source';
  }

  @override
  String get chatForwardedLabel => 'Välitetty';

  @override
  String get chatForwardedFromLabel => 'Välitetty kohteesta';

  @override
  String get chatReplyCancel => 'Peruuta vastaus';

  @override
  String get chatEditMessageHint => 'Muokkaa viestiä';

  @override
  String get chatEditNoChanges => 'Ei tallennettavia muutoksia';

  @override
  String get chatEditFailed => 'Viestisi päivitys epäonnistui';

  @override
  String get chatEditFailedEditAgain => 'Muokkaa uudelleen';

  @override
  String get chatChannelNotReady =>
      'Tämä kanava ei ole vielä valmis. Yritä hetken kuluttua uudelleen.';

  @override
  String get chatMessageEdited => '(muokattu)';

  @override
  String get chatMessageSilent => 'Tämä oli @silent-viesti.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Tänään klo $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Eilen klo $time';
  }

  @override
  String get mediaViewerImagePreview => 'Kuvan esikatselu';

  @override
  String get mediaViewerClose => 'Sulje mediakatselin';

  @override
  String get mediaViewerOpenInBrowser => 'Avaa selaimessa';

  @override
  String get mediaViewerOptions => 'Median asetukset';

  @override
  String get mediaViewerCopyLink => 'Kopioi linkki';

  @override
  String get mediaViewerForward => 'Välitä';

  @override
  String get mediaViewerZoomIn => 'Lähennä';

  @override
  String get mediaViewerZoomOut => 'Loitonna';

  @override
  String get mediaViewerPreviousAttachment => 'Edellinen liite';

  @override
  String get mediaViewerNextAttachment => 'Seuraava liite';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Liite $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Sulje';

  @override
  String get videoPlayerPlay => 'Toista';

  @override
  String get videoPlayerPause => 'Keskeytä';

  @override
  String get videoPlayerVolume => 'Äänenvoimakkuus';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Toistonopeus ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Koko näyttö';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Näytä/piilota videon ohjaimet';

  @override
  String get chatAttachmentVideoMute => 'Mykistä video';

  @override
  String get chatAttachmentVideoUnmute => 'Poista videon mykistys';

  @override
  String get chatAttachmentVideoPlay => 'Toista video';

  @override
  String get chatAttachmentVideoPause => 'Keskeytä video';

  @override
  String get chatAttachmentVideoProgress => 'Videon edistyminen';

  @override
  String get chatVideoPlaybackFailed => 'Videota ei voitu toistaa.';

  @override
  String get chatImageCouldNotLoad => 'Kuvan lataaminen epäonnistui.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Ilmoita tämän roolin käyttäjille, joilla on oikeus nähdä tämä kanava.';

  @override
  String get composerAutocompleteSuggestions => 'Ehdotukset';

  @override
  String get composerAutocompleteCommandsHeading => 'Komennot';

  @override
  String get composerAutocompleteChoicesHeading => 'Vaihtoehdot';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Valinnaiset argumentit';

  @override
  String get composerAutocompleteStickersHeading => 'Tarrat';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojit';

  @override
  String get composerAutocompleteGifsHeading => 'GIFit';

  @override
  String get composerAutocompleteNoGifs => 'Ei GIFejä löytynyt';

  @override
  String get composerCommandShrugDescription => 'Lisää viestiisi ¯\\_(ツ)_/¯.';

  @override
  String get composerCommandTableflipDescription =>
      'Lisää viestiisi (╯°□°)╯︵ ┻━┻.';

  @override
  String get composerCommandUnflipDescription =>
      'Lisää viestiisi ┬─┬ ノ( ゜-゜ノ).';

  @override
  String get composerCommandMeDescription =>
      'Lähetä toimintaviesti (kursivoitu).';

  @override
  String get composerCommandSpoilerDescription =>
      'Lähetä spoileriviesti (käärii spoileritageihin).';

  @override
  String get composerCommandTtsDescription =>
      'Lähetä tekstistä puheeksi -viesti.';

  @override
  String get composerCommandNickDescription =>
      'Vaihda lempinimesi tässä yhteisössä.';

  @override
  String get composerCommandKickDescription => 'Poista jäsen tästä yhteisöstä.';

  @override
  String get composerCommandBanDescription =>
      'Anna jäsenelle porttikielto tähän yhteisöön.';

  @override
  String get composerCommandMsgDescription =>
      'Lähetä yksityisviesti käyttäjälle.';

  @override
  String get composerCommandSavedDescription =>
      'Lähetä tallennettu mediatiedosto.';

  @override
  String get composerCommandStickerDescription => 'Lähetä tarra.';

  @override
  String get composerCommandGifDescription => 'Etsi ja lähetä GIF.';

  @override
  String get composerCommandMemberOption => 'Kohdejäsen.';

  @override
  String get composerCommandReasonOption => 'Syy (valinnainen).';

  @override
  String get composerCommandMessageOption => 'Lähetettävä viesti.';

  @override
  String get composerCommandQueryOption => 'Mitä etsitään.';

  @override
  String get composerCommandNicknameOption =>
      'Uusi lempinimesi, tai jätä tyhjäksi palauttaaksesi sen.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Kuinka paljon jäsenen viimeaikaisista viesteistä poistetaan.';

  @override
  String get composerCommandDeleteMessagesNone => 'Älä poista mitään';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Edelliset $count päivää';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Edelliset 24 tuntia';

  @override
  String get composerCommandOptionRequired =>
      'Tämä valinta on pakollinen. Anna arvo.';

  @override
  String get composerCommandClear => 'Tyhjennä komento';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Muutit lempinimesi tässä yhteisössä nimestä **$previousNickname** nimeen **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Tuntematon käyttäjä';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Viestin lähettäminen käyttäjälle **$username** epäonnistui. Heillä voi olla yksityisviestit pois päältä tai olet estetty.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count lisää';
  }

  @override
  String get addGuildModalTitle => 'Lisää yhteisö';

  @override
  String get addGuildModalLandingDescription =>
      'Luo uusi yhteisö tai liity olemassa olevaan.';

  @override
  String get addGuildCreateCommunity => 'Luo yhteisö';

  @override
  String get addGuildJoinCommunity => 'Liity yhteisöön';

  @override
  String get addGuildImportDiscordTemplate => 'Tuo Discord-malli';

  @override
  String get addGuildJoinTitle => 'Liity yhteisöön';

  @override
  String get addGuildJoinDescription =>
      'Liity yhteisöön antamalla kutsulinkki.';

  @override
  String get addGuildInviteLinkLabel => 'Kutsulinkki';

  @override
  String get addGuildJoinSubmit => 'Liity yhteisöön';

  @override
  String get addGuildInviteInvalid =>
      'Tämä kutsu on virheellinen tai vanhentunut.';

  @override
  String get addGuildCreateTitle => 'Luo yhteisö';

  @override
  String get addGuildCreateDescription =>
      'Luo yhteisö sinulle ja kavereillesi keskustelua varten.';

  @override
  String get addGuildCreateNameLabel => 'Yhteisön nimi';

  @override
  String get addGuildCreateSubmit => 'Luo yhteisö';

  @override
  String get addGuildCreateFailed =>
      'Yhteisön luominen epäonnistui. Yritä uudelleen.';

  @override
  String get addGuildCreateClaimTitle => 'Viimeistele tilisi rekisteröinti';

  @override
  String get addGuildCreateClaimDescription =>
      'Sinun on viimeisteltävä tilisi rekisteröinti, ennen kuin voit luoda yhteisön.';

  @override
  String get addGuildCreateVerifyTitle => 'Vahvista sähköpostiosoitteesi';

  @override
  String get addGuildCreateVerifyDescription =>
      'Vahvista sähköpostiosoitteesi, ennen kuin voit luoda yhteisön.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Uutta yhteisöä luotaessa ei tueta animoituja kuvakkeita. Käytä staattista kuvaa.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Luomalla yhteisön hyväksyt noudattavasi ja ylläpitäväsi ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName yhteisön säännöt';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Tämä instanssi on yhden yhteisön instanssi, joten lisäyhteisöjä ei voi luoda.';

  @override
  String get addGuildCreateChangeIcon => 'Vaihda kuvake';

  @override
  String get addGuildCreateIconLabel => 'Yhteisön kuvake';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Enintään 10 Mt. Suositus: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Liitä Discord-mallin URL-osoite tuodaksesi sen rakenteen uuteen yhteisöön.';

  @override
  String get addGuildImportUrlLabel => 'Mallipohjan URL-osoite';

  @override
  String get addGuildImportUrlInvalid =>
      'Anna kelvollinen Discord-mallin URL-osoite tai koodi.';

  @override
  String get addGuildImportFetchFailed =>
      'Mallin hakeminen epäonnistui. Mallia ei ehkä ole olemassa tai ulkoinen palvelu ei ole käytettävissä.';

  @override
  String get addGuildImportInvalidResponse =>
      'Tämä ei näytä kelvolliselta mallivastaukselta.';

  @override
  String get addGuildImportTemplateLabel => 'Mallipohja';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekstikanavaa, $voiceChannelCount äänikanavaa, $categoryCount kategoriaa, $roleCount roolia';
  }

  @override
  String get addGuildImportRemoveIcon => 'Poista kuvake';

  @override
  String get addGuildImportTemplateInvalid =>
      'Yhteisömallin tiedot ovat virheellisiä tai vioittuneita.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Poista kaikki reaktiot';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Haluatko varmasti poistaa kaikki reaktiot tästä viestistä?';

  @override
  String get chatMessagePinConfirm => 'Kiinnitä';

  @override
  String get chatMessagePinConfirmDescription =>
      'Kiinnitä tämä viesti kanavalle kaikkien nähtäväksi.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Poista viestin kiinnitys';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Lähetetäänkö tämä kiinnitys takaisin menneisyyteen?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username kiinnitti viestin $messageLink tähän kanavaan. Katso $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'viestin';

  @override
  String get systemPinMessageAllPinsLink => 'kaikki kiinnitetyt viestit';

  @override
  String get channelPinsEmptyTitle => 'Ei kiinnitettyjä viestejä';

  @override
  String get channelPinsEmptyDescription =>
      'Kiinnitetyt viestit näkyvät täällä.';

  @override
  String get channelDetailsFallbackTitle => 'Tiedot';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Ryhmä-DM · $count jäsentä';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Sulje keskustelusi henkilön $name kanssa?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Poistu ryhmästä $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanavan asetukset';

  @override
  String get channelDetailsGroupSettingsTitle => 'Ryhmän asetukset';

  @override
  String get channelDetailsDmSettingsTitle => 'Yksityisviestien asetukset';

  @override
  String get channelDetailsInvitePeople => 'Kutsu ihmisiä';

  @override
  String get channelDetailsCopyLink => 'Kopioi linkki';

  @override
  String get channelMenuCopyChannelLink => 'Kopioi kanavalinkki';

  @override
  String get channelMenuCopyRedirectLink => 'Kopioi uudelleenohjauslinkki';

  @override
  String get channelDetailsAddFriendsToGroup => 'Lisää kavereita ryhmään';

  @override
  String get channelDetailsGroupInvites => 'Ryhmäkutsut';

  @override
  String get channelDetailsEditChannel => 'Muokkaa kanavaa';

  @override
  String get channelDetailsDeleteChannel => 'Poista kanava';

  @override
  String get channelSettingsEditCategory => 'Muokkaa kategoriaa';

  @override
  String get channelSettingsTabOverview => 'Yleiskatsaus';

  @override
  String get channelSettingsTabPermissions => 'Käyttöoikeudet';

  @override
  String get channelSettingsTabInvites => 'Kutsut';

  @override
  String get channelSettingsTabWebhooks => 'Webhookit';

  @override
  String get channelSettingsDeleteChannel => 'Poista kanava';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Haluatko varmasti poistaa kanavan $channelName? Tätä ei voi peruuttaa.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Haluatko varmasti poistaa kohteen $categoryName? Tätä ei voi peruuttaa.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Poista kategoria';

  @override
  String get channelSettingsChannelUpdated => 'Kanava päivitetty';

  @override
  String get channelSettingsChannelName => 'Kanavan nimi';

  @override
  String get channelSettingsCategoryName => 'Kategorian nimi';

  @override
  String get channelSettingsMyCategory => 'Oma kategoria';

  @override
  String get categoryExpandCategory => 'Laajenna kategoria';

  @override
  String get categoryCollapseCategory => 'Tiivistä kategoria';

  @override
  String get categoryExpandAllCategories => 'Laajenna kaikki kategoriat';

  @override
  String get categoryCollapseAllCategories => 'Tiivistä kaikki kategoriat';

  @override
  String get categoryMuteCategory => 'Mykistä kategoria';

  @override
  String get categoryUnmuteCategory => 'Poista kategorian mykistys';

  @override
  String get categoryCopyCategoryId => 'Kopioi kategorian tunnus';

  @override
  String get categoryIdCopied => 'Kategorian tunnus kopioitu';

  @override
  String get channelSettingsChannelNamePlaceholder => 'yleiset';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Aihe';

  @override
  String get channelSettingsTopicPlaceholder => 'Lisää aihe tälle kanavalle';

  @override
  String get channelSettingsInsertEmoji => 'Lisää emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanavan aihe on liian pitkä.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Lyhennä aihetta ja yritä uudelleen.';

  @override
  String get channelSettingsSlowmode => 'Hidas tila';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Viive viestien välillä. \"$bypassSlowmodePermissionLabel\" voi ohittaa sen.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Pois päältä';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekuntia';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuuttia';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours tuntia';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuutti';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour tunti';
  }

  @override
  String get channelSettingsVoiceQuality => 'Äänenlaatu';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Suurempi bittinopeus = parempi laatu ja suurempi kaistanleveyden käyttö.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Osallistujaraja';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maksimijäsenmäärä, jotka voivat liittyä kerralla. 0 tarkoittaa rajattomasti.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osallistujaa',
      one: '1 osallistuja',
      zero: '∞ Ei rajaa',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Yhteysrajoitus';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Suurin aktiivisten yhteyksien määrä, jonka yksi jäsen voi pitää tässä kanavassa.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteyttä',
      one: '1 yhteys',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Puhealue';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Valitse äänialue tälle kanavalle. Automaattinen käyttää lähintä aluetta.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automaattinen';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Äänialueita ei voitu ladata';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Yritä hetken kuluttua uudelleen.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Ohita tämän kanavan $scopeLevel-tason asetus. Kypsää sisältöä näytetään portin takana ennen sisäänpääsyä.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Peritty';

  @override
  String get channelSettingsMatureContentOn => 'Päällä';

  @override
  String get channelSettingsMatureContentOff => 'Pois päältä';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Merkitse tämä kanava aikuisille suunnatuksi sisällöksi.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Jätä tämä kanava avoimeksi aikuisille suunnatulle sisällölle.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Periytynyt kohteesta $inheritedSourceLabel: päällä';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Periytynyt kohteesta $inheritedSourceLabel: pois päältä';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategoria';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Yhteisö';

  @override
  String get channelSettingsContentWarningToggle =>
      'Näytä sisältövaroitus tällä kanavalla';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Näyttää suostumuskehotteen ennen tähän kanavaan liittymistä.';

  @override
  String get channelSettingsContentWarningText => 'Mukautettu varoitusteksti';

  @override
  String get channelSettingsContentWarningDefault =>
      'Sisältää arkaluonteista sisältöä.';

  @override
  String get channelSettingsUnknownRole => 'Tuntematon rooli';

  @override
  String get channelSettingsUnknownUser => 'Tuntematon käyttäjä';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'Pääsyn ohitukset';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Muokkaa käyttöoikeutta kohteelle $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => 'Takaisin ohituksiin';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Määritä tämän kanavan peruskäyttöoikeudet';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Määritä tämän roolin ohitukset';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Määritä tämän jäsenen ohitukset';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Hae käyttöoikeuksia…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanavan käyttöoikeudet päivitetty';

  @override
  String get channelSettingsPermissionsTitle => 'Käyttöoikeuksien hallinta';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Tämä kanava on synkronoitu yläluokan kanssa ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Tätä kanavaa ei ole synkronoitu yläluokan kanssa ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synkronoi kategorian kanssa';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanava synkronoitu yläkategorian kanssa';

  @override
  String get channelSettingsPermissionsAddOverride => 'Lisää ohitus';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Hae rooleja tai jäseniä…';

  @override
  String get channelSettingsDeleteInvite => 'Poista kutsu';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Poistetaanko tämä kutsu? Toimintoa ei voi kumota.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopioi kutsukoodi';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopioi kutsulinkki';

  @override
  String get channelSettingsWebhookCreated => 'Webhook luotu';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Webhookin luominen epäonnistui';

  @override
  String get channelSettingsCreateWebhook => 'Luo webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Hallinnoi tämän kanavan kutsulinkkejä.';

  @override
  String get channelSettingsInvitesCreate => 'Luo kutsu';

  @override
  String get channelSettingsInvitesEmpty => 'Ei kutsulinkkejä';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Tällä kanavalla ei ole vielä yhtään kutsulinkkiä. Luo sellainen kutsuaksesi ihmisiä tälle kanavalle.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Tämän kanavan kutsulinkkien lataamisessa tapahtui virhe. Yritä uudelleen.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Hallinnoi saapuvia webhookeja, jotka voivat lähettää viestejä tälle kanavalle.';

  @override
  String get channelSettingsWebhooksEmpty => 'Ei webhookeja';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Tälle kanavalle ei ole määritetty webhookeja. Luo webhook, jotta ulkoiset sovellukset voivat lähettää viestejä.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Tämä kanava ei tue webhookeja.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Tarvitset \"$permission\"-oikeuden nähdäksesi ja muokataksesi tämän kanavan webhookeja.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Webhookien lataus epäonnistui';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Tämän kanavan webhookien lataamisessa tapahtui virhe. Yritä uudelleen.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Luonut $creator $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Profiilikuva';

  @override
  String get channelSettingsWebhooksUploadImage => 'Lataa kuva';

  @override
  String get channelSettingsWebhooksRemove => 'Poista';

  @override
  String get channelSettingsWebhooksName => 'Nimi';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhookin nimi';

  @override
  String get channelSettingsWebhooksChannel => 'Kanava';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopioi webhook-URL';

  @override
  String get channelSettingsWebhooksDelete => 'Poista webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Webhookin poistaminen epäonnistui';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Poistetaanko tämä webhook? Tätä ei voi peruuttaa.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Yritä hetken kuluttua uudelleen.';

  @override
  String get channelMenuOpenChat => 'Avaa chat';

  @override
  String get channelMenuDuplicateChannel => 'Monista kanava';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Uusi kanava käyttää samoja käyttöoikeuksia kuin $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Uusi äänikanava käyttää samoja käyttöoikeuksia, käyttäjärajaa ja bittinopeutta kuin $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Siirrä kategoriaan';

  @override
  String get channelMenuNoCategory => 'Ei kategoriaa';

  @override
  String get channelMoveCategoryFullTitle => 'Kategoria täynnä';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Tässä kategoriassa on jo enimmäismäärä kanavia ($maxChannelsPerCategory).';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Nollaa aikuisille tarkoitetun sisällön hyväksyntä';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Poistetaanko viestisi tältä kanavalta?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Tämä poistaa pysyvästi kaikki viestit, jotka olet lähettänyt tällä kanavalla. Toimintoa ei voi kumota.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Poista viestini';

  @override
  String get channelMenuDeletedYourMessages => 'Poistit viestisi';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Viestejäsi ei voitu poistaa';

  @override
  String get channelDetailsSystemMessage => 'Järjestelmäviesti';

  @override
  String get channelDetailsTextChannel => 'Tekstikanava';

  @override
  String get channelDetailsVoiceChannel => 'Äänikanava';

  @override
  String get channelDetailsCategory => 'Kategoria';

  @override
  String get channelDetailsLinkChannel => 'Linkitä kanava';

  @override
  String get channelDetailsGenericChannel => 'Kanava';

  @override
  String get channelDetailsMutedConversation => 'Keskustelu mykistetty';

  @override
  String get channelDetailsUnmutedConversation =>
      'Keskustelu otettu takaisin käyttöön';

  @override
  String get channelDetailsMutedChannel => 'Kanava mykistetty';

  @override
  String get channelDetailsUnmutedChannel => 'Kanava mykistettiin';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Ilmoitusasetukset päivitetty';

  @override
  String get channelDetailsTabMembers => 'Jäsenet';

  @override
  String get channelDetailsTabPins => 'Kiinnitetyt viestit';

  @override
  String get channelDetailsActionMute => 'Mykistä';

  @override
  String get channelDetailsActionUnmute => 'Poista mykistys';

  @override
  String get channelDetailsActionSearch => 'Haku';

  @override
  String get channelDetailsActionMore => 'Lisää';

  @override
  String get channelDetailsMembersEmptyTitle => 'Ei jäseniä näytettäväksi';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Jäsenet ilmestyvät tähän, kun yhteisön tiedot on ladattu.';

  @override
  String get memberListPermissionDeniedTitle => 'Et voi tarkastella jäseniä';

  @override
  String get memberListPermissionDeniedBody =>
      'Et voi tarkastella tämän kanavan jäseniä tässä yhteisössä';

  @override
  String get memberListUnavailableTitle => 'Jäsenluettelo ei ole saatavilla';

  @override
  String get memberListUnavailableBody =>
      'Jäsenluettelot ovat tilapäisesti poissa käytöstä tässä yhteisössä';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'Pinnejä ei voitu ladata';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Jäsenet, joilla on \"Kiinnitä viestit\" -oikeus, voivat kiinnittää viestejä kaikkien nähtäväksi.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Voit kiinnittää viestejä tähän keskusteluun, jotta kaikki näkevät ne.';

  @override
  String get channelDetailsPinsEndReached => 'Ei enempää näytettävää.';

  @override
  String get channelHeaderPinnedMessages => 'Kiinnitetyt viestit';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Pinnatut viestit, lukemattomat';

  @override
  String get channelHeaderMemberList => 'Jäsenluettelo';

  @override
  String get channelHeaderInbox => 'Saapuneet';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Ilmoitusasetukset, mykistetty';

  @override
  String get channelHeaderOpenDetails => 'Avaa kanavan tiedot';

  @override
  String get channelDetailsSearchTitle => 'Haku';

  @override
  String get channelDetailsSearchHint => 'Hae viesteistä';

  @override
  String get channelDetailsSearchFilterFrom => 'Lähettäjä';

  @override
  String get channelDetailsSearchFilterHas => 'Sisältää';

  @override
  String get channelDetailsSearchFilterIn => 'Kanavalla';

  @override
  String get channelDetailsSearchFilterMentions => 'Maininnat';

  @override
  String get channelDetailsSearchFilterMore => 'Lisää';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktiivinen';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanavaa';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count käyttäjää';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Käyttäjä';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Botti';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Suodata kanavan mukaan';

  @override
  String get channelDetailsSearchChannelsHint => 'Hae kanavia';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Kanavia ei löytynyt';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Kiinnitetyt';

  @override
  String get channelDetailsSearchPinnedTrue => 'Vain kiinnitetyt';

  @override
  String get channelDetailsSearchPinnedFalse => 'Ei sisällä kiinnitettyjä';

  @override
  String get channelDetailsSearchClearFilter => 'Tyhjennä';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Tekijätyyppi';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Päivämäärä';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Päivämäärätila';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Valitse päivämäärä';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Linkin verkkotunnus';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Tiedostonimi sisältää';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Tiedostopääte';

  @override
  String get channelDetailsSearchContentPoll => 'Kysely';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Viestit, joissa on äänestys';

  @override
  String get channelDetailsSearchContentForward => 'Välitä';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Välitetyt viestit';

  @override
  String get channelDetailsSearchFilterSort => 'Lajittele';

  @override
  String get channelHeaderSearchFiltersTitle => 'Hakusuodattimet';

  @override
  String get channelHeaderSearchRecentTitle => 'Viimeisimmät haut';

  @override
  String get channelHeaderSearchUsersTitle => 'Käyttäjät';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanavat';

  @override
  String get channelHeaderSearchValuesTitle => 'Arvot';

  @override
  String get channelHeaderSearchDatesTitle => 'Päivämäärät';

  @override
  String get channelHeaderSearchDefaultBadge => 'Oletus';

  @override
  String get channelHeaderSearchClearHistory => 'Tyhjennä';

  @override
  String get channelSearchRemoveRecent => 'Poista viimeisimmistä hauista';

  @override
  String get channelSearchFiltersButton => 'Suodattimet';

  @override
  String get channelSearchFilterMenuTitle => 'Suodata tuloksia';

  @override
  String get channelSearchFilterFromLabel => 'Tietyltä henkilöltä';

  @override
  String get channelSearchFilterMentionsLabel => 'Mainitsee tietyn henkilön';

  @override
  String get channelSearchFilterHasLabel =>
      'Sisältää linkin, tiedoston tai upotuksen';

  @override
  String get channelSearchFilterInLabel => 'Tietyllä kanavalla';

  @override
  String get channelSearchFilterDuringLabel => 'Lähetetty tiettynä päivänä';

  @override
  String get channelSearchFilterBeforeLabel => 'Lähetetty ennen päivämäärää';

  @override
  String get channelSearchFilterAfterLabel => 'Lähetetty päivämäärän jälkeen';

  @override
  String get channelSearchFilterPinnedLabel => 'Kiinnitetty tai ei kiinnitetty';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Kirjoittajan tyypin mukaan';

  @override
  String get channelSearchDateToday => 'Tänään';

  @override
  String get channelSearchDateYesterday => 'Eilen';

  @override
  String get channelSearchTabMessages => 'Viestit';

  @override
  String get channelSearchTabImages => 'Kuvat';

  @override
  String get channelSearchTabPins => 'Kiinnitetyt viestit';

  @override
  String get channelSearchTabLinks => 'Linkit';

  @override
  String get channelSearchTabFiles => 'Tiedostot';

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
  String get channelHeaderSearchFilterDescFrom => 'käyttäjä';

  @override
  String get channelHeaderSearchFilterDescMentions => 'käyttäjä';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'linkki, upotus, kuva, video, ääni, tiedosto, tarra, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'päivämäärä tai aikaväli';

  @override
  String get channelHeaderSearchFilterDescOn => 'päivämäärä tai aikaväli';

  @override
  String get channelHeaderSearchFilterDescDuring => 'päivämäärä tai aikaväli';

  @override
  String get channelHeaderSearchFilterDescAfter => 'päivämäärä tai aikaväli';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanava';

  @override
  String get channelHeaderSearchFilterDescPinned => 'tosi vai epätosi';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'käyttäjä, botti tai webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'isäntänimi, esim. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'osa liitteen tiedostonimeä';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'tiedostopääte, esim. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'aikaleima tai osuvuus';

  @override
  String get channelHeaderSearchFilterDescOrder => 'nouseva tai laskeva';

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
      other: '$countString tulosta',
      one: '1 tulos',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Suodata käyttäjän mukaan';

  @override
  String get channelDetailsSearchFilterByContent => 'Suodata sisällön mukaan';

  @override
  String get channelDetailsSearchSortBy => 'Lajittele tulokset';

  @override
  String get channelDetailsSearchIn => 'Hae kohteesta';

  @override
  String get channelDetailsSearchEmptyTitle => 'Hae tästä keskustelusta';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Kirjoita tekstiä, kirjoittaja tai sisältösuodatin viestien etsimiseksi.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Viestien indeksointi';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Yritä hetken kuluttua uudelleen, kun haku on valmis indeksoimaan tämän alueen.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Ei tuloksia';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Kokeile eri hakutermejä tai suodattimia.';

  @override
  String get channelDetailsMembersOnline => 'Paikalla';

  @override
  String get channelDetailsMembersOffline => 'Poissa verkosta';

  @override
  String get channelDetailsMemberYou => 'Sinä';

  @override
  String get channelDetailsSearchUsersHint => 'Hae käyttäjiä';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Kirjoita hakutermit jäsenten etsimiseksi';

  @override
  String get channelDetailsSearchUsersEmpty => 'Käyttäjiä ei löytynyt';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Ei käyttäjiä saatavilla';

  @override
  String get channelDetailsDone => 'Valmis';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Näytä viestit, jotka sisältävät:';

  @override
  String get channelDetailsRetry => 'Yritä uudelleen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Kiinnitetty viesti';

  @override
  String get channelDetailsSearchResultTitle => 'Haku';

  @override
  String get channelDetailsJumpToMessage => 'Siirry viestiin';

  @override
  String get channelDetailsUnpinMessage => 'Poista viestin kiinnitys';

  @override
  String get channelDetailsCopyMessageLink => 'Kopioi viestin linkki';

  @override
  String get channelDetailsCopyMessageId => 'Kopioi viestin tunnus';

  @override
  String get channelDetailsMessageUnpinned => 'Viestin kiinnitys poistettu';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Nykyinen yhteisö';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Nykyinen yksityisviesti';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Kaikki yhteisöt';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Vain kaikki yksityisviestit';

  @override
  String get channelDetailsSearchScopeAllDms => 'Kaikki yksityisviestit';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Vain avoimet yksityisviestit';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Avoimet yksityisviestit';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Kaikki yksityisviestit + yhteisöt';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Avoimet yksityisviestit + yhteisöt';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Hae vain tästä yhteisöstä';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Hae vain tästä yksityisviestistä';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Kaikissa yhteisöissä, joissa olet tällä hetkellä';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Vain kaikissa yksityisviesteissä, joissa olet koskaan ollut';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Kaikissa yksityisviesteissä, joissa olet koskaan ollut';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Kaikissa avoimissa yksityisviesteissäsi';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Kaikissa avoimissa yksityisviesteissäsi';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Kaikissa keskusteluissa, joissa olet ollut + kaikissa yhteisöissä, joissa olet tällä hetkellä';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Kaikissa avoimissa yksityisviesteissäsi + kaikissa yhteisöissä, joissa olet tällä hetkellä';

  @override
  String get channelDetailsSearchSortNewest => 'Uusimmat ensin';

  @override
  String get channelDetailsSearchSortOldest => 'Vanhimmat ensin';

  @override
  String get channelDetailsSearchSortRelevance => 'Osuvimmat';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Näytä uusimmat viestit ensin';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Näytä vanhimmat viestit ensin';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Näytä ensin osuvimmat viestit';

  @override
  String get channelDetailsSearchContentImage => 'Kuvan lataus';

  @override
  String get channelDetailsSearchContentVideo => 'Videon lataus';

  @override
  String get channelDetailsSearchContentAudio => 'Äänitiedoston lataus';

  @override
  String get channelDetailsSearchContentFile => 'Tiedoston lataus';

  @override
  String get channelDetailsSearchContentLink => 'Linkki';

  @override
  String get channelDetailsSearchContentEmbed => 'Linkin esikatselu tai upotus';

  @override
  String get channelDetailsSearchContentSticker => 'Tarra';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Vain lähetetyt kuvatiedostot';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Vain lähetetyt videotiedostot';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Vain lähetetyt äänitiedostot';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Mikä tahansa lähetetty liite';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Kirjoitettu URL-osoite viestitekstissä';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Haetut linkkien esikatselut ja upotukset, ei liitteitä';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Tarra liitetty viestiin';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tyyppiä';
  }

  @override
  String get personalNotesTitle => 'Omat muistiinpanot';

  @override
  String get personalNotesSubtitle =>
      'Yksityinen tilasi ajatuksille ja muistutuksille';

  @override
  String groupDmWelcome(String displayName) {
    return 'Tervetuloa keskusteluun $displayName. Lisää ystäviä, niin ryhmä käynnistyy.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Muokkaa ryhmää';

  @override
  String get groupDmWelcomeAddFriends => 'Lisää kavereita ryhmään';

  @override
  String get dmGroupInvites => 'Kutsut';

  @override
  String get groupDmEditTitle => 'Muokkaa ryhmää';

  @override
  String get groupDmGroupName => 'Ryhmän nimi';

  @override
  String get groupDmMyGroup => 'Oma ryhmä';

  @override
  String get groupDmGroupNameMaxLength =>
      'Ryhmän nimi saa olla enintään 100 merkkiä pitkä';

  @override
  String get groupDmGroupIcon => 'Ryhmän kuvake';

  @override
  String get groupDmUploadIcon => 'Lataa kuvake';

  @override
  String get groupDmChangeIcon => 'Vaihda kuvake';

  @override
  String get groupDmRemoveIcon => 'Poista kuvake';

  @override
  String get groupDmUpdated => 'Ryhmä päivitetty';

  @override
  String get groupDmUpdateFailed =>
      'Ryhmän päivitys epäonnistui. Yritä uudelleen.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animoituja kuvakkeita ei tueta. Käytä staattista kuvaa.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animoituja kuvakkeita ei tueta';

  @override
  String get groupDmIconFileTooLargeTitle => 'Kuvaketiedosto on liian suuri';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Kuvake on liian suuri. Valitse tiedosto, joka on pienempi kuin $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Kuvakkeen muotoa ei tueta';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Tiedostotyyppiä ei tueta.';

  @override
  String get groupDmInvalidImage => 'Virheellinen kuva';

  @override
  String get groupDmInvalidImageBody => 'Kuva on virheellinen. Kokeile toista.';

  @override
  String get groupDmAddFriends => 'Lisää';

  @override
  String get groupDmOrSendInvite => 'tai lähetä kutsu kaverille:';

  @override
  String get groupDmGenerateInviteLink => 'Luo kutsulinkki';

  @override
  String get groupDmCreateInvite => 'Luo';

  @override
  String get groupDmInviteExpires24Hours =>
      'Kutsusi vanhenee 24 tunnin kuluttua';

  @override
  String get groupDmAddFriendFailed =>
      'Kaveria ei voitu lisätä ryhmään. Yritä uudelleen.';

  @override
  String get groupDmGroupFull =>
      'Tämä ryhmä on täynnä. Poista joku ennen kuin lisäät lisää ihmisiä.';

  @override
  String get groupDmRateLimited =>
      'Toimit liian nopeasti. Odota hetki ja yritä uudelleen.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Kutsulinkin luominen epäonnistui. Yritä uudelleen.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Kutsulinkkiä ei voitu luoda. Yritä uudelleen.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Sinulla ei ole lupaa luoda kutsua tähän kanavaan.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Tämä yhteisö on saavuttanut kutsujen enimmäismäärän.';

  @override
  String get groupDmCopyInviteFailed => 'Kutsulinkin kopiointi epäonnistui';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Vain ryhmän omistaja voi hallita kutsuja.';

  @override
  String get groupDmNoInvitesCreated => 'Ei luotuja kutsuja';

  @override
  String get groupDmLoadingInvites => 'Ladataan kutsuja...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Kutsujen lataus epäonnistui. Yritä uudelleen.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Mitätöidäänkö tämä kutsu? Toimintoa ei voi kumota.';

  @override
  String get groupDmInviteRevoked => 'Kutsu peruttu';

  @override
  String get groupDmRemoveFromGroup => 'Poista ryhmästä';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Poistetaanko käyttäjä $userName ryhmästä?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Poista';

  @override
  String get groupDmRemovedFromGroup => 'Poistettu ryhmästä';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName on yhä ryhmässä. Yritä hetken kuluttua uudelleen.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Luonut $name. Vanhenee $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Tämä on alku $channelName:lle.';
  }

  @override
  String get personalNotesComposerHint => 'Lähetä viesti itsellesi';

  @override
  String channelComposerHint(String channelName) {
    return 'Viesti kanavalle #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Viesti käyttäjälle @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Viesti ryhmälle $groupName';
  }

  @override
  String get groupDmComposerHint => 'Viestiryhmä';

  @override
  String get composerHint => 'Viesti';

  @override
  String get composerOpenExpressionPicker => 'Avaa hymiövalitsin';

  @override
  String get composerShowKeyboard => 'Näytä näppäimistö';

  @override
  String get composerCloseAttachmentPanel => 'Sulje liitteiden valitsin';

  @override
  String get composerSendMessage => 'Lähetä viesti';

  @override
  String get chatAttachmentPanelPhotos => 'Kuvat';

  @override
  String get chatAttachmentPanelFiles => 'Tiedostot';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Valokuvakirjaston käyttöoikeus tarvitaan';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Salli pääsy kuvakirjastoon selataksesi ja liittääksesi viimeisimpiä valokuvia ja videoita.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Avaa asetukset';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Tässä näytetään vain kuvat ja videot, jotka valitsit jaettavaksi.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Hallitse';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', lähetetään';

  @override
  String get messageAccessibilityFailedSuffix => ', lähetys epäonnistui';

  @override
  String get messageAccessibilityAttachmentSummary => 'liite';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count liitettä';
  }

  @override
  String get messageAccessibilityImageSummary => 'kuva';

  @override
  String get messageAccessibilityVideoSummary => 'video';

  @override
  String get messageAccessibilityAudioSummary => 'äänitiedosto';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'tarra $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'tiedosto $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'suojattu liite';

  @override
  String get messageAccessibilityEmbedSummary => 'upotus';

  @override
  String get messageAccessibilityEmptySummary => 'viesti';

  @override
  String get personalNotesPrivateSpace => 'Yksityinen tilasi';

  @override
  String get purgePersonalNotes => 'Tyhjennä henkilökohtaiset muistiinpanot';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Tämä poistaa pysyvästi jokaisen viestin ja liitteen henkilökohtaisista muistiinpanoistasi. Tätä ei voi peruuttaa.';

  @override
  String get purgePersonalNotesConfirmButton => 'Tyhjennä';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Tyhjennettiin $count viestiä henkilökohtaisista muistiinpanoista';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Omat muistiinpanot olivat jo tyhjiä';

  @override
  String get purgePersonalNotesFailed =>
      'Henkilökohtaisia muistiinpanoja ei voitu tyhjentää';

  @override
  String get userSettingsGroupYourAccount => 'Tilisi';

  @override
  String get userSettingsGroupBilling => 'Laskutus';

  @override
  String get userSettingsGroupApplication => 'Sovellus';

  @override
  String get userSettingsGroupDeveloper => 'Kehittäjä';

  @override
  String get userSettingsGroupStaffOnly => 'Vain henkilökunnalle';

  @override
  String get userSettingsSearchPlaceholder => 'Etsi asetuksia...';

  @override
  String get userSettingsSearchClear => 'Tyhjennä haku';

  @override
  String get userSettingsSearchNoResults => 'Asetuksia ei löytynyt';

  @override
  String get userSettingsCopyLinkToSection => 'Kopioi linkki osioon';

  @override
  String get userSettingsCopyLinkToPage => 'Kopioi linkki sivulle';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName-sivu';
  }

  @override
  String get userSettingsNavProfile => 'Profiili';

  @override
  String get userSettingsNavSecurityLogin => 'Suojaus ja kirjautuminen';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Lahjat';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Viimeistele tilisi rekisteröinti';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Lunasta tilisi lunastaaksesi tai hallinoidaksesi Plutonium-lahjoituskoodeja.';

  @override
  String get giftSettingsRedeemTitle => 'Lunasta lahja';

  @override
  String get giftSettingsRedeemDescription =>
      'Syötä lahjakoodi lunastaaksesi Plutoniumia tilillesi.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Anna lahjakoodi…';

  @override
  String get giftSettingsRedeemButton => 'Lunasta';

  @override
  String get giftSettingsRedeemSuccess =>
      'Lahja lunastettu onnistuneesti. Nauti Plutoniumistasi.';

  @override
  String get giftSettingsPurchasedTitle => 'Ostetut lahjat';

  @override
  String get giftSettingsPurchasedDescription =>
      'Hallinnoi ostamiasi Plutonium-lahjakoodeja. Jaa lahjalinkki jonkun erityisen kanssa tai lunasta se itsellesi!';

  @override
  String get giftSettingsEmptyTitle => 'Ei vielä lahjoja';

  @override
  String get giftSettingsEmptyDescription =>
      'Osta Plutonium-lahja Plutonium-välilehdeltä jakaaksesi sen ystävien kanssa.';

  @override
  String get giftSettingsGoToPlutonium => 'Siirry Plutoniumiin';

  @override
  String get giftSettingsLoadFailedTitle => 'Lahjavaraston lataus epäonnistui';

  @override
  String get giftSettingsLoadFailedDescription => 'Yritä myöhemmin uudelleen.';

  @override
  String get giftSettingsTryAgain => 'Yritä uudelleen';

  @override
  String get giftSettingsGiftUrl => 'Lahjan URL-osoite';

  @override
  String get giftSettingsCopy => 'Kopioi';

  @override
  String get giftSettingsCopied => 'Kopioitu';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Ostettu $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Lunastettu $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Lunastanut käyttäjä $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Tämä lahja on lunastettu';

  @override
  String get giftSettingsRedeemForYourself => 'Lunasta itsellesi';

  @override
  String get giftSettingsShareWithFriend => 'Jaa kaverille';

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
  String get premiumMonthly => 'Kuukausittain';

  @override
  String get premiumYearly => 'Vuosittain';

  @override
  String get premiumBuyGift => 'Osta lahjaksi';

  @override
  String get premiumScrollPrompt =>
      'Selaa alas nähdäksesi kaikki Plutoniumiin sisältyvät edut';

  @override
  String get premiumFreeVsPlutonium => 'Ilmainen vs. Plutonium';

  @override
  String get premiumFreeColumn => 'Ilmainen';

  @override
  String get premiumGiftBannerOne => 'Sinulla on uusi lahjakoodi odottamassa!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Sinulla on $count uutta lahjakoodia odottamassa!';
  }

  @override
  String get premiumViewGifts => 'Näytä lahjat';

  @override
  String get premiumReadyToUpgrade => 'Valmiina päivitykseen?';

  @override
  String get premiumReadyToBuyGift => 'Haluatko ostaa lahjan?';

  @override
  String get premiumManageSubscription => 'Hallinnoi tilausta';

  @override
  String get premiumRedeemGiftCode => 'Lunasta lahjakoodi';

  @override
  String get premiumGiftBadge => 'Lahja';

  @override
  String get premiumCancelSubscriptionTitle => 'Peruuta tilaus?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Pidät etusi seuraavaan uusimispäivään asti, minkä jälkeen sinulla on kolmen päivän lisäaika tilata uudelleen ja säilyttää tilaushistoriasi.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Peruuta tilaus';

  @override
  String get premiumPurchaseHistoryTitle => 'Ostohistoria';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Viimeisimmät laskusi. Jos haluat muuttaa tilauksesi maksutapaa, lisää tai valitse sellainen laskutusportaalissa ja aseta se oletukseksi.';

  @override
  String get premiumManagePaymentMethods => 'Hallinnoi maksutapoja';

  @override
  String get premiumSelfServeRefundButton => 'Palauta viimeisin ostos';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ostamalla hyväksyt <terms>käyttöehdot</terms> ja <privacy>tietosuojakäytännön</privacy>.',
      'terms': 'Ostamalla hyväksyt <terms>käyttöehdot</terms>.',
      'other': 'Ostamalla hyväksyt <privacy>tietosuojakäytännön</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ostamalla hyväksyit <terms>käyttöehdot</terms> ja <privacy>tietosuojakäytännön</privacy>.',
      'terms': 'Ostamalla hyväksyit <terms>käyttöehdot</terms>.',
      'other': 'Ostamalla hyväksyit <privacy>tietosuojakäytännön</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Käyttöehdot</terms> ja <privacy>Tietosuojakäytäntö</privacy>',
      'terms': '<terms>Käyttöehdot</terms>',
      'other': '<privacy>Tietosuojakäytäntö</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktiivinen kohteeseen $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Peruutetaan';

  @override
  String premiumCancelsOn(String date) {
    return 'Peruutus $date. Edut ovat voimassa siihen asti.';
  }

  @override
  String get premiumReactivateSubscription => 'Aktivoi uudelleen';

  @override
  String premiumGiftedUntil(String date) {
    return 'Lahjoitettu $date asti. Ei uusiudu automaattisesti.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Lahjoitusaikasi on päättynyt. Tilaa jatkaaksesi Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Sinulta veloitetaan nyt. Jäljellä oleva lahjoitusaikasi lisätään maksetun jakson jälkeen, joten siitä ei mene mitään hukkaan.';

  @override
  String get premiumComparisonFeatureColumn => 'Ominaisuus';

  @override
  String get premiumDisclaimerRefund =>
      'Itsepalveluhyvitykset ovat saatavilla 3 päivän kuluessa maksusta, kerran 30 päivässä. Tilauksen hyvittäminen peruuttaa sen. EU-/ETA-alueen ostajat luopuvat 14 päivän peruuttamisoikeudesta kassalla saadakseen sisällön käyttöönsä välittömästi. Käytä sovelluksen sisäistä hyvityspainiketta takaisinperinnän sijaan. Takaisinperinnät voivat rajoittaa tiliäsi pysyvästi. Stripe käsittelee maksut turvallisesti. Emme koskaan näe koko korttinumeroasi.';

  @override
  String get premiumTermsOfService => 'Käyttöehdot';

  @override
  String get premiumPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get premiumCheckoutStartFailedTitle => 'Kassan avaaminen epäonnistui';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Jokin meni pieleen kassaa avattaessa. Yritä uudelleen hetken kuluttua.';

  @override
  String get premiumPlanUnavailable =>
      'Tämä tilaus ei ole saatavilla. Ota yhteyttä tukeen.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Tämä tilaus ei ole saatavilla. Ota yhteyttä tämän instanssin ylläpitäjiin.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Tämän sovellusversion hinnat ovat hieman korkeammat, koska $percent jokaisesta maksusta menee sovelluksen jakelukustannuksiin.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Suorita maksu';

  @override
  String get premiumCompletePaymentBody =>
      'Siirryt nyt Stripeen maksun suorittamiseksi. Palaa Fluxeriin, kun olet suorittanut sen.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Valitse maksutapa';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Maksa automaattisella Pixillä valtuuttaaksesi toistuvat veloitukset suoraan brasilialaiselta pankkitililtäsi. Tai valitse käytä korttia syöttääksesi luottokorttitiedot Stripen seuraavalla näytöllä.';

  @override
  String get premiumUsePix => 'Käytä Pixiä';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Maksa UPI:lla luodaksesi Intian pankistasi RBI-yhteensopivan e-valtuutuksen. Tai valitse käytä korttia syöttääksesi luottokorttitiedot seuraavalla Stripe-näytöllä.';

  @override
  String get premiumUseUpi => 'Käytä UPIa';

  @override
  String get premiumUseCard => 'Käytä korttia';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Laskutusportaalia ei voitu avata';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Jokin meni pieleen laskutusportaalia avattaessa. Yritä uudelleen hetken kuluttua.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Olet jo Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary sisältää jo pysyvän käyttöoikeuden, joten toistuvaa tilausta ei tarvita. Voit silti ostaa lahjoja muille.';

  @override
  String get premiumExistingSubscriptionTitle => 'Tilaus on jo olemassa';

  @override
  String get premiumExistingSubscriptionBody =>
      'Löysimme tilillesi jo olemassa olevan Fluxer Plutonium -tilauksen. Hallinnoi sitä suojatussa laskutusportaalissa päivittääksesi maksutietoja tai tarkistaaksesi uusimisen tilan. Jos maksoit juuri, odota hetki ja avaa sivu uudelleen.';

  @override
  String get premiumPurchasesDisabledTitle => 'Ostaminen ei ole käytettävissä';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Ostokset on poistettu käytöstä tältä tililtä. Ota yhteyttä osoitteeseen $supportEmail, jos tämä näyttää virheelliseltä.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Ostokset on poistettu käytöstä tältä tililtä. Ota yhteyttä tämän instanssin ylläpitäjiin, jos tämä näyttää virheelliseltä.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Lunasta tilisi ostaaksesi Fluxer Plutoniumia.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Sinun täytyy vahvistaa sähköpostisi ennen kuin voit ostaa Fluxer Plutoniumia.';

  @override
  String get premiumPerkCommunities => 'Yhteisöt';

  @override
  String get premiumPerkMessageCharacterLimit => 'Viestin merkkirajoitus';

  @override
  String get premiumPerkFileUploadSize => 'Tiedoston enimmäiskoko';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Käytä animoituja emojeita';

  @override
  String get premiumPerkVideoQuality => 'Videon laatu';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animoidut avatarit ja profiilibannerit';

  @override
  String get premiumPerkEarlyAccess =>
      'Ennakkokäyttöoikeus uusiin ominaisuuksiin';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Jopa 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly tai $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'tai';

  @override
  String get storePlutoniumManageHeading => 'Tilauksesi';

  @override
  String get storePlutoniumCompareProfile =>
      'Erillinen profiili jokaiselle yhteisölle';

  @override
  String get storePlutoniumCompareBadge => 'Tilaajan merkki profiilissasi';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Tallennettavat videopuhelun taustat';

  @override
  String get storePlutoniumCompareCommunities =>
      'Yhteisöt, joihin voit liittyä';

  @override
  String get storePlutoniumCompareCharacters => 'Merkkejä yhdessä viestissä';

  @override
  String get storePlutoniumCompareUpload =>
      'Suurin tiedosto, jonka voit ladata';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Käytä animoituja emojeja viesteissä';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Käytä mukautettuja emojeita ja tarroja missä tahansa yhteisössä';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animoitu profiilikuva ja profiilibanneri';

  @override
  String get storePlutoniumCompareThemes => 'Mukautetut teemat sovellukselle';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Lue lisää Visionarysta.';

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
      'Mukautetut emojit ja tarrat missä tahansa chatissa';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animoitu profiili, merkki ja valitsemasi 4-numeroinen tunniste';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Erillinen profiili jokaiselle yhteisölle';

  @override
  String get storePlutoniumHighlightsMore => 'Ja paljon muuta';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Uusiutuu automaattisesti Google Playn kautta, kunnes peruutat tilauksen.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Uusiutuu automaattisesti App Storen kautta, kunnes peruutat tilauksen.';

  @override
  String get storePlutoniumAppleEula =>
      'Applen vakiomuotoiset käyttöehdot (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Palauta ostot';

  @override
  String get storePlutoniumRestoreDone => 'Plutonium-tilauksesi palautettiin.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Tällä Apple Accountilla ei ole palautettavaa Plutonium-tilausta.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Ostoja ei voitu palauttaa. Yritä hetken kuluttua uudelleen.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Sinulla on jo Fluxer Plutonium -tilaus.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Tämän laitteen Apple Account maksaa jo Plutoniumista toisella Fluxer-tilillä.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutoniumia ei lisätty';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store vahvisti ostoksesi, mutta Plutoniumia ei voitu lisätä tälle tilille. Yritä uudelleen napauttamalla ”Palauta ostot” tai ota yhteyttä tukeen, jos se ei vieläkään toimi.';

  @override
  String get storePlutoniumWaiting =>
      'Ostos vastaanotettu. Plutonium näkyy tässä, kun se aktivoituu.';

  @override
  String get storePlutoniumApprovalPending =>
      'Ostoksesi odottaa hyväksyntää. Plutonium lisätään tilillesi, kun osto on hyväksytty.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium-tilausvaihtoehtoja ei voitu ladata. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get storePlutoniumRetry => 'Yritä uudelleen';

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
      'Visionary sisältää jo pysyvän käyttöoikeuden, joten toistuvaa tilausta ei tarvita.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Tietosuojakeskus';

  @override
  String get userSettingsNavAuthorizedApps => 'Valtuutetut sovellukset';

  @override
  String get userSettingsNavBlockedUsers => 'Estetyt käyttäjät';

  @override
  String get userSettingsNavLinkedDevices => 'Linkitetyt laitteet';

  @override
  String get userSettingsNavConnections => 'Yhteydet';

  @override
  String get userSettingsNavLookAndFeel => 'Ulkoasu';

  @override
  String get userSettingsNavAccessibility => 'Saavutettavuus';

  @override
  String get userSettingsNavChat => 'Keskustelu';

  @override
  String get userSettingsNavAudioAndVideo => 'Ääni ja video';

  @override
  String get userSettingsNavShortcuts => 'Pikanäppäimet';

  @override
  String get audioAndVideoAudioSectionTitle => 'Ääni';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Määritä mikrofonisi, kaiuttimesi ja äänikäsittelysi.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Määritä kamerasi ja näytön jakamisen laatu.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Puhelun aikainen toiminta';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Hallitse vahvistuskehotteita ääni- ja videopuheluiden aikana.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Syöttölaite';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Äänentoistolaite';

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
  String get audioAndVideoDefaultDeviceLabel => 'Oletus';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Käytä kaiutinta';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Kun pois päältä, ääni toistetaan kuulokkeesta tai yhdistetyistä kuulokkeista.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Mikrofonin äänenvoimakkuus';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Kaiuttimen äänenvoimakkuus';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Äänenkäsittely';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Kohdennettu ääni';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Suositeltu. Puhdistaa mikrofonin selkeää puhetta varten.';

  @override
  String get audioAndVideoDirectInputLabel => 'Suora syöte';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Lähettää äänesi muokkaamattomana. Paras, jos käytät ulkoista ääniohjelmistoa.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Mukautettu';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Säädä kaikki asetukset itse: melunvaimennus, kaiunpoisto ja vahvistus.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Melunvaimennus';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Ei mitään';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Kaiunvaimennus';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automaattinen äänenvoimakkuuden säätö';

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
  String get audioAndVideoMicTestSectionTitle => 'Mikrofonitesti';

  @override
  String get audioAndVideoMicTestStartLabel => 'Aloita mikrofonitesti';

  @override
  String get audioAndVideoMicTestStopLabel => 'Lopeta mikrofonitesti';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Peilaa kamera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kameran laatu';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => 'Näytön jaon laatu';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Kuvataajuus';

  @override
  String get audioAndVideoFrameRate15Label => '15 FPS';

  @override
  String get audioAndVideoFrameRate30Label => '30 FPS';

  @override
  String get audioAndVideoFrameRate60Label => '60 kuvaa sekunnissa';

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
      'Älä kysy, kun piilotan kamerani';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Älä kysy, kun piilotan näytönjaon';

  @override
  String get userSettingsNavNotifications => 'Ilmoitukset';

  @override
  String get notificationsGeneralSectionTitle => 'Yleiset';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Ota ilmoitukset käyttöön';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Saat ilmoituksia, kun vastaanotat viestejä. Sinun on ehkä sallittava $productName-ilmoitukset laitteesi asetuksista. Kanava- ja yhteisökohtaiset asetukset löydät yhteisön valikon ilmoitusasetuksista.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Ota työpöytäilmoitukset käyttöön';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Käyttää käyttöjärjestelmän ilmoituskeskusta. Kanava- tai yhteisökohtaiset säädöt saat esiin napsauttamalla yhteisön kuvaketta hiiren kakkospainikkeella ja avaamalla ilmoitusasetukset.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Ilmoitusten passiivisuuden aikakatkaisu';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName ei lähetä push-ilmoituksia mobiililaitteisiisi, kun olet tietokoneellasi. Valitse, kuinka kauan sinun pitää olla toimettomana työpöydällä, ennen kuin saat push-ilmoituksia.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuutti';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuuttia';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Mainintojen asetukset';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Vastausmainintojen asetukset';

  @override
  String get notificationsMentionNoPreferenceName => 'Ei asetusta';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Mieluummin @maininnalla';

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
      'Mieluummin ilman @mainintaa';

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
  String get notificationsTtsSectionTitle => 'Tekstistä puheeksi -ilmoitukset';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Ota /tts-puhetoisto käyttöön';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts lukee viestisi ääneen. Jos asetus poistetaan käytöstä, komennot näkyvät tavallisena tekstinä.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Säädä toistonopeutta kohdassa ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Saavutettavuus';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Viestien automaattinen lukeminen ääneen';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Muuntaa saapuvan sisällön puheeksi riippumatta siitä, onko se peräisin /tts-komennosta.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Kaikki kanavat';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Lue kaikki saapuvat viestit ääneen riippumatta siitä, mikä kanava on auki.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Vain aktiivinen kanava';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Lukee ääneen vain kanavan, jota katselet. Lukeminen seuraa sinua kanavien välillä.';

  @override
  String get notificationsTtsModeNeverName => 'Ei koskaan automaattisesti';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Pysyy hiljaa, ellei joku käytä /tts-komentoa manuaalisesti.';

  @override
  String get notificationsTtsModeAriaLabel => 'Lue kaikki viestit ääneen';

  @override
  String get notificationsSoundsSectionTitle => 'Äänet';

  @override
  String get notificationsMasterVolumeLabel => 'Yleisäänenvoimakkuus';

  @override
  String get notificationsMasterVolumeDescription =>
      'Määrittää kaikkien äänitehosteiden voimakkuuden. Yksittäisten äänien ohitukset eivät huomioi tätä asetusta.';

  @override
  String get notificationsResetToDefaultVolume => 'Palauta oletusvoimakkuus';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Poista kaikki ilmoitusäänet käytöstä';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Nykyiset ilmoitusääniasetuksesi säilytetään.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Näytä enemmän äänitehosteita';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Näytä vähemmän äänitehosteita';

  @override
  String get notificationsPreviewSound => 'Esikuuntele ääni';

  @override
  String get notificationsPerSoundVolumeTitle =>
      'Äänikohtainen äänenvoimakkuus';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Aseta mukautetut äänenvoimakkuudet yksittäisille äänille. Äänet, joilla ei ole omaa asetusta, noudattavat pää-äänenvoimakkuutta.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktiivisia mukautettuja äänenvoimakkuusasetuksia: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Seuraa pääasetusta • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Palauta $label päääänenvoimakkuuteen';
  }

  @override
  String get notificationsResetAllOverrides => 'Nollaa kaikki ohitukset';

  @override
  String notificationsMuteSound(String label) {
    return 'Mykistä $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Poista kohteen $label mykistys';
  }

  @override
  String get notificationsSoundMessage => 'Yhteisön viesti-ilmoitukset';

  @override
  String get notificationsSoundDirectMessage => 'Yksityisviestien ilmoitukset';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Nykyisen kanavan viesti-ilmoitukset';

  @override
  String get notificationsSoundMute => 'Mikrofonin mykistys';

  @override
  String get notificationsSoundUnmute => 'Mikrofonin mykistyksen poisto';

  @override
  String get notificationsSoundDeaf => 'Äänten mykistys';

  @override
  String get notificationsSoundUndeaf => 'Äänten mykistyksen poisto';

  @override
  String get notificationsSoundUserJoin => 'Käyttäjä liittyy kanavalle';

  @override
  String get notificationsSoundUserLeave => 'Käyttäjä poistuu kanavalta';

  @override
  String get notificationsSoundUserMove => 'Käyttäjä siirsi kanavan';

  @override
  String get notificationsSoundViewerJoin => 'Katsoja liittyy lähetykseen';

  @override
  String get notificationsSoundViewerLeave => 'Katsoja poistuu lähetyksestä';

  @override
  String get notificationsSoundVoiceDisconnect => 'Ääniyhteys katkesi';

  @override
  String get notificationsSoundIncomingRing => 'Saapuva puhelu';

  @override
  String get notificationsSoundCameraOn => 'Kamera päällä';

  @override
  String get notificationsSoundCameraOff => 'Kamera pois päältä';

  @override
  String get notificationsSoundScreenShareStart => 'Näytön jakamisen aloitus';

  @override
  String get notificationsSoundScreenShareStop => 'Näytön jakamisen lopetus';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Push-ilmoitusten aikakatkaisun päivitys epäonnistui. Yritä uudelleen.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Ei voitu päivittää mainintamääritystä. Yritä uudelleen.';

  @override
  String get notificationsPermissionDeniedTitle => 'Ilmoitukset estetty';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Ilmoitusten käyttöönotto epäonnistui. Salli ilmoituslupa jatkaaksesi.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Push-palveluntarjoaja';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Jakelija';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Ei valittu';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Valitse jakelija';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Vaihda push-jakelija';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Yhdyskäytävä';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel =>
      'Fluxer Push -välityspalvelin';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Käytössä';

  @override
  String get notificationsPushDeliveryRelayOff => 'Pois päältä';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Ei käytössä';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Push-ilmoitusten välityspalvelin';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider toimittaa push-ilmoituksia vain oman palvelunsa kautta, joten tämän laitteen ilmoitukset kulkevat Fluxerin välityspalvelimen kautta.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Käytä Fluxerin push-välityspalvelinta';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Jos otat tämän pois käytöstä, laitteen push-rekisteröinti poistetaan eikä laite enää saa push-ilmoituksia.';

  @override
  String get pushRelayConsentTitle => 'Push-ilmoitusten välityspalvelin';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider toimittaa push-ilmoituksia vain oman palvelunsa kautta, joten tämän laitteen ilmoitukset kulkevat Fluxerin välityspalvelimen kautta.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Hyväksy ';

  @override
  String get pushRelayConsentNoticeLink =>
      'push-välityspalvelimen tietosuojailmoitus';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' ottaaksesi push-ilmoitukset käyttöön tällä laitteella. Sinun tarvitsee hyväksyä vain kerran laitetta kohden.';

  @override
  String get pushRelayConsentAgree => 'Hyväksy ja jatka';

  @override
  String get pushRelayConsentDecline => 'Ei nyt';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Kieli ja aika';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Käyttöliittymän kieli';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Valitse sovelluksessa käytettävä kieli';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Ajan esitysmuoto';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Valitse, miten kellonajat näytetään sovelluksessa';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Ajan muodon valinta';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automaattinen';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 tunnin kello';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 tunnin kello';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Sovelluksen kielen aikamuoto: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Järjestelmän aikamuoto: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Käytä järjestelmän ajan esitysmuotoa';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Aikaformaatin päivitys epäonnistui';

  @override
  String get userSettingsNavDefaultApps => 'Oletussovellukset';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Verkkoselain';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Valitse, mikä selain avautuu, kun napautat linkkiä.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jos sivustolle on asennettu sovellus, linkit avautuvat ensin siinä sovelluksessa.';

  @override
  String get defaultAppsWebBrowserInApp => 'Sovelluksen sisäinen selain';

  @override
  String get defaultAppsWebBrowserExternal => 'Ulkoinen selain';

  @override
  String get userSettingsNavAppIcon => 'Sovelluskuvake';

  @override
  String get appIconSectionTitle => 'Sovelluskuvake';

  @override
  String get appIconSectionDescription =>
      'Valitse, mikä kuvake näkyy aloitusnäytölläsi.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Valitse, mikä kuvake näkyy aloitusnäytölläsi. Kuvakkeen vaihtaminen käynnistää sovelluksen uudelleen.';

  @override
  String get appIconAndroidChangeTitle => 'Vaihdetaanko sovelluksen kuvake?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer käynnistyy uudelleen ottaakseen uuden aloitusnäytön kuvakkeen käyttöön.';

  @override
  String get appIconAndroidChangeConfirm => 'Vaihda kuvake';

  @override
  String get appIconOptionDefault => 'Oletus';

  @override
  String get appIconOptionStarfield => 'Tähtikenttä';

  @override
  String get appIconOptionSweden => 'Ruotsi';

  @override
  String get appIconOptionGreyscale => 'Harmaasävy';

  @override
  String get appIconOptionRainbow => 'Sateenkaari';

  @override
  String get appIconOptionWaves => 'Aallot';

  @override
  String get appIconOptionChromaticAberration => 'Kromaattinen aberraatio';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistinen';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Harmaasävyinen brutalistinen';

  @override
  String get appIconUnsupported =>
      'Sovelluskuvakkeen vaihtaminen ei ole käytettävissä tällä laitteella.';

  @override
  String get userSettingsNavAdvanced => 'Lisäasetukset';

  @override
  String get advancedPerformanceReportingTitle => 'Suorituskyvyn raportointi';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Auta Fluxeria korjaamaan tämän sovelluksen bugeja jakamalla kaatumis- ja suorituskykytietoja. Tämä on oletuksena pois päältä.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Lähetä kaatumis- ja suorituskykyraportteja';

  @override
  String get advancedCrashReportingDescription =>
      'Raportit menevät Fluxerin virheenseurantaan, vaikka olisit kirjautuneena toiseen instanssiin. Ne on liitetty tämän asennuksen satunnaiseen tunnukseen, eivätkä ne sisällä tilisi tunnusta, instanssien nimiä tai viestien sisältöä.';

  @override
  String get observabilityReportingConsentTitle => 'Auta korjaamaan kaatumisia';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer sulkeutui odottamatta. Kaatumisraportin lähettäminen auttaa meitä löytämään ja korjaamaan ongelman nopeammin.';

  @override
  String get observabilityReportingConsentBody =>
      'Raportit sisältävät kaatumislokeja, virheitä, suorituskykytietoja, verkkopyyntöjen ajoituksia sekä näkymät ja napautukset, jotka johtivat ongelmaan, ja ne yhdistetään tämän asennuksen satunnaiseen tunnukseen. Ne eivät koskaan sisällä viestien sisältöä, ja ne menevät vain Fluxerin omaan virheenseurantaan. Voit poistaa tämän käytöstä milloin tahansa.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Voit ottaa tämän käyttöön myöhemmin kohdassa Asetukset → Lisäasetukset → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Lähetä kaatumisraportteja';

  @override
  String get observabilityReportingConsentDecline => 'Älä kysy uudelleen';

  @override
  String get observabilityReportingConsentNotNow => 'Ei nyt';

  @override
  String get advancedSettingsConfigure => 'Määritä';

  @override
  String get advancedSettingsCategoryPrivacy => 'Tietosuoja';

  @override
  String get advancedSettingsCategoryAppearance => 'Ulkoasu';

  @override
  String get advancedSettingsCategoryAccessibility => 'Saavutettavuus';

  @override
  String get advancedSettingsCategoryChat => 'Keskustelu';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Ääni';

  @override
  String get advancedSettingsCategoryDeveloper => 'Kehittäjä';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Ota tekstin valinta käyttöön';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Salli tekstin valinta sovelluksessa';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Ota käyttöön videon kelauksen esikatselukuvat';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Esikatselukuva tai reaaliaikainen kuva videota kelattaessa';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Värinäpalaute';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Värinäpalaute napautuksista ja toimista. Ei synkronoidu laitteiden välillä.';

  @override
  String get advancedSettingShowNekoLabel => 'Näytä Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-kissa, joka jahtaa osoitintasi';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Näytä Neko chat-syötteessäsi';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Zoomausanimaatio';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Loitonna logoa, kun poistut aloitusnäytöstä';

  @override
  String get advancedSettingSplashQuotesLabel => 'Aloitusnäytön lainaukset';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Näytä satunnainen lainaus aloitusnäytössä. Ei synkronoidu laitteiden välillä.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Näppäimistövihjeet';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Pikanäppäinvihjeet työkaluvihjeissä';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Äänikanavalle liittymisen toiminta';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Vahvistus tai kaksoisnapsautus yhteisön äänikanaviin liittyessä';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Vaadi kaksoisnapsautus äänikanaville liittymiseen';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Vahvista ennen äänikanaville liittymistä';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Lähetä GIF-kuvat automaattisesti, kun ne on valittu';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Lähetä GIF-kuvat automaattisesti valitsimesta ilman vahvistusta';

  @override
  String get advancedSettingMediaButtonsLabel => 'Mediapainikkeet';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Mukauta, mitkä painikkeet ja ilmaisimet näkyvät medialiitteissä ja upotuksissa';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Lataa liitteet ennen lähettämistä';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Aloita liitteiden lataaminen heti, kun ne on lisätty viestikenttään';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Poista seurantaparametrit URL-osoitteista';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Poista seurantaparametrit automaattisesti lähettämiesi viestien URL-osoitteista';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Luota kaikkiin ulkoisiin linkkeihin';

  @override
  String get advancedSettingSearchEnginesLabel => 'Hakukoneet';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Määritä valitusta tekstistä käytettävät hakukoneet';

  @override
  String get advancedSettingTranslatorsLabel => 'Kääntäjät';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Määritä valitusta tekstistä käytettävät käännöspalveluntarjoajat';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Käänteinen kuvahaku';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Käänteisen kuvahaun tarjoajat';

  @override
  String get advancedSettingMessageActionBarLabel => 'Viestin toimintopalkki';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Mukauta viestien päällä näkyvää toimintopalkkia';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Ilmaisujen automaattinen täydennys';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Valitse, mitä näytetään, kun kirjoitat kaksoispisteen viestikenttään';

  @override
  String get advancedSettingInputButtonsLabel => 'Viestinsyötön painikkeet';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Valitse, mitkä painikkeet näytetään viestikentässä';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Vieritä alas viestiä lähettäessä';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Valitse, miten keskustelussa liikutaan viestin lähettämisen jälkeen';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Ohita \"Merkitse kaikki luetuiksi\" -vahvistus';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Merkitse kaikki lukemattomat saapuneet-kanavat luetuiksi heti kysymättä vahvistusta';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Piilota mykistetyt kanavat oletuksena';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Piilota mykistetyt kanavat yhteisöjen sivupalkeista';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Näytä GIF-ilmaisin';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Näytä liitteen vanhenemisilmaisin';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Näytä poistopainike';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Näytä latauspainike';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Näytä Piilota upotukset -painike';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Näytä viestin toimintopalkki';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Näytä vain Lisää-painike';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Näytä pikareaktiot';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Laajenna painamalla vaihtonäppäintä';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Näytä oletusemojit ilmaisujen automaattisessa täydennyksessä';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Näytä mukautetut emojit ilmaisujen automaattisessa täydennyksessä';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Näytä tarrat ilmaisujen automaattisessa täydennyksessä';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Näytä GIF-painike';

  @override
  String get advancedSettingShowStickersButtonLabel => 'Näytä tarrapainike';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Näytä emojipainike';

  @override
  String get advancedSettingShowSendButtonLabel => 'Näytä lähetyspainike';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Näytä uusien laitteiden ilmoitukset';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Kysy, kun uusi äänilaite yhdistetään';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Yhteyden äänenvoimakkuuden säätimet';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Näytä laitekohtaiset osallistujien äänenvoimakkuuden liukusäätimet äänivalikoissa';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Näytön jakamisen esikatselun toiminta';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Esikatselun, ponnahdusikkunan ja lähetyksen pikkukuvien toiminta';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Näytönjaon koodekki';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videokoodekki näytön jakamiseen';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Automaattinen (suositeltu)';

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
      'Keskeytä näytön jakamisen esikatselu taustalla';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Piilota oman striimini esikatselukuva';

  @override
  String get advancedSettingDeveloperModeLabel => 'Ota kehittäjätila käyttöön';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Ota kehittäjätila käyttöön';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Oletushakukone';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Valitse oletushakukone valitun tekstin hakuun.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Sisäänrakennetut hakukoneet';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Ota käyttöön tai poista käytöstä sisäänrakennetut hakukoneet. Käytössä olevat hakukoneet näkyvät viestin pikavalikossa, kun teksti on valittuna.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Mukautetut hakukoneet';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Lisää omat hakukoneesi mukautetulla URL-mallilla. Käytä `$query` paikkamerkkinä hakutekstille.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Lisää hakukone';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Ota alta käyttöön vähintään yksi hakukone.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Poista hakukone';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Oletuskääntäjä';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Valitse oletuskääntäjä, jota käytetään valitun tekstin kääntämiseen.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel =>
      'Sisäänrakennetut kääntäjät';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Ota käyttöön tai poista käytöstä sisäänrakennetut kääntäjät. Käytössä olevat kääntäjät näkyvät viestin pikavalikossa, kun teksti on valittuna.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Mukautetut kääntäjät';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Lisää omat kääntäjäsi mukautetulla URL-mallilla. Käytä `$query`-paikkamerkkiä käännettävälle tekstille.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Lisää kääntäjä';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Ota alta käyttöön vähintään yksi käännöspalvelu.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Poista kääntäjä';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Oletusarvoinen käänteinen kuvahaku';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Valitse oletuspalvelu, jota käytetään kuvan käänteisessä kuvahaussa.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Sisäänrakennettu käänteinen kuvahaku';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Ota sisäänrakennettuja käänteisen kuvahaun palveluja käyttöön tai poista niitä käytöstä. Käytössä olevat palvelut näkyvät kuvien valinnoissa.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Mukautettu käänteinen kuvahaku';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Lisää omat käänteisen kuvahaun tarjoajasi mukautetulla URL-mallilla. Käytä `$url` paikkamerkkinä kuvan URL-osoitteelle.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Lisää käänteinen kuvahaku';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Hae palvelulla $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Käännä palvelulla $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Ota alta käyttöön vähintään yksi käänteisen kuvahaun palvelu.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Poista käänteinen kuvahaku';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Lisää hakukone';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Muokkaa hakukonetta';

  @override
  String get advancedSettingAddTranslatorTitle => 'Lisää käännöspalvelu';

  @override
  String get advancedSettingEditTranslatorTitle => 'Muokkaa käännöspalvelua';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Lisää käänteisen kuvahaun hakukone';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Muokkaa käänteisen kuvahaun hakukonetta';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nimi';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-malli';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder => 'Oma hakukone';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Oma kääntäjä';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Oma käänteinen kuvahaku';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Käytä \'$query\' -kohtaa, johon hakuteksti lisätään.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Käytä \'$query\' siinä, missä käännettävä teksti tulisi lisätä.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Käytä \'$url\' siellä, missä kuv URL pitäisi lisätä.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Nimi on pakollinen.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-malli on pakollinen.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL-mallin on sisällettävä paikkamerkki $query.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-mallin on sisällettävä paikkamerkki $url.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL-mallin on oltava kelvollinen URL-osoite.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Lisää';

  @override
  String get advancedSettingEditSearchProviderAction => 'Muokkaa';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Poista';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Haluatko varmasti poistaa haun $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Sovellukset';

  @override
  String get userSettingsNavAppLogs => 'Sovelluksen lokit';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Fluxer-sovelluksen tietosuojakäytäntö';

  @override
  String get userSettingsTitle => 'Asetukset';

  @override
  String get userSettingsCopyAppInfo => 'Kopioi sovelluksen tiedot';

  @override
  String get userSettingsNavDeveloperTools => 'Kehittäjän työkalut';

  @override
  String get userSettingsNavLimitsConfig => 'Rajoitusasetukset';

  @override
  String get userSettingsNavFeatureFlags => 'Ominaisuusliput';

  @override
  String get userSettingsNavHelp => 'Ohje ja tuki';

  @override
  String get userSettingsNavWhatsNew => 'Uutta';

  @override
  String get userSettingsJoinFluxerLabs => 'Liity Fluxer Labsiin';

  @override
  String get userSettingsGiveFeedback => 'Anna palautetta';

  @override
  String get userSettingsNavAppLicenses => 'Sovelluksen lisenssit';

  @override
  String get userSettingsAppLicensesDescription =>
      'Avoimen lähdekoodin ohjelmistot, joita tämä sovellus käyttää. Tämä sovellus on rakennettu Flutterilla.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Sovelluksen lisenssejä ei voitu ladata.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisenssiä',
      one: '1 lisenssi',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Kirjaudu ulos';

  @override
  String get userSettingsLogOutConfirmTitle => 'Kirjaudutaanko ulos?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Voit kirjautua takaisin milloin tahansa.';

  @override
  String get quickSwitcherTabSearch => 'Haku';

  @override
  String get quickSwitcherTabFriends => 'Kaverit';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Hae kanavia, henkilöitä tai yhteisöjä';

  @override
  String get quickSwitcherSearchFriends => 'Hae kavereita';

  @override
  String get quickSwitcherNoMatchesFound => 'Ei tuloksia';

  @override
  String get quickSwitcherEmptyHint =>
      'Kokeile toista nimeä tai käytä suodatukseen etuliitteitä @ / # / ! / *.';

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
  String get quickSwitcherSectionPeople => 'Ihmiset';

  @override
  String get quickSwitcherSectionTextChannels => 'Tekstikanavat';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Äänikanavat';

  @override
  String get quickSwitcherSectionCommunities => 'Yhteisöt';

  @override
  String get quickSwitcherHomeLabel => 'Koti';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Yksityisviestit';

  @override
  String get quickSwitcherUserSettingsLabel => 'Käyttäjäasetukset';

  @override
  String get quickSwitcherNotificationsLabel => 'Ilmoitukset';

  @override
  String get quickSwitcherBookmarksLabel => 'Kirjanmerkit';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Poista kirjanmerkki';

  @override
  String get savedMessagesAddedToast => 'Lisätty kirjanmerkkeihin';

  @override
  String get savedMessagesRemovedToast => 'Poistettu kirjanmerkeistä';

  @override
  String get quickSwitcherMentionsLabel => 'Maininnat';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Ei vielä kavereita';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Aloita lisäämällä kaveri.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Hakua vastaavia kavereita ei löytynyt';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Kokeile toista nimeä.';

  @override
  String get uiClose => 'Sulje';

  @override
  String get chatJumpToBottom => 'Siirry alareunaan';

  @override
  String get chatUnreadDividerNew => 'Uudet';

  @override
  String get uiConfirm => 'Vahvista';

  @override
  String get uiUnderstood => 'Selvä';

  @override
  String get uiLoading => 'Ladataan';

  @override
  String get uiSearch => 'Haku';

  @override
  String get uiStartCall => 'Aloita puhelu';

  @override
  String get uiStartVideoCall => 'Aloita videopuhelu';

  @override
  String get uiPlay => 'Toista';

  @override
  String get uiPause => 'Keskeytä';

  @override
  String get uiDownload => 'Lataa';

  @override
  String get uiMoreActions => 'Lisää toimintoja';

  @override
  String get uiUnsavedChanges => 'Tallentamattomia muutoksia';

  @override
  String get uiReset => 'Palauta';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Avaa värivalitsin';

  @override
  String get uiSelectPlaceholder => 'Valitse';

  @override
  String get uiSearchPlaceholder => 'Haku';

  @override
  String get uiNoOptionsFound => 'Ei vaihtoehtoja';

  @override
  String get uiDismissNotification => 'Hylkää ilmoitus';

  @override
  String get uiColorPickerTitle => 'Värinvalitsin';

  @override
  String get mentionConfirmTitle => 'Mainitaanko kaikki?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Tämä ilmoittaa $count jäsenelle. Jatka?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Tämä ilmoittaa $count paikalla olevalle jäsenelle. Jatka?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Tämä ilmoittaa $count jäsenelle, joilla on rooli $roleName. Jatkaako?';
  }

  @override
  String get mentionConfirmButton => 'Mainitse';

  @override
  String get composerEmojiUnavailable => 'Et voi käyttää tätä emojia täällä.';

  @override
  String get instanceUrlLabel => 'Instanssin URL';

  @override
  String get instanceUrlPlaceholder =>
      'Syötä instanssin URL (esim. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Käytä virallisen instanssin osoitetta fluxer.com tai itse ylläpidetyn instanssin tarkkaa URL-osoitetta.';

  @override
  String get resetToDefaultInstance => 'Nollaa Fluxeriin';

  @override
  String get instanceConnect => 'Yhdistä';

  @override
  String get instanceConnecting => 'Yhdistetään…';

  @override
  String get instanceConnectFailed =>
      'Yhteyden muodostaminen instanssiin epäonnistui';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Yhteyttä kohteeseen $domain ei voitu muodostaa. Yritä uudelleen.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Tämän instanssin määrityksiä ei voitu lukea. Tarkista osoite ja yritä uudelleen.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Tämä instanssi on liian vanha tälle sovellukselle. Pyydä instanssin $domain ylläpitäjää päivittämään Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain käyttää uudempaa Fluxer-versiota kuin tämä sovellus. Päivitä sovellus ja yritä sitten uudelleen.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain ei käytä suojattua yhteyttä (https). Fluxer muodostaa http-yhteyden vain lähiverkkosi instansseihin.';
  }

  @override
  String get instanceCompatibilityTitle => 'Tätä instanssia ei voi käyttää';

  @override
  String get instanceCompatibilityRetry => 'Yritä uudelleen';

  @override
  String get instanceCompatibilityUpdateApp => 'Päivitä sovellus';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Tarkista päivitykset tilasivulta.';

  @override
  String get instanceCompatibilityStatusPageLink => 'tilasivu';

  @override
  String get recentInstances => 'Viimeisimmät instanssit';

  @override
  String removeRecentInstance(String domain) {
    return 'Poista $domain viimeisimmistä instansseista';
  }

  @override
  String get instanceSheetTitle => 'Yhdistä instanssiin';

  @override
  String get changeInstance => 'Vaihda';

  @override
  String get instanceConnectionRequired => 'Yhdistä instanssiin kirjautuaksesi';

  @override
  String get guildNavbarDirectMessages => 'Yksityisviestit';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Tutustu yhteisöihin';

  @override
  String get discoveryExplore => 'Tutustu';

  @override
  String get discoveryExplorePublicCommunities =>
      'Tutustu julkisiin yhteisöihin';

  @override
  String get discoveryListingSubheading =>
      'Haluatko yhteisösi tänne? Hae, jos täytät vaatimukset kohdassa yhteisösi asetukset > Tutustu.';

  @override
  String get discoverySearchCommunities => 'Hae yhteisöjä';

  @override
  String get discoveryFilterByLanguage => 'Suodata kielen mukaan';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Kaikki kielet';

  @override
  String get discoveryAllCategories => 'Kaikki';

  @override
  String get discoveryCategoryGaming => 'Pelaaminen';

  @override
  String get discoveryCategoryMusic => 'Musiikki';

  @override
  String get discoveryCategoryEntertainment => 'Viihde';

  @override
  String get discoveryCategoryEducation => 'Koulutus';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Tiede ja teknologia';

  @override
  String get discoveryCategoryContentCreator => 'Sisällöntuottaja';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime ja manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Elokuvat ja TV';

  @override
  String get discoveryCategoryOther => 'Muu';

  @override
  String get discoveryNoCommunitiesMatch => 'Yhteisöjä ei löytynyt.';

  @override
  String get discoveryJoinCommunity => 'Liity yhteisöön';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Liittynyt';

  @override
  String discoveryOnlineCount(String count) {
    return '$count verkossa';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jäsentä',
      one: '1 jäsen',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Ei kuvausta.';

  @override
  String get discoveryCommunities => 'Yhteisöt';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Yhteisöön liittyminen epäonnistui';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Jokin meni pieleen. Yritä uudelleen hetken kuluttua.';

  @override
  String get discoveryJoinErrorFullTitle => 'Yhteisö on täynnä';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Tämä yhteisö on saavuttanut jäsenrajansa, joten et voi liittyä siihen juuri nyt.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Olet saavuttanut yhteisöjen enimmäismäärän';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Kuulut jo suurimpaan sallittuun määrään yhteisöjä. Poistu jostakin ja yritä uudelleen.';

  @override
  String get discoveryJoinErrorBannedTitle => 'Et voi liittyä tähän yhteisöön';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Sinut on porttikielletty tästä yhteisöstä.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Tämä yhteisö ei ole enää saatavilla';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Se on ehkä poistunut osiosta ”Tutustu” tai estänyt uudet liittymiset. Päivitä sivu, niin et näe sitä enää.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Toimit liian nopeasti';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Odota hetki ja yritä uudelleen.';

  @override
  String get guildNavbarAddCommunity => 'Lisää yhteisö';

  @override
  String get guildNavbarHelp => 'Ohje';

  @override
  String get scrollIndicatorNew => 'Uusi';

  @override
  String get scrollIndicatorNewMessages => 'Uudet viestit';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Tiivistä $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'valittu';

  @override
  String get guildNavbarGuildUnread => 'lukematon';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mainintaa',
      one: '1 maininta',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'mykistetty';

  @override
  String get authShowPassword => 'Näytä salasana';

  @override
  String get authHidePassword => 'Piilota salasana';

  @override
  String get authCheckStillWorking => 'Vielä työstetään…';

  @override
  String get authVerificationFailed =>
      'Vahvistusta ei voitu suorittaa. Yritä uudelleen.';

  @override
  String get chatLoadingMessages => 'Ladataan viestejä';

  @override
  String get friendsMessageFriend => 'Viesti';

  @override
  String get friendsFriendActions => 'Ystävän toiminnot';

  @override
  String get friendsAcceptRequest => 'Hyväksy kaveripyyntö';

  @override
  String get friendsDeclineRequest => 'Hylkää kaveripyyntö';

  @override
  String get friendsCancelRequest => 'Peruuta kaveripyyntö';

  @override
  String get friendsOpenInbox => 'Saapuneet';

  @override
  String get friendsPageTitle => 'Kaverini';

  @override
  String get friendsActiveNowTitle => 'Aktiiviset nyt';

  @override
  String get friendsActiveNowEmptyTitle => 'Hiljaista toistaiseksi...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Kun kaverit ovat aktiivisia äänikanavilla, heidän toimintansa näkyy täällä.';

  @override
  String get friendsTabOnline => 'Paikalla';

  @override
  String get friendsTabAll => 'Kaikki';

  @override
  String get friendsTabPending => 'Odottaa';

  @override
  String get friendsTabBlocked => 'Estetyt';

  @override
  String get friendsSearchOnline => 'Hae paikalla olevia kavereita';

  @override
  String get friendsSearchAll => 'Hae kavereita';

  @override
  String get friendsSearchPending => 'Hae odottavia pyyntöjä';

  @override
  String get friendsSearchBlocked => 'Hae estettyjä käyttäjiä';

  @override
  String get friendsEmptySearchTitle => 'Hakua vastaavia kavereita ei löytynyt';

  @override
  String get friendsEmptySearchBody =>
      'Kokeile toista nimeä tai tarkista kirjoitusasu.';

  @override
  String get friendsEmptyOnlineTitle => 'Ei kavereita paikalla';

  @override
  String get friendsEmptyOnlineBody =>
      'Kun he tulevat online-tilaan, he näkyvät tässä.';

  @override
  String get friendsEmptyAllTitle => 'Ei vielä kavereita';

  @override
  String get friendsEmptyAllBody =>
      'Tarvitsemme lisää kavereita sinne, minne olemme menossa.';

  @override
  String get friendsEmptyPendingTitle => 'Ei odottavia pyyntöjä';

  @override
  String get friendsEmptyPendingBody =>
      'Tässä näkyvät odottavat kaveripyynnöt.';

  @override
  String get friendsEmptyBlockedBody => 'Et ole estänyt ketään.';

  @override
  String get friendsOutgoingStatus => 'Lähetetty kaveripyyntö';

  @override
  String get friendsBlockedStatus => 'Estetty';

  @override
  String get profileRemoveFriend => 'Poista kaveri';

  @override
  String get profileUnblockUser => 'Poista esto';

  @override
  String get profileAcceptFriendRequest => 'Hyväksy kaveripyyntö';

  @override
  String get profileCancelFriendRequest => 'Peruuta kaveripyyntö';

  @override
  String get profileSendFriendRequest => 'Lisää kaveri';

  @override
  String get accountOverflowMenu => 'Tilin asetukset';

  @override
  String get navHome => 'Koti';

  @override
  String get navNotifications => 'Ilmoitukset';

  @override
  String get navYou => 'Sinä';

  @override
  String get guildFolderSettingsTitle => 'Kansion asetukset';

  @override
  String get guildFolderNameLabel => 'Kansion nimi';

  @override
  String get guildFolderColorLabel => 'Kansion väri';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Näytä kuvake, kun kansio on tiivistetty';

  @override
  String get guildFolderIconLabel => 'Kansion kuvake';

  @override
  String get guildFolderDelete => 'Poista kansio';

  @override
  String get guildFolderIconFolder => 'Kansio';

  @override
  String get guildFolderIconStar => 'Tähti';

  @override
  String get guildFolderIconHeart => 'Sydän';

  @override
  String get guildFolderIconBookmark => 'Kirjanmerkki';

  @override
  String get guildFolderIconGameController => 'Peliohjain';

  @override
  String get guildFolderIconShield => 'Kilpi';

  @override
  String get guildFolderIconMusicNote => 'Nuotti';

  @override
  String get guildFolderMarkAsRead => 'Merkitse kansio luetuksi';

  @override
  String get guildBulkMuteCommunities => 'Mykistä yhteisöt';

  @override
  String get guildBulkUnmuteCommunities => 'Poista yhteisöjen mykistys';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Yhteisön ilmoitusasetukset';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Yhteisön yksityisyysasetukset';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Salli @everyone ja @here';

  @override
  String get guildBulkAllowRoleMentions => 'Salli roolimaininnat';

  @override
  String get guildBulkEnableMobilePush => 'Ota mobiili-ilmoitukset käyttöön';

  @override
  String get guildBulkDisableMobilePush =>
      'Poista mobiili-ilmoitukset käytöstä';

  @override
  String get guildBulkAllowDirectMessages => 'Salli yksityisviestit';

  @override
  String get guildBulkBlockDirectMessages => 'Estä yksityisviestit';

  @override
  String get guildBulkAllowBotDirectMessages => 'Salli bottien yksityisviestit';

  @override
  String get guildBulkBlockBotDirectMessages => 'Estä bottien yksityisviestit';

  @override
  String get guildNavbarGroupDm => 'Ryhmäkeskustelu';

  @override
  String get guildNavbarCreateChannel => 'Luo kanava';

  @override
  String get guildNavbarChannelType => 'Kanavan tyyppi';

  @override
  String get guildNavbarTextChannel => 'Tekstikanava';

  @override
  String get guildNavbarTextChannelDescription =>
      'Lähetä viestejä, kuvia, GIF-tiedostoja ja hymiöitä';

  @override
  String get guildNavbarVoiceChannel => 'Äänikanava';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Oleskele yhdessä äänen, videon ja näytön jaon avulla';

  @override
  String get guildNavbarLinkChannel => 'Linkkikanava';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Pikakäyttö ulkoiseen verkkosivustoon tai resurssiin';

  @override
  String get guildNavbarNameLabel => 'Nimi';

  @override
  String get guildNavbarNewChannelHint => 'uusi-kanava';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanavan tyypin valinta';

  @override
  String get guildNavbarPrivateChannel => 'Yksityinen kanava';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Vain valitut jäsenet ja roolit voivat nähdä tämän kanavan.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Lisää jäseniä tai rooleja';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Etsi jäseniä tai rooleja';

  @override
  String get guildNavbarCreateCategory => 'Luo kategoria';

  @override
  String get guildNavbarNewCategoryHint => 'Uusi kategoria';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Kutsu ystäviä palveluun $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Vastaanottajat ohjataan kanavalle #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Hae kavereita';

  @override
  String get guildNavbarNoFriendsYet => 'Ei vielä kavereita';

  @override
  String get guildNavbarNoResults => 'Ei tuloksia';

  @override
  String get guildNavbarInviteLinkPrompt => 'Tai lähetä kutsulinkki ystävälle:';

  @override
  String get guildNavbarInviteLink => 'Kutsulinkki';

  @override
  String get guildNavbarCopy => 'Kopioi';

  @override
  String get guildNavbarCopied => 'Kopioitu!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Kutsulinkkisi vanhenee 7 päivän kuluttua.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Tämä kutsulinkki ei vanhene koskaan.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Kutsulinkkisi vanhenee $duration kuluttua.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Muokkaa kutsulinkkiä';

  @override
  String get guildNavbarInviteLinkSettings => 'Kutsulinkin asetukset';

  @override
  String get guildNavbarExpireAfter => 'Vanhenemisaika';

  @override
  String get guildNavbarMaxUses => 'Käyttökertojen enimmäismäärä';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Myönnä väliaikainen jäsenyys';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Jäsenet poistetaan, kun he menevät offline-tilaan, ellei roolia ole määritetty';

  @override
  String get guildNavbarCreateNewLink => 'Luo uusi linkki';

  @override
  String get guildNavbarSent => 'Lähetetty';

  @override
  String get guildNavbarInvite => 'Kutsu';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Poistu yhteisöstä';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Haluatko varmasti poistua tästä yhteisöstä? Et voi enää nähdä viestejä.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Poistu yhteisöstä';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Poistetaanko viestisi tästä yhteisöstä?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Poista pysyvästi jokainen lähettämäsi viesti täällä, kaikissa kanavissa. Tätä ei voi peruuttaa.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Poista viestini';

  @override
  String get guildNavbarDeletedYourMessages => 'Poistit viestisi';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Viestejäsi ei voitu poistaa';

  @override
  String get guildNavbarRemoveOverride => 'Poista ohitus';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Mykistetty asti $formattedDate';
  }

  @override
  String get channelMutedHint => 'Mykistetty';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Vain $productName-henkilökunnan käytettävissä';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Kutsut on tällä hetkellä keskeytetty tässä yhteisössä';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Kutsut on keskeytetty epäillyn hyökkäyksen jälkeen';

  @override
  String get guildNavbarDurationNever => 'ei koskaan';

  @override
  String get guildNavbarDuration30Minutes => '30 minuuttia';

  @override
  String get guildNavbarDuration1Hour => '1 tunti';

  @override
  String get guildNavbarDuration6Hours => '6 tuntia';

  @override
  String get guildNavbarDuration12Hours => '12 tuntia';

  @override
  String get guildNavbarDuration1Day => '1 päivä';

  @override
  String get guildNavbarDuration7Days => '7 päivää';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekuntia';
  }

  @override
  String get guildNavbarNever => 'Ei koskaan';

  @override
  String get guildNavbarNoLimit => 'Ei rajaa';

  @override
  String get guildNavbarOneUse => '1 käyttökerta';

  @override
  String guildNavbarUses(int count) {
    return '$count käyttökertaa';
  }

  @override
  String get guildMenuMarkAsRead => 'Merkitse luetuksi';

  @override
  String get guildMenuInviteMembers => 'Kutsu jäseniä';

  @override
  String get guildMenuCommunitySettings => 'Yhteisön asetukset';

  @override
  String get guildMenuEditCommunityProfile => 'Muokkaa yhteisön profiilia';

  @override
  String get guildMenuUnmuteCommunity => 'Poista yhteisön mykistys';

  @override
  String get guildMenuMuteCommunity => 'Mykistä yhteisö';

  @override
  String get guildMenuHideMutedChannels => 'Piilota mykistetyt kanavat';

  @override
  String get guildMenuDebugCommunity => 'Yhteisön virheenkorjaus';

  @override
  String get guildMenuCopyCommunityId => 'Kopioi yhteisön tunnus';

  @override
  String get guildMenuReportCommunity => 'Ilmoita yhteisöstä';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Aikaan $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Yleiset';

  @override
  String get guildMenuSettingsRoles => 'Roolit ja käyttöoikeudet';

  @override
  String get guildMenuSettingsEmoji => 'Emojit';

  @override
  String get guildMenuSettingsStickers => 'Tarrat';

  @override
  String get guildMenuSettingsSafetyModeration => 'Turvallisuus ja moderointi';

  @override
  String get guildMenuSettingsActivityLog => 'Aktiviteettiloki';

  @override
  String get guildMenuSettingsWebhooks => 'Webhookit';

  @override
  String get guildMenuSettingsDiscovery => 'Tutustu';

  @override
  String get guildMenuSettingsMembers => 'Jäsenet';

  @override
  String get guildMenuSettingsInviteLinks => 'Kutsut';

  @override
  String get guildMenuSettingsBans => 'Porttikiellot';

  @override
  String get guildMenuSettingsChannels => 'Kanavat';

  @override
  String get guildSettingsNoPermission =>
      'Sinulla ei ole oikeutta tarkastella tätä asetusten välilehteä.';

  @override
  String get guildSettingsOverviewIconTitle => 'Kuvake';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banneri';

  @override
  String get guildSettingsOverviewNameTitle => 'Nimi';

  @override
  String get guildSettingsOverviewNameHint => 'Mahtava yhteisöni';

  @override
  String get guildSettingsCreateRole => 'Luo rooli';

  @override
  String get guildSettingsRolesListTitle => 'Roolit';

  @override
  String get guildSettingsRolesNewRole => 'Uusi rooli';

  @override
  String get guildSettingsRolesDeleteRole => 'Poista rooli';

  @override
  String get guildSettingsRolesBackToRoles => 'Takaisin rooleihin';

  @override
  String get guildSettingsBackToSettings => 'Takaisin asetuksiin';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Muokkaa kohdetta „$name”';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Määritä rooliasetukset ja käyttöoikeudet';

  @override
  String get guildSettingsRolesDisplaySection => 'Näyttö';

  @override
  String get guildSettingsRolesRoleName => 'Roolin nimi';

  @override
  String get guildSettingsRolesRoleColor => 'Roolin väri';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Kirjoita väri (heksakoodi, rgb(), hsl() tai nimi) tai käytä valitsinta.';

  @override
  String get guildSettingsRolesShowSeparately => 'Näytä tämä rooli erillään';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Listaa tämän roolin jäsenet omassa osiossaan jäsenluettelossa.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Salli maininnat tälle roolille';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Jäsenet, joilla on $permission-oikeus, voivat aina mainita rooleja tästä asetuksesta riippumatta.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Roolin kuvake';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Lataa kuva tai valitse emoji. Jäsenen nimen vieressä näkyy hänen korkeimman sellaisen roolinsa kuvake, jolla on kuvake.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Vähintään $minimumSize, enintään $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Lataa roolin kuvake';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Roolin nykyinen kuvake, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Roolin nykyinen kuvake, ladattu kuva';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Valitse emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Lataa kuva';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Poista kuvake';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animoituja kuvakkeita ei tueta. Käytä staattista kuvaa.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Tätä tiedostotyyppiä ei tueta. Tuetut tyypit ovat $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Kuvaa ei voitu ladata. Kokeile toista.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Näin viestit näkyvät';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Roolin kuvake, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rajaa roolin kuvake';

  @override
  String get roleIconCropSave => 'Tallenna kuvake';

  @override
  String get roleIconCropSkip => 'Ohita rajaus';

  @override
  String get roleIconCropFailed =>
      'Kuvakkeen rajaus epäonnistui. Yritä uudelleen.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Siirrä roolin kuvaketta vetämällä ja zoomaa vierityspyörällä tai nipistämällä. Suositeltu vähimmäiskoko on $minimumWidth×$minimumHeight pikseliä.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Tyhjennä kaikki käyttöoikeudet nopeasti tällä painikkeella.';

  @override
  String get guildSettingsRolesClearPermissions => 'Tyhjennä käyttöoikeudet';

  @override
  String get guildSettingsRolesPermissionsSection => 'Käyttöoikeudet';

  @override
  String get guildSettingsRolesSearchPermissions => 'Hae käyttöoikeuksia';

  @override
  String get guildSettingsRolesDenseLayout => 'Tiivis asettelu';

  @override
  String get guildSettingsRolesComfyLayout => 'Väljä asettelu';

  @override
  String get guildSettingsRolesSingleColumn => 'Yksi sarake';

  @override
  String get guildSettingsRolesTwoColumns => 'Kaksi saraketta';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Käyttöoikeuksia ei löytynyt';

  @override
  String get guildSettingsRolesHoistOrder => 'Erillisten roolien järjestys';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Palauta oletusasetukset';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Järjestä roolit vetämällä niitä, niin ne näkyvät jäsenluettelossa haluamassasi järjestyksessä.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Ei erikseen näytettäviä rooleja. Ota roolissa käyttöön \"Näytä tämä rooli erillään\", niin se näkyy täällä.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Tarvitset \"$permission\"-oikeuden muokataksesi näitä oikeuksia';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Et voi muokata roolia, joka on samalla tasolla tai ylempänä kuin korkein roolisi';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Et voi myöntää käyttöoikeutta, jota sinulla ei ole';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Et voi poistaa tätä oikeutta, koska poistaisit sen itseltäsi';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roolit päivitetty';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rooli luotu';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rooli poistettu';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Erillisten roolien järjestys palautettu oletukseksi';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Roolin nimi on pakollinen';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Anna roolille nimi ennen tallentamista.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Roolin luominen epäonnistui';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Roolien päivitys epäonnistui';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Roolin poistaminen epäonnistui';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Roolia nimeltä \"$name\" ei voitu poistaa. Yritä uudelleen.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nostojärjestystä ei voitu palauttaa';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Yritä hetken kuluttua uudelleen.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Haluatko varmasti poistaa roolin $name? Kaikilta tämän roolin saaneilta jäseniltä poistetaan rooli.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Koko yhteisö';

  @override
  String get permissionCategoryMessagesMedia => 'Viestit ja media';

  @override
  String get permissionCategoryModeration => 'Moderointi';

  @override
  String get permissionCategoryChannelAccess => 'Kanavan käyttöoikeus';

  @override
  String get permissionCategoryChannelManagement => 'Kanavien hallinta';

  @override
  String get permissionCategoryAudioVideo => 'Ääni ja video';

  @override
  String get permissionAdministrator => 'Ylläpitäjä';

  @override
  String get permissionAdministratorDescription =>
      'Myöntää kaikki käyttöoikeudet ja ohittaa kanavarajoitukset. Erittäin arkaluontoinen.';

  @override
  String get permissionViewActivityLog => 'Näytä aktiviteettiloki';

  @override
  String get permissionViewActivityLogDescription =>
      'Lue yhteisön aktiviteettiloki muutoksista ja moderointitoimista.';

  @override
  String get permissionManageCommunity => 'Hallinnoi yhteisöä';

  @override
  String get permissionManageCommunityDescription =>
      'Muokkaa yleisiä asetuksia, kuten nimeä, kuvausta ja kuvaketta.';

  @override
  String get permissionManageRoles => 'Hallinnoi rooleja';

  @override
  String get permissionManageRolesDescription =>
      'Luo, muokkaa tai poista rooleja, jotka ovat oman korkeimman roolisi alapuolella. Sallii myös kanavan käyttöoikeuksien ohitusten muokkaamisen.';

  @override
  String get permissionManageChannels => 'Hallinnoi kanavia';

  @override
  String get permissionManageChannel => 'Hallinnoi kanavaa';

  @override
  String get permissionManageChannelDescription =>
      'Nimeä uudelleen ja muokkaa tämän kanavan asetuksia.';

  @override
  String get permissionManagePermissions => 'Hallinnoi käyttöoikeuksia';

  @override
  String get permissionManagePermissionsDescription =>
      'Muokkaa roolien ja jäsenten käyttöoikeuksien ohituksia tällä kanavalla.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Luo, muokkaa tai poista webhookeja tälle kanavalle.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Näytä tämän kanavan jäsenluettelo.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Hallinnoi tämän kanavan kutsulinkkejä.';

  @override
  String get permissionOverwriteDeny => 'Estä';

  @override
  String get permissionOverwriteInherit => 'Neutraali (peritty)';

  @override
  String get permissionOverwriteAllow => 'Salli';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Näillä painikkeilla voit määrittää kaikki käyttöoikeudet nopeasti.';

  @override
  String get permissionManageChannelsDescription =>
      'Luo, muokkaa tai poista kanavia ja kategorioita.';

  @override
  String get permissionKickMembers => 'Poista jäseniä yhteisöstä';

  @override
  String get permissionBanMembers => 'Anna porttikielto jäsenille';

  @override
  String get permissionCreateInviteLinks => 'Luo kutsulinkkejä';

  @override
  String get permissionChangeOwnNickname => 'Vaihda oma lempinimi';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Päivitä oma lempinimesi.';

  @override
  String get permissionManageNicknames => 'Hallinnoi lempinimiä';

  @override
  String get permissionManageNicknamesDescription =>
      'Vaihda muiden jäsenten lempinimiä.';

  @override
  String get permissionCreateEmojiStickers => 'Luo emojeita ja tarroja';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Lataa uusia emojeita ja tarroja sekä hallinnoi omia luomuksiasi.';

  @override
  String get permissionManageEmojiStickers => 'Hallinnoi emojeita ja tarroja';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Muokkaa tai poista muiden jäsenten luomia emojeita ja tarroja.';

  @override
  String get permissionManageWebhooks => 'Hallinnoi webhookeja';

  @override
  String get permissionManageWebhooksDescription =>
      'Luo, muokkaa tai poista webhookeja.';

  @override
  String get permissionSendMessages => 'Lähetä viestejä';

  @override
  String get permissionSendTtsMessages => 'Lähetä tekstistä puheeksi -viestejä';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Lähetä puhesynteesiviestejä.';

  @override
  String get permissionManageMessages => 'Hallinnoi viestejä';

  @override
  String get permissionManageMessagesDescription =>
      'Poista muiden jäsenten viestejä. Kiinnittämistä hallitaan erikseen.';

  @override
  String get permissionPinMessages => 'Kiinnitä viestejä';

  @override
  String get permissionEmbedLinks => 'Upota linkkejä';

  @override
  String get permissionAttachFiles => 'Liitä tiedostoja';

  @override
  String get permissionMentionEveryone =>
      'Käytä @everyone/@here- ja @rooli-mainintoja';

  @override
  String get permissionMentionEveryoneDescription =>
      'Mainitse kaikki tai mikä tahansa rooli (vaikka roolia ei olisi asetettu mainittavaksi).';

  @override
  String get permissionUseExternalEmoji => 'Käytä ulkoisia emojeita';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Käytä emojeita muista yhteisöistä.';

  @override
  String get permissionUseExternalStickers => 'Käytä ulkoisia tarroja';

  @override
  String get permissionAddReactions => 'Lisää reaktioita';

  @override
  String get permissionAddReactionsDescription =>
      'Lisää uusia reaktioita viesteihin.';

  @override
  String get permissionBypassSlowmode => 'Ohita hidas tila';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ohita kanavakohtaiset viestien lähetysrajoitukset.';

  @override
  String get permissionTimeOutMembers => 'Anna jäsenille jäähy';

  @override
  String get permissionTimeOutMembersDescription =>
      'Estä jäseniä lähettämästä viestejä, reagoimasta ja liittymästä äänikanaville määräajaksi.';

  @override
  String get permissionViewChannel => 'Näytä kanava';

  @override
  String get permissionViewChannelMembers => 'Näytä kanavan jäsenet';

  @override
  String get permissionViewChannelMembersDescription =>
      'Näytä tämän yhteisön kanavien jäsenluettelo.';

  @override
  String get permissionConnect => 'Yhdistä';

  @override
  String get permissionSpeak => 'Puhu';

  @override
  String get permissionStreamVideo => 'Striimaa videota';

  @override
  String get permissionUseVoiceActivity => 'Käytä puheentunnistusta';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Ilman tätä käyttöoikeutta on käytettävä paina ja puhu -toimintoa.';

  @override
  String get permissionPrioritySpeaker => 'Prioriteettipuhuja';

  @override
  String get permissionMuteMembers => 'Mykistä jäseniä';

  @override
  String get permissionDeafenMembers => 'Mykistä jäsenten äänet';

  @override
  String get permissionMoveMembers => 'Siirrä jäseniä';

  @override
  String get permissionMoveMembersDescription =>
      'Vedä jäseniä kanavien välillä, joihin heillä on pääsy.';

  @override
  String get permissionSetVoiceRegion => 'Määritä puhealue';

  @override
  String get permissionManageThreads => 'Hallitse ketjuja';

  @override
  String get permissionManageThreadsDescription =>
      'Nimeä uudelleen, arkistoi, lukitse ja poista ketjuja, aseta niiden hidastila ja näe yksityiset ketjut.';

  @override
  String get permissionCreatePublicThreads => 'Luo julkisia ketjuja';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Aloita ketjuja, jotka näkyvät kaikille, jotka voivat nähdä kanavan.';

  @override
  String get permissionCreatePrivateThreads => 'Luo yksityisiä ketjuja';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Aloita ketjuja, joihin pääsee vain kutsulla.';

  @override
  String get permissionSendMessagesInThreads => 'Lähetä viestejä ketjuissa';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Lähetä viestejä ketjuihin ja foorumijulkaisuihin.';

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
  String get threadErrorArchived => 'Tämä ketju on arkistoitu.';

  @override
  String get threadErrorLocked =>
      'Tämä ketju on lukittu. Vain moderaattorit voivat kirjoittaa siihen tai avata sen uudelleen.';

  @override
  String get threadErrorAlreadyCreated =>
      'Tälle viestille on jo olemassa ketju.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Tämä yhteisö on saavuttanut aktiivisten ketjujen enimmäismäärän.';

  @override
  String get threadErrorMaxMembers => 'Tämä ketju on saavuttanut jäsenrajansa.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Tässä foorumissa voi olla vain yksi kiinnitetty julkaisu.';

  @override
  String get threadErrorMaxForumTags =>
      'Foorumissa voi olla enintään 20 tunnistetta.';

  @override
  String get threadErrorTagNamesUnique =>
      'Tunnisteiden nimien on oltava yksilöllisiä.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Lisää tunniste, jota kaikki voivat käyttää, ennen kuin vaadit tunnisteita.';

  @override
  String get threadErrorTagRequired =>
      'Valitse vähintään yksi tunniste tälle julkaisulle.';

  @override
  String get threadErrorUnknownTag =>
      'Yksi valituista tunnisteista ei ole enää olemassa.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Nämä ilmoitusasetukset eivät kelpaa ketjulle.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Julkaisuja indeksoidaan vielä. Yritä hetken kuluttua uudelleen.';

  @override
  String get threadErrorInvalidChannelType =>
      'Tämä toiminto ei ole käytettävissä tällä kanavalla.';

  @override
  String get threadCreate => 'Luo ketju';

  @override
  String get threadName => 'Ketjun nimi';

  @override
  String get threadNameRequired => 'Anna ketjulle nimi.';

  @override
  String get threadNewThreadPlaceholder => 'Uusi ketju';

  @override
  String get threadPrivate => 'Yksityinen ketju';

  @override
  String get threadPrivateDescription =>
      'Vain kutsumasi henkilöt ja moderaattorit näkevät tämän ketjun.';

  @override
  String get threadStarterMessage => 'Viesti';

  @override
  String get threadStarterMessagePlaceholder =>
      'Aloita keskustelu kirjoittamalla viesti!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Voit aloittaa uuden ketjun $seconds sekunnin kuluttua.',
      one: 'Voit aloittaa uuden ketjun 1 sekunnin kuluttua.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Ketjun aloittaminen epäonnistui: $detail';
  }

  @override
  String get threadBrowserTitle => 'Ketjut';

  @override
  String get threadBrowserActive => 'Aktiiviset';

  @override
  String get threadBrowserArchived => 'Suljetut';

  @override
  String get threadBrowserJoined => 'Liitytyt ketjut';

  @override
  String get threadBrowserOtherActive => 'Muut aktiiviset ketjut';

  @override
  String get threadBrowserPublic => 'Julkiset ketjut';

  @override
  String get threadBrowserPrivate => 'Yksityiset ketjut';

  @override
  String get threadBrowserEmpty =>
      'Ketjuja ei ole. Pysy keskustelun aiheessa ketjun avulla. Ketju on väliaikainen tekstikanava.';

  @override
  String get threadBrowserArchivedEmpty => 'Suljettuja ketjuja ei ole.';

  @override
  String get threadBrowserLoadMore => 'Lataa lisää';

  @override
  String get threadBrowserSearch => 'Etsi ketjuja';

  @override
  String get threadBrowserSearchEmpty => 'Ei vastaavia ketjuja';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Kokeile toista nimeä tai tarkista toinen välilehti.';

  @override
  String get threadBrowserSearchFailed =>
      'Ketjujen haku epäonnistui. Yritä myöhemmin uudelleen.';

  @override
  String get threadBrowserSearchIndexing =>
      'Hakua valmistellaan tälle yhteisölle. Yritetään pian uudelleen...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viestiä',
      one: '1 viesti',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Joitakin mainittuja rooleja ei lisätty tähän ketjuun.';

  @override
  String get threadMembers => 'Ketjun jäsenet';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäsentä',
      one: '1 jäsen',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Kukaan ei ole vielä liittynyt tähän ketjuun.';

  @override
  String threadRemoveMember(String name) {
    return 'Poista käyttäjä $name ketjusta';
  }

  @override
  String get threadJoin => 'Liity ketjuun';

  @override
  String get threadLeave => 'Poistu ketjusta';

  @override
  String get threadJoinNotice =>
      'Liity tähän ketjuun, niin voit seurata sitä kanavaluettelossasi ja saat siitä ilmoituksia.';

  @override
  String get threadArchivedNotice =>
      'Tämä ketju on suljettu. Viestin lähettäminen avaa sen uudelleen.';

  @override
  String get threadLockedNotice =>
      'Tämä ketju on lukittu. Vain moderaattorit voivat lähettää viestejä.';

  @override
  String get threadArchive => 'Sulje ketju';

  @override
  String get threadUnarchive => 'Avaa ketju uudelleen';

  @override
  String get threadLock => 'Lukitse ketju';

  @override
  String get threadUnlock => 'Poista ketjun lukitus';

  @override
  String get threadDelete => 'Poista ketju';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Haluatko varmasti poistaa ketjun $threadName? Tätä ei voi kumota.';
  }

  @override
  String get threadDeleted => 'Ketju poistettu';

  @override
  String get threadMarkAsRead => 'Merkitse luetuksi';

  @override
  String get threadMute => 'Mykistä ketju';

  @override
  String get threadUnmute => 'Poista ketjun mykistys';

  @override
  String get threadMuted => 'Ketju mykistetty';

  @override
  String get threadUnmuted => 'Ketjun mykistys poistettu';

  @override
  String get threadNotificationSettings => 'Ilmoitusasetukset';

  @override
  String get threadNotificationParentDefault => 'Käytä kanavan oletusasetusta';

  @override
  String get threadCopyLink => 'Kopioi linkki';

  @override
  String get threadCopyId => 'Kopioi ketjun tunnus';

  @override
  String get threadMoreOptions => 'Lisää vaihtoehtoja';

  @override
  String get threadSettings => 'Ketjun asetukset';

  @override
  String get threadSettingsSaved => 'Ketjun asetukset tallennettu';

  @override
  String get threadAutoArchive => 'Piilota toimettomuuden jälkeen';

  @override
  String get threadAutoArchiveDescription =>
      'Ketju lakkaa näkymästä kanavaluettelossa, kun se on ollut näin kauan epäaktiivinen.';

  @override
  String get threadDefaultAutoArchive =>
      'Piilota oletuksena toimettomuuden jälkeen';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Uudet ketjut lakkaavat näkymästä kanavaluettelossa, kun ne ovat olleet näin kauan epäaktiivisia.';

  @override
  String get threadDefaultSlowmode => 'Ketjujen oletushidastila';

  @override
  String get threadAutoArchiveOneHour => '1 tunti';

  @override
  String get threadAutoArchiveOneDay => '24 tuntia';

  @override
  String get threadAutoArchiveThreeDays => '3 päivää';

  @override
  String get threadAutoArchiveOneWeek => '1 viikko';

  @override
  String get threadInvitable => 'Salli kenen tahansa kutsua';

  @override
  String get threadInvitableDescription =>
      'Tämän yksityisen ketjun jäsenet voivat lisätä muita henkilöitä.';

  @override
  String threadStartedBy(String name) {
    return 'Aloittaja: $name';
  }

  @override
  String get threadStarterDeleted => 'Alkuperäinen viesti poistettu.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username aloitti ketjun: $threadLink. Katso $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'kaikki ketjut';

  @override
  String get systemThreadCreatedThreadFallback => 'ketju';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username aloitti ketjun.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Ei mukautettuja emojeja vielä.';

  @override
  String get guildSettingsStickersEmpty => 'Ei mukautettuja tarroja vielä.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Jäsenen vahvistus';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Valitse, mitä jäsenillä on oltava, ennen kuin he voivat julkaista tai lähettää yksityisviestejä yhteisön jäsenille.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Jäsenet, joilla on rooli, voivat ohittaa nämä tarkistukset. Julkisissa tiloissa suosittelemme ottamaan vahvistuksen käyttöön.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Osioon ”Tutustu” listatuilta yhteisöiltä vaaditaan vähintään sähköpostin vahvistus. Et voi valita vaihtoehtoa ”Ei mitään”, kun yhteisösi on listattu osioon ”Tutustu”.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Aikuisille tarkoitettu sisältö ja sisältövaroitukset';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Määritä kyseenalaisen sisällön merkinnät ja valinnaiset sisältövaroitukset jäsenille.';

  @override
  String get guildSettingsModerationMatureToggle =>
      'Aikuisille tarkoitettu sisältö';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Merkitse tämä yhteisö kyseenalaista sisältöä sisältäväksi.';

  @override
  String get guildSettingsVerificationNone => 'Ei mitään';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Vahvistusta ei tarvita.';

  @override
  String get guildSettingsVerificationLow => 'Matala';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Edellyttää vahvistettua sähköpostiosoitetta.';

  @override
  String get guildSettingsVerificationMedium => 'Keskitaso';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Vaatii vahvistetun sähköpostiosoitteen ja vähintään 5 minuuttia vanhan tilin.';

  @override
  String get guildSettingsVerificationHigh => 'Korkea';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Edellyttää kaiken saman kuin keskitaso ja lisäksi vähintään 10 minuutin jäsenyyttä yhteisössä.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Seuraa moderaattorien toimia yhteisössä.';

  @override
  String get guildSettingsAuditLogEmpty => 'Ei vielä lokeja';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Tässä näkyvät moderointitoimet ja yhteisön muutokset.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Kaikki käyttäjät';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Kaikki toiminnot';

  @override
  String get guildSettingsAuditLogNoReason => 'Syyä ei annettu.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Tuntematon käyttäjä';

  @override
  String get guildSettingsAuditLogReason => 'Syy';

  @override
  String get guildSettingsAuditLogSomeone => 'joku';

  @override
  String get guildSettingsAuditLogSomething => 'jotain';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'tuntematon entiteetti';

  @override
  String get guildSettingsAuditLogNothing => 'ei mitään';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Tuntematon kohde';

  @override
  String get auditLogActionGuildUpdate => 'Yhteisö päivitetty';

  @override
  String get auditLogActionChannelCreate => 'Kanava luotu';

  @override
  String get auditLogActionChannelUpdate => 'Kanava päivitetty';

  @override
  String get auditLogActionChannelDelete => 'Kanava poistettu';

  @override
  String get auditLogActionThreadCreate => 'Ketju luotu';

  @override
  String get auditLogActionThreadUpdate => 'Ketju päivitetty';

  @override
  String get auditLogActionThreadDelete => 'Ketju poistettu';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanavan ylikirjoitus lisätty';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanavan ylikirjoitus päivitetty';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanavan ylikirjoitus poistettu';

  @override
  String get auditLogActionMemberKick => 'Jäsen poistettu yhteisöstä';

  @override
  String get auditLogActionMemberPrune => 'Jäseniä poistettu';

  @override
  String get auditLogActionMemberBanAdd => 'Jäsenelle annettu porttikielto';

  @override
  String get auditLogActionMemberBanRemove => 'Jäsenen porttikielto poistettu';

  @override
  String get auditLogActionMemberUpdate => 'Jäsenen tiedot päivitetty';

  @override
  String get auditLogActionMemberRoleUpdate => 'Jäsenen roolit päivitetty';

  @override
  String get auditLogActionMemberMove => 'Jäsen siirretty';

  @override
  String get auditLogActionMemberDisconnect => 'Jäsenen yhteys katkaistu';

  @override
  String get auditLogActionBotAdd => 'Botti lisätty';

  @override
  String get auditLogActionRoleCreate => 'Rooli luotu';

  @override
  String get auditLogActionRoleUpdate => 'Rooli päivitetty';

  @override
  String get auditLogActionRoleDelete => 'Rooli poistettu';

  @override
  String get auditLogActionInviteCreate => 'Kutsu luotu';

  @override
  String get auditLogActionInviteUpdate => 'Kutsu päivitetty';

  @override
  String get auditLogActionInviteDelete => 'Kutsu poistettu';

  @override
  String get auditLogActionWebhookCreate => 'Webhook luotu';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook päivitetty';

  @override
  String get auditLogActionWebhookDelete => 'Webhook poistettu';

  @override
  String get auditLogActionEmojiCreate => 'Emoji luotu';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji päivitetty';

  @override
  String get auditLogActionEmojiDelete => 'Emoji poistettu';

  @override
  String get auditLogActionStickerCreate => 'Tarra luotu';

  @override
  String get auditLogActionStickerUpdate => 'Tarra päivitetty';

  @override
  String get auditLogActionStickerDelete => 'Tarra poistettu';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Viesti poistettu';

  @override
  String get auditLogActionMessageBulkDelete => 'Viestit poistettu';

  @override
  String get auditLogActionMessagePin => 'Viesti kiinnitetty';

  @override
  String get auditLogActionMessageUnpin => 'Viestin kiinnitys poistettu';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor päivitti yhteisön asetuksia.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor loi kanavan $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor päivitti kanavaa $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor poisti kanavan $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor aloitti ketjun $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor päivitti ketjun $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor poisti ketjun $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor lisäsi kanavan käyttöoikeuksia kohteelle $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor lisäsi kanavan käyttöoikeuksia kohteelle $target kanavassa $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor päivitti kanavan käyttöoikeuksia kohteelle $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor päivitti kanavan käyttöoikeuksia kohteelle $target kanavassa $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor poisti kanavan käyttöoikeuksia kohteelta $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor poisti kanavan käyttöoikeuksia kohteelta $target kanavassa $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor potkaisi jäsenen $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor bannasi jäsenen $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor poisti jäsenen $target bannin.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor päivitti jäsentä $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor päivitti jäsenen $target rooleja.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor poisti passiivisia jäseniä.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor poisti jäseniä, jotka ovat olleet passiivisia $days päivää.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor siirsi jäsenen $target toiseen äänikanavaan.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor siirsi jäsenen $target kanavaan $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor irrotti jäsenen $target äänestä.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor lisäsi botin $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor loi roolin $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor päivitti roolia $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor poisti roolin $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor loi kutsun $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor loi kutsun $target kanavalle $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor päivitti kutsua $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor päivitti kutsua $target kanavalle $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor poisti kutsun $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor poisti kutsun $target kanavalle $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor loi webhookin $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor päivitti webhookia $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor poisti webhookin $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor lisäsi emojin $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor päivitti emojin $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor poisti emojin $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor lisäsi tarran $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor päivitti tarran $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor poisti tarran $target.';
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
    return '$actor poisti viestin.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor poisti viestin kanavalta $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor poisti useita viestejä.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor poisti $count viestiä.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor poisti useita viestejä kanavalta $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor poisti $count viestiä kanavalta $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor kiinnitti viestin.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor kiinnitti viestin kanavalle $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor poisti viestin kiinnityksen.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor poisti viestin kiinnityksen kanavalta $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor suoritti tarkastustoiminnon kohteelle $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Päivitettiin $field kohteesta $oldValue kohteeksi $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Asetettiin $field arvoon $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Tyhjennettiin $field (oli $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Päivitettiin $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Yhteisön nimi muutettiin muotoon $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Yhteisön kuvake päivitettiin.';

  @override
  String get auditLogChangePausedInvites => 'Keskeytti kutsut.';

  @override
  String get auditLogChangeResumedInvites => 'Otti kutsut uudelleen käyttöön.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Otti erillisen bannerin käyttöön.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Poisti erillisen bannerin käytöstä.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Salli joustavat tekstikanavien nimet.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Lopetti joustavien tekstikanavien nimien sallimisen.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Piilotti yhteisön omistajan kruunun.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Lopetti yhteisön omistajan kruunun piilottamisen.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Salli muiden kloonata tämän yhteisön emojeja.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Lopetti tämän yhteisön emojien kloonaamisen sallimisen.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Salli muiden kloonata tämän yhteisön tarroja.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Lopetti tämän yhteisön tarrojen kloonaamisen sallimisen.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Kanavan nimi muutettiin muotoon $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Aihe tyhjennettiin.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Aiheen muutos: $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Sallittu arkaluontoinen sisältö.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Arkaluontoinen sisältö estetty.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Nimimerkki asetettu: $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Nimimerkki $nickname poistettu.';
  }

  @override
  String get auditLogChangeMutedMember => 'Jäsen mykistetty.';

  @override
  String get auditLogChangeUnmutedMember => 'Jäsenen mykistys poistettu.';

  @override
  String get auditLogChangeDeafenedMember => 'Jäsenen kuulo estetty.';

  @override
  String get auditLogChangeUndeafenedMember => 'Jäsenen kuulon esto poistettu.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Lisätty roolit: $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Poistettu roolit: $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Roolin kuvakkeeksi asetettiin $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Muutettiin roolin kuvake muodosta $oldEmoji muotoon $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Poistettu roolin kuvake';

  @override
  String get auditLogChangeRoleIconSet => 'Asetettu mukautettu roolikuvake';

  @override
  String get auditLogChangeRoleIconChanged => 'Muutettu mukautettu roolikuvake';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Poistettu mukautettu roolikuvake';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanava: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Viesti: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Kutsunut: $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poistettu $count viestiä.',
      one: 'Poistettu $count viesti.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poistettu $count jäsentä.',
      one: 'Poistettu $count jäsen.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Tämä kutsu ei vanhene koskaan.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Myöntää väliaikaisen jäsenyyden.';

  @override
  String get auditLogOptionPermanentMembership => 'Myöntää pysyvän jäsenyyden.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Tarkastele ja hallinnoi kaikkia yhteisöösi määritettyjä webhookeja.';

  @override
  String get guildSettingsWebhooksEmpty => 'Ei webhookeja';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Tässä yhteisössä ei ole vielä webhookeja. Luo sellainen osoitteessa $channelSettingsPath.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Tarvitset \"$permission\"-oikeuden yhteisön webhookien katseluun ja muokkaamiseen.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Webhookien lataus epäonnistui';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Webhookien lataamisessa tapahtui virhe. Yritä uudelleen.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhookit päivitetty';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Webhookien päivitys epäonnistui';

  @override
  String get guildSettingsUnknownChannel => 'Tuntematon kanava';

  @override
  String get guildSettingsCopiedUrl => 'URL kopioitu leikepöydälle';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Listaa yhteisösi osioon ”Tutustu”, jotta muut voivat löytää sen ja liittyä siihen.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Liian vähän jäseniä';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäsentä',
      one: '$count jäsen',
    );
    return 'Yhteisössäsi on oltava vähintään $_temp0, ennen kuin se voidaan listata osioon ”Tutustu”.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Tila:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Odottaa';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Hyväksytty';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Hylätty';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Poistettu';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Syy: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Yhteisösi on listattu osioon ”Tutustu”. Voit päivittää listauksesi tietoja alla tai poistaa listauksen.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Hakemuksesi odottaa tarkistusta. Voit edelleen päivittää listauksesi tietoja tai peruuttaa hakemuksen.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategoria';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Valitse kategoria, joka kuvaa yhteisöäsi parhaiten. Voit muuttaa tätä milloin tahansa.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Ensisijainen kieli';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Kieli, jota suurin osa yhteisöstäsi puhuu. Sillä suodatetaan tuloksia osiossa ”Tutustu”.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Kuvaus';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Kuvaile, mistä yhteisössäsi on kyse';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Kuvaus tarvitaan.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Kuvaus on oltava vähintään $minLength merkkiä pitkä.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Kuvaus saa olla enintään $maxLength merkkiä pitkä.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Mukautetut tunnisteet';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Enintään $maxTags tunnistetta auttaa ihmisiä löytämään yhteisösi. Ne näkyvät, kun ihmiset hakevat osiosta ”Tutustu”.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Lisää tunniste ja paina Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Lisää';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Poista tunniste $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tunnisteen lisääminen epäonnistui';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tunnisteen on oltava 2–$maxLength merkkiä pitkä ja koostuttava kirjaimista ja numeroista.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Voit lisätä enintään $maxTags tunnistetta.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Käytä';

  @override
  String get guildSettingsDiscoverySave => 'Tallenna';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Peru hakemus';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Hakemus osioon ”Tutustu” lähetetty';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Listaus osiossa ”Tutustu” päivitetty';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Hakemus osioon ”Tutustu” peruutettu';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Hakemuksen peruminen epäonnistui';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Yritä hetken kuluttua uudelleen.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Hae käyttäjänimellä tai tunnuksella';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count jäsentä';
  }

  @override
  String get guildMembersRecentTitle => 'Uudet jäsenet';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Näytetään $displayedCount/$totalCount jäsentä';
  }

  @override
  String get guildMembersSort => 'Lajittele';

  @override
  String get guildSettingsMembersSortNewest => 'Uusimmat ensin';

  @override
  String get guildMembersSortOldest => 'Vanhimmat ensin';

  @override
  String get guildMembersColumnName => 'Nimi';

  @override
  String get guildMembersColumnMemberSince => 'Jäsenenä alkaen';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Liittynyt palveluun $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Liittymistapa';

  @override
  String get guildMembersColumnRoles => 'Roolit';

  @override
  String get guildMembersFilterMemberSince =>
      'Suodata jäsenyyden alkamisajan mukaan';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Suodata tilin luontipäivän mukaan';

  @override
  String get guildMembersFilterJoinMethod => 'Suodata liittymistavan mukaan';

  @override
  String get guildMembersFilterRoles => 'Suodata roolien mukaan';

  @override
  String get guildMembersFilterAll => 'Kaikki';

  @override
  String get guildMembersFilterPast1Hour => 'Viime tunti';

  @override
  String get guildMembersFilterPast24Hours => 'Viimeiset 24 tuntia';

  @override
  String get guildMembersFilterPast7Days => 'Viimeiset 7 päivää';

  @override
  String get guildMembersFilterPast2Weeks => 'Viimeiset 2 viikkoa';

  @override
  String get guildMembersFilterPast3Weeks => 'Viimeiset 3 viikkoa';

  @override
  String get guildMembersFilterPast4Weeks => 'Viimeiset 4 viikkoa';

  @override
  String get guildMembersFilterPast3Months => 'Viimeiset 3 kuukautta';

  @override
  String get guildMembersFilterCustomRange => 'Mukautettu aikaväli...';

  @override
  String get guildMembersDateRangeTitle => 'Mukautettu ajanjakso';

  @override
  String get guildMembersDateAfter => 'Päivämäärän jälkeen';

  @override
  String get guildMembersDateBefore => 'Ennen päivämäärää';

  @override
  String get guildMembersClearAll => 'Tyhjennä kaikki';

  @override
  String get guildMembersRowsPerPage => 'Rivejä sivulla';

  @override
  String get guildMembersEmptySearch => 'Kukaan ei vastaa hakua.';

  @override
  String get guildMembersLoadError =>
      'Jäsenten latauksessa tapahtui virhe. Yritä uudelleen myöhemmin.';

  @override
  String get guildMembersIndexing => 'Jäseniä indeksoidaan…';

  @override
  String get guildMembersJoinSourceCreator => 'Yhteisön luoja';

  @override
  String get guildMembersJoinSourceInvite => 'Kutsu';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Kutsu ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Kutsunut $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Mukautettu URL-osoite';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bottikutsu';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Alustan ylläpitäjä';

  @override
  String get guildMembersJoinSourceDiscovery => 'Tutustu';

  @override
  String get guildMembersJoinMethodUnknown => 'Tuntematon';

  @override
  String get guildMembersCommunityOwner => 'Yhteisön omistaja';

  @override
  String get guildMembersViewAllRoles => 'Näytä kaikki roolit';

  @override
  String get guildMembersJoinedJustNow => 'Juuri nyt';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuuttia sitten',
      one: '1 minuutti sitten',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuntia sitten',
      one: '1 tunti sitten',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Jäsenet';

  @override
  String get guildSettingsInvitesTitle => 'Kutsut';

  @override
  String get guildSettingsInvitesDescription =>
      'Näytä kaikki tämän yhteisön kutsut. Jos haluat luoda uuden kutsun, siirry kanavalle ja käytä kutsupainiketta.';

  @override
  String get guildSettingsInvitesEmpty => 'Ei kutsulinkkejä';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Tällä yhteisöllä ei ole vielä kutsulinkkejä. Mene kanavalle ja luo kutsu, jotta voit kutsua ihmisiä.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Kutsujen lataus epäonnistui';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Kutsujen lataamisessa tapahtui virhe. Yritä uudelleen.';

  @override
  String get guildSettingsInvitesTryAgain => 'Yritä uudelleen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Näytä luontipäivämäärä vanhentumispäivämäärän sijaan';

  @override
  String get guildSettingsInvitesPauseInvites => 'Keskeytä kutsut';

  @override
  String get guildSettingsInvitesEnableInvites => 'Ota kutsut käyttöön';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Keskeytä tämän yhteisön kutsut';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Ota kutsut käyttöön tässä yhteisössä';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Keskeytetäänkö kutsut? Uudet käyttäjät eivät voi liittyä kutsulinkkien kautta, ennen kuin otat ne uudelleen käyttöön. Nykyisiin jäseniin tämä ei vaikuta.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Otetaanko kutsut käyttöön? Käyttäjät voivat taas liittyä tähän yhteisöön kutsulinkkien kautta.';

  @override
  String get guildSettingsInvitesPause => 'Keskeytä';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Kutsut tähän yhteisöön on keskeytetty.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Kutsut on keskeytetty, koska $productName havaitsi mahdollisen hyökkäyksen. Uudet käyttäjät eivät voi liittyä juuri nyt.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Kutsuja:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanava:';

  @override
  String get guildSettingsInvitesLabelCode => 'Koodi:';

  @override
  String get guildSettingsInvitesLabelUses => 'Käyttökerrat:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Luotu:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Vanhenee:';

  @override
  String get guildSettingsInvitesUnknown => 'Tuntematon';

  @override
  String get guildSettingsInvitesNoCategory => 'Ei kategoriaa';

  @override
  String get guildSettingsInvitesExpired => 'Vanhentunut';

  @override
  String get guildSettingsInvitesNever => 'Ei koskaan';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopioi kutsulinkki';

  @override
  String get guildSettingsInvitesRevoke => 'Mitätöi kutsu';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Kutsua ei voitu peruuttaa';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Linkki saattaa edelleen toimia. Yritä uudelleen hetken kuluttua.';

  @override
  String get guildSettingsBansDescription =>
      'Näytä ja hallinnoi porttikiellettyjä käyttäjiä.';

  @override
  String get guildSettingsBansSearchHint => 'Hae porttikieltoja';

  @override
  String get guildSettingsBansEmpty => 'Ei estettyjä käyttäjiä.';

  @override
  String get guildSettingsBanExpiresLabel => 'Vanhenee';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Hakua vastaavia porttikieltoja ei löytynyt.';

  @override
  String get guildSettingsBanDetailsTitle => 'Porttikiellon tiedot';

  @override
  String get guildSettingsBanViewDetails => 'Näytä tiedot';

  @override
  String get guildSettingsBannedOn => 'Porttikielto annettu';

  @override
  String get guildSettingsBannedBy => 'Porttikiellon antaja';

  @override
  String get guildSettingsRevokeBanTitle => 'Kumoa porttikielto';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Haluatko varmasti peruuttaa eston käyttäjältä $displayName? Hän voi liittyä takaisin yhteisöön.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Eston peruutus käyttäjältä $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Yhteisön asetukset';

  @override
  String get guildSettingsDeleteCommunity => 'Poista yhteisö';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Haluatko varmasti poistaa tämän yhteisön? Tätä toimintoa ei voi kumota. Kaikki kanavat, viestit ja asetukset poistetaan pysyvästi.';

  @override
  String get guildSettingsCommunityDeleted => 'Yhteisö poistettu';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Yhteisön poistaminen epäonnistui';

  @override
  String get guildSettingsCategoryExpressions => 'Ilmaisut';

  @override
  String get guildSettingsCategoryCommunity => 'Yhteisö';

  @override
  String get guildSettingsCategoryIntegrations => 'Integraatiot';

  @override
  String get guildSettingsCategoryPeople => 'Ihmiset';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Brändi';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Päivitä kuvake, nimi, banneri ja kutsutausta';

  @override
  String get guildSettingsOverviewBannerUpload => 'Lataa banneri';

  @override
  String get guildSettingsOverviewIdleTitle => 'Toimettomuusasetukset';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Määritä AFK-kanava ja aikakatkaisu';

  @override
  String get guildSettingsOverviewSystemTitle =>
      'Järjestelmä- ja tervetuloviestit';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Valitse järjestelmä- ja tervetuloviestien kohde';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Oletusilmoitukset';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Yli 250 hengen yhteisöissä ilmoitusasetukseksi pakotetaan \"vain maininnat\". Alkuperäinen asetuksesi säilytetään ja palautetaan, jos yhteisön jäsenmäärä laskee alle 250:n.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Salli joustavat tekstikanavien nimet';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Piilota yhteisön omistajan kruunu';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Irrotettu banneri';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Näyttää bannerin omassa osiossaan yhteisön otsikon alapuolella.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Lataa kuvake';

  @override
  String get guildSettingsOverviewRemoveImage => 'Poista';

  @override
  String get guildSettingsOverviewSplashTitle => 'Kutsun taustakuva';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Chatin upotuksen tausta';

  @override
  String get guildSettingsOverviewUploadBackground => 'Lataa taustakuva';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Ei yhteisöbanneria';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Ei kutsun taustakuvaa';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Esikatselu';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Katso, miltä kutsusi näyttää vierailijoille.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Tekstikanavien nimet';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Yhteisön omistajan kruunu';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Määritä, näytetäänkö kruunikuvake yhteisön omistajan vieressä';

  @override
  String get guildSettingsSplashCardAlignment => 'Kortin tasaus';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Keskitetty';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Vasen';

  @override
  String get guildSettingsSplashAlignmentRight => 'Oikea';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Näkyy vain leveillä näytöillä.';

  @override
  String get permissionReadMessageHistory => 'Lue viestihistoriaa';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Muuta, mitä käyttäjät ilman \"$permission\" voivat nähdä';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Käytä erillistä modaalia viestihistorian raja-arvon asettamiseen jäsenille, joilla ei ole $permission-oikeutta.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Avaa viestihistorian raja-asetukset';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Viestihistorian raja';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Ota viestihistorian kynnysarvo käyttöön';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Kynnyspäivämäärä';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Jäsenet, joilla ei ole viestihistorian lukuoikeutta, voivat tarkastella tämän päivämäärän jälkeen lähetettyjä viestejä.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Viestihistorian raja päivitetty';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Salli isot kirjaimet ja välilyönnit tekstikanavien nimissä. Jos asetus on pois päältä, nimet rajoitetaan pieniin kirjaimiin ja niissä sallitaan vain väliviivat ja alaviivat.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Piilottaa kruunikuvakkeen yhteisön omistajan vierestä kaikissa näkymissä.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animoituja kuvakkeita varten tarvitaan Animoitu kuvake -yhteisöominaisuus.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animoituja bannereita varten tarvitaan Animoitu banneri -yhteisöominaisuus.';

  @override
  String get guildSettingsAfkChannel => 'Poissaolokanava';

  @override
  String get guildSettingsAfkChannelHint =>
      'Siirrä jäsenet tähän kanavaan, kun he ovat AFK-tilassa.';

  @override
  String get guildSettingsNoAfkChannel => 'Ei poissaolokanavaa';

  @override
  String get guildSettingsAfkTimeout => 'Poissaolon aikakatkaisu';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuutti';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minuuttia';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minuuttia';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minuuttia';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 tunti';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekuntia';
  }

  @override
  String get guildSettingsSystemChannel => 'Kohdekanava';

  @override
  String get guildSettingsSystemChannelHint =>
      'Tervetuloa- ja järjestelmäviestit ilmestyvät tänne.';

  @override
  String get guildSettingsNoSystemChannel => 'Ei järjestelmäkanavaa';

  @override
  String get guildSettingsHideJoinMessages => 'Piilota liittymisviestit';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Piilottaa liittyviin liittyvät viestit kohdekanavalla.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Oletusarvoiset ilmoitusasetukset';

  @override
  String get guildSettingsNotificationsAll => 'Kaikki viestit';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Ilmoita kaikista viesteistä';

  @override
  String get guildSettingsNotificationsMentions => 'Vain maininnat';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Ilmoita vain maininnoista';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Enintään 10 Mt. Vähintään: 960×540 pikseliä (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Enintään 10 Mt. Vähintään: 960×540 pikseliä (16:9). Näytetään kutsulinkeissä chatissa.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Sisällön suodatus';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Tarkista viestit automaattisesti sopimattoman sisällön varalta kanavilla, joita ei ole merkitty aikuisille tarkoitetuksi sisällöksi.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Osioon ”Tutustu” listattujen yhteisöjen on tarkistettava kaikkien jäsenten viestit. Et voi muuttaa tätä asetusta, kun yhteisösi on listattu osioon ”Tutustu”.';

  @override
  String get guildSettingsContentFilterOff => 'Pois päältä';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Anna yhteisön valvoa itse itseään';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Suodata jäsenet, joilla ei ole roolia';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Suositellaan useimmille yhteisöille';

  @override
  String get guildSettingsContentFilterAll => 'Suodata kaikki';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Paras suoja perheystävällisille tiloille';

  @override
  String get guildSettingsContentWarningToggle => 'Näytä sisältövaroitus';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Kytkee suostumuskehotteen ennen minkään kanavan avaamista.';

  @override
  String get guildSettingsContentWarningText => 'Mukautettu varoitusteksti';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Sisältää arkaluonteista sisältöä.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-vaatimus';

  @override
  String get guildSettingsModeration2faDescription =>
      'Vaadi kaksivaiheinen todennus moderaattoreilta ennen kuin he voivat estää, poistaa, aikakatkaista tai poistaa viestejä.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Vaadi 2FA moderointitoimiin';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Ota kaksivaiheinen todennus käyttöön tililläsi muuttaaksesi tätä asetusta';

  @override
  String get guildSettingsEmojiSearchHint => 'Hae emojeita';

  @override
  String get guildSettingsEmojiUploadTitle => 'Lataa emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emojipaikat';

  @override
  String get guildSettingsEmojiDropZone =>
      'Vedä ja pudota emojitiedostot tähän';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emojien lataus epäonnistui. Yritä uudelleen myöhemmin.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Hakua vastaavia emojeita ei löytynyt.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Olet saavuttanut emojien enimmäismäärän. Poista joitakin olemassa olevia emojeita tehdäksesi tilaa.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Emojien nimissä on oltava vähintään 2 merkkiä, ja niissä voi käyttää kirjaimia, numeroita ja alaviivoja. Emojien koon on oltava alle $maxSize. Staattiset kuvat skaalataan automaattisesti kokoon 128x128 pikseliä ja pakataan. Animoitujen emojien ja SVG-kuvien on mahduttava kokorajaan sellaisenaan.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Joitakin emojeita ei voitu lisätä';

  @override
  String get guildSettingsEmojiRenameTitle => 'Nimeä emoji uudelleen';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 merkkiä, kirjaimia, numeroita, alaviivoja.';

  @override
  String get guildSettingsEmojiColumnName => 'Nimi';

  @override
  String get guildSettingsEmojiColumnUploader => 'Lataaja';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Poista emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Poistetaanko :$name:? Tätä ei voi peruuttaa.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Poista tämä emoji tallennustilasta ja CDN:stä';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Emojin nimen on oltava vähintään 2 merkkiä pitkä';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Emojin nimen pituus saa olla enintään 32 merkkiä';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Virheellinen emojin nimi';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Emojin uudelleennimeäminen epäonnistui';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Emojin poistaminen epäonnistui';

  @override
  String get guildSettingsCloneEmojiTitle => 'Salli muiden kloonata emojisi';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Kun tämä on käytössä, muiden yhteisöjen jäsenet voivat käyttää sovelluksen sisäistä yhden napsautuksen \"Kloonaa\"-pikakuvaketta mukautetuille emojeillesi. Tämä ei estä heitä tallentamasta kuvaa ja lataamasta sitä itse.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Salli muiden kloonata tarrojasi';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Kun tämä on käytössä, muiden yhteisöjen jäsenet voivat käyttää sovelluksen \"Kloonaa\"-pikakuvaketta mukautetuissa tarroissasi. Tämä ei estä heitä tallentamasta kuvaa ja lataamasta sitä itse.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Vain jäsenet, joilla on $permission-oikeus, voivat muuttaa tätä.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Emojien kloonausta ei voitu päivittää';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Tarrojen kloonausta ei voitu päivittää';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Ei-animaatioemoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animaatioemoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Hae tarroja';

  @override
  String get guildSettingsStickerSlotsTitle => 'Tarrapaikat';

  @override
  String get guildSettingsStickerUploadTitle => 'Lataa tarra';

  @override
  String get guildSettingsStickerDropZone =>
      'Vedä ja pudota tähän tarratiedosto (yksi kerrallaan)';

  @override
  String get guildSettingsStickerDensity => 'Tarrojen tiheys';

  @override
  String get guildSettingsStickerDensityCozy => 'Kotoisa';

  @override
  String get guildSettingsStickerDensityCompact => 'Tiivis';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Tarrojen lataus epäonnistui';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Tarrojen lataamisessa tapahtui virhe. Yritä uudelleen.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Hakua vastaavia tarroja ei löytynyt.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Olet saavuttanut tarrojen enimmäismäärän. Poista joitakin olemassa olevia tarroja tehdäksesi tilaa.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Tarrat tallennetaan kokoon 320x320 pikseliä, ja niiden koon on oltava alle $maxSize. Staattiset kuvat skaalataan ja pakataan automaattisesti. Animoitujen tarrojen ja SVG-kuvien on mahduttava kokorajaan sellaisenaan.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Lisää tarra';

  @override
  String get guildSettingsStickerEditTitle => 'Muokkaa tarraa';

  @override
  String get guildSettingsStickerNameLabel => 'Nimi';

  @override
  String get guildSettingsStickerNameHint => 'Mahtava tarrani';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Kuvaus';

  @override
  String get guildSettingsStickerDescriptionHint => 'Kuvaile tarraa';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tunnisteet ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Lisää tunniste';

  @override
  String get guildSettingsStickerTagAdd => 'Lisää';

  @override
  String get guildSettingsStickerNameRequired => 'Nimi on pakollinen';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Nimen on oltava vähintään 2 merkkiä pitkä';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Nimen on oltava enintään 30 merkkiä pitkä';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Kuvauksen on oltava enintään 500 merkkiä pitkä';

  @override
  String get guildSettingsStickerCreateFailedTitle => 'Tarraa ei voitu luoda';

  @override
  String get guildSettingsStickerDeleteTitle => 'Poista tarra';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Poistetaanko \"$name\"? Tätä ei voi peruuttaa.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Poista tämä tarra tallennustilasta ja CDN:stä';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Tämän tarran poistaminen epäonnistui';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Luo webhook avaamalla $channelSettingsPath. Voit edelleen muokata ja järjestää kaikki olemassa olevat webhookit täällä.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Porttikielletyt käyttäjät';

  @override
  String get guildSettingsInvitesTableInviter => 'Kutsuja';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanava';

  @override
  String get guildSettingsInvitesTableCode => 'Koodi';

  @override
  String get guildSettingsInvitesTableUses => 'Käyttökerrat';

  @override
  String get guildSettingsInvitesTableCreated => 'Luotu';

  @override
  String get guildSettingsInvitesTableExpires => 'Vanhenee';

  @override
  String get guildSettingsAuditLogFilterUser => 'Suodata käyttäjän mukaan';

  @override
  String get guildSettingsAuditLogFilterAction => 'Suodata toiminnon mukaan';

  @override
  String get createDm => 'Luo yksityisviesti';

  @override
  String get createGroupDm => 'Luo ryhmäkeskustelu';

  @override
  String get createDmNewMessage => 'Uusi viesti';

  @override
  String get createDmSelectFriends => 'Valitse kavereita';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Valitse kaverit, joille lähetät viestin.';

  @override
  String get createDmSearchFriends => 'Hae kavereita';

  @override
  String get createDmNoFriendsFound => 'Yhtään kaveria ei löytynyt';

  @override
  String get createDmNoFriendsYet => 'Sinulla ei ole vielä yhtään kaveria';

  @override
  String get createDmClaimToStartDms =>
      'Viimeistele tilisi rekisteröinti, jotta voit aloittaa yksityisviestit.';

  @override
  String get createDmVerifyToStartDms =>
      'Vahvista sähköpostiosoitteesi aloittaaksesi yksityisviestit.';

  @override
  String get createDmVerifyYourEmail => 'Vahvista sähköpostiosoitteesi';

  @override
  String get createDmNewGroup => 'Uusi ryhmä';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Luo uusi ryhmä käyttäjän $userName kanssa';
  }

  @override
  String get createDmConfirmNewGroup => 'Vahvista uusi ryhmä';

  @override
  String get createDmCreateNewGroup => 'Luo uusi ryhmä';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Poista $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Sinulla on jo ryhmä näiden käyttäjien kanssa. Haluatko varmasti luoda uuden? Sekin sopii!';

  @override
  String get createDmNoActivityYet => 'Ei vielä toimintaa';

  @override
  String get createDmSomeUsersCantBeAdded => 'Joitakin käyttäjiä ei voi lisätä';

  @override
  String get createDmCreateWithoutThem => 'Luo ilman heitä';

  @override
  String get createDmUnaddableIntro =>
      'Seuraavia henkilöitä ei voi lisätä tähän ryhmäkeskusteluun:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Luo ryhmäkeskustelu jäljellä olevien $count vastaanottajan kanssa ja ohita muut?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Ei jäljellä olevia vastaanottajia ryhmäkeskustelun luomiseen.';

  @override
  String get createDmUnaddableUserNotFound => 'Käyttäjää ei löydy';

  @override
  String get createDmUnaddableBlocked =>
      'Et voi lähettää viestiä tälle käyttäjälle';

  @override
  String get createDmUnaddableNotFriends => 'Ei kaveriluettelossasi';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Ei salli lisäämistä ryhmäkeskusteluihin';

  @override
  String get dmListMessagesTitle => 'Viestit';

  @override
  String get dmListDirectMessagesTitle => 'Yksityisviestit';

  @override
  String get dmListFriendsButton => 'Kaverit';

  @override
  String get keybindsSearchShortcuts => 'Hae pikanäppäimiä';

  @override
  String get keybindSectionDefaults => 'Oletusasetukset';

  @override
  String get keybindSectionMessages => 'Viestit';

  @override
  String get keybindSectionNavigation => 'Navigointi';

  @override
  String get keybindSectionDragAndDrop => 'Vedä ja pudota';

  @override
  String get keybindSectionChat => 'Keskustelu';

  @override
  String get keybindSectionVoiceAndVideo => 'Ääni ja video';

  @override
  String get keybindSectionMisc => 'Muut';

  @override
  String get keybindActionShowShortcutsList => 'Näytä pikanäppäinten luettelo';

  @override
  String get keybindActionCopyText => 'Kopioi teksti';

  @override
  String get keybindActionMarkUnread => 'Merkitse lukemattomaksi';

  @override
  String get keybindActionFocusTextarea => 'Kohdista tekstikenttä';

  @override
  String get keybindActionSwitchCommunities => 'Vaihda yhteisöjen välillä';

  @override
  String get keybindActionSwitchChannels => 'Vaihda kanavien välillä';

  @override
  String get keybindActionHistoryBack => 'Siirry taaksepäin kanavahistoriassa';

  @override
  String get keybindActionHistoryForward =>
      'Siirry eteenpäin kanavahistoriassa';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Siirry lukemattomien kanavien välillä';

  @override
  String get keybindActionJumpMentionChannels =>
      'Siirry lukemattomien kanavien välillä, joissa on mainintoja';

  @override
  String get keybindActionJumpCurrentCall => 'Siirry puheluun';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Vaihda viimeisimmän yhteisön ja yksityisviestien välillä';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Vaihda edelliseen yhteisöön tai yksityisviesteihin';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Vaihda seuraavaan yhteisöön tai yksityisviesteihin';

  @override
  String get keybindActionGoToDms => 'Siirry yksityisviesteihin';

  @override
  String get keybindActionGoToFirstCommunity => 'Siirry ensimmäiseen yhteisöön';

  @override
  String get keybindActionGoToSecondCommunity => 'Siirry toiseen yhteisöön';

  @override
  String get keybindActionGoToThirdCommunity => 'Siirry kolmanteen yhteisöön';

  @override
  String get keybindActionGoToFourthCommunity => 'Siirry neljänteen yhteisöön';

  @override
  String get keybindActionGoToFifthCommunity => 'Siirry viidenteen yhteisöön';

  @override
  String get keybindActionGoToSixthCommunity => 'Siirry kuudenteen yhteisöön';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Siirry seitsemänteen yhteisöön';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Siirry kahdeksanteen yhteisöön';

  @override
  String get keybindActionToggleQuickSwitcher => 'Avaa tai sulje pikahaku';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Luo yhteisö tai liity sellaiseen';

  @override
  String get keybindActionStartDragAndDrop => 'Aloita vedä ja pudota -toiminto';

  @override
  String get keybindActionMove => 'Siirrä';

  @override
  String get keybindActionDropItem => 'Pudota kohde';

  @override
  String get keybindActionCancel => 'Peruuta';

  @override
  String get keybindActionMarkCommunityRead => 'Merkitse yhteisö luetuksi';

  @override
  String get keybindActionMarkChannelRead => 'Merkitse kanava luetuksi';

  @override
  String get keybindActionStartGroupDm => 'Aloita ryhmäkeskustelu';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Näytä tai piilota kiinnitetyt viestit';

  @override
  String get keybindActionToggleInbox => 'Avaa tai sulje Saapuneet';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Merkitse ylin saapuneet-kanava luetuksi';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Merkitse kaikki saapuneet-kanavat luetuiksi';

  @override
  String get keybindActionToggleMemberList =>
      'Näytä tai piilota jäsenluettelo tai äänichat';

  @override
  String get keybindActionToggleEmojiPicker => 'Avaa tai sulje emojivalitsin';

  @override
  String get keybindActionToggleGifPicker => 'Avaa tai sulje GIF-valitsin';

  @override
  String get keybindActionToggleStickerPicker => 'Avaa tai sulje tarravalitsin';

  @override
  String get keybindActionScrollChatUp => 'Vieritä keskustelua ylös';

  @override
  String get keybindActionScrollChatDown => 'Vieritä keskustelua alas';

  @override
  String get keybindActionJumpOldestUnread =>
      'Siirry vanhimpaan lukemattomaan viestiin';

  @override
  String get keybindActionFocusComposer => 'Siirrä kohdistus tekstikenttään';

  @override
  String get keybindActionUploadFile => 'Lähetä tiedosto';

  @override
  String get keybindActionCopyChannelLink => 'Kopioi kanavalinkki';

  @override
  String get keybindActionSendVoiceMessage => 'Lähetä ääniviesti';

  @override
  String get keybindActionAnswerCall => 'Vastaa saapuvaan puheluun';

  @override
  String get keybindActionDeclineCall => 'Hylkää saapuva puhelu';

  @override
  String get keybindActionStartDmCall =>
      'Aloita puhelu yksityisviestissä tai ryhmäkeskustelussa';

  @override
  String get keybindActionToggleSoundboard => 'Avaa tai sulje äänitaulu';

  @override
  String get keybindActionToggleCompactCallView =>
      'Laajenna tai kutista tiivis puhelunäkymä';

  @override
  String get keybindActionPushToTalkPriority =>
      'Puhu painamalla (prioriteetti)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Ääniaktiivisuuden prioriteetti';

  @override
  String get keybindActionOpenHelp => 'Avaa ohje';

  @override
  String get keybindActionSearchMessages => 'Hae viesteistä';

  @override
  String get keybindActionOpenContextMenu => 'Avaa pikavalikko';

  @override
  String get keybindActionOpenSettings => 'Avaa asetukset';

  @override
  String get keybindActionOpenThemeStudio =>
      'Avaa teemastudion ponnahdusikkuna';

  @override
  String get keybindActionZoomIn => 'Lähennä';

  @override
  String get keybindActionZoomOut => 'Loitonna';

  @override
  String get keybindActionZoomReset => 'Palauta zoomaus';

  @override
  String get clipboardPasteFailed =>
      'Ei voitu liittää. Leikepöytä oli tyhjä tai estetty tässä sovelluksessa.';

  @override
  String get homeQuickActionDms => 'Keskustelut';

  @override
  String get assistantNeedsLogin => 'Avaa Fluxer ja kirjaudu ensin sisään.';

  @override
  String get assistantNotInVoice => 'Et ole puhelussa.';

  @override
  String get assistantNotFound => 'Fluxer ei löytänyt sitä.';

  @override
  String get assistantDmsDisabled =>
      'Yksityisviestit on poistettu käytöstä tässä instanssissa.';

  @override
  String get assistantFailed => 'Fluxer ei voinut suorittaa sitä.';

  @override
  String get assistantOkMuted => 'Mikrofoni mykistetty.';

  @override
  String get assistantOkUnmuted => 'Mikrofonin mykistys poistettu.';

  @override
  String get assistantOkLeftVoice => 'Poistuit äänikanavalta.';

  @override
  String get assistantOkJoinedVoice => 'Liitytään äänikanavalle.';

  @override
  String get assistantOkStartedCall => 'Aloitetaan puhelu.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Tilaksi asetettu $status.';
  }

  @override
  String get assistantOkOpened => 'Avataan Fluxer.';

  @override
  String get assistantOkMessageSent => 'Viesti lähetetty.';

  @override
  String get assistantOkCustomStatusSet => 'Mukautettu tila päivitetty.';

  @override
  String get assistantOkCustomStatusCleared => 'Mukautettu tila tyhjennetty.';

  @override
  String get guildNavbarAnnouncementChannel => 'Ilmoituskanava';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Julkaise päivityksiä, joita muut yhteisöt voivat seurata omille kanavilleen';

  @override
  String get channelDetailsAnnouncementChannel => 'Ilmoituskanava';

  @override
  String get channelSettingsAnnouncementChannel => 'Ilmoituskanava';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Sallii muiden yhteisöjen seurata tätä kanavaa ja saada kopioita julkaisemistasi viesteistä.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Lopetetaanko ilmoituskanavana toimiminen?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanavaa seuraa tätä kanavaa. Jos muunnat sen tekstikanavaksi, seurannat poistuvat.',
      one:
          '1 kanava seuraa tätä kanavaa. Jos muunnat sen tekstikanavaksi, seuranta poistuu.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Jos muunnat tämän kanavan tekstikanavaksi, kaikki sitä seuraavat kanavat lopettavat sen seuraamisen.';

  @override
  String get channelSettingsConvertChannel => 'Muunna';

  @override
  String get channelSettingsConvertFailed => 'Kanavan muuntaminen epäonnistui';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Muut kanavat seuraavat edelleen tätä kanavaa. Poista seurannat ennen kanavan muuntamista.';

  @override
  String get channelMenuFollow => 'Seuraa kanavaa';

  @override
  String get channelFollowTitle => 'Seuraa tätä kanavaa';

  @override
  String get channelFollowBody =>
      'Valitse, minne sen julkaisemat viestit lähetetään. Voit lopettaa seuraamisen milloin tahansa kohdassa Yhteisön asetukset → Webhookit.';

  @override
  String get channelFollowCommunity => 'Yhteisö';

  @override
  String get channelFollowChannel => 'Kanava';

  @override
  String get channelFollowAgeWarning =>
      'Tämä on ikärajoitettu kanava. Päivitykset voivat mennä vain ikärajoitettuihin kanaviin.';

  @override
  String get channelFollowContentWarning =>
      'Tällä kanavalla on sisältövaroitus. Päivitykset voidaan lähettää vain kanaville, joilla on sisältövaroitus tai ikärajoitus.';

  @override
  String get channelFollowHiddenHint =>
      'Yhteisöt ja kanavat, joissa et voi hallita webhookeja, on piilotettu.';

  @override
  String get channelFollowEmpty =>
      'Et voi hallinnoida webhookeja missään yhteisössä. Pyydä ylläpitäjää seuraamaan tätä kanavaa.';

  @override
  String get channelFollowSubmit => 'Seuraa';

  @override
  String get channelFollowFailed => 'Kanavan seuraaminen epäonnistui.';

  @override
  String get channelFollowSuccessTitle => 'Päivitykset ovat matkalla!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Kanavalla $sourceName julkaistut viestit näkyvät kanavalla #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Selvä!';

  @override
  String get channelFollowBarrier =>
      'Seuraa tätä kanavaa, niin saat nämä ilmoitukset valitsemallesi kanavalle.';

  @override
  String get channelHeaderFollow => 'Seuraa kanavaa';

  @override
  String get chatMessagePublish => 'Julkaise';

  @override
  String get chatMessagePublished => 'Julkaistu';

  @override
  String get chatMessagePublishConfirmTitle => 'Julkaistaanko viesti?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Tämä lähettää kopion jokaiselle kanavalle, joka seuraa tätä kanavaa.';

  @override
  String get chatMessagePublishedToast => 'Viesti julkaistu';

  @override
  String get chatMessageAlreadyPublished => 'Tämä viesti on jo julkaistu.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Tämän viestin julkaiseminen epäonnistui';

  @override
  String get chatMessagePublishFailedBody =>
      'Jotain meni pieleen. Yritä hetken kuluttua uudelleen.';

  @override
  String get chatMessagePublishLimitTitle => 'Hidasta vähän';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Voit julkaista uudelleen $duration kuluttua.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Julkaiset liian nopeasti. Yritä uudelleen hetken kuluttua.';

  @override
  String get chatMessageDeletePublished =>
      'Tämä poistaa myös kopiot, jotka lähetettiin tätä kanavaa seuraaville kanaville.';

  @override
  String get chatMessageEditPublishedTitle => 'Muokataanko julkaistua viestiä?';

  @override
  String get chatMessageEditPublishedBody =>
      'Tämä päivittää kopiot, jotka lähetettiin tätä kanavaa seuraaville kanaville.';

  @override
  String get chatMessageEditPublishedSave => 'Tallenna';

  @override
  String get chatMessageEditLimitTitle => 'Hidasta vähän';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Voit muokata tätä julkaistua viestiä uudelleen $duration kuluttua.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Muokkaat tätä julkaistua viestiä liian nopeasti. Yritä uudelleen hetken kuluttua.';

  @override
  String get chatMessageOriginalDeleted => '[Alkuperäinen viesti poistettu]';

  @override
  String get userTagCommunity => 'Yhteisö';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username asetti tämän kanavan seuraamaan kanavaa $source. Siellä julkaistut viestit näkyvät täällä.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username asetti tämän kanavan seuraamaan kanavaa $source.';
  }

  @override
  String get publishNudgeNotSent => 'Ei vielä lähetetty seuraajille.';

  @override
  String get publishNudgeHideForever => 'Älä näytä uudelleen';

  @override
  String get publishNudgeDismiss => 'Sulje';

  @override
  String get channelSettingsFollowedChannels => 'Seuratut kanavat';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Ilmoituskanavat, joita tämä kanava seuraa. Lopeta seuraaminen, jos et halua enää vastaanottaa kopioita.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Ilmoituskanavat, joita tämän yhteisön kanavat seuraavat.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Lähde: $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Päivitykset on keskeytetty, koska lähdekanava ei ole enää saatavilla.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Lopetetaanko $name-kanavan seuraaminen?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Tämä kanava lakkaa vastaanottamasta kopioita kyseiseltä ilmoituskanavalta.';

  @override
  String get channelSettingsUnfollow => 'Lopeta seuraaminen';

  @override
  String get crosspostCommunityTitle => 'Yhteisö';

  @override
  String get crosspostGoToCommunity => 'Siirry yhteisöön';

  @override
  String get crosspostJoinCommunity => 'Liity yhteisöön';

  @override
  String get crosspostSourceFailed =>
      'Yhteisöä ei voitu ladata. Yritä hetken kuluttua uudelleen.';

  @override
  String crosspostMembers(int count) {
    return '$count jäsentä';
  }

  @override
  String crosspostOnline(int count) {
    return '$count paikalla';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuuttia',
      one: '1 minuutti',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekuntia',
      one: '1 sekunti',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Kanavatyyppiä ei tueta';

  @override
  String get channelUnsupportedBody =>
      'Tämä sovellusversio ei tue tätä kanavatyyppiä.';

  @override
  String get channelDetailsUnsupportedChannel => 'Kanavaa ei tueta';

  @override
  String get forumChannelTypeForum => 'Foorumi';

  @override
  String get forumChannelTypeForumDescription =>
      'Julkaisut järjestettynä aiheiden ja tunnisteiden mukaan';

  @override
  String get forumChannelTypeMedia => 'Media';

  @override
  String get forumChannelTypeMediaDescription =>
      'Kuvien ja videoiden ympärille rakentuvat julkaisut';

  @override
  String get forumNewPost => 'Uusi julkaisu';

  @override
  String get forumNewMediaPost => 'Uusi mediajulkaisu';

  @override
  String get forumSearchPosts => 'Hae julkaisuja';

  @override
  String get forumViewOptions => 'Lajittelu ja näkymä';

  @override
  String get forumSearchIndexing =>
      'Hakua valmistellaan vielä tälle yhteisölle. Julkaisut näkyvät täällä heti, kun se on valmis.';

  @override
  String get forumNoPosts => 'Julkaisuja ei ole vielä';

  @override
  String get forumNoPostsHint => 'Aloita täällä ensimmäinen keskustelu.';

  @override
  String get forumNoSearchResults => 'Haullesi ei löytynyt julkaisuja';

  @override
  String get forumNoSearchResultsHint =>
      'Kokeile eri sanoja tai tyhjennä tunnistesuodatin.';

  @override
  String get forumCreateFirstPost => 'Luo ensimmäinen julkaisu';

  @override
  String get forumOlderPosts => 'Vanhemmat julkaisut';

  @override
  String get forumPostsLoadFailed => 'Julkaisuja ei voitu ladata.';

  @override
  String get forumRetry => 'Yritä uudelleen';

  @override
  String get forumPostPinned => 'Kiinnitetty';

  @override
  String get forumPostLocked => 'Lukittu';

  @override
  String get forumPostArchived => 'Arkistoitu';

  @override
  String get forumPostNewBadge => 'Uudet';

  @override
  String get forumPostStarterDeleted => 'Alkuperäinen viesti on poistettu.';

  @override
  String get forumPostBlockedAuthor =>
      'Julkaisu käyttäjältä, jonka olet estänyt';

  @override
  String get threadBlockedAuthor => 'Ketju käyttäjältä, jonka olet estänyt';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uutta viestiä',
      one: '$count uusi viesti',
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
  String get forumPostReact => 'Lisää oletusreaktio';

  @override
  String get forumOpenPost => 'Avaa julkaisu';

  @override
  String get forumEditTags => 'Muokkaa tunnisteita';

  @override
  String get forumSaveTags => 'Tallenna tunnisteet';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valitse enintään $count tunnistetta.',
      one: 'Valitse enintään 1 tunniste.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Kiinnitä julkaisu';

  @override
  String get forumUnpinPost => 'Poista julkaisun kiinnitys';

  @override
  String get forumMarkPostRead => 'Merkitse luetuksi';

  @override
  String get forumReportPost => 'Ilmoita julkaisusta';

  @override
  String get forumCopyPostLink => 'Kopioi linkki';

  @override
  String get forumPostGuidelines => 'Julkaisuohjeet';

  @override
  String get forumGuidelinesPlaceholder =>
      'Kerro, mitä täällä julkaistaan ja miten.';

  @override
  String get forumPostTitle => 'Otsikko';

  @override
  String get forumPostMessage => 'Viesti';

  @override
  String get forumPostMessagePlaceholder =>
      'Kirjoita julkaisusi ensimmäinen viesti';

  @override
  String get forumPostMediaPlaceholder => 'Lisää kuvateksti';

  @override
  String get forumPostTags => 'Tunnisteet';

  @override
  String get forumPostTagsRequired => 'Tunnisteet (pakollinen)';

  @override
  String get forumPostAddMedia => 'Lisää mediaa';

  @override
  String get forumPostAddFile => 'Lisää tiedosto';

  @override
  String get forumPostRemoveAttachment => 'Poista liite';

  @override
  String get forumPostSubmit => 'Julkaise';

  @override
  String get forumPostTitleRequired => 'Anna julkaisullesi otsikko.';

  @override
  String get forumPostMediaRequired =>
      'Lisää vähintään yksi kuva tai video, jotta voit julkaista täällä.';

  @override
  String get forumPostContentRequired => 'Kirjoita viesti tai lisää tiedosto.';

  @override
  String get forumSortLatestActivity => 'Viimeisin toiminta';

  @override
  String get forumSortCreationTime => 'Julkaisupäivä';

  @override
  String get forumLayoutList => 'Luettelonäkymä';

  @override
  String get forumLayoutGallery => 'Gallerianäkymä';

  @override
  String get forumNewPostsUnread => 'Näytä uudet julkaisut lukemattomina';

  @override
  String get forumNewPostsUnreadDescription =>
      'Merkitse tämä kanava lukemattomaksi, kun joku luo julkaisun.';

  @override
  String get forumPostSlowmode => 'Julkaisujen hidastila';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Odotusaika julkaisujen luomisen välillä. Oikeudella ”$bypassSlowmodePermissionLabel” sen voi ohittaa.';
  }

  @override
  String get forumMessageSlowmode => 'Viestien hidastila julkaisuissa';

  @override
  String get forumMessageSlowmodeDescription =>
      'Uusien julkaisujen viesteihin sovellettava hidastila.';

  @override
  String get forumDefaultAutoArchive => 'Piilota toimettomuuden jälkeen';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Uudet julkaisut arkistoidaan, kun niissä ei ole ollut toimintaa näin pitkään aikaan.';

  @override
  String get forumDefaultReaction => 'Oletusreaktio';

  @override
  String get forumSetDefaultReaction => 'Valitse emoji';

  @override
  String get forumChangeDefaultReaction => 'Vaihda';

  @override
  String get forumRemoveDefaultReaction => 'Poista';

  @override
  String get forumDefaultSortOrder => 'Oletuslajittelujärjestys';

  @override
  String get forumDefaultLayout => 'Oletusasettelu';

  @override
  String get forumTagMatchSetting => 'Tunnistesuodatin';

  @override
  String get forumTagMatchSome => 'Mikä tahansa valituista tunnisteista';

  @override
  String get forumTagMatchAll => 'Kaikki valitut tunnisteet';

  @override
  String get forumRequireTag => 'Vaadi tunnisteet';

  @override
  String get forumRequireTagDescription =>
      'Julkaisua luotaessa on valittava vähintään yksi tunniste.';

  @override
  String get forumHideMediaDownloads => 'Piilota median latausvaihtoehdot';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Piilota julkaisujen kuvista ja videoista lataus, selaimessa avaaminen ja linkin kopiointi.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tunnisteet ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tunnisteet auttavat löytämään ja suodattamaan julkaisuja. Vain moderaattorit voivat lisätä moderoituja tunnisteita.';

  @override
  String get forumCreateTag => 'Luo tunniste';

  @override
  String get forumEditTag => 'Muokkaa tunnistetta';

  @override
  String get forumSaveTag => 'Tallenna tunniste';

  @override
  String get forumDeleteTag => 'Poista tunniste';

  @override
  String get forumTagName => 'Tunnisteen nimi';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Poista emoji';

  @override
  String get forumTagModerated => 'Vain moderaattorit voivat lisätä';

  @override
  String get forumTagModeratedDescription =>
      'Vain jäsenet, jotka voivat hallinnoida ketjuja, voivat lisätä tai poistaa tämän tunnisteen.';

  @override
  String get forumTagModeratedBadge => 'Moderoitu';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Voit julkaista uudelleen $seconds sekunnin kuluttua.',
      one: 'Voit julkaista uudelleen 1 sekunnin kuluttua.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Aloitetaanko P2P-tilassa?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Ääni ja video kulkevat suoraan osallistujien välillä pienemmällä viiveellä. Muut osallistujat näkevät IP-osoitteesi. Enintään $maxParticipants henkilöä voi osallistua. Jos joku ei saa suoraa yhteyttä, hän ei voi osallistua ennen kuin joku vaihtaa tavalliseen puheluun.';
  }

  @override
  String get voiceP2pStartConfirm => 'Aloita P2P-tilassa';

  @override
  String get voiceP2pStartStandard => 'Aloita tavallinen puhelu';

  @override
  String get voiceP2pJoinTitle => 'Liitytäänkö P2P-puheluun?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Tämä puhelu yhdistää osallistujat suoraan. Muut osallistujat näkevät IP-osoitteesi. Enintään $maxParticipants henkilöä voi osallistua. Jos et saa suoraa yhteyttä, et voi osallistua ennen kuin joku vaihtaa tavalliseen puheluun.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Tällä kanavalla sallitaan vain P2P-puhelut. Osallistujat yhdistyvät suoraan ja näkevät IP-osoitteesi. Enintään $maxParticipants henkilöä voi osallistua. Jos et saa suoraa yhteyttä, et voi osallistua.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Liity';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Älä kysy uudelleen, hyväksy aina';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Hyväksy aina P2P-puheluihin liittyminen';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Liity P2P-puheluihin kysymättä. Muut osallistujat näkevät IP-osoitteesi.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Suora yhteys. Media salataan osallistujien välillä.';

  @override
  String get voiceP2pSwitchToStandard => 'Vaihda tavalliseen puheluun';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Kaikki puhelussa olevat siirtyvät tavalliseen, palvelimen kautta kulkevaan puheluun.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Suoraa yhteyttä ei saatu muodostettua. Poistu puhelusta tai vaihda kaikki tavalliseen puheluun.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-puhelut eivät ole käytettävissä juuri nyt.';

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
      'Tämä on P2P-puhelu, ja liittyminen vaatii hyväksyntäsi.';

  @override
  String get voiceChannelFullError => 'Tämä puhelu on täynnä.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Näytön jakaminen tältä laitteelta ei ole käytettävissä P2P-puheluissa.';

  @override
  String get channelMenuJoinP2p => 'Aloita P2P-puhelu';

  @override
  String get channelSettingsRtcP2pLabel => 'Vain P2P-puhelut';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Osallistujat yhdistyvät suoraan ja näkevät toistensa IP-osoitteet. Kaikkien on hyväksyttävä tämä ennen liittymistä. Enintään $maxParticipants henkilöä voi osallistua.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Suoraa yhteyttä käyttäjään $name ei voi muodostaa';
  }

  @override
  String get favoritesRenameCategory => 'Nimeä kategoria uudelleen';

  @override
  String get friendAcceptFailedTitle => 'Kaveripyyntöä ei voitu hyväksyä';

  @override
  String get friendAcceptUnavailable =>
      'Kaveripyyntö ei ole enää saatavilla. Päivitä ja yritä uudelleen.';

  @override
  String get friendAcceptClaimToAccept =>
      'Viimeistele rekisteröityminen hyväksyäksesi kaveripyynnöt.';

  @override
  String get friendAcceptFailedMessage =>
      'Kaveripyyntöä ei voitu hyväksyä. Yritä uudelleen.';

  @override
  String get friendCancelFailedTitle => 'Kaveripyyntöä ei voitu peruuttaa';

  @override
  String get friendIgnoreFailedTitle => 'Kaveripyyntöä ei voitu ohittaa';

  @override
  String get friendIgnoreFailedMessage =>
      'Kaveripyyntöä ei voitu ohittaa. Yritä uudelleen.';

  @override
  String get friendRemoveFailedTitle => 'Kaveria ei voitu poistaa';

  @override
  String get friendRemoveFailedMessage =>
      'Kaveria ei voitu poistaa. Yritä uudelleen.';

  @override
  String get userBlockFailedTitle => 'Käyttäjän estäminen epäonnistui';

  @override
  String get userBlockSystemAccount => 'Tätä tiliä ei voi estää.';

  @override
  String get userBlockFailedMessage =>
      'Käyttäjän estäminen epäonnistui. Yritä uudelleen.';

  @override
  String get userUnblockFailedTitle =>
      'Käyttäjän eston poistaminen epäonnistui';

  @override
  String get userUnblockFailedMessage =>
      'Käyttäjän eston poistaminen epäonnistui. Yritä uudelleen.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Perutaanko kaveripyyntö käyttäjälle $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Jokin meni pieleen';

  @override
  String get errorUnexpectedTryAgain =>
      'Tapahtui odottamaton virhe. Yritä uudelleen.';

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
  String get errorMessagingPausedTitle => 'Viestien lähettäminen on tauolla';

  @override
  String get errorMessagingPausedMessage =>
      'Viestien lähettäminen on tililläsi tauolla. Löydät sähköpostistasi yhden nopean vaiheen, jolla pääset jatkamaan.';

  @override
  String get errorFeatureDisabledTitle =>
      'Ominaisuus tilapäisesti pois käytöstä';

  @override
  String get errorFeatureDisabledMessage =>
      'Tämä ominaisuus on keskeytetty. Yritä myöhemmin uudelleen.';

  @override
  String get dmErrorStartConversationTitle =>
      'Keskustelun aloittaminen epäonnistui';

  @override
  String get dmErrorCannotMessageMessage =>
      'Hän ei ehkä hyväksy sinulta viestejä, tai teillä ei ole enää yhteistä yhteisöä.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Tätä käyttäjää ei enää ole. Päivitä ja yritä uudelleen.';

  @override
  String get dmErrorClaimMessage =>
      'Sinun on viimeisteltävä tilisi rekisteröinti, ennen kuin voit aloittaa yksityisviestin.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Sinun on vahvistettava sähköpostiosoitteesi, ennen kuin voit aloittaa yksityisviestin.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Tässä ryhmässä on liikaa ihmisiä';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Olet lisännyt enemmän henkilöitä kuin ryhmäkeskustelu sallii. Poista muutama ja yritä uudelleen.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Olet saavuttanut ryhmäkeskustelujen enimmäismäärän';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Sinulla tai jollakulla lisäämistäsi henkilöistä on jo avoinna suurin sallittu määrä ryhmäkeskusteluja. Poistu yhdestä ja yritä uudelleen.';

  @override
  String get groupDmAddFailedTitle => 'Lisääminen ryhmään epäonnistui';

  @override
  String get groupDmInviteFailedTitle => 'Kutsulinkin luominen epäonnistui';

  @override
  String get dmCloseFailedTitle => 'Yksityisviestiä ei voitu sulkea';

  @override
  String get groupDmLeaveFailedTitle => 'Ryhmästä poistuminen epäonnistui';

  @override
  String get inviteJoinFailedTitle => 'Yhteisöön liittyminen epäonnistui';

  @override
  String get inviteErrorPausedMessage =>
      'Ylläpitäjät ovat keskeyttäneet kutsut, joten et voi liittyä juuri nyt.';

  @override
  String get inviteErrorAtCapacityTitle => 'Yhteisö täynnä';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Yhteisö on saavuttanut jäsenrajan, eikä se hyväksy uusia jäseniä tällä hetkellä.';

  @override
  String get inviteErrorPresenceTitle => 'Aktiivinen yhteys tarvitaan';

  @override
  String get inviteErrorPresenceMessage =>
      'Väliaikaiset kutsut vaativat aktiivisen yhteyden. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get inviteErrorBannedTitle => 'Olet porttikiellossa';

  @override
  String get inviteErrorBannedMessage =>
      'Sinulla on porttikielto tähän yhteisöön, etkä voi liittyä siihen.';

  @override
  String get inviteErrorIpBannedTitle => 'IP-osoitteellasi on porttikielto';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP-osoitteellasi on porttikielto tässä yhteisössä, etkä voi liittyä.';

  @override
  String get inviteErrorClaimTitle => 'Tili vaatii vahvistuksen';

  @override
  String get inviteErrorClaimMessage =>
      'Lisää ensin sähköpostiosoite ja salasana tilillesi.';

  @override
  String get leaveCommunityFailedTitle => 'Yhteisöstä poistuminen epäonnistui';

  @override
  String get leaveCommunityFailedMessage =>
      'Poistuminen ei onnistunut juuri nyt. Yritä uudelleen hetken kuluttua.';

  @override
  String get chatSendFailedTitle => 'Viestisi ei lähtenyt';

  @override
  String get chatSendFailedMessage => 'Yritä lähettää viesti uudelleen.';

  @override
  String get chatSendTooQuickTitle => 'Lähetät viestejä liian nopeasti';

  @override
  String get chatRateLimitedMessage =>
      'Hidasta – odota hetki ennen kuin yrität uudelleen.';

  @override
  String get chatMatureContentTitle =>
      'Aikuisille tarkoitettu sisältö ei ole sallittua';

  @override
  String get chatMatureContentGuildMessage =>
      'Tätä kanavaa ei ole merkitty aikuisille tarkoitetulle sisällölle. Aikuisille tarkoitettua sisältöä voi lähettää vain kanavilla, jotka on merkitty sitä varten. Pyydä tarvittaessa moderaattoria päivittämään tämä kanava.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Sinä tai henkilö, jolle lähetät viestiä, on estänyt arkaluonteisen median yksityisviesteissä. Kumpikin teistä voi muuttaa tätä kohdassa $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Tätä ryhmää ei ole merkitty aikuisille tarkoitetulle sisällölle. Ryhmän omistaja voi ottaa aikuisille tarkoitetun sisällön käyttöön ryhmän asetuksissa, jos kaikki ryhmän jäsenet ovat vähintään 18-vuotiaita.';

  @override
  String get chatFileTooLargeTitle => 'Tiedosto on liian suuri';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Yksi tai useampi tiedostoista, joita yrität ladata, ylittää tiedostokohtaisen enimmäiskoon $maxSize.';
  }

  @override
  String get chatHeavyTitle => 'Huh, onpa paljon';

  @override
  String get chatReactionsHeavyMessage =>
      'Tässä viestissä on jo paljon reaktioita. Poista joitakin, ennen kuin voit lisätä uusia.';

  @override
  String get chatReactionTimedOut =>
      'Et voi lisätä uusia reaktioita jäähyn aikana.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa',
      one: '$count tiedoston',
    );
    return 'Voit ladata kerralla vain $_temp0. Yritä uudelleen pienemmällä määrällä tiedostoja.';
  }

  @override
  String get chatEditTooQuickTitle => 'Muokkaat viestejä liian nopeasti';

  @override
  String get chatEditFailedMessage => 'Yritä muokata viestiäsi uudelleen.';

  @override
  String get chatDeleteTooQuickTitle => 'Poistat viestejä liian nopeasti';

  @override
  String get chatDeleteTooQuickMessage =>
      'Odota hetki ennen kuin poistat lisää viestejä.';

  @override
  String get chatDeleteFailedTitle => 'Viestin poistaminen epäonnistui';

  @override
  String get chatDeleteFailedMessage => 'Yritä poistaa viesti uudelleen.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Liitteen poistaminen epäonnistui';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Yritä poistaa liite uudelleen.';

  @override
  String get chatAltTextFailedTitle =>
      'Vaihtoehtoista tekstiä ei voitu päivittää';

  @override
  String get chatAltTextUnknownMessage => 'Tätä viestiä ei enää ole.';

  @override
  String get chatAltTextNoPermission => 'Et voi muokata tätä viestiä.';

  @override
  String get chatAltTextUnavailable =>
      'Muokkaus on tilapäisesti poissa käytöstä. Yritä myöhemmin uudelleen.';

  @override
  String get chatAltTextFailedMessage =>
      'Vaihtoehtoista tekstiä ei voitu päivittää. Yritä uudelleen.';

  @override
  String get chatPinFailedTitle => 'Viestin kiinnitys epäonnistui';

  @override
  String get chatUnpinFailedTitle =>
      'Viestin kiinnityksen poistaminen epäonnistui';

  @override
  String get chatPinFailedMessage =>
      'Jokin meni pieleen. Yritä myöhemmin uudelleen.';

  @override
  String get chatPinBlockedMessage =>
      'Et voi olla yhteydessä tähän käyttäjään juuri nyt.';

  @override
  String get bookmarkLimitTitle => 'Kirjanmerkkien enimmäismäärä saavutettu';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjanmerkkiä',
      one: '$count kirjanmerkki',
    );
    return 'Sinulla on $_temp0. Poista yksi, jotta voit lisätä uuden.';
  }

  @override
  String get errorContentBlockedTitle => 'Sisältö estetty';

  @override
  String get errorContentBlockedMessage =>
      'Toimintoasi ei voitu suorittaa, koska turvajärjestelmämme merkitsivät sen. Jos uskot tämän olevan virhe, ota yhteyttä tukeen.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Toimintoasi ei voitu suorittaa, koska turvajärjestelmämme merkitsivät sen. Jos uskot tämän olevan virhe, ota yhteyttä tämän instanssin ylläpitäjiin.';

  @override
  String get channelDeletedToast => 'Kanava poistettu';

  @override
  String get categoryDeletedToast => 'Kategoria poistettu';

  @override
  String get channelDeleteNoPermissionTitle => 'Et voi poistaa tätä';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Sinulla ei ole oikeutta poistaa tätä kanavaa.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Sinulla ei ole oikeutta poistaa tätä kategoriaa.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Jo poistettu';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Tätä kanavaa ei enää ole. Se on ehkä jo poistettu.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Tätä kategoriaa ei enää ole. Se on ehkä jo poistettu.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Kanavan poistaminen epäonnistui';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Kategorian poistaminen epäonnistui';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanavan käyttöoikeuksien päivitys epäonnistui';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kanavan asetuksia ei voitu tallentaa';

  @override
  String get emojiSlotsFullTitle => 'Ei emojipaikkoja vapaana';

  @override
  String get stickerSlotsFullTitle => 'Ei tarrapaikkoja vapaana';

  @override
  String get emojiSomeFailedMessage =>
      'Tarkista nämä tiedostot ja yritä uudelleen pienemmillä tai yksinkertaisemmilla kuvilla.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emojien nimissä voi käyttää vain kirjaimia, numeroita ja alaviivoja.';

  @override
  String get emojiErrorGoneTitle => 'Tätä emojia ei enää ole olemassa';

  @override
  String get emojiRenameGoneMessage =>
      'Se on ehkä poistettu. Nimi palautettiin entiselleen.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Et voi nimetä tätä emojia uudelleen';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Sinulla ei ole oikeutta nimetä tätä emojia uudelleen. Nimi palautettiin entiselleen.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Odota hetki ja yritä nimeämistä uudelleen.';

  @override
  String get emojiRenameFailedMessage =>
      'Nimi palautettiin entiselleen. Yritä uudelleen hetken kuluttua.';

  @override
  String get emojiDeleteGoneMessage =>
      'Näyttää siltä, että se on jo poistettu.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Et voi poistaa tätä emojia';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Sinulla ei ole oikeutta poistaa tätä emojia.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Odota hetki ja yritä poistamista uudelleen.';

  @override
  String get stickerTooLargeTitle => 'Tarra on liian suuri';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Latauspalvelu hylkäsi tämän tarran, koska se on suurempi kuin $maxSize. Kokeile pienempää tiedostoa, yksinkertaisempaa kuvaa tai lyhyempää animaatiota.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Jokin meni pieleen tarraa valmisteltaessa. Kokeile toista tiedostoa tai yritä hetken kuluttua uudelleen.';

  @override
  String get stickerUpdateFailedTitle => 'Tarran päivittäminen epäonnistui';

  @override
  String get moderationTimeoutFailed =>
      'Jäähyn antaminen jäsenelle epäonnistui. Yritä uudelleen.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Jäähyn poistaminen epäonnistui. Yritä uudelleen.';

  @override
  String get moderationKickFailed =>
      'Jäsenen poistaminen yhteisöstä epäonnistui. Yritä uudelleen.';

  @override
  String get moderationBanFailed =>
      'Porttikiellon antaminen jäsenelle epäonnistui. Yritä uudelleen.';

  @override
  String get transferOwnershipFailedTitle => 'Omistajuuden siirto epäonnistui';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Omistajuutta ei voitu siirtää käyttäjälle $username tällä hetkellä.';
  }

  @override
  String get revokeBanFailedTitle => 'Porttikiellon kumoaminen epäonnistui';

  @override
  String get voiceModerationNoPermissionTitle => 'Et voi tehdä sitä';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Sinulla ei ole oikeutta tehdä tätä tälle jäsenelle.';

  @override
  String get voiceModerationLeftTitle => 'Hän poistui puhelusta';

  @override
  String get voiceModerationLeftMessage =>
      'Tämä jäsen ei ole enää äänikanavalla.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Jäsentä ei löydy';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Tämä jäsen ei ole enää yhteisössä. Päivitä ja yritä uudelleen.';

  @override
  String get voiceJoinTimedOut => 'Et voi liittyä, kun olet jäähyllä.';

  @override
  String get voiceJoinClaimAccount =>
      'Viimeistele tilisi rekisteröinti, jotta voit liittyä tähän äänikanavaan.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Viimeistele tilisi rekisteröinti, jotta voit aloittaa kahdenkeskisiä puheluita tai liittyä niihin.';

  @override
  String get voiceJoinUserLimit =>
      'Tämä äänikanava on saavuttanut käyttäjärajoituksensa. Yritä myöhemmin uudelleen tai liity toiselle kanavalle.';

  @override
  String get voiceJoinConnectionLimit =>
      'Olet saavuttanut tämän äänikanavan yhteysrajan.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Tämä äänikanava ei ole enää käytettävissä.';

  @override
  String get avatarUploadFailedTitle => 'Profiilikuvan lataus epäonnistui';

  @override
  String get bannerUploadFailedTitle => 'Bannerin lataaminen epäonnistui';

  @override
  String get animatedImageUseStatic => 'Lataa sen sijaan staattinen kuva.';

  @override
  String get passkeyDeleteFailedTitle => 'Pääsyavaimen poistaminen epäonnistui';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Maksut eivät ole käytettävissä';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Maksut ovat tilapäisesti poissa käytöstä. Yritä uudelleen hetken kuluttua.';

  @override
  String get premiumNoSubscriptionTitle => 'Ei aktiivista tilausta';

  @override
  String get premiumNoSubscriptionMessage =>
      'Emme löytäneet aktiivista tilausta tältä tililtä. Päivitä ja yritä uudelleen.';

  @override
  String get premiumAlreadyCancelingTitle => 'Peruutus on jo ajoitettu';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Tilauksesi on jo asetettu peruutettavaksi laskutuskauden lopussa.';

  @override
  String get premiumNotCancelingTitle =>
      'Tilausta ei ole merkitty peruttavaksi';

  @override
  String get premiumNotCancelingMessage =>
      'Tilaustasi ei ole asetettu peruutettavaksi, joten uudelleenaktivoitavaa ei ole.';

  @override
  String get premiumCancelFailedTitle => 'Tilausta ei voitu peruuttaa';

  @override
  String get premiumCancelFailedMessage =>
      'Jokin meni pieleen tilausta peruttaessa. Yritä uudelleen hetken kuluttua.';

  @override
  String get premiumReactivateFailedTitle =>
      'Tilausta ei voitu aktivoida uudelleen';

  @override
  String get premiumReactivateFailedMessage =>
      'Jokin meni pieleen tilausta uudelleen aktivoitaessa. Yritä uudelleen hetken kuluttua.';

  @override
  String get premiumRefundConfirmTitle => 'Hyvitetäänkö viimeisin ostoksesi?';

  @override
  String get premiumRefundConfirmBody =>
      'Tämä hyvittää viimeisimmän laskusi ja peruuttaa siihen liittyvän tilauksen. Et voi tehdä uutta itsepalveluhyvitystä 30 päivään.';

  @override
  String get premiumRefundConfirm => 'Hyvitä ostos';

  @override
  String get premiumRefundIssuedToast =>
      'Hyvitys myönnetty. Voi kestää muutaman arkipäivän, ennen kuin se näkyy tililläsi.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Hyvitysajan ulkopuolella';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Viimeisin ostoksesi ei ole enää hyvitysajan sisällä. Ota yhteyttä tukeen laskutusasioissa.';

  @override
  String get premiumRefundCooldownTitle => 'Olet saanut hyvityksen äskettäin';

  @override
  String get premiumRefundCooldownMessage =>
      'Olet jo käyttänyt itsepalveluhyvitystä äskettäin. Voit tehdä uuden hyvityksen, kun odotusaika päättyy.';

  @override
  String get premiumRefundNothingTitle => 'Ei hyvitettävää';

  @override
  String get premiumRefundNothingMessage =>
      'Emme löytäneet tältä tililtä äskettäistä ostosta, josta voisi saada hyvityksen.';

  @override
  String get premiumRefundFailedTitle => 'Ostoksen hyvitys epäonnistui';

  @override
  String get premiumRefundFailedMessage =>
      'Jokin meni pieleen hyvitystä käsiteltäessä. Ota yhteyttä tukeen, jos tämä toistuu.';

  @override
  String get premiumVerifyEmailTitle => 'Vahvista sähköpostiosoitteesi ensin';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Sinun on vahvistettava sähköpostiosoitteesi, ennen kuin voit ostaa tuotteen $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Kassa ei ole käytettävissä';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Ostaminen on estetty tällä tilillä. Jos tarvitset apua, ota yhteyttä osoitteeseen $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Ostaminen on estetty tällä tilillä.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Yhteyttä palveluun $domain ei saada. Tarkista internetyhteytesi ja yritä uudelleen.';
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
