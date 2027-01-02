// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class FluxerLocalizationsPl extends FluxerLocalizations {
  FluxerLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get chatJumpToPresent => 'Przejdź do najnowszych';

  @override
  String get chatViewingOlderMessages => 'Wyświetlasz starsze wiadomości';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Przejdź do pierwszej nieprzeczytanej wiadomości';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get chatNewMessagesBarMarkRead => 'Oznacz jako przeczytane';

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

    return '$unreadCountString+ nowych wiadomości od $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nowych wiadomości',
      many: '$unreadCount nowych wiadomości',
      few: '$unreadCount nowe wiadomości',
      one: '$unreadCount nowa wiadomość',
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

    return '$unreadCountString+ nowych od $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nowej',
      many: '$unreadCount nowych',
      few: '$unreadCount nowe',
      one: '$unreadCount nowa',
    );
    return '$_temp0 od $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Coś jest nie tak z instancją.\nZaraz powinno być naprawione!';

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
  String get gatewayReconnectingToast => 'Ponowne łączenie…';

  @override
  String get gatewayReconnectTryAgain => 'Spróbuj ponownie';

  @override
  String get gatewayConnectedToast => 'Połączono';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Jesteś offline. Fluxer połączy się ponownie, gdy wrócisz do sieci.';

  @override
  String get sessionExpiredToast =>
      'Twoja sesja wygasła. Proszę zaloguj się ponownie.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Twoje konto zostanie usunięte $date. Zalogowanie się przed tym dniem anuluje usunięcie.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Twoje konto jest zaplanowane do usunięcia. Zalogowanie się przed datą usunięcia je anuluje.';

  @override
  String get accountDeletionImmediateNotice =>
      'Usuwamy teraz Twoje konto. Jeśli do konta jest przypisany adres e-mail, wyślemy Ci wiadomość, gdy skończymy.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Usuwamy teraz Twoje konto.';

  @override
  String get accountDisabledNotice =>
      'Twoje konto jest wyłączone. Zaloguj się ponownie, gdy zechcesz z niego korzystać.';

  @override
  String splashStartupFailed(String error) {
    return 'Nie udało się uruchomić: $error';
  }

  @override
  String get retry => 'Ponów próbę';

  @override
  String get splashConnectionLost => 'Utracono połączenie';

  @override
  String get splashViewOnStatusPage => 'Zobacz na stronie statusu';

  @override
  String get splashConnectionIssuesPrompt => 'Problemy z połączeniem?';

  @override
  String get splashStatusPageLink => 'Strona statusu';

  @override
  String get splashReadIncident => 'Przeczytaj o incydencie';

  @override
  String get splashIncidentHistory => 'Historia incydentów';

  @override
  String get nagbarLearnMore => 'Dowiedz się więcej';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Zaplanowano prace konserwacyjne na $localizedTime. Przewidywany czas trwania: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Trwa konserwacja. Przewidywany czas trwania: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete =>
      'Prace konserwacyjne zostały zakończone.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Cześć, $displayName! Dokończ rejestrację konta, aby nie stracić do niego dostępu.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Cześć $displayName, zweryfikuj swój adres e-mail.';
  }

  @override
  String get verificationResendEmail => 'Wyślij e-mail ponownie';

  @override
  String get verificationEmailSent =>
      'Wysłano e-mail weryfikacyjny. Sprawdź swoją skrzynkę odbiorczą.';

  @override
  String get verificationEmailRateLimited =>
      'Wysłano zbyt wiele próśb o e-maile weryfikacyjne. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get nagbarOpenSettings => 'Otwórz ustawienia';

  @override
  String get systemPermissionSettingsTitle => 'Nadaj uprawnienie';

  @override
  String get systemPermissionSettingsOpenSettings => 'Otwórz ustawienia';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName nie posiada dostępu do Twojego mikrofonu. Możesz mu go nadać w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName nie posiada dostępu do Twojego aparatu. Możesz mu go nadać w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName nie ma dostępu do Twojej biblioteki zdjęć. Możesz włączyć tę funkcję w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName nie posiada uprawnień do wysyłania powiadomień. Możesz mu je nadać w ustawieniach urządzenia.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Twoja subskrypcja nie odnowiła się, ale nadal masz dostęp do korzyści $productName do $graceDate. Działaj teraz, aby nie stracić wszystkich korzyści.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Nie udało się odnowić Twojej subskrypcji $productName. Korzyści $productName zachowujesz do $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Twoja subskrypcja $productName wygasła. Odnów teraz, aby zachować swoje korzyści.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Twoja subskrypcja $productName wygasła.';
  }

  @override
  String get nagbarManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Witamy w $productFullName. Poznaj swoje korzyści $productName i zarządzaj subskrypcją.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Zobacz funkcje $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Masz nowy kod podarunkowy w swoim ekwipunku prezentów.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Masz $count nowych kodów podarunkowych w ekwipunku prezentów.';
  }

  @override
  String get nagbarViewGiftInventory => 'Wyświetl ekwipunek prezentów';

  @override
  String get nagbarVisionaryMfa =>
      'Włącz uwierzytelnianie dwuskładnikowe, aby chronić swoje konto Visionary.';

  @override
  String get nagbarEnableMfa => 'Włącz 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Włącz powiadomienia, aby nie przegapić wiadomości i wzmianek.';

  @override
  String get nagbarEnableNotifications => 'Włącz powiadomienia';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Wprowadź prawidłowy adres e-mail.';

  @override
  String get password => 'Hasło';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get logIn => 'Zaloguj się';

  @override
  String get logInWithPasskey => 'Zaloguj się za pomocą klucza dostępu';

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
          'Logując się, akceptujesz <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Logując się, akceptujesz <terms>Warunki korzystania z usługi</terms>.',
      'other':
          'Logując się, akceptujesz <privacy>Politykę prywatności</privacy>.',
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
    return 'Kontynuuj z $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Zaloguj się, używając dostawcy logowania jednokrotnego Twojej organizacji.';

  @override
  String get failedToStartSso => 'Nie udało się uruchomić SSO';

  @override
  String get ssoCancelled => 'Logowanie SSO zostało anulowane';

  @override
  String preferSso(String provider) {
    return 'Wolisz używać SSO? Kontynuuj z $provider.';
  }

  @override
  String get needAccountPrompt => 'Nie masz konta? ';

  @override
  String get register => 'Zarejestruj się';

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
  String get orDivider => 'LUB';

  @override
  String get cancel => 'Anuluj';

  @override
  String get ipAuthCheckEmail => 'Sprawdź pocztę';

  @override
  String ipAuthDescription(String email) {
    return 'Wysłaliśmy e-mail z linkiem autoryzującym to logowanie. Otwórz swoją skrzynkę odbiorczą dla $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Utracono połączenie';

  @override
  String get ipAuthConnectionLostDescription =>
      'Utraciliśmy połączenie podczas oczekiwania na autoryzację. Spróbuj ponownie.';

  @override
  String get ipAuthLinkExpired => 'Link do logowania wygasł';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ten link autoryzacyjny wygasł. Zaloguj się ponownie.';

  @override
  String get ipAuthResendEmail => 'Wyślij e-mail ponownie';

  @override
  String get ipAuthResent => 'Wysłano ponownie';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Wstecz';

  @override
  String get next => 'Dalej';

  @override
  String get create => 'Utwórz';

  @override
  String get mfaTitle => 'Uwierzytelnianie dwuskładnikowe';

  @override
  String get mfaChooseMethod => 'Wybierz metodę weryfikacji';

  @override
  String get mfaMethodTotp => 'Aplikacja uwierzytelniająca';

  @override
  String get mfaMethodWebauthn => 'Klucz bezpieczeństwa / klucz dostępu';

  @override
  String get mfaTotpDescription =>
      'Wprowadź 6-cyfrowy kod z aplikacji uwierzytelniającej lub jeden z kodów zapasowych.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Spróbuj innej metody';

  @override
  String get mfaPasskeyUnavailable =>
      'Klucze dostępu z tej instancji nie działają w tej aplikacji, a Twoje konto nie ma innej metody weryfikacji. Zaloguj się zamiast tego w przeglądarce.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Spróbuj użyć klucza bezpieczeństwa / klucza dostępu';

  @override
  String get mfaUseBackupCode => 'Użyj kodu zapasowego';

  @override
  String get mfaUseAuthenticatorCode =>
      'Użyj kodu z aplikacji uwierzytelniającej';

  @override
  String get accountSelectorTitle => 'Wybierz konto';

  @override
  String get accountSelectorDescription =>
      'Wybierz konto, aby kontynuować, lub dodaj inne.';

  @override
  String get accountAdd => 'Dodaj konto';

  @override
  String get accountRemoveDescription =>
      'Spowoduje to usunięcie zapisanej sesji dla tego konta.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Wylogować z konta $identifier?';
  }

  @override
  String get accountExpired => 'Wygasło';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Twoja sesja dla $name wygasła. Zaloguj się ponownie.';
  }

  @override
  String get accountManageTitle => 'Zarządzaj kontami';

  @override
  String get accountSwitchFailed =>
      'Nie udało się przełączyć kont. Spróbuj ponownie.';

  @override
  String get profileTabMenuSwitchAccounts => 'Przełącz konta';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Ustaw status';

  @override
  String get statusOnlineStatusSection => 'Status online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Nieaktywny';

  @override
  String get statusDnd => 'Nie przeszkadzać';

  @override
  String get statusInvisible => 'Niewidoczny';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Dopóki nie zmienię';

  @override
  String get statusDontClear => 'Nie czyść';

  @override
  String get statusFor10Seconds => 'Przez 10 sekund';

  @override
  String get statusClearAfter10Seconds => '10 sekund';

  @override
  String get statusClearAfter15Minutes => '15 minut';

  @override
  String get statusClearAfter30Minutes => '30 minut';

  @override
  String get statusClearAfter1Hour => '1 godzina';

  @override
  String get statusClearAfter3Hours => '3 godziny';

  @override
  String get statusClearAfter4Hours => '4 godziny';

  @override
  String get statusClearAfter8Hours => '8 godzin';

  @override
  String get statusClearAfter24Hours => '24 godziny';

  @override
  String get statusClearAfter3Days => '3 dni';

  @override
  String get statusDndDescription =>
      'Nie będziesz otrzymywać powiadomień na komputerze';

  @override
  String get statusInvisibleDescription =>
      'Inni będą widzieć Twój status jako offline';

  @override
  String get customStatusSetTitle => 'Ustaw status niestandardowy';

  @override
  String get customStatusCurrentHint => 'Status niestandardowy';

  @override
  String get customStatusClear => 'Wyczyść status niestandardowy';

  @override
  String get customStatusPlaceholder => 'Co słychać?';

  @override
  String get customStatusChooseEmoji => 'Wybierz emoji';

  @override
  String get customStatusClearAfter => 'Wyczyść po';

  @override
  String get customStatusSave => 'Zapisz';

  @override
  String get accountActive => 'Aktywne konto';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get suspendedTemporaryTitle => 'Konto zawieszone';

  @override
  String get suspendedBannedTitle => 'Konto zablokowane';

  @override
  String get suspendedClosedTitle => 'Konto zamknięte';

  @override
  String get suspendedWhatHappened => 'Co się stało';

  @override
  String get suspendedWhy => 'Dlaczego';

  @override
  String get suspendedHowWeDecided => 'Jak podjęliśmy decyzję';

  @override
  String get suspendedHowToAppeal => 'Jak się odwołać';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Komentarz naszego zespołu: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Identyfikator decyzji: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Zasada: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email i podaj swoją nazwę użytkownika.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email do $deadline. Podaj identyfikator decyzji i swoją nazwę użytkownika. Odwołania są bezpłatne, a każde z nich rozpatruje człowiek.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email do $deadline. Jeśli możesz, napisz z adresu e-mail przypisanego do Twojego konta i podaj identyfikator decyzji. Odwołania są bezpłatne, a każde z nich rozpatruje człowiek.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Aby poprosić nas o usunięcie konta i danych, napisz na adres $email z adresu przypisanego do Twojego konta.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Aby poprosić nas o usunięcie konta i danych, napisz na adres $email i podaj swoją nazwę użytkownika.';
  }

  @override
  String get suspendedBackToLogin => 'Powrót do logowania';

  @override
  String get forgotPasswordTitle => 'Nie pamiętasz hasła?';

  @override
  String get forgotPasswordDescription =>
      'Wpisz swój adres e-mail, a wyślemy Ci link do zresetowania hasła.';

  @override
  String get forgotPasswordSubmit => 'Wyślij link do resetowania';

  @override
  String get forgotPasswordSentTitle => 'Sprawdź pocztę';

  @override
  String get forgotPasswordSentDescription =>
      'Wysłaliśmy instrukcje resetowania hasła na Twój adres e-mail. Sprawdź skrzynkę odbiorczą i kliknij link, aby zresetować hasło.';

  @override
  String get forgotPasswordBackToLogin => 'Powrót do logowania';

  @override
  String get resetPasswordTitle => 'Ustaw nowe hasło';

  @override
  String get resetPasswordDescription =>
      'Wpisz nowe hasło poniżej, aby zakończyć proces resetowania.';

  @override
  String get resetPasswordNewPassword => 'Nowe hasło';

  @override
  String get resetPasswordConfirm => 'Potwierdź nowe hasło';

  @override
  String get resetPasswordSubmit => 'Zresetuj hasło';

  @override
  String get resetPasswordMismatch => 'Hasła nie pasują do siebie.';

  @override
  String get recoverAccountTitle => 'Odzyskaj swoje konto';

  @override
  String get recoverAccountDescription =>
      'Wpisz swoją nazwę użytkownika i klucz odzyskiwania z zestawu odzyskiwania, a następnie wybierz nowe hasło.';

  @override
  String get recoverAccountNoKit =>
      'Nie masz zestawu do odzyskiwania? Poproś administratora tej instancji o link do zresetowania hasła.';

  @override
  String get recoveryKitTitle => 'Twój zestaw odzyskiwania';

  @override
  String get recoveryKitCreatedDescription =>
      'Jeśli zapomnisz hasła, ten zestaw będzie jedynym sposobem na powrót do konta. Przechowuj go w bezpiecznym miejscu, na przykład w menedżerze haseł lub jako wydrukowaną kopię.';

  @override
  String get recoveryKitReplacedDescription =>
      'Twój stary zestaw odzyskiwania danych już nie działa. Przechowaj ten nowy w bezpiecznym miejscu.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Twoje hasło zostało zresetowane. Twój stary zestaw odzyskiwania nie działa już. Przechowaj ten nowy w bezpiecznym miejscu.';

  @override
  String get recoveryKitWarning =>
      'Każdy, kto ma ten klucz, może zresetować Twoje hasło. Nigdy go nie udostępniaj.';

  @override
  String get recoveryKitKeyLabel => 'Klucz odzyskiwania';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Zestaw odzyskiwania $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Zapisz tę stronę w bezpiecznym miejscu. Jeśli zapomnisz hasła, możesz jej użyć, aby odzyskać dostęp do konta. Każda osoba posiadająca ten klucz odzyskiwania może zresetować Twoje hasło, dlatego nigdy go nie udostępniaj.';

  @override
  String get recoveryKitInstanceLabel => 'Instancja';

  @override
  String get recoveryKitCreatedAtLabel => 'Utworzono';

  @override
  String get recoveryKitQrCaption =>
      'Zeskanuj, aby otworzyć stronę odzyskiwania z wypełnionymi danymi.';

  @override
  String get recoveryKitStepsTitle => 'Jak odzyskać konto';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Przejdź do $recoverUrl lub zeskanuj kod QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Wpisz swoją nazwę użytkownika i ten klucz odzyskiwania.';

  @override
  String get recoveryKitStepPassword =>
      'Wybierz nowe hasło. Otrzymasz nowy zestaw odzyskiwania, a ten przestanie działać.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Kody zapasowe do uwierzytelniania dwuskładnikowego';

  @override
  String get recoveryKitBackupCodesNote =>
      'Każdy kod działa raz zamiast Twojej aplikacji uwierzytelniającej.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nie udało się załadować kodów zapasowych.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Dołącz moje kody zapasowe uwierzytelniania dwuskładnikowego do zapisanego obrazu';

  @override
  String get recoveryKitCopy => 'Kopiuj';

  @override
  String get recoveryKitCopied => 'Skopiowano klucz odzyskiwania';

  @override
  String get recoveryKitSaveImage => 'Zapisz obraz';

  @override
  String get recoveryKitSaved => 'Zapisano zestaw odzyskiwania';

  @override
  String get recoveryKitSavedToPhotos =>
      'Zapisano zestaw odzyskiwania w Zdjęciach';

  @override
  String get recoveryKitSaveFailed =>
      'Nie udało się zapisać zestawu odzyskiwania. Spróbuj ponownie lub skopiuj klucz.';

  @override
  String get recoveryKitAcknowledge =>
      'Przechowam mój zestaw odzyskiwania w bezpiecznym miejscu';

  @override
  String get recoveryKitCreateFailed =>
      'Nie udało się utworzyć zestawu odzyskiwania. Możesz go utworzyć później w ustawieniach konta.';

  @override
  String get recoveryKitSectionTitle => 'Zestaw odzyskiwania';

  @override
  String get recoveryKitSectionDescription =>
      'Pozwala zresetować hasło, jeśli je zapomnisz.';

  @override
  String get recoveryKitNone => 'Nie masz jeszcze zestawu odzyskiwania';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Utworzono $time';
  }

  @override
  String get recoveryKitCreate => 'Utwórz zestaw odzyskiwania';

  @override
  String get recoveryKitCreateNew => 'Utwórz nowy zestaw';

  @override
  String get recoveryKitReplaceTitle => 'Utworzyć nowy zestaw odzyskiwania?';

  @override
  String get recoveryKitReplaceDescription =>
      'Twój obecny zestaw przestanie działać, gdy tylko utworzysz nowy.';

  @override
  String get recoveryKitReminderTitle => 'Zapisz zestaw odzyskiwania';

  @override
  String get recoveryKitReminderBody =>
      'Twoje konto nie ma adresu e-mail. Jeśli zapomnisz hasła, zestaw odzyskiwania to jedyny sposób na powrót. Zajmie to tylko minutę.';

  @override
  String get registerUsernameSignInHint =>
      'Logujesz się tym identyfikatorem. Wybierz taki, który zapamiętasz.';

  @override
  String get registerUsernameTaken => 'Ta nazwa użytkownika jest już zajęta';

  @override
  String get registerUsernameAvailable => 'Ta nazwa użytkownika jest dostępna';

  @override
  String get claimAccountUsernameDescription =>
      'Zarejestruj swoje konto, wybierając nazwę użytkownika i hasło. Będziesz się logować za ich pomocą, więc wybierz takie, które zapamiętasz.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Twoje konto nie zostało jeszcze odebrane. Bez nazwy użytkownika i hasła nie będziesz mógł/mogła logować się z innych urządzeń i możesz stracić dostęp do swojego konta. Odbierz swoje konto teraz, aby je zabezpieczyć.';

  @override
  String get registerTitle => 'Utwórz konto';

  @override
  String get registerDisplayName => 'Nazwa wyświetlana (opcjonalnie)';

  @override
  String get registerDisplayNameHint => 'Jak inni mają Cię nazywać?';

  @override
  String get registerUsername => 'Nazwa użytkownika (opcjonalnie)';

  @override
  String get registerUsernameHint =>
      'Pozostaw puste, aby użyć losowej nazwy użytkownika';

  @override
  String get registerUsernameTagHint =>
      'Automatycznie zostanie dodany 4-cyfrowy tag, aby zapewnić unikalność';

  @override
  String get registerDateOfBirth => 'Data urodzenia';

  @override
  String get registerDateOfBirthDone => 'Gotowe';

  @override
  String get registerDateOfBirthNotSet => 'Nie ustawiono';

  @override
  String get registerMonth => 'Miesiąc';

  @override
  String get registerDay => 'Dzień';

  @override
  String get registerYear => 'Rok';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Akceptuję <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>',
      'terms': 'Akceptuję <terms>Warunki korzystania z usługi</terms>',
      'other': 'Akceptuję <privacy>Politykę prywatności</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Przyjmuję do wiadomości, że ta instancja nie toleruje niestosownych treści ani użytkowników dopuszczających się nadużyć, a jej administratorzy mogą usuwać treści i konta łamiące te zasady.';

  @override
  String get registerConfirmPassword => 'Potwierdź hasło';

  @override
  String get registerSubmit => 'Utwórz konto';

  @override
  String get registerHaveAccount => 'Masz już konto? ';

  @override
  String get registerPendingApproval =>
      'Twoja prośba o konto oczekuje na zatwierdzenie. Możesz się zalogować po zatwierdzeniu jej przez administratora.';

  @override
  String get registerClosed =>
      'Rejestracja jest obecnie zamknięta. Aby utworzyć konto, użyj linku rejestracyjnego od administratora.';

  @override
  String get passkeyNoCredentials =>
      'Nie znaleziono kluczy dostępu dla tej aplikacji. Zaloguj się zamiast tego za pomocą adresu e-mail i hasła.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'To urządzenie nie ma klucza dostępu do tego konta. Użyj urządzenia lub menedżera haseł, w którym go zapisano.';

  @override
  String get passkeyDeviceNotSupported =>
      'Klucze dostępu nie są obsługiwane na tym urządzeniu.';

  @override
  String get passkeyDomainNotAssociated =>
      'Klucze dostępu nie są skonfigurowane dla tej aplikacji. Zaloguj się zamiast tego za pomocą adresu e-mail i hasła.';

  @override
  String get passkeyTimeout =>
      'Uwierzytelnianie kluczem dostępu przekroczyło limit czasu. Spróbuj ponownie.';

  @override
  String get passkeyFailed =>
      'Nie udało się uwierzytelnić kluczem dostępu. Spróbuj ponownie.';

  @override
  String get errorUnableToCreateAccount =>
      'Nie można utworzyć konta. Spróbuj ponownie.';

  @override
  String get errorUnableToSignIn =>
      'Nie można się teraz zalogować. Spróbuj ponownie.';

  @override
  String get errorServiceUnavailable =>
      'Ta instancja jest tymczasowo niedostępna. Spróbuj ponownie za chwilę.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Nieprawidłowy adres e-mail lub hasło.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nieprawidłowa nazwa użytkownika lub hasło.';

  @override
  String get errorUnableToSendResetLink =>
      'Nie można wysłać linku resetującego. Spróbuj ponownie.';

  @override
  String get errorUnableToResetPassword =>
      'Nie można zresetować hasła. Spróbuj ponownie.';

  @override
  String get embedInviteJoin => 'Dołącz do społeczności';

  @override
  String get embedInviteGoTo => 'Przejdź do społeczności';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Członka',
      many: '$formattedCount Członków',
      few: '$formattedCount Członkowie',
      one: '$formattedCount Członek',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Nieznane zaproszenie';

  @override
  String get embedInviteUnknownSubtitle =>
      'Spróbuj poprosić o nowe zaproszenie.';

  @override
  String get embedInviteUnavailable => 'Zaproszenie niedostępne';

  @override
  String get embedInviteJoinGroup => 'Dołącz do grupy';

  @override
  String get embedInviteAlreadyJoined => 'Już dołączono';

  @override
  String get embedInviteDisabled => 'Zaproszenia wyłączone';

  @override
  String get embedInvitePaused =>
      'Zaproszenia do tej społeczności są wstrzymane.';

  @override
  String embedInvitePausedRaid(String productName) {
    return 'Aplikacja $productName wykryła potencjalny nalot, więc nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ta społeczność wstrzymała zaproszenia. Spróbuj ponownie później.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return 'Aplikacja $productName wykryła potencjalny nalot na tę społeczność. Zaproszenia są wstrzymane, więc nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get inviteAcceptTitle => 'Zaproszono Cię do dołączenia';

  @override
  String get inviteAcceptJoinButton => 'Dołącz do społeczności';

  @override
  String get inviteAcceptGoToButton => 'Przejdź do społeczności';

  @override
  String get inviteAcceptInvitesPaused => 'Zaproszenia wstrzymane';

  @override
  String get inviteAcceptNotFoundTitle => 'Zaproszenie nieprawidłowe';

  @override
  String get inviteAcceptNotFoundDescription =>
      'To zaproszenie może być nieaktualne lub nieprawidłowe.';

  @override
  String get invalidDeepLinkTitle => 'Nie można otworzyć linku';

  @override
  String get invalidDeepLinkDescription =>
      'Ten link może być uszkodzony, dostępny tylko w internecie lub możesz nie mieć do niego dostępu. Sprawdź link i spróbuj ponownie.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Przejdź do strony głównej';

  @override
  String get inviteAcceptJoinGroupButton => 'Dołącz do grupy';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Zostałeś zaproszony do grupy prywatnej przez $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'kogoś';

  @override
  String get mentionUnknownChannel => 'nieznany-kanał';

  @override
  String get channelAccessDeniedTitle => 'Brak dostępu do kanału';

  @override
  String get channelAccessDeniedDescription =>
      'Nie masz dostępu do kanału, na który wysłano tę wiadomość.';

  @override
  String get messageJumpLinkNoAccess => 'Brak dostępu';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Udostępniony motyw';

  @override
  String get embedThemeWebOnly =>
      'Motywy można importować tylko w przeglądarce lub na komputerze.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Wizjoner (dożywotni $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni $productName',
      one: '1 dzień $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodni $productName',
      one: 'tydzień $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesięcy $productName',
      one: 'miesiąc $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat $productName',
      one: 'rok $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Od $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Kliknij, aby odebrać prezent!';

  @override
  String get embedGiftAlreadyRedeemed => 'Już odebrano';

  @override
  String get embedGiftClaimAccountHelp =>
      'Dokończ rejestrację konta, aby odebrać ten prezent.';

  @override
  String get embedGiftClaim => 'Odbierz prezent';

  @override
  String get embedGiftClaimAccount =>
      'Dokończ rejestrację konta, aby odebrać prezent';

  @override
  String get embedGiftUnknownTitle => 'Nieznany prezent';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ten kod podarunkowy jest nieprawidłowy lub został już wykorzystany.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Odbierz swój prezent, aby aktywować subskrypcję $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ten prezent został już odebrany.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Tego prezentu nie można odebrać w aplikacji na iOS. Możesz go odebrać w aplikacji na komputer.';

  @override
  String get giftAcceptMaybeLater => 'Może później';

  @override
  String get giftRedeemedToast => 'Prezent odebrany!';

  @override
  String get giftRedeemInvalidTitle => 'Nieprawidłowy kod podarunkowy';

  @override
  String get giftRedeemInvalidMessage =>
      'Ten kod jest nieprawidłowy lub został już użyty.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Prezent już odebrany';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Ten kod został już wykorzystany.';

  @override
  String get giftRedeemNotFoundTitle => 'Nie znaleziono prezentu';

  @override
  String get giftRedeemNotFoundMessage => 'Ten kod nie istnieje.';

  @override
  String get giftRedeemFailedTitle => 'Nie udało się zrealizować prezentu';

  @override
  String get giftRedeemFailedMessage =>
      'Nie udało się odebrać tego prezentu. Spróbuj ponownie.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Nie można zrealizować tego prezentu';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Konta Visionary nie mogą odebrać prezentów Plutonium. Skopiuj link, aby udostępnić go znajomemu.';

  @override
  String get giftCopyLink => 'Kopiuj link do prezentu';

  @override
  String get privacySettings => 'Ustawienia prywatności';

  @override
  String get privacyDirectMessages => 'Wiadomości prywatne';

  @override
  String get privacyDirectMessagesDescription =>
      'Zezwalaj na wiadomości prywatne od innych członków tej społeczności';

  @override
  String get privacyBotDirectMessages => 'Wiadomości prywatne od botów';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Zezwalaj botom z tej społeczności na wysyłanie Ci wiadomości prywatnych';

  @override
  String get privacyMutualDmsDisabled =>
      'Administratorzy społeczności wyłączyli otrzymywanie wiadomości prywatnych wyłącznie od wzajemnych członków tej społeczności.';

  @override
  String get communityDebug => 'Debugowanie społeczności';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get notificationSettings => 'Ustawienia powiadomień';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Wycisz $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Wyciszenie społeczności zapobiega pojawianiu się wskaźników nieprzeczytanych i powiadomień, chyba że zostaniesz wspomniany.';

  @override
  String get notificationCommunitySettings =>
      'Ustawienia powiadomień społeczności';

  @override
  String get notificationAllMessages => 'Wszystkie wiadomości';

  @override
  String get notificationOnlyMentions => 'Tylko wzmianki';

  @override
  String get notificationNothing => 'Nic';

  @override
  String get notificationSuppressEveryone => 'Tłumacz @everyone i @here';

  @override
  String get notificationSuppressRoles => 'Tłumacz wszystkie wzmianki o rolach';

  @override
  String get notificationMobilePush => 'Powiadomienia push na telefonie';

  @override
  String get notificationOverrides => 'Indywidualne ustawienia powiadomień';

  @override
  String get notificationSelectChannel => 'Wybierz kanał lub kategorię';

  @override
  String get notificationOnlyAtMentions => 'Tylko wzmianki @';

  @override
  String get notificationMuteChannel => 'Wycisz kanał';

  @override
  String get notificationUnmuteChannel => 'Cofnij wyciszenie kanału';

  @override
  String get notificationUseCategoryDefault =>
      'Użyj domyślnych ustawień kategorii';

  @override
  String get notificationUseCommunityDefault =>
      'Użyj domyślnych ustawień społeczności';

  @override
  String get notificationNoCategory => 'Bez kategorii';

  @override
  String get dmMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get dmMuteConversation => 'Wycisz rozmowę prywatną';

  @override
  String get dmUnmuteConversation => 'Cofnij wyciszenie rozmowy prywatnej';

  @override
  String get dmPinDm => 'Przypnij rozmowę prywatną';

  @override
  String get dmUnpinDm => 'Odepnij rozmowę prywatną';

  @override
  String get dmAlwaysShowInSidebar => 'Zawsze pokazuj na pasku bocznym';

  @override
  String get dmRemoveFromAlwaysShown => 'Usuń z zawsze widocznych';

  @override
  String get dmCloseDm => 'Zamknij rozmowę prywatną';

  @override
  String get dmCloseDmConfirmTitle => 'Zamknij rozmowę prywatną';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Czy na pewno chcesz zamknąć swój DM z $username? Zawsze możesz go otworzyć ponownie później.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tej rozmowie?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Spowoduje to trwałe usunięcie wszystkich wiadomości wysłanych przez Ciebie w tej rozmowie. Tej operacji nie można cofnąć.';

  @override
  String get dmCopyChannelId => 'Kopiuj ID kanału';

  @override
  String get dmChannelIdCopied => 'Skopiowano ID kanału';

  @override
  String get dmCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get dmUserIdCopied => 'Skopiowano identyfikator użytkownika';

  @override
  String get dmViewProfile => 'Wyświetl profil';

  @override
  String get dmVoiceCall => 'Rozpocznij połączenie głosowe';

  @override
  String get incomingVoiceCallTitle => 'Przychodzące połączenie głosowe';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Odbierz';

  @override
  String get incomingVoiceCallDecline => 'Odrzuć';

  @override
  String get incomingVoiceCallLabel => 'Połączenie przychodzące';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignoruj';

  @override
  String get directVoiceCallNotEligible =>
      'Nie można rozpocząć tego połączenia. Spróbuj ponownie za chwilę.';

  @override
  String get voiceJoinCallFailed =>
      'Nie udało się połączyć z tym połączeniem. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nie udało się dołączyć do tego połączenia. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nie udało się zaktualizować tego połączenia na serwerze. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get dmAddNote => 'Dodaj notatkę';

  @override
  String get dmEditGroup => 'Edytuj grupę';

  @override
  String get dmInviteToCommunity => 'Zaproś do społeczności';

  @override
  String get dmBlock => 'Zablokuj';

  @override
  String get dmLeaveGroup => 'Opuść grupę';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Wysłano zaproszenie do społeczności $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Nie udało się wysłać zaproszenia. Spróbuj ponownie.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członkowie',
      one: '$count członek',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Na 15 minut';

  @override
  String get dmMuteFor30Min => 'Na 30 minut';

  @override
  String get dmMuteFor1Hour => 'Na 1 godzinę';

  @override
  String get dmMuteFor3Hours => 'Na 3 godziny';

  @override
  String get dmMuteFor4Hours => 'Na 4 godziny';

  @override
  String get dmMuteFor8Hours => 'Na 8 godzin';

  @override
  String get dmMuteFor24Hours => 'Na 24 godziny';

  @override
  String get dmMuteFor3Days => 'Na 3 dni';

  @override
  String get dmMuteForever => 'Dopóki nie włączę ponownie';

  @override
  String get dmPinGroupDm => 'Przypnij czat grupowy';

  @override
  String get dmUnpinGroupDm => 'Odepnij czat grupowy';

  @override
  String get dmUnnamedGroup => 'Grupa bez nazwy';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grupa użytkownika $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Zmień pseudonim znajomego';

  @override
  String get dmRemoveFriend => 'Usuń znajomego';

  @override
  String get dmAddFriend => 'Dodaj znajomego';

  @override
  String get dmAcceptFriendRequest => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get dmIgnoreFriendRequest => 'Ignoruj zaproszenie do znajomych';

  @override
  String get dmFriendRequestSent => 'Zaproszenie do znajomych wysłane';

  @override
  String get dmUnblock => 'Odblokuj';

  @override
  String get dmDebugUser => 'Debuguj użytkownika';

  @override
  String get dmDebugChannel => 'Debuguj kanał';

  @override
  String get dmDebugCategory => 'Debuguj kategorię';

  @override
  String get dmPinned => 'Przypięta rozmowa prywatna';

  @override
  String get dmUnpinned => 'Odpięto rozmowę prywatną';

  @override
  String get dmMuted => 'Wyciszony DM';

  @override
  String get dmUnmuted => 'Odblokowany DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Usuń znajomego';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Czy na pewno chcesz usunąć $username jako znajomego?';
  }

  @override
  String get dmBlockConfirmTitle => 'Zablokuj użytkownika';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Czy na pewno chcesz zablokować $username? Nie będzie mógł/mogła wysyłać Ci wiadomości ani próśb o znajomość.';
  }

  @override
  String get dmFriendRequestSentToast => 'Zaproszenie do znajomych wysłane';

  @override
  String get dmAddFriends => 'Dodaj znajomych';

  @override
  String get addFriendSheetTitle => 'Dodaj znajomego';

  @override
  String get addFriendUsernameLabel => 'Nazwa użytkownika znajomego';

  @override
  String get addFriendSendRequest => 'Wyślij zaproszenie';

  @override
  String get addFriendNoUserFound =>
      'Nie znaleziono użytkownika o tej nazwie użytkownika.';

  @override
  String get addFriendInvalidUsername =>
      'Wprowadź prawidłową nazwę użytkownika (Nazwa użytkownika#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Zaproszenie do znajomych wysłane';

  @override
  String get addFriendClaimTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get addFriendClaimDescription =>
      'Dokończ rejestrację konta, aby wysyłać zaproszenia do znajomych.';

  @override
  String get addFriendVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Musisz zweryfikować swój adres e-mail, zanim wyślesz zaproszenia do znajomych.';

  @override
  String get addFriendVerifyEmail => 'Zweryfikuj e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Oczekujące prośby o znajomość ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Wysłane prośby o znajomość ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Przychodzące zaproszenie do znajomych';

  @override
  String get addFriendOutgoingStatus => 'Zaproszenie do znajomych wysłane';

  @override
  String get addFriendViewProfile => 'Wyświetl profil';

  @override
  String get addFriendAccept => 'Akceptuj';

  @override
  String get addFriendIgnore => 'Ignoruj';

  @override
  String get addFriendAcceptTitle => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get addFriendIgnoreTitle => 'Ignoruj zaproszenie do znajomych';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Zaakceptować zaproszenie do znajomych od użytkownika $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Zignorować zaproszenie do znajomych od $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Anuluj zaproszenie';

  @override
  String get addFriendCancelRequestFailed =>
      'Nie udało się anulować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Ta osoba nie akceptuje teraz zaproszeń do znajomych.';

  @override
  String get addFriendUnblockFirst =>
      'Aby wysłać zaproszenie do znajomych, najpierw odblokuj tę osobę.';

  @override
  String get addFriendCannotSendToSelf =>
      'Nie możesz wysłać zaproszenia do znajomych do siebie.';

  @override
  String get addFriendAlreadyFriends =>
      'Ten użytkownik jest już na Twojej liście znajomych.';

  @override
  String get addFriendClaimToSend =>
      'Dokończ rejestrację, aby wysyłać zaproszenia do znajomych.';

  @override
  String get addFriendVerifyToSend =>
      'Zweryfikuj swój adres e-mail, zanim wyślesz zaproszenia do znajomych.';

  @override
  String get addFriendFriendsListFull =>
      'Twoja lista znajomych lub lista tej osoby jest pełna. Usuń kogoś i spróbuj ponownie.';

  @override
  String get addFriendSendFailedTitle =>
      'Nie udało się wysłać zaproszenia do znajomych';

  @override
  String get addFriendSendFailedMessage =>
      'Nie udało się wysłać zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Znajdź emoji swoich marzeń';

  @override
  String get emojiSearchEmpty =>
      'Brak emotikon pasujących do Twojego wyszukiwania';

  @override
  String get emojiAutocompleteDefaultLabel => 'Domyślne emoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'To domyślna emotka w $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Ten emoji pochodzi z tej społeczności. Możesz go używać wszędzie.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'To jest niestandardowe emoji ze społeczności.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'To jest niestandardowe emoji ze społeczności. Poproś autora o zaproszenie, aby móc używać tego emoji.';

  @override
  String get emojiInfoFromHeader => 'Ten emoji pochodzi z';

  @override
  String get emojiInfoDiscoverableCommunity => 'Widoczna w sekcji „Odkrywaj”';

  @override
  String get emojiInfoPrivateCommunity => 'Prywatna społeczność';

  @override
  String get emojiInfoVerifiedCommunity => 'Zweryfikowana społeczność';

  @override
  String get emojiFrequentlyUsed => 'Często używane';

  @override
  String get emojiTabGifs => 'GIF-y';

  @override
  String get emojiTabStickers => 'Naklejki';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Szukaj GIF-ów';

  @override
  String get gifPickerSearchKlipy => 'Szukaj Klipy';

  @override
  String get gifPickerSearchTenor => 'Szukaj Tenor';

  @override
  String get gifPickerFavorites => 'Ulubione';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Brak ulubionych GIF-ów';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Popularne GIF-y';

  @override
  String get gifPickerNoResultsTitle => 'Brak wyników wyszukiwania';

  @override
  String get gifPickerNoResultsDescription => 'Spróbuj innej frazy';

  @override
  String get gifPickerLoadFailedTitle => 'Nie udało się załadować GIF-ów';

  @override
  String get gifPickerLoadFailedBody =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get emojiCategoryPeople => 'Osoby';

  @override
  String get emojiCategoryNature => 'Natura';

  @override
  String get emojiCategoryFood => 'Jedzenie i picie';

  @override
  String get emojiCategoryActivity => 'Aktywności';

  @override
  String get emojiCategoryTravel => 'Podróże i miejsca';

  @override
  String get emojiCategoryObjects => 'Obiekty';

  @override
  String get emojiCategorySymbols => 'Symbole';

  @override
  String get emojiCategoryFlags => 'Flagi';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Odblokuj $emojiCount z $communityCount dzięki Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Nie pokazuj ponownie';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niestandardowych emotikon',
      one: '1 niestandardowa emotikona',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count społeczności',
      one: '1 społeczność',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Znajdź idealną naklejkę';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Brak dostępnych naklejek';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Dołącz do społeczności z naklejkami, aby używać ich tutaj.';

  @override
  String get stickerPickerEmptyHereTitle => 'Brak dostępnych naklejek';

  @override
  String get stickerPickerEmptyHereBody =>
      'W tej rozmowie nie ma dostępnych naklejek.';

  @override
  String get stickerPickerNoResultsTitle => 'Nie znaleziono naklejek';

  @override
  String get stickerPickerNoResultsBody =>
      'Spróbuj innego wyszukiwanego hasła.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Odblokuj $stickerCount z $communityCount dzięki Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naklejki',
      many: '$count naklejek',
      few: '$count naklejki',
      one: '1 naklejkę',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Ostrzeżenie o linku zewnętrznym';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Opuszczasz $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Linki zewnętrzne mogą być niebezpieczne. Prosimy o ostrożność.';

  @override
  String get externalLinkWarningDestinationUrl => 'Docelowy adres URL:';

  @override
  String get externalLinksSectionTitle => 'Linki zewnętrzne';

  @override
  String get externalLinksSectionDescription =>
      'Skonfiguruj sposób obsługi ostrzeżeń o linkach zewnętrznych.';

  @override
  String get externalLinkWarningTrustPrefix => 'Zawsze ufaj ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — pomiń to ostrzeżenie następnym razem';

  @override
  String get externalLinkVisitSite => 'Odwiedź stronę';

  @override
  String get externalLinkTrustAllLabel => 'Zawsze ufaj linkom zewnętrznym';

  @override
  String get externalLinkStripTrackingLabel =>
      'Usuwaj parametry śledzenia z adresów URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automatycznie usuwaj parametry śledzenia (takie jak utm_source, fbclid, gclid) z adresów URL w wysyłanych wiadomościach. Link zostanie oczyszczony, zanim dotrze do odbiorcy.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Ufać wszystkim linkom zewnętrznym?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Spowoduje to zaufanie do wszystkich linków zewnętrznych i pominięcie ostrzeżenia dla każdej domeny. Twoje istniejące zaufane domeny zostaną zastąpione. Jest to mniej bezpieczne.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Zaufaj wszystkim';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Przestać ufać wszystkim linkom?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Ostrzeżenia o linkach zewnętrznych będą ponownie wyświetlane. Zaufane domeny trzeba będzie dodawać pojedynczo.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Wyłącz zaufanie do wszystkich';

  @override
  String get externalLinkTrustedAllDescription =>
      'Wszystkie linki zewnętrzne są zaufane. Ostrzeżenia nie będą wyświetlane.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Masz $count zaufanych domen. Dodaj więcej, zaznaczając pole wyboru podczas odwiedzania linków zewnętrznych.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Po włączeniu żadne ostrzeżenia dotyczące linków zewnętrznych nie będą wyświetlane. Jest to mniej bezpieczne.';

  @override
  String get imageFileTooLarge =>
      'Plik obrazu jest za duży. Wybierz plik mniejszy niż 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animowane awatary wymagają Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animowane banery wymagają Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animowane AVIF nieobsługiwane';

  @override
  String get animatedAvifNotSupportedBody =>
      'Przycinanie i obracanie animowanych plików AVIF nie jest jeszcze obsługiwane. Jeśli przejdziesz dalej, plik zostanie przesłany w oryginalnej formie.';

  @override
  String get uploadAsIs => 'Prześlij jako jest';

  @override
  String get croppingAnimatedNotSupported =>
      'Przycinanie animowanych obrazów nie jest jeszcze obsługiwane. Użyty zostanie oryginalny plik.';

  @override
  String get cropAvatar => 'Przytnij awatar';

  @override
  String get cropBanner => 'Przytnij baner';

  @override
  String get skip => 'Pomiń';

  @override
  String get crop => 'Przytnij';

  @override
  String get cropTouchHint =>
      'Uszczypnij, aby powiększyć, przeciągnij, aby przesunąć';

  @override
  String get cropMouseHint =>
      'Przeciągnij rogi, aby zmienić rozmiar, przeciągnij wewnątrz, aby przesunąć';

  @override
  String get changeYourFluxerTag => 'Zmień swoją nazwę użytkownika';

  @override
  String get fluxerTagDescriptionBase =>
      'Nazwy użytkownika mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. W nazwach użytkownika wielkość liter nie ma znaczenia.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Nazwy użytkowników mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. Nazwy użytkowników nie rozróżniają wielkości liter. Możesz wybrać dowolny dostępny 4-cyfrowy tag od #0000 do #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Nazwy użytkowników mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. Nazwy użytkowników nie rozróżniają wielkości liter. Możesz wybrać dowolny dostępny 4-cyfrowy tag od #0001 do #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Od $min do $max znaków';
  }

  @override
  String get validationAllowedChars =>
      'Tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nazwa użytkownika jest już zajęta';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Nazwa użytkownika $username#$discriminator jest już zajęty. Kontynuowanie spowoduje automatyczne ponowne wylosowanie Twojego dyskryminatora.';
  }

  @override
  String get customTagIsTemporary => 'Niestandardowy tag jest tymczasowy';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Twój niestandardowy 4-cyfrowy tag jest dostępny tylko wtedy, gdy Twoja subskrypcja Plutonium jest aktywna. Kiedy Twoja subskrypcja wygaśnie $date, Twój tag zostanie przywrócony do losowo przypisanej liczby po 3-dniowym okresie karencji.';
  }

  @override
  String get customTagTemporaryBody =>
      'Twój niestandardowy 4-cyfrowy tag jest dostępny tylko przez czas trwania aktywnej subskrypcji Plutonium. Po wygaśnięciu subskrypcji, po 3-dniowym okresie karencji, Twój tag zostanie zastąpiony losowo przypisanym numerem.';

  @override
  String get iUnderstandContinue => 'Rozumiem, kontynuuj';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jeśli zapiszesz ten Nazwa użytkownika, Twój niestandardowy 4-cyfrowy tag zostanie zastąpiony losowym numerem po zakończeniu subskrypcji Plutonium. Jeśli Twoja subskrypcja nie zostanie odnowiona, będziesz mieć 3-dniowy okres karencji, zanim tag się zmieni.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Twój niestandardowy 4-cyfrowy tag (#$discriminator) jest aktywny podczas trwania subskrypcji Plutonium. Jeśli Twoja subskrypcja wygaśnie lub nie zostanie odnowiona po 3-dniowym okresie karencji, Twój tag zostanie zastąpiony losowym numerem.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Dostosuj swój 4-cyfrowy tag lub zachowaj go podczas zmiany nazwy użytkownika';

  @override
  String get fluxerTagUpdated => 'Nazwa użytkownika zaktualizowana';

  @override
  String get fluxerTagUpdateFailed =>
      'Nie udało się zaktualizować Nazwa użytkownika. Spróbuj ponownie.';

  @override
  String get continueAction => 'Dalej';

  @override
  String get profileCustomizationTitle => 'Dostosowywanie profilu';

  @override
  String get profileCustomizationDescription =>
      'Edytuj wygląd swojego profilu i zobacz podgląd na żywo';

  @override
  String get usernameLabel => 'Nazwa użytkownika';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Dokończ rejestrację konta, aby zmienić nazwę użytkownika';

  @override
  String get changeFluxerTag => 'Zmień nazwę użytkownika';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Dostosuj swój 4-cyfrowy tag (#$discriminator) do swoich potrzeb dzięki Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Zmień swoją nazwę użytkownika i 4-cyfrowy tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Twój niestandardowy tag (#$discriminator) jest powiązany z Twoją subskrypcją Plutonium i po jej wygaśnięciu zostanie zastąpiony losowym tagiem.';
  }

  @override
  String get displayNameLabel => 'Nazwa wyświetlana';

  @override
  String get pronounsLabel => 'Zaimki';

  @override
  String get avatarLabel => 'Awatar';

  @override
  String get changeAvatar => 'Zmień awatar';

  @override
  String get removeAvatar => 'Usuń awatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10 MB. Zalecane: 512×512 px';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get changeBanner => 'Zmień baner';

  @override
  String get removeBanner => 'Usuń baner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10 MB. Minimum: 960×540 px (16:9)';

  @override
  String get accentColorLabel => 'Kolor akcentu';

  @override
  String get accentColorDescription =>
      'Dostosowuje kolor obramowania i banera na Twoim profilu';

  @override
  String get aboutMeLabel => 'O mnie';

  @override
  String get aboutMeHelperText =>
      'Możesz używać linków, emoji i formatowania Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Odznaki';

  @override
  String get profileBadgesSettingsDescription =>
      'Wybierz, które odznaki inni widzą w twoim profilu.';

  @override
  String get profileBadgesSettingsEmpty => 'Nie masz jeszcze żadnych odznak.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Nie udało się wczytać twoich odznak.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Pokaż $badgeLabel w twoim profilu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Pokaż wszystkie odznaki';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count odznaki więcej, pokaż wszystkie',
      many: '+$count odznak więcej, pokaż wszystkie',
      few: '+$count odznaki więcej, pokaż wszystkie',
      one: '+$count odznaka więcej, pokaż wszystkie',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Widoczne tylko wtedy, gdy twoja odznaka Visionary jest widoczna i nie jest pokazywana jako subskrypcja.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Prywatność odznaki Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Kontroluj, jak Twoja odznaka Plutonium jest wyświetlana innym';

  @override
  String get hidePlutoniumBadgeLabel => 'Całkowicie ukryj odznakę Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Całkowicie ukryj swoją odznakę Plutonium przed innymi użytkownikami';

  @override
  String get hidePlutoniumPurchaseDate => 'Ukryj datę zakupu Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Ukryj datę zakupu Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Usuń datę pierwszego zakupu Plutonium z Twojej odznaki';

  @override
  String get maskVisionaryAsSubscription =>
      'Pokazuj Visionary jako subskrypcję';

  @override
  String get maskVisionaryDescription =>
      'Pokazuj Visionary jako zwykłą subskrypcję';

  @override
  String get hideVisionaryIdBadge => 'Ukryj odznakę Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Ukryj odznakę Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Usuń swoją odznakę Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass od $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Pokaż odznakę w moim profilu';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ukryj, od kiedy masz $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Ukryj, ile masz przepustek Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks. 10 MB. Zalecane: 512×512 px. Animowane awatary (GIF) wymagają Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Dostosuj swój profil za pomocą statycznego lub animowanego banera, aby się wyróżniał.';

  @override
  String get getPlutonium => 'Zdobądź Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'W tej wersji aplikacji nie można kupić Plutonium.';

  @override
  String get profilePreviewLabel => 'Podgląd';

  @override
  String get profilePreviewMessage => 'Wiadomość';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Członek $productName od';
  }

  @override
  String get unclaimedAccountTitle => 'Konto z niedokończoną rejestracją';

  @override
  String get unclaimedAccountDescription =>
      'Twoje konto nie zostało jeszcze odebrane. Bez adresu e-mail i hasła możesz stracić dostęp. Odbierz swoje konto teraz, aby je zabezpieczyć.';

  @override
  String get claimAccount => 'Dokończ rejestrację konta';

  @override
  String get profileTypeLabel => 'Typ profilu';

  @override
  String get profileTypeGlobal => 'Profil globalny';

  @override
  String get profileTypeGuildDescription =>
      'Edytujesz swój profil dla tej społeczności. Będzie on widoczny tylko w tej społeczności i zastąpi Twój profil globalny.';

  @override
  String get communityNicknameLabel => 'Pseudonim w społeczności';

  @override
  String get perGuildPremiumUpsellText =>
      'Dostosowywanie banera, koloru akcentu i biogramu dla poszczególnych społeczności wymaga Plutonium. Pseudonimy, awatary i zaimki w społecznościach są bezpłatne dla wszystkich. Animowane awatary wymagają Plutonium.';

  @override
  String get avatarModeInherit => 'Użyj profilu globalnego';

  @override
  String get avatarModeCustom => 'Użyj własnego obrazu';

  @override
  String get avatarModeUnset => 'Nie pokazuj';

  @override
  String get profileSavedToast => 'Profil zaktualizowany';

  @override
  String get sudoTitle => 'Zweryfikuj swoją tożsamość';

  @override
  String get sudoDescription => 'Ta akcja wymaga weryfikacji, aby kontynuować.';

  @override
  String get sudoAuthenticatorCode => 'Kod z aplikacji uwierzytelniającej';

  @override
  String get sudoMethodPassword => 'Hasło';

  @override
  String get sudoMethodTotp => 'Aplikacja uwierzytelniająca';

  @override
  String get sudoVerificationFailed =>
      'Weryfikacja nie powiodła się. Spróbuj ponownie.';

  @override
  String get sudoWrongPassword => 'Hasło jest nieprawidłowe. Spróbuj ponownie.';

  @override
  String get sudoEmailCodeSend => 'Wyślij mi kod e-mailem';

  @override
  String get sudoEmailCodeSent =>
      'Wysłaliśmy 6-cyfrowy kod na Twój adres e-mail.';

  @override
  String get sudoEmailCodeLabel => 'Kod z e-maila';

  @override
  String get sudoEmailCodeResend => 'Wyślij nowy kod';

  @override
  String get sudoSsoReauthHint =>
      'Zaloguj się ponownie, aby potwierdzić, że to Ty.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Zaloguj się ponownie';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Zaloguj się przez $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Zalogowano się na inne konto. Zaloguj się na konto, którego tu używasz.';

  @override
  String get sudoPasskeyUnavailable =>
      'Klucze dostępu z tej instancji nie działają w tej aplikacji. Użyj aplikacji uwierzytelniającej lub kodu zapasowego albo potwierdź w przeglądarce.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Zarządzaj swoim adresem e-mail, hasłem i ustawieniami konta';

  @override
  String get securitySectionTitle => 'Bezpieczeństwo';

  @override
  String get securitySectionDescription =>
      'Chroń swoje konto za pomocą uwierzytelniania dwuskładnikowego i kluczy dostępu';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Chroń swoje konto za pomocą uwierzytelniania dwuskładnikowego';

  @override
  String get securityLoginEmailSectionTitle => 'Ustawienia e-mail';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Zarządzaj adresem e-mail używanym do logowania się do $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adres e-mail';

  @override
  String get securityLoginNoEmailSet => 'Brak adresu e-mail';

  @override
  String get securityLoginChangeEmail => 'Zmień adres e-mail';

  @override
  String get securityLoginAddEmail => 'Dodaj adres e-mail';

  @override
  String get securityLoginReveal => 'Odkryj';

  @override
  String get securityLoginHide => 'Ukryj';

  @override
  String get securityLoginPasswordSectionTitle => 'Hasło';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Zmień hasło, aby zapewnić bezpieczeństwo konta';

  @override
  String get securityLoginCurrentPasswordLabel => 'Aktualne hasło';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Ostatnio zmieniono: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Ostatnio zmieniono: Nigdy';

  @override
  String get securityLoginNoPasswordSet => 'Brak ustawionego hasła';

  @override
  String get securityLoginChangePassword => 'Zmień hasło';

  @override
  String get securityLoginSetPassword => 'Ustaw hasło';

  @override
  String get passwordChangeTitle => 'Zmień hasło';

  @override
  String get passwordChangeIntroDescription =>
      'Wyślemy kod weryfikacyjny na Twój adres e-mail, aby potwierdzić Twoją tożsamość przed zmianą hasła.';

  @override
  String get passwordChangeStart => 'Rozpocznij';

  @override
  String get passwordChangeVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Wprowadź kod weryfikacyjny wysłany na Twój adres e-mail.';

  @override
  String get passwordChangeVerificationCode => 'Kod weryfikacyjny';

  @override
  String get passwordChangeVerify => 'Zweryfikuj';

  @override
  String get passwordChangeNewPasswordTitle => 'Ustaw nowe hasło';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Wprowadź poniżej nowe hasło.';

  @override
  String get passwordChangeNewPassword => 'Nowe hasło';

  @override
  String get passwordChangeConfirmPassword => 'Potwierdź nowe hasło';

  @override
  String get passwordChangeSubmit => 'Zmień hasło';

  @override
  String get passwordChangeSuccess => 'Hasło zmienione';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Hasła nie są zgodne';

  @override
  String get passwordChangeInvalidCode => 'Nieprawidłowy lub wygasły kod';

  @override
  String get emailChangeTitle => 'Zmień adres e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Wyślemy kody weryfikacyjne, aby potwierdzić Twoją tożsamość przed zmianą adresu e-mail.';

  @override
  String get emailChangeStart => 'Rozpocznij';

  @override
  String get emailChangeVerifyOriginalTitle => 'Zweryfikuj bieżący e-mail';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Wpisz kod weryfikacyjny wysłany na Twój bieżący adres e-mail.';

  @override
  String get emailChangeNewEmailTitle => 'Wprowadź nowy adres e-mail';

  @override
  String get emailChangeNewEmailDescription =>
      'Wpisz nowy adres e-mail, którego chcesz użyć.';

  @override
  String get emailChangeNewEmailLabel => 'Nowy e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Wyślij kod weryfikacyjny';

  @override
  String get emailChangeVerifyNewTitle => 'Zweryfikuj nowy e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Wpisz kod weryfikacyjny wysłany na Twój nowy adres e-mail.';

  @override
  String get emailChangeSuccess => 'Adres e-mail zmieniony';

  @override
  String get emailChangeInvalidCode => 'Nieprawidłowy lub wygasły kod';

  @override
  String get resend => 'Wyślij ponownie';

  @override
  String resendCountdown(int seconds) {
    return 'Wyślij ponownie (${seconds}s)';
  }

  @override
  String get verificationCode => 'Kod weryfikacyjny';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String get enable => 'Włącz';

  @override
  String get disable => 'Wyłącz';

  @override
  String get delete => 'Usuń';

  @override
  String get save => 'Zapisz';

  @override
  String get securityTfaSectionTitle => 'Uwierzytelnianie dwuskładnikowe';

  @override
  String get securityTfaSectionDescription =>
      'Dodaj dodatkową warstwę zabezpieczeń do swojego konta';

  @override
  String get securityTfaAuthenticatorApp => 'Aplikacja uwierzytelniająca';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Uwierzytelnianie dwuskładnikowe jest włączone';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Użyj aplikacji uwierzytelniającej do generowania kodów uwierzytelniania dwuskładnikowego';

  @override
  String get securityTfaBackupCodes => 'Kody zapasowe';

  @override
  String get securityTfaBackupCodesDescription =>
      'Wyświetlaj kody zapasowe do odzyskiwania konta i zarządzaj nimi';

  @override
  String get securityTfaViewCodes => 'Wyświetl kody';

  @override
  String get securityPasskeysSectionTitle => 'Klucze dostępu';

  @override
  String get securityPasskeysSectionDescription =>
      'Używaj kluczy dostępu do logowania bez hasła i uwierzytelniania dwuskładnikowego';

  @override
  String get securityPasskeysRegistered => 'Zarejestrowane klucze dostępu';

  @override
  String get securityPasskeysNone =>
      'Nie zarejestrowano żadnych kluczy dostępu';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'klucze dostępu',
      one: 'klucz dostępu',
    );
    return '$count $_temp0 zarejestrowane (maks. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Dodaj klucz dostępu';

  @override
  String securityPasskeysAdded(String date) {
    return 'Dodano: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Ostatnio użyto: $date';
  }

  @override
  String get securityPasskeysRename => 'Zmień nazwę';

  @override
  String get securityPasskeysDeleteTitle => 'Usuń klucz dostępu';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Czy na pewno chcesz usunąć klucz dostępu „$name”?';
  }

  @override
  String get securityPasskeyNameTitle => 'Nazwij klucz dostępu';

  @override
  String get securityPasskeyNameLabel => 'Nazwa klucza dostępu';

  @override
  String get securityPasskeyNameHint =>
      'np. YubiKey, iPhone, komputer służbowy';

  @override
  String get securityClaimTitle => 'Funkcje bezpieczeństwa';

  @override
  String get securityClaimDescription =>
      'Dokończ rejestrację konta, aby uzyskać dostęp do funkcji bezpieczeństwa, takich jak uwierzytelnianie dwuskładnikowe i klucze dostępu.';

  @override
  String get securityVerifyEmailRequired =>
      'Musisz zweryfikować swój adres e-mail, zanim będziesz mógł skonfigurować uwierzytelnianie dwuskładnikowe lub klucze dostępu.';

  @override
  String get totpEnableTitle => 'Skonfiguruj aplikację uwierzytelniającą';

  @override
  String get totpEnableDescription =>
      'Zeskanuj kod QR za pomocą swojej aplikacji uwierzytelniającej, aby wygenerować kody do uwierzytelniania dwuskładnikowego.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Wpisz 6-cyfrowy kod z aplikacji uwierzytelniającej';

  @override
  String get totpEnableSuccess =>
      'Uwierzytelnianie dwuskładnikowe zostało włączone';

  @override
  String get totpDisableTitle => 'Usuń aplikację uwierzytelniającą';

  @override
  String get totpDisableDescription =>
      'Wpisz 6-cyfrowy kod z aplikacji uwierzytelniającej, aby wyłączyć uwierzytelnianie dwuskładnikowe.';

  @override
  String get totpDisableSuccess => 'Uwierzytelnianie dwuskładnikowe wyłączone';

  @override
  String get backupCodesTitle => 'Kody zapasowe';

  @override
  String get backupCodesWarning =>
      'Jeśli stracisz dostęp do swojej aplikacji uwierzytelniającej i nie będziesz mieć tych kodów, zostaniesz na stałe zablokowany na swoim koncie. Pobierz je lub skopiuj teraz i przechowuj w bezpiecznym miejscu.';

  @override
  String get backupCodesCopy => 'Kopiuj';

  @override
  String get backupCodesCopied => 'Kody zapasowe skopiowane do schowka';

  @override
  String get backupCodesAcknowledge =>
      'Pobrałem lub skopiowałem moje kody zapasowe i przechowuję je w bezpiecznym miejscu.';

  @override
  String get backupCodesDone => 'Gotowe';

  @override
  String get dangerZoneSectionTitle => 'Strefa zagrożenia';

  @override
  String get dangerZoneSectionDescription =>
      'Nieodwracalne i destrukcyjne działania';

  @override
  String get dangerZoneDisableTitle => 'Wyłącz konto';

  @override
  String get dangerZoneDisableDescription =>
      'Tymczasowo wyłącz swoje konto. Możesz je ponownie aktywować, logując się.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Usuń swoje konto i dane osobowe. Możesz też usunąć swoje wiadomości.';

  @override
  String get dangerZoneDeleteIntro =>
      'Twoje konto, profil i dane osobowe zostaną usunięte. Wiadomości, których nie usuniesz, pozostaną tam, gdzie je wysłano, bez Twojej nazwy i profilu.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Usuń też moje wiadomości';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Usuwa wszystkie wiadomości wysłane przez Ciebie w rozmowach prywatnych, czatach grupowych i społecznościach razem z Twoim kontem.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Aby zachować kopię swoich danych, najpierw poproś o eksport w sekcji $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Usuń za 14 dni';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Możesz to anulować, logując się w ciągu tych 14 dni.';

  @override
  String get dangerZoneDeleteSchedule => 'Zaplanuj usunięcie';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Twoje konto zostanie usunięte po okresie oczekiwania ustalonym przez tę instancję. Zalogowanie się wcześniej anuluje usunięcie.';

  @override
  String get dangerZoneDeleteNow => 'Usuń teraz';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Usunąć konto teraz?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Twoje konto zostanie usunięte od razu i nie będzie można go odzyskać.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Twoja subskrypcja Plutonium jest rozliczana przez Apple. Usunięcie konta jej nie anuluje, więc najpierw anuluj ją w App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Twoja subskrypcja Plutonium jest rozliczana przez Google Play. Usunięcie konta jej nie anuluje, więc najpierw anuluj ją w Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Wyłączenie konta wyloguje Cię ze wszystkich sesji. Możesz ponownie aktywować konto w dowolnym momencie, logując się ponownie.';

  @override
  String get dangerZoneDeleteTitle => 'Usuń konto';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Nie można usunąć konta';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Jesteś właścicielem tych społeczności. Zanim usuniesz konto, usuń każdą z nich lub przekaż ją innemu członkowi.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Stuknij społeczność, aby otworzyć jej ustawienia. Opcja „Usuń społeczność” jest na samym dole. Aby ją przekazać, otwórz „Członkowie”, stuknij członka, stuknij trzy kropki w jego profilu i wybierz „Przekaż własność”.';

  @override
  String get claimAccountTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get claimAccountDescription =>
      'Dokończ rejestrację konta, dodając adres e-mail i hasło. Przed zakończeniem wyślemy kod weryfikacyjny, aby potwierdzić Twój adres e-mail.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Hasło';

  @override
  String get claimAccountSendCode => 'Wyślij kod';

  @override
  String get claimAccountVerifyDescription =>
      'Wpisz kod, który wysłaliśmy na Twój adres e-mail, aby go zweryfikować. Twoje hasło zostanie ustawione po potwierdzeniu kodu.';

  @override
  String get claimAccountSuccess =>
      'Rejestracja konta została pomyślnie ukończona';

  @override
  String get genericError => 'Wystąpił błąd';

  @override
  String get networkErrorMessage => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get invalidCode => 'Nieprawidłowy kod';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat temu',
      one: 'rok temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesięcy temu',
      one: 'miesiąc temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni temu',
      one: 'dzień temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: 'godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: 'minutę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodni temu',
      one: '1 tydzień temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count minut',
      one: 'za 1 minutę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count godzin',
      one: 'za godzinę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count dni',
      one: 'za 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count tygodni',
      one: 'za tydzień',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count miesięcy',
      one: 'za 1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count lat',
      one: 'za rok',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'przed chwilą';

  @override
  String get authorizedAppsTitle => 'Autoryzowane aplikacje';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Te aplikacje otrzymały dostęp do Twojego konta $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Brak autoryzowanych aplikacji';

  @override
  String get authorizedAppsEmptyDescription =>
      'Nie autoryzowano żadnych aplikacji do dostępu do Twojego konta.';

  @override
  String get authorizedAppsLoadError =>
      'Nie udało się wczytać autoryzowanych aplikacji';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autoryzowano $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Udzielone uprawnienia';

  @override
  String get authorizedAppsRevoke => 'Cofnij';

  @override
  String get authorizedAppsRevokeTitle => 'Cofnij dostęp aplikacji';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Czy na pewno chcesz cofnąć dostęp dla $appName? Ta aplikacja nie będzie już miała dostępu do Twojego konta.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Dostęp do podstawowych informacji profilowych (nazwa użytkownika, awatar itp.)';

  @override
  String get authorizedAppsScopeEmail => 'Wyświetl swój adres e-mail';

  @override
  String get authorizedAppsScopeGuilds =>
      'Wyświetl społeczności, do których należysz';

  @override
  String get authorizedAppsScopeConnections => 'Wyświetl połączone konta';

  @override
  String get authorizedAppsScopeBot =>
      'Dodaj bota do społeczności z żądanymi uprawnieniami';

  @override
  String get authorizedAppsScopeAdmin =>
      'Dostęp do punktów końcowych administracyjnych';

  @override
  String get applicationsTitle => 'Aplikacje';

  @override
  String get applicationsCreate => 'Utwórz aplikację';

  @override
  String get applicationsCreateSubmit => 'Utwórz';

  @override
  String get applicationsCreateClaimTooltip =>
      'Dokończ rejestrację konta, aby tworzyć aplikacje.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Przeczytaj dokumentację ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nie udało się załadować aplikacji';

  @override
  String get applicationsLoadErrorDescription =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get applicationsEmptyTitle => 'Brak aplikacji';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Utwórz swoją pierwszą aplikację, aby rozpocząć korzystanie z $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Utworzono $date';
  }

  @override
  String get applicationsName => 'Nazwa aplikacji';

  @override
  String get applicationsNameHint => 'Moja aplikacja';

  @override
  String get applicationsNameRequired => 'Nazwa aplikacji jest wymagana';

  @override
  String get applicationsBackToList => 'Wróć do listy';

  @override
  String get applicationsDetailLoadError =>
      'Nie udało się wczytać tej aplikacji';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Spróbuj ponownie lub wróć do listy aplikacji.';

  @override
  String get applicationsId => 'ID aplikacji';

  @override
  String get applicationsCopyId => 'Kopiuj ID';

  @override
  String get applicationsSecretsTitle => 'Sekrety i tokeny';

  @override
  String get applicationsSecretsDescription =>
      'Zachowaj je w bezpiecznym miejscu. Wygenerowanie nowych spowoduje przerwanie istniejących integracji.';

  @override
  String get applicationsClientSecret => 'Klucz tajny klienta';

  @override
  String get applicationsBotToken => 'Token bota';

  @override
  String get applicationsRegenerate => 'Wygeneruj ponownie';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Wygenerować nowy klucz tajny klienta?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Wygenerować ponownie token bota?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Wygenerowanie nowego klucza unieważni obecny. Zaktualizuj kod, który używa starej wartości.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Wygenerowanie nowego tokena unieważni obecny. Zaktualizuj cały kod, który używa starej wartości.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klucz tajny klienta został wygenerowany ponownie. Zaktualizuj kod, który używa starego klucza.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bota został wygenerowany ponownie. Zaktualizuj cały kod, który używa starego tokena.';

  @override
  String get applicationsRegenerateFailed =>
      'Nie udało się ponownie wygenerować klucza tajnego';

  @override
  String get applicationsInfoTitle => 'Informacje o aplikacji';

  @override
  String get applicationsInfoDescription =>
      'Podstawowe ustawienia i dozwolone identyfikatory URI przekierowania.';

  @override
  String get applicationsPublicBot => 'Bot publiczny';

  @override
  String get applicationsPublicBotDescription =>
      'Zezwól każdemu na zapraszanie tego bota do swoich społeczności.';

  @override
  String get applicationsRequireCodeGrant =>
      'Wymagaj przepływu OAuth2 z kodem autoryzacyjnym';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Wymaga identyfikatora URI przekierowania i kodu autoryzacji podczas zapraszania tego bota.';

  @override
  String get applicationsRedirectUris => 'URI przekierowania';

  @override
  String get applicationsAddRedirect => 'Dodaj przekierowanie';

  @override
  String get applicationsDeleteRedirect => 'Usuń URI przekierowania';

  @override
  String get applicationsBotProfileTitle => 'Profil bota';

  @override
  String get applicationsBotProfileDescription =>
      'Awatar, tag i szczegółowy profil Twojego bota.';

  @override
  String get applicationsBotAvatar => 'Awatar bota';

  @override
  String get applicationsUsernameRequired => 'Nazwa użytkownika jest wymagana';

  @override
  String get applicationsUsernameTooLong =>
      'Nazwa użytkownika może mieć maksymalnie 32 znaki';

  @override
  String get applicationsUsernameInvalid =>
      'Nazwa użytkownika może zawierać tylko litery, cyfry i podkreślenia';

  @override
  String get applicationsBotUsername => 'Nazwa użytkownika bota';

  @override
  String get applicationsDiscriminator => 'Dyskryminator';

  @override
  String get applicationsBotBio => 'Biogram bota';

  @override
  String get applicationsBotBioHint =>
      'Pomocny bot, który potrafi zdziałać cuda!';

  @override
  String get applicationsNoBotBanner => 'Brak baneru bota';

  @override
  String get applicationsFriendlyBot => 'Przyjazny bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Zezwól użytkownikom na wysyłanie temu botowi zaproszeń do znajomych, które będą wymagały ręcznego zatwierdzenia.';

  @override
  String get applicationsManualFriendApproval =>
      'Wymagaj ręcznego zatwierdzania zaproszeń do znajomych';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Zaproszenia do znajomych wysłane do tego bota wymagają ręcznego zatwierdzenia.';

  @override
  String get applicationsOauthBuilderTitle => 'Kreator adresu URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Utwórz adres URL autoryzacji z zakresami i uprawnieniami.';

  @override
  String get applicationsScopes => 'Zakresy autoryzacji';

  @override
  String get applicationsRedirectUri => 'URI przekierowania';

  @override
  String get applicationsSelectRedirectUri => 'Wybierz URI przekierowania';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI przekierowania jest wymagany, ponieważ ten bot wymaga przepływu OAuth2 z kodem autoryzacyjnym.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI przekierowania jest wymagany, jeśli używasz zakresów autoryzacji innych niż „bot”.';

  @override
  String get applicationsBotPermissions => 'Uprawnienia bota';

  @override
  String get applicationsAuthorizeUrl => 'Adres URL autoryzacji';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Wybierz zakresy autoryzacji oraz URI przekierowania, jeśli jest wymagany';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopiuj adres URL autoryzacji';

  @override
  String get applicationsCopiedUrl => 'Skopiowano adres URL do schowka';

  @override
  String get applicationsDangerTitle => 'Strefa zagrożenia';

  @override
  String get applicationsDangerSubtitle =>
      'Tej operacji nie można cofnąć. Usunięcie aplikacji spowoduje również usunięcie jej bota.';

  @override
  String get applicationsDangerHelper =>
      'Po usunięciu aplikacja i jej dane uwierzytelniające zostaną trwale usunięte.';

  @override
  String get applicationsDelete => 'Usuń aplikację';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Czy na pewno chcesz usunąć $name? Tej operacji nie można cofnąć. Wszystkie powiązane dane, w tym użytkownik bota, zostaną trwale usunięte.';
  }

  @override
  String get applicationsDeleteFailed => 'Nie udało się usunąć aplikacji';

  @override
  String get applicationsUpdated => 'Aplikację pomyślnie zaktualizowano';

  @override
  String get applicationsNoChanges => 'Brak zmian do zapisania';

  @override
  String get applicationsSearchBots => 'Aplikacje i boty';

  @override
  String get applicationsSearchBotsDescription =>
      'Twórz aplikacje i boty dla swojego konta oraz zarządzaj nimi';

  @override
  String get applicationsSearchInfoDescription =>
      'Edytuj podstawowe dane aplikacji i identyfikatory URI przekierowania';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Edytuj awatar, tag, biogram i baner bota oraz ustawienia zaproszeń do znajomych';

  @override
  String get applicationsSearchOauthDescription =>
      'Utwórz adres URL autoryzacji z zakresami, przekierowaniami i uprawnieniami bota';

  @override
  String get applicationsSearchSecretsDescription =>
      'Wyświetl i wygeneruj ponownie sekrety klienta i tokeny bota';

  @override
  String get applicationsSearchBotsKeyword => 'Boty';

  @override
  String get applicationsSearchDocumentation => 'Dokumentacja';

  @override
  String get blockedUsersTitle => 'Zablokowani użytkownicy';

  @override
  String get blockedUsersDescription =>
      'Zablokowani użytkownicy nie mogą wysyłać Ci zaproszeń do znajomych ani wiadomości prywatnych.';

  @override
  String get blockedUsersEmptyTitle => 'Brak zablokowanych użytkowników';

  @override
  String get blockedUsersEmptyDescription => 'Jeszcze nikogo nie zablokowano.';

  @override
  String get blockedUsersLoadError =>
      'Nie udało się załadować zablokowanych użytkowników';

  @override
  String get blockedUsersUnblock => 'Odblokuj';

  @override
  String get blockedUsersUnblockTitle => 'Odblokuj użytkownika';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Czy na pewno chcesz odblokować $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopiuj nazwę użytkownika';

  @override
  String get blockedUsersCopyId => 'Kopiuj ID użytkownika';

  @override
  String get userProfileLoadError => 'Nie udało się załadować profilu';

  @override
  String get userProfileLoading => 'Ładowanie profilu';

  @override
  String get userProfileRetry => 'Ponów próbę';

  @override
  String get userProfileMessage => 'Wiadomość';

  @override
  String get userProfileVoiceCall => 'Połączenie głosowe';

  @override
  String get userProfileVideoCall => 'Rozmowa wideo';

  @override
  String get userProfileEditProfile => 'Edytuj profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Pracownik $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Społeczność $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partner $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Łowca błędów $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Subskrybent $premiumProductFullName od $date';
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
    return 'Wizjoner $productName od $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Wizjonera #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Wspólni znajomi ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Wspólne społeczności ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Wspólni znajomi';

  @override
  String get userProfileMutualCommunitiesTitle => 'Wspólne społeczności';

  @override
  String get userProfileNoMutualFriends => 'Brak wspólnych znajomych.';

  @override
  String get userProfileNoMutualCommunities =>
      'Nie znaleziono wspólnych społeczności.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Pseudonim: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Otwórz rozmowę prywatną';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Zablokowałeś $username. Nie będziesz mógł wysyłać wiadomości, chyba że cofniesz blokadę.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Odblokuj';

  @override
  String get userProfileOpenDm => 'Otwórz rozmowę prywatną';

  @override
  String get userProfileNoteTitle => 'Notatka';

  @override
  String get userProfileNoteVisibility => '(widoczne tylko dla Ciebie)';

  @override
  String get userProfileNoteSave => 'Zapisz';

  @override
  String get userProfileNoteDelete => 'Usuń';

  @override
  String get userProfileMemberSince => 'Członek od';

  @override
  String get userProfileAboutMe => 'O mnie';

  @override
  String get userProfileRoles => 'Role';

  @override
  String get memberRoleAdd => 'Dodaj rolę';

  @override
  String memberRoleRemove(String roleName) {
    return 'Usuń rolę $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Ten użytkownik nie ma żadnych ról w tej społeczności.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Brak ról. Dodaj role w $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Brak dostępnych ról';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Obecnie w tej społeczności nie ma ról do przypisania, ale możesz utworzyć nową rolę w $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Ustawienia społeczności';

  @override
  String get guildSettingsRolesTab => 'Role';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Czas lokalny';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokalny czas w profilu';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Ustaw raz swoją strefę czasową, aby $productName mógł aktualizować przesunięcie względem UTC przy zmianach czasu letniego. Inne osoby widzą tylko Twoje przesunięcie względem UTC, a nie dokładny identyfikator strefy czasowej.';
  }

  @override
  String get profileLocalTimeEditButton => 'Edytuj czas lokalny profilu';

  @override
  String get profileLocalTimeTimezoneLabel => 'Strefa czasowa';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Wybierz strefę czasową, której $productName używa do obliczenia przesunięcia względem UTC przy wyświetlaniu Twojego czasu lokalnego w profilu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Szukaj stref czasowych';

  @override
  String get profileLocalTimeNotSet => 'Nie ustawiono';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Inni użytkownicy widzą tylko Twoją aktualną różnicę czasu względem UTC, gdy zdecydujesz się udostępnić lokalny czas w profilu. Nie widzą dokładnego identyfikatora strefy czasowej, takiego jak $timezoneIdentifierExample. $productName przechowuje ten identyfikator tylko po to, aby różnica czasu mogła być automatycznie aktualizowana wraz ze zmianą czasu letniego.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Wszyscy';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Zezwól każdemu, kto może wyświetlić Twój pełny profil, na sprawdzenie Twojego czasu lokalnego';

  @override
  String get profileLocalTimePrivacyFriends => 'Znajomi';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Zezwól znajomym na sprawdzenie Twojego czasu lokalnego';

  @override
  String get profileLocalTimePrivacyCommunityMembers =>
      'Członkowie społeczności';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Zezwól członkom społeczności, do których należysz, na sprawdzenie Twojego czasu lokalnego';

  @override
  String get userProfileSameTimeAsYou => 'Taka sama godzina jak u Ciebie';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration później niż u Ciebie';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration wcześniej niż u Ciebie';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      one: '1 godzina',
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
      other: '$hours godzin',
      one: '1 godzina',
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
  String get userProfileCopyUsername => 'Kopiuj nazwę użytkownika';

  @override
  String get userProfileCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get userProfileViewMainProfile => 'Wyświetl główny profil';

  @override
  String get userProfileViewCommunityProfile =>
      'Wyświetl profil w społeczności';

  @override
  String get userProfileBlockUser => 'Zablokuj użytkownika';

  @override
  String get userProfileUnblockUser => 'Odblokuj użytkownika';

  @override
  String get userProfileRemoveFriend => 'Usuń znajomego';

  @override
  String get userProfileBlockConfirmTitle => 'Zablokuj użytkownika';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Czy na pewno chcesz zablokować $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Odblokuj użytkownika';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Czy na pewno chcesz odblokować $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Usuń znajomego';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Czy na pewno chcesz usunąć $username z listy znajomych?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nie udało się zapisać notatki';

  @override
  String get userProfileChangeNickname => 'Zmień pseudonim';

  @override
  String get userProfileKick => 'Wyrzuć';

  @override
  String get userProfileBan => 'Zbanuj';

  @override
  String get userProfileTimeout => 'Czasowe ograniczenie';

  @override
  String get userProfileRemoveTimeout => 'Cofnij czasowe ograniczenie';

  @override
  String get userProfileTransferOwnership => 'Przekaż własność';

  @override
  String get userProfileReportMessage => 'Zgłoś wiadomość';

  @override
  String get userProfileReportUserProfile => 'Zgłoś profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Wyrzucić $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Czy na pewno chcesz wyrzucić $username? Może on/ona dołączyć ponownie z nowym zaproszeniem.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Usunąć wyciszenie?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Usunięcie wyciszenia pozwoli $username ponownie wysyłać wiadomości, reagować i dołączać do kanałów głosowych.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Przekazać własność?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Przekazać własność tej społeczności użytkownikowi $username? Jest to nieodwracalne i stracisz wszystkie uprawnienia właściciela.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Zbanuj $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Czas trwania bana';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Niestandardowy czas trwania (sekundy)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Dowolna wartość od $min do $max sekund';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Usuń historię wiadomości';

  @override
  String get userProfileBanDeleteNone => 'Nie usuwaj żadnych';

  @override
  String get userProfileBanDelete24h => 'Z ostatnich 24 godzin';

  @override
  String get userProfileBanDelete7d => 'Poprzednie 7 dni';

  @override
  String get userProfileBanReasonLabel => 'Powód (opcjonalnie)';

  @override
  String get userProfileBanReasonHint => 'Wpisz powód zbanowania';

  @override
  String get userProfileBanSubmit => 'Zbanuj członka';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Wycisz $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Czas trwania ograniczenia';

  @override
  String get userProfileTimeoutSubmit => 'Wycisz członka';

  @override
  String get userProfileNicknameLabel => 'Pseudonim';

  @override
  String get userProfileNicknameHint => 'Wpisz pseudonim';

  @override
  String get userProfileNicknameSave => 'Zapisz';

  @override
  String userProfileKickSuccess(String username) {
    return 'Wyrzucono $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Zbanowano $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Wyciszono $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Usunięto wyciszenie dla $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Pseudonim zaktualizowany';

  @override
  String get userProfileTransferSuccess => 'Własność przeniesiona';

  @override
  String get durationPermanent => 'Na stałe';

  @override
  String get duration60Seconds => '60 sekund';

  @override
  String get duration5Minutes => '5 minut';

  @override
  String get duration10Minutes => '10 minut';

  @override
  String get duration1Hour => '1 godzina';

  @override
  String get duration12Hours => '12 godzin';

  @override
  String get duration1Day => '1 dzień';

  @override
  String get duration3Days => '3 dni';

  @override
  String get duration5Days => '5 dni';

  @override
  String get duration1Week => '1 tydzień';

  @override
  String get duration2Weeks => '2 tygodnie';

  @override
  String get duration1Month => '1 miesiąc';

  @override
  String get durationCustom => 'Niestandardowe…';

  @override
  String typingIndicatorOne(String name) {
    return 'Pisze $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Piszą $name1 i $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Piszą $name1, $name2 i $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'Kilka osób pisze…';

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
      'Zbiera się garstka klawiaturowych wojowników...';

  @override
  String get typingIndicatorSymphony =>
      'Rozpoczyna się symfonia stukających klawiszy...';

  @override
  String get typingIndicatorFiesta => 'To tutaj pełnoprawna fiesta pisania';

  @override
  String get typingIndicatorApocalypse => 'Wow, to jakaś apokalipsa pisania';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Cieszymy się, że tu jesteś, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Witaj, $username! Rozgość się.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Witaj, $username! Miło Cię tu widzieć.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Witaj, $username! Dołącz, kiedy tylko zechcesz.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Cześć $username, fajnie, że jesteś!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Cześć, $username! Mamy nadzieję, że Ci się spodoba.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Cześć, $username, witamy na pokładzie!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Cieszymy się, że do nas dołączasz, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Witaj, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Witaj, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Witaj, $username! Cieszymy się, że tu jesteś.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Witaj, $username! Mamy nadzieję, że dobrze spędzisz tu czas.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Witaj, $username! Twoja następna rozmowa zaczyna się tutaj.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Witaj, $username. Cieszymy się, że tu jesteś.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Miło Cię widzieć, $username! Witaj.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Witaj, $username! Cieszymy się, że jesteś z nami.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Witaj, $username! Zaczynajmy.';
  }

  @override
  String get relativeTimeShortNow => 'teraz';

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
      other: '$count godz.',
      one: '1 godz.',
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
      other: '$count mies.',
      one: '1 mies.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Moje urządzenia';

  @override
  String get linkedDevicesDescription =>
      'Zobacz wszystkie urządzenia, które są aktualnie zalogowane na Twoim koncie. Wyloguj wszystkie sesje, których nie rozpoznajesz.';

  @override
  String get linkedDevicesCurrentDevice => 'Obecne urządzenie';

  @override
  String get linkedDevicesOtherDevices => 'Inne urządzenia';

  @override
  String get linkedDevicesEnterSelection => 'Wejdź w tryb zaznaczania';

  @override
  String get linkedDevicesExitSelection => 'Wyjdź z trybu zaznaczania';

  @override
  String get linkedDevicesSelectAll => 'Zaznacz wszystko';

  @override
  String get linkedDevicesClearSelection => 'Wyczyść zaznaczenie';

  @override
  String get linkedDevicesRevokeTooltip => 'Cofnij dostęp urządzenia';

  @override
  String get linkedDevicesSignOutAll =>
      'Wyloguj się ze wszystkich innych urządzeń';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyloguj $count urządzeń',
      one: 'Wyloguj 1 urządzenie',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyloguj $count urządzeń',
      one: 'Wyloguj 1 urządzenie',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Wyloguj się ze wszystkich innych urządzeń';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Spowoduje to wylogowanie zaznaczonych urządzeń z Twojego konta. Będziesz musiał/a ponownie zalogować się na tych urządzeniach.',
      one:
          'Spowoduje to wylogowanie zaznaczonego urządzenia z Twojego konta. Będziesz musiał/a ponownie zalogować się na tym urządzeniu.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Spowoduje to wylogowanie zaznaczonych urządzeń z Twojego konta. Będziesz musiał/a ponownie zalogować się na tych urządzeniach.';

  @override
  String get linkedDevicesSignOutConfirm => 'Dalej';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Będziesz musiał/a ponownie zalogować się na wszystkich wylogowanych urządzeniach';

  @override
  String get linkedDevicesLoadErrorTitle => 'Błąd sieci';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Mamy problem z połączeniem z kontinuum czasoprzestrzennym. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Urządzenia wylogowane',
      one: 'Urządzenie wylogowane',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nie udało się wylogować. Spróbuj ponownie.';

  @override
  String get linkedDevicesUnknownOs => 'Nieznany system operacyjny';

  @override
  String get linkedDevicesUnknownPlatform => 'Nieznana platforma';

  @override
  String get linkedDevicesViewDetails => 'Wyświetl szczegóły';

  @override
  String get linkedDevicesDetailsTitle => 'Szczegóły urządzenia';

  @override
  String get linkedDevicesDetailsDevice => 'Urządzenie';

  @override
  String get linkedDevicesDetailsClient => 'Klient';

  @override
  String get linkedDevicesDetailsLocation => 'Lokalizacja';

  @override
  String get linkedDevicesDetailsIp => 'Adres IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Ostatnio używany';

  @override
  String get linkedDevicesCurrentSession => 'Aktualna sesja';

  @override
  String get linkedDevicesUnknown => 'Nieznany';

  @override
  String get slowmodeStatusEnabled => 'Tryb wolny jest włączony';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Tryb wolny jest aktywny ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel, ale Cię nie obowiązuje.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel. Poczekaj przed wysłaniem kolejnej wiadomości.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel dla tego kanału.';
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
      'Nie możesz wysyłać wiadomości na tym kanale.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Ogłoszenia systemowe od zespołu $productName. Nie możesz tutaj odpowiadać.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Wysyłanie wiadomości w tej społeczności jest tymczasowo wstrzymane.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Masz nałożone czasowe ograniczenie. Wysyłanie wiadomości, dodawanie reakcji i korzystanie z połączeń głosowych są zablokowane do jego wygaśnięcia.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Musisz dokończyć rejestrację konta, aby wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Musisz zweryfikować swój adres e-mail, aby wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Twoje konto jest zbyt nowe, by wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Nie należysz do tej społeczności wystarczająco długo, aby wysyłać wiadomości.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Zweryfikuj e-mail';

  @override
  String get accountLimitedNotice =>
      'Wysyłanie wiadomości na Twoim koncie jest wstrzymane. Sprawdź e-mail i wykonaj jeden szybki krok, aby kontynuować.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Mój SMS nie dotarł';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Napisz na $supportEmail, a ktoś z naszego zespołu sprawdzi Twoje konto. Możesz też odpowiedzieć na e-mail, który Ci wysłaliśmy.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Kraj, w którym jesteś';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopiuj szczegóły';

  @override
  String get messagingPausedHelpEmailSupport => 'Napisz do pomocy';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID konta: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nazwa użytkownika: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto utworzone: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Kraj: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Te pliki są za duże, aby wysłać je razem';

  @override
  String get chatAttachmentDropToUpload => 'Upuść pliki, aby przesłać';

  @override
  String get chatAttachmentDropToSend => 'Upuść pliki, aby wysłać teraz';

  @override
  String get voiceMessageTitle => 'Wiadomość głosowa';

  @override
  String get voiceMessageHoldHint =>
      'Przytrzymaj, aby nagrać. Przeciągnij do kosza, aby usunąć, przesuń w górę, aby zablokować, lub puść, aby wysłać.';

  @override
  String get voiceMessageDiscard => 'Odrzuć wiadomość głosową';

  @override
  String get voiceMessageSend => 'Wyślij wiadomość głosową';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nie można rozpocząć nagrywania. Zezwól na dostęp do mikrofonu.';

  @override
  String get voiceMessageMicInUse =>
      'Opuść rozmowę głosową, aby nagrać wiadomość głosową.';

  @override
  String get voiceMessageRecordingFailed =>
      'Nagrywanie nie powiodło się. Spróbuj ponownie.';

  @override
  String get voiceMessageSendFailed =>
      'Nie udało się wysłać wiadomości głosowej. Spróbuj ponownie.';

  @override
  String get voiceMessagePlay => 'Odtwórz';

  @override
  String get voiceMessagePause => 'Wstrzymaj';

  @override
  String get voiceMessageSeekForward => 'Przewiń do przodu';

  @override
  String get voiceMessageSeekBackward => 'Przewiń do tyłu';

  @override
  String get chatAttachmentEditTitle => 'Edytuj załącznik';

  @override
  String get chatAttachmentFilenameLabel => 'Nazwa pliku';

  @override
  String get chatAttachmentDescriptionLabel => 'Opis';

  @override
  String get chatAttachmentDescriptionHint => 'Opcjonalny tekst alternatywny';

  @override
  String get chatAttachmentSpoilerLabel => 'Oznacz jako spoiler';

  @override
  String get chatAttachmentRemove => 'Usuń załącznik';

  @override
  String get chatAttachmentDownload => 'Pobierz';

  @override
  String get chatAttachmentDownloadedToast => 'Zapisano w zdjęciach';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nie udało się pobrać załącznika';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName potrzebuje dostępu do Twojej biblioteki zdjęć, aby zapisać ten załącznik.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Załącznik wygasł';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń ($count linii)',
      one: 'Rozwiń ($count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zwiń ($count linii)',
      one: 'Zwiń ($count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń ($count wierszy)',
      one: 'Rozwiń ($count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zwiń ($count wierszy)',
      one: 'Zwiń ($count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (pozostało $count linii)',
      one: '... (pozostała $count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (pozostało $count wierszy)',
      many: '... (pozostało $count wierszy)',
      few: '... (pozostały $count wiersze)',
      one: '... (pozostał $count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Wyświetl cały plik';

  @override
  String get chatTextualPreviewChangeLanguage => 'Zmień język';

  @override
  String get chatTextualPreviewSearchLanguage => 'Szukaj języka…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Podświetlanie składni';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Brak wyników';

  @override
  String get chatTextualPreviewMoreOptions => 'Więcej opcji';

  @override
  String get chatTextualPreviewWrapText => 'Zawijaj tekst';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Plik jest za duży do podglądu w tekście (limit $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Nie można załadować podglądu.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Zwykły tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiuj';

  @override
  String get chatAttachmentSourceGallery => 'Galeria';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Przeglądaj pliki';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Odkryj spoiler';

  @override
  String get matureMediaRevealButton => 'Odkryj';

  @override
  String get matureMediaRevealLabel => 'Odkryj multimedia wrażliwe';

  @override
  String get matureMediaAppLockedLabel =>
      'Multimedia wrażliwe są ukryte na iPhonie i iPadzie.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Multimedia wrażliwe są ukryte dla Twojego konta.';

  @override
  String get matureContentTitle => 'Treści dla dorosłych';

  @override
  String get matureCommunityTitle => 'Społeczność dla dorosłych';

  @override
  String get matureCategoryTitle => 'Kategoria dla dorosłych';

  @override
  String get matureChannelTitle => 'Kanał dla dorosłych';

  @override
  String get communityContentWarningTitle =>
      'Ostrzeżenie o treściach społeczności';

  @override
  String get categoryContentWarningTitle =>
      'Ostrzeżenie o treściach w kategorii';

  @override
  String get channelContentWarningTitle => 'Ostrzeżenie o treściach w kanale';

  @override
  String get defaultContentWarningBody => 'Zawiera treści wrażliwe.';

  @override
  String get matureCommunityBody =>
      'Ta społeczność jest oznaczona jako zawierająca treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureCategoryBody =>
      'Ta kategoria jest oznaczona jako zawierająca treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureChannelBody =>
      'Ten kanał jest oznaczony jako zawierający treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureVoiceChannelBody =>
      'Ten kanał głosowy jest oznaczony jako zawierający treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureLinkChannelBody =>
      'Ten kanał z linkami jest oznaczony jako zawierający treści dla dorosłych i może otwierać materiały, które mogą być nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ta społeczność dla dorosłych jest niedostępna dla Twojego konta.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ta kategoria dla dorosłych jest niedostępna dla Twojego konta.';

  @override
  String get matureChannelUnavailableBody =>
      'Ten kanał dla dorosłych nie jest dostępny dla Twojego konta.';

  @override
  String get matureContentAppLockedBody =>
      'Treści 18+ są wyłączone na iPhonie i iPadzie. Aby wyświetlać tutaj społeczności i kanały oznaczone jako 18+, otwórz Fluxer w przeglądarce lub na komputerze, przejdź do sekcji „Prywatność” w ustawieniach i włącz opcję „Zezwól na treści 18+ na iPhonie i iPadzie”.';

  @override
  String get matureMessageHiddenPreview => 'Wiadomość na kanale 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer nie jest dostępny na tym koncie';

  @override
  String get ageRangeUnderMinimumBody =>
      'Przedział wiekowy udostępniony przez Twoje Apple Account to poniżej 13 lat. Fluxer jest przeznaczony wyłącznie dla osób w wieku 13 lat i starszych.';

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
  String get matureContentProceedButton => 'Kontynuuj';

  @override
  String get matureContentUnderstandButton => 'Rozumiem';

  @override
  String get matureContentOpenLinkButton => 'Otwórz link';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Wiadomości prywatne od znajomych';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Wiadomości prywatne od innych osób';

  @override
  String get sensitiveContentGuildLabel => 'Wiadomości w kanałach społeczności';

  @override
  String get sensitiveContentFilterShow => 'Pokaż';

  @override
  String get sensitiveContentFilterBlur => 'Rozmyj';

  @override
  String get sensitiveContentFilterBlock => 'Zablokuj';

  @override
  String get sensitiveContentResetButton => 'Resetuj';

  @override
  String get sensitiveContentSaveButton => 'Zapisz';

  @override
  String get sensitiveContentAppLockedHint =>
      'Aby wybrać tutaj opcję „Pokaż”, otwórz Fluxer w przeglądarce lub na komputerze, przejdź do sekcji „Prywatność” w ustawieniach i włącz opcję „Zezwól na treści 18+ na iPhonie i iPadzie”.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plików',
      one: '1 pliku',
    );
    return 'Przesyłanie $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Wygasa $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Wygasa między $start a $end';
  }

  @override
  String get connectionsTitle => 'Połączenia';

  @override
  String connectionsDescription(String productName) {
    return 'Połącz zewnętrzne konta i domeny z profilem $productName. Zweryfikowane połączenia będą widoczne w Twoim profilu dla innych.';
  }

  @override
  String get connectionsEmptyTitle => 'Brak połączeń';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Połącz swoje konto Bluesky lub zweryfikuj własność domeny, aby wyświetlić je w profilu.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Zweryfikuj własność domeny, aby wyświetlić ją w profilu.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domena';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Dodaj połączenie Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Dodaj połączenie z domeną';

  @override
  String get connectionEdit => 'Edytuj';

  @override
  String get connectionRemove => 'Usuń';

  @override
  String get connectionVerifiedLabel => 'To połączenie zostało zweryfikowane.';

  @override
  String get connectionUnverifiedLabel =>
      'To połączenie nie zostało zweryfikowane.';

  @override
  String get connectionAddTitle => 'Dodaj połączenie';

  @override
  String get connectionTypeLabel => 'Typ połączenia';

  @override
  String get connectionHandleLabel => 'Nazwa użytkownika';

  @override
  String get connectionDomainLabel => 'Domena';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Masz już to połączenie.';

  @override
  String get connectionConnectBluesky => 'Połącz z Bluesky';

  @override
  String get connectionContinue => 'Dalej';

  @override
  String get connectionVerifyTitle => 'Zweryfikuj połączenie';

  @override
  String get connectionVerifyInstructions =>
      'Użyj poniższego rekordu, aby udowodnić własność domeny.';

  @override
  String get connectionDnsRecordTitle => 'Rekord DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Wartość';

  @override
  String get connectionCopyHost => 'Kopiuj hosta';

  @override
  String get connectionCopyValue => 'Kopiuj wartość';

  @override
  String get connectionCopied => 'Skopiowano!';

  @override
  String get connectionTokenFileTitle => 'Udostępnij plik tokenu';

  @override
  String get connectionTokenFileDescription =>
      'Pobierz **fluxer-verification** i umieść go w folderze **.well-known**, abyśmy mogli zweryfikować domenę.';

  @override
  String get connectionTokenFileDownload => 'Pobierz fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Plik zawiera token weryfikacyjny, który pobierzemy z **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Zapisz fluxer-verification';

  @override
  String get connectionVerifyButton => 'Zweryfikuj';

  @override
  String get connectionBack => 'Wstecz';

  @override
  String get connectionEditTitle => 'Edytuj połączenie';

  @override
  String get connectionEditDescription =>
      'Wybierz, kto może zobaczyć to połączenie w Twoim profilu.';

  @override
  String get connectionVisibilityEveryone => 'Wszyscy';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Zezwól każdemu na wyświetlanie tego połączenia w Twoim profilu';

  @override
  String get connectionVisibilityFriends => 'Znajomi';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Zezwól znajomym na wyświetlanie tego połączenia';

  @override
  String get connectionVisibilityCommunityMembers => 'Członkowie społeczności';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Zezwól członkom społeczności, do których należysz, na wyświetlanie tego połączenia';

  @override
  String get connectionRemoveTitle => 'Usuń połączenie';

  @override
  String get connectionRemoveDescription =>
      'Czy na pewno chcesz usunąć to połączenie? Tej akcji nie można cofnąć.';

  @override
  String get connectionRemoveConfirm => 'Usuń';

  @override
  String get connectionsLoadError => 'Nie udało się załadować połączeń';

  @override
  String get connectionsReorderError =>
      'Nie udało się zaktualizować kolejności';

  @override
  String get connectionInitiateFailed =>
      'Nie udało się rozpocząć weryfikacji. Spróbuj ponownie.';

  @override
  String get connectionVerifyFailed =>
      'Nie udało się zweryfikować. Sprawdź swój rekord DNS i spróbuj ponownie.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nie udało się rozpocząć autoryzacji Bluesky.';

  @override
  String get connectionUpdateFailed => 'Nie udało się zaktualizować połączenia';

  @override
  String get connectionRemoveFailed => 'Nie udało się usunąć połączenia';

  @override
  String get connectionTokenSavedToast => 'Zapisano fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'Nie udało się zapisać pliku';

  @override
  String get connectionEnterHandle => 'Wpisz nazwę użytkownika Bluesky.';

  @override
  String get connectionEnterDomain => 'Wpisz domenę.';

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
  String get lookAndFeelThemeSectionTitle => 'Motyw';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Wybierz między systemowym, ciemnym, węglowym lub jasnym wyglądem.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Szeroki zakres dynamiki';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontroluj sposób wyświetlania obrazów HDR na monitorach obsługujących HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Pełny zakres dynamiki';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Wyświetlaj obrazy HDR z pełną jasnością i zakresem kolorów.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardowy zakres';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Mapuj obrazy HDR do standardowego zakresu, zmniejszając szczytową jasność.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Tryb wyświetlania z szerokim zakresem dynamiki';

  @override
  String get lookAndFeelThemeDark => 'Ciemny motyw';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Ciemny (starszy) motyw';

  @override
  String get lookAndFeelThemeCoal => 'Węglowy motyw';

  @override
  String get lookAndFeelThemeLight => 'Jasny motyw';

  @override
  String get lookAndFeelThemeSystem => 'Motyw systemowy';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synchronizuj motyw na wszystkich urządzeniach';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Gdy włączone, zmiany motywu zostaną zsynchronizowane ze wszystkimi Twoimi urządzeniami. Gdy wyłączone, to urządzenie będzie używać własnego ustawienia motywu.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Motyw systemowy automatycznie wyłącza synchronizację, aby śledzić preferencje Twojego systemu na tym urządzeniu.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nie udało się zsynchronizować motywu z Twoim kontem. Spróbuj ponownie.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Kolory motywu';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Dostosuj poszczególne kolory motywu na tym urządzeniu.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Edytujesz: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronizacja z Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Używaj kolorów z Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Gdy ta opcja jest włączona, zmiany kolorów wprowadzone w Theme Studio na komputerze są stosowane na tym urządzeniu. Gdy jest wyłączona, to urządzenie zachowuje własne kolory.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Wysyłaj zmiany kolorów do Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Gdy ta opcja jest włączona, kolory zmienione tutaj są synchronizowane z Theme Studio na Twoich pozostałych urządzeniach. Gdy jest wyłączona, Theme Studio na komputerze zachowuje własne kolory.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Zmiany kolorów z Theme Studio na komputerze nie będą stosowane na tym urządzeniu.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Najważniejsze kolory';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jeśli masz ustawioną tapetę czatu, ten kolor nie będzie widoczny.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Zresetuj wszystkie kolory dla: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Zresetować kolory motywu?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Spowoduje to usunięcie Twoich własnych kolorów dla: $mode na tym urządzeniu.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marka i przyciski';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Czat i wiadomości';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Paski boczne i nawigacja';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Nagłówki';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'Osadzenia i wzmianki';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Akcenty i alerty';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Powierzchnie i kontrolki';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skalowanie czcionki czatu';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Dostosuj rozmiar czcionki w obszarze czatu.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Rozmiar czcionki czatu';

  @override
  String get lookAndFeelAppZoomTitle => 'Poziom powiększenia aplikacji';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Dostosuj poziom powiększenia aplikacji.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Tapeta czatu';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Wybierz tło dla czatu. Pozostanie na tym urządzeniu.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'To ustawienie pozostaje na tym urządzeniu';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Tapeta czatu jest zapisana tylko na tym urządzeniu i nie jest synchronizowana z innymi.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Domyślne';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Niestandardowy obraz';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Pole gwiazd';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Kolor $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradient $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Przyciemnij tapetę';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nie udało się ustawić tego obrazu jako tapety.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Wiadomości';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Wybierz sposób wyświetlania wiadomości na czatach.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Odstępy między grupami wiadomości';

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
      'Tryb wyświetlania wiadomości';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Wygodny';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Przestronny układ z wyraźnym wizualnym rozdzieleniem wiadomości.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Zwarty';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Pozwala wyświetlić jak najwięcej wiadomości dzięki minimalnym odstępom.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Ukryj awatary użytkowników';

  @override
  String get lookAndFeelInterfaceTitle => 'Interfejs';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Dostosuj wygląd i zachowanie interfejsu.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Wskaźniki pisania na liście kanałów';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Wybierz, jak wskaźniki pisania pojawiają się na liście kanałów, gdy ktoś pisze na kanale.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Wskaźnik pisania + awatary';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Pokaż wskaźnik pisania z awatarami użytkowników na liście kanałów';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Tylko wskaźnik pisania';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Pokaż tylko wskaźnik pisania bez awatarów';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Ukryte';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Nie pokazuj wskaźników pisania na liście kanałów';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Pokaż pisanie na wybranym kanale';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Gdy wyłączone (domyślnie), wskaźniki pisania nie będą pojawiać się na kanale, który aktualnie przeglądasz.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'ogólny';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Podpowiedzi klawiaturowe';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Kontroluj, czy podpowiedzi skrótów klawiaturowych pojawiają się w etykietkach.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Ukryj podpowiedzi klawiatury w etykietkach';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Gdy włączone, etykietki ze skrótami są ukryte w wyskakujących okienkach podpowiedzi.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Pasek boczny społeczności';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfiguruj sposób wyświetlania wiadomości bezpośrednich na pasku bocznym społeczności.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count społeczności są tymczasowo niedostępne z powodu awarii stabilizatora strumienia.',
      one:
          '1 społeczność jest tymczasowo niedostępna z powodu awarii stabilizatora strumienia.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Społeczność tymczasowo niedostępna';

  @override
  String get guildUnavailableDescription =>
      'Coś poszło nie tak. Pracujemy nad tym.';

  @override
  String get guildNotFoundTitle => 'To nie jest społeczność, której szukasz.';

  @override
  String get guildNotFoundDescription =>
      'Społeczność, której szukasz, mogła zostać usunięta lub możesz nie mieć do niej dostępu.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Społeczność $communityName jest obecnie dostępna tylko dla członków zespołu $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'tymczasowo niedostępne';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Zwiń DM do folderu';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Gdy włączone, nieprzeczytane wiadomości DM na pasku bocznym społeczności są zwijane do folderu na przycisku $productName. Kliknij przycisk $productName, będąc na stronie DM, aby rozwinąć lub zwinąć folder.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Otwieraj społeczności na ostatnim kanale';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Stuknięcie społeczności przenosi Cię bezpośrednio do ostatnio oglądanego w niej kanału. Przesuń w prawo, aby zobaczyć listę jej kanałów.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Lista kanałów';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kontroluj zachowanie wskaźnika nieprzeczytanych wiadomości dla wyciszonych kanałów na listach kanałów.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Pokaż wskaźnik nieprzeczytanych wiadomości na wyciszonych kanałach';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Gdy włączone, wyciszone kanały pokazują wyblakły wskaźnik nieprzeczytanych po lewej stronie. Wzmianki nadal pojawiają się niezależnie od tego ustawienia.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktywni teraz';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Kontroluj, jak funkcja Aktywni teraz pojawia się w całej aplikacji.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Pokaż sekcję „Aktywni teraz” na ekranie głównym';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Pokaż sekcję „Aktywni teraz” na ekranie głównym, aby łatwiej znaleźć znajomych uczestniczących w rozmowach głosowych. Zobaczysz podgląd, informacje o kanale i jego uczestnikach oraz możliwość szybkiego dołączenia.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Kontroluj widoczność ulubionych w całej aplikacji.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Gdy włączone, możesz oznaczać kanały jako ulubione, a pojawią się one w sekcji Ulubione. Gdy wyłączone, wszystkie elementy interfejsu związane z ulubionymi (przyciski, pozycje menu) zostaną ukryte. Twoje istniejące ulubione zostaną zachowane.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Gwiazdkuj kanały z nagłówka czatu, aby zachować je tutaj.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Twoja osobista przestrzeń do szybkiego dostępu do ulubionych kanałów, czatów i grup. Naciśnij gwiazdkę na dowolnym kanale, aby dodać go tutaj.';

  @override
  String get favoritesWelcomeTip =>
      'Nie dla Ciebie? Wyłącz to w dowolnym momencie.';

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
  String get favoritesCreateCategory => 'Utwórz kategorię';

  @override
  String get favoritesCategoryNameLabel => 'Nazwa kategorii';

  @override
  String get favoritesHideMutedChannels => 'Ukryj wyciszone kanały';

  @override
  String get favoritesShowMutedChannels => 'Pokaż wyciszone kanały';

  @override
  String get favoritesSetNickname => 'Ustaw pseudonim';

  @override
  String get favoritesNicknameLabel => 'Pseudonim';

  @override
  String get favoritesSaveNickname => 'Zapisz pseudonim';

  @override
  String get favoritesMoveToCategory => 'Przenieś do kategorii';

  @override
  String get favoritesUncategorized => 'Bez kategorii';

  @override
  String get favoritesOtherCategory => 'Inne';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Spowoduje to ukrycie wszystkich elementów interfejsu związanych z Ulubionymi, w tym przycisków i pozycji menu. Twoje istniejące Ulubione zostaną zachowane i można je ponownie włączyć w dowolnym momencie w Ustawienia > Zaawansowane > Wygląd.';

  @override
  String get favoritesDirectMessageSubtitle => 'Wiadomość prywatna';

  @override
  String get messagesMediaDisplayGroupTitle => 'Wyświetlanie';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Kontroluj sposób wyświetlania wiadomości, multimediów i innych treści.';

  @override
  String get messagesMediaMediaGroupTitle => 'Multimedia';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Dostosuj preferencje dotyczące rozmiaru multimediów i przycisków.';

  @override
  String get messagesMediaInputGroupTitle => 'Wprowadzanie';

  @override
  String get messagesMediaInputGroupDescription =>
      'Dostosuj ustawienia wprowadzania wiadomości.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Pasek boczny';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Skonfiguruj sposób wyświetlania paska bocznego społeczności.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Domyślnie ukrywaj wyciszone kanały';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automatycznie ukrywaj wyciszone kanały na pasku bocznym po dołączeniu do nowych społeczności';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Ukrywać wyciszone kanały domyślnie?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Kanały wyciszone w nowych społecznościach będą automatycznie ukrywane. Czy chcesz zastosować to ustawienie również do wszystkich istniejących społeczności?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Przestać domyślnie ukrywać wyciszone kanały?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Nowe społeczności, do których dołączysz, nie będą już automatycznie ukrywać wyciszonych kanałów. Czy chcesz również wyświetlać wyciszone kanały we wszystkich swoich istniejących społecznościach?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Zastosuj do wszystkich społeczności';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Pokaż we wszystkich społecznościach';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Tylko nowe społeczności';

  @override
  String get messagesMediaDisplaySectionTitle => 'Wyświetlanie multimediów';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Kontroluj sposób wyświetlania obrazów, filmów i innych multimediów. Wszystkie multimedia są przeskalowywane i konwertowane. Bardzo duże pliki, których nie można skompresować do podglądu, nie będą osadzane niezależnie od tych ustawień.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Po opublikowaniu jako linki do czatu';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Po przesłaniu bezpośrednio do $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Podglądy linków';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Kontroluj sposób podglądu linków do stron internetowych na czacie';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Pokaż osadzone treści i podglądy linków do stron';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakcje';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfiguruj reakcje emoji na wiadomości';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Pokazuj reakcje emoji na wiadomościach';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Treść spoilera';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Kontroluj sposób wyświetlania treści ze spoilerem';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Pokaż treść ze spoilerem';

  @override
  String get messagesMediaSpoilersOnClickName => 'Po kliknięciu';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Pokaż ukrytą treść po kliknięciu';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Na kanałach, które moderuję';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Zawsze pokazuj treść ze spoilerem na kanałach, na których masz uprawnienie „Zarządzaj wiadomościami”.';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Zawsze';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Zawsze pokazuj treści objęte spoilerem';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Preferencje rozmiaru multimediów';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Dostosuj maksymalny rozmiar wyświetlania multimediów osadzonych i załączonych. Mniejsze rozmiary zajmują mniej miejsca na ekranie, a większe pokazują więcej szczegółów.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Multimedia z linków (osadzone)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Przesłane załączniki';

  @override
  String get messagesMediaSizeCompactName => 'Kompaktowy (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Mniejszy rozmiar multimediów';

  @override
  String get messagesMediaSizeComfortableName => 'Wygodny (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Większy rozmiar multimediów z większą ilością szczegółów';

  @override
  String get messagesMediaGifsSectionTitle => 'Zachowanie GIF-ów';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Kontroluj sposób wstawiania GIF-ów do czatu';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Automatycznie wysyłaj GIF-y po wybraniu';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Przesyłanie z aparatu';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Wybierz, czy zdjęcia i filmy wykonane aparatem w aplikacji mają być przechowywane na Twoim urządzeniu';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Zapisz na urządzeniu';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Autouzupełnianie wyrażeń (autouzupełnianie dwukropkiem)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Kontroluj, co pojawia się w autouzupełnianiu wyrażeń po wpisaniu dwukropka. Dostosuj sugerowane podpowiedzi do swoich preferencji.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Pokaż domyślne emoji w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Pokaż niestandardowe emoji w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Pokaż naklejki w autouzupełnianiu wyrażeń';

  @override
  String get accessibilitySaturationTitle => 'Nasycenie';

  @override
  String get accessibilityVisualGroupTitle => 'Wygląd';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Zawsze podkreślaj linki';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Pokaż tekst alternatywny na obrazach';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Wyświetlaj tekst alternatywny pod obrazami, jeśli jest dostępny.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Przyciemnij przekreślony tekst';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Podgląd wiadomości DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Tryb podglądu wiadomości DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Wszystkie wiadomości';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Pokazuj podglądy wiadomości we wszystkich rozmowach prywatnych';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Tylko nieprzeczytane rozmowy prywatne';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Pokazuj podglądy wiadomości tylko dla rozmów prywatnych z nieprzeczytanymi wiadomościami';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Brak';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Nie pokazuj podglądów wiadomości na liście rozmów prywatnych';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Czytnik ekranu';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Kontroluj działanie $productName z czytnikami ekranu.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Ogłaszaj nowe wiadomości';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Czytniki ekranu będą ogłaszać nowe wiadomości, gdy tylko pojawią się w otwartym kanale. Dźwięki powiadomień pozostaną bez zmian.';

  @override
  String get accessibilityTtsGroupTitle => 'Synteza mowy';

  @override
  String get accessibilityTtsGroupDescription =>
      'Wybierz szybkość czytania tekstu.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Szybkość odtwarzania mowy';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Odtwórz próbkę';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Wycisz próbkę';

  @override
  String get accessibilityPreviewButtonLabel => 'Przycisk podglądu';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Tak wyglądają linki: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Podgląd użytkownika';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klawiatura';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Pokaż ramkę fokusu w polu tekstowym czatu';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Naciśnięcie klawisza Esc wyłącza tryb klawiatury';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Pokaż skróty menu kontekstowego';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Pytaj przed rozpoczęciem połączeń';

  @override
  String get accessibilityAnimationGroupTitle => 'Animacja';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Ograniczone animacje są włączone, więc animacje treści są domyślnie wstrzymane. Nadal możesz je włączyć, aby były odtwarzane.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Odtwarzaj animowane emoji';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Automatycznie odtwarzaj GIF-y';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Automatycznie odtwarzaj GIF-y, gdy aplikacja $productName jest aktywna';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Odtwarzanie mimo włączonego ograniczenia animacji.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Wstrzymano przez ustawienie ograniczenia animacji. Włącz, aby nadal odtwarzać animowane emoji.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Wstrzymano przez ustawienie ograniczenia animacji. Włącz, aby nadal odtwarzać GIF-y.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animacje naklejek';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferencje animacji naklejek';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Zawsze animuj';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Naklejki zawsze będą animowane';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animuj przy interakcji';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Naklejki będą się animować po naciśnięciu';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Naklejki będą się animować po najechaniu na nie lub interakcji z nimi';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nigdy nie animuj';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Naklejki nigdy się nie animują';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Animacja działa zawsze, mimo włączonego ograniczenia animacji.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Ograniczone animacje sprawiają, że naklejki animują się tylko po interakcji. Wybierz „zawsze animuj”, aby to zmienić.';

  @override
  String get accessibilityMotionGroupTitle => 'Ruch';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synchronizuj ustawienie ograniczenia animacji z systemem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Użyj systemowego ustawienia ograniczenia animacji na tym urządzeniu lub dostosuj je poniżej.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Ogranicz animacje';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Wyłącz animacje i przejścia. Obecnie sterowane ustawieniami systemowymi.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Wyłącz animacje i przejścia w całej aplikacji.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animowane emoji, GIF-y i naklejki pozostają pod Twoją kontrolą w karcie Animacja.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Rozpocząć rozmowę?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Czy na pewno chcesz rozpocząć to połączenie?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel =>
      'Rozpocznij połączenie';

  @override
  String get accessibilityTtsSampleDescription =>
      'Posłuchaj przykładowego zdania wypowiedzianego z wybraną prędkością.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktorze, jestem z przyszłości. Przybyłem tu wehikułem czasu, który pan wynalazł. Teraz potrzebuję pańskiej pomocy, żeby wrócić do roku 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Synteza mowy jest niedostępna na tym urządzeniu.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Odtwarzanie mowy nie powiodło się. Spróbuj ponownie lub sprawdź, czy wyjście audio działa.';

  @override
  String get ttsSubstitutionUnknownUser => 'nieznany użytkownik';

  @override
  String get ttsSubstitutionUnknownRole => 'nieznana rola';

  @override
  String get ttsSubstitutionUnknownChannel => 'nieznany kanał';

  @override
  String get ttsSubstitutionCodeBlock => 'blok kodu';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji „$emojiName”';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'ukośnik $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName mówi: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'W odpowiedzi użytkownikowi $replyAuthorName, $authorName mówi: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'wysłał(a) naklejkę';

  @override
  String get ttsSentAttachment => 'wysłał(a) załącznik';

  @override
  String ttsSentAttachments(int count) {
    return 'wysłano $count załączniki';
  }

  @override
  String get ttsSentEmbed => 'wysłał(a) załącznik';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author wysłał(a) $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Wysłano załącznik';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username: przypięto wiadomość w tym kanale.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username: dodano $userName do grupy.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username: dodano kogoś do grupy.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username: opuszczono grupę.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username: usunięto $userName z grupy.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username: usunięto kogoś z grupy.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username: zmieniono nazwę kanału na $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username: zmieniono nazwę kanału.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username: zmieniono ikonę kanału.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username: rozpoczęto połączenie.';
  }

  @override
  String get systemCallJoinTheCall => 'Dołącz do rozmowy';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username rozpoczął rozmowę, która trwała $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Pominięto połączenie od $username, które trwało $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Nie odebrałeś połączenia od $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'kilka sekund';

  @override
  String get systemCallDurationMinute => 'minutę';

  @override
  String get systemCallDurationOneYear => '1 rok';

  @override
  String get systemCallDurationOneMonth => '1 miesiąc';

  @override
  String get systemCallDurationOneWeek => '1 tydzień';

  @override
  String get systemCallDurationOneDay => '1 dzień';

  @override
  String get systemCallDurationOneHour => '1 godzina';

  @override
  String systemCallDurationYears(int count) {
    return '$count lat';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count miesięcy';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count tygodnie';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dni';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count godzin';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minut';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Zaktualizuj $productName, aby wyświetlić tę wiadomość.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Potwierdzenie połączenia głosowego';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Już jesteś połączony(a) z tym kanałem głosowym z $count innych urządzeń. Co chcesz zrobić?',
      one:
          'Już jesteś połączony(a) z tym kanałem głosowym z 1 innego urządzenia. Co chcesz zrobić?',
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
  String get voiceConnectionConfirmSwitch => 'Przełącz na to urządzenie';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Po prostu dołącz (zachowaj inne połączenia)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nic nie rób, nie chcę dołączyć';

  @override
  String get voiceJoinFailedTitle =>
      'Nie udało się dołączyć do rozmowy głosowej';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nie udało się rozłączyć Twoich innych urządzeń. Spróbuj ponownie za chwilę.';

  @override
  String get voiceChannelJoin => 'Dołącz do kanału głosowego';

  @override
  String get voiceCallJoin => 'Dołącz do rozmowy';

  @override
  String get voiceChannelJoinConnect => 'Dołącz do rozmowy głosowej';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nie masz uprawnień, aby dołączyć do tego kanału głosowego';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Dźwięk z mikrofonu, obraz z kamery i udostępniany ekran są szyfrowane end-to-end.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Dźwięk z mikrofonu, obraz z kamery i udostępniany ekran są szyfrowane end-to-end.';

  @override
  String get voiceChannelE2eeBroken =>
      'Szyfrowanie end-to-end jest niedostępne, ponieważ uczestnik tego kanału głosowego korzysta z nieobsługiwanego klienta.';

  @override
  String get voiceCallE2eeBroken =>
      'Szyfrowanie end-to-end jest niedostępne, ponieważ uczestnik tej rozmowy korzysta z nieobsługiwanego klienta.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ten klient musi zostać zaktualizowany przed dołączeniem do tej zaszyfrowanej rozmowy.';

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
      'Nie udało się uruchomić mikrofonu. Nadal jesteś w rozmowie.';

  @override
  String get voiceChannelStatusConnecting => 'Łączenie…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Urządzenie mobilne';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Komputer';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Wyciszony przez społeczność';

  @override
  String get voiceParticipantTooltipMuted => 'Wyciszony';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Uciszony przez społeczność';

  @override
  String get voiceParticipantTooltipDeafened => 'Dźwięk wyłączony';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Połączenie: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uczestników',
      one: '1 uczestnik',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Opuść';

  @override
  String get voiceControlMute => 'Wycisz';

  @override
  String get voiceControlUnmute => 'Cofnij wyciszenie';

  @override
  String get voiceControlDeafen => 'Wyłącz dźwięk';

  @override
  String get voiceControlUndeafen => 'Włącz dźwięk';

  @override
  String get voiceControlVideo => 'Wideo';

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
  String get voiceControlFlipCamera => 'Obróć kamerę';

  @override
  String get voiceControlScreenShare => 'Udostępnianie ekranu';

  @override
  String get voiceScreenShareNotificationText => 'Udostępniasz swój ekran.';

  @override
  String get voiceControlDisconnect => 'Rozłącz';

  @override
  String get voiceInChat => 'W czacie głosowym';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Nie udało się połączyć';

  @override
  String get voiceConnectionRetry => 'Spróbuj ponownie';

  @override
  String get voiceConnectionDismiss => 'Zamknij';

  @override
  String get voiceCallControlsSheetLabel => 'Sterowanie połączeniem głosowym';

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
  String get voiceConnectionDisconnected => 'Rozłączono';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mierzenie opóźnienia...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Przejdź do $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Zmień rozmiar paska bocznego';

  @override
  String get voiceConnectionTitle => 'Połączenie głosowe';

  @override
  String get voiceConnectionAdvancedStats => 'Zaawansowane';

  @override
  String get voiceShowCallAvatars => 'Pokaż awatary uczestników rozmowy';

  @override
  String get voiceShowConnectionId => 'Pokaż identyfikator połączenia';

  @override
  String get voiceAudioProcessing => 'Przetwarzanie dźwięku';

  @override
  String get voiceConnectionSessionSection => 'Sesja';

  @override
  String get voiceConnectionDurationLabel => 'Czas trwania';

  @override
  String get voiceConnectionParticipantsLabel => 'Uczestnicy';

  @override
  String get voiceConnectionNetworkSection => 'Sieć';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Wyślij';

  @override
  String get voiceConnectionReceiveLabel => 'Odbieranie';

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
  String get userAreaMuteMicrophone => 'Wycisz mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Włącz mikrofon';

  @override
  String get userAreaUserSettings => 'Ustawienia użytkownika';

  @override
  String get voiceParticipantMenuViewProfile => 'Wyświetl profil';

  @override
  String get voiceParticipantMenuReport => 'Zgłoś';

  @override
  String get voiceParticipantMenuFocus => 'Wyróżnij tę osobę';

  @override
  String get voiceParticipantMenuUnfocus => 'Wyłącz wyróżnienie';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Wycisz mikrofon w społeczności';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Wyłącz dźwięk w społeczności';

  @override
  String get voiceParticipantMenuUserVolume => 'Głośność użytkownika';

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
  String get voiceParticipantMenuStreamVolume => 'Głośność transmisji';

  @override
  String get voiceParticipantMenuStopStreaming => 'Zakończ transmisję';

  @override
  String get voiceControlChat => 'Czat';

  @override
  String get voiceCallViewModeLabel => 'Wyświetl';

  @override
  String get voiceCallViewModeGrid => 'Siatka';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Ustawienia głosu';

  @override
  String get voicePanelUseEarpieceLabel => 'Użyj słuchawki';

  @override
  String get voiceOutputRouteSpeaker => 'Głośnik';

  @override
  String get voiceOutputRouteEarpiece => 'Słuchawka';

  @override
  String get voiceOutputRouteHeadset => 'Słuchawki';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Zmień wyjście audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Pokaż tylko wideo';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Pokaż tylko uczestników z włączoną kamerą.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Pokaż moją kamerę';

  @override
  String get voicePrioritizeSpeakersLabel =>
      'Dawaj pierwszeństwo osobom mówiącym';

  @override
  String get voiceTextChatShow => 'Pokaż czat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanymi wiadomościami',
      one: '$count nieprzeczytaną wiadomością',
    );
    return 'Pokaż czat z $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Uprawnienia do kamery są wymagane do przesyłania wideo.';

  @override
  String get voiceMicPermissionRequired =>
      'Zezwól na dostęp do mikrofonu, aby wyłączyć wyciszenie w tej rozmowie.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nie udało się rozpocząć udostępniania ekranu. Spróbuj ponownie.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Odmówiono uprawnień do udostępniania ekranu.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Udostępnianie ekranu nie jest dostępne na tym urządzeniu.';

  @override
  String get voiceWatchStream => 'Oglądaj transmisję';

  @override
  String get voiceStopWatching => 'Zatrzymaj oglądanie';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Przestań obserwować bieżący strumień';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Pełny ekran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Wyjdź z pełnego ekranu';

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
    return 'Powiększenie $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Nadajesz';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Twój strumień jest na żywo dla uczestników.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Wideo od zablokowanej osoby';

  @override
  String get voiceLiveBadge => 'Na żywo';

  @override
  String get dmVoiceViewCall => 'Wyświetl połączenie';

  @override
  String get dmVoiceCallFullScreen => 'Pełny ekran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Otwórz rozmowę na pełnym ekranie';

  @override
  String get dmVoiceStripStatusConnecting => 'Łączenie…';

  @override
  String get dmVoiceStripStatusInCall => 'W trakcie rozmowy';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Połączenie głosowe';

  @override
  String get dmVoiceCallBarConnecting => 'Łączenie…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Połączenie bezpośrednie';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Rozmowa grupowa';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problem z głosem';

  @override
  String get dmVoiceFullscreenTitle => 'Głos';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Połączono głosowo';

  @override
  String get notificationsPageTitle => 'Powiadomienia';

  @override
  String get notificationsFilterUnreads => 'Nieprzeczytane';

  @override
  String get notificationsFilterMentions => 'Wzmianki';

  @override
  String get notificationsBookmarksTooltip => 'Zakładki';

  @override
  String get notificationsMentionFilterTooltip => 'Filtruj wzmianki';

  @override
  String get notificationsMentionFiltersTitle => 'Filtry wzmianek';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Uwzględnij wzmianki @everyone i @here';

  @override
  String get notificationsMentionIncludeRoles => 'Uwzględnij wzmianki ról';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Uwzględnij wszystkie wzmianki w społecznościach';

  @override
  String get notificationsNoUnreadTitle => 'Brak nieprzeczytanych wiadomości';

  @override
  String get notificationsNoUnreadBody => 'Wszystko nadrobione.';

  @override
  String get notificationsNoMentionsTitle => 'Brak ostatnich wzmianek';

  @override
  String get notificationsNoMentionsBody =>
      'Wszystkie wzmianki o Tobie pojawią się tutaj przez 7 dni.';

  @override
  String get notificationsMentionsEndTitle => 'To już wszystko';

  @override
  String get notificationsMentionsEndBody =>
      'Widziałeś wszystkie swoje ostatnie wzmianki. Nie martw się, wkrótce pojawią się kolejne.';

  @override
  String get notificationsJump => 'Przejdź';

  @override
  String get notificationsRemoveMentionTooltip => 'Usuń wzmiankę';

  @override
  String get notificationsViewAllUnread => 'Wyświetl wszystkie nieprzeczytane';

  @override
  String get notificationsMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get notificationsExpand => 'Rozwiń';

  @override
  String get notificationsCollapse => 'Zwiń';

  @override
  String get notificationsMessageUnavailable =>
      'Nie można załadować tej wiadomości.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author wspomniał(a) o Tobie w $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author odpowiedział(a) Ci w $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author wspomniał(a) o Tobie:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author odpowiedział(a) Ci:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Odpowiedz';

  @override
  String get notificationsRecentActivity => 'Ostatnia aktywność';

  @override
  String get notificationsRemoveNotification => 'Usuń powiadomienie';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining znaków pozostało';
  }

  @override
  String get characterCounterTooLong => 'Wiadomość jest za długa';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Wiadomości mogą mieć maksymalnie $maxLengthString znaków. Skróć tę wiadomość, aby ją wysłać.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining znaków pozostało. Uzyskaj $productName, aby pisać do $premiumMaxLength znaków.';
  }

  @override
  String get chatMessageFailedToSend => 'Nie udało się wysłać wiadomości';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nie udało się wysłać wiadomości. Stuknij, aby zobaczyć opcje.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Twoja wiadomość nie mogła zostać dostarczona. Zazwyczaj dzieje się tak, ponieważ nie dzielisz społeczności z odbiorcą lub odbiorca akceptuje wiadomości bezpośrednie tylko od znajomych. Może być również konieczne dostosowanie własnych ustawień prywatności wiadomości bezpośrednich w $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Nie udało się dostarczyć Twojej wiadomości. Aby wysyłać wiadomości prywatne, musisz dokończyć rejestrację konta.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Nie udało się dostarczyć Twojej wiadomości. Aby wysyłać wiadomości, musisz dokończyć rejestrację konta.';

  @override
  String get chatSendFailureContentBlocked =>
      'Nie udało się dostarczyć Twojej wiadomości, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z pomocą techniczną.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Nie udało się dostarczyć Twojej wiadomości, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z administratorami tej instancji.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Twoja wiadomość nie mogła zostać dostarczona, ponieważ zawiera dojrzałe emoji lub naklejki, które nie są dozwolone w tym kontekście.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Tylko Ty możesz zobaczyć tę wiadomość.';

  @override
  String get chatClientSystemDismiss => 'Zamknij';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikacja';

  @override
  String get privacyDashboardProfilePrivacySection => 'Prywatność profilu';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Znajomi i wiadomości prywatne';

  @override
  String get privacyDashboardActivitySharingSection =>
      'Udostępnianie aktywności';

  @override
  String get privacyDashboardSensitiveContentSection => 'Treści wrażliwe';

  @override
  String get privacyDashboardDataExportSection => 'Eksport danych';

  @override
  String get privacyDashboardDataDeletionSection => 'Usuwanie danych';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Kto może zobaczyć Twój pełny profil';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Znajomi i wszystkie społeczności';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Twój pełny profil jest widoczny dla znajomych i wszystkich w Twoich społecznościach';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Tylko znajomi i małe społeczności';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Twój pełny profil jest widoczny dla znajomych i członków Twoich społeczności liczących do 200 osób';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Tylko znajomi';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Twój pełny profil jest widoczny tylko dla znajomych';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Zaproszenia do znajomych';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Wszyscy';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Znajomi znajomych';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Członkowie społeczności';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Wiadomości prywatne';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Zezwól na wiadomości prywatne od członków społeczności';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Zezwól na wiadomości prywatne od botów społeczności';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Połączenia przychodzące';

  @override
  String get privacyDashboardAllowedCallers => 'Dozwolone osoby dzwoniące';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokuj wszystkie przychodzące połączenia';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Zezwalaj na połączenia tylko od znajomych (zalecane)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Zezwól znajomym oraz dodatkowym grupom, które wybierzesz';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Zezwól każdemu na dzwonienie do Ciebie, nawet nieznajomym';

  @override
  String get privacyDashboardAdditionalGroups => 'Dodatkowe grupy';

  @override
  String get privacyDashboardRingBehavior => 'Zachowanie dzwonka';

  @override
  String get privacyDashboardSilentCalls => 'Ciche połączenia od wszystkich';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Kto może dodawać Cię do czatów grupowych';

  @override
  String get privacyDashboardAllowedInvites => 'Dozwolone zaproszenia';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Nikt nie może dodawać Cię do czatów grupowych bez Twojej zgody';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Zezwalaj znajomym na dodawanie Cię bez pytania (zalecane)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Zezwól znajomym i dodatkowym grupom na dodawanie Cię';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Zezwól każdemu na dodawanie Cię do czatów grupowych bez pytania';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Aktywność głosowa w sekcji „Aktywni teraz”';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Udostępniaj znajomym swoją aktywność głosową';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Udostępnić aktywność głosową wszystkim znajomym?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Zatrzymać udostępnianie aktywności głosowej wszystkim znajomym?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Za chwilę zaczniesz udostępniać swoją aktywność głosową wszystkim znajomym, także tym przyszłym. Spowoduje to wysłanie aktualizacji do wszystkich i będzie można to zmienić dopiero za 24 godziny.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Za chwilę przestaniesz udostępniać swoją aktywność głosową wszystkim znajomym, także tym przyszłym. Spowoduje to wysłanie aktualizacji do wszystkich i będzie można to zmienić ponownie dopiero za 24 godziny.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Tak, udostępnij wszystkim znajomym';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Tak, przestań udostępniać';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Dostępne ponownie za $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Udostępnianie aktywności głosowej zaktualizowane';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Nie udało się teraz zaktualizować udostępniania aktywności głosowej';

  @override
  String get privacyDashboardDataExportDesc =>
      'Utwórz archiwum danych swojego konta do pobrania, zawierające wiadomości i adresy URL załączników. Większość osób wybiera wszystkie dane, ale możesz zawęzić zakres poniżej.';

  @override
  String get privacyDashboardExportMyData => 'Eksportuj moje dane';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Trwale usuń swoje wiadomości z rozmów prywatnych, czatów grupowych i społeczności. Proces działa w tle, a po jego zakończeniu otrzymasz wiadomość prywatną.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Usuń moje wiadomości';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Zezwolić na wiadomości prywatne od członków społeczności?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokować wiadomości prywatne od członków społeczności?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Zezwolić botom na wysyłanie Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Zablokować botom możliwość wysyłania Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Czy chcesz też zezwolić na wiadomości prywatne od członków Twoich obecnych społeczności?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Czy chcesz też blokować wiadomości prywatne od członków Twoich obecnych społeczności?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Czy chcesz też zezwolić botom z Twoich obecnych społeczności na wysyłanie Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Czy chcesz też zablokować boty z istniejących społeczności?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Możesz też zmienić to ustawienie dla każdej społeczności, naciskając i przytrzymując jej nazwę, a następnie wybierając Ustawienia prywatności.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Zezwól dla wszystkich społeczności';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Zablokuj we wszystkich społecznościach';

  @override
  String get privacyDashboardDmConfirmSkip => 'Pomiń ten krok';

  @override
  String get privacyDashboardDataRequestGoBack => 'Wróć';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Eksportuj moje dane';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Usuń moje wiadomości';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Przetworzymy to tak szybko, jak to możliwe. Otrzymasz e-mail, gdy archiwum będzie gotowe.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Przetworzymy to tak szybko, jak to możliwe. Gdy skończymy, otrzymasz od nas wiadomość prywatną.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Co uwzględnić';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Wszystko';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Wyeksportuj każdą wysłaną wiadomość, a także wszystkie ustawienia konta, członkostwa i metadane.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Własny wybór';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Wybierz rodzaje rozmów, społeczności i zakres czasowy do uwzględnienia w archiwum.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Wybierz, co uwzględnić';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Wybierz rodzaje rozmów, z których chcesz usunąć wiadomości.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Tylko miejsca, do których nie mam już dostępu';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Usuń wiadomości tylko ze społeczności i czatów grupowych, do których już nie należysz wskutek ich opuszczenia lub usunięcia Cię z nich.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Które rozmowy';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Wybierz rodzaje rozmów, które chcesz uwzględnić.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Otwarte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Zamknięte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Czaty grupowe';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Społeczności';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Które społeczności';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filtr społeczności';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Uwzględnij wszystkie oprócz wybranych';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Tylko wybrane';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Nie należysz teraz do żadnych społeczności.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestAllTime => 'Cały okres';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Niestandardowy zakres';

  @override
  String get privacyDashboardDataRequestStartDate => 'Data początkowa';

  @override
  String get privacyDashboardDataRequestEndDate => 'Data końcowa';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Pozostaw wybrane pole puste, aby nie ograniczać zakresu dat z tej strony.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Wybierz co najmniej jeden rodzaj rozmowy do uwzględnienia.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Data początkowa musi być wcześniejsza niż data końcowa.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Przejrzyj i potwierdź';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Utworzymy archiwum do pobrania zawierające każdą wysłaną przez Ciebie wiadomość i wyślemy Ci e-maila, gdy będzie gotowe. Link do pobrania w tym e-mailu wygaśnie po 7 dniach.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Utworzymy archiwum do pobrania, które będzie odpowiadać poniższym filtrom, i wyślemy Ci e-maila, gdy będzie gotowe. Link do pobrania w tej wiadomości wygaśnie po 7 dniach.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Trwale usuń wiadomości pasujące do poniższych filtrów. Tej operacji nie można cofnąć.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Po rozpoczęciu tego procesu odzyskanie danych nie będzie możliwe. Gdy się zakończy, wyślemy Ci wiadomość prywatną.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Poproś o eksport danych';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Usuń wiadomości';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Zakres';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Rozmowy';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Społeczności';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Brak';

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
      other: '$count społeczności',
      many: '$count społeczności',
      few: '$count społeczności',
      one: '$count społeczności',
    );
    return 'Wszystkie oprócz $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count społeczności',
      many: '$count społeczności',
      few: '$count społeczności',
      one: '$count społeczność',
    );
    return 'Tylko $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Otwarte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Zamknięte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Rozmowy prywatne (otwarte i zamknięte)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Czaty grupowe';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Społeczności';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0 i $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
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
      'Nie udało się załadować ustawień prywatności';

  @override
  String get privacyDashboardRetry => 'Ponów';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nie udało się zapisać ustawień treści wrażliwych.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Nie udało się zrealizować żądania.';

  @override
  String get chatMessageDeleteFailed => 'Nie udało się usunąć wiadomości';

  @override
  String get chatMessageAddReaction => 'Dodaj reakcję';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dwukrotnie stuknij wiadomość, aby';

  @override
  String get doubleTapEditHint =>
      'Stuknij dwukrotnie swoją wiadomość, aby ją edytować';

  @override
  String get doubleTapReactionEdit => 'Edytuj';

  @override
  String get doubleTapReactionEditTitle => 'Edytuj domyślne';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Wybierz emoji podwójnego stuknięcia';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesty';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Skonfiguruj podwójne stuknięcie i przesunięcie na wiadomościach.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji reakcji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Używane, gdy podwójne stuknięcie dodaje reakcję.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Akcja podwójnego stuknięcia';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Dodaj reakcję';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Dodaje Twoje domyślne emoji podwójnego stuknięcia jako reakcję.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Edytuj wiadomość';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Otwiera edytor dla wysłanych przez Ciebie wiadomości. Na inne wiadomości nie ma wpływu.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nic';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Podwójne stuknięcie jest wyłączone.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Przesunięcie od prawej do lewej';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Przesuń, aby odpowiedzieć';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Przesuń wiadomość, aby na nią odpowiedzieć, a przytrzymaj, aby edytować własne wiadomości.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Pokaż szczegóły kanału';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Przesuń wiadomość lub stuknij nagłówek kanału, aby otworzyć szczegóły kanału w panelu bocznym.';

  @override
  String get chatMessageEdit => 'Edytuj wiadomość';

  @override
  String get chatMessageReply => 'Odpowiedz';

  @override
  String get notificationReplyPlaceholder => 'Wiadomość';

  @override
  String get notificationReplyFailed => 'Nie udało się wysłać odpowiedzi';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Wiadomości';

  @override
  String get notificationChannelDirectMessages => 'Wiadomości prywatne';

  @override
  String get notificationChannelForumPosts => 'Nowe posty na forum';

  @override
  String get notificationChannelMessagesSilent => 'Wiadomości bez dźwięku';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Wiadomości prywatne bez dźwięku';

  @override
  String get notificationChannelDescription => 'Wiadomości i alerty';

  @override
  String get notificationNewMessageFallback => 'Nowa wiadomość';

  @override
  String get notificationLocalUserName => 'Ja';

  @override
  String get notificationGroupDmTitle => 'Grupowa wiadomość';

  @override
  String get notificationUnknownSender => 'Nieznany';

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
  String get chatMessageForward => 'Przekaż dalej';

  @override
  String get forwardMessageTitle => 'Przekaż wiadomość dalej';

  @override
  String get forwardSearchHint => 'Szukaj kanałów lub wiadomości prywatnych';

  @override
  String get forwardDirectMessagesSection => 'Wiadomości prywatne';

  @override
  String get forwardCommentHint => 'Dodaj komentarz (opcjonalnie)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Wyślij ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nie znaleziono kanałów';

  @override
  String get forwardSuccessToast => 'Wiadomość przesłana dalej';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentarze są niedostępne, ponieważ wybrany kanał ma włączony tryb wolny.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Oczekiwanie na koniec odstępu między wiadomościami wymaganego przez tryb wolny w co najmniej jednym z wybranych kanałów.';

  @override
  String get slowmodeRateLimitedTitle => 'Tryb wolny aktywny';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Włączono tryb spowolnienia — poczekaj $duration przed wysłaniem kolejnej wiadomości.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Bezpośrednie przesyłanie jest wyłączone podczas trybu spowolnienia.';

  @override
  String get shareMediaTitle => 'Udostępnij w';

  @override
  String get shareMediaMessageHint => 'Dodaj opcjonalną wiadomość…';

  @override
  String get shareMediaSendButton => 'Wyślij';

  @override
  String get shareMediaSuccessToast => 'Udostępniono multimedia';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Udostępniono w $count miejscach docelowych';
  }

  @override
  String get shareMediaFailedToast => 'Nie udało się udostępnić multimediów';

  @override
  String get forwardDestinationNoSendPermission =>
      'Nie możesz tu wysyłać wiadomości';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Nie możesz tu osadzać linków';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Nie możesz tu przesyłać plików';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Wysyłanie wiadomości jest wyłączone w tej społeczności';

  @override
  String get forwardDestinationTimedOut =>
      'Jesteś wyciszony w tej społeczności';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Tryb wolny – poczekaj $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopiuj wiadomość';

  @override
  String get chatMessageCopyEmbedText => 'Kopiuj tekst osadzenia';

  @override
  String get chatMessageTranslate => 'Przetłumacz';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Przetłumaczono z $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Zobacz oryginał';

  @override
  String get chatMessageSeeTranslation => 'Zobacz tłumaczenie';

  @override
  String get chatMessageTranslating => 'Tłumaczenie…';

  @override
  String get chatMessageTranslateFailed =>
      'Nie udało się przetłumaczyć tej wiadomości.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Tłumaczenie nie jest dostępne na tym urządzeniu.';

  @override
  String get chatMessageSpeak => 'Odczytaj wiadomość';

  @override
  String get chatMessageStopSpeaking => 'Zatrzymaj odczytywanie';

  @override
  String get chatMessagePin => 'Przypnij wiadomość';

  @override
  String get chatMessageUnpin => 'Odepnij wiadomość';

  @override
  String get chatMessageUnpinIt => 'Odepnij';

  @override
  String get chatMessageBookmark => 'Dodaj wiadomość do zakładek';

  @override
  String get chatMessageRemoveBookmark => 'Usuń zakładkę';

  @override
  String get chatMessageMarkAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get chatMessageCopyMessageLink => 'Kopiuj link do wiadomości';

  @override
  String get chatMessageOpenLink => 'Otwórz link';

  @override
  String get chatMessageCopyLink => 'Kopiuj link';

  @override
  String get chatMessageCopyMessageId => 'Kopiuj identyfikator wiadomości';

  @override
  String get chatMessageViewReactions => 'Wyświetl reakcje';

  @override
  String get chatMessageRemoveAllReactions => 'Usuń wszystkie reakcje';

  @override
  String get chatMessageDebug => 'Debuguj wiadomość';

  @override
  String get messageAlertNote => 'Notatka';

  @override
  String get messageAlertTip => 'Wskazówka';

  @override
  String get messageAlertImportant => 'Ważne';

  @override
  String get messageAlertWarning => 'Ostrzeżenie';

  @override
  String get messageAlertCaution => 'Uwaga';

  @override
  String get chatMessageDebugSheetTitle => 'Debuguj wiadomość';

  @override
  String get chatMessageDebugCopyJson => 'Kopiuj JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON wiadomości skopiowany do schowka';

  @override
  String get chatReactionsSheetTitle => 'Reakcje';

  @override
  String get chatReactionsSheetEmpty =>
      'Nikt jeszcze nie zareagował w ten sposób.';

  @override
  String get chatReactionAddFailed => 'Nie udało się dodać reakcji';

  @override
  String get chatReactionRemoveFailed => 'Nie udało się usunąć reakcji';

  @override
  String get chatMessageReport => 'Zgłoś wiadomość';

  @override
  String get reportFlowTitleMessage => 'Zgłoś wiadomość';

  @override
  String get reportFlowTitleUserProfile => 'Zgłoś profil';

  @override
  String get reportFlowTitleCommunity => 'Zgłoś społeczność';

  @override
  String get reportFlowSummaryTitle => 'Sprawdź swoje zgłoszenie';

  @override
  String get reportFlowSummarySubtitle =>
      'Upewnij się, że wszystko wygląda dobrze, zanim wyślesz.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Zgłaszaj tylko to, co Twoim zdaniem narusza zasady. Nadużywanie zgłoszeń jest niezgodne z naszymi $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'zasadami społeczności';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Zgłaszaj tylko to, co Twoim zdaniem faktycznie narusza zasady, i nie wysyłaj tego samego zgłoszenia dwa razy.';

  @override
  String get reportFlowSelectedMessage => 'Wiadomość, którą zgłaszasz';

  @override
  String get reportFlowSelectedPerson => 'Osoba, którą zgłaszasz';

  @override
  String get reportFlowSelectedCommunity => 'Społeczność, którą zgłaszasz';

  @override
  String get reportFlowReportCategory => 'Twoje odpowiedzi';

  @override
  String get reportFlowSubmit => 'Wyślij zgłoszenie';

  @override
  String get reportFlowBack => 'Wstecz';

  @override
  String get reportFlowNext => 'Dalej';

  @override
  String get reportFlowDone => 'Gotowe';

  @override
  String get reportFlowThankYouTitle => 'Zgłoszenie wysłane';

  @override
  String get reportFlowThankYouNoReportTitle => 'Dziękujemy za sygnał';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Zespół ds. bezpieczeństwa $productName przeanalizuje Twoje zgłoszenie. Nie ujawnimy, że pochodziło od Ciebie.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratorzy tej instancji przeanalizują Twoje zgłoszenie. Nie ujawnimy, że pochodziło od Ciebie.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Dziękujemy za informację. To samo w sobie nie narusza naszych zasad, więc nie wysłaliśmy zgłoszenia. Jeśli jest skierowane do kogoś lub zawiera obelgi, zgłoś to ponownie i wybierz „Treści obraźliwe lub szkodliwe”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Dziękujemy za informację. To samo w sobie nie narusza naszych zasad, więc nie wysłaliśmy zgłoszenia.';

  @override
  String get reportFlowMoreYouCanDo => 'Twoje opcje';

  @override
  String reportFlowBlockName(String name) {
    return 'Zablokuj użytkownika $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Ukrywa wiadomości tej osoby i uniemożliwia jej wysyłanie Ci wiadomości';

  @override
  String get reportFlowBlockButton => 'Zablokuj';

  @override
  String get reportFlowBlockedButton => 'Zablokowano';

  @override
  String get reportFlowUrgentBanner =>
      'Jeśli ktoś jest w bezpośrednim niebezpieczeństwie, najpierw skontaktuj się z lokalnymi służbami ratunkowymi.';

  @override
  String get reportFlowLoadFailed =>
      'Nie udało się załadować formularza zgłoszenia.';

  @override
  String get reportFlowTryAgain => 'Spróbuj ponownie';

  @override
  String get reportFlowOutdated =>
      'Formularz zgłoszenia został zmieniony. Zacznij ponownie.';

  @override
  String get reportFlowAlreadyReported =>
      'Ta wiadomość została już przez Ciebie zgłoszona.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Ten profil został już przez Ciebie dzisiaj zgłoszony.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Ta społeczność została już przez Ciebie zgłoszona.';

  @override
  String get reportFlowRateLimited =>
      'Zbyt szybko wysyłasz zgłoszenia. Spróbuj ponownie później.';

  @override
  String get reportFlowSubmitFailed =>
      'Twoje zgłoszenie nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Dokończ rejestrację konta i zweryfikuj swój adres e-mail, aby wysyłać zgłoszenia.';

  @override
  String get chatMessageSuppressEmbeds => 'Ukryj osadzone treści';

  @override
  String get chatMessageUnsuppressEmbeds => 'Pokaż osadzone treści';

  @override
  String get chatMessageDelete => 'Usuń wiadomość';

  @override
  String get chatMessageDeleteConfirmTitle => 'Usuń wiadomość';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Czy na pewno chcesz usunąć tę wiadomość?';

  @override
  String get chatMessageDeleteAttachment => 'Usuń załącznik';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Czy na pewno chcesz usunąć ten załącznik?';

  @override
  String get chatMessageEditAttachmentAltText => 'Edytuj tekst alternatywny';

  @override
  String get chatMessageMore => 'Więcej';

  @override
  String get chatEditingMessage => 'Edytowanie wiadomości';

  @override
  String get chatReplyOriginalDeleted =>
      'Oryginalna wiadomość została usunięta';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Nie udało się załadować oryginalnej wiadomości';

  @override
  String get chatReplyAttachedMedia => 'Wiadomość zawiera załączone multimedia';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zablokowanych wiadomości',
      one: '1 zablokowana wiadomość',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potencjalnych wiadomości od spamerów',
      one: '1 potencjalna wiadomość od spamera',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Odpowiedź ukryta, ponieważ oryginalny autor jest zablokowany.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Odpowiedź ukryta, ponieważ oryginalny autor został oznaczony jako spamer.';

  @override
  String get devMarkAsSpamLocally => 'Oznacz jako spam lokalnie';

  @override
  String get devIgnoreSpamFlag => 'Ignoruj oznaczenie jako spam';

  @override
  String get chatMessagesLoadError => 'Nie udało się załadować wiadomości.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Nie udało się załadować wiadomości';

  @override
  String get chatReplyMentionOverrideTitle => 'Zmienić preferencje wzmianek?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname woli odpowiedzi ze wzmianką. Wysłać mimo to bez wzmianki?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname woli odpowiedzi bez wzmianki. Wysłać mimo to ze wzmianką?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignoruj preferencje';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Kliknij, aby nie powiadamiać wzmianką użytkownika, któremu odpowiadasz.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Kliknij, aby powiadamiać wzmianką użytkownika, któremu odpowiadasz.';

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
      'Wzmiankuj odpowiadającego użytkownika';

  @override
  String get chatReplyMentionOn => 'WŁ.';

  @override
  String get chatReplyMentionOff => 'WYŁ.';

  @override
  String chatReplyingTo(String authorName) {
    return 'Odpowiadasz użytkownikowi $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Przekazano dalej z: $source';
  }

  @override
  String get chatForwardedLabel => 'Przekazano dalej';

  @override
  String get chatForwardedFromLabel => 'Przekazano dalej z:';

  @override
  String get chatReplyCancel => 'Anuluj odpowiedź';

  @override
  String get chatEditMessageHint => 'Edytuj wiadomość';

  @override
  String get chatEditNoChanges => 'Brak zmian do zapisania';

  @override
  String get chatEditFailed => 'Nie udało się zaktualizować wiadomości';

  @override
  String get chatEditFailedEditAgain => 'Edytuj ponownie';

  @override
  String get chatChannelNotReady =>
      'Ten kanał nie jest jeszcze gotowy. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageEdited => '(edytowano)';

  @override
  String get chatMessageSilent => 'To była wiadomość @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Dzisiaj o $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Wczoraj o $time';
  }

  @override
  String get mediaViewerImagePreview => 'Podgląd obrazu';

  @override
  String get mediaViewerClose => 'Zamknij przeglądarkę multimediów';

  @override
  String get mediaViewerOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String get mediaViewerOptions => 'Opcje multimediów';

  @override
  String get mediaViewerCopyLink => 'Kopiuj link';

  @override
  String get mediaViewerForward => 'Przekaż dalej';

  @override
  String get mediaViewerZoomIn => 'Powiększ';

  @override
  String get mediaViewerZoomOut => 'Pomniejsz';

  @override
  String get mediaViewerPreviousAttachment => 'Poprzedni załącznik';

  @override
  String get mediaViewerNextAttachment => 'Następny załącznik';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Załącznik $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Zamknij';

  @override
  String get videoPlayerPlay => 'Odtwórz';

  @override
  String get videoPlayerPause => 'Wstrzymaj';

  @override
  String get videoPlayerVolume => 'Głośność';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Szybkość odtwarzania ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Pełny ekran';

  @override
  String get chatAttachmentVideoToggleControls => 'Przełącz kontrolki wideo';

  @override
  String get chatAttachmentVideoMute => 'Wycisz wideo';

  @override
  String get chatAttachmentVideoUnmute => 'Włącz dźwięk wideo';

  @override
  String get chatAttachmentVideoPlay => 'Odtwórz wideo';

  @override
  String get chatAttachmentVideoPause => 'Wstrzymaj wideo';

  @override
  String get chatAttachmentVideoProgress => 'Postęp wideo';

  @override
  String get chatVideoPlaybackFailed => 'Nie można odtworzyć tego wideo.';

  @override
  String get chatImageCouldNotLoad => 'Nie można załadować tego obrazu.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Powiadom użytkowników z tą rolą, którzy mają uprawnienia do wyświetlania tego kanału.';

  @override
  String get composerAutocompleteSuggestions => 'Sugestie';

  @override
  String get composerAutocompleteCommandsHeading => 'Polecenia';

  @override
  String get composerAutocompleteChoicesHeading => 'Opcje';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Opcjonalne argumenty';

  @override
  String get composerAutocompleteStickersHeading => 'Naklejki';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-y';

  @override
  String get composerAutocompleteNoGifs => 'Nie znaleziono GIF-ów';

  @override
  String get composerCommandShrugDescription =>
      'Dołącza ¯\\_(ツ)_/¯ do Twojej wiadomości.';

  @override
  String get composerCommandTableflipDescription =>
      'Dołącza (╯°□°)╯︵ ┻━┻ do Twojej wiadomości.';

  @override
  String get composerCommandUnflipDescription =>
      'Dołącza ┬─┬ ノ( ゜-゜ノ) do Twojej wiadomości.';

  @override
  String get composerCommandMeDescription =>
      'Wyślij wiadomość akcji (zostanie wyświetlona kursywą).';

  @override
  String get composerCommandSpoilerDescription =>
      'Wyślij wiadomość ze spoilerem (ukrywa w tagach spoilera).';

  @override
  String get composerCommandTtsDescription =>
      'Wyślij wiadomość odczytywaną na głos przez syntezator mowy.';

  @override
  String get composerCommandNickDescription =>
      'Zmień swój pseudonim w tej społeczności.';

  @override
  String get composerCommandKickDescription =>
      'Wyrzuć członka z tej społeczności.';

  @override
  String get composerCommandBanDescription =>
      'Zbanuj członka w tej społeczności.';

  @override
  String get composerCommandMsgDescription =>
      'Wyślij wiadomość prywatną do użytkownika.';

  @override
  String get composerCommandSavedDescription =>
      'Wyślij zapisany element multimedialny.';

  @override
  String get composerCommandStickerDescription => 'Wyślij naklejkę.';

  @override
  String get composerCommandGifDescription => 'Wyszukaj i wyślij GIF-a.';

  @override
  String get composerCommandMemberOption =>
      'Członek, którego dotyczy działanie.';

  @override
  String get composerCommandReasonOption => 'Powód (opcjonalnie).';

  @override
  String get composerCommandMessageOption => 'Wiadomość do wysłania.';

  @override
  String get composerCommandQueryOption => 'Czego szukać.';

  @override
  String get composerCommandNicknameOption =>
      'Twój nowy pseudonim lub pozostaw puste, aby zresetować.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Z jakiego okresu usunąć ostatnie wiadomości tego członka.';

  @override
  String get composerCommandDeleteMessagesNone => 'Nie usuwaj żadnych';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Poprzednie $count dni';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Z ostatnich 24 godzin';

  @override
  String get composerCommandOptionRequired =>
      'Ta opcja jest wymagana. Podaj wartość.';

  @override
  String get composerCommandClear => 'Wyczyść polecenie';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Zmieniono Twój pseudonim w tej społeczności z **$previousNickname** na **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Nieznany użytkownik';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nie udało się wysłać wiadomości do **$username**. Mogą mieć wyłączone wiadomości prywatne lub możesz być zablokowany.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count więcej';
  }

  @override
  String get addGuildModalTitle => 'Dodaj społeczność';

  @override
  String get addGuildModalLandingDescription =>
      'Utwórz nową społeczność lub dołącz do istniejącej.';

  @override
  String get addGuildCreateCommunity => 'Utwórz społeczność';

  @override
  String get addGuildJoinCommunity => 'Dołącz do społeczności';

  @override
  String get addGuildImportDiscordTemplate => 'Importuj szablon Discord';

  @override
  String get addGuildJoinTitle => 'Dołącz do społeczności';

  @override
  String get addGuildJoinDescription =>
      'Wprowadź link z zaproszeniem, aby dołączyć do społeczności.';

  @override
  String get addGuildInviteLinkLabel => 'Link z zaproszeniem';

  @override
  String get addGuildJoinSubmit => 'Dołącz do społeczności';

  @override
  String get addGuildInviteInvalid =>
      'To zaproszenie jest nieprawidłowe lub wygasło.';

  @override
  String get addGuildCreateTitle => 'Utwórz społeczność';

  @override
  String get addGuildCreateDescription =>
      'Stwórz społeczność, aby rozmawiać ze znajomymi.';

  @override
  String get addGuildCreateNameLabel => 'Nazwa społeczności';

  @override
  String get addGuildCreateSubmit => 'Utwórz społeczność';

  @override
  String get addGuildCreateFailed =>
      'Nie udało się utworzyć społeczności. Spróbuj ponownie.';

  @override
  String get addGuildCreateClaimTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get addGuildCreateClaimDescription =>
      'Musisz dokończyć rejestrację konta, zanim utworzysz społeczność.';

  @override
  String get addGuildCreateVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Musisz zweryfikować swój adres e-mail, zanim utworzysz społeczność.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animowane ikony nie są obsługiwane podczas tworzenia nowej społeczności. Użyj statycznego obrazu.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Tworząc społeczność, zgadzasz się przestrzegać i podtrzymywać ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Wytyczne społeczności $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Ta instancja jest pojedynczą społecznością, więc nie można tworzyć dodatkowych społeczności.';

  @override
  String get addGuildCreateChangeIcon => 'Zmień ikonę';

  @override
  String get addGuildCreateIconLabel => 'Ikona społeczności';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10 MB. Zalecane: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Wklej adres URL szablonu Discord, aby zaimportować jego strukturę do nowej społeczności.';

  @override
  String get addGuildImportUrlLabel => 'Adres URL szablonu';

  @override
  String get addGuildImportUrlInvalid =>
      'Wpisz prawidłowy adres URL lub kod szablonu Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Nie udało się pobrać szablonu społeczności. Szablon może nie istnieć lub usługa zewnętrzna jest niedostępna.';

  @override
  String get addGuildImportInvalidResponse =>
      'To nie wygląda na prawidłową odpowiedź szablonu.';

  @override
  String get addGuildImportTemplateLabel => 'Szablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekstowych, $voiceChannelCount głosowych, $categoryCount kategorii, $roleCount ról';
  }

  @override
  String get addGuildImportRemoveIcon => 'Usuń ikonę';

  @override
  String get addGuildImportTemplateInvalid =>
      'Dane szablonu społeczności są nieprawidłowe lub uszkodzone.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Usuń wszystkie reakcje';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Czy na pewno chcesz usunąć wszystkie reakcje z tej wiadomości?';

  @override
  String get chatMessagePinConfirm => 'Przypnij';

  @override
  String get chatMessagePinConfirmDescription =>
      'Przypnij tę wiadomość do kanału, aby wszyscy ją widzieli.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Odepnij wiadomość';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Cofnąć przypiętą wiadomość w czasie?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username przypiął $messageLink na tym kanale. Zobacz $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'wiadomość';

  @override
  String get systemPinMessageAllPinsLink => 'wszystkie przypięte wiadomości';

  @override
  String get channelPinsEmptyTitle => 'Brak przypiętych wiadomości';

  @override
  String get channelPinsEmptyDescription =>
      'Przypięte wiadomości pojawią się tutaj.';

  @override
  String get channelDetailsFallbackTitle => 'Szczegóły';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'DM grupowe · $count członków';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Zamknąć rozmowę z $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Opuścić $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Ustawienia kanału';

  @override
  String get channelDetailsGroupSettingsTitle => 'Ustawienia grupy';

  @override
  String get channelDetailsDmSettingsTitle => 'Ustawienia DM';

  @override
  String get channelDetailsInvitePeople => 'Zaproś osoby';

  @override
  String get channelDetailsCopyLink => 'Kopiuj link';

  @override
  String get channelMenuCopyChannelLink => 'Kopiuj link do kanału';

  @override
  String get channelMenuCopyRedirectLink => 'Kopiuj link przekierowania';

  @override
  String get channelDetailsAddFriendsToGroup => 'Dodaj znajomych do grupy';

  @override
  String get channelDetailsGroupInvites => 'Zaproszenia do grupy';

  @override
  String get channelDetailsEditChannel => 'Edytuj kanał';

  @override
  String get channelDetailsDeleteChannel => 'Usuń kanał';

  @override
  String get channelSettingsEditCategory => 'Edytuj kategorię';

  @override
  String get channelSettingsTabOverview => 'Przegląd';

  @override
  String get channelSettingsTabPermissions => 'Uprawnienia';

  @override
  String get channelSettingsTabInvites => 'Zaproszenia';

  @override
  String get channelSettingsTabWebhooks => 'Webhooki';

  @override
  String get channelSettingsDeleteChannel => 'Usuń kanał';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Czy na pewno chcesz usunąć $channelName? Tej operacji nie można cofnąć.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Czy na pewno chcesz usunąć $categoryName? Tej operacji nie można cofnąć.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Usuń kategorię';

  @override
  String get channelSettingsChannelUpdated => 'Kanał zaktualizowany';

  @override
  String get channelSettingsChannelName => 'Nazwa kanału';

  @override
  String get channelSettingsCategoryName => 'Nazwa kategorii';

  @override
  String get channelSettingsMyCategory => 'Moja kategoria';

  @override
  String get categoryExpandCategory => 'Rozwiń kategorię';

  @override
  String get categoryCollapseCategory => 'Zwiń kategorię';

  @override
  String get categoryExpandAllCategories => 'Rozwiń wszystkie kategorie';

  @override
  String get categoryCollapseAllCategories => 'Zwiń wszystkie kategorie';

  @override
  String get categoryMuteCategory => 'Wycisz kategorię';

  @override
  String get categoryUnmuteCategory => 'Cofnij wyciszenie kategorii';

  @override
  String get categoryCopyCategoryId => 'Kopiuj ID kategorii';

  @override
  String get categoryIdCopied => 'Skopiowano identyfikator kategorii';

  @override
  String get channelSettingsChannelNamePlaceholder => 'ogólne';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Temat';

  @override
  String get channelSettingsTopicPlaceholder => 'Dodaj temat do tego kanału';

  @override
  String get channelSettingsInsertEmoji => 'Wstaw emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Temat kanału jest za długi.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Skróć temat i spróbuj ponownie.';

  @override
  String get channelSettingsSlowmode => 'Tryb wolny';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Odstęp między wiadomościami. Użytkownicy z uprawnieniem „$bypassSlowmodePermissionLabel” mogą go obejść.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Wyłączone';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuty';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours godz.';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour godzina';
  }

  @override
  String get channelSettingsVoiceQuality => 'Jakość głosu';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Wyższa przepustowość = lepsza jakość i większe zużycie danych.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limit uczestników';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maksymalna liczba członków, którzy mogą dołączyć jednocześnie. 0 oznacza nielimitowaną.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uczestników',
      one: '1 uczestnik',
      zero: '∞ Bez limitu',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limit połączeń';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maksymalna liczba aktywnych połączeń, które jeden użytkownik może utrzymać na tym kanale.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count połączeń',
      one: '1 połączenie',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Region głosowy';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Wybierz region głosu dla tego kanału. Automatyczny wybierze najbliższy region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatycznie';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nie udało się załadować regionów głosowych';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Spróbuj ponownie za chwilę.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Zmień ustawienie poziomu $scopeLevel dla tego kanału. Treści dla dorosłych będą wyświetlane za bramką przed wejściem.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Dziedzicz';

  @override
  String get channelSettingsMatureContentOn => 'Włączone';

  @override
  String get channelSettingsMatureContentOff => 'Wyłączone';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Oznacz ten kanał jako zawierający treści dla dorosłych.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Pozostaw ten kanał bez ograniczeń dla treści dla dorosłych.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Dziedziczone z $inheritedSourceLabel: włączone';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Dziedziczone z $inheritedSourceLabel: wyłączone';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategoria';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Społeczność';

  @override
  String get channelSettingsContentWarningToggle =>
      'Pokaż ostrzeżenie o treści w tym kanale';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Wyświetla monit o zgodę przed wejściem na ten kanał.';

  @override
  String get channelSettingsContentWarningText => 'Własny tekst ostrzeżenia';

  @override
  String get channelSettingsContentWarningDefault => 'Zawiera treści wrażliwe.';

  @override
  String get channelSettingsUnknownRole => 'Nieznana rola';

  @override
  String get channelSettingsUnknownUser => 'Nieznany użytkownik';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Indywidualne uprawnienia dostępu';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Edytuj dostęp dla $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Wróć do indywidualnych ustawień';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Skonfiguruj podstawowy dostęp do tego kanału';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Skonfiguruj indywidualne uprawnienia tej roli';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Skonfiguruj indywidualne uprawnienia tego członka';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Szukaj uprawnień…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Dostęp do kanału zaktualizowany';

  @override
  String get channelSettingsPermissionsTitle => 'Kontrola dostępu';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ten kanał jest zsynchronizowany z kategorią nadrzędną ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ten kanał nie jest zsynchronizowany z kategorią nadrzędną ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchronizuj z kategorią';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanał zsynchronizowany z kategorią nadrzędną';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Dodaj indywidualne uprawnienia';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Szukaj ról lub członków…';

  @override
  String get channelSettingsDeleteInvite => 'Usuń zaproszenie';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Usunąć to zaproszenie? Tej operacji nie można cofnąć.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopiuj kod zaproszenia';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopiuj link z zaproszeniem';

  @override
  String get channelSettingsWebhookCreated => 'Utworzono webhooka';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Nie udało się utworzyć webhooka';

  @override
  String get channelSettingsCreateWebhook => 'Utwórz webhooka';

  @override
  String get channelSettingsInvitesDescription =>
      'Zarządzaj linkami zapraszającymi do tego kanału.';

  @override
  String get channelSettingsInvitesCreate => 'Utwórz zaproszenie';

  @override
  String get channelSettingsInvitesEmpty => 'Brak linków z zaproszeniami';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ten kanał nie ma jeszcze żadnych linków z zaproszeniami. Utwórz jeden, aby zaprosić osoby do tego kanału.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania linków z zaproszeniami dla tego kanału. Spróbuj ponownie.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Zarządzaj przychodzącymi webhookami, które mogą publikować wiadomości na tym kanale.';

  @override
  String get channelSettingsWebhooksEmpty => 'Brak webhooków';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Dla tego kanału nie skonfigurowano żadnych webhooków. Utwórz webhook, aby umożliwić aplikacjom zewnętrznym publikowanie wiadomości.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ten kanał nie obsługuje webhooków.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby wyświetlać i edytować webhooki dla tego kanału.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nie udało się załadować webhooków';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania webhooków dla tego kanału. Spróbuj ponownie.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Utworzone przez $creator dnia $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Awatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Prześlij obraz';

  @override
  String get channelSettingsWebhooksRemove => 'Usuń';

  @override
  String get channelSettingsWebhooksName => 'Nazwa';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nazwa webhooka';

  @override
  String get channelSettingsWebhooksChannel => 'Kanał';

  @override
  String get channelSettingsWebhooksUrl => 'Adres URL webhooka';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopiuj adres URL webhooka';

  @override
  String get channelSettingsWebhooksDelete => 'Usuń webhooka';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nie udało się usunąć tego webhooka';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Usunąć ten webhook? Nie można tego cofnąć.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Spróbuj ponownie za chwilę.';

  @override
  String get channelMenuOpenChat => 'Otwórz czat';

  @override
  String get channelMenuDuplicateChannel => 'Duplikuj kanał';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Nowy kanał przejmie uprawnienia z kanału $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Nowy kanał głosowy przejmie uprawnienia, limit użytkowników i przepływność z kanału $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Przenieś do kategorii';

  @override
  String get channelMenuNoCategory => 'Bez kategorii';

  @override
  String get channelMoveCategoryFullTitle => 'Kategoria pełna';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Ta kategoria zawiera już maksymalną liczbę $maxChannelsPerCategory kanałów.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Zresetuj stan zgody na treści dla dorosłych';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tym kanale?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Spowoduje to trwałe usunięcie wszystkich wiadomości wysłanych przez Ciebie na tym kanale. Tej operacji nie można cofnąć.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Usuń moje wiadomości';

  @override
  String get channelMenuDeletedYourMessages => 'Usunięto Twoje wiadomości';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nie udało się usunąć Twoich wiadomości';

  @override
  String get channelDetailsSystemMessage => 'Wiadomość systemowa';

  @override
  String get channelDetailsTextChannel => 'Kanał tekstowy';

  @override
  String get channelDetailsVoiceChannel => 'Kanał głosowy';

  @override
  String get channelDetailsCategory => 'Kategoria';

  @override
  String get channelDetailsLinkChannel => 'Połącz kanał';

  @override
  String get channelDetailsGenericChannel => 'Kanał';

  @override
  String get channelDetailsMutedConversation => 'Wyciszona rozmowa';

  @override
  String get channelDetailsUnmutedConversation => 'Wiadomość odblokowana';

  @override
  String get channelDetailsMutedChannel => 'Wyciszony kanał';

  @override
  String get channelDetailsUnmutedChannel => 'Odsubskrybowano kanał';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Zaktualizowano ustawienia powiadomień';

  @override
  String get channelDetailsTabMembers => 'Członkowie';

  @override
  String get channelDetailsTabPins => 'Przypięte';

  @override
  String get channelDetailsActionMute => 'Wycisz';

  @override
  String get channelDetailsActionUnmute => 'Otwórz powiadomienia';

  @override
  String get channelDetailsActionSearch => 'Szukaj';

  @override
  String get channelDetailsActionMore => 'Więcej';

  @override
  String get channelDetailsMembersEmptyTitle => 'Brak członków do wyświetlenia';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Członkowie pojawią się tutaj, gdy dane społeczności zostaną załadowane.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Nie możesz wyświetlić członków';

  @override
  String get memberListPermissionDeniedBody =>
      'Nie możesz wyświetlić członków tego kanału w tej społeczności';

  @override
  String get memberListUnavailableTitle => 'Lista członków niedostępna';

  @override
  String get memberListUnavailableBody =>
      'Listy członków są tymczasowo niedostępne w tej społeczności';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Nie można było załadować przypiętych wiadomości';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Osoby z uprawnieniem „Przypinaj wiadomości” mogą przypinać wiadomości, aby wszyscy je widzieli.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Możesz przypinać wiadomości w tej rozmowie, aby wszyscy je widzieli.';

  @override
  String get channelDetailsPinsEndReached => 'To już wszystko';

  @override
  String get channelHeaderPinnedMessages => 'Przypięte wiadomości';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Przypięte wiadomości, nieprzeczytane';

  @override
  String get channelHeaderMemberList => 'Lista członków';

  @override
  String get channelHeaderInbox => 'Skrzynka odbiorcza';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Ustawienia powiadomień, wyciszone';

  @override
  String get channelHeaderOpenDetails => 'Otwórz szczegóły kanału';

  @override
  String get channelDetailsSearchTitle => 'Szukaj';

  @override
  String get channelDetailsSearchHint => 'Szukaj wiadomości';

  @override
  String get channelDetailsSearchFilterFrom => 'Od';

  @override
  String get channelDetailsSearchFilterHas => 'Ma';

  @override
  String get channelDetailsSearchFilterIn => 'W';

  @override
  String get channelDetailsSearchFilterMentions => 'Wzmianki';

  @override
  String get channelDetailsSearchFilterMore => 'Więcej';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktywna';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanałów';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count użytkowników';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Użytkownik';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtruj według kanału';

  @override
  String get channelDetailsSearchChannelsHint => 'Szukaj kanałów';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nie znaleziono kanałów';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Przypięte';

  @override
  String get channelDetailsSearchPinnedTrue => 'Tylko przypięte';

  @override
  String get channelDetailsSearchPinnedFalse => 'Wyklucz przypięte';

  @override
  String get channelDetailsSearchClearFilter => 'Wyczyść';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Typ autora';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Data';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Tryb daty';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Wybierz datę';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Nazwa hosta linku';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Nazwa pliku zawiera';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Rozszerzenie pliku';

  @override
  String get channelDetailsSearchContentPoll => 'Ankieta';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Wiadomości z ankietą';

  @override
  String get channelDetailsSearchContentForward => 'Przekaż dalej';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Przekazane wiadomości';

  @override
  String get channelDetailsSearchFilterSort => 'Sortuj';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtry wyszukiwania';

  @override
  String get channelHeaderSearchRecentTitle => 'Ostatnie wyszukiwania';

  @override
  String get channelHeaderSearchUsersTitle => 'Użytkownicy';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanały';

  @override
  String get channelHeaderSearchValuesTitle => 'Wartości';

  @override
  String get channelHeaderSearchDatesTitle => 'Daty';

  @override
  String get channelHeaderSearchDefaultBadge => 'Domyślne';

  @override
  String get channelHeaderSearchClearHistory => 'Wyczyść';

  @override
  String get channelSearchRemoveRecent => 'Usuń z ostatnich wyszukiwań';

  @override
  String get channelSearchFiltersButton => 'Filtry';

  @override
  String get channelSearchFilterMenuTitle => 'Filtruj wyniki';

  @override
  String get channelSearchFilterFromLabel => 'Od konkretnej osoby';

  @override
  String get channelSearchFilterMentionsLabel => 'Wspomina konkretną osobę';

  @override
  String get channelSearchFilterHasLabel => 'Zawiera link, plik lub osadzenie';

  @override
  String get channelSearchFilterInLabel => 'W konkretnym kanale';

  @override
  String get channelSearchFilterDuringLabel => 'Wysłane w danym dniu';

  @override
  String get channelSearchFilterBeforeLabel => 'Wysłane przed datą';

  @override
  String get channelSearchFilterAfterLabel => 'Wysłane po dacie';

  @override
  String get channelSearchFilterPinnedLabel => 'Przypięte lub nieprzypięte';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Według typu autora';

  @override
  String get channelSearchDateToday => 'Dzisiaj';

  @override
  String get channelSearchDateYesterday => 'Wczoraj';

  @override
  String get channelSearchTabMessages => 'Wiadomości';

  @override
  String get channelSearchTabImages => 'Obrazy';

  @override
  String get channelSearchTabPins => 'Przypięte';

  @override
  String get channelSearchTabLinks => 'Linki';

  @override
  String get channelSearchTabFiles => 'Pliki';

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
  String get channelHeaderSearchFilterDescFrom => 'użytkownik';

  @override
  String get channelHeaderSearchFilterDescMentions => 'użytkownik';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, osadzone, obraz, wideo, dźwięk, plik, naklejka, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescOn => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescDuring => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescAfter => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanał';

  @override
  String get channelHeaderSearchFilterDescPinned => 'prawda czy fałsz';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'użytkownik, bot lub webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'nazwa hosta, np. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'część nazwy pliku załącznika';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'rozszerzenie pliku, np. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'sygnatura czasowa lub trafność';

  @override
  String get channelHeaderSearchFilterDescOrder => 'rosnąco lub malejąco';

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
      other: '$countString wyników',
      one: '1 wynik',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtruj według użytkownika';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtruj według treści';

  @override
  String get channelDetailsSearchSortBy => 'Sortuj wyniki według';

  @override
  String get channelDetailsSearchIn => 'Szukaj w';

  @override
  String get channelDetailsSearchEmptyTitle => 'Szukaj w tej rozmowie';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Wpisz tekst, autora lub filtr treści, aby znaleźć wiadomości.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Wiadomości są indeksowane';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Spróbuj ponownie krótko po zakończeniu indeksowania tego zakresu przez wyszukiwanie.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Brak wyników';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Wypróbuj inne terminy wyszukiwania lub filtry.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Ty';

  @override
  String get channelDetailsSearchUsersHint => 'Szukaj użytkowników';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Wpisz, aby wyszukać członków';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nie znaleziono użytkowników';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Brak dostępnych użytkowników';

  @override
  String get channelDetailsDone => 'Gotowe';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Pokaż wiadomości, które zawierają:';

  @override
  String get channelDetailsRetry => 'Ponów';

  @override
  String get channelDetailsPinnedMessageTitle => 'Przypięta wiadomość';

  @override
  String get channelDetailsSearchResultTitle => 'Wynik wyszukiwania';

  @override
  String get channelDetailsJumpToMessage => 'Przejdź do wiadomości';

  @override
  String get channelDetailsUnpinMessage => 'Odepnij wiadomość';

  @override
  String get channelDetailsCopyMessageLink => 'Kopiuj link do wiadomości';

  @override
  String get channelDetailsCopyMessageId => 'Kopiuj identyfikator wiadomości';

  @override
  String get channelDetailsMessageUnpinned => 'Wiadomość odpięta';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Bieżąca społeczność';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Bieżąca rozmowa';

  @override
  String get channelDetailsSearchScopeAllCommunities =>
      'Wszystkie społeczności';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Tylko wszystkie rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeAllDms => 'Wszystkie rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Tylko otwarte rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Otwarte rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Wszystkie rozmowy prywatne + społeczności';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Otwarte rozmowy prywatne + społeczności';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Szukaj tylko w bieżącej społeczności';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Szukaj tylko w bieżącej rozmowie';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'We wszystkich społecznościach, w których aktualnie jesteś';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Tylko we wszystkich Twoich dotychczasowych rozmowach prywatnych';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'We wszystkich Twoich dotychczasowych rozmowach prywatnych';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'We wszystkich otwartych wiadomościach prywatnych';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'We wszystkich otwartych wiadomościach bezpośrednich';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'We wszystkich wiadomościach prywatnych, w których kiedykolwiek brałeś udział + we wszystkich społecznościach, w których obecnie jesteś';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'We wszystkich otwartych wiadomościach prywatnych + wszystkich społecznościach, w których obecnie jesteś';

  @override
  String get channelDetailsSearchSortNewest => 'Najpierw najnowsze';

  @override
  String get channelDetailsSearchSortOldest => 'Od najstarszych';

  @override
  String get channelDetailsSearchSortRelevance => 'Najtrafniejsze';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Pokaż najpierw najnowsze wiadomości';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Pokaż najpierw najstarsze wiadomości';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Pokaż najpierw najbardziej trafne wiadomości';

  @override
  String get channelDetailsSearchContentImage => 'Przesyłanie obrazu';

  @override
  String get channelDetailsSearchContentVideo => 'Przesyłanie wideo';

  @override
  String get channelDetailsSearchContentAudio => 'Przesyłanie audio';

  @override
  String get channelDetailsSearchContentFile => 'Przesyłanie pliku';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Podgląd linku lub osadzona treść';

  @override
  String get channelDetailsSearchContentSticker => 'Naklejka';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Tylko przesłane pliki graficzne';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Tylko przesłane pliki wideo';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Tylko przesłane pliki audio';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Dowolny przesłany załącznik';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Wiadomość zawiera wpisany adres URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Pobrane podglądy linków i rozbudowane osadzone treści, bez przesłanych plików';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Naklejka załączona do wiadomości';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typów';
  }

  @override
  String get personalNotesTitle => 'Notatki osobiste';

  @override
  String get personalNotesSubtitle =>
      'Twoja prywatna przestrzeń na myśli i przypomnienia';

  @override
  String groupDmWelcome(String displayName) {
    return 'Witamy w $displayName. Dodaj znajomych, aby rozpocząć rozmowę.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Edytuj grupę';

  @override
  String get groupDmWelcomeAddFriends => 'Dodaj znajomych do grupy';

  @override
  String get dmGroupInvites => 'Zaproszenia';

  @override
  String get groupDmEditTitle => 'Edytuj grupę';

  @override
  String get groupDmGroupName => 'Nazwa grupy';

  @override
  String get groupDmMyGroup => 'Moja grupa';

  @override
  String get groupDmGroupNameMaxLength =>
      'Nazwa grupy nie może przekraczać 100 znaków';

  @override
  String get groupDmGroupIcon => 'Ikona grupy';

  @override
  String get groupDmUploadIcon => 'Prześlij ikonę';

  @override
  String get groupDmChangeIcon => 'Zmień ikonę';

  @override
  String get groupDmRemoveIcon => 'Usuń ikonę';

  @override
  String get groupDmUpdated => 'Grupa zaktualizowana';

  @override
  String get groupDmUpdateFailed =>
      'Nie udało się zaktualizować grupy. Spróbuj ponownie.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animowane ikony nie są obsługiwane. Użyj statycznego obrazu.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animowane ikony nie są obsługiwane';

  @override
  String get groupDmIconFileTooLargeTitle => 'Plik ikony jest za duży';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Plik ikony jest za duży. Wybierz plik mniejszy niż $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nieobsługiwany format ikony';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nieobsługiwany typ pliku.';

  @override
  String get groupDmInvalidImage => 'Nieprawidłowy obraz';

  @override
  String get groupDmInvalidImageBody =>
      'Ten obraz jest nieprawidłowy. Spróbuj z innym.';

  @override
  String get groupDmAddFriends => 'Dodaj';

  @override
  String get groupDmOrSendInvite => 'lub wyślij zaproszenie do znajomego:';

  @override
  String get groupDmGenerateInviteLink => 'Wygeneruj link z zaproszeniem';

  @override
  String get groupDmCreateInvite => 'Utwórz';

  @override
  String get groupDmInviteExpires24Hours =>
      'Twoje zaproszenie wygasa za 24 godziny';

  @override
  String get groupDmAddFriendFailed =>
      'Nie udało się dodać tego znajomego do grupy. Spróbuj ponownie.';

  @override
  String get groupDmGroupFull =>
      'Ta grupa jest pełna. Usuń kogoś, zanim dodasz więcej osób.';

  @override
  String get groupDmRateLimited =>
      'Działasz za szybko. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nie udało się wygenerować linku z zaproszeniem. Spróbuj ponownie.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nie udało się utworzyć linku z zaproszeniem. Spróbuj ponownie.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nie masz uprawnień do tworzenia zaproszeń na tym kanale.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ta społeczność osiągnęła limit zaproszeń.';

  @override
  String get groupDmCopyInviteFailed =>
      'Nie udało się skopiować linku z zaproszeniem';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Tylko właściciel grupy może zarządzać zaproszeniami.';

  @override
  String get groupDmNoInvitesCreated => 'Nie utworzono zaproszeń';

  @override
  String get groupDmLoadingInvites => 'Wczytywanie zaproszeń...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nie udało się wczytać zaproszeń. Spróbuj ponownie.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Odwołać to zaproszenie? Tej operacji nie można cofnąć.';

  @override
  String get groupDmInviteRevoked => 'Zaproszenie wycofane';

  @override
  String get groupDmRemoveFromGroup => 'Usuń z grupy';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Usunąć użytkownika $userName z grupy?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Usuń';

  @override
  String get groupDmRemovedFromGroup => 'Usunięto z grupy';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName nadal jest w grupie. Spróbuj ponownie za chwilę.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Utworzone przez $name. Wygaśnie za $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'To jest początek $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Napisz do siebie';

  @override
  String channelComposerHint(String channelName) {
    return 'Wyślij wiadomość na #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Wyślij wiadomość do @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Wyślij wiadomość do $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grupa wiadomości';

  @override
  String get composerHint => 'Wiadomość';

  @override
  String get composerOpenExpressionPicker => 'Otwórz wybieranie emotikon';

  @override
  String get composerShowKeyboard => 'Pokaż klawiaturę';

  @override
  String get composerCloseAttachmentPanel => 'Zamknij wybieranie załączników';

  @override
  String get composerSendMessage => 'Wyślij wiadomość';

  @override
  String get chatAttachmentPanelPhotos => 'Zdjęcia';

  @override
  String get chatAttachmentPanelFiles => 'Pliki';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Potrzebny dostęp do biblioteki zdjęć';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Zezwól na dostęp do biblioteki zdjęć, aby przeglądać i dołączać ostatnie zdjęcia i filmy.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Otwórz ustawienia';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Wyświetlane są tu tylko zdjęcia i filmy, które wybrano do udostępnienia.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Zarządzaj';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', wysyłanie';

  @override
  String get messageAccessibilityFailedSuffix => ', nie udało się wysłać';

  @override
  String get messageAccessibilityAttachmentSummary => 'załącznik';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count załączniki';
  }

  @override
  String get messageAccessibilityImageSummary => 'obrazek';

  @override
  String get messageAccessibilityVideoSummary => 'film';

  @override
  String get messageAccessibilityAudioSummary => 'plik audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'naklejka $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'plik $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'załącznik ze spoilerem';

  @override
  String get messageAccessibilityEmbedSummary => 'osadzony element';

  @override
  String get messageAccessibilityEmptySummary => 'wiadomość';

  @override
  String get personalNotesPrivateSpace => 'Twoja prywatna przestrzeń';

  @override
  String get purgePersonalNotes => 'Wyczyść notatki osobiste';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Spowoduje to trwałe usunięcie każdej wiadomości i załącznika w Twoich notatkach osobistych. Nie można tego cofnąć.';

  @override
  String get purgePersonalNotesConfirmButton => 'Wyczyść';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Usunięto $count wiadomości z notatek osobistych';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Notatki osobiste były już puste';

  @override
  String get purgePersonalNotesFailed =>
      'Nie udało się wyczyścić notatek osobistych';

  @override
  String get userSettingsGroupYourAccount => 'Twoje konto';

  @override
  String get userSettingsGroupBilling => 'Płatności';

  @override
  String get userSettingsGroupApplication => 'Aplikacja';

  @override
  String get userSettingsGroupDeveloper => 'Deweloper';

  @override
  String get userSettingsGroupStaffOnly => 'Tylko dla zespołu';

  @override
  String get userSettingsSearchPlaceholder => 'Szukaj ustawień…';

  @override
  String get userSettingsSearchClear => 'Wyczyść wyszukiwanie';

  @override
  String get userSettingsSearchNoResults => 'Nie znaleziono ustawień';

  @override
  String get userSettingsCopyLinkToSection => 'Kopiuj link do sekcji';

  @override
  String get userSettingsCopyLinkToPage => 'Kopiuj link do strony';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Strona $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Bezpieczeństwo i logowanie';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Prezenty';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Dokończ rejestrację swojego konta';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Odbierz swoje konto, aby zrealizować lub zarządzać kodami podarunkowymi Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Odbierz prezent';

  @override
  String get giftSettingsRedeemDescription =>
      'Wpisz kod podarunkowy, aby odebrać Plutonium dla swojego konta.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Wpisz kod podarunkowy…';

  @override
  String get giftSettingsRedeemButton => 'Odbierz';

  @override
  String get giftSettingsRedeemSuccess =>
      'Pomyślnie zrealizowano prezent. Miłego korzystania z Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Kupione prezenty';

  @override
  String get giftSettingsPurchasedDescription =>
      'Zarządzaj zakupionymi kodami prezentowymi Plutonium. Udostępnij link do prezentu komuś bliskiemu lub zrealizuj go dla siebie!';

  @override
  String get giftSettingsEmptyTitle => 'Brak prezentów';

  @override
  String get giftSettingsEmptyDescription =>
      'Kup prezent Plutonium z zakładki Plutonium, aby udostępnić go znajomym.';

  @override
  String get giftSettingsGoToPlutonium => 'Przejdź do Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nie udało się załadować ekwipunku prezentów';

  @override
  String get giftSettingsLoadFailedDescription => 'Spróbuj ponownie później.';

  @override
  String get giftSettingsTryAgain => 'Spróbuj ponownie';

  @override
  String get giftSettingsGiftUrl => 'Adres URL prezentu';

  @override
  String get giftSettingsCopy => 'Kopiuj';

  @override
  String get giftSettingsCopied => 'Skopiowano';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Zakupiono $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Zrealizowano $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Odebrane przez $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ten prezent został odebrany';

  @override
  String get giftSettingsRedeemForYourself => 'Odbierz dla siebie';

  @override
  String get giftSettingsShareWithFriend => 'Udostępnij znajomemu';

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
  String get premiumMonthly => 'Miesięcznie';

  @override
  String get premiumYearly => 'Rocznie';

  @override
  String get premiumBuyGift => 'Kup prezent';

  @override
  String get premiumScrollPrompt =>
      'Przewiń w dół, aby zobaczyć wszystkie korzyści związane z Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Darmowa vs Plutonium';

  @override
  String get premiumFreeColumn => 'Bezpłatnie';

  @override
  String get premiumGiftBannerOne => 'Czeka na Ciebie nowy kod podarunkowy!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Masz $count nowych kodów podarunkowych czekających na Ciebie!';
  }

  @override
  String get premiumViewGifts => 'Wyświetl prezenty';

  @override
  String get premiumReadyToUpgrade => 'Chcesz ulepszyć?';

  @override
  String get premiumReadyToBuyGift => 'Chcesz kupić prezent?';

  @override
  String get premiumManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get premiumRedeemGiftCode => 'Wykorzystaj kod podarunkowy';

  @override
  String get premiumGiftBadge => 'Prezent';

  @override
  String get premiumCancelSubscriptionTitle => 'Anulować subskrypcję?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Zachowasz korzyści do następnej daty odnowienia. Potem masz 3-dniowy okres karencji na ponowne wykupienie subskrypcji i zachowanie historii subskrypcji.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Anuluj subskrypcję';

  @override
  String get premiumPurchaseHistoryTitle => 'Historia zakupów';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Twoje ostatnie faktury. Aby zmienić metodę płatności dla swojej subskrypcji, dodaj lub wybierz jedną w portalu rozliczeniowym i ustaw ją jako domyślną.';

  @override
  String get premiumManagePaymentMethods => 'Zarządzaj metodami płatności';

  @override
  String get premiumSelfServeRefundButton => 'Zwróć najnowszy zakup';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Kupując, akceptujesz <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Kupując, akceptujesz <terms>Warunki korzystania z usługi</terms>.',
      'other': 'Kupując, akceptujesz <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dokonując zakupu, zaakceptowano <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Dokonując zakupu, zaakceptowano <terms>Warunki korzystania z usługi</terms>.',
      'other':
          'Dokonując zakupu, zaakceptowano <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Warunki korzystania z usługi</terms> i <privacy>Polityka prywatności</privacy>',
      'terms': '<terms>Warunki korzystania z usługi</terms>',
      'other': '<privacy>Polityka prywatności</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktywne do $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Anulowanie';

  @override
  String premiumCancelsOn(String date) {
    return 'Anulowanie nastąpi $date. Korzyści pozostaną aktywne do tego czasu.';
  }

  @override
  String get premiumReactivateSubscription => 'Reaktywuj';

  @override
  String premiumGiftedUntil(String date) {
    return 'Prezent do $date. Nie odnawia się automatycznie.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Czas podarunku się zakończył. Zasubskrybuj, aby zachować Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Zostaniesz obciążony teraz. Twój pozostały czas prezentu zostanie dodany po okresie płatnym, więc nic się nie zmarnuje.';

  @override
  String get premiumComparisonFeatureColumn => 'Funkcja';

  @override
  String get premiumDisclaimerRefund =>
      'Zwrot środków możliwy w ciągu 3 dni od płatności, raz na 30 dni. Zwrot środków za subskrypcję powoduje jej anulowanie. Kupujący z UE/EOG zrzekają się 14-dniowego prawa do odstąpienia od umowy przy kasie, aby uzyskać natychmiastowy dostęp do treści. Użyj przycisku zwrotu środków w aplikacji zamiast obciążenia zwrotnego. Obciążenia zwrotne mogą trwale ograniczyć dostęp do konta. Stripe bezpiecznie obsługuje płatności. Nigdy nie widzimy pełnego numeru Twojej karty.';

  @override
  String get premiumTermsOfService => 'Warunki korzystania z usługi';

  @override
  String get premiumPrivacyPolicy => 'Polityka prywatności';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Nie udało się rozpocząć płatności';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Coś poszło nie tak podczas rozpoczynania płatności. Spróbuj ponownie za chwilę.';

  @override
  String get premiumPlanUnavailable =>
      'Ten plan jest niedostępny. Skontaktuj się z pomocą techniczną.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ten plan jest niedostępny. Skontaktuj się z administratorami tej instancji.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Ceny w tej wersji aplikacji są nieco wyższe, ponieważ $percent każdej płatności pokrywa koszty jej dystrybucji.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Dokończ płatność';

  @override
  String get premiumCompletePaymentBody =>
      'Teraz nastąpi przekierowanie do Stripe w celu dokończenia płatności. Po zakończeniu wróć do Fluxer.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Wybierz metodę płatności';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Zapłać przez Pix automatyczny, aby autoryzować cykliczne obciążenia bezpośrednio z Twojego brazylijskiego banku. Możesz też wybrać płatność kartą, aby wprowadzić dane karty kredytowej na następnym ekranie Stripe.';

  @override
  String get premiumUsePix => 'Użyj Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Zapłać za pomocą UPI, aby skonfigurować zgodny z RBI e-mandat ze swojego indyjskiego banku. Możesz też wybrać opcję użyj karty, aby wprowadzić dane karty kredytowej na następnym ekranie Stripe.';

  @override
  String get premiumUseUpi => 'Użyj UPI';

  @override
  String get premiumUseCard => 'Użyj karty';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nie udało się otworzyć portalu płatności';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Coś poszło nie tak podczas otwierania portalu płatności. Spróbuj ponownie za chwilę.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Masz już Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary zapewnia już stały dostęp, więc subskrypcja cykliczna nie jest potrzebna. Nadal możesz kupować prezenty dla innych.';

  @override
  String get premiumExistingSubscriptionTitle => 'Subskrypcja już istnieje';

  @override
  String get premiumExistingSubscriptionBody =>
      'Znaleźliśmy istniejącą subskrypcję Fluxer Plutonium dla tego konta. Zarządzaj nią w bezpiecznym portalu płatności, aby zaktualizować dane płatności lub sprawdzić status odnowienia. Jeśli właśnie zapłaciłeś, odczekaj minutę i otwórz tę stronę ponownie.';

  @override
  String get premiumPurchasesDisabledTitle => 'Zakupy niedostępne';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Zakupy są wyłączone dla tego konta. Skontaktuj się z $supportEmail, jeśli uważasz, że to błąd.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Zakupy są wyłączone dla tego konta. Skontaktuj się z administratorami tej instancji, jeśli uważasz, że to błąd.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Odbierz swoje konto, aby kupić Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Musisz zweryfikować swój adres e-mail, zanim będziesz mógł kupić Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Społeczności';

  @override
  String get premiumPerkMessageCharacterLimit => 'Limit znaków w wiadomości';

  @override
  String get premiumPerkFileUploadSize => 'Rozmiar przesyłanego pliku';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Używaj animowanych emoji';

  @override
  String get premiumPerkVideoQuality => 'Jakość wideo';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animowane awatary i banery profilowe';

  @override
  String get premiumPerkEarlyAccess => 'Wczesny dostęp do nowych funkcji';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Do 4K/60 kl./s';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly lub $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'lub';

  @override
  String get storePlutoniumManageHeading => 'Twoja subskrypcja';

  @override
  String get storePlutoniumCompareProfile =>
      'Osobny profil dla każdej społeczności';

  @override
  String get storePlutoniumCompareBadge =>
      'Odznaka subskrybenta na Twoim profilu';

  @override
  String get storePlutoniumCompareBackgrounds => 'Zapisane tła rozmów wideo';

  @override
  String get storePlutoniumCompareCommunities =>
      'Społeczności, do których możesz dołączyć';

  @override
  String get storePlutoniumCompareCharacters => 'Znaki w jednej wiadomości';

  @override
  String get storePlutoniumCompareUpload =>
      'Największy plik, jaki możesz przesłać';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Używaj animowanych emoji w wiadomościach';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Używaj niestandardowych emoji i naklejek w każdej społeczności';

  @override
  String get storePlutoniumCompareAvatar => 'Animowany awatar i baner profilu';

  @override
  String get storePlutoniumCompareThemes =>
      'Niestandardowe motywy dla aplikacji';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Dowiedz się więcej o Visionary.';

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
      'Niestandardowe emoji i naklejki na każdym czacie';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animowany profil, odznaka i wybrany 4-cyfrowy numer';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Osobny profil dla każdej społeczności';

  @override
  String get storePlutoniumHighlightsMore => 'I więcej';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Odnawia się automatycznie przez Google Play, dopóki nie anulujesz.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Automatycznie odnawia się przez App Store, dopóki nie anulujesz.';

  @override
  String get storePlutoniumAppleEula =>
      'Standardowe warunki użytkowania Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Przywróć zakupy';

  @override
  String get storePlutoniumRestoreDone =>
      'Twoja subskrypcja Plutonium została przywrócona.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Dla tego Apple Account nie ma subskrypcji Plutonium do przywrócenia.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nie udało się przywrócić zakupów. Spróbuj ponownie za chwilę.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Masz już subskrypcję Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account na tym urządzeniu już opłaca Plutonium na innym koncie Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Nie dodano Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store potwierdził Twój zakup, ale nie udało się dodać Plutonium do tego konta. Stuknij „Przywróć zakupy”, aby spróbować ponownie, lub skontaktuj się z pomocą techniczną, jeśli nadal nie działa.';

  @override
  String get storePlutoniumWaiting =>
      'Zakup otrzymany. Plutonium pojawi się tutaj po aktywacji.';

  @override
  String get storePlutoniumApprovalPending =>
      'Twój zakup czeka na zatwierdzenie. Plutonium zostanie dodane do Twojego konta po zatwierdzeniu.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nie udało się wczytać planów Plutonium. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get storePlutoniumRetry => 'Spróbuj ponownie';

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
      'Visionary już zawiera stały dostęp, więc cykliczna subskrypcja nie jest potrzebna.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Panel prywatności';

  @override
  String get userSettingsNavAuthorizedApps => 'Autoryzowane aplikacje';

  @override
  String get userSettingsNavBlockedUsers => 'Zablokowani użytkownicy';

  @override
  String get userSettingsNavLinkedDevices => 'Połączone urządzenia';

  @override
  String get userSettingsNavConnections => 'Połączenia';

  @override
  String get userSettingsNavLookAndFeel => 'Wygląd';

  @override
  String get userSettingsNavAccessibility => 'Dostępność';

  @override
  String get userSettingsNavChat => 'Czat';

  @override
  String get userSettingsNavAudioAndVideo => 'Dźwięk i wideo';

  @override
  String get userSettingsNavShortcuts => 'Skróty klawiszowe';

  @override
  String get audioAndVideoAudioSectionTitle => 'Dźwięk';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Skonfiguruj mikrofon, głośniki i przetwarzanie głosu.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Wideo';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Skonfiguruj jakość swojej kamery i udostępniania ekranu.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Zachowanie podczas rozmowy';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Kontroluj monity potwierdzenia podczas rozmów głosowych i wideo.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Urządzenie wejściowe';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Urządzenie wyjściowe';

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
  String get audioAndVideoDefaultDeviceLabel => 'Domyślne';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Użyj głośnika';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Gdy wyłączone, dźwięk odtwarzany jest przez słuchawkę lub podłączone słuchawki.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Głośność wejścia';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Głośność wyjściowa';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Przetwarzanie głosu';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Wyrazisty głos';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Zalecane. Oczyszcza dźwięk z mikrofonu, aby mowa była wyraźna.';

  @override
  String get audioAndVideoDirectInputLabel => 'Bezpośrednie wejście';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Wysyła dźwięk bez zmian. Najlepiej, jeśli używasz zewnętrznego oprogramowania audio.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Niestandardowe';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Dostosuj samodzielnie każde ustawienie: redukcję szumów, tłumienie echa i wzmocnienie.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Tłumienie szumów';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Brak';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Redukcja echa';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatyczna regulacja wzmocnienia';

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
  String get audioAndVideoMicTestStartLabel => 'Rozpocznij test mikrofonu';

  @override
  String get audioAndVideoMicTestStopLabel => 'Zatrzymaj test mikrofonu';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Odbij obraz z kamery';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Jakość obrazu z kamery';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Jakość udostępniania ekranu';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Liczba klatek na sekundę';

  @override
  String get audioAndVideoFrameRate15Label => '15 kl./s';

  @override
  String get audioAndVideoFrameRate30Label => '30 kl./s';

  @override
  String get audioAndVideoFrameRate60Label => '60 kl./s';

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
      'Nie pytaj przy ukrywaniu mojej kamery';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nie pytaj przy ukrywaniu mojego udostępniania ekranu';

  @override
  String get userSettingsNavNotifications => 'Powiadomienia';

  @override
  String get notificationsGeneralSectionTitle => 'Ogólne';

  @override
  String get notificationsEnableNotificationsLabel => 'Włącz powiadomienia';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Otrzymuj powiadomienia o nowych wiadomościach. Może być konieczne włączenie powiadomień dla aplikacji $productName w ustawieniach urządzenia. Aby uzyskać kontrolę nad powiadomieniami dla poszczególnych kanałów/społeczności, otwórz ustawienia powiadomień z menu społeczności.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Włącz powiadomienia na komputerze';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Korzysta z centrum powiadomień systemu operacyjnego. Aby dostosować powiadomienia dla konkretnego kanału lub społeczności, kliknij prawym przyciskiem myszy ikonę społeczności i otwórz ustawienia powiadomień.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Czas bezczynności przed powiadomieniami push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName zapobiega wysyłaniu powiadomień push na urządzenia mobilne, gdy pracujesz na komputerze. Wybierz, jak długo musisz być nieaktywny na komputerze, zanim zaczniesz otrzymywać powiadomienia push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuty';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Preferencje wzmianek';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferencje wzmianek w odpowiedziach';

  @override
  String get notificationsMentionNoPreferenceName => 'Bez preferencji';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Preferuj wzmianki';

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
      'Preferuj brak wzmianek';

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
      'Powiadomienia odczytywane na głos';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Włącz odtwarzanie mowy /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Pozwól /tts odczytać wiadomość na głos. Wyłączenie tego ustawienia sprawi, że polecenia będą wyświetlane jako zwykły tekst.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Dostosuj szybkość odtwarzania w ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Dostępność';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatyczne czytanie wiadomości';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Konwertuje przychodzące treści na mowę, niezależnie od tego, czy pochodzą z /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Wszystkie kanały';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Niech każda przychodząca wiadomość będzie odczytywana na głos, niezależnie od otwartego kanału.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Tylko aktywny kanał';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Odczytuje tylko wiadomości w przeglądanym kanale. Po przejściu do innego kanału odczytywanie również się na niego przełącza.';

  @override
  String get notificationsTtsModeNeverName => 'Nigdy automatycznie';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Pozostań w trybie cichym, chyba że ktoś ręcznie uruchomi /tts.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Czytaj wszystkie wiadomości na głos';

  @override
  String get notificationsSoundsSectionTitle => 'Dźwięki';

  @override
  String get notificationsMasterVolumeLabel => 'Głośność główna';

  @override
  String get notificationsMasterVolumeDescription =>
      'Ustawia głośność wszystkich efektów dźwiękowych. Indywidualne ustawienia dźwięków mają pierwszeństwo.';

  @override
  String get notificationsResetToDefaultVolume => 'Przywróć domyślną głośność';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Wyłącz wszystkie dźwięki powiadomień';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Twoje dotychczasowe ustawienia dźwięków powiadomień zostaną zachowane.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Pokaż więcej efektów dźwiękowych';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Pokaż mniej efektów dźwiękowych';

  @override
  String get notificationsPreviewSound => 'Podgląd dźwięku';

  @override
  String get notificationsPerSoundVolumeTitle =>
      'Głośność poszczególnych dźwięków';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Ustaw niestandardową głośność dla poszczególnych dźwięków. Dźwięki bez indywidualnych ustawień będą odtwarzane z głośnością główną.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktywne niestandardowe ustawienia głośności dźwięków: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Zgodnie z ustawieniami głównymi • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Zresetuj $label do głośności głównej';
  }

  @override
  String get notificationsResetAllOverrides => 'Zresetuj wszystkie zmiany';

  @override
  String notificationsMuteSound(String label) {
    return 'Wyłącz dźwięk powiadomienia $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Włącz dźwięk: $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Powiadomienia o wiadomościach społeczności';

  @override
  String get notificationsSoundDirectMessage =>
      'Powiadomienia o wiadomościach prywatnych';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Powiadomienia o wiadomościach z bieżącego kanału';

  @override
  String get notificationsSoundMute => 'Wyciszenie mikrofonu';

  @override
  String get notificationsSoundUnmute => 'Włączenie mikrofonu';

  @override
  String get notificationsSoundDeaf => 'Wyłączenie dźwięku';

  @override
  String get notificationsSoundUndeaf => 'Włączenie dźwięku';

  @override
  String get notificationsSoundUserJoin => 'Użytkownik dołącza do kanału';

  @override
  String get notificationsSoundUserLeave => 'Użytkownik opuszcza kanał';

  @override
  String get notificationsSoundUserMove => 'Użytkownik przeniósł kanał';

  @override
  String get notificationsSoundViewerJoin => 'Widz dołącza do transmisji';

  @override
  String get notificationsSoundViewerLeave => 'Widz opuszcza transmisję';

  @override
  String get notificationsSoundVoiceDisconnect => 'Rozmowa głosowa rozłączona';

  @override
  String get notificationsSoundIncomingRing => 'Połączenie przychodzące';

  @override
  String get notificationsSoundCameraOn => 'Kamera włączona';

  @override
  String get notificationsSoundCameraOff => 'Kamera wyłączona';

  @override
  String get notificationsSoundScreenShareStart =>
      'Rozpoczęcie udostępniania ekranu';

  @override
  String get notificationsSoundScreenShareStop =>
      'Zatrzymanie udostępniania ekranu';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nie udało się zaktualizować limitu czasu powiadomień push. Spróbuj ponownie.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nie udało się zaktualizować preferencji wzmianek. Spróbuj ponownie.';

  @override
  String get notificationsPermissionDeniedTitle => 'Powiadomienia zablokowane';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nie udało się włączyć powiadomień. Aby kontynuować, zezwól na uprawnienia do powiadomień.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Dostawca push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Dystrybutor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nie wybrano';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Wybierz dystrybutora';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Zmień dystrybutora push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Brama';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Przekaźnik Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'W użyciu';

  @override
  String get notificationsPushDeliveryRelayOff => 'Wyłączone';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nieużywany';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Przekaźnik powiadomień push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider dostarcza powiadomienia push tylko przez własną usługę, więc powiadomienia dla tego urządzenia przechodzą przez przekaźnik Fluxera.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Używaj przekaźnika push Fluxera';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Wyłączenie tej opcji usuwa rejestrację push tego urządzenia, więc przestanie ono otrzymywać powiadomienia push.';

  @override
  String get pushRelayConsentTitle => 'Przekaźnik powiadomień push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider dostarcza powiadomienia push tylko przez własną usługę, więc powiadomienia dla tego urządzenia przechodzą przez przekaźnik Fluxera.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Zaakceptuj ';

  @override
  String get pushRelayConsentNoticeLink =>
      'informację o prywatności przekaźnika push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', aby włączyć powiadomienia push na tym urządzeniu. Wystarczy zaakceptować raz na urządzenie.';

  @override
  String get pushRelayConsentAgree => 'Zaakceptuj i kontynuuj';

  @override
  String get pushRelayConsentDecline => 'Nie teraz';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Język i czas';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Język interfejsu';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Wybierz język używany w całej aplikacji';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format godziny';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Wybierz sposób wyświetlania godzin w aplikacji';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Wybór formatu godziny';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatycznie';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-godzinny';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-godzinny';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Czas według języka aplikacji: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Czas według ustawień systemu: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Użyj ustawień regionalnych systemu dla formatu godziny';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nie udało się zaktualizować formatu czasu';

  @override
  String get userSettingsNavDefaultApps => 'Domyślne aplikacje';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Przeglądarka internetowa';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Wybierz przeglądarkę, która będzie otwierać linki po ich kliknięciu.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jeśli aplikacja jest zainstalowana dla danej witryny, linki będą najpierw otwierane w tej aplikacji.';

  @override
  String get defaultAppsWebBrowserInApp => 'Przeglądarka w aplikacji';

  @override
  String get defaultAppsWebBrowserExternal => 'Przeglądarka zewnętrzna';

  @override
  String get userSettingsNavAppIcon => 'Ikona aplikacji';

  @override
  String get appIconSectionTitle => 'Ikona aplikacji';

  @override
  String get appIconSectionDescription =>
      'Wybierz ikonę, która pojawi się na ekranie głównym.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Wybierz ikonę wyświetlaną na ekranie głównym. Zmiana ikony powoduje ponowne uruchomienie aplikacji.';

  @override
  String get appIconAndroidChangeTitle => 'Zmienić ikonę aplikacji?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer uruchomi się ponownie, aby zastosować nową ikonę na ekranie głównym.';

  @override
  String get appIconAndroidChangeConfirm => 'Zmień ikonę';

  @override
  String get appIconOptionDefault => 'Domyślna';

  @override
  String get appIconOptionStarfield => 'Pole gwiazd';

  @override
  String get appIconOptionSweden => 'Szwecja';

  @override
  String get appIconOptionGreyscale => 'Odcienie szarości';

  @override
  String get appIconOptionRainbow => 'Tęcza';

  @override
  String get appIconOptionWaves => 'Fale';

  @override
  String get appIconOptionChromaticAberration => 'Aberracja chromatyczna';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistyczna';

  @override
  String get appIconOptionGreyscaleBrutalist =>
      'Brutalistyczna w odcieniach szarości';

  @override
  String get appIconUnsupported =>
      'Zmiana ikony aplikacji nie jest dostępna na tym urządzeniu.';

  @override
  String get userSettingsNavAdvanced => 'Zaawansowane';

  @override
  String get advancedPerformanceReportingTitle => 'Raportowanie wydajności';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Pomóż naprawiać błędy w tej aplikacji Fluxer, udostępniając dane o awariach i wydajności. Domyślnie ta opcja jest wyłączona.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Wysyłaj raporty o awariach i wydajności';

  @override
  String get advancedCrashReportingDescription =>
      'Raporty trafiają do systemu śledzenia błędów Fluxera, nawet gdy korzystasz z innej instancji. Są powiązane z losowym identyfikatorem tej instalacji i nie zawierają identyfikatora Twojego konta, nazw instancji ani treści wiadomości.';

  @override
  String get observabilityReportingConsentTitle => 'Pomóż naprawiać awarie';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer nieoczekiwanie się zamknął. Wysłanie raportu o awarii pomoże nam szybciej znaleźć i naprawić problem.';

  @override
  String get observabilityReportingConsentBody =>
      'Raporty zawierają logi awarii, błędy, dane o wydajności, czasy żądań sieciowych oraz ekrany i stuknięcia, które doprowadziły do problemu, powiązane z losowym identyfikatorem tej instalacji. Nigdy nie zawierają treści wiadomości i trafiają wyłącznie do własnego systemu śledzenia błędów Fluxer. Możesz to wyłączyć w dowolnym momencie.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Aby włączyć to później, otwórz Ustawienia → Zaawansowane → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Wysyłaj raporty o awariach';

  @override
  String get observabilityReportingConsentDecline => 'Nie pytaj ponownie';

  @override
  String get observabilityReportingConsentNotNow => 'Nie teraz';

  @override
  String get advancedSettingsConfigure => 'Skonfiguruj';

  @override
  String get advancedSettingsCategoryPrivacy => 'Prywatność';

  @override
  String get advancedSettingsCategoryAppearance => 'Wygląd';

  @override
  String get advancedSettingsCategoryAccessibility => 'Dostępność';

  @override
  String get advancedSettingsCategoryChat => 'Czat';

  @override
  String get advancedSettingsCategoryMedia => 'Multimedia';

  @override
  String get advancedSettingsCategoryVoice => 'Głos';

  @override
  String get advancedSettingsCategoryDeveloper => 'Deweloper';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Włącz zaznaczanie tekstu';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Zezwól na zaznaczanie tekstu w aplikacji';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Włącz miniatury wideo podczas przewijania';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatura lub klatka wideo podczas przewijania';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Informacje zwrotne';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Informacja zwrotna wibracyjna dla stuknięć i akcji. Nie będzie synchronizowana między urządzeniami.';

  @override
  String get advancedSettingShowNekoLabel => 'Pokaż Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Kociak Neko goniący Twój kursor';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Pokaż Neko przy wprowadzaniu tekstu na czacie';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animacja przybliżenia';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Przybliż logo, gdy opuszczasz ekran powitalny';

  @override
  String get advancedSettingSplashQuotesLabel => 'Cytaty na ekranie powitalnym';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Pokazuj losowy cytat na ekranie powitalnym. Nie synchronizuje się między urządzeniami.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Podpowiedzi klawiaturowe';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Wskazówki dotyczące skrótów klawiszowych w dymkach';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Zachowanie podczas dołączania do kanału głosowego';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Potwierdzenie lub dwukrotne kliknięcie przy dołączaniu do kanałów głosowych społeczności';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Wymagaj dwukrotnego kliknięcia, aby dołączyć do kanałów głosowych';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Pytaj o potwierdzenie przed dołączeniem do kanałów głosowych';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Automatycznie wysyłaj GIF-y po wybraniu';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Automatyczne wysyłanie GIF-ów z panelu wyboru bez potwierdzenia';

  @override
  String get advancedSettingMediaButtonsLabel => 'Przyciski multimediów';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Dostosuj, które przyciski i wskaźniki mają być wyświetlane na załącznikach multimedialnych i osadzonych treściach';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Prześlij załączniki przed wysłaniem wiadomości';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Rozpocznij przesyłanie załączników natychmiast po dodaniu ich do pola wiadomości';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Usuwaj parametry śledzenia z adresów URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automatycznie usuwaj parametry śledzenia z adresów URL w wysyłanych wiadomościach';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Zawsze ufaj linkom zewnętrznym';

  @override
  String get advancedSettingSearchEnginesLabel => 'Wyszukiwarki';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Skonfiguruj wyszukiwarki używane do wyszukiwania zaznaczonego tekstu';

  @override
  String get advancedSettingTranslatorsLabel => 'Translatory';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Skonfiguruj dostawców tłumaczeń używanych do tłumaczenia wybranego tekstu';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Wyszukiwanie obrazem';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Dostawcy wyszukiwania obrazem';

  @override
  String get advancedSettingMessageActionBarLabel => 'Pasek akcji wiadomości';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Dostosuj pasek akcji, który pojawia się po najechaniu kursorem na wiadomości';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Autouzupełnianie wyrażeń';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Wybierz, co ma się wyświetlać po wpisaniu dwukropka w polu wiadomości';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Przyciski wprowadzania wiadomości';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Wybierz, które przyciski mają być wyświetlane w polu wprowadzania wiadomości';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Przewiń na dół po wysłaniu wiadomości';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Wybierz sposób przewijania czatu po wysłaniu wiadomości';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Pomiń potwierdzenie „Oznacz wszystkie jako przeczytane”';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Oznacz wszystkie nieprzeczytane kanały w skrzynce odbiorczej jako przeczytane natychmiast, bez pytania o potwierdzenie';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Domyślnie ukrywaj wyciszone kanały';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Ukrywaj wyciszone kanały na paskach bocznych społeczności';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Pokaż wskaźnik GIF-ów';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Pokaż wskaźnik wygaśnięcia załącznika';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Pokaż przycisk usuwania';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Pokaż przycisk pobierania';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Pokaż przycisk ukrywania osadzonych treści';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Pokaż pasek akcji wiadomości';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Pokaż tylko przycisk \"Więcej\"';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Pokaż szybkie reakcje';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Włącz rozwijanie klawiszem Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Pokaż domyślne emoji w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Pokaż niestandardowe emoji w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Pokaż naklejki w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Pokaż przycisk GIF-ów';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Pokaż przycisk naklejek';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Pokaż przycisk emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Pokaż przycisk wysyłania';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Pokaż alerty o nowych urządzeniach';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Pytaj o nowe urządzenia audio';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Sterowanie głośnością połączenia';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Pokaż suwaki głośności uczestników dla poszczególnych urządzeń w menu głosowych';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Zachowanie podglądu udostępniania ekranu';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Zachowanie podglądu, odłączanego okna i miniatury transmisji';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Kodek udostępniania ekranu';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Kodek wideo do udostępniania ekranu';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatycznie (zalecane)';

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
      'Wstrzymaj podgląd udostępniania ekranu w tle';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Ukryj miniaturę podglądu mojej transmisji';

  @override
  String get advancedSettingDeveloperModeLabel => 'Włącz tryb programisty';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Włącz tryb programisty';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Domyślna wyszukiwarka';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Wybierz domyślną wyszukiwarkę używaną podczas wyszukiwania zaznaczonego tekstu.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Wbudowane wyszukiwarki';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Włącz lub wyłącz wbudowane wyszukiwarki. Włączone wyszukiwarki pojawią się w menu kontekstowym wiadomości po zaznaczeniu tekstu.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Własne wyszukiwarki';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Dodaj własne wyszukiwarki z niestandardowym wzorcem adresu URL. Użyj „$query” jako symbolu zastępczego dla tekstu wyszukiwania.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Dodaj wyszukiwarkę';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Włącz co najmniej jedną wyszukiwarkę poniżej.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Usuń wyszukiwarkę';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Domyślny translator';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Wybierz domyślny translator do tłumaczenia zaznaczonego tekstu.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Wbudowane translatory';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Włącz lub wyłącz wbudowane translatory. Włączone translatory pojawią się w menu kontekstowym wiadomości po zaznaczeniu tekstu.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Własne translatory';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Dodaj własne tłumaczenia za pomocą niestandardowego wzorca adresu URL. Użyj `$query` jako symbolu zastępczego dla tekstu do przetłumaczenia.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Dodaj translator';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Włącz co najmniej jeden translator poniżej.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Usuń translator';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Domyślne wyszukiwanie obrazem';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Wybierz domyślną usługę wyszukiwania obrazem, która będzie używana podczas wyszukiwania obrazu.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Wbudowane wyszukiwanie obrazem';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Włącz lub wyłącz wbudowanych dostawców wyszukiwania obrazem. Włączeni dostawcy pojawiają się w opcjach obrazów.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Własne wyszukiwanie obrazem';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Dodaj własnych dostawców wyszukiwania obrazem wstecz z niestandardowym wzorcem adresu URL. Użyj `$url` jako symbolu zastępczego dla adresu URL obrazu.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Dodaj wyszukiwanie obrazem';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Szukaj w $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Przetłumacz w $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Włącz co najmniej jednego z poniższych dostawców wyszukiwania obrazem.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Usuń wyszukiwanie obrazem';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Dodaj wyszukiwarkę';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Edytuj wyszukiwarkę';

  @override
  String get advancedSettingAddTranslatorTitle => 'Dodaj dostawcę tłumaczeń';

  @override
  String get advancedSettingEditTranslatorTitle => 'Edytuj dostawcę tłumaczeń';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Dodaj wyszukiwarkę do wyszukiwania obrazem';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Edytuj wyszukiwarkę obrazem';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nazwa';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Wzorzec adresu URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Moja wyszukiwarka';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mój translator';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Moje wyszukiwanie obrazem';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Użyj „$query”, gdzie powinna zostać wstawiona wyszukiwana fraza.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Użyj „$query”, aby wstawić tekst do przetłumaczenia.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Użyj „$url”, aby wstawić adres URL obrazu.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Nazwa jest wymagana.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Wymagany jest wzorzec adresu URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Wzorzec adresu URL musi zawierać symbol zastępczy „$query”.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Wzorzec adresu URL musi zawierać parametr „$url”.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Wzorzec adresu URL musi być prawidłowym adresem URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Dodaj';

  @override
  String get advancedSettingEditSearchProviderAction => 'Edytuj';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Usuń';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Czy na pewno chcesz usunąć $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikacje';

  @override
  String get userSettingsNavAppLogs => 'Logi aplikacji';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Polityka prywatności aplikacji Fluxer';

  @override
  String get userSettingsTitle => 'Ustawienia';

  @override
  String get userSettingsCopyAppInfo => 'Kopiuj informacje o aplikacji';

  @override
  String get userSettingsNavDeveloperTools => 'Narzędzia deweloperskie';

  @override
  String get userSettingsNavLimitsConfig => 'Konfiguracja limitów';

  @override
  String get userSettingsNavFeatureFlags => 'Flagi funkcji';

  @override
  String get userSettingsNavHelp => 'Pomoc i wsparcie';

  @override
  String get userSettingsNavWhatsNew => 'Co nowego';

  @override
  String get userSettingsJoinFluxerLabs => 'Dołącz do Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Prześlij opinię';

  @override
  String get userSettingsNavAppLicenses => 'Licencje aplikacji';

  @override
  String get userSettingsAppLicensesDescription =>
      'Oprogramowanie open source używane w tej aplikacji. Ta aplikacja jest zbudowana przy użyciu Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nie udało się załadować licencji aplikacji.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencji',
      one: '1 licencja',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Wyloguj się';

  @override
  String get userSettingsLogOutConfirmTitle => 'Wylogować się?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Zawsze możesz zalogować się ponownie.';

  @override
  String get quickSwitcherTabSearch => 'Szukaj';

  @override
  String get quickSwitcherTabFriends => 'Znajomi';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Szukaj kanałów, osób lub społeczności';

  @override
  String get quickSwitcherSearchFriends => 'Szukaj znajomych';

  @override
  String get quickSwitcherNoMatchesFound => 'Brak wyników';

  @override
  String get quickSwitcherEmptyHint =>
      'Spróbuj innej nazwy lub użyj prefiksów @ / # / ! / *, aby filtrować wyniki.';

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
  String get quickSwitcherSectionPeople => 'Osoby';

  @override
  String get quickSwitcherSectionTextChannels => 'Kanały tekstowe';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Kanały głosowe';

  @override
  String get quickSwitcherSectionCommunities => 'Społeczności';

  @override
  String get quickSwitcherHomeLabel => 'Start';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Wiadomości prywatne';

  @override
  String get quickSwitcherUserSettingsLabel => 'Ustawienia użytkownika';

  @override
  String get quickSwitcherNotificationsLabel => 'Powiadomienia';

  @override
  String get quickSwitcherBookmarksLabel => 'Zakładki';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Usuń zakładkę';

  @override
  String get savedMessagesAddedToast => 'Dodano do zakładek';

  @override
  String get savedMessagesRemovedToast => 'Usunięto z zakładek';

  @override
  String get quickSwitcherMentionsLabel => 'Wzmianki';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Brak znajomych';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Dodaj znajomego, aby zacząć.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Brak znajomych pasujących do wyszukiwania';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Spróbuj innej nazwy.';

  @override
  String get uiClose => 'Zamknij';

  @override
  String get chatJumpToBottom => 'Przejdź na dół';

  @override
  String get chatUnreadDividerNew => 'Nowe';

  @override
  String get uiConfirm => 'Potwierdź';

  @override
  String get uiUnderstood => 'Rozumiem';

  @override
  String get uiLoading => 'Ładowanie';

  @override
  String get uiSearch => 'Szukaj';

  @override
  String get uiStartCall => 'Rozpocznij połączenie';

  @override
  String get uiStartVideoCall => 'Rozpocznij rozmowę wideo';

  @override
  String get uiPlay => 'Odtwórz';

  @override
  String get uiPause => 'Wstrzymaj';

  @override
  String get uiDownload => 'Pobierz';

  @override
  String get uiMoreActions => 'Więcej działań';

  @override
  String get uiUnsavedChanges => 'Niezapisane zmiany';

  @override
  String get uiReset => 'Resetuj';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Otwórz próbnik kolorów';

  @override
  String get uiSelectPlaceholder => 'Wybierz';

  @override
  String get uiSearchPlaceholder => 'Szukaj';

  @override
  String get uiNoOptionsFound => 'Nie znaleziono opcji';

  @override
  String get uiDismissNotification => 'Odrzuć powiadomienie';

  @override
  String get uiColorPickerTitle => 'Wybór koloru';

  @override
  String get mentionConfirmTitle => 'Wzmiankować wszystkich?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Powiadomi to $count członków. Kontynuować?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Powiadomi to $count członków online. Kontynuować?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Powiadomimy $count członków z rolą $roleName. Kontynuować?';
  }

  @override
  String get mentionConfirmButton => 'Wspomnij';

  @override
  String get composerEmojiUnavailable => 'Nie możesz użyć tej emotikony tutaj.';

  @override
  String get instanceUrlLabel => 'Adres URL instancji';

  @override
  String get instanceUrlPlaceholder =>
      'Wprowadź adres URL instancji (np. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Użyj fluxer.com dla oficjalnej instancji lub dokładnego adresu URL instancji hostowanej samodzielnie.';

  @override
  String get resetToDefaultInstance => 'Resetuj do Fluxer';

  @override
  String get instanceConnect => 'Połącz';

  @override
  String get instanceConnecting => 'Łączenie…';

  @override
  String get instanceConnectFailed => 'Nie udało się połączyć z instancją';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nie udało się połączyć z $domain. Spróbuj ponownie.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nie udało się odczytać konfiguracji tej instancji. Sprawdź adres i spróbuj ponownie.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Ta instancja jest zbyt stara dla tej aplikacji. Poproś osobę zarządzającą $domain o zaktualizowanie Fluxera.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain działa na nowszej wersji Fluxera niż ta aplikacja. Zaktualizuj aplikację i spróbuj ponownie.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain nie używa bezpiecznego połączenia (https). Fluxer łączy się przez http tylko z instancjami w Twojej sieci lokalnej.';
  }

  @override
  String get instanceCompatibilityTitle => 'Nie można użyć tej instancji';

  @override
  String get instanceCompatibilityRetry => 'Spróbuj ponownie';

  @override
  String get instanceCompatibilityUpdateApp => 'Zaktualizuj aplikację';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Sprawdź aktualizacje na stronie statusu.';

  @override
  String get instanceCompatibilityStatusPageLink => 'strona statusu';

  @override
  String get recentInstances => 'Ostatnie instancje';

  @override
  String removeRecentInstance(String domain) {
    return 'Usuń $domain z ostatnich instancji';
  }

  @override
  String get instanceSheetTitle => 'Połącz z instancją';

  @override
  String get changeInstance => 'Zmień';

  @override
  String get instanceConnectionRequired =>
      'Połącz z instancją, aby się zalogować';

  @override
  String get guildNavbarDirectMessages => 'Wiadomości prywatne';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Odkrywaj społeczności';

  @override
  String get discoveryExplore => 'Odkrywaj';

  @override
  String get discoveryExplorePublicCommunities =>
      'Przeglądaj publiczne społeczności';

  @override
  String get discoveryListingSubheading =>
      'Chcesz umieścić swoją społeczność tutaj? Złóż wniosek, jeśli spełniasz wymagania w ustawieniach swojej społeczności > Odkrywaj.';

  @override
  String get discoverySearchCommunities => 'Szukaj społeczności';

  @override
  String get discoveryFilterByLanguage => 'Filtruj według języka';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Wszystkie języki';

  @override
  String get discoveryAllCategories => 'Wszystkie';

  @override
  String get discoveryCategoryGaming => 'Gry';

  @override
  String get discoveryCategoryMusic => 'Muzyka';

  @override
  String get discoveryCategoryEntertainment => 'Rozrywka';

  @override
  String get discoveryCategoryEducation => 'Edukacja';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Nauka i technologia';

  @override
  String get discoveryCategoryContentCreator => 'Twórca treści';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime i manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmy i TV';

  @override
  String get discoveryCategoryOther => 'Inne';

  @override
  String get discoveryNoCommunitiesMatch => 'Brak pasujących społeczności.';

  @override
  String get discoveryJoinCommunity => 'Dołącz do społeczności';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Dołączono';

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
      other: '$countString członków',
      one: '1 członek',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Brak opisu.';

  @override
  String get discoveryCommunities => 'Społeczności';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nie udało się dołączyć do tej społeczności';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Coś poszło nie tak. Spróbuj ponownie za chwilę.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ta społeczność jest pełna';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ta społeczność osiągnęła limit członków, więc nie możesz do niej teraz dołączyć.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Osiągnięto limit społeczności';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Należysz do maksymalnej liczby społeczności. Opuść jedną i spróbuj ponownie.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Nie możesz dołączyć do tej społeczności';

  @override
  String get discoveryJoinErrorBannedMessage => 'Masz bana w tej społeczności.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ta społeczność nie jest już dostępna';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Być może społeczność opuściła sekcję „Odkrywaj” lub wyłączyła możliwość dołączania. Odśwież stronę, a już jej nie zobaczysz.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Działasz za szybko';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get guildNavbarAddCommunity => 'Dodaj społeczność';

  @override
  String get guildNavbarHelp => 'Pomoc';

  @override
  String get scrollIndicatorNew => 'Nowe';

  @override
  String get scrollIndicatorNewMessages => 'Nowe wiadomości';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Zwiń folder „$folderName”';
  }

  @override
  String get guildNavbarGuildSelected => 'wybrano';

  @override
  String get guildNavbarGuildUnread => 'nieprzeczytane';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wzmianek',
      one: '1 wzmianka',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'wyciszono';

  @override
  String get authShowPassword => 'Pokaż hasło';

  @override
  String get authHidePassword => 'Ukryj hasło';

  @override
  String get authCheckStillWorking => 'Nadal pracujemy…';

  @override
  String get authVerificationFailed =>
      'Nie udało się ukończyć weryfikacji. Spróbuj ponownie.';

  @override
  String get chatLoadingMessages => 'Ładowanie wiadomości';

  @override
  String get friendsMessageFriend => 'Wyślij wiadomość';

  @override
  String get friendsFriendActions => 'Akcje znajomego';

  @override
  String get friendsAcceptRequest => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get friendsDeclineRequest => 'Odrzuć zaproszenie do znajomych';

  @override
  String get friendsCancelRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get friendsOpenInbox => 'Skrzynka odbiorcza';

  @override
  String get friendsPageTitle => 'Moi znajomi';

  @override
  String get friendsActiveNowTitle => 'Aktywni teraz';

  @override
  String get friendsActiveNowEmptyTitle => 'Na razie tu cicho...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Gdy znajomi są aktywni na kanałach głosowych, ich aktywność pojawi się tutaj.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Wszyscy';

  @override
  String get friendsTabPending => 'Oczekujące';

  @override
  String get friendsTabBlocked => 'Zablokowani';

  @override
  String get friendsSearchOnline => 'Szukaj znajomych online';

  @override
  String get friendsSearchAll => 'Szukaj znajomych';

  @override
  String get friendsSearchPending => 'Szukaj oczekujących zaproszeń';

  @override
  String get friendsSearchBlocked => 'Szukaj zablokowanych użytkowników';

  @override
  String get friendsEmptySearchTitle =>
      'Brak znajomych pasujących do wyszukiwania';

  @override
  String get friendsEmptySearchBody =>
      'Spróbuj innej nazwy lub sprawdź pisownię.';

  @override
  String get friendsEmptyOnlineTitle => 'Brak znajomych online';

  @override
  String get friendsEmptyOnlineBody =>
      'Gdy tylko pojawią się online, zobaczysz ich tutaj.';

  @override
  String get friendsEmptyAllTitle => 'Brak znajomych';

  @override
  String get friendsEmptyAllBody =>
      'Tam, dokąd zmierzamy, potrzebujemy więcej znajomych.';

  @override
  String get friendsEmptyPendingTitle => 'Brak oczekujących zaproszeń';

  @override
  String get friendsEmptyPendingBody =>
      'Tutaj pojawią się oczekujące zaproszenia do znajomych.';

  @override
  String get friendsEmptyBlockedBody => 'Nikogo nie zablokowano.';

  @override
  String get friendsOutgoingStatus => 'Wysłane zaproszenie do znajomych';

  @override
  String get friendsBlockedStatus => 'Zablokowany';

  @override
  String get profileRemoveFriend => 'Usuń znajomego';

  @override
  String get profileUnblockUser => 'Odblokuj użytkownika';

  @override
  String get profileAcceptFriendRequest =>
      'Zaakceptuj zaproszenie do znajomych';

  @override
  String get profileCancelFriendRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get profileSendFriendRequest => 'Dodaj znajomego';

  @override
  String get accountOverflowMenu => 'Opcje konta';

  @override
  String get navHome => 'Główna';

  @override
  String get navNotifications => 'Powiadomienia';

  @override
  String get navYou => 'Ty';

  @override
  String get guildFolderSettingsTitle => 'Ustawienia folderu';

  @override
  String get guildFolderNameLabel => 'Nazwa folderu';

  @override
  String get guildFolderColorLabel => 'Kolor folderu';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Pokaż ikonę po zwinięciu';

  @override
  String get guildFolderIconLabel => 'Ikona folderu';

  @override
  String get guildFolderDelete => 'Usuń folder';

  @override
  String get guildFolderIconFolder => 'Folder';

  @override
  String get guildFolderIconStar => 'Gwiazdka';

  @override
  String get guildFolderIconHeart => 'Serce';

  @override
  String get guildFolderIconBookmark => 'Zakładka';

  @override
  String get guildFolderIconGameController => 'Kontroler gier';

  @override
  String get guildFolderIconShield => 'Osłona';

  @override
  String get guildFolderIconMusicNote => 'Nuta';

  @override
  String get guildFolderMarkAsRead => 'Oznacz folder jako przeczytany';

  @override
  String get guildBulkMuteCommunities => 'Wycisz społeczności';

  @override
  String get guildBulkUnmuteCommunities => 'Cofnij wyciszenie społeczności';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Ustawienia powiadomień społeczności';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Ustawienia prywatności społeczności';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Zezwól na @everyone i @here';

  @override
  String get guildBulkAllowRoleMentions => 'Zezwól na wzmianki o rolach';

  @override
  String get guildBulkEnableMobilePush =>
      'Włącz powiadomienia push na urządzeniach mobilnych';

  @override
  String get guildBulkDisableMobilePush =>
      'Wyłącz powiadomienia push na urządzeniach mobilnych';

  @override
  String get guildBulkAllowDirectMessages => 'Zezwól na wiadomości prywatne';

  @override
  String get guildBulkBlockDirectMessages => 'Blokuj wiadomości prywatne';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Zezwól na wiadomości prywatne od botów';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blokuj wiadomości prywatne od botów';

  @override
  String get guildNavbarGroupDm => 'Czat grupowy';

  @override
  String get guildNavbarCreateChannel => 'Utwórz kanał';

  @override
  String get guildNavbarChannelType => 'Typ kanału';

  @override
  String get guildNavbarTextChannel => 'Kanał tekstowy';

  @override
  String get guildNavbarTextChannelDescription =>
      'Wysyłaj wiadomości, obrazy, GIF-y i emotikony';

  @override
  String get guildNavbarVoiceChannel => 'Kanał głosowy';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Spotkaj się razem przez głos, wideo i udostępnianie ekranu';

  @override
  String get guildNavbarLinkChannel => 'Połącz kanał';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Szybki dostęp do zewnętrznej strony internetowej lub zasobu';

  @override
  String get guildNavbarNameLabel => 'Nazwa';

  @override
  String get guildNavbarNewChannelHint => 'nowy-kanał';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Wybór typu kanału';

  @override
  String get guildNavbarPrivateChannel => 'Kanał prywatny';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Tylko wybrani członkowie i role będą mogli zobaczyć ten kanał.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Dodaj członków lub role';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Szukaj członków lub ról';

  @override
  String get guildNavbarCreateCategory => 'Utwórz kategorię';

  @override
  String get guildNavbarNewCategoryHint => 'Nowa kategoria';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Zaproś znajomych do $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Odbiorcy zostaną przekierowani do #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Szukaj znajomych';

  @override
  String get guildNavbarNoFriendsYet => 'Brak znajomych';

  @override
  String get guildNavbarNoResults => 'Brak wyników';

  @override
  String get guildNavbarInviteLinkPrompt => 'Lub wyślij zaproszenie znajomemu:';

  @override
  String get guildNavbarInviteLink => 'Link z zaproszeniem';

  @override
  String get guildNavbarCopy => 'Kopiuj';

  @override
  String get guildNavbarCopied => 'Skopiowano!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Twój link zaproszenia wygasa za 7 dni.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ten link z zaproszeniem nigdy nie wygasa.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Twój link zaproszenia wygasa za $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Edytuj link z zaproszeniem';

  @override
  String get guildNavbarInviteLinkSettings => 'Ustawienia linku z zaproszeniem';

  @override
  String get guildNavbarExpireAfter => 'Wygasa po';

  @override
  String get guildNavbarMaxUses => 'Maksymalna liczba użyć';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Przyznaj tymczasowe członkostwo';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Członkowie zostaną usunięci po przejściu w tryb offline, chyba że przypisano rolę';

  @override
  String get guildNavbarCreateNewLink => 'Utwórz nowy link';

  @override
  String get guildNavbarSent => 'Wysłano';

  @override
  String get guildNavbarInvite => 'Zaproś';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Opuść społeczność';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Czy na pewno chcesz opuścić tę społeczność? Nie będziesz już widzieć żadnych wiadomości.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Opuść społeczność';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tej społeczności?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Trwale usuń każdą wiadomość, którą tu wysłałeś, we wszystkich kanałach. Nie można tego cofnąć.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Usuń moje wiadomości';

  @override
  String get guildNavbarDeletedYourMessages => 'Usunięto Twoje wiadomości';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nie udało się usunąć Twoich wiadomości';

  @override
  String get guildNavbarRemoveOverride => 'Usuń indywidualne ustawienie';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Wyciszono do $formattedDate';
  }

  @override
  String get channelMutedHint => 'Wyciszono';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Dostępne tylko dla personelu $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Zaproszenia są obecnie wstrzymane w tej społeczności';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Zaproszenia wstrzymane z powodu podejrzenia nalotu';

  @override
  String get guildNavbarDurationNever => 'nigdy';

  @override
  String get guildNavbarDuration30Minutes => '30 minut';

  @override
  String get guildNavbarDuration1Hour => '1 godzina';

  @override
  String get guildNavbarDuration6Hours => '6 godzin';

  @override
  String get guildNavbarDuration12Hours => '12 godzin';

  @override
  String get guildNavbarDuration1Day => '1 dzień';

  @override
  String get guildNavbarDuration7Days => '7 dni';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekund';
  }

  @override
  String get guildNavbarNever => 'Nigdy';

  @override
  String get guildNavbarNoLimit => 'Bez limitu';

  @override
  String get guildNavbarOneUse => '1 użycie';

  @override
  String guildNavbarUses(int count) {
    return '$count użyć';
  }

  @override
  String get guildMenuMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get guildMenuInviteMembers => 'Zaproś członków';

  @override
  String get guildMenuCommunitySettings => 'Ustawienia społeczności';

  @override
  String get guildMenuEditCommunityProfile => 'Edytuj profil w społeczności';

  @override
  String get guildMenuUnmuteCommunity => 'Cofnij wyciszenie społeczności';

  @override
  String get guildMenuMuteCommunity => 'Wycisz społeczność';

  @override
  String get guildMenuHideMutedChannels => 'Ukryj wyciszone kanały';

  @override
  String get guildMenuDebugCommunity => 'Debuguj społeczność';

  @override
  String get guildMenuCopyCommunityId => 'Kopiuj identyfikator społeczności';

  @override
  String get guildMenuReportCommunity => 'Zgłoś społeczność';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Do $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Ogólne';

  @override
  String get guildMenuSettingsRoles => 'Role i uprawnienia';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Naklejki';

  @override
  String get guildMenuSettingsSafetyModeration => 'Bezpieczeństwo i moderacja';

  @override
  String get guildMenuSettingsActivityLog => 'Dziennik aktywności';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooki';

  @override
  String get guildMenuSettingsDiscovery => 'Odkrywaj';

  @override
  String get guildMenuSettingsMembers => 'Członkowie';

  @override
  String get guildMenuSettingsInviteLinks => 'Zaproszenia';

  @override
  String get guildMenuSettingsBans => 'Zbanowani';

  @override
  String get guildMenuSettingsChannels => 'Kanały';

  @override
  String get guildSettingsNoPermission =>
      'Nie masz uprawnień do przeglądania tej karty ustawień.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikona';

  @override
  String get guildSettingsOverviewBannerTitle => 'Baner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nazwa';

  @override
  String get guildSettingsOverviewNameHint => 'Moja wspaniała społeczność';

  @override
  String get guildSettingsCreateRole => 'Utwórz rolę';

  @override
  String get guildSettingsRolesListTitle => 'Role';

  @override
  String get guildSettingsRolesNewRole => 'Nowa rola';

  @override
  String get guildSettingsRolesDeleteRole => 'Usuń rolę';

  @override
  String get guildSettingsRolesBackToRoles => 'Wróć do ról';

  @override
  String get guildSettingsBackToSettings => 'Wróć do ustawień';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Edytuj „$name”';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Skonfiguruj ustawienia i uprawnienia roli';

  @override
  String get guildSettingsRolesDisplaySection => 'Wyświetlanie';

  @override
  String get guildSettingsRolesRoleName => 'Nazwa roli';

  @override
  String get guildSettingsRolesRoleColor => 'Kolor roli';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Wpisz kolor (wartość szesnastkowa, rgb(), hsl() lub nazwa) albo użyj próbnika.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Wyświetlaj tę rolę oddzielnie';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Wyświetla członków z tą rolą w osobnej sekcji na liście członków.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Zezwól na wzmianki dla tej roli';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Członkowie z uprawnieniem „$permission” zawsze mogą oznaczać role, niezależnie od tego ustawienia.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikona roli';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Prześlij obraz lub wybierz emoji. Przy nazwie członka widać ikonę jego najwyższej roli, która ma ikonę.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Co najmniej $minimumSize, do $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Prześlij ikonę roli';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Obecna ikona roli, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Obecna ikona roli, przesłany obraz';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Wybierz emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Prześlij obraz';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Usuń ikonę';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animowane ikony nie są obsługiwane. Użyj statycznego obrazu.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ten typ pliku nie jest obsługiwany. Obsługiwane typy to $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Nie udało się wczytać tego obrazu. Spróbuj innego.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Tak wyglądają wiadomości';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikona roli, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Przytnij ikonę roli';

  @override
  String get roleIconCropSave => 'Zapisz ikonę';

  @override
  String get roleIconCropSkip => 'Pomiń kadrowanie';

  @override
  String get roleIconCropFailed =>
      'Nie udało się przyciąć ikony. Spróbuj ponownie.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Przeciągnij, aby zmienić położenie ikony roli, i użyj kółka przewijania lub gestu szczypania, aby powiększyć. Zalecany minimalny rozmiar to $minimumWidth×$minimumHeight pikseli.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Użyj tego przycisku, aby szybko wyczyścić wszystkie uprawnienia.';

  @override
  String get guildSettingsRolesClearPermissions => 'Wyczyść uprawnienia';

  @override
  String get guildSettingsRolesPermissionsSection => 'Uprawnienia';

  @override
  String get guildSettingsRolesSearchPermissions => 'Szukaj uprawnień';

  @override
  String get guildSettingsRolesDenseLayout => 'Zwarty układ';

  @override
  String get guildSettingsRolesComfyLayout => 'Wygodny układ';

  @override
  String get guildSettingsRolesSingleColumn => 'Jedna kolumna';

  @override
  String get guildSettingsRolesTwoColumns => 'Dwie kolumny';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Nie znaleziono uprawnień';

  @override
  String get guildSettingsRolesHoistOrder => 'Kolejność wyróżnionych ról';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Przywróć domyślne';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Przeciągnij role, aby zmienić ich kolejność wyświetlania na liście członków.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Brak wyróżnionych ról. Włącz dla roli opcję „Wyświetlaj tę rolę oddzielnie”, aby ją tu zobaczyć.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby edytować te uprawnienia';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Nie możesz edytować roli na poziomie Twojej najwyższej roli ani wyżej';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Nie możesz przyznać uprawnienia, którego sam nie masz';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Nie możesz usunąć tego uprawnienia, ponieważ usunęłoby to je również Tobie';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Role zaktualizowane pomyślnie';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rola utworzona pomyślnie';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rola usunięta pomyślnie';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Przywrócono domyślną kolejność wyróżnionych ról';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Nazwa roli jest wymagana';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Nadaj roli nazwę przed zapisaniem.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Nie udało się utworzyć roli';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nie udało się zaktualizować ról';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Nie udało się usunąć roli';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Nie można usunąć „$name”. Spróbuj ponownie.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nie udało się zresetować kolejności wyświetlania';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Spróbuj ponownie za chwilę.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Czy na pewno chcesz usunąć rolę $name? Wszyscy członkowie z tą rolą ją utracą.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Cała społeczność';

  @override
  String get permissionCategoryMessagesMedia => 'Wiadomości i multimedia';

  @override
  String get permissionCategoryModeration => 'Moderacja';

  @override
  String get permissionCategoryChannelAccess => 'Dostęp do kanału';

  @override
  String get permissionCategoryChannelManagement => 'Zarządzanie kanałami';

  @override
  String get permissionCategoryAudioVideo => 'Dźwięk i wideo';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Przyznaje wszystkie uprawnienia i pozwala omijać ograniczenia kanałów. Wymaga szczególnej ostrożności.';

  @override
  String get permissionViewActivityLog => 'Wyświetlanie dziennika aktywności';

  @override
  String get permissionViewActivityLogDescription =>
      'Czytaj dziennik aktywności społeczności, zawierający zmiany i działania moderacyjne.';

  @override
  String get permissionManageCommunity => 'Zarządzanie społecznością';

  @override
  String get permissionManageCommunityDescription =>
      'Edytuj ustawienia globalne, takie jak nazwa, opis i ikona.';

  @override
  String get permissionManageRoles => 'Zarządzanie rolami';

  @override
  String get permissionManageRolesDescription =>
      'Twórz, edytuj lub usuwaj role poniżej Twojej najwyższej roli. Umożliwia również edytowanie indywidualnych uprawnień kanału.';

  @override
  String get permissionManageChannels => 'Zarządzanie kanałami';

  @override
  String get permissionManageChannel => 'Zarządzanie kanałem';

  @override
  String get permissionManageChannelDescription =>
      'Zmień nazwę i ustawienia tego kanału.';

  @override
  String get permissionManagePermissions => 'Zarządzanie uprawnieniami';

  @override
  String get permissionManagePermissionsDescription =>
      'Edytuj indywidualne uprawnienia ról i członków w tym kanale.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Twórz, edytuj lub usuwaj webhooki dla tego kanału.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Zobacz listę członków tego kanału.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Zarządzaj linkami zapraszającymi do tego kanału.';

  @override
  String get permissionOverwriteDeny => 'Odmów';

  @override
  String get permissionOverwriteInherit => 'Neutralny (dziedziczony)';

  @override
  String get permissionOverwriteAllow => 'Zezwól';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Użyj tych przycisków, aby szybko ustawić wszystkie uprawnienia.';

  @override
  String get permissionManageChannelsDescription =>
      'Twórz, edytuj lub usuwaj kanały i kategorie.';

  @override
  String get permissionKickMembers => 'Wyrzucanie członków';

  @override
  String get permissionBanMembers => 'Banuj członków';

  @override
  String get permissionCreateInviteLinks => 'Tworzenie linków z zaproszeniami';

  @override
  String get permissionChangeOwnNickname => 'Zmień własny pseudonim';

  @override
  String get permissionChangeOwnNicknameDescription => 'Zmień swój pseudonim.';

  @override
  String get permissionManageNicknames => 'Zarządzanie pseudonimami';

  @override
  String get permissionManageNicknamesDescription =>
      'Zmień pseudonimy innych członków.';

  @override
  String get permissionCreateEmojiStickers => 'Tworzenie emoji i naklejek';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Przesyłaj nowe emoji i naklejki oraz zarządzaj własnymi dziełami.';

  @override
  String get permissionManageEmojiStickers => 'Zarządzanie emoji i naklejkami';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Edytuj lub usuwaj emoji i naklejki utworzone przez innych członków.';

  @override
  String get permissionManageWebhooks => 'Zarządzanie webhookami';

  @override
  String get permissionManageWebhooksDescription =>
      'Twórz, edytuj lub usuwaj webhooki.';

  @override
  String get permissionSendMessages => 'Wysyłanie wiadomości';

  @override
  String get permissionSendTtsMessages => 'Wysyłanie wiadomości TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Wysyłaj wiadomości zamieniane tekstu na mowę.';

  @override
  String get permissionManageMessages => 'Zarządzanie wiadomościami';

  @override
  String get permissionManageMessagesDescription =>
      'Usuwaj wiadomości innych członków. Przypinanie wymaga osobnego uprawnienia.';

  @override
  String get permissionPinMessages => 'Przypinanie wiadomości';

  @override
  String get permissionEmbedLinks => 'Osadzanie linków';

  @override
  String get permissionAttachFiles => 'Załączanie plików';

  @override
  String get permissionMentionEveryone => 'Użyj @everyone/@here i @rola';

  @override
  String get permissionMentionEveryoneDescription =>
      'Wspominaj wszystkich lub dowolną rolę, nawet jeśli nie włączono możliwości jej wspominania.';

  @override
  String get permissionUseExternalEmoji => 'Używaj zewnętrznych emoji';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Używaj emoji z innych społeczności.';

  @override
  String get permissionUseExternalStickers => 'Używaj zewnętrznych naklejek';

  @override
  String get permissionAddReactions => 'Dodawanie reakcji';

  @override
  String get permissionAddReactionsDescription =>
      'Dodawaj nowe reakcje do wiadomości.';

  @override
  String get permissionBypassSlowmode => 'Pomijanie trybu wolnego';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Pomijaj limity częstotliwości wysyłania wiadomości w kanałach.';

  @override
  String get permissionTimeOutMembers => 'Czasowe ograniczanie członków';

  @override
  String get permissionTimeOutMembersDescription =>
      'Uniemożliwiaj członkom wysyłanie wiadomości, reagowanie i dołączanie do rozmów głosowych na określony czas.';

  @override
  String get permissionViewChannel => 'Wyświetl kanał';

  @override
  String get permissionViewChannelMembers => 'Wyświetlanie członków kanału';

  @override
  String get permissionViewChannelMembersDescription =>
      'Zobacz listę członków kanałów w tej społeczności.';

  @override
  String get permissionConnect => 'Połącz';

  @override
  String get permissionSpeak => 'Mówienie';

  @override
  String get permissionStreamVideo => 'Transmituj wideo';

  @override
  String get permissionUseVoiceActivity => 'Używaj aktywacji głosowej';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bez tego uprawnienia wymagane jest używanie funkcji „Naciśnij i mów”.';

  @override
  String get permissionPrioritySpeaker => 'Mówca priorytetowy';

  @override
  String get permissionMuteMembers => 'Wyciszanie mikrofonów członków';

  @override
  String get permissionDeafenMembers => 'Wyłączanie dźwięku członkom';

  @override
  String get permissionMoveMembers => 'Przenoszenie członków';

  @override
  String get permissionMoveMembersDescription =>
      'Przeciągaj członków między kanałami, do których mają dostęp.';

  @override
  String get permissionSetVoiceRegion => 'Ustaw region głosowy';

  @override
  String get permissionManageThreads => 'Zarządzaj wątkami';

  @override
  String get permissionManageThreadsDescription =>
      'Zmieniaj nazwy, archiwizuj, blokuj i usuwaj wątki, ustawiaj w nich tryb wolny i wyświetlaj wątki prywatne.';

  @override
  String get permissionCreatePublicThreads => 'Twórz publiczne wątki';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Rozpoczynaj wątki widoczne dla wszystkich, którzy mogą wyświetlać kanał.';

  @override
  String get permissionCreatePrivateThreads => 'Twórz prywatne wątki';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Rozpoczynaj wątki dostępne tylko na zaproszenie.';

  @override
  String get permissionSendMessagesInThreads => 'Wysyłaj wiadomości w wątkach';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Wysyłaj wiadomości w wątkach i postach na forum.';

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
  String get threadErrorArchived => 'Ten wątek jest zarchiwizowany.';

  @override
  String get threadErrorLocked =>
      'Ten wątek jest zablokowany. Tylko moderatorzy mogą w nim pisać lub go ponownie otworzyć.';

  @override
  String get threadErrorAlreadyCreated =>
      'Dla tej wiadomości istnieje już wątek.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ta społeczność osiągnęła limit aktywnych wątków.';

  @override
  String get threadErrorMaxMembers => 'Ten wątek osiągnął limit członków.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Na tym forum można przypiąć tylko jeden post.';

  @override
  String get threadErrorMaxForumTags => 'Forum może mieć maksymalnie 20 tagów.';

  @override
  String get threadErrorTagNamesUnique => 'Nazwy tagów muszą być unikalne.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Zanim zaczniesz wymagać tagów, dodaj tag, którego może używać każdy.';

  @override
  String get threadErrorTagRequired =>
      'Wybierz co najmniej jeden tag dla tego posta.';

  @override
  String get threadErrorUnknownTag =>
      'Jeden z wybranych tagów już nie istnieje.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Te ustawienia powiadomień są nieprawidłowe dla wątku.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Posty są nadal indeksowane. Spróbuj ponownie za chwilę.';

  @override
  String get threadErrorInvalidChannelType =>
      'Ta akcja nie jest dostępna na tym kanale.';

  @override
  String get threadCreate => 'Utwórz wątek';

  @override
  String get threadName => 'Nazwa wątku';

  @override
  String get threadNameRequired => 'Nadaj wątkowi nazwę.';

  @override
  String get threadNewThreadPlaceholder => 'Nowy wątek';

  @override
  String get threadPrivate => 'Prywatny wątek';

  @override
  String get threadPrivateDescription =>
      'Tylko osoby, które zaprosisz, oraz moderatorzy mogą zobaczyć ten wątek.';

  @override
  String get threadStarterMessage => 'Wiadomość';

  @override
  String get threadStarterMessagePlaceholder =>
      'Wpisz wiadomość, aby rozpocząć rozmowę!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kolejny wątek możesz rozpocząć za $seconds sekundy.',
      many: 'Kolejny wątek możesz rozpocząć za $seconds sekund.',
      few: 'Kolejny wątek możesz rozpocząć za $seconds sekundy.',
      one: 'Kolejny wątek możesz rozpocząć za 1 sekundę.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nie udało się utworzyć wątku: $detail';
  }

  @override
  String get threadBrowserTitle => 'Wątki';

  @override
  String get threadBrowserActive => 'Aktywne';

  @override
  String get threadBrowserArchived => 'Zamknięte';

  @override
  String get threadBrowserJoined => 'Dołączone';

  @override
  String get threadBrowserOtherActive => 'Inne aktywne wątki';

  @override
  String get threadBrowserPublic => 'Wątki publiczne';

  @override
  String get threadBrowserPrivate => 'Wątki prywatne';

  @override
  String get threadBrowserEmpty =>
      'Nie ma żadnych wątków. Skup się na jednej rozmowie dzięki wątkowi, czyli tymczasowemu kanałowi tekstowemu.';

  @override
  String get threadBrowserArchivedEmpty => 'Nie ma zamkniętych wątków.';

  @override
  String get threadBrowserLoadMore => 'Załaduj więcej';

  @override
  String get threadBrowserSearch => 'Szukaj wątków';

  @override
  String get threadBrowserSearchEmpty => 'Nie znaleziono wątków';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Spróbuj innej nazwy lub sprawdź inną kartę.';

  @override
  String get threadBrowserSearchFailed =>
      'Nie udało się wyszukać wątków. Spróbuj ponownie później.';

  @override
  String get threadBrowserSearchIndexing =>
      'Wyszukiwanie w tej społeczności jest jeszcze przygotowywane. Za chwilę spróbujemy ponownie…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiadomości',
      many: '$count wiadomości',
      few: '$count wiadomości',
      one: '1 wiadomość',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Niektóre wspomniane role nie zostały dodane do tego wątku.';

  @override
  String get threadMembers => 'Członkowie wątku';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członkowie',
      one: '1 członek',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Nikt jeszcze nie dołączył do tego wątku.';

  @override
  String threadRemoveMember(String name) {
    return 'Usuń $name z wątku';
  }

  @override
  String get threadJoin => 'Dołącz do wątku';

  @override
  String get threadLeave => 'Opuść wątek';

  @override
  String get threadJoinNotice =>
      'Dołącz do tego wątku, aby śledzić go na liście kanałów i otrzymywać powiadomienia.';

  @override
  String get threadArchivedNotice =>
      'Ten wątek jest zamknięty. Wysłanie wiadomości ponownie go otworzy.';

  @override
  String get threadLockedNotice =>
      'Ten wątek jest zablokowany. Tylko moderatorzy mogą wysyłać wiadomości.';

  @override
  String get threadArchive => 'Zamknij wątek';

  @override
  String get threadUnarchive => 'Otwórz wątek ponownie';

  @override
  String get threadLock => 'Zablokuj wątek';

  @override
  String get threadUnlock => 'Odblokuj wątek';

  @override
  String get threadDelete => 'Usuń wątek';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Czy na pewno chcesz usunąć $threadName? Tej operacji nie można cofnąć.';
  }

  @override
  String get threadDeleted => 'Wątek usunięty';

  @override
  String get threadMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get threadMute => 'Wycisz wątek';

  @override
  String get threadUnmute => 'Cofnij wyciszenie wątku';

  @override
  String get threadMuted => 'Wątek wyciszony';

  @override
  String get threadUnmuted => 'Wyciszenie wątku cofnięte';

  @override
  String get threadNotificationSettings => 'Ustawienia powiadomień';

  @override
  String get threadNotificationParentDefault =>
      'Użyj domyślnych ustawień kanału';

  @override
  String get threadCopyLink => 'Kopiuj link';

  @override
  String get threadCopyId => 'Kopiuj identyfikator wątku';

  @override
  String get threadMoreOptions => 'Więcej opcji';

  @override
  String get threadSettings => 'Ustawienia wątku';

  @override
  String get threadSettingsSaved => 'Zapisano ustawienia wątku';

  @override
  String get threadAutoArchive => 'Ukryj po okresie bezczynności';

  @override
  String get threadAutoArchiveDescription =>
      'Wątek przestaje być widoczny na liście kanałów po tym okresie braku aktywności.';

  @override
  String get threadDefaultAutoArchive =>
      'Domyślne ukrywanie po okresie bezczynności';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nowe wątki przestają być widoczne na liście kanałów po tym okresie braku aktywności.';

  @override
  String get threadDefaultSlowmode => 'Domyślny tryb spowolnienia wątku';

  @override
  String get threadAutoArchiveOneHour => '1 godzina';

  @override
  String get threadAutoArchiveOneDay => '24 godziny';

  @override
  String get threadAutoArchiveThreeDays => '3 dni';

  @override
  String get threadAutoArchiveOneWeek => '1 tydzień';

  @override
  String get threadInvitable => 'Zezwól każdemu na zapraszanie';

  @override
  String get threadInvitableDescription =>
      'Członkowie tego prywatnego wątku mogą dodawać inne osoby.';

  @override
  String threadStartedBy(String name) {
    return 'Rozpoczęty przez $name';
  }

  @override
  String get threadStarterDeleted => 'Oryginalna wiadomość została usunięta.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username rozpoczyna wątek: $threadLink. Zobacz $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'wszystkie wątki';

  @override
  String get systemThreadCreatedThreadFallback => 'wątek';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username: rozpoczęto wątek.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Brak niestandardowych emotikonów.';

  @override
  String get guildSettingsStickersEmpty => 'Brak niestandardowych naklejek.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Weryfikacja członków';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Wybierz, jakie wymagania muszą spełnić członkowie, zanim będą mogli publikować wiadomości lub wysyłać wiadomości prywatne do członków społeczności.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Członkowie z rolami mogą omijać te weryfikacje. W przypadku przestrzeni publicznych zalecamy włączenie weryfikacji.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Społeczności widoczne w sekcji „Odkrywaj” wymagają co najmniej weryfikacji adresu e-mail. Nie możesz wybrać opcji „Brak”, dopóki Twoja społeczność jest widoczna w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Treści dla dorosłych i ostrzeżenia o treści';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Skonfiguruj etykietowanie dojrzałych treści i opcjonalne ostrzeżenia o treściach dla członków.';

  @override
  String get guildSettingsModerationMatureToggle => 'Treści dla dorosłych';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Oznacz tę społeczność jako zawierającą dojrzałe treści.';

  @override
  String get guildSettingsVerificationNone => 'Brak';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Weryfikacja nie jest wymagana.';

  @override
  String get guildSettingsVerificationLow => 'Niski';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Wymaga zweryfikowanego adresu e-mail.';

  @override
  String get guildSettingsVerificationMedium => 'Średni';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Wymaga zweryfikowanego adresu e-mail oraz konta, które istnieje od co najmniej 5 minut.';

  @override
  String get guildSettingsVerificationHigh => 'Wysoki';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Wymaga spełnienia wszystkich warunków z poziomu średniego oraz bycia członkiem społeczności przez co najmniej 10 minut.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Śledź działania moderatorów w całej społeczności.';

  @override
  String get guildSettingsAuditLogEmpty => 'Brak logów';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Tutaj pojawią się działania moderacyjne i zmiany w społeczności.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Wszyscy użytkownicy';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Wszystkie działania';

  @override
  String get guildSettingsAuditLogNoReason => 'Nie podano powodu.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Nieznany użytkownik';

  @override
  String get guildSettingsAuditLogReason => 'Powód';

  @override
  String get guildSettingsAuditLogSomeone => 'ktoś';

  @override
  String get guildSettingsAuditLogSomething => 'coś';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'nieznana jednostka';

  @override
  String get guildSettingsAuditLogNothing => 'nic';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Nieznany cel';

  @override
  String get auditLogActionGuildUpdate => 'Społeczność zaktualizowana';

  @override
  String get auditLogActionChannelCreate => 'Kanał utworzony';

  @override
  String get auditLogActionChannelUpdate => 'Kanał zaktualizowany';

  @override
  String get auditLogActionChannelDelete => 'Kanał usunięty';

  @override
  String get auditLogActionThreadCreate => 'Utworzono wątek';

  @override
  String get auditLogActionThreadUpdate => 'Wątek zaktualizowany';

  @override
  String get auditLogActionThreadDelete => 'Wątek usunięty';

  @override
  String get auditLogActionChannelOverwriteCreate => 'Nadpisanie kanału dodane';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Nadpisanie kanału zaktualizowane';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Nadpisanie kanału usunięte';

  @override
  String get auditLogActionMemberKick => 'Członek wyrzucony';

  @override
  String get auditLogActionMemberPrune => 'Członkowie usunięci';

  @override
  String get auditLogActionMemberBanAdd => 'Członek zbanowany';

  @override
  String get auditLogActionMemberBanRemove => 'Cofnięto bana członka';

  @override
  String get auditLogActionMemberUpdate => 'Członek zaktualizowany';

  @override
  String get auditLogActionMemberRoleUpdate => 'Zaktualizowano role członka';

  @override
  String get auditLogActionMemberMove => 'Członek przeniesiony';

  @override
  String get auditLogActionMemberDisconnect => 'Członek rozłączony';

  @override
  String get auditLogActionBotAdd => 'Dodano bota';

  @override
  String get auditLogActionRoleCreate => 'Rola utworzona';

  @override
  String get auditLogActionRoleUpdate => 'Rola zaktualizowana';

  @override
  String get auditLogActionRoleDelete => 'Rola usunięta';

  @override
  String get auditLogActionInviteCreate => 'Zaproszenie utworzone';

  @override
  String get auditLogActionInviteUpdate => 'Zaktualizowano zaproszenie';

  @override
  String get auditLogActionInviteDelete => 'Zaproszenie usunięte';

  @override
  String get auditLogActionWebhookCreate => 'Utworzono webhooka';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook zaktualizowany';

  @override
  String get auditLogActionWebhookDelete => 'Webhook usunięty';

  @override
  String get auditLogActionEmojiCreate => 'Utworzono emoji';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji zaktualizowane';

  @override
  String get auditLogActionEmojiDelete => 'Emoji usunięte';

  @override
  String get auditLogActionStickerCreate => 'Naklejka utworzona';

  @override
  String get auditLogActionStickerUpdate => 'Naklejka zaktualizowana';

  @override
  String get auditLogActionStickerDelete => 'Naklejka usunięta';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Wiadomość usunięta';

  @override
  String get auditLogActionMessageBulkDelete => 'Wiadomości usunięte';

  @override
  String get auditLogActionMessagePin => 'Wiadomość przypięta';

  @override
  String get auditLogActionMessageUnpin => 'Wiadomość odpięta';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor zaktualizował/a ustawienia społeczności.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor utworzył/a kanał $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor zaktualizował/a kanał $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor usunął/a kanał $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor rozpoczął/a wątek $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor zaktualizował/a wątek $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor usunął/a wątek $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor dodał/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor dodał/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor zaktualizował/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor zaktualizował/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor usunął/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor usunął/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor wyrzucił/a $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor zbanował/a $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor odblokował/a $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor zaktualizował/a $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor zaktualizował/a role dla $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor usunął/a nieaktywnych członków.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor usunął/a członków nieaktywnych od $days dni.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor przeniósł/a $target na inny kanał głosowy.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor przeniósł/a $target na kanał $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor rozłączył/a $target z kanału głosowego.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor dodał/a bota $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor utworzył/a rolę $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor zaktualizował/a rolę $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor usunął/a rolę $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor utworzył/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor utworzył/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor zaktualizował/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor zaktualizował/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor usunął/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor usunął/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor utworzył/a webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor zaktualizował/a webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor usunął/a webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor dodał emotikonę $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor zaktualizował emotikonę $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor usunął emotikonę $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor dodał naklejkę $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor zaktualizował naklejkę $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor usunął naklejkę $target.';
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
    return '$actor usunął wiadomość.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor usunął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor usunął wiele wiadomości.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor usunął $count wiadomości.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor usunął wiele wiadomości na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor usunął $count wiadomości na kanale $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor przypiął wiadomość.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor przypiął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor odpiął wiadomość.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor odpiął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor wykonał akcję audytu na $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Zaktualizowano $field z $oldValue na $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Ustawiono $field na $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Usunięto $field (było $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Zaktualizowano $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Zmieniono nazwę społeczności na $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Zaktualizowano ikonę społeczności.';

  @override
  String get auditLogChangePausedInvites => 'Wstrzymano zaproszenia.';

  @override
  String get auditLogChangeResumedInvites => 'Wznowiono zaproszenia.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Włączono odłączony baner.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Wyłączono odłączony baner.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Zezwolono na elastyczne nazwy kanałów tekstowych.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Przestano zezwalać na elastyczne nazwy kanałów tekstowych.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Ukryto koronę właściciela społeczności.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Przestano ukrywać koronę właściciela społeczności.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Zezwolono innym na klonowanie emoji tej społeczności.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Przestano zezwalać innym na klonowanie emoji tej społeczności.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Zezwolono innym na klonowanie naklejek tej społeczności.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Przestano zezwalać innym na klonowanie naklejek tej społeczności.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Zmieniono nazwę kanału na $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Usunięto temat.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Zaktualizowano temat do $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Włączono treści dla dorosłych.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Wyłączono treści dla dorosłych.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Ustawiono pseudonim na $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Usunięto pseudonim $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Wyciszono członka.';

  @override
  String get auditLogChangeUnmutedMember => 'Od-wyciszono członka.';

  @override
  String get auditLogChangeDeafenedMember => 'Wyłączono dźwięk członkowi.';

  @override
  String get auditLogChangeUndeafenedMember => 'Włączono dźwięk członkowi.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Dodano $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Usunięto $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Ustawiono ikonę roli na $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Zmieniono ikonę roli z $oldEmoji na $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Usunięto ikonę roli';

  @override
  String get auditLogChangeRoleIconSet => 'Ustawiono niestandardową ikonę roli';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Zmieniono niestandardową ikonę roli';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Usunięto niestandardową ikonę roli';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanał: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Wiadomość: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Zaproszony przez $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count wiadomości.',
      one: 'Usunięto $count wiadomość.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count członków.',
      one: 'Usunięto $count członka.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'To zaproszenie nigdy nie wygasa.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Przyznaje tymczasowe członkostwo.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Przyznaje stałe członkostwo.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Wyświetlaj wszystkie webhooki skonfigurowane w społeczności i zarządzaj nimi.';

  @override
  String get guildSettingsWebhooksEmpty => 'Brak webhooków';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Ta społeczność nie ma jeszcze żadnych webhooków. Utwórz jeden, przechodząc do $channelSettingsPath.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby wyświetlać i edytować webhooki dla tej społeczności.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Nie udało się załadować webhooków';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania webhooków. Spróbuj ponownie.';

  @override
  String get guildSettingsWebhooksUpdated => 'Zaktualizowano webhooki';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nie udało się zaktualizować webhooków';

  @override
  String get guildSettingsUnknownChannel => 'Nieznany kanał';

  @override
  String get guildSettingsCopiedUrl => 'URL skopiowany do schowka';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Umieść swoją społeczność w sekcji „Odkrywaj”, aby inni mogli ją znaleźć i dołączyć.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Za mało członków';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członków',
      one: '$count członka',
    );
    return 'Twoja społeczność musi mieć co najmniej $_temp0, zanim będzie mogła pojawić się w sekcji „Odkrywaj”.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Oczekujące';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Zatwierdzone';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Odrzucone';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Usunięto';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Powód: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Twoja społeczność jest widoczna w sekcji „Odkrywaj”. Poniżej możesz zaktualizować szczegóły wpisu lub go wycofać, aby usunąć społeczność z tej sekcji.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Twoje zgłoszenie oczekuje na rozpatrzenie. Nadal możesz zaktualizować szczegóły wpisu lub wycofać zgłoszenie.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategoria';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Wybierz kategorię, która najlepiej opisuje Twoją społeczność. Możesz to zmienić w dowolnym momencie.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Język podstawowy';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Język używany przez większość Twojej społeczności. Służy do filtrowania wyników w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Opis';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Opisz tematykę swojej społeczności';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Opis jest wymagany.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Opis musi mieć co najmniej $minLength znaków.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Opis musi mieć maksymalnie $maxLength znaków.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Własne tagi';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Tagi pomagają innym znaleźć Twoją społeczność. Możesz dodać ich maksymalnie $maxTags, a pojawiają się, gdy ktoś szuka w sekcji „Odkrywaj”.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Dodaj tag i naciśnij Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Dodaj';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Usuń tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Nie udało się dodać tagu';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tagi muszą mieć od 2 do $maxLength znaków alfanumerycznych.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Maksymalna liczba tagów, które możesz dodać: $maxTags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Zastosuj';

  @override
  String get guildSettingsDiscoverySave => 'Zapisz';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Wycofaj';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Wysłano zgłoszenie do sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Zaktualizowano wpis w sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Wycofano zgłoszenie do sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nie udało się wycofać zgłoszenia';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Spróbuj ponownie za chwilę.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Szukaj po nazwie użytkownika lub ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count członków';
  }

  @override
  String get guildMembersRecentTitle => 'Ostatni członkowie';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Wyświetlono $displayedCount z $totalCount wszystkich członków';
  }

  @override
  String get guildMembersSort => 'Sortuj';

  @override
  String get guildSettingsMembersSortNewest => 'Najpierw najnowsze';

  @override
  String get guildMembersSortOldest => 'Od najstarszych';

  @override
  String get guildMembersColumnName => 'Nazwa';

  @override
  String get guildMembersColumnMemberSince => 'Członek od';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Dołączenie do $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metoda dołączenia';

  @override
  String get guildMembersColumnRoles => 'Role';

  @override
  String get guildMembersFilterMemberSince => 'Filtruj według daty dołączenia';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtruj według daty utworzenia konta';

  @override
  String get guildMembersFilterJoinMethod => 'Filtruj według metody dołączenia';

  @override
  String get guildMembersFilterRoles => 'Filtruj według ról';

  @override
  String get guildMembersFilterAll => 'Wszystkie';

  @override
  String get guildMembersFilterPast1Hour => 'Ostatnia godzina';

  @override
  String get guildMembersFilterPast24Hours => 'Ostatnie 24 godziny';

  @override
  String get guildMembersFilterPast7Days => 'Ostatnie 7 dni';

  @override
  String get guildMembersFilterPast2Weeks => 'Ostatnie 2 tygodnie';

  @override
  String get guildMembersFilterPast3Weeks => 'Ostatnie 3 tygodnie';

  @override
  String get guildMembersFilterPast4Weeks => 'Ostatnie 4 tygodnie';

  @override
  String get guildMembersFilterPast3Months => 'Ostatnie 3 miesiące';

  @override
  String get guildMembersFilterCustomRange => 'Zakres niestandardowy...';

  @override
  String get guildMembersDateRangeTitle => 'Niestandardowy zakres dat';

  @override
  String get guildMembersDateAfter => 'Po dacie';

  @override
  String get guildMembersDateBefore => 'Przed datą';

  @override
  String get guildMembersClearAll => 'Wyczyść wszystko';

  @override
  String get guildMembersRowsPerPage => 'Wiersze na stronę';

  @override
  String get guildMembersEmptySearch => 'Nikt nie pasuje do tego wyszukiwania.';

  @override
  String get guildMembersLoadError =>
      'Wystąpił błąd podczas ładowania członków. Spróbuj ponownie później.';

  @override
  String get guildMembersIndexing => 'Indeksowanie członków…';

  @override
  String get guildMembersJoinSourceCreator => 'Twórca społeczności';

  @override
  String get guildMembersJoinSourceInvite => 'Zaproś';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Zaproś ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Zaproszony przez $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Niestandardowy adres URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Zaproszenie bota';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Administrator platformy';

  @override
  String get guildMembersJoinSourceDiscovery => 'Odkrywaj';

  @override
  String get guildMembersJoinMethodUnknown => 'Nieznany';

  @override
  String get guildMembersCommunityOwner => 'Właściciel społeczności';

  @override
  String get guildMembersViewAllRoles => 'Wyświetl wszystkie role';

  @override
  String get guildMembersJoinedJustNow => 'Przed chwilą';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: '1 minutę temu',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: '1 godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Członkowie';

  @override
  String get guildSettingsInvitesTitle => 'Zaproszenia';

  @override
  String get guildSettingsInvitesDescription =>
      'Wyświetl wszystkie zaproszenia do tej społeczności. Aby utworzyć nowe zaproszenie, przejdź do kanału i użyj przycisku zaproszenia.';

  @override
  String get guildSettingsInvitesEmpty => 'Brak linków z zaproszeniami';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ta społeczność nie ma jeszcze żadnych linków z zaproszeniami. Przejdź do kanału i utwórz zaproszenie, aby zaprosić osoby.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Nie udało się wczytać zaproszeń';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania zaproszeń. Spróbuj ponownie.';

  @override
  String get guildSettingsInvitesTryAgain => 'Spróbuj ponownie';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Pokaż datę utworzenia zamiast daty ważności';

  @override
  String get guildSettingsInvitesPauseInvites => 'Wstrzymaj zaproszenia';

  @override
  String get guildSettingsInvitesEnableInvites => 'Włącz zaproszenia';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Wstrzymaj zaproszenia do tej społeczności';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Włącz zaproszenia dla tej społeczności';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Wstrzymać zaproszenia? Nowi użytkownicy nie będą mogli dołączyć przez linki z zaproszeniami, dopóki ich ponownie nie włączysz. Nie wpłynie to na obecnych członków.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Włączyć zaproszenia? Użytkownicy będą mogli ponownie dołączać do tej społeczności za pomocą linków z zaproszeniami.';

  @override
  String get guildSettingsInvitesPause => 'Wstrzymaj';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Zaproszenia do tej społeczności są wstrzymane.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Zaproszenia są wstrzymane, ponieważ $productName wykrył potencjalny nalot. Nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Zapraszający:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanał:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Użycia:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Utworzono:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Wygasa:';

  @override
  String get guildSettingsInvitesUnknown => 'Nieznany';

  @override
  String get guildSettingsInvitesNoCategory => 'Bez kategorii';

  @override
  String get guildSettingsInvitesExpired => 'Wygasło';

  @override
  String get guildSettingsInvitesNever => 'Nigdy';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopiuj link z zaproszeniem';

  @override
  String get guildSettingsInvitesRevoke => 'Anuluj zaproszenie';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nie udało się odwołać zaproszenia';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Link może nadal działać. Spróbuj ponownie za chwilę.';

  @override
  String get guildSettingsBansDescription =>
      'Wyświetlaj zbanowanych użytkowników i zarządzaj nimi.';

  @override
  String get guildSettingsBansSearchHint => 'Szukaj zbanowanych';

  @override
  String get guildSettingsBansEmpty => 'Brak zbanowanych użytkowników.';

  @override
  String get guildSettingsBanExpiresLabel => 'Wygasa';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nie znaleziono banów pasujących do wyszukiwania.';

  @override
  String get guildSettingsBanDetailsTitle => 'Szczegóły bana';

  @override
  String get guildSettingsBanViewDetails => 'Wyświetl szczegóły';

  @override
  String get guildSettingsBannedOn => 'Zbanowano';

  @override
  String get guildSettingsBannedBy => 'Zbanowany przez';

  @override
  String get guildSettingsRevokeBanTitle => 'Cofnij bana';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Czy na pewno chcesz cofnąć bana dla $displayName? Będzie mógł ponownie dołączyć do społeczności.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Cofnięto bana dla $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Ustawienia społeczności';

  @override
  String get guildSettingsDeleteCommunity => 'Usuń społeczność';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Czy na pewno chcesz usunąć tę społeczność? Tej operacji nie można cofnąć. Wszystkie kanały, wiadomości i ustawienia zostaną trwale usunięte.';

  @override
  String get guildSettingsCommunityDeleted => 'Społeczność usunięta';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nie udało się usunąć tej społeczności';

  @override
  String get guildSettingsCategoryExpressions => 'Wyrażenia';

  @override
  String get guildSettingsCategoryCommunity => 'Społeczność';

  @override
  String get guildSettingsCategoryIntegrations => 'Integracje';

  @override
  String get guildSettingsCategoryPeople => 'Osoby';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Identyfikacja wizualna';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Zaktualizuj swój ikonę, nazwę, baner i tło zaproszenia';

  @override
  String get guildSettingsOverviewBannerUpload => 'Prześlij baner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Ustawienia nieaktywności';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Skonfiguruj kanał AFK i limit czasu';

  @override
  String get guildSettingsOverviewSystemTitle => 'System i powitanie';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Wybierz miejsce docelowe dla wiadomości systemowych i powitalnych';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Domyślne powiadomienia';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Społeczności liczące ponad 250 osób mają wymuszone ustawienie „tylko wzmianki”. Twoje pierwotne ustawienie zostanie zachowane i przywrócone, jeśli liczba członków społeczności spadnie poniżej 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Zezwalaj na elastyczne nazwy kanałów tekstowych';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Ukryj koronę właściciela społeczności';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Odłączony baner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Wyświetla baner w osobnej sekcji pod nagłówkiem społeczności.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Prześlij ikonę';

  @override
  String get guildSettingsOverviewRemoveImage => 'Usuń';

  @override
  String get guildSettingsOverviewSplashTitle => 'Tło zaproszenia';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Tło podglądu zaproszenia na czacie';

  @override
  String get guildSettingsOverviewUploadBackground => 'Prześlij tło';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Brak baneru społeczności';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Brak tła zaproszenia';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Podgląd';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Zobacz, jak Twoje zaproszenie wygląda dla odwiedzających.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Nazwy kanałów tekstowych';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Korona właściciela społeczności';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Skonfiguruj, czy ikona korony jest wyświetlana obok właściciela społeczności';

  @override
  String get guildSettingsSplashCardAlignment => 'Wyrównanie karty';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Wyśrodkuj';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Do lewej';

  @override
  String get guildSettingsSplashAlignmentRight => 'Do prawej';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Dotyczy tylko szerokich ekranów.';

  @override
  String get permissionReadMessageHistory => 'Czytanie historii wiadomości';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Zmień to, co mogą widzieć użytkownicy bez uprawnienia „$permission”';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Użyj dedykowanego okna, aby ustawić datę graniczną historii wiadomości dla członków, którzy nie mają uprawnienia $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Otwórz ustawienia progu historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Próg historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Włącz próg historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Data graniczna';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Członkowie bez uprawnienia „Czytaj historię wiadomości” mogą przeglądać wiadomości wysłane po tej dacie.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Próg historii wiadomości zaktualizowany';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Zezwalaj na wielkie litery i spacje w nazwach kanałów tekstowych. Wyłączenie ogranicza nazwy do małych liter z łącznikami i podkreśleniami.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Ukrywa ikonę korony obok właściciela społeczności na wszystkich ekranach.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animowane ikony wymagają funkcji społeczności „Animowana ikona”.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animowane grafiki nagłówka wymagają funkcji społeczności „Animowana grafika nagłówka”.';

  @override
  String get guildSettingsAfkChannel => 'Kanał AFK / nieaktywności';

  @override
  String get guildSettingsAfkChannelHint =>
      'Przenieś członków do tego kanału, gdy są AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Brak kanału AFK';

  @override
  String get guildSettingsAfkTimeout => 'Limit czasu bezczynności';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuta';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minut';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minut';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minut';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 godzina';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get guildSettingsSystemChannel => 'Kanał docelowy';

  @override
  String get guildSettingsSystemChannelHint =>
      'Wiadomości powitalne i systemowe pojawią się tutaj.';

  @override
  String get guildSettingsNoSystemChannel => 'Brak kanału systemowego';

  @override
  String get guildSettingsHideJoinMessages => 'Ukryj wiadomości o dołączeniu';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Ukrywa wiadomości o dołączeniu na kanale docelowym.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Domyślne ustawienia powiadomień';

  @override
  String get guildSettingsNotificationsAll => 'Wszystkie wiadomości';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Powiadamiaj o wszystkich wiadomościach';

  @override
  String get guildSettingsNotificationsMentions => 'Tylko wzmianki';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Powiadamiaj tylko o wzmiankach';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimum: 960×540px (16:9). Wyświetlane w osadzeniach zaproszeń na czacie.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtrowanie treści';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Automatycznie sprawdzaj wiadomości pod kątem treści o jednoznacznie seksualnym charakterze w kanałach nieoznaczonych jako przeznaczone dla dorosłych.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Społeczności widoczne w sekcji „Odkrywaj” muszą skanować wiadomości wszystkich członków. Nie możesz zmienić tego ustawienia, dopóki Twoja społeczność jest widoczna w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsContentFilterOff => 'Wyłączone';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Pozwól społeczności na samodzielną moderację';

  @override
  String get guildSettingsContentFilterNoRole => 'Filtruj członków bez ról';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Sugerowane dla większości społeczności';

  @override
  String get guildSettingsContentFilterAll => 'Filtruj wszystkich';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maksymalna ochrona dla przestrzeni przyjaznych rodzinie';

  @override
  String get guildSettingsContentWarningToggle => 'Pokaż ostrzeżenie o treści';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Przełącza monit o zgodę przed wejściem do dowolnego kanału.';

  @override
  String get guildSettingsContentWarningText => 'Własny tekst ostrzeżenia';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Zawiera treści wrażliwe.';

  @override
  String get guildSettingsModeration2faTitle => 'Wymóg 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Wymagaj uwierzytelniania dwuskładnikowego od moderatorów, zanim będą mogli banować, wyrzucać, wyciszać lub usuwać wiadomości.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Wymagaj 2FA dla działań moderacyjnych';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Włącz uwierzytelnianie dwuskładnikowe na swoim koncie, aby zmienić to ustawienie';

  @override
  String get guildSettingsEmojiSearchHint => 'Szukaj emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Prześlij emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Miejsca na emoji';

  @override
  String get guildSettingsEmojiDropZone =>
      'Przeciągnij i upuść pliki emoji tutaj';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nie udało się załadować emoji. Spróbuj ponownie później.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nie znaleziono emoji pasujących do wyszukiwania.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Osiągnięto maksymalną liczbę emoji. Usuń niektóre istniejące emoji, aby zrobić miejsce.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Nazwy emoji muszą mieć co najmniej 2 znaki i mogą zawierać litery, cyfry oraz podkreślenia. Pliki emoji muszą mieć rozmiar mniejszy niż $maxSize. Statyczne obrazy są automatycznie skalowane do 128×128 pikseli i kompresowane. Animowane emoji i pliki SVG muszą już mieścić się w limicie.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Niektórych emoji nie udało się dodać';

  @override
  String get guildSettingsEmojiRenameTitle => 'Zmień nazwę emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 znaków, litery, cyfry, podkreślenia.';

  @override
  String get guildSettingsEmojiColumnName => 'Nazwa';

  @override
  String get guildSettingsEmojiColumnUploader => 'Przesłane przez';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Usuń emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Usunąć :$name:? Nie można tego cofnąć.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Usuń to emoji z magazynu plików i sieci CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Nazwa emoji musi mieć co najmniej 2 znaki';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Nazwa emoji może mieć maksymalnie 32 znaki';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nieprawidłowa nazwa emoji';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nie udało się zmienić nazwy tego emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nie udało się usunąć tego emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Zezwól innym na klonowanie Twoich emoji';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Gdy ta opcja jest włączona, członkowie innych społeczności mogą używać skrótu \"Klonuj\" w aplikacji, aby skopiować Twoje niestandardowe emoji. Nie uniemożliwia im to zapisania obrazu i samodzielnego przesłania go.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Zezwól innym na klonowanie Twoich naklejek';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Gdy ta opcja jest włączona, członkowie innych społeczności mogą używać w aplikacji skrótu \"Klonuj\" (za pomocą jednego kliknięcia) na Twoich niestandardowych naklejkach. Nie uniemożliwia im to zapisania obrazu i samodzielnego przesłania go.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Tylko członkowie z uprawnieniem „$permission” mogą to zmienić.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nie udało się zaktualizować klonowania emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nie udało się zaktualizować klonowania naklejek';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emotikony nieanimowane ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emotikony animowane ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Szukaj naklejek';

  @override
  String get guildSettingsStickerSlotsTitle => 'Miejsca na naklejki';

  @override
  String get guildSettingsStickerUploadTitle => 'Prześlij naklejkę';

  @override
  String get guildSettingsStickerDropZone =>
      'Przeciągnij i upuść plik naklejki tutaj (pojedynczo)';

  @override
  String get guildSettingsStickerDensity => 'Gęstość naklejek';

  @override
  String get guildSettingsStickerDensityCozy => 'Wygodny';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompaktowy';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Nie udało się wczytać naklejek';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Wystąpił błąd podczas ładowania naklejek. Spróbuj ponownie.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nie znaleziono naklejek pasujących do wyszukiwania.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Osiągnięto maksymalną liczbę naklejek. Usuń niektóre istniejące naklejki, aby zrobić miejsce.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Naklejki są zapisywane w rozdzielczości 320x320 pikseli i muszą mieć rozmiar mniejszy niż $maxSize. Statyczne obrazy są automatycznie zmieniane do odpowiedniego rozmiaru i kompresowane. Animowane naklejki i pliki SVG muszą już spełniać ten limit.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Dodaj naklejkę';

  @override
  String get guildSettingsStickerEditTitle => 'Edytuj naklejkę';

  @override
  String get guildSettingsStickerNameLabel => 'Nazwa';

  @override
  String get guildSettingsStickerNameHint => 'Moja wspaniała naklejka';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Opis';

  @override
  String get guildSettingsStickerDescriptionHint => 'Opisz naklejkę';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tagi ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Dodaj tag';

  @override
  String get guildSettingsStickerTagAdd => 'Dodaj';

  @override
  String get guildSettingsStickerNameRequired => 'Nazwa jest wymagana';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Nazwa musi mieć co najmniej 2 znaki';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Nazwa musi mieć maksymalnie 30 znaków';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Opis musi mieć maksymalnie 500 znaków';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nie udało się utworzyć tej naklejki';

  @override
  String get guildSettingsStickerDeleteTitle => 'Usuń naklejkę';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Usunąć „$name”? Tej operacji nie można cofnąć.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Usuń tę naklejkę z magazynu plików i sieci CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nie udało się usunąć tej naklejki';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Aby utworzyć webhook, otwórz $channelSettingsPath. Możesz tu nadal edytować i organizować wszystkie istniejące webhooki.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Zbanowani użytkownicy';

  @override
  String get guildSettingsInvitesTableInviter => 'Zapraszający';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanał';

  @override
  String get guildSettingsInvitesTableCode => 'Kod';

  @override
  String get guildSettingsInvitesTableUses => 'Użycia';

  @override
  String get guildSettingsInvitesTableCreated => 'Utworzono';

  @override
  String get guildSettingsInvitesTableExpires => 'Wygasa';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtruj według użytkownika';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtruj według działania';

  @override
  String get createDm => 'Utwórz rozmowę prywatną';

  @override
  String get createGroupDm => 'Utwórz czat grupowy';

  @override
  String get createDmNewMessage => 'Nowa wiadomość';

  @override
  String get createDmSelectFriends => 'Wybierz znajomych';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Wybierz znajomych, do których chcesz wysłać wiadomość.';

  @override
  String get createDmSearchFriends => 'Szukaj znajomych';

  @override
  String get createDmNoFriendsFound => 'Nie znaleziono znajomych';

  @override
  String get createDmNoFriendsYet => 'Nie masz jeszcze znajomych';

  @override
  String get createDmClaimToStartDms =>
      'Dokończ rejestrację konta, aby rozpoczynać rozmowy prywatne.';

  @override
  String get createDmVerifyToStartDms =>
      'Zweryfikuj swój adres e-mail, aby rozpoczynać rozmowy prywatne.';

  @override
  String get createDmVerifyYourEmail => 'Zweryfikuj swój adres e-mail';

  @override
  String get createDmNewGroup => 'Nowa grupa';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Utwórz nową grupę z $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Potwierdź nową grupę';

  @override
  String get createDmCreateNewGroup => 'Utwórz nową grupę';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Usuń $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Masz już grupę z tymi użytkownikami. Na pewno chcesz utworzyć nową? To też w porządku!';

  @override
  String get createDmNoActivityYet => 'Brak aktywności';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Niektórych użytkowników nie można dodać';

  @override
  String get createDmCreateWithoutThem => 'Utwórz bez nich';

  @override
  String get createDmUnaddableIntro =>
      'Następujących osób nie można dodać do tego czatu grupowego:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Utworzyć czat grupowy z pozostałymi $count odbiorcami i pominąć pozostałych?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nie pozostał żaden odbiorca, z którym można utworzyć czat grupowy.';

  @override
  String get createDmUnaddableUserNotFound => 'Nie znaleziono użytkownika';

  @override
  String get createDmUnaddableBlocked =>
      'Nie możesz wysłać wiadomości do tego użytkownika';

  @override
  String get createDmUnaddableNotFriends =>
      'Nie jest na Twojej liście znajomych';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Nie zezwala na dodawanie do czatów grupowych';

  @override
  String get dmListMessagesTitle => 'Wiadomości';

  @override
  String get dmListDirectMessagesTitle => 'Wiadomości prywatne';

  @override
  String get dmListFriendsButton => 'Znajomi';

  @override
  String get keybindsSearchShortcuts => 'Szukaj skrótów';

  @override
  String get keybindSectionDefaults => 'Domyślne';

  @override
  String get keybindSectionMessages => 'Wiadomości';

  @override
  String get keybindSectionNavigation => 'Nawigacja';

  @override
  String get keybindSectionDragAndDrop => 'Przeciągnij i upuść';

  @override
  String get keybindSectionChat => 'Czat';

  @override
  String get keybindSectionVoiceAndVideo => 'Połączenia głosowe i wideo';

  @override
  String get keybindSectionMisc => 'Różne';

  @override
  String get keybindActionShowShortcutsList =>
      'Pokaż listę skrótów klawiaturowych';

  @override
  String get keybindActionCopyText => 'Kopiuj tekst';

  @override
  String get keybindActionMarkUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get keybindActionFocusTextarea => 'Przejdź do pola tekstowego';

  @override
  String get keybindActionSwitchCommunities =>
      'Przełączaj się między społecznościami';

  @override
  String get keybindActionSwitchChannels => 'Przełączaj kanały';

  @override
  String get keybindActionHistoryBack =>
      'Cofnij w historii przeglądanych kanałów';

  @override
  String get keybindActionHistoryForward =>
      'Przejdź do przodu w historii przeglądanych kanałów';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Przeskocz między nieprzeczytanymi kanałami';

  @override
  String get keybindActionJumpMentionChannels =>
      'Przeskocz między nieprzeczytanymi kanałami ze wzmiankami';

  @override
  String get keybindActionJumpCurrentCall => 'Przejdź do bieżącej rozmowy';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Przełącz między ostatnią społecznością a wiadomościami prywatnymi';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Przełącz na poprzednią społeczność lub wiadomości prywatne';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Przełącz na następną społeczność lub wiadomości prywatne';

  @override
  String get keybindActionGoToDms => 'Przejdź do wiadomości prywatnych';

  @override
  String get keybindActionGoToFirstCommunity =>
      'Przejdź do pierwszej społeczności';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Przejdź do drugiej społeczności';

  @override
  String get keybindActionGoToThirdCommunity =>
      'Przejdź do trzeciej społeczności';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Przejdź do czwartej społeczności';

  @override
  String get keybindActionGoToFifthCommunity =>
      'Przejdź do piątej społeczności';

  @override
  String get keybindActionGoToSixthCommunity =>
      'Przejdź do szóstej społeczności';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Przejdź do siódmej społeczności';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Przejdź do ósmej społeczności';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Otwórz/zamknij szybkie przełączanie';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Utwórz społeczność lub dołącz do istniejącej';

  @override
  String get keybindActionStartDragAndDrop =>
      'Rozpocznij przeciąganie i upuszczanie';

  @override
  String get keybindActionMove => 'Przenieś';

  @override
  String get keybindActionDropItem => 'Upuść przedmiot';

  @override
  String get keybindActionCancel => 'Anuluj';

  @override
  String get keybindActionMarkCommunityRead =>
      'Oznacz społeczność jako przeczytaną';

  @override
  String get keybindActionMarkChannelRead => 'Oznacz kanał jako przeczytany';

  @override
  String get keybindActionStartGroupDm => 'Rozpocznij czat grupowy';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Otwórz/zamknij panel przypiętych wiadomości';

  @override
  String get keybindActionToggleInbox => 'Otwórz/zamknij skrzynkę odbiorczą';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Oznacz górny kanał skrzynki odbiorczej jako przeczytany';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Oznacz wszystkie kanały w skrzynce odbiorczej jako przeczytane';

  @override
  String get keybindActionToggleMemberList =>
      'Otwórz/zamknij listę członków lub czat głosowy';

  @override
  String get keybindActionToggleEmojiPicker => 'Otwórz/zamknij panel emoji';

  @override
  String get keybindActionToggleGifPicker => 'Otwórz/zamknij panel GIF-ów';

  @override
  String get keybindActionToggleStickerPicker =>
      'Otwórz/zamknij panel naklejek';

  @override
  String get keybindActionScrollChatUp => 'Przewiń czat w górę';

  @override
  String get keybindActionScrollChatDown => 'Przewiń czat w dół';

  @override
  String get keybindActionJumpOldestUnread =>
      'Przejdź do najstarszej nieprzeczytanej wiadomości';

  @override
  String get keybindActionFocusComposer => 'Przejdź do pola tekstowego';

  @override
  String get keybindActionUploadFile => 'Prześlij plik';

  @override
  String get keybindActionCopyChannelLink => 'Kopiuj link do kanału';

  @override
  String get keybindActionSendVoiceMessage => 'Wyślij wiadomość głosową';

  @override
  String get keybindActionAnswerCall => 'Odbierz połączenie przychodzące';

  @override
  String get keybindActionDeclineCall => 'Odrzuć połączenie przychodzące';

  @override
  String get keybindActionStartDmCall =>
      'Rozpocznij rozmowę na czacie prywatnym lub grupowym';

  @override
  String get keybindActionToggleSoundboard => 'Otwórz/zamknij panel dźwięków';

  @override
  String get keybindActionToggleCompactCallView =>
      'Rozwiń lub zwiń kompaktowy widok połączenia';

  @override
  String get keybindActionPushToTalkPriority => 'Naciśnij i mów (priorytet)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Priorytet aktywności głosowej';

  @override
  String get keybindActionOpenHelp => 'Otwórz pomoc';

  @override
  String get keybindActionSearchMessages => 'Szukaj wiadomości';

  @override
  String get keybindActionOpenContextMenu => 'Otwórz menu kontekstowe';

  @override
  String get keybindActionOpenSettings => 'Otwórz ustawienia';

  @override
  String get keybindActionOpenThemeStudio =>
      'Otwórz wyskakujące okienko studia motywów';

  @override
  String get keybindActionZoomIn => 'Powiększ';

  @override
  String get keybindActionZoomOut => 'Pomniejsz';

  @override
  String get keybindActionZoomReset => 'Resetuj powiększenie';

  @override
  String get clipboardPasteFailed =>
      'Nie udało się wkleić. Schowek był pusty lub zablokowany dla tej aplikacji.';

  @override
  String get homeQuickActionDms => 'PW';

  @override
  String get assistantNeedsLogin => 'Najpierw otwórz Fluxer i zaloguj się.';

  @override
  String get assistantNotInVoice => 'Nie jesteś w trakcie rozmowy.';

  @override
  String get assistantNotFound => 'Fluxer nie mógł tego znaleźć.';

  @override
  String get assistantDmsDisabled =>
      'Wiadomości prywatne są wyłączone w tej instancji.';

  @override
  String get assistantFailed => 'Fluxer nie mógł tego ukończyć.';

  @override
  String get assistantOkMuted => 'Mikrofon wyciszony.';

  @override
  String get assistantOkUnmuted => 'Mikrofon włączony.';

  @override
  String get assistantOkLeftVoice => 'Opuszczono kanał głosowy.';

  @override
  String get assistantOkJoinedVoice => 'Dołączam do kanału głosowego.';

  @override
  String get assistantOkStartedCall => 'Rozpoczynam połączenie.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status ustawiony na $status.';
  }

  @override
  String get assistantOkOpened => 'Otwieram Fluxer.';

  @override
  String get assistantOkMessageSent => 'Wiadomość wysłana.';

  @override
  String get assistantOkCustomStatusSet =>
      'Status niestandardowy zaktualizowany.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Status niestandardowy wyczyszczony.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Publikuj aktualizacje, które inne Społeczności mogą obserwować na swoich kanałach';

  @override
  String get channelDetailsAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get channelSettingsAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Pozwala innym społecznościom obserwować ten kanał i otrzymywać kopie tego, co publikujesz.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Przestać być kanałem z ogłoszeniami?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanału obserwuje ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      many:
          '$count kanałów obserwuje ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      few:
          '$count kanały obserwują ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      one:
          '$count kanał obserwuje ten kanał. Po przekształceniu go w kanał tekstowy ta obserwacja zostanie usunięta.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Przekształcenie tego kanału w kanał tekstowy usunie obserwacje wszystkich kanałów, które go obserwują.';

  @override
  String get channelSettingsConvertChannel => 'Konwertuj';

  @override
  String get channelSettingsConvertFailed =>
      'Nie można przekonwertować tego kanału';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Inne kanały nadal obserwują ten kanał. Usuń te obserwacje przed konwersją.';

  @override
  String get channelMenuFollow => 'Obserwuj kanał';

  @override
  String get channelFollowTitle => 'Obserwuj ten kanał';

  @override
  String get channelFollowBody =>
      'Wybierz, gdzie mają trafiać publikowane wiadomości. Możesz przestać obserwować w dowolnym momencie w Ustawieniach społeczności → Webhooki.';

  @override
  String get channelFollowCommunity => 'Społeczność';

  @override
  String get channelFollowChannel => 'Kanał';

  @override
  String get channelFollowAgeWarning =>
      'To jest kanał z ograniczeniami wiekowymi. Aktualizacje mogą trafiać tylko do kanałów z ograniczeniami wiekowymi.';

  @override
  String get channelFollowContentWarning =>
      'Ten kanał ma ostrzeżenie o treści. Aktualizacje mogą trafiać tylko do kanałów z ostrzeżeniem o treści lub ograniczeniem wiekowym.';

  @override
  String get channelFollowHiddenHint =>
      'Społeczności i kanały, w których nie możesz zarządzać webhookami, są ukryte.';

  @override
  String get channelFollowEmpty =>
      'Nie możesz zarządzać webhookami w żadnej społeczności. Poproś administratora o obserwowanie tego kanału.';

  @override
  String get channelFollowSubmit => 'Obserwuj';

  @override
  String get channelFollowFailed => 'Nie udało się zaobserwować tego kanału.';

  @override
  String get channelFollowSuccessTitle => 'Aktualizacje już nadchodzą!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Wiadomości opublikowane w $sourceName będą wyświetlane w #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Rozumiem!';

  @override
  String get channelFollowBarrier =>
      'Obserwuj ten kanał, aby otrzymywać te ogłoszenia na wybranym kanale.';

  @override
  String get channelHeaderFollow => 'Obserwuj kanał';

  @override
  String get chatMessagePublish => 'Opublikuj';

  @override
  String get chatMessagePublished => 'Opublikowano';

  @override
  String get chatMessagePublishConfirmTitle => 'Opublikować wiadomość?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Spowoduje to wysłanie kopii do każdego kanału, który obserwuje ten kanał.';

  @override
  String get chatMessagePublishedToast => 'Wiadomość opublikowana';

  @override
  String get chatMessageAlreadyPublished =>
      'Ta wiadomość została już opublikowana.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nie udało się opublikować tej wiadomości';

  @override
  String get chatMessagePublishFailedBody =>
      'Coś poszło nie tak. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessagePublishLimitTitle => 'Zwolnij';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Możesz ponownie opublikować za $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Publikujesz zbyt szybko. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageDeletePublished =>
      'Spowoduje to również usunięcie kopii wysłanych do kanałów obserwujących ten kanał.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Edytować opublikowaną wiadomość?';

  @override
  String get chatMessageEditPublishedBody =>
      'Spowoduje to zaktualizowanie kopii wysłanych do kanałów obserwujących ten kanał.';

  @override
  String get chatMessageEditPublishedSave => 'Zapisz';

  @override
  String get chatMessageEditLimitTitle => 'Zwolnij';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Możesz edytować tę opublikowaną wiadomość ponownie za $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Zbyt szybko edytujesz tę opublikowaną wiadomość. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageOriginalDeleted => '[Oryginalna wiadomość usunięta]';

  @override
  String get userTagCommunity => 'Społeczność';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username: ten kanał obserwuje teraz $source. Wiadomości publikowane tam będą pojawiać się tutaj.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username: ten kanał obserwuje teraz $source.';
  }

  @override
  String get publishNudgeNotSent => 'Nie wysłano jeszcze do obserwujących.';

  @override
  String get publishNudgeHideForever => 'Nie pokazuj ponownie';

  @override
  String get publishNudgeDismiss => 'Zamknij';

  @override
  String get channelSettingsFollowedChannels => 'Obserwowane kanały';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Kanały ogłoszeniowe, które ten kanał obserwuje. Przestań obserwować, aby nie otrzymywać kopii.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kanały ogłoszeniowe obserwowane przez kanały w tej społeczności.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Z $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Aktualizacje są wstrzymane, ponieważ kanał źródłowy jest niedostępny.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Przestać obserwować $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ten kanał przestanie otrzymywać kopie z tamtego kanału z ogłoszeniami.';

  @override
  String get channelSettingsUnfollow => 'Przestań obserwować';

  @override
  String get crosspostCommunityTitle => 'Społeczność';

  @override
  String get crosspostGoToCommunity => 'Przejdź do społeczności';

  @override
  String get crosspostJoinCommunity => 'Dołącz do społeczności';

  @override
  String get crosspostSourceFailed =>
      'Nie udało się załadować tej społeczności. Spróbuj ponownie za chwilę.';

  @override
  String crosspostMembers(int count) {
    return '$count członków';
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
      other: '$count minuty',
      many: '$count minut',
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
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nieobsługiwany typ kanału';

  @override
  String get channelUnsupportedBody =>
      'Ta wersja aplikacji nie obsługuje tego typu kanału.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nieobsługiwany kanał';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Posty uporządkowane według tematów i tagów';

  @override
  String get forumChannelTypeMedia => 'Multimedia';

  @override
  String get forumChannelTypeMediaDescription =>
      'Posty oparte na obrazach i filmach';

  @override
  String get forumNewPost => 'Nowy post';

  @override
  String get forumNewMediaPost => 'Nowy post z multimediami';

  @override
  String get forumSearchPosts => 'Szukaj postów';

  @override
  String get forumViewOptions => 'Sortowanie i widok';

  @override
  String get forumSearchIndexing =>
      'Wyszukiwanie w tej społeczności jest jeszcze przygotowywane. Posty pojawią się tutaj, gdy tylko będzie gotowe.';

  @override
  String get forumNoPosts => 'Brak jeszcze żadnych postów';

  @override
  String get forumNoPostsHint =>
      'Bądź pierwszą osobą, która rozpocznie tu rozmowę.';

  @override
  String get forumNoSearchResults =>
      'Nie znaleziono postów pasujących do Twojego wyszukiwania';

  @override
  String get forumNoSearchResultsHint =>
      'Spróbuj użyć innych słów lub wyczyść filtr tagów.';

  @override
  String get forumCreateFirstPost => 'Utwórz pierwszy post';

  @override
  String get forumOlderPosts => 'Starsze posty';

  @override
  String get forumPostsLoadFailed => 'Nie udało się załadować postów.';

  @override
  String get forumRetry => 'Spróbuj ponownie';

  @override
  String get forumPostPinned => 'Przypięty';

  @override
  String get forumPostLocked => 'Zablokowany';

  @override
  String get forumPostArchived => 'Zarchiwizowany';

  @override
  String get forumPostNewBadge => 'Nowe';

  @override
  String get forumPostStarterDeleted => 'Pierwotna wiadomość została usunięta.';

  @override
  String get forumPostBlockedAuthor => 'Post od zablokowanej osoby';

  @override
  String get threadBlockedAuthor => 'Wątek od zablokowanej osoby';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowe wiadomości',
      one: '$count nowa wiadomość',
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
  String get forumPostReact => 'Dodaj domyślną reakcję';

  @override
  String get forumOpenPost => 'Otwórz post';

  @override
  String get forumEditTags => 'Edytuj tagi';

  @override
  String get forumSaveTags => 'Zapisz tagi';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybierz maksymalnie $count tagu.',
      many: 'Wybierz maksymalnie $count tagów.',
      few: 'Wybierz maksymalnie $count tagi.',
      one: 'Wybierz maksymalnie 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Przypnij post';

  @override
  String get forumUnpinPost => 'Odepnij post';

  @override
  String get forumMarkPostRead => 'Oznacz jako przeczytane';

  @override
  String get forumReportPost => 'Zgłoś post';

  @override
  String get forumCopyPostLink => 'Kopiuj link';

  @override
  String get forumPostGuidelines => 'Wytyczne dotyczące postów';

  @override
  String get forumGuidelinesPlaceholder =>
      'Napisz, co i jak należy tutaj publikować.';

  @override
  String get forumPostTitle => 'Tytuł';

  @override
  String get forumPostMessage => 'Wiadomość';

  @override
  String get forumPostMessagePlaceholder =>
      'Napisz pierwszą wiadomość swojego posta';

  @override
  String get forumPostMediaPlaceholder => 'Dodaj podpis';

  @override
  String get forumPostTags => 'Tagi';

  @override
  String get forumPostTagsRequired => 'Tagi (wymagane)';

  @override
  String get forumPostAddMedia => 'Dodaj multimedia';

  @override
  String get forumPostAddFile => 'Dodaj plik';

  @override
  String get forumPostRemoveAttachment => 'Usuń załącznik';

  @override
  String get forumPostSubmit => 'Opublikuj';

  @override
  String get forumPostTitleRequired => 'Nadaj swojemu postowi tytuł.';

  @override
  String get forumPostMediaRequired =>
      'Dodaj co najmniej jeden obraz lub film, aby opublikować tutaj post.';

  @override
  String get forumPostContentRequired => 'Napisz wiadomość lub dodaj plik.';

  @override
  String get forumSortLatestActivity => 'Ostatnio aktywne';

  @override
  String get forumSortCreationTime => 'Data publikacji';

  @override
  String get forumLayoutList => 'Widok listy';

  @override
  String get forumLayoutGallery => 'Widok galerii';

  @override
  String get forumNewPostsUnread => 'Oznaczaj nowe posty jako nieprzeczytane';

  @override
  String get forumNewPostsUnreadDescription =>
      'Oznacz ten kanał jako nieprzeczytany, gdy ktoś utworzy post.';

  @override
  String get forumPostSlowmode => 'Tryb spowolnienia postów';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Odstęp między tworzeniem kolejnych postów. Osoby z uprawnieniem „$bypassSlowmodePermissionLabel” mogą go pominąć.';
  }

  @override
  String get forumMessageSlowmode => 'Tryb spowolnienia wiadomości w postach';

  @override
  String get forumMessageSlowmodeDescription =>
      'Tryb spowolnienia stosowany do wiadomości w nowych postach.';

  @override
  String get forumDefaultAutoArchive => 'Ukryj po okresie bezczynności';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nowe posty są archiwizowane po takim czasie bez aktywności.';

  @override
  String get forumDefaultReaction => 'Domyślna reakcja';

  @override
  String get forumSetDefaultReaction => 'Wybierz emoji';

  @override
  String get forumChangeDefaultReaction => 'Zmień';

  @override
  String get forumRemoveDefaultReaction => 'Usuń';

  @override
  String get forumDefaultSortOrder => 'Domyślna kolejność sortowania';

  @override
  String get forumDefaultLayout => 'Domyślny układ';

  @override
  String get forumTagMatchSetting => 'Filtr tagów';

  @override
  String get forumTagMatchSome => 'Pasuje do dowolnego wybranego tagu';

  @override
  String get forumTagMatchAll => 'Pasuje do wszystkich wybranych tagów';

  @override
  String get forumRequireTag => 'Wymagaj tagów';

  @override
  String get forumRequireTagDescription =>
      'Przy tworzeniu posta trzeba wybrać co najmniej jeden tag.';

  @override
  String get forumHideMediaDownloads => 'Ukryj opcje pobierania multimediów';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Ukryj opcje pobierania, otwierania w przeglądarce i kopiowania linku dla obrazów i filmów w postach.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tagi ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tagi pomagają znajdować i filtrować posty. Tagi moderowane mogą nadawać tylko moderatorzy.';

  @override
  String get forumCreateTag => 'Utwórz tag';

  @override
  String get forumEditTag => 'Edytuj tag';

  @override
  String get forumSaveTag => 'Zapisz tag';

  @override
  String get forumDeleteTag => 'Usuń tag';

  @override
  String get forumTagName => 'Nazwa tagu';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Usuń emoji';

  @override
  String get forumTagModerated => 'Tylko moderatorzy mogą nadawać';

  @override
  String get forumTagModeratedDescription =>
      'Tylko członkowie, którzy mogą zarządzać wątkami, mogą nadawać lub usuwać ten tag.';

  @override
  String get forumTagModeratedBadge => 'Moderowany';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Możesz ponownie opublikować post za $seconds sekundy.',
      many: 'Możesz ponownie opublikować post za $seconds sekund.',
      few: 'Możesz ponownie opublikować post za $seconds sekundy.',
      one: 'Możesz ponownie opublikować post za 1 sekundę.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Rozpocząć w trybie P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Dźwięk i obraz są przesyłane bezpośrednio między uczestnikami, z mniejszym opóźnieniem. Inni uczestnicy mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Kto nie może połączyć się bezpośrednio, nie weźmie udziału, dopóki ktoś nie przełączy na standardowe połączenie.';
  }

  @override
  String get voiceP2pStartConfirm => 'Rozpocznij w trybie P2P';

  @override
  String get voiceP2pStartStandard => 'Rozpocznij standardowe połączenie';

  @override
  String get voiceP2pJoinTitle => 'Dołączyć do połączenia P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'To połączenie łączy uczestników bezpośrednio. Inni uczestnicy mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Jeśli nie możesz połączyć się bezpośrednio, nie weźmiesz udziału, dopóki ktoś nie przełączy na standardowe połączenie.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ten kanał zezwala tylko na połączenia P2P. Uczestnicy łączą się bezpośrednio i mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Jeśli nie możesz połączyć się bezpośrednio, nie weźmiesz udziału.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Dołącz';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Nie pytaj ponownie, zawsze się zgadzaj';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Zawsze zgadzaj się na dołączanie do połączeń P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Dołączaj do połączeń P2P bez pytania. Inni uczestnicy mogą zobaczyć Twój adres IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Bezpośrednie połączenie. Multimedia są szyfrowane między uczestnikami.';

  @override
  String get voiceP2pSwitchToStandard => 'Przełącz na standardowe połączenie';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Wszyscy uczestnicy przechodzą na standardowe połączenie przez serwer.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Nie udało się nawiązać bezpośredniego połączenia. Opuść połączenie lub przełącz wszystkich na standardowe połączenie.';

  @override
  String get voiceP2pUnavailableError =>
      'Połączenia P2P są obecnie niedostępne.';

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
      'To połączenie P2P wymaga Twojej zgody na dołączenie.';

  @override
  String get voiceChannelFullError => 'To połączenie jest pełne.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Udostępnianie ekranu z tego urządzenia nie jest dostępne w połączeniach P2P.';

  @override
  String get channelMenuJoinP2p => 'Rozpocznij połączenie P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Tylko połączenia P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Uczestnicy łączą się bezpośrednio i widzą nawzajem swoje adresy IP. Każdy musi wyrazić zgodę przed dołączeniem. Maksymalna liczba uczestników: $maxParticipants.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nie można połączyć się bezpośrednio z $name';
  }

  @override
  String get favoritesRenameCategory => 'Zmień nazwę kategorii';

  @override
  String get friendAcceptFailedTitle =>
      'Nie udało się zaakceptować zaproszenia do znajomych';

  @override
  String get friendAcceptUnavailable =>
      'To zaproszenie do znajomych jest już niedostępne. Odśwież i spróbuj ponownie.';

  @override
  String get friendAcceptClaimToAccept =>
      'Dokończ rejestrację, aby akceptować zaproszenia do znajomych.';

  @override
  String get friendAcceptFailedMessage =>
      'Nie udało się zaakceptować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get friendCancelFailedTitle =>
      'Nie udało się anulować zaproszenia do znajomych';

  @override
  String get friendIgnoreFailedTitle =>
      'Nie udało się zignorować zaproszenia do znajomych';

  @override
  String get friendIgnoreFailedMessage =>
      'Nie udało się zignorować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get friendRemoveFailedTitle => 'Nie udało się usunąć znajomego';

  @override
  String get friendRemoveFailedMessage =>
      'Nie udało się usunąć znajomego. Spróbuj ponownie.';

  @override
  String get userBlockFailedTitle => 'Nie udało się zablokować użytkownika';

  @override
  String get userBlockSystemAccount => 'Tego konta nie można zablokować.';

  @override
  String get userBlockFailedMessage =>
      'Nie udało się zablokować tego użytkownika. Spróbuj ponownie.';

  @override
  String get userUnblockFailedTitle => 'Nie udało się odblokować użytkownika';

  @override
  String get userUnblockFailedMessage =>
      'Nie udało się odblokować tego użytkownika. Spróbuj ponownie.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Anulować zaproszenie do znajomych wysłane do $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Coś poszło nie tak';

  @override
  String get errorUnexpectedTryAgain =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie.';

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
  String get errorMessagingPausedTitle => 'Wysyłanie wiadomości wstrzymane';

  @override
  String get errorMessagingPausedMessage =>
      'Wysyłanie wiadomości na Twoim koncie jest wstrzymane. Sprawdź e-mail i wykonaj jeden szybki krok, aby kontynuować.';

  @override
  String get errorFeatureDisabledTitle => 'Funkcja tymczasowo wyłączona';

  @override
  String get errorFeatureDisabledMessage =>
      'Ta funkcja jest wstrzymana. Spróbuj ponownie później.';

  @override
  String get dmErrorStartConversationTitle =>
      'Nie udało się rozpocząć tej rozmowy';

  @override
  String get dmErrorCannotMessageMessage =>
      'Ta osoba może nie przyjmować wiadomości od Ciebie lub nie macie już wspólnej społeczności.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Ten użytkownik już nie istnieje. Odśwież i spróbuj ponownie.';

  @override
  String get dmErrorClaimMessage =>
      'Musisz dokończyć rejestrację konta, zanim rozpoczniesz rozmowę prywatną.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Musisz zweryfikować swój adres e-mail, zanim rozpoczniesz rozmowę prywatną.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Ta grupa ma za dużo osób';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Dodano więcej osób, niż pozwala na to limit czatu grupowego. Usuń kilka i spróbuj ponownie.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Osiągnięto limit czatów grupowych';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Ty lub osoba, którą dodajesz, macie już otwartą maksymalną liczbę czatów grupowych. Opuść jeden i spróbuj ponownie.';

  @override
  String get groupDmAddFailedTitle => 'Nie udało się dodać do grupy';

  @override
  String get groupDmInviteFailedTitle =>
      'Nie udało się utworzyć linku z zaproszeniem';

  @override
  String get dmCloseFailedTitle => 'Nie udało się zamknąć rozmowy prywatnej';

  @override
  String get groupDmLeaveFailedTitle => 'Nie udało się opuścić grupy';

  @override
  String get inviteJoinFailedTitle => 'Nie udało się dołączyć do społeczności';

  @override
  String get inviteErrorPausedMessage =>
      'Administratorzy wstrzymali zaproszenia — nie możesz teraz dołączyć.';

  @override
  String get inviteErrorAtCapacityTitle =>
      'Społeczność osiągnęła limit członków';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ta społeczność osiągnęła maksymalny limit członków i obecnie nie przyjmuje nowych.';

  @override
  String get inviteErrorPresenceTitle => 'Wymagane połączenie z bramą';

  @override
  String get inviteErrorPresenceMessage =>
      'Tymczasowe zaproszenia wymagają aktywnego połączenia. Sprawdź swoje i spróbuj ponownie.';

  @override
  String get inviteErrorBannedTitle => 'Masz bana';

  @override
  String get inviteErrorBannedMessage =>
      'Masz bana w tej społeczności i nie możesz do niej dołączyć.';

  @override
  String get inviteErrorIpBannedTitle => 'Twój adres IP jest zbanowany';

  @override
  String get inviteErrorIpBannedMessage =>
      'Twój adres IP został zbanowany w tej społeczności, więc nie możesz do niej dołączyć.';

  @override
  String get inviteErrorClaimTitle => 'Wymagana weryfikacja konta';

  @override
  String get inviteErrorClaimMessage =>
      'Najpierw dodaj adres e-mail i hasło do swojego konta.';

  @override
  String get leaveCommunityFailedTitle => 'Nie udało się opuścić społeczności';

  @override
  String get leaveCommunityFailedMessage =>
      'Nie udało się teraz opuścić społeczności. Spróbuj ponownie za chwilę.';

  @override
  String get chatSendFailedTitle => 'Twoja wiadomość nie została wysłana';

  @override
  String get chatSendFailedMessage => 'Spróbuj wysłać wiadomość ponownie.';

  @override
  String get chatSendTooQuickTitle => 'Wysyłasz wiadomości zbyt szybko';

  @override
  String get chatRateLimitedMessage =>
      'Zwolnij — poczekaj chwilę, zanim spróbujesz ponownie.';

  @override
  String get chatMatureContentTitle => 'Treści dla dorosłych niedozwolone';

  @override
  String get chatMatureContentGuildMessage =>
      'Ten kanał nie jest oznaczony jako zawierający treści dla dorosłych. Treści dla dorosłych można wysyłać tylko na kanałach oznaczonych jako takie. Poproś moderatora o zaktualizowanie tego kanału, jeśli to stosowne.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Ty lub osoba, z którą piszesz, zablokowaliście wrażliwe multimedia w wiadomościach prywatnych. Każde z Was może to zmienić w $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ta grupa nie jest oznaczona jako zawierająca treści dla dorosłych. Właściciel grupy może włączyć opcję „Treści dla dorosłych” w ustawieniach grupy, jeśli wszyscy jej członkowie ukończyli 18 lat.';

  @override
  String get chatFileTooLargeTitle => 'Plik jest za duży';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Jeden lub więcej plików, które próbujesz przesłać, przekracza maksymalny limit rozmiaru wynoszący $maxSize na plik.';
  }

  @override
  String get chatHeavyTitle => 'Ojej, ale tego dużo';

  @override
  String get chatReactionsHeavyMessage =>
      'Ta wiadomość ma bardzo dużo reakcji. Usuń część z nich, zanim dodasz kolejne.';

  @override
  String get chatReactionTimedOut =>
      'Nie możesz dodawać nowych reakcji, gdy masz nałożone czasowe ograniczenie.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return 'Jednocześnie możesz przesłać maksymalnie $_temp0. Spróbuj ponownie z mniejszą liczbą plików.';
  }

  @override
  String get chatEditTooQuickTitle => 'Zbyt szybko edytujesz wiadomości';

  @override
  String get chatEditFailedMessage => 'Spróbuj edytować wiadomość ponownie.';

  @override
  String get chatDeleteTooQuickTitle => 'Zbyt szybko usuwasz wiadomości';

  @override
  String get chatDeleteTooQuickMessage =>
      'Poczekaj chwilę, zanim usuniesz więcej wiadomości.';

  @override
  String get chatDeleteFailedTitle => 'Nie udało się usunąć wiadomości';

  @override
  String get chatDeleteFailedMessage => 'Spróbuj usunąć wiadomość jeszcze raz.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Nie udało się usunąć załącznika';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Spróbuj ponownie usunąć ten załącznik.';

  @override
  String get chatAltTextFailedTitle =>
      'Nie udało się zaktualizować tekstu alternatywnego';

  @override
  String get chatAltTextUnknownMessage => 'Ta wiadomość już nie istnieje.';

  @override
  String get chatAltTextNoPermission => 'Nie możesz edytować tej wiadomości.';

  @override
  String get chatAltTextUnavailable =>
      'Edytowanie jest tymczasowo niedostępne. Spróbuj ponownie później.';

  @override
  String get chatAltTextFailedMessage =>
      'Nie udało się zaktualizować tekstu alternatywnego. Spróbuj ponownie.';

  @override
  String get chatPinFailedTitle => 'Nie udało się przypiąć wiadomości';

  @override
  String get chatUnpinFailedTitle => 'Nie udało się odpiąć wiadomości';

  @override
  String get chatPinFailedMessage =>
      'Coś poszło nie tak. Spróbuj ponownie później.';

  @override
  String get chatPinBlockedMessage =>
      'Nie możesz teraz wchodzić w interakcje z tym użytkownikiem.';

  @override
  String get bookmarkLimitTitle => 'Osiągnięto limit zakładek';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zakładki',
      many: '$count zakładek',
      few: '$count zakładki',
      one: '$count zakładkę',
    );
    return 'Masz już $_temp0. Usuń jedną, aby dodać kolejną.';
  }

  @override
  String get errorContentBlockedTitle => 'Treść zablokowana';

  @override
  String get errorContentBlockedMessage =>
      'Nie udało się wykonać tej czynności, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z pomocą techniczną.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Nie udało się wykonać tej czynności, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z administratorami tej instancji.';

  @override
  String get channelDeletedToast => 'Kanał usunięty';

  @override
  String get categoryDeletedToast => 'Kategoria usunięta';

  @override
  String get channelDeleteNoPermissionTitle => 'Nie możesz tego usunąć';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nie masz uprawnień, aby usunąć ten kanał.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nie masz uprawnień, aby usunąć tę kategorię.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Już usunięto';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ten kanał już nie istnieje. Mógł zostać usunięty.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ta kategoria już nie istnieje. Mogła zostać usunięta.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Nie udało się usunąć tego kanału';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nie udało się usunąć tej kategorii';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nie udało się zaktualizować uprawnień kanału';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nie udało się zapisać ustawień kanału';

  @override
  String get emojiSlotsFullTitle => 'Brak dostępnych miejsc na emoji';

  @override
  String get stickerSlotsFullTitle => 'Brak dostępnych miejsc na naklejki';

  @override
  String get emojiSomeFailedMessage =>
      'Sprawdź te pliki i spróbuj ponownie z mniejszymi lub prostszymi obrazami.';

  @override
  String get emojiNameInvalidCharacters =>
      'Nazwy emoji mogą zawierać tylko litery, cyfry i podkreślenia.';

  @override
  String get emojiErrorGoneTitle => 'To emoji już nie istnieje';

  @override
  String get emojiRenameGoneMessage =>
      'Być może emoji zostało usunięte. Nazwa została przywrócona do poprzedniej.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Nie możesz zmienić nazwy tego emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nie masz uprawnień do zmiany nazwy tego emoji. Przywrócono poprzednią nazwę.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Poczekaj chwilę i spróbuj zmienić nazwę ponownie.';

  @override
  String get emojiRenameFailedMessage =>
      'Nazwa została przywrócona do poprzedniej. Spróbuj ponownie za chwilę.';

  @override
  String get emojiDeleteGoneMessage =>
      'Wygląda na to, że zostało już usunięte.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Nie możesz usunąć tego emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nie masz uprawnień, aby usunąć to emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Poczekaj chwilę i spróbuj usunąć ponownie.';

  @override
  String get stickerTooLargeTitle => 'Naklejka jest za duża';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Usługa przesyłania odrzuciła tę naklejkę, ponieważ jest większa niż $maxSize. Spróbuj użyć mniejszego pliku, prostszego obrazu lub krótszej animacji.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Coś poszło nie tak podczas przygotowywania tej naklejki. Spróbuj z innym plikiem lub spróbuj ponownie za chwilę.';

  @override
  String get stickerUpdateFailedTitle =>
      'Nie udało się zaktualizować tej naklejki';

  @override
  String get moderationTimeoutFailed =>
      'Nie udało się nałożyć czasowego ograniczenia na członka. Spróbuj ponownie.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nie udało się cofnąć czasowego ograniczenia. Spróbuj ponownie.';

  @override
  String get moderationKickFailed =>
      'Nie udało się wyrzucić członka. Spróbuj ponownie.';

  @override
  String get moderationBanFailed =>
      'Nie udało się zbanować członka. Spróbuj ponownie.';

  @override
  String get transferOwnershipFailedTitle =>
      'Nie udało się przenieść własności';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Nie udało się teraz przekazać własności użytkownikowi $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nie udało się cofnąć bana';

  @override
  String get voiceModerationNoPermissionTitle => 'Nie możesz tego zrobić';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nie masz uprawnień, aby wykonać tę czynność wobec tego członka.';

  @override
  String get voiceModerationLeftTitle => 'Osoba opuściła rozmowę';

  @override
  String get voiceModerationLeftMessage =>
      'Ten użytkownik nie jest już połączony z czatem głosowym.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Nie znaleziono członka';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Tego użytkownika nie ma już w społeczności. Odśwież i spróbuj ponownie.';

  @override
  String get voiceJoinTimedOut =>
      'Nie możesz dołączyć, gdy masz nałożone czasowe ograniczenie.';

  @override
  String get voiceJoinClaimAccount =>
      'Dokończ rejestrację konta, aby dołączyć do tego kanału głosowego.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Dokończ rejestrację konta, aby rozpoczynać rozmowy 1:1 lub do nich dołączać.';

  @override
  String get voiceJoinUserLimit =>
      'Ten kanał głosowy osiągnął limit użytkowników. Spróbuj ponownie później lub dołącz do innego kanału.';

  @override
  String get voiceJoinConnectionLimit =>
      'Osiągnięto limit połączeń dla tego kanału głosowego.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ten kanał głosowy jest już niedostępny.';

  @override
  String get avatarUploadFailedTitle => 'Nie udało się przesłać awatara';

  @override
  String get bannerUploadFailedTitle => 'Nie udało się przesłać banera';

  @override
  String get animatedImageUseStatic => 'Prześlij zamiast tego statyczny obraz.';

  @override
  String get passkeyDeleteFailedTitle => 'Nie udało się usunąć klucza dostępu';

  @override
  String get premiumPaymentsUnavailableTitle => 'Płatności są niedostępne';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Płatności są tymczasowo niedostępne. Spróbuj ponownie za chwilę.';

  @override
  String get premiumNoSubscriptionTitle => 'Brak aktywnej subskrypcji';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nie znaleźliśmy aktywnej subskrypcji na tym koncie. Odśwież i spróbuj ponownie.';

  @override
  String get premiumAlreadyCancelingTitle => 'Anulowanie już zaplanowane';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Twoja subskrypcja jest już ustawiona do anulowania z końcem okresu rozliczeniowego.';

  @override
  String get premiumNotCancelingTitle =>
      'Anulowanie subskrypcji nie jest zaplanowane';

  @override
  String get premiumNotCancelingMessage =>
      'Twoja subskrypcja nie jest ustawiona na anulowanie, więc nie ma nic do ponownej aktywacji.';

  @override
  String get premiumCancelFailedTitle => 'Nie udało się anulować subskrypcji';

  @override
  String get premiumCancelFailedMessage =>
      'Coś poszło nie tak podczas anulowania subskrypcji. Spróbuj ponownie za chwilę.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nie udało się ponownie aktywować subskrypcji';

  @override
  String get premiumReactivateFailedMessage =>
      'Coś poszło nie tak podczas ponownej aktywacji subskrypcji. Spróbuj ponownie za chwilę.';

  @override
  String get premiumRefundConfirmTitle => 'Uzyskać zwrot za ostatni zakup?';

  @override
  String get premiumRefundConfirmBody =>
      'Spowoduje to zwrot środków za ostatnią fakturę i anulowanie powiązanej subskrypcji. Przez 30 dni nie będzie można ponownie samodzielnie uzyskać zwrotu.';

  @override
  String get premiumRefundConfirm => 'Uzyskaj zwrot za zakup';

  @override
  String get premiumRefundIssuedToast =>
      'Zwrot środków zrealizowany. Zaksięgowanie może potrwać kilka dni roboczych.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Poza okresem zwrotu środków';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Upłynął termin zwrotu za Twój ostatni zakup. Skontaktuj się z pomocą techniczną w przypadku problemów z płatnościami.';

  @override
  String get premiumRefundCooldownTitle => 'Niedawno dokonano zwrotu środków';

  @override
  String get premiumRefundCooldownMessage =>
      'Niedawno skorzystano już z samodzielnego zwrotu środków. Kolejny zwrot będzie możliwy po zakończeniu okresu oczekiwania.';

  @override
  String get premiumRefundNothingTitle => 'Nic do zwrotu';

  @override
  String get premiumRefundNothingMessage =>
      'Nie znaleźliśmy na tym koncie niedawnego zakupu, za który można uzyskać zwrot.';

  @override
  String get premiumRefundFailedTitle =>
      'Nie udało się zwrócić środków za ten zakup';

  @override
  String get premiumRefundFailedMessage =>
      'Coś poszło nie tak podczas przetwarzania zwrotu. Skontaktuj się z pomocą techniczną, jeśli problem będzie się powtarzał.';

  @override
  String get premiumVerifyEmailTitle => 'Najpierw zweryfikuj swój adres e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Musisz zweryfikować swój adres e-mail, zanim kupisz $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Płatność niedostępna';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Płatność jest zablokowana dla tego konta. Jeśli potrzebujesz pomocy, napisz na $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Płatność jest zablokowana dla tego konta.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nie można połączyć się z $domain. Sprawdź połączenie z internetem i spróbuj ponownie.';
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
