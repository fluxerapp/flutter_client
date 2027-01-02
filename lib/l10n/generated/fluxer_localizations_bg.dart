// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class FluxerLocalizationsBg extends FluxerLocalizations {
  FluxerLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get chatJumpToPresent => 'Към най-новите';

  @override
  String get chatViewingOlderMessages => 'Преглеждаш по-стари съобщения';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Към първото непрочетено съобщение';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Маркирай като прочетено';

  @override
  String get chatNewMessagesBarMarkRead => 'Маркирай като прочетено';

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

    return '$unreadCountString+ нови съобщения от $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нови съобщения',
      one: '$unreadCount ново съобщение',
    );
    return '$_temp0 от $compactTime';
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

    return '$unreadCountString+ нови от $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нови',
      one: '$unreadCount ново',
    );
    return '$_temp0 от $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Нещо не е наред с инстанцията.\nТрябва да се оправи за секунда!';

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
  String get gatewayReconnectingToast => 'Свързване отново…';

  @override
  String get gatewayReconnectTryAgain => 'Опитай отново';

  @override
  String get gatewayConnectedToast => 'Свързан';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Нямаш интернет връзка. Fluxer ще се свърже отново, когато връзката се възстанови.';

  @override
  String get sessionExpiredToast =>
      'Вашата сесия е изтекла. Моля, влезте отново.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Акаунтът ти ще бъде изтрит на $date. Ако влезеш преди това, изтриването се отменя.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Акаунтът ти е насрочен за изтриване. Ако влезеш преди датата на изтриване, то се отменя.';

  @override
  String get accountDeletionImmediateNotice =>
      'Изтриваме акаунта ти сега. Ако акаунтът ти има имейл адрес, ще ти изпратим имейл, когато приключим.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Изтриваме акаунта ти сега.';

  @override
  String get accountDisabledNotice =>
      'Акаунтът ти е деактивиран. Влез отново, когато искаш да го използваш.';

  @override
  String splashStartupFailed(String error) {
    return 'Неуспешно стартиране: $error';
  }

  @override
  String get retry => 'Опитай отново';

  @override
  String get splashConnectionLost => 'Връзката е изгубена';

  @override
  String get splashViewOnStatusPage => 'Преглед на страницата за състоянието';

  @override
  String get splashConnectionIssuesPrompt => 'Проблеми с връзката?';

  @override
  String get splashStatusPageLink => 'Страница със състоянието';

  @override
  String get splashReadIncident => 'Прочети инцидента';

  @override
  String get splashIncidentHistory => 'История на инцидентите';

  @override
  String get nagbarLearnMore => 'Научи повече';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Планирана е поддръжка за $localizedTime. Очаквана продължителност: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Извършва се поддръжка. Очаквана продължителност: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Поддръжката приключи.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Здравей, $displayName, заяви акаунта си, за да не загубиш достъп.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Здравей, $displayName, потвърди имейл адреса си.';
  }

  @override
  String get verificationResendEmail => 'Изпрати имейла отново';

  @override
  String get verificationEmailSent =>
      'Изпратен е имейл за потвърждение. Провери входящата си поща.';

  @override
  String get verificationEmailRateLimited =>
      'Поиска твърде много имейли за потвърждение. Изчакай малко и опитай отново.';

  @override
  String get nagbarOpenSettings => 'Отваряне на настройките';

  @override
  String get systemPermissionSettingsTitle => 'Разреши разрешение';

  @override
  String get systemPermissionSettingsOpenSettings => 'Отваряне на настройките';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName няма достъп до микрофона ви. Можете да го активирате в настройките за поверителност на устройството си.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName няма достъп до камерата ви. Можете да я активирате в настройките за поверителност на устройството си.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName няма достъп до вашата библиотека със снимки. Можете да я активирате в настройките за поверителност на устройството си.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName няма разрешение за изпращане на известия. Можете да го активирате в настройките на устройството си.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Абонаментът ви не беше подновен, но все още имате достъп до предимствата на $productName до $graceDate. Предприемете действия сега, за да не загубите всички предимства.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Абонаментът ти за $productName не успя да се поднови. Запазваш предимствата на $productName до $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Вашият абонамент за $productName е изтекъл. Подновете сега, за да запазите предимствата си.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Абонаментът ти за $productName изтече.';
  }

  @override
  String get nagbarManageSubscription => 'Управление на абонамента';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Добре дошли в $productFullName. Разгледайте предимствата на $productName и управлявайте абонамента си.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Вижте функциите на $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Имате нов код за подарък, който чака в инвентара ви с подаръци.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Имате $count нови кода за подаръци, които чакат в инвентара ви с подаръци.';
  }

  @override
  String get nagbarViewGiftInventory => 'Преглед на инвентара с подаръци';

  @override
  String get nagbarVisionaryMfa =>
      'Активирайте двуфакторна автентикация, за да защитите своя Visionary акаунт.';

  @override
  String get nagbarEnableMfa => 'Активирай 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Разрешете известията, за да не пропускате съобщения и споменавания.';

  @override
  String get nagbarEnableNotifications => 'Включване на известията';

  @override
  String get email => 'Имейл';

  @override
  String get emailInvalid => 'Моля, въведете валиден имейл адрес.';

  @override
  String get password => 'Парола';

  @override
  String get forgotPassword => 'Забравена парола?';

  @override
  String get logIn => 'Вход';

  @override
  String get logInWithPasskey => 'Влезте с пропуск';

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
          'С влизането приемаш <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>.',
      'terms': 'С влизането приемаш <terms>Условията за ползване</terms>.',
      'other':
          'С влизането приемаш <privacy>Политиката за поверителност</privacy>.',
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
    return 'Продължи с $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Влез с доставчика на единен вход (SSO) на организацията ти.';

  @override
  String get failedToStartSso => 'Неуспешно стартиране на SSO';

  @override
  String get ssoCancelled => 'Влизането чрез SSO беше отменено';

  @override
  String preferSso(String provider) {
    return 'Предпочитате ли да използвате SSO? Продължете с $provider.';
  }

  @override
  String get needAccountPrompt => 'Нямаш акаунт? ';

  @override
  String get register => 'Регистрация';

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
  String get orDivider => 'ИЛИ';

  @override
  String get cancel => 'Отказ';

  @override
  String get ipAuthCheckEmail => 'Провери имейла си';

  @override
  String ipAuthDescription(String email) {
    return 'Изпратихме имейл с връзка за оторизиране на този вход. Моля, отворете входящата си поща на адрес $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Връзката е изгубена';

  @override
  String get ipAuthConnectionLostDescription =>
      'Изгубихме връзката, докато чакахме оторизация. Моля, опитайте отново.';

  @override
  String get ipAuthLinkExpired => 'Връзката за влизане е изтекла';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Тази връзка за оторизация е изтекла. Моля, влезте отново.';

  @override
  String get ipAuthResendEmail => 'Изпрати имейла отново';

  @override
  String get ipAuthResent => 'Изпратено отново';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds сек.';
  }

  @override
  String get back => 'Назад';

  @override
  String get next => 'Напред';

  @override
  String get create => 'Създаване';

  @override
  String get mfaTitle => 'Двуфакторно удостоверяване';

  @override
  String get mfaChooseMethod => 'Изберете метод за проверка';

  @override
  String get mfaMethodTotp => 'Приложение за удостоверяване';

  @override
  String get mfaMethodWebauthn => 'Защитен ключ / ключ за достъп';

  @override
  String get mfaTotpDescription =>
      'Въведете 6-цифрения код от приложението си за удостоверяване или един от резервните си кодове.';

  @override
  String get mfaCodeLabel => 'Код';

  @override
  String get mfaTryAnotherMethod => 'Опитай друг метод';

  @override
  String get mfaPasskeyUnavailable =>
      'Ключовете за достъп от тази инстанция не работят в това приложение, а акаунтът ти няма друг метод за потвърждение. Влез през уеб версията.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Опитай със защитен ключ / ключ за достъп вместо това';

  @override
  String get mfaUseBackupCode => 'Използвай резервен код';

  @override
  String get mfaUseAuthenticatorCode =>
      'Използвай код от приложението за удостоверяване';

  @override
  String get accountSelectorTitle => 'Избери акаунт';

  @override
  String get accountSelectorDescription =>
      'Избери акаунт, за да продължиш, или добави друг.';

  @override
  String get accountAdd => 'Добавяне на акаунт';

  @override
  String get accountRemoveDescription =>
      'Това ще премахне запазената сесия за този акаунт.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Да излезеш ли от $identifier?';
  }

  @override
  String get accountExpired => 'Изтекло';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Сесията ви за $name изтече. Влезте отново.';
  }

  @override
  String get accountManageTitle => 'Управление на акаунтите';

  @override
  String get accountSwitchFailed =>
      'Неуспешно превключване на акаунти. Опитай отново.';

  @override
  String get profileTabMenuSwitchAccounts => 'Смяна на акаунт';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Задаване на статус';

  @override
  String get statusOnlineStatusSection => 'Онлайн статус';

  @override
  String get statusOnline => 'Онлайн';

  @override
  String get statusIdle => 'Неактивен';

  @override
  String get statusDnd => 'Не ме безпокойте';

  @override
  String get statusInvisible => 'Невидим';

  @override
  String get statusOffline => 'Офлайн';

  @override
  String get statusUntilIChangeIt => 'Докато не го променя';

  @override
  String get statusDontClear => 'Без изчистване';

  @override
  String get statusFor10Seconds => 'За 10 секунди';

  @override
  String get statusClearAfter10Seconds => '10 секунди';

  @override
  String get statusClearAfter15Minutes => '15 минути';

  @override
  String get statusClearAfter30Minutes => '30 минути';

  @override
  String get statusClearAfter1Hour => '1 час';

  @override
  String get statusClearAfter3Hours => '3 часа';

  @override
  String get statusClearAfter4Hours => '4 часа';

  @override
  String get statusClearAfter8Hours => '8 часа';

  @override
  String get statusClearAfter24Hours => '24 часа';

  @override
  String get statusClearAfter3Days => '3 дни';

  @override
  String get statusDndDescription => 'Няма да получаваш известия на компютъра';

  @override
  String get statusInvisibleDescription => 'Ще изглеждаш офлайн';

  @override
  String get customStatusSetTitle => 'Задаване на персонализиран статус';

  @override
  String get customStatusCurrentHint => 'Персонализиран статус';

  @override
  String get customStatusClear => 'Изчистване на персонализиран статус';

  @override
  String get customStatusPlaceholder => 'Какво става?';

  @override
  String get customStatusChooseEmoji => 'Избери емоджи';

  @override
  String get customStatusClearAfter => 'Изчистване след';

  @override
  String get customStatusSave => 'Запазване';

  @override
  String get accountActive => 'Активен акаунт';

  @override
  String get signOut => 'Изход';

  @override
  String get suspendedTemporaryTitle => 'Акаунтът е временно блокиран';

  @override
  String get suspendedBannedTitle => 'Акаунтът е блокиран';

  @override
  String get suspendedClosedTitle => 'Акаунтът е закрит';

  @override
  String get suspendedWhatHappened => 'Какво се случи';

  @override
  String get suspendedWhy => 'Защо';

  @override
  String get suspendedHowWeDecided => 'Как решихме';

  @override
  String get suspendedHowToAppeal => 'Как да обжалваш';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Бележка от нашия екип: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID на решението: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Правило: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Ако смяташ, че сме сгрешили, пиши на $email и посочи потребителското си име.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Ако смяташ, че сме сгрешили, пиши на $email до $deadline. Посочи ID на решението и потребителското си име. Обжалването е безплатно и всяка жалба се преглежда от човек.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Ако смяташ, че сме сгрешили, пиши на $email до $deadline. Ако можеш, пиши от имейл адреса на акаунта си и посочи ID на решението. Обжалването е безплатно и всяка жалба се преглежда от човек.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'За да поискаш да изтрием акаунта и данните ти, пиши на $email от адреса на акаунта си.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'За да поискаш да изтрием акаунта и данните ти, пиши на $email и посочи потребителското си име.';
  }

  @override
  String get suspendedBackToLogin => 'Обратно към влизане';

  @override
  String get forgotPasswordTitle => 'Забравена парола?';

  @override
  String get forgotPasswordDescription =>
      'Въведи имейл адреса си и ще ти изпратим линк за нулиране на паролата.';

  @override
  String get forgotPasswordSubmit => 'Изпращане на линк за нулиране';

  @override
  String get forgotPasswordSentTitle => 'Провери имейла си';

  @override
  String get forgotPasswordSentDescription =>
      'Изпратихме инструкции за нулиране на паролата на вашия имейл адрес. Моля, проверете входящата си поща и следвайте връзката, за да нулирате паролата си.';

  @override
  String get forgotPasswordBackToLogin => 'Върни се към влизане';

  @override
  String get resetPasswordTitle => 'Задаване на нова парола';

  @override
  String get resetPasswordDescription =>
      'Въведете новата си парола по-долу, за да завършите процеса на нулиране.';

  @override
  String get resetPasswordNewPassword => 'Нова парола';

  @override
  String get resetPasswordConfirm => 'Потвърди новата парола';

  @override
  String get resetPasswordSubmit => 'Нулиране на парола';

  @override
  String get resetPasswordMismatch => 'Паролите не съвпадат.';

  @override
  String get recoverAccountTitle => 'Възстановете акаунта си';

  @override
  String get recoverAccountDescription =>
      'Въведете вашето потребителско име и ключ за възстановяване от комплекта си за възстановяване, след което изберете нова парола.';

  @override
  String get recoverAccountNoKit =>
      'Нямате комплект за възстановяване? Поискайте от администратор на този сървър връзка за нулиране на паролата.';

  @override
  String get recoveryKitTitle => 'Вашият комплект за възстановяване';

  @override
  String get recoveryKitCreatedDescription =>
      'Ако забравите паролата си, този комплект е единственият начин да влезете отново в акаунта си. Съхранявайте го на сигурно място, например в мениджър на пароли или като разпечатка.';

  @override
  String get recoveryKitReplacedDescription =>
      'Старият ви комплект за възстановяване вече не работи. Съхранявайте този нов на сигурно място.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Паролата ви е нулирана. Старият ви комплект за възстановяване вече не работи. Съхранявайте този нов някъде на сигурно място.';

  @override
  String get recoveryKitWarning =>
      'Всеки с този ключ може да нулира паролата ви. Никога не го споделяйте.';

  @override
  String get recoveryKitKeyLabel => 'Ключ за възстановяване';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Резервен комплект на $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Пазете тази страница на сигурно място. Ако забравите паролата си, можете да я използвате, за да влезете отново в профила си. Всеки, който има този ключ за възстановяване, може да нулира паролата ви, така че никога не го споделяйте.';

  @override
  String get recoveryKitInstanceLabel => 'Инстанция';

  @override
  String get recoveryKitCreatedAtLabel => 'Създадена';

  @override
  String get recoveryKitQrCaption =>
      'Сканирайте, за да отворите страницата за възстановяване с попълнени данни.';

  @override
  String get recoveryKitStepsTitle => 'Как да възстановите акаунта си';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Отидете на $recoverUrl или сканирайте QR кода.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Въведете вашето потребителско име и този ключ за възстановяване.';

  @override
  String get recoveryKitStepPassword =>
      'Изберете нова парола. Ще получите нов комплект за възстановяване и този ще спре да работи.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Резервни кодове за двуфакторна автентикация';

  @override
  String get recoveryKitBackupCodesNote =>
      'Всеки код работи еднократно вместо приложението ви за удостоверяване.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Не успяхме да заредим резервните ви кодове.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Включи резервните ми кодове за двуфакторно удостоверяване в запазеното изображение';

  @override
  String get recoveryKitCopy => 'Копирай';

  @override
  String get recoveryKitCopied => 'Ключът за възстановяване е копиран';

  @override
  String get recoveryKitSaveImage => 'Запази изображение';

  @override
  String get recoveryKitSaved => 'Комплектът за възстановяване е запазен';

  @override
  String get recoveryKitSavedToPhotos =>
      'Комплектът за възстановяване е запазен в снимките';

  @override
  String get recoveryKitSaveFailed =>
      'Комплектът за възстановяване не можа да бъде запазен. Опитай отново или копирай ключа.';

  @override
  String get recoveryKitAcknowledge =>
      'Съхраних комплекта си за възстановяване на сигурно място';

  @override
  String get recoveryKitCreateFailed =>
      'Не успяхме да създадем вашия комплект за възстановяване. Можете да създадете такъв по-късно в настройките на профила си.';

  @override
  String get recoveryKitSectionTitle => 'Комплект за възстановяване';

  @override
  String get recoveryKitSectionDescription =>
      'Позволява ви да нулирате паролата си, ако я забравите.';

  @override
  String get recoveryKitNone => 'Все още нямате комплект за възстановяване';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Създадено $time';
  }

  @override
  String get recoveryKitCreate => 'Създай комплект за възстановяване';

  @override
  String get recoveryKitCreateNew => 'Създай нов комплект';

  @override
  String get recoveryKitReplaceTitle =>
      'Създаване на нов комплект за възстановяване?';

  @override
  String get recoveryKitReplaceDescription =>
      'Настоящият ви комплект спира да работи веднага щом бъде създаден нов.';

  @override
  String get recoveryKitReminderTitle => 'Запазете комплект за възстановяване';

  @override
  String get recoveryKitReminderBody =>
      'В профила ви няма имейл адрес. Ако забравите паролата си, комплектът за възстановяване е единственият начин да влезете отново. Отнема само минута.';

  @override
  String get registerUsernameSignInHint =>
      'Влизате с това потребителско име. Изберете такова, което ще запомните.';

  @override
  String get registerUsernameTaken => 'Това потребителско име вече е заето';

  @override
  String get registerUsernameAvailable => 'Това потребителско име е налично';

  @override
  String get claimAccountUsernameDescription =>
      'Заяви своя акаунт, като избереш потребителско име и парола. С тях ще влизаш в системата, така че избери такива, които ще помниш.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Акаунтът ви все още не е заявен. Без потребителско име и парола няма да можете да влезете от други устройства и може да загубите достъп до акаунта си. Заявете акаунта си сега, за да го защитите.';

  @override
  String get registerTitle => 'Създаване на акаунт';

  @override
  String get registerDisplayName => 'Показвано име (по избор)';

  @override
  String get registerDisplayNameHint => 'Как да те наричат?';

  @override
  String get registerUsername => 'Потребителско име (по избор)';

  @override
  String get registerUsernameHint =>
      'Остави празно за случайно потребителско име';

  @override
  String get registerUsernameTagHint =>
      'Ще бъде добавен автоматично 4-цифрен етикет, за да се гарантира уникалност';

  @override
  String get registerDateOfBirth => 'Дата на раждане';

  @override
  String get registerDateOfBirthDone => 'Готово';

  @override
  String get registerDateOfBirthNotSet => 'Не е зададено';

  @override
  String get registerMonth => 'Месец';

  @override
  String get registerDay => 'Ден';

  @override
  String get registerYear => 'Година';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Съгласен съм с <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>',
      'terms': 'Съгласен съм с <terms>Условията за ползване</terms>',
      'other': 'Съгласен съм с <privacy>Политиката за поверителност</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Съгласявам се, че тази инстанция не толерира неприемливо съдържание или потребители, които злоупотребяват, и че администраторите ѝ могат да премахват съдържание и акаунти, които нарушават тези правила.';

  @override
  String get registerConfirmPassword => 'Потвърди паролата';

  @override
  String get registerSubmit => 'Създаване на акаунт';

  @override
  String get registerHaveAccount => 'Вече имаш акаунт? ';

  @override
  String get registerPendingApproval =>
      'Заявката ти за акаунт чака одобрение. Можеш да влезеш, след като администратор я одобри.';

  @override
  String get registerClosed =>
      'Регистрацията в момента е затворена. Използвай линк за регистрация от администратор, за да създадеш акаунт.';

  @override
  String get passkeyNoCredentials =>
      'Не са намерени пароли за това приложение. Вместо това влезте с имейл и парола.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'На това устройство няма ключ за достъп за този акаунт. Използвай устройството или мениджъра на пароли, в който си го запазил.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys не се поддържат на това устройство.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys не са конфигурирани за това приложение. Вместо това влезте с имейл и парола.';

  @override
  String get passkeyTimeout =>
      'Изтече времето за удостоверяване с ключ за достъп. Моля, опитайте отново.';

  @override
  String get passkeyFailed =>
      'Неуспешна автентикация с пропуск. Моля, опитайте отново.';

  @override
  String get errorUnableToCreateAccount =>
      'Неуспешно създаване на акаунт. Моля, опитайте отново.';

  @override
  String get errorUnableToSignIn =>
      'Не може да се влезе в момента. Моля, опитайте отново.';

  @override
  String get errorServiceUnavailable =>
      'Тази инстанция е временно недостъпна. Опитайте отново след малко.';

  @override
  String get errorInvalidEmailOrPassword => 'Невалиден имейл или парола.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Невалидно потребителско име или парола.';

  @override
  String get errorUnableToSendResetLink =>
      'Не успяхме да изпратим връзка за нулиране. Моля, опитайте отново.';

  @override
  String get errorUnableToResetPassword =>
      'Не може да се нулира паролата. Моля, опитайте отново.';

  @override
  String get embedInviteJoin => 'Присъединяване към общността';

  @override
  String get embedInviteGoTo => 'Към общността';

  @override
  String embedInviteOnline(String count) {
    return '$count онлайн';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount членове',
      one: '$formattedCount член',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Неизвестна покана';

  @override
  String get embedInviteUnknownSubtitle => 'Опитай да поискаш нова покана.';

  @override
  String get embedInviteUnavailable => 'Поканата е недостъпна';

  @override
  String get embedInviteJoinGroup => 'Присъединяване към групата';

  @override
  String get embedInviteAlreadyJoined => 'Вече си член';

  @override
  String get embedInviteDisabled => 'Поканите са деактивирани';

  @override
  String get embedInvitePaused => 'Поканите за тази общност са на пауза.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName откри потенциална атака, така че новите потребители не могат да се присъединят в момента.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Тази общност е спряла поканите. Можеш да опиташ отново по-късно.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName засече потенциална атака в тази общност. Поканите са на пауза, така че в момента не могат да се присъединяват нови потребители.';
  }

  @override
  String get inviteAcceptTitle => 'Имаш покана да се присъединиш към';

  @override
  String get inviteAcceptJoinButton => 'Присъединяване към общността';

  @override
  String get inviteAcceptGoToButton => 'Към общността';

  @override
  String get inviteAcceptInvitesPaused => 'Поканите са на пауза';

  @override
  String get inviteAcceptNotFoundTitle => 'Невалидна покана';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Тази покана може да е изтекла или невалидна.';

  @override
  String get invalidDeepLinkTitle => 'Връзката не може да бъде отворена';

  @override
  String get invalidDeepLinkDescription =>
      'Връзката може да е невалидна, да е достъпна само в уеб или да нямате достъп. Проверете връзката и опитайте отново.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Към начало';

  @override
  String get inviteAcceptJoinGroupButton => 'Присъединяване към групата';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Поканен си да се присъединиш към групов личен разговор от $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'някой';

  @override
  String get mentionUnknownChannel => 'неизвестен-канал';

  @override
  String get channelAccessDeniedTitle => 'Достъпът до канала е отказан';

  @override
  String get channelAccessDeniedDescription =>
      'Нямаш достъп до канала, където е изпратено това съобщение.';

  @override
  String get messageJumpLinkNoAccess => 'Няма достъп';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Споделена тема';

  @override
  String get embedThemeWebOnly =>
      'Темите могат да се импортират само в уеб или настолната версия.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Визионер (доживотно $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни $productName',
      one: '1 ден $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count седмици $productName',
      one: '1 седмица $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месеца $productName',
      one: '1 месец $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години $productName',
      one: '1 година $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'От $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Натисни, за да вземеш подаръка си!';

  @override
  String get embedGiftAlreadyRedeemed => 'Вече е осребрен';

  @override
  String get embedGiftClaimAccountHelp =>
      'Заяви акаунта си, за да осребриш този подарък.';

  @override
  String get embedGiftClaim => 'Вземи подарък';

  @override
  String get embedGiftClaimAccount => 'Заяви акаунта си, за да осребриш';

  @override
  String get embedGiftUnknownTitle => 'Неизвестен подарък';

  @override
  String get embedGiftUnknownSubtitle =>
      'Този код за подарък е невалиден или вече е използван.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Поискай подаръка си, за да активираш своя $productName абонамент!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Този подарък вече е взет.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Този подарък не може да бъде получен в приложението за iOS. Можеш да го получиш в настолното приложение.';

  @override
  String get giftAcceptMaybeLater => 'Може би по-късно';

  @override
  String get giftRedeemedToast => 'Подаръкът е осребрен!';

  @override
  String get giftRedeemInvalidTitle => 'Невалиден код за подарък';

  @override
  String get giftRedeemInvalidMessage =>
      'Този код е невалиден или вече е използван.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Подаръкът вече е осребрен';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Този код вече е осребрен.';

  @override
  String get giftRedeemNotFoundTitle => 'Подаръкът не е намерен';

  @override
  String get giftRedeemNotFoundMessage => 'Този код не съществува.';

  @override
  String get giftRedeemFailedTitle => 'Неуспешно осребряване на подарък';

  @override
  String get giftRedeemFailedMessage =>
      'Подаръкът не можа да бъде осребрен. Опитай отново.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Не можеш да осребриш този подарък';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Акаунтите Visionary не могат да осребряват Plutonium подаръци. Копирайте връзката, за да я споделите с приятел вместо това.';

  @override
  String get giftCopyLink => 'Копирай линк за подарък';

  @override
  String get privacySettings => 'Настройки за поверителност';

  @override
  String get privacyDirectMessages => 'Директни съобщения';

  @override
  String get privacyDirectMessagesDescription =>
      'Позволи лични съобщения от други членове в тази общност';

  @override
  String get privacyBotDirectMessages => 'Директни съобщения от ботове';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Позволи на ботове от тази общност да ти изпращат лични съобщения';

  @override
  String get privacyMutualDmsDisabled =>
      'Администраторите на общността са деактивирали получаването на лични съобщения само от взаимни членове в тази общност.';

  @override
  String get communityDebug => 'Отстраняване на грешки в общността';

  @override
  String get copiedToClipboard => 'Копирано в клипборда';

  @override
  String get notificationSettings => 'Настройки за известия';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Изключване на известията за $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Заглушаването на общност предотвратява появата на индикатори за непрочетени съобщения и известия, освен ако не сте споменати';

  @override
  String get notificationCommunitySettings =>
      'Настройки за известия на общността';

  @override
  String get notificationAllMessages => 'Всички съобщения';

  @override
  String get notificationOnlyMentions => 'Само споменавания';

  @override
  String get notificationNothing => 'Нищо';

  @override
  String get notificationSuppressEveryone => 'Потисни @everyone и @here';

  @override
  String get notificationSuppressRoles => 'Потисни всички споменавания на роли';

  @override
  String get notificationMobilePush => 'Мобилни push известия';

  @override
  String get notificationOverrides => 'Персонализирани известия';

  @override
  String get notificationSelectChannel => 'Избери канал или категория';

  @override
  String get notificationOnlyAtMentions => 'Само @споменавания';

  @override
  String get notificationMuteChannel => 'Изключване на известията за канала';

  @override
  String get notificationUnmuteChannel => 'Включване на известията за канала';

  @override
  String get notificationUseCategoryDefault =>
      'Използване на настройката по подразбиране за категорията';

  @override
  String get notificationUseCommunityDefault =>
      'Използвай общи настройки на общността';

  @override
  String get notificationNoCategory => 'Без категория';

  @override
  String get dmMarkAsRead => 'Маркирай като прочетено';

  @override
  String get dmMuteConversation => 'Изключване на известията за DM';

  @override
  String get dmUnmuteConversation => 'Включване на известията за DM';

  @override
  String get dmPinDm => 'Закачи DM';

  @override
  String get dmUnpinDm => 'Откачи DM';

  @override
  String get dmAlwaysShowInSidebar => 'Винаги показвай в страничната лента';

  @override
  String get dmRemoveFromAlwaysShown => 'Премахни от винаги показване';

  @override
  String get dmCloseDm => 'Затваряне на DM';

  @override
  String get dmCloseDmConfirmTitle => 'Затваряне на DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да затворите личния си чат с $username? Винаги можете да го отворите отново по-късно.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Да изтриеш ли съобщенията си в този разговор?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Това ще изтрие завинаги всяко съобщение, което си изпращал в този разговор. Това действие не може да бъде отменено.';

  @override
  String get dmCopyChannelId => 'Копирай ID на канала';

  @override
  String get dmChannelIdCopied => 'ID на канала е копирано';

  @override
  String get dmCopyUserId => 'Копирай ID на потребителя';

  @override
  String get dmUserIdCopied => 'ID на потребителя е копирано';

  @override
  String get dmViewProfile => 'Преглед на профила';

  @override
  String get dmVoiceCall => 'Започване на гласово повикване';

  @override
  String get incomingVoiceCallTitle => 'Входящо гласово повикване';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Приемане';

  @override
  String get incomingVoiceCallDecline => 'Отхвърляне';

  @override
  String get incomingVoiceCallLabel => 'Входящо повикване';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Игнориране';

  @override
  String get directVoiceCallNotEligible =>
      'Това обаждане не може да бъде стартирано в момента. Опитайте отново след малко.';

  @override
  String get voiceJoinCallFailed =>
      'Не успяхме да се свържем с това обаждане. Проверете връзката си и опитайте отново.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Не успяхме да се присъединим към този разговор. Проверете връзката си и опитайте отново.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Не успяхме да актуализираме това обаждане в сървъра. Проверете връзката си и опитайте отново.';

  @override
  String get dmAddNote => 'Добавяне на бележка';

  @override
  String get dmEditGroup => 'Редактиране на групата';

  @override
  String get dmInviteToCommunity => 'Покани в общността';

  @override
  String get dmBlock => 'Блокиране';

  @override
  String get dmLeaveGroup => 'Напускане на групата';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Изпратена покана за $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Поканата не можа да бъде изпратена. Опитай отново.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членове',
      one: '$count член',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'За 15 минути';

  @override
  String get dmMuteFor30Min => 'За 30 минути';

  @override
  String get dmMuteFor1Hour => 'За 1 час';

  @override
  String get dmMuteFor3Hours => 'За 3 часа';

  @override
  String get dmMuteFor4Hours => 'За 4 часа';

  @override
  String get dmMuteFor8Hours => 'За 8 часа';

  @override
  String get dmMuteFor24Hours => 'За 24 часа';

  @override
  String get dmMuteFor3Days => 'За 3 дни';

  @override
  String get dmMuteForever => 'Докато не го включа отново';

  @override
  String get dmPinGroupDm => 'Закачи груповото DM';

  @override
  String get dmUnpinGroupDm => 'Откачи груповото DM';

  @override
  String get dmUnnamedGroup => 'Група без име';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Групата на $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Промяна на прякор на приятел';

  @override
  String get dmRemoveFriend => 'Премахване от приятели';

  @override
  String get dmAddFriend => 'Добавяне на приятел';

  @override
  String get dmAcceptFriendRequest => 'Приемане на покана за приятелство';

  @override
  String get dmIgnoreFriendRequest => 'Игнориране на покана за приятелство';

  @override
  String get dmFriendRequestSent => 'Поканата за приятелство е изпратена';

  @override
  String get dmUnblock => 'Отблокиране';

  @override
  String get dmDebugUser => 'Отстраняване на грешки за потребител';

  @override
  String get dmDebugChannel => 'Отстраняване на грешки в канала';

  @override
  String get dmDebugCategory => 'Отстраняване на грешки в категория';

  @override
  String get dmPinned => 'DM е закачено';

  @override
  String get dmUnpinned => 'DM е откачено';

  @override
  String get dmMuted => 'Заглушен ЛС';

  @override
  String get dmUnmuted => 'DM е вече без звук';

  @override
  String get dmRemoveFriendConfirmTitle => 'Премахване от приятели';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username като приятел?';
  }

  @override
  String get dmBlockConfirmTitle => 'Блокиране на потребител';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да блокирате $username? Те няма да могат да ви пишат или да ви изпращат заявки за приятелство.';
  }

  @override
  String get dmFriendRequestSentToast => 'Поканата за приятелство е изпратена';

  @override
  String get dmAddFriends => 'Добавяне на приятели';

  @override
  String get addFriendSheetTitle => 'Добавяне на приятел';

  @override
  String get addFriendUsernameLabel => 'Потребителско име на приятел';

  @override
  String get addFriendSendRequest => 'Изпращане на покана';

  @override
  String get addFriendNoUserFound =>
      'Няма потребител с това потребителско име.';

  @override
  String get addFriendInvalidUsername =>
      'Въведете валидно потребителско име (Потребителско име#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Поканата за приятелство е изпратена';

  @override
  String get addFriendClaimTitle => 'Заяви акаунта си';

  @override
  String get addFriendClaimDescription =>
      'Заяви акаунта си, за да изпращаш покани за приятелство.';

  @override
  String get addFriendVerifyTitle => 'Потвърди имейла си';

  @override
  String get addFriendVerifyDescription =>
      'Трябва да потвърдиш имейл адреса си, преди да можеш да изпращаш покани за приятелство.';

  @override
  String get addFriendVerifyEmail => 'Потвърди имейла';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Входящи заявки за приятелство ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Изходящи заявки за приятелство ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Входяща покана за приятелство';

  @override
  String get addFriendOutgoingStatus => 'Поканата за приятелство е изпратена';

  @override
  String get addFriendViewProfile => 'Преглед на профила';

  @override
  String get addFriendAccept => 'Приемане';

  @override
  String get addFriendIgnore => 'Игнориране';

  @override
  String get addFriendAcceptTitle => 'Приемане на покана за приятелство';

  @override
  String get addFriendIgnoreTitle => 'Игнориране на покана за приятелство';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Да приемеш ли поканата за приятелство от $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Да игнорираш ли поканата за приятелство от $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Отмяна на поканата';

  @override
  String get addFriendCancelRequestFailed =>
      'Поканата за приятелство не можа да бъде отменена. Опитай отново.';

  @override
  String get addFriendNotAcceptingRequests =>
      'В момента не приемат покани за приятелство.';

  @override
  String get addFriendUnblockFirst =>
      'Първо го отблокирай, за да изпратиш покана за приятелство.';

  @override
  String get addFriendCannotSendToSelf =>
      'Не можеш да си изпратиш покана за приятелство.';

  @override
  String get addFriendAlreadyFriends => 'Вече сте приятели с този потребител.';

  @override
  String get addFriendClaimToSend =>
      'Завърши регистрацията, за да изпращаш покани за приятелство.';

  @override
  String get addFriendVerifyToSend =>
      'Потвърди имейла си, преди да изпращаш покани за приятелство.';

  @override
  String get addFriendFriendsListFull =>
      'Твоят списък с приятели или този на другия потребител е пълен. Премахни някого и опитай отново.';

  @override
  String get addFriendSendFailedTitle =>
      'Поканата за приятелство не можа да бъде изпратена';

  @override
  String get addFriendSendFailedMessage =>
      'Поканата за приятелство не можа да бъде изпратена. Опитай отново.';

  @override
  String get userTagBot => 'БОТ';

  @override
  String get userTagSystem => 'Система';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Намери емоджито на мечтите си';

  @override
  String get emojiSearchEmpty =>
      'Няма емоджита, които да отговарят на търсенето ви';

  @override
  String get emojiAutocompleteDefaultLabel => 'Емоджи по подразбиране';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Това е емоджи по подразбиране във $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Това емоджи е от тази общност. Можете да го използвате навсякъде.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Това е персонализирано емоджи от общност.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Това е персонализирано емоджи от общност. Помолете автора за покана, за да използвате това емоджи.';

  @override
  String get emojiInfoFromHeader => 'Това емоджи е от';

  @override
  String get emojiInfoDiscoverableCommunity => 'Включена в „Разглеждане“';

  @override
  String get emojiInfoPrivateCommunity => 'Частна общност';

  @override
  String get emojiInfoVerifiedCommunity => 'Верифицирана общност';

  @override
  String get emojiFrequentlyUsed => 'Често използвани';

  @override
  String get emojiTabGifs => 'GIF файлове';

  @override
  String get emojiTabStickers => 'Стикери';

  @override
  String get emojiTabEmojis => 'Емоджита';

  @override
  String get gifPickerSearch => 'Търсене на GIF файлове';

  @override
  String get gifPickerSearchKlipy => 'Търсене в Klipy';

  @override
  String get gifPickerSearchTenor => 'Търсене в Tenor';

  @override
  String get gifPickerFavorites => 'Любими';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Все още няма любими GIF файлове';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Популярни GIF файлове';

  @override
  String get gifPickerNoResultsTitle => 'Няма резултати от търсенето';

  @override
  String get gifPickerNoResultsDescription => 'Опитай с друг термин за търсене';

  @override
  String get gifPickerLoadFailedTitle => 'Не успяхме да заредим GIF файлове';

  @override
  String get gifPickerLoadFailedBody => 'Провери връзката си и опитай отново.';

  @override
  String get emojiCategoryPeople => 'Хора';

  @override
  String get emojiCategoryNature => 'Природа';

  @override
  String get emojiCategoryFood => 'Храна и напитки';

  @override
  String get emojiCategoryActivity => 'Дейности';

  @override
  String get emojiCategoryTravel => 'Пътуване и места';

  @override
  String get emojiCategoryObjects => 'Обекти';

  @override
  String get emojiCategorySymbols => 'Символи';

  @override
  String get emojiCategoryFlags => 'Знамена';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Отключи $emojiCount от $communityCount с Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Не показвай отново';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонализирани емоджита',
      one: '1 персонализирано емоджи',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count общности',
      one: '1 общност',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Намери идеалния стикер';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Няма налични стикери';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Присъедини се към общност със стикери, за да ги използваш тук.';

  @override
  String get stickerPickerEmptyHereTitle => 'Няма налични стикери';

  @override
  String get stickerPickerEmptyHereBody =>
      'В този разговор няма налични стикери.';

  @override
  String get stickerPickerNoResultsTitle => 'Няма намерени стикери';

  @override
  String get stickerPickerNoResultsBody => 'Опитай с друга дума за търсене.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Отключи $stickerCount от $communityCount с Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стикера',
      one: '1 стикер',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Предупреждение за външен линк';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Предстои да напуснеш $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Външните връзки могат да бъдат опасни. Моля, бъдете внимателни.';

  @override
  String get externalLinkWarningDestinationUrl => 'Целеви URL адрес:';

  @override
  String get externalLinksSectionTitle => 'Външни връзки';

  @override
  String get externalLinksSectionDescription =>
      'Конфигуриране как се обработват предупрежденията за външни връзки.';

  @override
  String get externalLinkWarningTrustPrefix => 'Винаги се доверявай ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — пропусни това предупреждение следващия път';

  @override
  String get externalLinkVisitSite => 'Посети сайта';

  @override
  String get externalLinkTrustAllLabel => 'Доверяване на всички външни линкове';

  @override
  String get externalLinkStripTrackingLabel =>
      'Премахване на параметри за проследяване от URL адреси';

  @override
  String get externalLinkStripTrackingDescription =>
      'Автоматично премахване на параметри за проследяване (като utm_source, fbclid, gclid) от URL адресите в съобщенията, които изпращаш. Изчиства линка, преди да стигне до някой друг.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Да се довериш ли на всички външни линкове?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Това ще направи всички външни линкове доверени и ще пропуска предупреждението за всеки домейн. Съществуващите ти доверени домейни ще бъдат заменени. Това е по-малко сигурно.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Доверяване на всички';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Да спреш ли да се доверяваш на всички линкове?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Предупрежденията за външни линкове ще се показват отново. Ще трябва да добавиш надеждни домейни поотделно.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Изключване на „Доверяване на всички“';

  @override
  String get externalLinkTrustedAllDescription =>
      'Всички външни линкове са надеждни. Няма да се показват предупреждения.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Имате $count доверен(и) домейн(а). Добавете още, като отметнете квадратчето при посещение на външни връзки.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Когато е активирано, няма да се показват предупреждения за външни връзки. Това е по-малко сигурно.';

  @override
  String get imageFileTooLarge =>
      'Файлът с изображение е твърде голям. Моля, изберете файл, по-малък от 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Анимираните аватари изискват Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Анимираните банери изискват Plutonium';

  @override
  String get animatedAvifNotSupported => 'Анимиран AVIF не се поддържа';

  @override
  String get animatedAvifNotSupportedBody =>
      'Изрязването и завъртането на анимирани AVIF файлове все още не се поддържа. Ако продължите, файлът ще бъде качен в оригиналния си вид.';

  @override
  String get uploadAsIs => 'Качи без промени';

  @override
  String get croppingAnimatedNotSupported =>
      'Анимирани изображения не могат да бъдат изрязвани. Ще бъде използвано оригиналното изображение.';

  @override
  String get cropAvatar => 'Изрязване на аватар';

  @override
  String get cropBanner => 'Изрязване на банер';

  @override
  String get skip => 'Пропусни';

  @override
  String get crop => 'Изрежи';

  @override
  String get cropTouchHint =>
      'Прищипете, за да увеличите, плъзнете, за да преместите';

  @override
  String get cropMouseHint =>
      'Плъзнете ъглите, за да промените размера, плъзнете вътре, за да преместите';

  @override
  String get changeYourFluxerTag => 'Промяна на потребителско име';

  @override
  String get fluxerTagDescriptionBase =>
      'Потребителските имена могат да съдържат само букви (a-z, A-Z), цифри (0-9) и долни черти. В потребителските имена не се прави разлика между главни и малки букви.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Потребителските имена могат да съдържат само букви (a-z, A-Z), цифри (0-9) и долни черти. Потребителските имена не правят разлика между малки и главни букви. Можете да изберете всеки наличен 4-цифрен таг от #0000 до #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Потребителските имена могат да съдържат само букви (a-z, A-Z), цифри (0-9) и долни черти. Потребителските имена не правят разлика между главни и малки букви. Можете да изберете всяка налична 4-цифрена таг от #0001 до #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Между $min и $max знака';
  }

  @override
  String get validationAllowedChars =>
      'Само букви (a-z, A-Z), цифри (0-9) и долни черти (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Потребителското име е заето';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Потребителското име $username#$discriminator вече е заето. Продължаването ще преизбере автоматично вашия дискриминатор.';
  }

  @override
  String get customTagIsTemporary => 'Персонализираният етикет е временен';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Вашият персонализиран 4-цифрен таг е наличен само докато абонаментът ви за Plutonium е активен. Когато абонаментът ви изтече на $date, тагът ви ще се върне към случайно присвоен номер след 3-дневен гратисен период.';
  }

  @override
  String get customTagTemporaryBody =>
      'Вашият персонализиран 4-цифрен таг е наличен само докато абонаментът ви за Plutonium е активен. Когато абонаментът ви изтече, тагът ви ще се върне към случайно присвоен номер след 3-дневен гратисен период.';

  @override
  String get iUnderstandContinue => 'Разбирам, продължи';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Ако запазите това потребителско име, вашият персонализиран 4-цифрен таг ще се върне към случайно число, когато абонаментът ви за Plutonium приключи. Ако абонаментът ви не бъде подновен, ще имате 3-дневен гратисен период, преди тагът да се промени.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Вашият персонализиран 4-цифрен таг (#$discriminator) е активен, докато абонаментът ви за Plutonium е активен. Ако абонаментът ви приключи или не бъде подновен след 3-дневен гратисен период, тагът ви ще се върне към произволен номер.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Персонализирайте своя 4-цифрен таг или го запазете при смяна на потребителското си име';

  @override
  String get fluxerTagUpdated => 'Потребителското име е актуализирано';

  @override
  String get fluxerTagUpdateFailed =>
      'Неуспешно обновяване на потребителското име. Моля, опитайте отново.';

  @override
  String get continueAction => 'Продължи';

  @override
  String get profileCustomizationTitle => 'Персонализиране на профила';

  @override
  String get profileCustomizationDescription =>
      'Редактирай изгледа на профила си и виж предварителен преглед на живо';

  @override
  String get usernameLabel => 'Потребителско име';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Заяви акаунта си, за да промениш потребителското си име';

  @override
  String get changeFluxerTag => 'Промяна на потребителско име';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Персонализирайте своя 4-цифрен таг (#$discriminator) по ваш вкус с Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Промени потребителското си име и 4-цифрен етикет';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Вашият персонализиран таг (#$discriminator) е свързан с вашия Plutonium абонамент и ще се върне към случаен таг, ако изтече.';
  }

  @override
  String get displayNameLabel => 'Показвано име';

  @override
  String get pronounsLabel => 'Местоимения';

  @override
  String get avatarLabel => 'Аватар';

  @override
  String get changeAvatar => 'Смяна на аватара';

  @override
  String get removeAvatar => 'Премахване на аватара';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 MB. Препоръчително: 512×512px';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get changeBanner => 'Смяна на банера';

  @override
  String get removeBanner => 'Премахване на банер';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10MB. Минимум: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Цвят на акцента';

  @override
  String get accentColorDescription =>
      'Персонализира цвета на рамката и банера в профила ти';

  @override
  String get aboutMeLabel => 'За мен';

  @override
  String get aboutMeHelperText =>
      'Можеш да използваш линкове, емоджита и Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Емотикони';

  @override
  String get profileBadgesSettingsTitle => 'Значки';

  @override
  String get profileBadgesSettingsDescription =>
      'Избери кои значки виждат другите в профила ти.';

  @override
  String get profileBadgesSettingsEmpty => 'Все още нямаш значки.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Значките ти не можаха да се заредят.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Показване на $badgeLabel в профила ти';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Покажи всички значки';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count още значки, покажи всички',
      one: '+$count още значка, покажи всички',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Показва се само когато значката ти Visionary е видима и не е маскирана като абонамент.';

  @override
  String get plutoniumBadgePrivacyTitle =>
      'Поверителност на значката Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Контролирайте как се показва вашият Plutonium значка на другите';

  @override
  String get hidePlutoniumBadgeLabel => 'Скрий напълно значката Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Напълно скрийте значката си Plutonium от други потребители';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Скрий датата на покупка на Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Скрий датата на покупка на Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Премахни кога за първи път си купил Plutonium от значката си';

  @override
  String get maskVisionaryAsSubscription => 'Маскирай Visionary като абонамент';

  @override
  String get maskVisionaryDescription =>
      'Показване на Visionary като обикновен абонамент';

  @override
  String get hideVisionaryIdBadge => 'Скрий значката „Visionary ID“';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Скрий значката Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Премахване на значката „Visionary ID“';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass от $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Показване на значката в профила ми';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Скрий кога получи своя $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Скрий колко пропуска Operator Pass имаш';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Максимум 10 MB. Препоръчително: 512×512 px. Анимирани аватари (GIF) изискват Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Персонализирайте профила си със статично или анимирано банер изображение, за да го отличите.';

  @override
  String get getPlutonium => 'Вземи Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium не може да бъде закупен в тази версия на приложението.';

  @override
  String get profilePreviewLabel => 'Преглед';

  @override
  String get profilePreviewMessage => 'Изпрати съобщение';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Член на $productName от';
  }

  @override
  String get unclaimedAccountTitle => 'Незаявен акаунт';

  @override
  String get unclaimedAccountDescription =>
      'Вашият акаунт все още не е заявен. Без имейл и парола може да загубите достъп. Заявете акаунта си сега, за да го защитите.';

  @override
  String get claimAccount => 'Заяви акаунт';

  @override
  String get profileTypeLabel => 'Тип на профила';

  @override
  String get profileTypeGlobal => 'Глобален профил';

  @override
  String get profileTypeGuildDescription =>
      'Редактираш профила си за тази общност. Той ще е видим само в нея и ще замени глобалния ти профил.';

  @override
  String get communityNicknameLabel => 'Прякор в общността';

  @override
  String get perGuildPremiumUpsellText =>
      'Персонализирането на банера, акцентния цвят и биографията ти за отделни общности изисква Plutonium. Прякорите, аватарите и местоименията в общностите са безплатни за всички. Анимираните аватари изискват Plutonium.';

  @override
  String get avatarModeInherit => 'Използване на глобален профил';

  @override
  String get avatarModeCustom => 'Използване на персонализирано изображение';

  @override
  String get avatarModeUnset => 'Не показвай';

  @override
  String get profileSavedToast => 'Профилът е актуализиран';

  @override
  String get sudoTitle => 'Потвърдете самоличността си';

  @override
  String get sudoDescription => 'За да продължите, е необходимо потвърждение.';

  @override
  String get sudoAuthenticatorCode => 'Код за удостоверяване';

  @override
  String get sudoMethodPassword => 'Парола';

  @override
  String get sudoMethodTotp => 'Автентикатор';

  @override
  String get sudoVerificationFailed =>
      'Проверката не успя. Моля, опитайте отново.';

  @override
  String get sudoWrongPassword => 'Паролата е грешна. Опитай отново.';

  @override
  String get sudoEmailCodeSend => 'Изпрати ми код по имейл';

  @override
  String get sudoEmailCodeSent => 'Изпратихме 6-цифрен код на имейл адреса ти.';

  @override
  String get sudoEmailCodeLabel => 'Код от имейла';

  @override
  String get sudoEmailCodeResend => 'Изпрати нов код';

  @override
  String get sudoSsoReauthHint => 'Влез отново, за да потвърдиш, че си ти.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Влез отново';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Вход с $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Влезе в различен акаунт. Влез с акаунта, който използваш тук.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ключовете за достъп от тази инстанция не работят в това приложение. Използвай приложението си за удостоверяване или резервен код, или потвърди през уеб версията.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Акаунт';

  @override
  String get securityAccountDescription =>
      'Управлявайте имейла, паролата и настройките на акаунта си';

  @override
  String get securitySectionTitle => 'Сигурност';

  @override
  String get securitySectionDescription =>
      'Защитете акаунта си с двуфакторна автентикация и passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Защитете акаунта си с двуфакторна автентикация';

  @override
  String get securityLoginEmailSectionTitle => 'Имейл настройки';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Управлявайте имейл адреса, който използвате за влизане в $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Имейл адрес';

  @override
  String get securityLoginNoEmailSet => 'Няма зададен имейл адрес';

  @override
  String get securityLoginChangeEmail => 'Промяна на имейл';

  @override
  String get securityLoginAddEmail => 'Добавяне на имейл';

  @override
  String get securityLoginReveal => 'Покажи';

  @override
  String get securityLoginHide => 'Скрий';

  @override
  String get securityLoginPasswordSectionTitle => 'Парола';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Променете паролата си, за да поддържате акаунта си защитен';

  @override
  String get securityLoginCurrentPasswordLabel => 'Текуща парола';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Последно сменена: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Последна промяна: Никога';

  @override
  String get securityLoginNoPasswordSet => 'Няма зададена парола';

  @override
  String get securityLoginChangePassword => 'Смяна на парола';

  @override
  String get securityLoginSetPassword => 'Задаване на парола';

  @override
  String get passwordChangeTitle => 'Смяна на парола';

  @override
  String get passwordChangeIntroDescription =>
      'Ще изпратим код за потвърждение на имейл адреса ви, за да потвърдим самоличността ви, преди да сменим паролата.';

  @override
  String get passwordChangeStart => 'Започни';

  @override
  String get passwordChangeVerifyTitle => 'Потвърди имейла си';

  @override
  String get passwordChangeVerifyDescription =>
      'Въведете кода за потвърждение, изпратен на вашия имейл адрес.';

  @override
  String get passwordChangeVerificationCode => 'Код за потвърждение';

  @override
  String get passwordChangeVerify => 'Потвърди';

  @override
  String get passwordChangeNewPasswordTitle => 'Задаване на нова парола';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Въведете новата си парола по-долу.';

  @override
  String get passwordChangeNewPassword => 'Нова парола';

  @override
  String get passwordChangeConfirmPassword => 'Потвърди новата парола';

  @override
  String get passwordChangeSubmit => 'Смяна на парола';

  @override
  String get passwordChangeSuccess => 'Паролата е сменена';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Паролите не съвпадат';

  @override
  String get passwordChangeInvalidCode => 'Невалиден или изтекъл код';

  @override
  String get emailChangeTitle => 'Промяна на имейл';

  @override
  String get emailChangeIntroDescription =>
      'Ще изпратим кодове за потвърждение, за да проверим самоличността ви, преди да променим имейл адреса ви.';

  @override
  String get emailChangeStart => 'Започни';

  @override
  String get emailChangeVerifyOriginalTitle => 'Потвърди текущия имейл';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Въведете кода за потвърждение, изпратен на текущия ви имейл адрес.';

  @override
  String get emailChangeNewEmailTitle => 'Въведи нов имейл адрес';

  @override
  String get emailChangeNewEmailDescription =>
      'Въведете новия имейл адрес, който искате да използвате.';

  @override
  String get emailChangeNewEmailLabel => 'Нов имейл';

  @override
  String get emailChangeNewEmailSubmit => 'Изпращане на код за потвърждение';

  @override
  String get emailChangeVerifyNewTitle => 'Потвърди нов имейл';

  @override
  String get emailChangeVerifyNewDescription =>
      'Въведете кода за потвърждение, изпратен на новия ви имейл адрес.';

  @override
  String get emailChangeSuccess => 'Имейлът е променен';

  @override
  String get emailChangeInvalidCode => 'Невалиден или изтекъл код';

  @override
  String get resend => 'Изпрати отново';

  @override
  String resendCountdown(int seconds) {
    return 'Препрати ($seconds сек.)';
  }

  @override
  String get verificationCode => 'Код за потвърждение';

  @override
  String get verify => 'Потвърди';

  @override
  String get enable => 'Активиране';

  @override
  String get disable => 'Изключване';

  @override
  String get delete => 'Изтриване';

  @override
  String get save => 'Запазване';

  @override
  String get securityTfaSectionTitle => 'Двуфакторно удостоверяване';

  @override
  String get securityTfaSectionDescription =>
      'Добави допълнително ниво на защита към акаунта си';

  @override
  String get securityTfaAuthenticatorApp => 'Приложение за удостоверяване';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Двуфакторното удостоверяване е включено';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Използвай приложение за удостоверяване, за да генерираш кодове за двуфакторно удостоверяване';

  @override
  String get securityTfaBackupCodes => 'Кодове за възстановяване';

  @override
  String get securityTfaBackupCodesDescription =>
      'Преглед и управление на кодовете за възстановяване на акаунт';

  @override
  String get securityTfaViewCodes => 'Преглед на кодовете';

  @override
  String get securityPasskeysSectionTitle => 'Ключове за достъп';

  @override
  String get securityPasskeysSectionDescription =>
      'Използвайте ключове за вход без парола и двуфакторно удостоверяване';

  @override
  String get securityPasskeysRegistered => 'Регистрирани ключове за достъп';

  @override
  String get securityPasskeysNone => 'Няма регистрирани пароли';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пароли',
      one: 'парола',
    );
    return '$count $_temp0 регистрирани (макс. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Добавяне на ключ за достъп';

  @override
  String securityPasskeysAdded(String date) {
    return 'Добавено: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Последно използван: $date';
  }

  @override
  String get securityPasskeysRename => 'Преименуване';

  @override
  String get securityPasskeysDeleteTitle => 'Изтриване на ключ за достъп';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Сигурни ли сте, че искате да изтриете пропусключа $name?';
  }

  @override
  String get securityPasskeyNameTitle => 'Наименуване на ключа за достъп';

  @override
  String get securityPasskeyNameLabel => 'Име на ключ за достъп';

  @override
  String get securityPasskeyNameHint =>
      'напр. YubiKey, iPhone, служебен компютър';

  @override
  String get securityClaimTitle => 'Функции за сигурност';

  @override
  String get securityClaimDescription =>
      'Заяви акаунта си, за да получиш достъп до функции за сигурност като двуфакторно удостоверяване и ключове за достъп.';

  @override
  String get securityVerifyEmailRequired =>
      'Трябва да потвърдите имейл адреса си, преди да можете да настроите двуфакторна автентикация или пропуск ключове.';

  @override
  String get totpEnableTitle => 'Настройване на приложение за удостоверяване';

  @override
  String get totpEnableDescription =>
      'Сканирайте QR кода с приложението си за удостоверяване, за да генерирате кодове за двуфакторна автентикация.';

  @override
  String get totpEnableCodeLabel => 'Код';

  @override
  String get totpEnableCodeHint =>
      'Въведете 6-цифрения код от приложението си за удостоверяване';

  @override
  String get totpEnableSuccess => 'Двуфакторното удостоверяване е активирано';

  @override
  String get totpDisableTitle => 'Премахване на приложението за удостоверяване';

  @override
  String get totpDisableDescription =>
      'Въведете 6-цифрения код от приложението си за удостоверяване, за да деактивирате двуфакторното удостоверяване.';

  @override
  String get totpDisableSuccess =>
      'Двуфакторното удостоверяване е деактивирано';

  @override
  String get backupCodesTitle => 'Кодове за възстановяване';

  @override
  String get backupCodesWarning =>
      'Ако загубите достъп до приложението си за удостоверяване и нямате тези кодове, ще бъдете завинаги заключени от профила си. Изтеглете ги или ги копирайте сега и ги съхранявайте на сигурно място.';

  @override
  String get backupCodesCopy => 'Копирай';

  @override
  String get backupCodesCopied => 'Резервните кодове са копирани в клипборда';

  @override
  String get backupCodesAcknowledge =>
      'Изтеглих или копирах моите резервни кодове и ги съхраних на сигурно място.';

  @override
  String get backupCodesDone => 'Готово';

  @override
  String get dangerZoneSectionTitle => 'Опасна зона';

  @override
  String get dangerZoneSectionDescription =>
      'Необратими и разрушителни действия';

  @override
  String get dangerZoneDisableTitle => 'Деактивиране на акаунт';

  @override
  String get dangerZoneDisableDescription =>
      'Деактивирай временно акаунта си. Можеш да го активираш отново по-късно, като влезеш пак.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Изтрий акаунта и личните си данни. Можеш да изтриеш и съобщенията си.';

  @override
  String get dangerZoneDeleteIntro =>
      'Акаунтът, профилът и личните ти данни се изтриват. Съобщенията, които не изтриеш, остават там, където си ги изпратил, без името или профила ти.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Изтрий и съобщенията ми';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Изтрива всяко съобщение, което си изпратил в DM, групови DM и общности, заедно с акаунта ти.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'За да запазиш копие на данните си, първо поискай експорт от $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Изтриване след 14 дни';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Можеш да отмениш, като влезеш в рамките на 14-те дни.';

  @override
  String get dangerZoneDeleteSchedule => 'Насрочване на изтриване';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Акаунтът ти се изтрива след периода на изчакване на тази инстанция. Ако влезеш преди това, изтриването се отменя.';

  @override
  String get dangerZoneDeleteNow => 'Изтриване сега';

  @override
  String get dangerZoneDeleteNowConfirmTitle =>
      'Да изтрием ли акаунта ти сега?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Акаунтът ти се изтрива веднага и не може да бъде възстановен.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Абонаментът ти за Plutonium се таксува от Apple. Изтриването на акаунта не го отменя, затова първо го откажи в App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Абонаментът ти за Plutonium се таксува от Google Play. Изтриването на акаунта не го отменя, затова първо го откажи в Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Деактивирането на акаунта ви ще ви отпише от всички сесии. Можете да активирате акаунта си отново по всяко време, като влезете отново.';

  @override
  String get dangerZoneDeleteTitle => 'Изтриване на акаунт';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Акаунтът не може да бъде изтрит';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Ти притежаваш тези общности. Изтрий всяка от тях или я предай на друг член, преди да изтриеш акаунта си.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Докосни общност, за да отвориш настройките ѝ. „Изтриване на общност“ е най-долу. За да я предадеш, отвори „Членове“, докосни член, докосни трите точки в профила му и избери „Прехвърляне на собствеността“.';

  @override
  String get claimAccountTitle => 'Заяви акаунта си';

  @override
  String get claimAccountDescription =>
      'Заяви акаунта си, като добавиш имейл и парола. Ще изпратим код за потвърждение на имейла ти, преди да завършиш.';

  @override
  String get claimAccountEmailLabel => 'Имейл';

  @override
  String get claimAccountPasswordLabel => 'Парола';

  @override
  String get claimAccountSendCode => 'Изпращане на код';

  @override
  String get claimAccountVerifyDescription =>
      'Въведи кода, който изпратихме на имейла ти, за да го потвърдиш. Паролата ти ще бъде зададена, след като кодът бъде потвърден.';

  @override
  String get claimAccountSuccess => 'Акаунтът е заявен успешно';

  @override
  String get genericError => 'Възникна грешка';

  @override
  String get networkErrorMessage => 'Нещо се обърка. Моля, опитайте отново.';

  @override
  String get invalidCode => 'Невалиден код';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count години',
      one: 'преди 1 година',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count месеца',
      one: 'преди 1 месец',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count дни',
      one: 'преди 1 ден',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count часа',
      one: 'преди 1 час',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count минути',
      one: 'преди 1 минута',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count седмици',
      one: 'преди 1 седмица',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count минути',
      one: 'след 1 минута',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count часа',
      one: 'след 1 час',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count дни',
      one: 'след 1 ден',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count седмици',
      one: 'след 1 седмица',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count месеца',
      one: 'след 1 месец',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count години',
      one: 'след 1 година',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'току-що';

  @override
  String get authorizedAppsTitle => 'Оторизирани приложения';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Тези приложения имат достъп до вашия акаунт в $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Няма оторизирани приложения';

  @override
  String get authorizedAppsEmptyDescription =>
      'Нямаш оторизирани приложения с достъп до акаунта ти.';

  @override
  String get authorizedAppsLoadError =>
      'Неуспешно зареждане на оторизирани приложения';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Упълномощен на $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Разрешения, предоставени';

  @override
  String get authorizedAppsRevoke => 'Отмени';

  @override
  String get authorizedAppsRevokeTitle => 'Отнемане на достъп до приложението';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Сигурни ли сте, че искате да отмените достъпа за $appName? Това приложение вече няма да има достъп до вашия акаунт.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Достъп до основната информация в профила ти (потребителско име, аватар и др.)';

  @override
  String get authorizedAppsScopeEmail => 'Преглед на имейл адреса ти';

  @override
  String get authorizedAppsScopeGuilds =>
      'Преглед на общностите, в които членуваш';

  @override
  String get authorizedAppsScopeConnections =>
      'Преглед на свързаните ти акаунти';

  @override
  String get authorizedAppsScopeBot =>
      'Добавяне на бот към общност с поисканите разрешения';

  @override
  String get authorizedAppsScopeAdmin =>
      'Достъп до административни крайни точки';

  @override
  String get applicationsTitle => 'Приложения';

  @override
  String get applicationsCreate => 'Създаване на приложение';

  @override
  String get applicationsCreateSubmit => 'Създаване';

  @override
  String get applicationsCreateClaimTooltip =>
      'Заяви акаунта си, за да създаваш приложения.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Прочети документацията ($domain)';
  }

  @override
  String get applicationsLoadError => 'Приложенията не могат да бъдат заредени';

  @override
  String get applicationsLoadErrorDescription =>
      'Провери връзката си и опитай отново.';

  @override
  String get applicationsEmptyTitle => 'Все още няма приложения';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Създай първото си приложение, за да започнеш с $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Създадено на $date';
  }

  @override
  String get applicationsName => 'Име на приложението';

  @override
  String get applicationsNameHint => 'Моето приложение';

  @override
  String get applicationsNameRequired => 'Името на приложението е задължително';

  @override
  String get applicationsBackToList => 'Назад към списъка';

  @override
  String get applicationsDetailLoadError =>
      'Приложението не можа да бъде заредено';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Опитай отново или се върни към списъка с приложения.';

  @override
  String get applicationsId => 'ID на приложението';

  @override
  String get applicationsCopyId => 'Копирай ID';

  @override
  String get applicationsSecretsTitle => 'Тайни и токени';

  @override
  String get applicationsSecretsDescription =>
      'Пази ги на сигурно място. Генерирането на нови ще прекъсне съществуващите интеграции.';

  @override
  String get applicationsClientSecret => 'Клиентска тайна';

  @override
  String get applicationsBotToken => 'Токен на бота';

  @override
  String get applicationsRegenerate => 'Генериране наново';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Да се генерира ли нова клиентска тайна?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Да се генерира ли нов токен за бота?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Генерирането на нова тайна ще направи текущата невалидна. Актуализирай всеки код, който използва старата стойност.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Генерирането на нов токен ще направи текущия невалиден. Актуализирай всеки код, който използва старата стойност.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Клиентската тайна е генерирана наново. Актуализирай всеки код, който използва старата тайна.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Токенът на бота е генериран наново. Актуализирай всеки код, който използва стария токен.';

  @override
  String get applicationsRegenerateFailed =>
      'Неуспешно повторно генериране на секретния ключ';

  @override
  String get applicationsInfoTitle => 'Информация за приложението';

  @override
  String get applicationsInfoDescription =>
      'Основни настройки и разрешени URI адреси за пренасочване.';

  @override
  String get applicationsPublicBot => 'Публичен бот';

  @override
  String get applicationsPublicBotDescription =>
      'Позволява на всеки да кани този бот в своите общности.';

  @override
  String get applicationsRequireCodeGrant =>
      'Изискване на предоставяне на OAuth2 код';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Изисква URI за пренасочване и код за оторизация при покана на този бот.';

  @override
  String get applicationsRedirectUris => 'URI адреси за пренасочване';

  @override
  String get applicationsAddRedirect => 'Добавяне на пренасочване';

  @override
  String get applicationsDeleteRedirect => 'Изтриване на URI за пренасочване';

  @override
  String get applicationsBotProfileTitle => 'Профил на бота';

  @override
  String get applicationsBotProfileDescription =>
      'Аватар, таг и подробен профил за твоя бот.';

  @override
  String get applicationsBotAvatar => 'Аватар на бота';

  @override
  String get applicationsUsernameRequired => 'Изисква се потребителско име';

  @override
  String get applicationsUsernameTooLong =>
      'Потребителското име трябва да е до 32 знака';

  @override
  String get applicationsUsernameInvalid =>
      'Потребителското име може да съдържа само букви, цифри и долни черти';

  @override
  String get applicationsBotUsername => 'Потребителско име на бота';

  @override
  String get applicationsDiscriminator => 'Дискриминатор';

  @override
  String get applicationsBotBio => 'Биография на бота';

  @override
  String get applicationsBotBioHint =>
      'Полезен бот, който прави невероятни неща!';

  @override
  String get applicationsNoBotBanner => 'Няма банер на бота';

  @override
  String get applicationsFriendlyBot => 'Приятелски бот';

  @override
  String get applicationsFriendlyBotDescription =>
      'Позволява на потребителите да изпращат на този бот покани за приятелство, които се одобряват ръчно.';

  @override
  String get applicationsManualFriendApproval =>
      'Изискване на ръчно одобрение за приятелство';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Поканите за приятелство към този бот изискват ръчно одобрение.';

  @override
  String get applicationsOauthBuilderTitle => 'Конструктор на OAuth2 URL';

  @override
  String get applicationsOauthBuilderDescription =>
      'Създайте URL адрес за оторизация с обхвати и разрешения.';

  @override
  String get applicationsScopes => 'Обхвати';

  @override
  String get applicationsRedirectUri => 'URI за пренасочване';

  @override
  String get applicationsSelectRedirectUri => 'Избери URI за пренасочване';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI за пренасочване е задължителен, защото този бот изисква предоставяне на OAuth2 код.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Изисква се URI за пренасочване, когато не се използва само обхватът на бота.';

  @override
  String get applicationsBotPermissions => 'Разрешения за бота';

  @override
  String get applicationsAuthorizeUrl => 'URL за оторизация';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Избери обхвати (и URI за пренасочване, ако е необходимо)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Копирай URL адреса за оторизация';

  @override
  String get applicationsCopiedUrl => 'URL адресът е копиран в клипборда';

  @override
  String get applicationsDangerTitle => 'Опасна зона';

  @override
  String get applicationsDangerSubtitle =>
      'Това действие не може да бъде отменено. Премахването на приложението изтрива и неговия бот.';

  @override
  String get applicationsDangerHelper =>
      'След изтриване приложението и идентификационните му данни се премахват за постоянно.';

  @override
  String get applicationsDelete => 'Изтриване на приложението';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Наистина ли искате да изтриете $name? Това действие не може да бъде отменено. Всички свързани данни, включително потребителят на бота, ще бъдат изтрити завинаги.';
  }

  @override
  String get applicationsDeleteFailed => 'Приложението не можа да бъде изтрито';

  @override
  String get applicationsUpdated => 'Приложението е актуализирано успешно';

  @override
  String get applicationsNoChanges => 'Няма промени за запазване';

  @override
  String get applicationsSearchBots => 'Приложения и ботове';

  @override
  String get applicationsSearchBotsDescription =>
      'Създаване и управление на приложения и ботове за акаунта ти';

  @override
  String get applicationsSearchInfoDescription =>
      'Редактиране на основни данни за приложението и URI адреси за пренасочване';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Редактиране на аватара, тага, биографията и банера на бота, както и поведението при покани за приятелство';

  @override
  String get applicationsSearchOauthDescription =>
      'Създаване на URL адрес за оторизация с обхвати, пренасочвания и разрешения за ботове';

  @override
  String get applicationsSearchSecretsDescription =>
      'Преглед и повторно генериране на клиентски тайни и токени на ботове';

  @override
  String get applicationsSearchBotsKeyword => 'Ботове';

  @override
  String get applicationsSearchDocumentation => 'Документация';

  @override
  String get blockedUsersTitle => 'Блокирани потребители';

  @override
  String get blockedUsersDescription =>
      'Блокираните потребители не могат да ти изпращат покани за приятелство или директни съобщения.';

  @override
  String get blockedUsersEmptyTitle => 'Няма блокирани потребители';

  @override
  String get blockedUsersEmptyDescription =>
      'Все още нямаш блокирани потребители.';

  @override
  String get blockedUsersLoadError =>
      'Неуспешно зареждане на блокирани потребители';

  @override
  String get blockedUsersUnblock => 'Отблокиране';

  @override
  String get blockedUsersUnblockTitle => 'Отблокиране на потребител';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username от блокираните потребители?';
  }

  @override
  String get blockedUsersCopyTag => 'Копирай потребителското име';

  @override
  String get blockedUsersCopyId => 'Копирай ID на потребителя';

  @override
  String get userProfileLoadError => 'Не успяхме да заредим профила';

  @override
  String get userProfileLoading => 'Зареждане на профил';

  @override
  String get userProfileRetry => 'Опитай отново';

  @override
  String get userProfileMessage => 'Изпрати съобщение';

  @override
  String get userProfileVoiceCall => 'Гласово повикване';

  @override
  String get userProfileVideoCall => 'Видеообаждане';

  @override
  String get userProfileEditProfile => 'Редактиране на профил';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Екип на $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Екип на общността на $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Партньор на $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Ловец на бъгове в $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Абонат на $premiumProductFullName от $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Визионер на $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Визионер от $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID на визионер #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Общи приятели ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Общи общности ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Общи приятели';

  @override
  String get userProfileMutualCommunitiesTitle => 'Общи общности';

  @override
  String get userProfileNoMutualFriends => 'Няма намерени общи приятели.';

  @override
  String get userProfileNoMutualCommunities => 'Няма намерени общи общности.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Прякор: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Отваряне на DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Блокирахте $username. Няма да можете да изпращате съобщения, освен ако не го отблокирате.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Отблокиране';

  @override
  String get userProfileOpenDm => 'Отваряне на DM';

  @override
  String get userProfileNoteTitle => 'Бележка';

  @override
  String get userProfileNoteVisibility => '(видимо само за теб)';

  @override
  String get userProfileNoteSave => 'Запазване';

  @override
  String get userProfileNoteDelete => 'Изтриване';

  @override
  String get userProfileMemberSince => 'Член от';

  @override
  String get userProfileAboutMe => 'За мен';

  @override
  String get userProfileRoles => 'Роли';

  @override
  String get memberRoleAdd => 'Добавяне на роля';

  @override
  String memberRoleRemove(String roleName) {
    return 'Премахване на роля $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Този потребител няма роли в тази общност.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Все още няма роли. Добави роли в $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Няма налични роли';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'В момента няма роли за назначаване в тази общност, но можете да създадете нова роля в $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Настройки на общността';

  @override
  String get guildSettingsRolesTab => 'Роли';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Местно време';

  @override
  String get profileLocalTimeSettingsTitle => 'Местно време в профила';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Задай часовата си зона веднъж, за да може $productName да поддържа разликата ти от UTC актуална при смяна на лятното часово време. Другите хора виждат само разликата ти от UTC, а не точния идентификатор на часовата ти зона.';
  }

  @override
  String get profileLocalTimeEditButton =>
      'Редактиране на местно време в профила';

  @override
  String get profileLocalTimeTimezoneLabel => 'Часова зона';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Избери часовата зона, която $productName използва, за да изчисли отместването ти от UTC за локалното време в профила.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Търсене на часови зони';

  @override
  String get profileLocalTimeNotSet => 'Не е зададено';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Другите потребители могат да виждат само текущото ти UTC отместване, когато избереш да споделяш локалното време в профила си. Те не виждат точния идентификатор на часовата ти зона, като например $timezoneIdentifierExample. $productName съхранява този идентификатор само за да може отместването автоматично да се актуализира при промяна на лятното часово време.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Всеки';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Позволява на всеки, който може да вижда пълния ти профил, да вижда местното ти време';

  @override
  String get profileLocalTimePrivacyFriends => 'Приятели';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Позволява на приятелите ти да виждат местното ти време';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Членове на общността';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Позволява на членовете на общностите, в които си, да виждат местното ти време';

  @override
  String get userProfileSameTimeAsYou => 'В същия часови пояс като теб';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration напред спрямо теб';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration назад спрямо теб';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '1 час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '1 минута',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '1 час',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Копирай потребителското име';

  @override
  String get userProfileCopyUserId => 'Копирай ID на потребителя';

  @override
  String get userProfileViewMainProfile => 'Преглед на основния профил';

  @override
  String get userProfileViewCommunityProfile =>
      'Преглед на профила в общността';

  @override
  String get userProfileBlockUser => 'Блокиране на потребител';

  @override
  String get userProfileUnblockUser => 'Отблокиране на потребител';

  @override
  String get userProfileRemoveFriend => 'Премахване от приятели';

  @override
  String get userProfileBlockConfirmTitle => 'Блокиране на потребител';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да блокирате $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Отблокиране на потребител';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username от черния списък?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Премахване от приятели';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username като приятел?';
  }

  @override
  String get userProfileFailedSaveNote => 'Неуспешно запазване на бележката';

  @override
  String get userProfileChangeNickname => 'Промяна на прякор';

  @override
  String get userProfileKick => 'Изгонване';

  @override
  String get userProfileBan => 'Забраняване';

  @override
  String get userProfileTimeout => 'Време за изчакване';

  @override
  String get userProfileRemoveTimeout => 'Премахване на времето за изчакване';

  @override
  String get userProfileTransferOwnership => 'Прехвърляне на собствеността';

  @override
  String get userProfileReportMessage => 'Докладване на съобщение';

  @override
  String get userProfileReportUserProfile => 'Докладване на профил';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Изгонване на $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да изгоните $username? Той/тя може да се присъедини отново с нова покана.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Премахване на забрана?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Премахването на забраната ще позволи на $username отново да изпраща съобщения, да реагира и да се присъединява към гласови канали.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Прехвърляне на собствеността?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Прехвърляне на собствеността на тази общност на $username? Това е необратимо и ще загубите всички права на собственик.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Забрани $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Продължителност на забраната';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Персонализирана продължителност (секунди)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Всяка стойност от $min до $max секунди';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Изтриване на историята на съобщенията';

  @override
  String get userProfileBanDeleteNone => 'Не изтривай нищо';

  @override
  String get userProfileBanDelete24h => 'Последните 24 часа';

  @override
  String get userProfileBanDelete7d => 'Последните 7 дни';

  @override
  String get userProfileBanReasonLabel => 'Причина (по избор)';

  @override
  String get userProfileBanReasonHint => 'Въведи причина за забраната';

  @override
  String get userProfileBanSubmit => 'Забрани член';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Временно блокиране на $username';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Продължителност на времето за изчакване';

  @override
  String get userProfileTimeoutSubmit => 'Временно отстраняване на член';

  @override
  String get userProfileNicknameLabel => 'Прякор';

  @override
  String get userProfileNicknameHint => 'Въведете прякор';

  @override
  String get userProfileNicknameSave => 'Запазване';

  @override
  String userProfileKickSuccess(String username) {
    return 'Изритаxме $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Забранен $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Забраних достъпа на $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Премахнах времето за изчакване за $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Прякорът е актуализиран';

  @override
  String get userProfileTransferSuccess => 'Собствеността е прехвърлена';

  @override
  String get durationPermanent => 'Постоянно';

  @override
  String get duration60Seconds => '60 секунди';

  @override
  String get duration5Minutes => '5 минути';

  @override
  String get duration10Minutes => '10 минути';

  @override
  String get duration1Hour => '1 час';

  @override
  String get duration12Hours => '12 часа';

  @override
  String get duration1Day => '1 ден';

  @override
  String get duration3Days => '3 дни';

  @override
  String get duration5Days => '5 дни';

  @override
  String get duration1Week => '1 седмица';

  @override
  String get duration2Weeks => '2 седмици';

  @override
  String get duration1Month => '1 месец';

  @override
  String get durationCustom => 'По избор…';

  @override
  String typingIndicatorOne(String name) {
    return '$name пише...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 и $name2 пишат...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 и $name3 пишат...';
  }

  @override
  String get typingIndicatorMultiple => 'Няколко души пишат...';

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
  String get typingIndicatorHandful => 'Няколко души пишат...';

  @override
  String get typingIndicatorSymphony => 'Някой пише...';

  @override
  String get typingIndicatorFiesta => 'Тук е пълна фиеста от писане';

  @override
  String get typingIndicatorApocalypse => 'Леле, настава апокалипсис от писане';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Радваме се, че си тук, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Добре дошли, $username! Чувствай се като у дома си.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Здравей, $username! Радваме се, че си тук.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Здравей, $username! Включи се, когато ти е удобно.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Здравей, $username, радваме се да те видим тук!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Здравей, $username! Надяваме се да ти хареса тук.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Здравей, $username! Радваме се, че си при нас.';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Радваме се, че се присъедини, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Заповядай, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Добре дошли, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Добре дошли, $username! Радваме се, че си тук.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Добре дошли, $username! Надяваме се да ти хареса тук.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Добре дошли, $username! Следващият ти разговор започва тук.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Добре дошли, $username. Радваме се, че си при нас.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Приятно ни е да те видим, $username! Заповядай.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Вече си тук, $username! Радваме се, че си с нас.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Пристигна, $username! Да започваме.';
  }

  @override
  String get relativeTimeShortNow => 'сега';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин.',
      one: '1 мин.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч.',
      one: '1 ч.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countд',
      one: '1д',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мес.',
      one: '1 мес.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count г.',
      one: '1 г.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Моите устройства';

  @override
  String get linkedDevicesDescription =>
      'Вижте всички устройства, които в момента са влезли в профила ви. Отменете всички сесии, които не разпознавате.';

  @override
  String get linkedDevicesCurrentDevice => 'Текущо устройство';

  @override
  String get linkedDevicesOtherDevices => 'Други устройства';

  @override
  String get linkedDevicesEnterSelection => 'Влез в режим на избор';

  @override
  String get linkedDevicesExitSelection => 'Изход от режим на избор';

  @override
  String get linkedDevicesSelectAll => 'Избери всичко';

  @override
  String get linkedDevicesClearSelection => 'Изчистване на избора';

  @override
  String get linkedDevicesRevokeTooltip =>
      'Отнемане на достъпа на устройството';

  @override
  String get linkedDevicesSignOutAll => 'Излизане от всички други устройства';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изход от $count устройства',
      one: 'Изход от 1 устройство',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изход от $count устройства',
      one: 'Изход от 1 устройство',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Излизане от всички други устройства';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Това ще излезе от избраните устройства от профила ви. Ще трябва да влезете отново на тези устройства.',
      one:
          'Това ще излезе от избраното устройство от профила ви. Ще трябва да влезете отново на това устройство.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Това ще изтрие данните за вход от избраните устройства. Ще трябва да влезете отново на тези устройства.';

  @override
  String get linkedDevicesSignOutConfirm => 'Продължи';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Ще трябва да влезете отново на всички излезли устройства';

  @override
  String get linkedDevicesLoadErrorTitle => 'Мрежова грешка';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Имаме проблем с връзката към пространствено-времевия континуум. Моля, проверете връзката си и опитайте отново.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Устройствата са отнети',
      one: 'Устройството е отнето',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Не успяхме да излезем. Опитайте отново.';

  @override
  String get linkedDevicesUnknownOs => 'Неизвестна ОС';

  @override
  String get linkedDevicesUnknownPlatform => 'Неизвестна платформа';

  @override
  String get linkedDevicesViewDetails => 'Преглед на подробности';

  @override
  String get linkedDevicesDetailsTitle => 'Подробности за устройството';

  @override
  String get linkedDevicesDetailsDevice => 'Устройство';

  @override
  String get linkedDevicesDetailsClient => 'Клиент';

  @override
  String get linkedDevicesDetailsLocation => 'Местоположение';

  @override
  String get linkedDevicesDetailsIp => 'IP адрес';

  @override
  String get linkedDevicesDetailsLastUsed => 'Последно използван';

  @override
  String get linkedDevicesCurrentSession => 'Текуща сесия';

  @override
  String get linkedDevicesUnknown => 'Неизвестен';

  @override
  String get slowmodeStatusEnabled => 'Бавният режим е включен';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Бавният режим е активен ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Бавният режим е зададен на $durationLabel, но за теб не важи.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Бавният режим е зададен на $durationLabel. Изчакай, преди да изпратиш друго съобщение.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Бавният режим е зададен на $durationLabel за този канал.';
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
      'Не можеш да изпращаш съобщения в този канал.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Системни съобщения от екипа на $productName. Тук не можеш да отговаряш.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Изпращането на съобщения е временно спряно в тази общност.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Наложено ти е време за изчакване. Съобщенията, реакциите и гласовият чат са на пауза, докато то изтече.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Трябва да заявиш акаунта си, за да изпращаш съобщения в тази общност.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Трябва да потвърдиш имейла си, за да изпращаш съобщения в тази общност.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Акаунтът ти е твърде нов, за да изпращаш съобщения в тази общност.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Не си член на тази общност достатъчно дълго, за да изпращаш съобщения.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Потвърди имейла';

  @override
  String get accountLimitedNotice =>
      'Изпращането на съобщения от акаунта ти е на пауза. Погледни имейла си: остава само една бърза стъпка, за да продължиш.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS-ът ми не пристигна';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Пиши на $supportEmail и човек от екипа ще провери акаунта ти. Можеш и да отговориш на имейла, който ти изпратихме.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Държавата, в която се намираш';

  @override
  String get messagingPausedHelpCopyDetails => 'Копирай данните';

  @override
  String get messagingPausedHelpEmailSupport => 'Пиши на поддръжката';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID на акаунта: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Потребителско име: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Акаунтът е създаден: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Държава: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Тези файлове са твърде големи, за да бъдат изпратени заедно';

  @override
  String get chatAttachmentDropToUpload => 'Пуснете файлове за качване';

  @override
  String get chatAttachmentDropToSend =>
      'Пусни файловете, за да ги изпратиш сега';

  @override
  String get voiceMessageTitle => 'Гласово съобщение';

  @override
  String get voiceMessageHoldHint =>
      'Задръжте, за да запишете. Плъзнете към кошчето, за да изтриете, плъзнете нагоре, за да заключите, или пуснете, за да изпратите.';

  @override
  String get voiceMessageDiscard => 'Отхвърляне на гласовото съобщение';

  @override
  String get voiceMessageSend => 'Изпращане на гласово съобщение';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Не може да се започне запис. Разреши достъпа до микрофона.';

  @override
  String get voiceMessageMicInUse =>
      'Напуснете гласовото повикване, за да запишете гласово съобщение.';

  @override
  String get voiceMessageRecordingFailed =>
      'Записът не бе успешен. Опитай отново.';

  @override
  String get voiceMessageSendFailed =>
      'Гласовото съобщение не може да бъде изпратено. Опитай отново.';

  @override
  String get voiceMessagePlay => 'Пусни';

  @override
  String get voiceMessagePause => 'Пауза';

  @override
  String get voiceMessageSeekForward => 'Пренавий напред';

  @override
  String get voiceMessageSeekBackward => 'Пренавиване назад';

  @override
  String get chatAttachmentEditTitle => 'Редактиране на прикачен файл';

  @override
  String get chatAttachmentFilenameLabel => 'Име на файла';

  @override
  String get chatAttachmentDescriptionLabel => 'Описание';

  @override
  String get chatAttachmentDescriptionHint =>
      'Незадължителен алтернативен текст';

  @override
  String get chatAttachmentSpoilerLabel => 'Маркирай като спойлер';

  @override
  String get chatAttachmentRemove => 'Премахване на прикачен файл';

  @override
  String get chatAttachmentDownload => 'Изтегляне';

  @override
  String get chatAttachmentDownloadedToast => 'Запазено в снимки';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Не успях да изтегля прикачения файл';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName се нуждае от достъп до библиотеката ти със снимки, за да запази този прикачен файл.';
  }

  @override
  String get chatAttachmentExpiredTooltip =>
      'Срокът на прикачения файл е изтекъл';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгъни ($count реда)',
      one: 'Разгъни ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скрий ($count реда)',
      one: 'Скрий ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгъни ($count реда)',
      one: 'Разгъни ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Свий ($count реда)',
      one: 'Свий ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (остават $count реда)',
      one: '... (остава $count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (остават $count реда)',
      one: '... (остава $count ред)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Преглед на целия файл';

  @override
  String get chatTextualPreviewChangeLanguage => 'Смяна на езика';

  @override
  String get chatTextualPreviewSearchLanguage => 'Търсене на език…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Синтактично оцветяване';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Няма намерени резултати';

  @override
  String get chatTextualPreviewMoreOptions => 'Още опции';

  @override
  String get chatTextualPreviewWrapText => 'Пренасяне на текст';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Файлът е твърде голям за вграден преглед (лимит $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Прегледът не може да бъде зареден.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Обикновен текст';

  @override
  String get chatTextualPreviewCopy => 'Копирай';

  @override
  String get chatAttachmentSourceGallery => 'Галерия';

  @override
  String get chatAttachmentSourceCamera => 'Камера';

  @override
  String get chatAttachmentSourceBrowse => 'Преглед на файлове';

  @override
  String get chatAttachmentSpoiler => 'Спойлер';

  @override
  String get chatMediaSpoilerOverlayLabel => 'СПОЙЛЕР';

  @override
  String get chatMediaSpoilerRevealLabel => 'Покажи спойлера';

  @override
  String get matureMediaRevealButton => 'Покажи';

  @override
  String get matureMediaRevealLabel => 'Покажи чувствителната медия';

  @override
  String get matureMediaAppLockedLabel =>
      'Чувствителната медия е скрита на iPhone и iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Чувствителната медия е скрита за акаунта ти.';

  @override
  String get matureContentTitle => 'Съдържание за възрастни';

  @override
  String get matureCommunityTitle => 'Общност за възрастни';

  @override
  String get matureCategoryTitle => 'Категория за възрастни';

  @override
  String get matureChannelTitle => 'Канал за възрастни';

  @override
  String get communityContentWarningTitle =>
      'Предупреждение за съдържание в общността';

  @override
  String get categoryContentWarningTitle =>
      'Предупреждение за съдържанието на категорията';

  @override
  String get channelContentWarningTitle =>
      'Предупреждение за съдържанието на канала';

  @override
  String get defaultContentWarningBody => 'Тук има чувствително съдържание.';

  @override
  String get matureCommunityBody =>
      'Тази общност е маркирана за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureCategoryBody =>
      'Тази категория е маркирана за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureChannelBody =>
      'Този канал е маркиран за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureVoiceChannelBody =>
      'Този гласов канал е маркиран за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureLinkChannelBody =>
      'Този канал с линкове е маркиран за съдържание за възрастни и може да отваря материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureCommunityUnavailableBody =>
      'Тази общност за възрастни не е достъпна за акаунта ти.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Тази категория за възрастни не е достъпна за акаунта ти.';

  @override
  String get matureChannelUnavailableBody =>
      'Този канал за възрастни не е достъпен за акаунта ти.';

  @override
  String get matureContentAppLockedBody =>
      'Съдържанието 18+ е изключено на iPhone и iPad. За да виждаш тук общности и канали, маркирани с 18+, отвори Fluxer в уеб версията или в настолното приложение, отиди в „Поверителност“ в настройките си и включи „Разрешаване на съдържание 18+ на iPhone и iPad“.';

  @override
  String get matureMessageHiddenPreview => 'Съобщение в канал 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer не е достъпен за този акаунт';

  @override
  String get ageRangeUnderMinimumBody =>
      'Възрастовият диапазон, споделен от твоя Apple Account, е под 13 години. Fluxer е само за хора на 13 и повече години.';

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
  String get matureContentProceedButton => 'Продължи';

  @override
  String get matureContentUnderstandButton => 'Разбрах';

  @override
  String get matureContentOpenLinkButton => 'Отваряне на линка';

  @override
  String get sensitiveContentFriendDmLabel => 'Директни съобщения от приятели';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Директни съобщения от други потребители';

  @override
  String get sensitiveContentGuildLabel => 'Съобщения в канали на общности';

  @override
  String get sensitiveContentFilterShow => 'Показване';

  @override
  String get sensitiveContentFilterBlur => 'Размазване';

  @override
  String get sensitiveContentFilterBlock => 'Блокиране';

  @override
  String get sensitiveContentResetButton => 'Нулиране';

  @override
  String get sensitiveContentSaveButton => 'Запазване';

  @override
  String get sensitiveContentAppLockedHint =>
      'За да избереш „Показване“ тук, отвори Fluxer в уеб версията или в настолното приложение, отиди в „Поверителност“ в настройките си и включи „Разрешаване на съдържание 18+ на iPhone и iPad“.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      one: '1 файл',
    );
    return 'Качване на $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Изтича на $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Изтича между $start и $end';
  }

  @override
  String get connectionsTitle => 'Връзки';

  @override
  String connectionsDescription(String productName) {
    return 'Свържете външни акаунти и домейни към вашия профил в $productName. Потвърдените връзки ще бъдат показани в профила ви, за да ги виждат другите.';
  }

  @override
  String get connectionsEmptyTitle => 'Все още няма връзки';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Свържете своя Bluesky акаунт или потвърдете собствеността на домейн, за да ги покажете в профила си.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Потвърдете собствеността на домейна, за да го покажете в профила си.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Домейн';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Добавяне на връзка към Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Добавяне на връзка с домейн';

  @override
  String get connectionEdit => 'Редактиране';

  @override
  String get connectionRemove => 'Премахване';

  @override
  String get connectionVerifiedLabel => 'Тази връзка е потвърдена.';

  @override
  String get connectionUnverifiedLabel => 'Тази връзка не е потвърдена.';

  @override
  String get connectionAddTitle => 'Добавяне на връзка';

  @override
  String get connectionTypeLabel => 'Тип връзка';

  @override
  String get connectionHandleLabel => 'Потребителско име';

  @override
  String get connectionDomainLabel => 'Домейн';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Вече имаш тази връзка.';

  @override
  String get connectionConnectBluesky => 'Свързване с Bluesky';

  @override
  String get connectionContinue => 'Продължи';

  @override
  String get connectionVerifyTitle => 'Потвърждаване на връзка';

  @override
  String get connectionVerifyInstructions =>
      'Използвайте записа по-долу, за да докажете собствеността върху домейна.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT запис';

  @override
  String get connectionDnsHostLabel => 'Хост';

  @override
  String get connectionDnsValueLabel => 'Стойност';

  @override
  String get connectionCopyHost => 'Копирай хоста';

  @override
  String get connectionCopyValue => 'Копирай стойността';

  @override
  String get connectionCopied => 'Копирано!';

  @override
  String get connectionTokenFileTitle => 'Предоставяне на файла с токена';

  @override
  String get connectionTokenFileDescription =>
      'Изтеглете **fluxer-verification** и го поставете във вашата папка **.well-known**, за да можем да потвърдим домейна.';

  @override
  String get connectionTokenFileDownload => 'Изтегляне на fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Файлът съдържа токена за проверка, който ще извлечем от **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle =>
      'Запазване на fluxer-verification';

  @override
  String get connectionVerifyButton => 'Потвърди';

  @override
  String get connectionBack => 'Назад';

  @override
  String get connectionEditTitle => 'Редактиране на връзка';

  @override
  String get connectionEditDescription =>
      'Избери кой да вижда тази връзка в профила ти.';

  @override
  String get connectionVisibilityEveryone => 'Всеки';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Позволява на всеки да вижда тази връзка в профила ти';

  @override
  String get connectionVisibilityFriends => 'Приятели';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Позволява на приятелите ти да виждат тази връзка';

  @override
  String get connectionVisibilityCommunityMembers => 'Членове на общността';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Позволява на членовете на общностите, в които си, да виждат тази връзка';

  @override
  String get connectionRemoveTitle => 'Премахване на връзка';

  @override
  String get connectionRemoveDescription =>
      'Сигурни ли сте, че искате да премахнете тази връзка? Тази операция не може да бъде отменена.';

  @override
  String get connectionRemoveConfirm => 'Премахване';

  @override
  String get connectionsLoadError => 'Неуспешно зареждане на връзките';

  @override
  String get connectionsReorderError => 'Неуспешно обновяване на реда';

  @override
  String get connectionInitiateFailed =>
      'Не успях да стартирам проверката. Опитайте отново.';

  @override
  String get connectionVerifyFailed =>
      'Не успяхме да потвърдим. Проверете DNS записа си и опитайте отново.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Не успяхме да стартираме оторизацията за Bluesky.';

  @override
  String get connectionUpdateFailed => 'Не успях да обновя връзката';

  @override
  String get connectionRemoveFailed => 'Не успях да премахна връзката';

  @override
  String get connectionTokenSavedToast => 'Fluxer-верификацията е запазена';

  @override
  String get connectionTokenSaveFailedToast => 'Не успях да запазя файла';

  @override
  String get connectionEnterHandle => 'Въведете Bluesky потребителско име.';

  @override
  String get connectionEnterDomain => 'Въведете домейн.';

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
  String get lookAndFeelThemeSectionTitle => 'Тема';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Изберете между системен, тъмен, въглищен или светъл изглед.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Висок динамичен обхват';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Управлявай как се показват HDR изображенията на монитори с поддръжка на HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Пълен динамичен обхват';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Показване на HDR изображения с пълна яркост и цветови диапазон.';

  @override
  String get lookAndFeelHdrStandardName => 'Стандартен обхват';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Преобразуване на HDR изображения в стандартен диапазон, намалявайки пиковата яркост.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Режим на дисплея с висок динамичен обхват';

  @override
  String get lookAndFeelThemeDark => 'Тъмна тема';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Тъмна (наследена) тема';

  @override
  String get lookAndFeelThemeCoal => 'Въгленова тема';

  @override
  String get lookAndFeelThemeLight => 'Светла тема';

  @override
  String get lookAndFeelThemeSystem => 'Системна тема';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Синхронизиране на темата между устройствата';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Когато е включено, промените в темата ще се синхронизират с всички ваши устройства. Когато е изключено, това устройство ще използва собствената си настройка за тема.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Системната тема автоматично деактивира синхронизацията, за да следи предпочитанията на вашата система на това устройство.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Не успяхме да синхронизираме темата с вашия акаунт. Моля, опитайте отново.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Цветове на темата';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Персонализирай отделните цветове на темата за това устройство.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Редактиране: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Синхронизиране с Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Използване на цветовете от Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Когато е включено, промените в цветовете от Theme Studio на компютъра се прилагат и на това устройство. Когато е изключено, това устройство запазва собствените си цветове.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Изпращане на промените в цветовете към Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Когато е включено, цветовете, които промениш тук, се синхронизират с Theme Studio на другите ти устройства. Когато е изключено, Theme Studio на компютъра запазва собствените си цветове.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Промените в цветовете от Theme Studio на компютъра няма да се прилагат на това устройство.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Основни цветове';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ако имаш зададен тапет на чата, няма да виждаш този цвят.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Нулиране на всички цветове за $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Нулиране на цветовете на темата?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Това премахва персонализираните ти цветове за $mode на това устройство.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Марка и бутони';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Чат и съобщения';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Странични ленти и навигация';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Текст';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Заглавни ленти';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Състояние';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Вграждания и споменавания';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Акценти и предупреждения';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Повърхности и контроли';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Мащабиране на шрифта в чата';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Настрой размера на шрифта в чата.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Размер на шрифта в чата';

  @override
  String get lookAndFeelAppZoomTitle => 'Мащаб на приложението';

  @override
  String get lookAndFeelAppZoomDescription => 'Настрой мащаба на приложението.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Тапет на чата';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Изберете фон за чата. Той ще остане на това устройство.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Тази настройка остава на това устройство';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Тапетът за чат е запазен само на това устройство и не се синхронизира с други устройства.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'По подразбиране';

  @override
  String get lookAndFeelChatWallpaperCustomLabel =>
      'Персонализирано изображение';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Звездно поле';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Цвят $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Градиент $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Затъмняване на тапета';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Не можехме да зададем това изображение като тапет.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Съобщения';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Избери как да се показват съобщенията в чат каналите.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Разстояние между групи съобщения';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Режим на показване на съобщенията';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Удобен';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Просторно оформление с ясно визуално разделение между съобщенията.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Сбит';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Максимизира видимите съобщения с минимално разстояние.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Скрий аватарите на потребителите';

  @override
  String get lookAndFeelInterfaceTitle => 'Интерфейс';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Персонализиране на елементи и поведение на интерфейса.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Индикатори за писане в списъка с канали';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Изберете как да се показват индикаторите за писане в списъка с канали, когато някой пише в канал.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Индикатор за писане + аватари';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Показване на индикатор за писане с аватари на потребители в списъка с канали';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Само индикатор за писане';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Показване само на индикатора за писане без аватари';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Скрито';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Без индикатори за писане в списъка с канали';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Показване на писане в избрания канал';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Когато е изключено (по подразбиране), индикаторите за писане няма да се показват в канала, който в момента преглеждате.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'общи';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Подсказки за клавиатурата';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Контролирайте дали подсказките за клавишни комбинации се показват в подсказки.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Скрий подсказките за клавиатурата в подсказките';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Когато е включено, значките за преки пътища се скриват в изскачащи подсказки.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Лента на сървъра';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Настройте как страничната лента на сървъра показва директни съобщения.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count общности временно не са достъпни поради неизправност на флукс кондензатора.',
      one:
          '1 общност временно не е достъпна поради неизправност на флукс кондензатора.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Общността е временно недостъпна';

  @override
  String get guildUnavailableDescription =>
      'Нещо се обърка. Работим по въпроса.';

  @override
  String get guildNotFoundTitle => 'Това не е общността, която търсиш.';

  @override
  String get guildNotFoundDescription =>
      'Общността, която търсиш, може да е изтрита или да нямаш достъп до нея.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Общността $communityName в момента е достъпна само за служители на $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'временно недостъпно';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Свий лични съобщения във папка';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Когато е активирано, непрочетените лични съобщения в страничната лента на сървъра се свиват в папка върху бутона $productName. Кликнете върху бутона $productName, докато сте на страницата за лични съобщения, за да разширите или свиете папката.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Отваряне на общностите в последния канал';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Докосването на общност те отвежда директно в последния канал, който си разглеждал там. Плъзни надясно, за да видиш списъка ѝ с канали.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Списък с канали';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Управлявай как се държи индикаторът за непрочетени при заглушените канали в списъците с канали.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Показване на индикатор за непрочетени съобщения в заглушени канали';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Когато е включено, заглушените канали показват бледо индикатор за непрочетени съобщения отляво. Споменаванията все още се показват независимо от тази настройка.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Активни сега';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Контролирайте как се показва \"Активен сега\" в приложението.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Показване на „Активни сега“ на началния екран';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Показвай „Активни сега“ на началния екран, за да виждаш приятелите, активни в гласови канали. Ще виждаш предварителен преглед, контекста на канала, кой вече е там и бърз начин да се присъединиш.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Контролирайте видимостта на любимите елементи в цялото приложение.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Когато е включено, можете да добавяте канали към любими и те ще се показват в секцията „Любими“. Когато е изключено, всички елементи на потребителския интерфейс, свързани с любими (бутони, елементи от менюто), ще бъдат скрити. Вашите съществуващи любими ще бъдат запазени.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Запазвайте каналите със звездичка от заглавката на чата, за да ги държите тук.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Твоето лично пространство за бърз достъп до каналите, DM и групите, които харесваш. Натисни звездата на който и да е канал, за да го добавиш тук.';

  @override
  String get favoritesWelcomeTip => 'Не е за теб? Изключи го по всяко време.';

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
  String get favoritesCreateCategory => 'Създаване на категория';

  @override
  String get favoritesCategoryNameLabel => 'Име на категорията';

  @override
  String get favoritesHideMutedChannels => 'Скрий заглушените канали';

  @override
  String get favoritesShowMutedChannels => 'Показване на заглушени канали';

  @override
  String get favoritesSetNickname => 'Задай прякор';

  @override
  String get favoritesNicknameLabel => 'Прякор';

  @override
  String get favoritesSaveNickname => 'Запази прякор';

  @override
  String get favoritesMoveToCategory => 'Премести в категория';

  @override
  String get favoritesUncategorized => 'Без категория';

  @override
  String get favoritesOtherCategory => 'Друго';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Това ще скрие всички елементи на потребителския интерфейс, свързани с любими, включително бутони и елементи от менюто. Вашите съществуващи любими ще бъдат запазени и могат да бъдат активирани отново по всяко време от Настройки > Разширени > Външен вид.';

  @override
  String get favoritesDirectMessageSubtitle => 'Директно съобщение';

  @override
  String get messagesMediaDisplayGroupTitle => 'Показване';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Контролирайте как се показват съобщения, медии и друго съдържание.';

  @override
  String get messagesMediaMediaGroupTitle => 'Медия';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Персонализирайте предпочитанията за размер на медиите и бутоните.';

  @override
  String get messagesMediaInputGroupTitle => 'Въвеждане';

  @override
  String get messagesMediaInputGroupDescription =>
      'Персонализирайте настройките за въвеждане на съобщения.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Странична лента';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Настройте как се показва страничната лента на общността.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Скрий заглушените канали по подразбиране';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Автоматично скриване на заглушените канали в страничната лента, когато се присъединявате към нови общности';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Да се скриват ли заглушените канали по подразбиране?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Новите общности, към които се присъединяваш, автоматично ще имат скрити заглушени канали. Искаш ли да приложиш тази настройка и към всичките си съществуващи общности?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Да се спре ли скриването на заглушени канали по подразбиране?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Новите общности, към които се присъединяваш, вече няма да имат автоматично скрити заглушени канали. Искаш ли да показваш заглушените канали и във всичките си съществуващи общности?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Приложи към всички общности';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Показване във всички общности';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Само нови общности';

  @override
  String get messagesMediaDisplaySectionTitle => 'Показване на медия';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Контролирайте как се показват изображения, видеоклипове и други медии. Всички медии се преоразмеряват и конвертират. Изключително големи файлове, които не могат да бъдат компресирани в визуализация, няма да бъдат вградени, независимо от тези настройки.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Когато се публикуват като връзки към чат';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Когато е качено директно във $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Визуализация на линкове';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Контролирайте как се показват визуализациите на уеб връзките в чата';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Показване на вградени елементи и визуализация на линкове към уебсайтове';

  @override
  String get messagesMediaReactionsSectionTitle => 'Реакции';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Настройте реакции с емоджи към съобщенията';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Показване на реакции с емоджита върху съобщенията';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Съдържание със спойлер';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Контролирайте как се показват скрити съобщения';

  @override
  String get messagesMediaSpoilersRadioLabel =>
      'Покажи съдържанието на спойлера';

  @override
  String get messagesMediaSpoilersOnClickName => 'При щракване';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Показване на съдържанието със спойлери при щракване';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'В канали, които модерирам';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Винаги показвай съдържание със спойлер в канали, където имаш разрешението „Управление на съобщения“.';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Винаги';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Винаги показвай съдържанието със спойлери';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Предпочитания за размер на медията';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Персонализирайте максималния размер за показване на вградени и прикачени медийни файлове. По-малките размери заемат по-малко място на екрана, докато по-големите показват повече детайли.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Медия от връзки (вградени)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Качени прикачени файлове';

  @override
  String get messagesMediaSizeCompactName => 'Компактен (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'По-малък размер на медията';

  @override
  String get messagesMediaSizeComfortableName => 'Удобен (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'По-голям размер на медиите с повече детайли';

  @override
  String get messagesMediaGifsSectionTitle => 'Поведение на GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Контролирайте как GIF файловете се вмъкват в чата';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Автоматично изпращане на GIF файлове при избиране';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Качване от камерата';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Изберете дали снимките и видеоклиповете, направени с камерата в приложението, да се запазват на вашето устройство';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Запазване на устройството';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Автоматично довършване на изрази (автоматично довършване с двоеточие)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Контролирайте какво се появява в автоматичното довършване на изрази, когато пишете двоеточие. Персонализирайте кои предложения се показват, за да отговарят на вашите предпочитания.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Показване на стандартни емоджита в автоматичното довършване на изрази';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Показване на персонализирани емоджита в автоматичното довършване на изрази';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Показване на стикери в автоматичното довършване на изрази';

  @override
  String get accessibilitySaturationTitle => 'Наситеност';

  @override
  String get accessibilityVisualGroupTitle => 'Визуални настройки';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Винаги подчертавай линковете';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Показване на алтернативен текст на изображенията';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Показване на алтернативен текст под изображенията, когато е наличен.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Приглушаване на зачеркнатия текст';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Визуализации на съобщения в DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Режим на визуализация на съобщения в DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Всички съобщения';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Показване на визуализации на съобщения за всички разговори в DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Само непрочетени DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Показване на визуализации само за DM с непрочетени съобщения';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Няма';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Без визуализация на съобщенията в списъка с DM';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Екранен четец';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Контролирайте как $productName работи с екранни четци.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Обявяване на нови съобщения';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Позволява на екранните четци да обявяват нови съобщения, когато пристигат в отворения канал. Звуците за известия не се променят.';

  @override
  String get accessibilityTtsGroupTitle => 'Текст към говор';

  @override
  String get accessibilityTtsGroupDescription =>
      'Избери скорост за четене на текста.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Скорост на възпроизвеждане на говор';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Пусни примерен звук';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Спри примерния звук';

  @override
  String get accessibilityPreviewButtonLabel => 'Бутон за преглед';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Така изглеждат линковете: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Предварителен потребител';

  @override
  String get accessibilityKeyboardGroupTitle => 'Клавиатура';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Показване на рамка за фокус върху текстовото поле за чат';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Клавишът Esc изключва режим „Клавиатура“';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Показване на клавишните комбинации в контекстните менюта';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Потвърждаване преди започване на разговори';

  @override
  String get accessibilityAnimationGroupTitle => 'Анимация';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Намаленото движение е включено, така че анимациите на съдържанието са поставени на пауза по подразбиране. Все още можете да включите всяка от тях, за да продължи да се възпроизвежда.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Пускане на анимирани емоджита';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Автоматично възпроизвеждане на GIF файлове';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Автоматично възпроизвеждане на GIF файлове, когато $productName е на фокус';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Възпроизвежда се въпреки намаленото движение.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Поставено на пауза заради намаленото движение. Включи, за да продължат да се възпроизвеждат анимираните емоджита.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Поставено на пауза заради намаленото движение. Включи, за да продължат да се възпроизвеждат GIF файловете.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Анимации на стикери';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Предпочитания за анимация на стикери';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Винаги анимирай';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Стикерите винаги ще се анимират';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Анимирай при взаимодействие';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Стикерите ще се анимират, когато ги натиснеш';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Стикерите ще се анимират, когато ги посочиш или взаимодействаш с тях';

  @override
  String get accessibilityStickerNeverAnimateName => 'Никога не анимирай';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Стикерите никога няма да се анимират';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Винаги се анимират въпреки намаленото движение.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Намаленото движение ограничава стикерите да анимират при взаимодействие. Изберете „винаги анимиране“, за да отмените.';

  @override
  String get accessibilityMotionGroupTitle => 'Движение';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Синхронизиране на намаленото движение със системата';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Използвай системната настройка за намалено движение на това устройство или я персонализирай по-долу.';

  @override
  String get accessibilityReducedMotionOverrideLabel =>
      'Намаляване на движението';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Деактивиране на анимациите и преходите. В момента се контролира от системната ти настройка.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Деактивиране на анимациите и преходите в цялото приложение.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Анимираните емоджита, GIF файловете и стикерите остават под твой контрол в раздела „Анимация“.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Започване на обаждане?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Сигурни ли сте, че искате да започнете това обаждане?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel =>
      'Започване на разговор';

  @override
  String get accessibilityTtsSampleDescription =>
      'Чуйте примерния ред, изговорен с избраната от вас скорост.';

  @override
  String get accessibilityTtsSampleText =>
      'Док, аз съм от бъдещето. Дойдох тук с машина на времето, която ти изобрети. Сега ми трябва помощта ти, за да се върна в 1985 г.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Синтезът на реч е недостъпен на това устройство.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Възпроизвеждането на говор е неуспешно. Опитай отново или провери дали аудиоизходът работи.';

  @override
  String get ttsSubstitutionUnknownUser => 'неизвестен потребител';

  @override
  String get ttsSubstitutionUnknownRole => 'неизвестна роля';

  @override
  String get ttsSubstitutionUnknownChannel => 'неизвестен канал';

  @override
  String get ttsSubstitutionCodeBlock => 'кодов блок';

  @override
  String get ttsSubstitutionSpoiler => 'спойлер';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'емоджи $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'наклонена черта $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName каза: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'В отговор на $replyAuthorName, $authorName каза: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'изпрати стикер';

  @override
  String get ttsSentAttachment => 'изпрати прикачен файл';

  @override
  String ttsSentAttachments(int count) {
    return 'изпратени $count прикачени файла';
  }

  @override
  String get ttsSentEmbed => 'изпрати вградено съдържание';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author изпрати $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Изпрати прикачен файл';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username закачи съобщение в този канал.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username добави $userName в групата.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username добави някого в групата.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username напусна групата.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username премахна $userName от групата.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username премахна някого от групата.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username промени името на канала на $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username промени името на канала.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username смени иконата на канала.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username започна разговор.';
  }

  @override
  String get systemCallJoinTheCall => 'Присъединяване към разговора';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username започна разговор, който продължи $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Пропуснахте обаждане от $username, което продължи $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Пропуснахте обаждане от $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'няколко секунди';

  @override
  String get systemCallDurationMinute => 'една минута';

  @override
  String get systemCallDurationOneYear => '1 година';

  @override
  String get systemCallDurationOneMonth => '1 месец';

  @override
  String get systemCallDurationOneWeek => '1 седмица';

  @override
  String get systemCallDurationOneDay => '1 ден';

  @override
  String get systemCallDurationOneHour => '1 час';

  @override
  String systemCallDurationYears(int count) {
    return '$count години';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count месеца';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count седмици';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count дни';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count часа';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count минути';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Актуализирай $productName, за да видиш това съобщение.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Потвърждение на гласова връзка';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вече сте свързани към този гласов канал от $count други устройства. Какво искате да направите?',
      one:
          'Вече сте свързани към този гласов канал от 1 друго устройство. Какво искате да направите?',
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
  String get voiceConnectionConfirmSwitch => 'Превключване към това устройство';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Просто се присъедини (запази другите връзки)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Не прави нищо, не искам да се присъединявам';

  @override
  String get voiceJoinFailedTitle =>
      'Не успях да се присъединя към гласовото повикване';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Не успяхме да прекъснем връзката с другите ви устройства. Опитайте отново след малко.';

  @override
  String get voiceChannelJoin => 'Присъединяване към гласов канал';

  @override
  String get voiceCallJoin => 'Присъединяване към разговора';

  @override
  String get voiceChannelJoinConnect => 'Свързване с гласов канал';

  @override
  String get voiceChannelNoConnectPermission =>
      'Нямаш разрешение да се присъединиш към този гласов канал';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Микрофонът, камерата и съдържанието на споделения екран са криптирани от край до край.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Микрофонът, камерата и съдържанието на споделения екран са криптирани от край до край.';

  @override
  String get voiceChannelE2eeBroken =>
      'Криптирането от край до край не е налично, защото в този гласов канал има неподдържан участник.';

  @override
  String get voiceCallE2eeBroken =>
      'Криптирането от край до край не е налично, защото в разговора има неподдържан участник.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Този клиент трябва да бъде актуализиран, преди да се присъедините към този криптиран разговор.';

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
      'Не успяхме да стартираме микрофона ви. Все още сте в разговора.';

  @override
  String get voiceChannelStatusConnecting => 'Свързване…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Мобилно устройство';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Настолно устройство';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Общността заглуши';

  @override
  String get voiceParticipantTooltipMuted => 'Изключен звук';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Заглушен от общността';

  @override
  String get voiceParticipantTooltipDeafened => 'Звукът е изключен';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Връзка: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участници',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Напускане';

  @override
  String get voiceControlMute => 'Заглуши';

  @override
  String get voiceControlUnmute => 'Включване на звука';

  @override
  String get voiceControlDeafen => 'Изключване на звука';

  @override
  String get voiceControlUndeafen => 'Включване на звука';

  @override
  String get voiceControlVideo => 'Видео';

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
  String get voiceControlFlipCamera => 'Превключване на камерата';

  @override
  String get voiceControlScreenShare => 'Споделяне на екран';

  @override
  String get voiceScreenShareNotificationText => 'Споделяне на екрана ви.';

  @override
  String get voiceControlDisconnect => 'Прекъсване';

  @override
  String get voiceInChat => 'В гласов чат';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Връзката е прекъсната';

  @override
  String get voiceConnectionRetry => 'Опитай отново';

  @override
  String get voiceConnectionDismiss => 'Затвори';

  @override
  String get voiceCallControlsSheetLabel => 'Контроли на гласовия разговор';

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
  String get voiceConnectionDisconnected => 'Прекъснато';

  @override
  String voicePingMs(int currentLatency) {
    return 'Пинг: $currentLatency мс';
  }

  @override
  String get voiceMeasuringLatency => 'Измерване на латентност...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Към $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Преоразмеряване на страничната лента';

  @override
  String get voiceConnectionTitle => 'Гласова връзка';

  @override
  String get voiceConnectionAdvancedStats => 'Разширени';

  @override
  String get voiceShowCallAvatars => 'Покажи аватарите в разговора';

  @override
  String get voiceShowConnectionId => 'Покажи ID на връзката';

  @override
  String get voiceAudioProcessing => 'Обработка на аудио';

  @override
  String get voiceConnectionSessionSection => 'Сесия';

  @override
  String get voiceConnectionDurationLabel => 'Продължителност';

  @override
  String get voiceConnectionParticipantsLabel => 'Участници';

  @override
  String get voiceConnectionNetworkSection => 'Мрежа';

  @override
  String get voiceConnectionPingLabel => 'Пинг';

  @override
  String get voiceConnectionJitterLabel => 'Джитър';

  @override
  String get voiceConnectionSendLabel => 'Изпращане';

  @override
  String get voiceConnectionReceiveLabel => 'Получаване';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency мс';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter мс';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth кбит/с';
  }

  @override
  String get userAreaMuteMicrophone => 'Изключване на микрофона';

  @override
  String get userAreaUnmuteMicrophone => 'Включване на микрофона';

  @override
  String get userAreaUserSettings => 'Потребителски настройки';

  @override
  String get voiceParticipantMenuViewProfile => 'Преглед на профила';

  @override
  String get voiceParticipantMenuReport => 'Докладване';

  @override
  String get voiceParticipantMenuFocus => 'Фокусирай този човек';

  @override
  String get voiceParticipantMenuUnfocus => 'Отмени фокуса';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Изключване на микрофона в общността';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Изключване на целия звук в общността';

  @override
  String get voiceParticipantMenuUserVolume => 'Сила на звука на потребителя';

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
  String get voiceParticipantMenuStreamVolume => 'Сила на звука на потока';

  @override
  String get voiceParticipantMenuStopStreaming => 'Спиране на стрийминга';

  @override
  String get voiceControlChat => 'Чат';

  @override
  String get voiceCallViewModeLabel => 'Изглед';

  @override
  String get voiceCallViewModeGrid => 'Решетка';

  @override
  String get voiceCallViewModeFocus => 'Фокус';

  @override
  String get voicePanelSettingsSectionTitle => 'Настройки на гласа';

  @override
  String get voicePanelUseEarpieceLabel => 'Използвай слушалката';

  @override
  String get voiceOutputRouteSpeaker => 'Високоговорител';

  @override
  String get voiceOutputRouteEarpiece => 'Слушалка';

  @override
  String get voiceOutputRouteHeadset => 'Слушалки';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Смяна на аудио изхода';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Показвай само видеа';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Показвай само участници с включена камера.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Показване на моята камера';

  @override
  String get voicePrioritizeSpeakersLabel => 'Приоритизиране на говорещите';

  @override
  String get voiceTextChatShow => 'Покажи чата';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочетени съобщения',
      one: '$count непрочетено съобщение',
    );
    return 'Покажи чата с $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Необходим е достъп до камерата за видео.';

  @override
  String get voiceMicPermissionRequired =>
      'Разреши достъп до микрофона, за да включиш звука си в този разговор.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Не успяхме да стартираме споделянето на екрана. Моля, опитайте отново.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Разрешението за споделяне на екрана беше отказано.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Споделянето на екран не е налично на това устройство.';

  @override
  String get voiceWatchStream => 'Гледай стрийма';

  @override
  String get voiceStopWatching => 'Спиране на гледането';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Спиране на гледането на текущия поток';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Цял екран';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Изход от цял екран';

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
    return 'Мащаб $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Излъчвате';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Вашият стрийм е на живо за участниците.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Видео от човек, когото си блокирал';

  @override
  String get voiceLiveBadge => 'На живо';

  @override
  String get dmVoiceViewCall => 'Преглед на разговора';

  @override
  String get dmVoiceCallFullScreen => 'Цял екран';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Отвори разговора на цял екран';

  @override
  String get dmVoiceStripStatusConnecting => 'Свързване…';

  @override
  String get dmVoiceStripStatusInCall => 'В разговор';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Гласово повикване';

  @override
  String get dmVoiceCallBarConnecting => 'Свързване…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Директно повикване';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Групово обаждане';

  @override
  String get dmVoiceCallBarIssueFallback => 'Проблем с гласа';

  @override
  String get dmVoiceFullscreenTitle => 'Глас';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Гласово свързване';

  @override
  String get notificationsPageTitle => 'Известия';

  @override
  String get notificationsFilterUnreads => 'Непрочетени';

  @override
  String get notificationsFilterMentions => 'Споменавания';

  @override
  String get notificationsBookmarksTooltip => 'Отметки';

  @override
  String get notificationsMentionFilterTooltip => 'Филтриране на споменавания';

  @override
  String get notificationsMentionFiltersTitle => 'Филтри за споменавания';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Включи споменаванията @everyone и @here';

  @override
  String get notificationsMentionIncludeRoles =>
      'Включване на споменавания на роли';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Включване на споменаванията от всички общности';

  @override
  String get notificationsNoUnreadTitle => 'Няма непрочетени съобщения';

  @override
  String get notificationsNoUnreadBody => 'Всичко е прегледано.';

  @override
  String get notificationsNoMentionsTitle => 'Няма скорошни споменавания';

  @override
  String get notificationsNoMentionsBody =>
      'Всички @споменавания на теб ще се показват тук за 7 дни.';

  @override
  String get notificationsMentionsEndTitle => 'Достигна края';

  @override
  String get notificationsMentionsEndBody =>
      'Видял си всичките си скорошни споменавания. Не се тревожи, скоро ще се появят още.';

  @override
  String get notificationsJump => 'Премини';

  @override
  String get notificationsRemoveMentionTooltip => 'Премахване на споменаване';

  @override
  String get notificationsViewAllUnread => 'Преглед на всички непрочетени';

  @override
  String get notificationsMarkAsRead => 'Маркирай като прочетено';

  @override
  String get notificationsExpand => 'Разгъване';

  @override
  String get notificationsCollapse => 'Свиване';

  @override
  String get notificationsMessageUnavailable =>
      'Това съобщение не може да бъде заредено.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author те спомена в $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ти отговори в $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author те спомена:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ти отговори:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Изпрати отговор';

  @override
  String get notificationsRecentActivity => 'Скорошна активност';

  @override
  String get notificationsRemoveNotification => 'Премахване на известието';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Остават още $remaining знака';
  }

  @override
  String get characterCounterTooLong => 'Съобщението е твърде дълго';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Съобщенията могат да са до $maxLengthString знака. Съкрати това съобщение, за да го изпратиш.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining символа остават. Вземете $productName, за да пишете до $premiumMaxLength символа.';
  }

  @override
  String get chatMessageFailedToSend => 'Неуспешно изпращане на съобщение';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Неуспешно изпращане на съобщение. Докоснете за опции.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Съобщението ви не може да бъде доставено. Обикновено това е така, защото не споделяте общност с получателя или получателя приема директни съобщения само от приятели. Може също да се наложи да коригирате собствените си настройки за поверителност на директните съобщения в $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Съобщението ти не можа да бъде доставено. Трябва да заявиш акаунта си, за да изпращаш директни съобщения.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Съобщението ти не можа да бъде доставено. Трябва да заявиш акаунта си, за да изпращаш съобщения.';

  @override
  String get chatSendFailureContentBlocked =>
      'Съобщението ти не можа да бъде доставено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с поддръжката.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Съобщението ти не можа да бъде доставено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с администраторите на тази инстанция.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Съобщението ви не може да бъде доставено, защото съдържа неподходящи емотикони или стикери, които не са разрешени в този контекст.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Само вие можете да видите това съобщение.';

  @override
  String get chatClientSystemDismiss => 'Скрий';

  @override
  String get privacyDashboardCommunicationSection => 'Комуникация';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Поверителност на профила';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Приятели и директни съобщения';

  @override
  String get privacyDashboardActivitySharingSection => 'Споделяне на активност';

  @override
  String get privacyDashboardSensitiveContentSection =>
      'Чувствително съдържание';

  @override
  String get privacyDashboardDataExportSection => 'Експорт на данни';

  @override
  String get privacyDashboardDataDeletionSection => 'Изтриване на данни';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Кой може да вижда пълния ти профил';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Приятели и всички общности';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Пълният ти профил е видим за приятелите ти и за всички в общностите ти';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Само приятели и малки общности';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Пълният ти профил е видим за приятелите ти и за членовете на общностите ти с 200 или по-малко членове';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Само приятели';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Пълният ти профил е видим само за приятелите ти';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Покани за приятелство';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Всеки';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Приятели на приятели';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Членове на общността';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Директни съобщения';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Разрешаване на директни съобщения от членове на общността';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Разрешаване на директни съобщения от ботове на общността';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Входящи повиквания';

  @override
  String get privacyDashboardAllowedCallers => 'Кой може да се обажда';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Блокиране на всички входящи повиквания';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Позволи само на приятели да ти се обаждат (препоръчително)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Позволи на приятели плюс допълнителни групи, които избереш';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Позволете на всеки да ви се обажда, дори непознати';

  @override
  String get privacyDashboardAdditionalGroups => 'Допълнителни групи';

  @override
  String get privacyDashboardRingBehavior => 'Поведение при звънене';

  @override
  String get privacyDashboardSilentCalls => 'Безшумни повиквания от всички';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Кой може да те добавя в групови чатове';

  @override
  String get privacyDashboardAllowedInvites => 'Разрешени покани';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Никой да не може да те добавя в групови чатове без твое разрешение';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Позволи само на приятели да те добавят без потвърждение (препоръчително)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Позволи на приятели плюс допълнителни групи да те добавят';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Позволете на всеки да ви добавя в групови чатове без запитване';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Гласова активност в „Активни сега“';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Споделяне на гласовата ти активност с приятели';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Да споделяш ли гласова активност с всички приятели?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Да спреш ли споделянето на гласова активност с всички приятели?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Предстои да започнеш да споделяш гласовата си активност с всичките си приятели, включително бъдещите. Това изпраща актуализация до всички тях и може да бъде променено отново чак след 24 часа.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Предстои да спреш да споделяш гласовата си активност с всичките си приятели, включително бъдещите. Това изпраща актуализация до всички тях и може да бъде променено отново чак след 24 часа.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Да, сподели с всички приятели';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Да, спри споделянето';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Налично отново след $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Споделянето на гласова активност е актуализирано';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Споделянето на гласова активност не можа да бъде актуализирано в момента';

  @override
  String get privacyDashboardDataExportDesc =>
      'Създай архив за изтегляне с данните от акаунта си, включително съобщения и URL адреси на прикачени файлове. Повечето хора искат всичко, но можеш да стесниш обхвата по-долу.';

  @override
  String get privacyDashboardExportMyData => 'Експортиране на моите данни';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Премахни завинаги съобщенията, изпратени от теб в DM, групови DM и общности. Процесът върви във фонов режим и ще получиш DM, когато приключи.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Изтриване на съобщенията ми';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Да се разрешат ли директни съобщения от членове на общността?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Да се блокират ли директните съобщения от членове на общността?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Да се разреши ли на ботовете да ти изпращат директни съобщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Да се блокират ли директните съобщения от ботове?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Искаш ли да разрешиш директни съобщения и от членове на съществуващите ти общности?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Искаш ли да блокираш и директните съобщения от членове на съществуващите ти общности?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Искаш ли ботовете от съществуващите ти общности също да могат да ти изпращат директни съобщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Искате ли да блокирате ботове и от съществуващите си общности?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Можете да промените тази настройка и за всяка общност, като натиснете продължително върху името на общността и изберете Настройки за поверителност.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Разрешаване за всички общности';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Блокиране за всички общности';

  @override
  String get privacyDashboardDmConfirmSkip => 'Пропусни тази стъпка';

  @override
  String get privacyDashboardDataRequestGoBack => 'Назад';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Експортиране на моите данни';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Изтриване на съобщенията ми';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Ще обработим заявката възможно най-скоро. Ще получиш имейл, когато архивът ти е готов.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Ще обработим това възможно най-скоро. Ще получиш DM от нас, когато е готово.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Какво да включиш';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Всичко';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Експортирай всяко изпратено от теб съобщение, плюс всичките си настройки на акаунта, членства и метаданни.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Персонализиран избор';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Избери кои видове разговори, общности и период да включиш в архива.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Избери какво да включиш';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Избери кои видове разговори да изчистиш.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Само места, до които вече нямам достъп';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Изтриване само на съобщения от общности и групови DM, които напусна или от които са те премахнали.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Кои разговори';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Избери кои видове разговори да се включат.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Отворени DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Затворени DM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Групови DM';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Общности';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Кои общности';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Филтър за общности';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Включване на всички освен избраните';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Само избраните';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'В момента не членуваш в общности.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Период от време';

  @override
  String get privacyDashboardDataRequestDateMode => 'Период от време';

  @override
  String get privacyDashboardDataRequestAllTime => 'За цялото време';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Персонализиран период';

  @override
  String get privacyDashboardDataRequestStartDate => 'Начална дата';

  @override
  String get privacyDashboardDataRequestEndDate => 'Крайна дата';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Остави което и да е поле празно, за да остане този край на периода неограничен.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Избери поне един вид разговор, който да включиш.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Началната дата трябва да е преди крайната дата.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Преглед и потвърждение';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Ще създадем архив за изтегляне с всички съобщения, изпратени от теб, и ще ти изпратим имейл, когато е готов. Линкът за изтегляне в този имейл изтича след 7 дни.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Ще създадем архив за изтегляне, който отговаря на филтрите по-долу, и ще ти изпратим имейл, когато е готов. Линкът за изтегляне в този имейл изтича след 7 дни.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Изтрий завинаги съобщенията, които отговарят на филтрите по-долу. Това действие не може да бъде отменено.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'След като това започне, няма връщане назад. Ще ти изпратим DM, когато приключи.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Заяви експорт';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Изтриване на съобщения';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Обхват';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Разговори';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Общности';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Период от време';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Няма';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'От $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'До $end';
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
      other: '$count общности',
      one: '$count общност',
    );
    return 'Всички без $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count общности',
      one: '$count общност',
    );
    return 'Само $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Отворени директни съобщения';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Затворени директни съобщения';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Директни съобщения (отворени и затворени)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Групови DM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Общности';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '$minutes минута',
    );
    return '$_temp0 и $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Неуспешно зареждане на настройките за поверителност';

  @override
  String get privacyDashboardRetry => 'Опитай отново';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Неуспешно запазване на настройките за чувствително съдържание.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Неуспешно изпълнение на заявката.';

  @override
  String get chatMessageDeleteFailed => 'Изтрий неуспешно съобщение';

  @override
  String get chatMessageAddReaction => 'Добавяне на реакция';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Докоснете двукратно съобщение, за да';

  @override
  String get doubleTapEditHint =>
      'Докосни двукратно свое съобщение, за да го редактираш';

  @override
  String get doubleTapReactionEdit => 'Редактиране';

  @override
  String get doubleTapReactionEditTitle => 'Редактиране на подразбиране';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Изберете емоджи за двойно докосване';

  @override
  String get messagesMediaGesturesSectionTitle => 'Жестове';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Настрой двукратното докосване и плъзгането върху съобщенията.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Емоджи за реакция';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Използва се, когато двукратното докосване добавя реакция.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Действие при двукратно докосване';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Добавяне на реакция';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Добавя емоджито ти по подразбиране за двукратно докосване като реакция.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Редактиране на съобщението';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Отваря редактора за съобщенията, които си изпратил. Другите съобщения не се засягат.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Нищо';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Двукратното докосване е изключено.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Плъзгане отдясно наляво';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Плъзгане за отговор';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Плъзни съобщение, за да отговориш, и задръж, за да редактираш свои съобщения.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Показване на подробностите за канала';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Плъзни съобщение или докосни заглавието на канала, за да отвориш подробностите за канала в страничен панел.';

  @override
  String get chatMessageEdit => 'Редактиране на съобщението';

  @override
  String get chatMessageReply => 'Отговор';

  @override
  String get notificationReplyPlaceholder => 'Съобщение';

  @override
  String get notificationReplyFailed => 'Неуспешно изпращане на отговор';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Съобщения';

  @override
  String get notificationChannelDirectMessages => 'Лични съобщения';

  @override
  String get notificationChannelForumPosts => 'Нови публикации във форума';

  @override
  String get notificationChannelMessagesSilent => 'Съобщения без звук';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Лични съобщения без звук';

  @override
  String get notificationChannelDescription => 'Съобщения и известия';

  @override
  String get notificationNewMessageFallback => 'Ново съобщение';

  @override
  String get notificationLocalUserName => 'Аз';

  @override
  String get notificationGroupDmTitle => 'Групов разговор';

  @override
  String get notificationUnknownSender => 'Неизвестен';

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
  String get chatMessageForward => 'Препращане';

  @override
  String get forwardMessageTitle => 'Препращане на съобщение';

  @override
  String get forwardSearchHint => 'Търсене на канали или директни съобщения';

  @override
  String get forwardDirectMessagesSection => 'Директни съобщения';

  @override
  String get forwardCommentHint => 'Добавяне на коментар (по избор)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Изпрати ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Няма намерени канали';

  @override
  String get forwardSuccessToast => 'Съобщението е препратено';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Коментарите са недостъпни, защото избраният канал има активиран режим на забавяне.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Изчаква се да изтече бавният режим в един или повече избрани канала.';

  @override
  String get slowmodeRateLimitedTitle => 'Бавният режим е активен';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Включен е бавен режим — изчакайте $duration, преди да изпратите друго съобщение.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Директното качване е забранено по време на бавен режим.';

  @override
  String get shareMediaTitle => 'Сподели в';

  @override
  String get shareMediaMessageHint => 'Добавете съобщение по избор…';

  @override
  String get shareMediaSendButton => 'Изпращане';

  @override
  String get shareMediaSuccessToast => 'Медията е споделена';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Споделено с $count дестинации';
  }

  @override
  String get shareMediaFailedToast => 'Неуспешно споделяне на медия';

  @override
  String get forwardDestinationNoSendPermission =>
      'Не можете да изпращате съобщения тук';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Не можете да вграждате връзки тук';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Не можете да прикачвате файлове тук';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Изпращането на съобщения е деактивирано в тази общност';

  @override
  String get forwardDestinationTimedOut =>
      'Времето ви за изчакване в тази общност изтече';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Бавно режим - изчакайте $remaining';
  }

  @override
  String get chatMessageCopyText => 'Копирай съобщението';

  @override
  String get chatMessageCopyEmbedText =>
      'Копирай текста на вграденото съобщение';

  @override
  String get chatMessageTranslate => 'Преведи';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Преведено от $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Виж оригинала';

  @override
  String get chatMessageSeeTranslation => 'Виж превода';

  @override
  String get chatMessageTranslating => 'Превеждане…';

  @override
  String get chatMessageTranslateFailed =>
      'Не успях да преведа това съобщение.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Преводът не е наличен на това устройство.';

  @override
  String get chatMessageSpeak => 'Прочитане на съобщението';

  @override
  String get chatMessageStopSpeaking => 'Спиране на прочитането';

  @override
  String get chatMessagePin => 'Закачи съобщението';

  @override
  String get chatMessageUnpin => 'Откачи съобщението';

  @override
  String get chatMessageUnpinIt => 'Откачи го';

  @override
  String get chatMessageBookmark => 'Добавяне на съобщение в отметки';

  @override
  String get chatMessageRemoveBookmark => 'Премахване на отметката';

  @override
  String get chatMessageMarkAsUnread => 'Маркирай като непрочетено';

  @override
  String get chatMessageCopyMessageLink => 'Копирай линка към съобщението';

  @override
  String get chatMessageOpenLink => 'Отваряне на линка';

  @override
  String get chatMessageCopyLink => 'Копирай линка';

  @override
  String get chatMessageCopyMessageId => 'Копирай ID на съобщението';

  @override
  String get chatMessageViewReactions => 'Преглед на реакциите';

  @override
  String get chatMessageRemoveAllReactions => 'Премахване на всички реакции';

  @override
  String get chatMessageDebug => 'Отстраняване на грешки в съобщението';

  @override
  String get messageAlertNote => 'Бележка';

  @override
  String get messageAlertTip => 'Съвет';

  @override
  String get messageAlertImportant => 'Важно';

  @override
  String get messageAlertWarning => 'Предупреждение';

  @override
  String get messageAlertCaution => 'Внимание';

  @override
  String get chatMessageDebugSheetTitle =>
      'Отстраняване на грешки в съобщението';

  @override
  String get chatMessageDebugCopyJson => 'Копирай JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON на съобщението е копиран в клипборда';

  @override
  String get chatReactionsSheetTitle => 'Реакции';

  @override
  String get chatReactionsSheetEmpty => 'Все още никой не е реагирал с това.';

  @override
  String get chatReactionAddFailed => 'Неуспешно добавяне на реакция';

  @override
  String get chatReactionRemoveFailed => 'Неуспешно премахване на реакция';

  @override
  String get chatMessageReport => 'Докладване на съобщение';

  @override
  String get reportFlowTitleMessage => 'Докладване на съобщение';

  @override
  String get reportFlowTitleUserProfile => 'Докладване на профил';

  @override
  String get reportFlowTitleCommunity => 'Докладване на общност';

  @override
  String get reportFlowSummaryTitle => 'Провери сигнала си';

  @override
  String get reportFlowSummarySubtitle =>
      'Увери се, че всичко изглежда правилно, преди да го изпратиш.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Докладвай само онова, което искрено смяташ, че нарушава правилата. Злоупотребата със сигнали противоречи на $guidelines ни.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'насоките на общността';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Докладвай само онова, което искрено смяташ, че нарушава правилата, и моля те, не изпращай един и същ сигнал два пъти.';

  @override
  String get reportFlowSelectedMessage => 'Съобщение, което докладваш';

  @override
  String get reportFlowSelectedPerson => 'Човек, когото докладваш';

  @override
  String get reportFlowSelectedCommunity => 'Общност, която докладваш';

  @override
  String get reportFlowReportCategory => 'Отговорите ти';

  @override
  String get reportFlowSubmit => 'Изпращане на сигнал';

  @override
  String get reportFlowBack => 'Назад';

  @override
  String get reportFlowNext => 'Напред';

  @override
  String get reportFlowDone => 'Готово';

  @override
  String get reportFlowThankYouTitle => 'Сигналът е изпратен';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Благодарим, че сигнализира за това';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Екипът за безопасност на $productName ще прегледа сигнала ти. Няма да разкриваме, че идва от теб.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Администраторите на тази инстанция ще прегледат сигнала ти. Няма да разкриваме, че идва от теб.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Благодарим, че ни каза. Само по себе си това не нарушава правилата ни, затова не изпратихме сигнал. Ако е насочено към някого или съдържа обидни думи, докладвай отново и избери „Обидно или вредно съдържание“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Благодарим, че ни каза. Само по себе си това не нарушава правилата ни, затова не изпратихме сигнал.';

  @override
  String get reportFlowMoreYouCanDo => 'Възможностите ти';

  @override
  String reportFlowBlockName(String name) {
    return 'Блокиране на $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Скрива съобщенията им и им пречи да ти пишат';

  @override
  String get reportFlowBlockButton => 'Блокиране';

  @override
  String get reportFlowBlockedButton => 'Блокирано';

  @override
  String get reportFlowUrgentBanner =>
      'Ако някой е в непосредствена опасност, първо се свържи с местните служби за спешна помощ.';

  @override
  String get reportFlowLoadFailed =>
      'Не успяхме да заредим формуляра за подаване на сигнал.';

  @override
  String get reportFlowTryAgain => 'Опитай отново';

  @override
  String get reportFlowOutdated =>
      'Формулярът за подаване на сигнал се промени. Моля, започни отначало.';

  @override
  String get reportFlowAlreadyReported =>
      'За това съобщение вече има подаден от теб сигнал.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'За този профил днес вече има подаден от теб сигнал.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Вече си подал сигнал за тази общност.';

  @override
  String get reportFlowRateLimited =>
      'Изпращаш сигнали твърде бързо. Опитай отново по-късно.';

  @override
  String get reportFlowSubmitFailed =>
      'Сигналът ти не беше изпратен. Опитай отново.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Заяви акаунта си и потвърди имейла си, за да изпращаш сигнали.';

  @override
  String get chatMessageSuppressEmbeds => 'Скриване на вградените елементи';

  @override
  String get chatMessageUnsuppressEmbeds => 'Показване на вградените елементи';

  @override
  String get chatMessageDelete => 'Изтриване на съобщението';

  @override
  String get chatMessageDeleteConfirmTitle => 'Изтриване на съобщението';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Сигурни ли сте, че искате да изтриете това съобщение?';

  @override
  String get chatMessageDeleteAttachment => 'Изтриване на прикачен файл';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Сигурни ли сте, че искате да изтриете този прикачен файл?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Редактиране на алтернативен текст';

  @override
  String get chatMessageMore => 'Още';

  @override
  String get chatEditingMessage => 'Редактиране на съобщение';

  @override
  String get chatReplyOriginalDeleted => 'Оригиналното съобщение е изтрито';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Неуспешно зареждане на оригиналното съобщение';

  @override
  String get chatReplyAttachedMedia => 'Съобщението съдържа прикачени медии';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count блокирани съобщения',
      one: '1 блокирано съобщение',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потенциални спам съобщения',
      one: '1 потенциално спам съобщение',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Отговорът е скрит, защото оригиналният автор е блокиран.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Отговорът е скрит, защото оригиналният автор е маркиран като спамер.';

  @override
  String get devMarkAsSpamLocally => 'Маркирай като спам (локално)';

  @override
  String get devIgnoreSpamFlag => 'Игнориране на сигнал за спам';

  @override
  String get chatMessagesLoadError => 'Не успяхме да заредим съобщенията.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Съобщенията не можаха да се заредят';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Да промениш ли предпочитанието за споменаване?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname предпочита отговори с @споменаване. Да изпратя ли без споменаване все пак?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname предпочита отговори без @споменаване. Да изпратя ли със споменаване все пак?';
  }

  @override
  String get chatReplyMentionIgnorePreference =>
      'Игнориране на предпочитанието';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Кликни, за да изключиш известяването на потребителя, на когото отговаряш.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Кликни, за да включиш известяването на потребителя, на когото отговаряш.';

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
      'Споменаване на потребителя, на когото е отговорено';

  @override
  String get chatReplyMentionOn => 'ВКЛ.';

  @override
  String get chatReplyMentionOff => 'ИЗКЛ.';

  @override
  String chatReplyingTo(String authorName) {
    return 'В отговор на $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Препратено от $source';
  }

  @override
  String get chatForwardedLabel => 'Препратено';

  @override
  String get chatForwardedFromLabel => 'Препратено от';

  @override
  String get chatReplyCancel => 'Отказ на отговора';

  @override
  String get chatEditMessageHint => 'Редактиране на съобщението';

  @override
  String get chatEditNoChanges => 'Няма промени за запазване';

  @override
  String get chatEditFailed => 'Съобщението ти не беше актуализирано';

  @override
  String get chatEditFailedEditAgain => 'Редактирай отново';

  @override
  String get chatChannelNotReady =>
      'Този канал все още не е готов. Опитайте отново след малко.';

  @override
  String get chatMessageEdited => '(редактирано)';

  @override
  String get chatMessageSilent => 'Това беше @silent съобщение.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Днес в $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Вчера в $time';
  }

  @override
  String get mediaViewerImagePreview => 'Преглед на изображението';

  @override
  String get mediaViewerClose => 'Затваряне на прегледа на медия';

  @override
  String get mediaViewerOpenInBrowser => 'Отваряне в браузър';

  @override
  String get mediaViewerOptions => 'Опции за медия';

  @override
  String get mediaViewerCopyLink => 'Копирай линка';

  @override
  String get mediaViewerForward => 'Препращане';

  @override
  String get mediaViewerZoomIn => 'Увеличаване';

  @override
  String get mediaViewerZoomOut => 'Намаляване';

  @override
  String get mediaViewerPreviousAttachment => 'Предишен прикачен файл';

  @override
  String get mediaViewerNextAttachment => 'Следващ прикачен файл';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Прикачен файл $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Затвори';

  @override
  String get videoPlayerPlay => 'Пусни';

  @override
  String get videoPlayerPause => 'Пауза';

  @override
  String get videoPlayerVolume => 'Сила на звука';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Скорост на възпроизвеждане ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Цял екран';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Показване/скриване на контролите за видео';

  @override
  String get chatAttachmentVideoMute => 'Заглуши видеото';

  @override
  String get chatAttachmentVideoUnmute => 'Включване на звука на видеото';

  @override
  String get chatAttachmentVideoPlay => 'Пусни видеото';

  @override
  String get chatAttachmentVideoPause => 'Пауза на видеото';

  @override
  String get chatAttachmentVideoProgress => 'Напредък на видеото';

  @override
  String get chatVideoPlaybackFailed =>
      'Не може да се възпроизведе това видео.';

  @override
  String get chatImageCouldNotLoad => 'Изображението не можа да бъде заредено.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Известява потребителите с тази роля, които имат разрешение да виждат този канал.';

  @override
  String get composerAutocompleteSuggestions => 'Предложения';

  @override
  String get composerAutocompleteCommandsHeading => 'Команди';

  @override
  String get composerAutocompleteChoicesHeading => 'Опции';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Незадължителни аргументи';

  @override
  String get composerAutocompleteStickersHeading => 'Стикери';

  @override
  String get composerAutocompleteEmojisHeading => 'Емоджита';

  @override
  String get composerAutocompleteGifsHeading => 'GIF файлове';

  @override
  String get composerAutocompleteNoGifs => 'Не са намерени GIF файлове';

  @override
  String get composerCommandShrugDescription =>
      'Добавя ¯\\_(ツ)_/¯ към съобщението ти.';

  @override
  String get composerCommandTableflipDescription =>
      'Добавя (╯°□°)╯︵ ┻━┻ към съобщението ти.';

  @override
  String get composerCommandUnflipDescription =>
      'Добавя ┬─┬ ノ( ゜-゜ノ) към съобщението ти.';

  @override
  String get composerCommandMeDescription =>
      'Изпращане на съобщение за действие (показва се в курсив).';

  @override
  String get composerCommandSpoilerDescription =>
      'Изпращане на съобщение със спойлер (обвива се в тагове за спойлер).';

  @override
  String get composerCommandTtsDescription =>
      'Изпращане на съобщение с преобразуване на текст в говор.';

  @override
  String get composerCommandNickDescription =>
      'Промени прякора си в тази общност.';

  @override
  String get composerCommandKickDescription =>
      'Изгонване на член от тази общност.';

  @override
  String get composerCommandBanDescription =>
      'Забраняване на достъп на член до тази общност.';

  @override
  String get composerCommandMsgDescription =>
      'Изпращане на директно съобщение до потребител.';

  @override
  String get composerCommandSavedDescription => 'Изпращане на запазена медия.';

  @override
  String get composerCommandStickerDescription => 'Изпращане на стикер.';

  @override
  String get composerCommandGifDescription => 'Търсене и изпращане на GIF.';

  @override
  String get composerCommandMemberOption =>
      'Членът, към когото е насочено действието.';

  @override
  String get composerCommandReasonOption => 'Причина (по избор).';

  @override
  String get composerCommandMessageOption =>
      'Съобщението, което да се изпрати.';

  @override
  String get composerCommandQueryOption => 'Какво да търсиш.';

  @override
  String get composerCommandNicknameOption =>
      'Новият ти прякор или остави празно, за да го нулираш.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Колко от скорошните съобщения на члена да бъдат изтрити.';

  @override
  String get composerCommandDeleteMessagesNone => 'Не изтривай нищо';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Предишни $count дни';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Последните 24 часа';

  @override
  String get composerCommandOptionRequired =>
      'Тази опция е задължителна. Въведи стойност.';

  @override
  String get composerCommandClear => 'Изчистване на командата';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Промени прякора си в тази общност от **$previousNickname** на **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Неизвестен потребител';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Не успях да изпратя съобщение до **$username**. Възможно е той/тя да е деактивирал/а личните съобщения или да сте блокиран/а.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count още';
  }

  @override
  String get addGuildModalTitle => 'Добавяне на общност';

  @override
  String get addGuildModalLandingDescription =>
      'Създай нова общност или се присъедини към съществуваща.';

  @override
  String get addGuildCreateCommunity => 'Създаване на общност';

  @override
  String get addGuildJoinCommunity => 'Присъединяване към общността';

  @override
  String get addGuildImportDiscordTemplate =>
      'Импортиране на шаблон от Discord';

  @override
  String get addGuildJoinTitle => 'Присъединяване към общност';

  @override
  String get addGuildJoinDescription =>
      'Въведи линка за покана, за да се присъединиш към общност.';

  @override
  String get addGuildInviteLinkLabel => 'Линк за покана';

  @override
  String get addGuildJoinSubmit => 'Присъединяване към общността';

  @override
  String get addGuildInviteInvalid => 'Тази покана е невалидна или е изтекла.';

  @override
  String get addGuildCreateTitle => 'Създаване на общност';

  @override
  String get addGuildCreateDescription =>
      'Създай общност, в която ти и приятелите ти да си чатите.';

  @override
  String get addGuildCreateNameLabel => 'Име на общността';

  @override
  String get addGuildCreateSubmit => 'Създаване на общност';

  @override
  String get addGuildCreateFailed =>
      'Не успяхме да създадем общността. Моля, опитайте отново.';

  @override
  String get addGuildCreateClaimTitle => 'Заяви акаунта си';

  @override
  String get addGuildCreateClaimDescription =>
      'Трябва да заявиш акаунта си, преди да можеш да създадеш общност.';

  @override
  String get addGuildCreateVerifyTitle => 'Потвърди имейла си';

  @override
  String get addGuildCreateVerifyDescription =>
      'Трябва да потвърдиш имейл адреса си, преди да можеш да създадеш общност.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Анимираните икони не се поддържат при създаване на нова общност. Използвай статично изображение.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Създавайки общност, вие се съгласявате да следвате и спазвате ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Правила на общността на $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Тази инстанция е единична общност, така че не могат да бъдат създадени допълнителни общности.';

  @override
  String get addGuildCreateChangeIcon => 'Смяна на икона';

  @override
  String get addGuildCreateIconLabel => 'Икона на общността';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Макс. 10MB. Препоръчително: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Поставете URL адрес на шаблон от Discord, за да импортирате неговата структура в нова общност.';

  @override
  String get addGuildImportUrlLabel => 'URL на шаблон';

  @override
  String get addGuildImportUrlInvalid =>
      'Въведете валиден URL адрес или код на шаблон на Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Не успяхме да изтеглим шаблона за общността. Шаблонът може да не съществува или външната услуга да е недостъпна.';

  @override
  String get addGuildImportInvalidResponse =>
      'Това не изглежда като валиден отговор на шаблон.';

  @override
  String get addGuildImportTemplateLabel => 'Шаблон';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount текстови, $voiceChannelCount гласови, $categoryCount категории, $roleCount роли';
  }

  @override
  String get addGuildImportRemoveIcon => 'Премахване на икона';

  @override
  String get addGuildImportTemplateInvalid =>
      'Данните за шаблона на общността са невалидни или повредени.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Премахване на всички реакции';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Сигурни ли сте, че искате да премахнете всички реакции от това съобщение?';

  @override
  String get chatMessagePinConfirm => 'Закачи';

  @override
  String get chatMessagePinConfirmDescription =>
      'Закачи това съобщение в канала, за да го виждат всички.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Откачи съобщението';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Да върнем ли това закачено съобщение назад във времето?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username закачи $messageLink в този канал. Вижте $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'съобщение';

  @override
  String get systemPinMessageAllPinsLink => 'всички прикачени съобщения';

  @override
  String get channelPinsEmptyTitle => 'Няма закачени съобщения';

  @override
  String get channelPinsEmptyDescription =>
      'Закачените съобщения се показват тук.';

  @override
  String get channelDetailsFallbackTitle => 'Подробности';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Групов личен чат · $count членове';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Затвори разговора си с $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Напуснете $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Настройки на канала';

  @override
  String get channelDetailsGroupSettingsTitle => 'Настройки на групата';

  @override
  String get channelDetailsDmSettingsTitle => 'Настройки за DM';

  @override
  String get channelDetailsInvitePeople => 'Покани хора';

  @override
  String get channelDetailsCopyLink => 'Копирай линка';

  @override
  String get channelMenuCopyChannelLink => 'Копирай линка към канала';

  @override
  String get channelMenuCopyRedirectLink => 'Копирай връзка за пренасочване';

  @override
  String get channelDetailsAddFriendsToGroup =>
      'Добавяне на приятели в групата';

  @override
  String get channelDetailsGroupInvites => 'Покани за група';

  @override
  String get channelDetailsEditChannel => 'Редактиране на канала';

  @override
  String get channelDetailsDeleteChannel => 'Изтриване на канала';

  @override
  String get channelSettingsEditCategory => 'Редактиране на категория';

  @override
  String get channelSettingsTabOverview => 'Общ преглед';

  @override
  String get channelSettingsTabPermissions => 'Разрешения';

  @override
  String get channelSettingsTabInvites => 'Покани';

  @override
  String get channelSettingsTabWebhooks => 'Уебхукове';

  @override
  String get channelSettingsDeleteChannel => 'Изтриване на канала';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Сигурни ли сте, че искате да изтриете $channelName? Това действие не може да бъде отменено.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Сигурни ли сте, че искате да изтриете $categoryName? Това действие не може да бъде отменено.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Изтриване на категорията';

  @override
  String get channelSettingsChannelUpdated => 'Каналът е актуализиран';

  @override
  String get channelSettingsChannelName => 'Име на канала';

  @override
  String get channelSettingsCategoryName => 'Име на категорията';

  @override
  String get channelSettingsMyCategory => 'Моята категория';

  @override
  String get categoryExpandCategory => 'Разгъване на категорията';

  @override
  String get categoryCollapseCategory => 'Свиване на категорията';

  @override
  String get categoryExpandAllCategories => 'Разгъване на всички категории';

  @override
  String get categoryCollapseAllCategories => 'Свиване на всички категории';

  @override
  String get categoryMuteCategory => 'Изключване на известията за категорията';

  @override
  String get categoryUnmuteCategory => 'Включване на известията за категорията';

  @override
  String get categoryCopyCategoryId => 'Копирай ID на категорията';

  @override
  String get categoryIdCopied => 'ID на категорията е копирано';

  @override
  String get channelSettingsChannelNamePlaceholder => 'общи';

  @override
  String get channelSettingsUrl => 'URL адрес';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Тема';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Добавяне на тема към този канал';

  @override
  String get channelSettingsInsertEmoji => 'Вмъкване на емоджи';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Темата на канала е твърде дълга.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Съкрати темата и опитай отново.';

  @override
  String get channelSettingsSlowmode => 'Бавен режим';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Време между съобщенията. „$bypassSlowmodePermissionLabel“ може да го заобиколи.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Изкл';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds секунди';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours часа';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour час';
  }

  @override
  String get channelSettingsVoiceQuality => 'Качество на гласа';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'По-висока скорост на трансфер = по-добро качество и по-висока употреба на трафик.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits кбит/с';
  }

  @override
  String get channelSettingsParticipantLimit => 'Лимит на участниците';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Максимален брой членове, които могат да се присъединят едновременно. 0 означава неограничен.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участници',
      one: '1 участник',
      zero: '∞ Без ограничение',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Ограничение на връзките';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Максимален брой активни връзки, които един член може да поддържа в този канал.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count връзки',
      one: '1 връзка',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Гласов регион';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Изберете гласов регион за този канал. Автоматично използва най-близкия регион.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Автоматично';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Неуспешно зареждане на гласовите региони';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Опитай отново след малко.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Задай нивото $scopeLevel за този канал. Съдържание за възрастни се показва зад предпазна мярка преди влизане.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Наследяване';

  @override
  String get channelSettingsMatureContentOn => 'Вкл';

  @override
  String get channelSettingsMatureContentOff => 'Изкл';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Маркира този канал като съдържащ неподходящо съдържание.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Остави този канал без ограничения за съдържание за възрастни.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Наследено от $inheritedSourceLabel: включено';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Наследено от $inheritedSourceLabel: изключено';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Категория';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Общност';

  @override
  String get channelSettingsContentWarningToggle =>
      'Показване на предупреждение за съдържание в този канал';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Включва подкана за съгласие преди влизане в този канал.';

  @override
  String get channelSettingsContentWarningText =>
      'Персонализиран текст за предупреждение';

  @override
  String get channelSettingsContentWarningDefault =>
      'Тук има чувствително съдържание.';

  @override
  String get channelSettingsUnknownRole => 'Неизвестна роля';

  @override
  String get channelSettingsUnknownUser => 'Неизвестен потребител';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Изключения за достъп';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Редактиране на достъпа за $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Назад към презаписванията';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Задаване на основния достъп за този канал';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Конфигуриране на изключенията за тази роля';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Конфигуриране на изключенията за този член';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Търсене на разрешения…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Достъпът до канала е актуализиран';

  @override
  String get channelSettingsPermissionsTitle => 'Контрол на достъпа';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Този канал е синхронизиран с родителската категория ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Този канал не е синхронизиран с родителската категория ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Синхронизиране с категорията';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Каналът е синхронизиран с родителската категория';

  @override
  String get channelSettingsPermissionsAddOverride => 'Добавяне на изключение';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Търсене на роли или членове…';

  @override
  String get channelSettingsDeleteInvite => 'Изтриване на покана';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Изтриване на тази покана? Това действие не може да бъде отменено.';

  @override
  String get channelSettingsCopyInviteCode => 'Копирай код за покана';

  @override
  String get channelSettingsCopyInviteUrl => 'Копирай URL адреса за покана';

  @override
  String get channelSettingsWebhookCreated => 'Уебхукът е създаден';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Неуспешно създаване на уебхук';

  @override
  String get channelSettingsCreateWebhook => 'Създаване на уебхук';

  @override
  String get channelSettingsInvitesDescription =>
      'Управлявай линковете за покани за този канал.';

  @override
  String get channelSettingsInvitesCreate => 'Създаване на покана';

  @override
  String get channelSettingsInvitesEmpty => 'Няма линкове за покани';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Този канал все още няма линкове за покани. Създай такъв, за да поканиш хора в канала.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Възникна грешка при зареждането на линковете за покани за този канал. Опитай отново.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Управлявай входящите уебхукове, които могат да публикуват съобщения в този канал.';

  @override
  String get channelSettingsWebhooksEmpty => 'Няма уебхукове';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Няма конфигурирани уебхукове за този канал. Създай уебхук, за да позволиш на външни приложения да публикуват съобщения.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Този канал не поддържа уебхукове.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'За да преглеждате и редактирате уебкуки за този канал, се нуждаете от разрешението „$permission“.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Неуспешно зареждане на уебхукове';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Възникна грешка при зареждането на уебхуковете за този канал. Опитай отново.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Създадено от $creator на $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Аватар';

  @override
  String get channelSettingsWebhooksUploadImage => 'Качване на изображение';

  @override
  String get channelSettingsWebhooksRemove => 'Премахване';

  @override
  String get channelSettingsWebhooksName => 'Име';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Име на уебхука';

  @override
  String get channelSettingsWebhooksChannel => 'Канал';

  @override
  String get channelSettingsWebhooksUrl => 'URL адрес на уебхука';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Копирай URL адреса на уебхука';

  @override
  String get channelSettingsWebhooksDelete => 'Изтриване на уебхук';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Неуспешно изтриване на уебхука';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Искаш ли да изтриеш този уебхук? Не може да бъде отменено.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Опитай отново след малко.';

  @override
  String get channelMenuOpenChat => 'Отваряне на чата';

  @override
  String get channelMenuDuplicateChannel => 'Дублиране на канала';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Новият канал ще използва разрешенията от $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Новият гласов канал ще използва разрешенията, ограничението за потребители и битрейта от $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Преместване в категория';

  @override
  String get channelMenuNoCategory => 'Без категория';

  @override
  String get channelMoveCategoryFullTitle => 'Категорията е пълна';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Тази категория вече съдържа максималния брой от $maxChannelsPerCategory канала.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Нулиране на състоянието на съгласието за съдържание за възрастни';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Да изтриеш ли съобщенията си в този канал?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Това ще изтрие завинаги всяко съобщение, което си изпращал в този канал. Това действие не може да бъде отменено.';

  @override
  String get channelMenuDeleteMyMessagesConfirm =>
      'Изтриване на съобщенията ми';

  @override
  String get channelMenuDeletedYourMessages => 'Изтрихте вашите съобщения';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Съобщенията ти не можаха да бъдат изтрити';

  @override
  String get channelDetailsSystemMessage => 'Системно съобщение';

  @override
  String get channelDetailsTextChannel => 'Текстов канал';

  @override
  String get channelDetailsVoiceChannel => 'Гласов канал';

  @override
  String get channelDetailsCategory => 'Категория';

  @override
  String get channelDetailsLinkChannel => 'Свързване на канал';

  @override
  String get channelDetailsGenericChannel => 'Канал';

  @override
  String get channelDetailsMutedConversation => 'Заглушен разговор';

  @override
  String get channelDetailsUnmutedConversation =>
      'Разговорите вече не са заглушени';

  @override
  String get channelDetailsMutedChannel => 'Заглушен канал';

  @override
  String get channelDetailsUnmutedChannel => 'Каналът е отменен';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Настройките за известия са актуализирани';

  @override
  String get channelDetailsTabMembers => 'Членове';

  @override
  String get channelDetailsTabPins => 'Закачени';

  @override
  String get channelDetailsActionMute => 'Заглуши';

  @override
  String get channelDetailsActionUnmute => 'Включване на звука';

  @override
  String get channelDetailsActionSearch => 'Търсене';

  @override
  String get channelDetailsActionMore => 'Още';

  @override
  String get channelDetailsMembersEmptyTitle => 'Няма членове за показване';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Членовете ще се появят тук, след като данните за общността бъдат заредени.';

  @override
  String get memberListPermissionDeniedTitle => 'Не можеш да виждаш членове';

  @override
  String get memberListPermissionDeniedBody =>
      'Не можеш да видиш членовете на този канал в тази общност';

  @override
  String get memberListUnavailableTitle => 'Списъкът с членове не е наличен';

  @override
  String get memberListUnavailableBody =>
      'Списъците с членове временно не са налични в тази общност';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Не успяхме да заредим пиновете';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Членовете с разрешение „Закачане на съобщения“ могат да закачат съобщения, които всеки да вижда.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Можете да закачите съобщения в този разговор, за да ги виждат всички.';

  @override
  String get channelDetailsPinsEndReached => 'Достигна края';

  @override
  String get channelHeaderPinnedMessages => 'Закачени съобщения';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Закачени съобщения, непрочетени';

  @override
  String get channelHeaderMemberList => 'Списък с членове';

  @override
  String get channelHeaderInbox => 'Входящи';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Настройки на известията, заглушено';

  @override
  String get channelHeaderOpenDetails => 'Отваряне на подробностите за канала';

  @override
  String get channelDetailsSearchTitle => 'Търсене';

  @override
  String get channelDetailsSearchHint => 'Търсене в съобщенията';

  @override
  String get channelDetailsSearchFilterFrom => 'От';

  @override
  String get channelDetailsSearchFilterHas => 'Има';

  @override
  String get channelDetailsSearchFilterIn => 'В';

  @override
  String get channelDetailsSearchFilterMentions => 'Споменавания';

  @override
  String get channelDetailsSearchFilterMore => 'Още';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Активен';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count канала';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count потребители';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Потребител';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Бот';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Уебхук';

  @override
  String get channelDetailsSearchFilterByChannel => 'Филтриране по канал';

  @override
  String get channelDetailsSearchChannelsHint => 'Търсене на канали';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Няма намерени канали';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Закачени';

  @override
  String get channelDetailsSearchPinnedTrue => 'Само пинове';

  @override
  String get channelDetailsSearchPinnedFalse => 'Изключи закачени';

  @override
  String get channelDetailsSearchClearFilter => 'Изчистване';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Тип автор';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Дата';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Режим на дата';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Избери дата';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Връзка към хост';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Името на файла съдържа';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Разширение на файла';

  @override
  String get channelDetailsSearchContentPoll => 'Анкета';

  @override
  String get channelDetailsSearchContentPollDescription => 'Съобщения с анкета';

  @override
  String get channelDetailsSearchContentForward => 'Препращане';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Препратени съобщения';

  @override
  String get channelDetailsSearchFilterSort => 'Сортиране';

  @override
  String get channelHeaderSearchFiltersTitle => 'Филтри за търсене';

  @override
  String get channelHeaderSearchRecentTitle => 'Скорошни търсения';

  @override
  String get channelHeaderSearchUsersTitle => 'Потребители';

  @override
  String get channelHeaderSearchChannelsTitle => 'Канали';

  @override
  String get channelHeaderSearchValuesTitle => 'Стойности';

  @override
  String get channelHeaderSearchDatesTitle => 'Дати';

  @override
  String get channelHeaderSearchDefaultBadge => 'По подразбиране';

  @override
  String get channelHeaderSearchClearHistory => 'Изчистване';

  @override
  String get channelSearchRemoveRecent => 'Премахване от скорошните търсения';

  @override
  String get channelSearchFiltersButton => 'Филтри';

  @override
  String get channelSearchFilterMenuTitle => 'Филтриране на резултатите';

  @override
  String get channelSearchFilterFromLabel => 'От конкретен човек';

  @override
  String get channelSearchFilterMentionsLabel => 'Споменава конкретен човек';

  @override
  String get channelSearchFilterHasLabel =>
      'Съдържа връзка, файл или вграждане';

  @override
  String get channelSearchFilterInLabel => 'В конкретен канал';

  @override
  String get channelSearchFilterDuringLabel => 'Изпратено на дата';

  @override
  String get channelSearchFilterBeforeLabel => 'Изпратено преди дата';

  @override
  String get channelSearchFilterAfterLabel => 'Изпратено след дата';

  @override
  String get channelSearchFilterPinnedLabel => 'Закачено или незакачено';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'По тип автор';

  @override
  String get channelSearchDateToday => 'Днес';

  @override
  String get channelSearchDateYesterday => 'Вчера';

  @override
  String get channelSearchTabMessages => 'Съобщения';

  @override
  String get channelSearchTabImages => 'Изображения';

  @override
  String get channelSearchTabPins => 'Закачени';

  @override
  String get channelSearchTabLinks => 'Линкове';

  @override
  String get channelSearchTabFiles => 'Файлове';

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
  String get channelHeaderSearchFilterDescFrom => 'потребител';

  @override
  String get channelHeaderSearchFilterDescMentions => 'потребител';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'връзка, вграждане, изображение, видео, звук, файл, стикер, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescOn => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescDuring => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescAfter => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescIn => 'канал';

  @override
  String get channelHeaderSearchFilterDescPinned => 'вярно или невярно';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'потребител, бот или уебхук';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'хост, например example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'част от името на прикачен файл';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'файлово разширение, напр. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'време или уместност';

  @override
  String get channelHeaderSearchFilterDescOrder => 'възх. или низх';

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
      other: '$countString резултата',
      one: '1 резултат',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Филтриране по потребител';

  @override
  String get channelDetailsSearchFilterByContent => 'Филтриране по съдържание';

  @override
  String get channelDetailsSearchSortBy => 'Сортиране на резултатите по';

  @override
  String get channelDetailsSearchIn => 'Търсене в';

  @override
  String get channelDetailsSearchEmptyTitle => 'Търсене в този разговор';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Въведете текст, автор или филтър за съдържание, за да намерите съобщения.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Съобщенията се индексират';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Опитайте отново скоро, след като търсенето завърши индексирането на този обхват.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Няма резултати';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Опитайте различни термини за търсене или филтри.';

  @override
  String get channelDetailsMembersOnline => 'Онлайн';

  @override
  String get channelDetailsMembersOffline => 'Офлайн';

  @override
  String get channelDetailsMemberYou => 'Ти';

  @override
  String get channelDetailsSearchUsersHint => 'Търсене на потребители';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Въведете, за да търсите членове';

  @override
  String get channelDetailsSearchUsersEmpty => 'Няма намерени потребители';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Няма налични потребители';

  @override
  String get channelDetailsDone => 'Готово';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Покажи съобщения, които съдържат:';

  @override
  String get channelDetailsRetry => 'Опитай отново';

  @override
  String get channelDetailsPinnedMessageTitle => 'Закачено съобщение';

  @override
  String get channelDetailsSearchResultTitle => 'Резултат от търсене';

  @override
  String get channelDetailsJumpToMessage => 'Към съобщението';

  @override
  String get channelDetailsUnpinMessage => 'Откачи съобщението';

  @override
  String get channelDetailsCopyMessageLink => 'Копирай линка към съобщението';

  @override
  String get channelDetailsCopyMessageId => 'Копирай ID на съобщението';

  @override
  String get channelDetailsMessageUnpinned => 'Съобщението е откачено';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Текуща общност';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Текущо DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Всички общности';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Само всички DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Всички DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Само отворените DM';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Отворени DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Всички DM + общности';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Отворени DM + общности';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Търсене само в текущата общност';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Търсене само в текущото DM';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Във всички общности, в които участваш в момента';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Само във всички твои DM досега';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Във всички твои DM досега';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Във всички отворени директни съобщения само';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Във всички отворени разговори с хора';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Във всички лични чатове, в които някога си бил + всички общности, в които си в момента';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Във всички отворени лични съобщения + всички общности, в които участваш';

  @override
  String get channelDetailsSearchSortNewest => 'Първо най-новите';

  @override
  String get channelDetailsSearchSortOldest => 'Първо най-старите';

  @override
  String get channelDetailsSearchSortRelevance => 'Най-подходящи';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Показване на най-новите съобщения първо';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Показване на най-старите съобщения първо';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Показване на най-подходящите съобщения първо';

  @override
  String get channelDetailsSearchContentImage => 'Качване на изображение';

  @override
  String get channelDetailsSearchContentVideo => 'Качване на видео';

  @override
  String get channelDetailsSearchContentAudio => 'Качване на аудио';

  @override
  String get channelDetailsSearchContentFile => 'Качване на файл';

  @override
  String get channelDetailsSearchContentLink => 'Линк';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Визуализация на линк или вграден елемент';

  @override
  String get channelDetailsSearchContentSticker => 'Стикер';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Само качени изображения';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Само качени видеоклипове';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Само качени аудиофайлове';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Всеки качен прикачен файл';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Въведен URL адрес в текста на съобщението';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Разпознати визуализации на линкове и вградени елементи, а не качени файлове';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Стикер, прикачен към съобщението';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count типа';
  }

  @override
  String get personalNotesTitle => 'Лични бележки';

  @override
  String get personalNotesSubtitle =>
      'Твоето лично пространство за мисли и напомняния';

  @override
  String groupDmWelcome(String displayName) {
    return 'Добре дошли в $displayName. Добавете приятели, за да стартирате групата.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Редактиране на групата';

  @override
  String get groupDmWelcomeAddFriends => 'Добавяне на приятели в групата';

  @override
  String get dmGroupInvites => 'Покани';

  @override
  String get groupDmEditTitle => 'Редактиране на групата';

  @override
  String get groupDmGroupName => 'Име на групата';

  @override
  String get groupDmMyGroup => 'Моята група';

  @override
  String get groupDmGroupNameMaxLength =>
      'Името на групата не може да надвишава 100 знака';

  @override
  String get groupDmGroupIcon => 'Икона на групата';

  @override
  String get groupDmUploadIcon => 'Качване на икона';

  @override
  String get groupDmChangeIcon => 'Смяна на икона';

  @override
  String get groupDmRemoveIcon => 'Премахване на икона';

  @override
  String get groupDmUpdated => 'Групата е актуализирана';

  @override
  String get groupDmUpdateFailed =>
      'Не успях да обновя групата. Опитай отново.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Анимираните икони не се поддържат. Използвай статично изображение.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Анимираните икони не се поддържат';

  @override
  String get groupDmIconFileTooLargeTitle => 'Файлът с иконата е твърде голям';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Иконата на файла е твърде голяма. Изберете файл, по-малък от $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Неподдържан формат на иконата';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Неподдържан тип файл.';

  @override
  String get groupDmInvalidImage => 'Невалидно изображение';

  @override
  String get groupDmInvalidImageBody =>
      'Изображението е невалидно. Опитай друго.';

  @override
  String get groupDmAddFriends => 'Добавяне';

  @override
  String get groupDmOrSendInvite => 'или изпрати покана на приятел:';

  @override
  String get groupDmGenerateInviteLink => 'Генериране на линк за покана';

  @override
  String get groupDmCreateInvite => 'Създаване';

  @override
  String get groupDmInviteExpires24Hours => 'Поканата ти изтича след 24 часа';

  @override
  String get groupDmAddFriendFailed =>
      'Този приятел не можа да бъде добавен към групата. Опитай отново.';

  @override
  String get groupDmGroupFull =>
      'Тази група е пълна. Премахни някого, преди да добавиш още хора.';

  @override
  String get groupDmRateLimited =>
      'Действаш твърде бързо. Изчакай малко и опитай отново.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Не успяхме да генерираме линк за покана. Опитай отново.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Не успяхме да създадем връзка за покана. Моля, опитайте отново.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Нямате разрешение да създавате покана в този канал.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Общността е достигнала лимита за покани.';

  @override
  String get groupDmCopyInviteFailed => 'Неуспешно копиране на линка за покана';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Само собственикът на групата може да управлява покани.';

  @override
  String get groupDmNoInvitesCreated => 'Няма създадени покани';

  @override
  String get groupDmLoadingInvites => 'Зареждане на покани...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Неуспешно зареждане на поканите. Опитай отново.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Да отмениш ли тази покана? Действието е необратимо.';

  @override
  String get groupDmInviteRevoked => 'Поканата е оттеглена';

  @override
  String get groupDmRemoveFromGroup => 'Премахване от групата';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Да се премахне ли $userName от групата?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Премахване';

  @override
  String get groupDmRemovedFromGroup => 'Премахнат от групата';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName все още е в групата. Опитай отново след малко.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Създадено от $name. Изтича след $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Това е началото на $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Изпрати съобщение на себе си';

  @override
  String channelComposerHint(String channelName) {
    return 'Съобщение в #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Съобщение до @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Съобщение до $groupName';
  }

  @override
  String get groupDmComposerHint => 'Група съобщения';

  @override
  String get composerHint => 'Изпрати съобщение';

  @override
  String get composerOpenExpressionPicker => 'Отвори избор на емотикони';

  @override
  String get composerShowKeyboard => 'Покажи клавиатурата';

  @override
  String get composerCloseAttachmentPanel =>
      'Затвори селектора за прикачени файлове';

  @override
  String get composerSendMessage => 'Изпрати съобщението';

  @override
  String get chatAttachmentPanelPhotos => 'Снимки';

  @override
  String get chatAttachmentPanelFiles => 'Файлове';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Необходим е достъп до фотоалбума';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Разрешете достъп до фотоалбума, за да разглеждате и прикачвате скорошни снимки и видеоклипове.';

  @override
  String get chatAttachmentLibraryPermissionSettings =>
      'Отваряне на настройките';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Тук се показват само снимките и видеоклиповете, които си избрал да споделиш.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Управление';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', изпращане';

  @override
  String get messageAccessibilityFailedSuffix => ', не успя да се изпрати';

  @override
  String get messageAccessibilityAttachmentSummary => 'прикачен файл';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count прикачени файла';
  }

  @override
  String get messageAccessibilityImageSummary => 'изображение';

  @override
  String get messageAccessibilityVideoSummary => 'видео';

  @override
  String get messageAccessibilityAudioSummary => 'аудио файл';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'стикер $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'файл $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'прикачен файл със спойлер';

  @override
  String get messageAccessibilityEmbedSummary => 'вграждане';

  @override
  String get messageAccessibilityEmptySummary => 'съобщение';

  @override
  String get personalNotesPrivateSpace => 'Твоето лично пространство';

  @override
  String get purgePersonalNotes => 'Изчистване на личните бележки';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Това ще изтрие завинаги всяко съобщение и прикачен файл от личните ви бележки. Това действие не може да бъде отменено.';

  @override
  String get purgePersonalNotesConfirmButton => 'Изчистване';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Изтрити $count съобщения от лични бележки';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Личните бележки вече са празни';

  @override
  String get purgePersonalNotesFailed =>
      'Не успяхме да изчистим личните бележки';

  @override
  String get userSettingsGroupYourAccount => 'Вашият профил';

  @override
  String get userSettingsGroupBilling => 'Плащане';

  @override
  String get userSettingsGroupApplication => 'Приложение';

  @override
  String get userSettingsGroupDeveloper => 'Разработчик';

  @override
  String get userSettingsGroupStaffOnly => 'Само за екипа';

  @override
  String get userSettingsSearchPlaceholder => 'Търсене на настройки...';

  @override
  String get userSettingsSearchClear => 'Изчистване на търсенето';

  @override
  String get userSettingsSearchNoResults => 'Няма намерени настройки';

  @override
  String get userSettingsCopyLinkToSection => 'Копирай линка към секцията';

  @override
  String get userSettingsCopyLinkToPage => 'Копирай линка към страницата';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Страница $productName';
  }

  @override
  String get userSettingsNavProfile => 'Профил';

  @override
  String get userSettingsNavSecurityLogin => 'Сигурност и влизане';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Подаръци';

  @override
  String get giftSettingsClaimAccountTitle => 'Заяви акаунта си';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Поискай акаунта си, за да осребриш или управляваш кодове за подаръци Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Осребряване на подарък';

  @override
  String get giftSettingsRedeemDescription =>
      'Въведете код за подарък, за да осребрите Plutonium за вашия акаунт.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Въведи код за подарък…';

  @override
  String get giftSettingsRedeemButton => 'Осребряване';

  @override
  String get giftSettingsRedeemSuccess =>
      'Подаръкът е успешно осребрен. Насладете се на Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Закупени подаръци';

  @override
  String get giftSettingsPurchasedDescription =>
      'Управлявайте закупените си кодове за подарък Plutonium. Споделете URL адреса на подаръка с някого специален или го осребрете за себе си!';

  @override
  String get giftSettingsEmptyTitle => 'Все още няма подаръци';

  @override
  String get giftSettingsEmptyDescription =>
      'Купете Plutonium подарък от раздела Plutonium, за да го споделите с приятели.';

  @override
  String get giftSettingsGoToPlutonium => 'Отиди в Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Неуспешно зареждане на инвентара с подаръци';

  @override
  String get giftSettingsLoadFailedDescription => 'Опитай отново по-късно.';

  @override
  String get giftSettingsTryAgain => 'Опитай отново';

  @override
  String get giftSettingsGiftUrl => 'URL адрес на подаръка';

  @override
  String get giftSettingsCopy => 'Копирай';

  @override
  String get giftSettingsCopied => 'Копирано';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Закупен $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Получено на $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Получено от $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Този подарък е осребрен';

  @override
  String get giftSettingsRedeemForYourself => 'Осребри за себе си';

  @override
  String get giftSettingsShareWithFriend => 'Сподели с приятел';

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
  String get premiumMonthly => 'Месечно';

  @override
  String get premiumYearly => 'Годишно';

  @override
  String get premiumBuyGift => 'Купи подарък';

  @override
  String get premiumScrollPrompt =>
      'Превъртете надолу, за да видите всички предимства на Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Безплатно срещу Plutonium';

  @override
  String get premiumFreeColumn => 'Безплатно';

  @override
  String get premiumGiftBannerOne =>
      'Имаш нов код за подарък, който те очаква!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Имате $count нови кода за подаръци, които ви очакват!';
  }

  @override
  String get premiumViewGifts => 'Преглед на подаръците';

  @override
  String get premiumReadyToUpgrade => 'Готов ли си за надграждане?';

  @override
  String get premiumReadyToBuyGift => 'Готов ли си да купиш подарък?';

  @override
  String get premiumManageSubscription => 'Управление на абонамента';

  @override
  String get premiumRedeemGiftCode => 'Осребряване на код за подарък';

  @override
  String get premiumGiftBadge => 'Подарък';

  @override
  String get premiumCancelSubscriptionTitle => 'Да откажеш ли абонамента?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Запазваш предимствата си до следващата дата на подновяване, след което имаш 3-дневен гратисен период, за да се абонираш отново и да запазиш историята си като абонат.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Отказ от абонамент';

  @override
  String get premiumPurchaseHistoryTitle => 'История на покупките';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Вашите скорошни фактури. За да промените начина на плащане на абонамента си, добавете или изберете такъв в портала за фактуриране и го направете основен.';

  @override
  String get premiumManagePaymentMethods => 'Управление на методите за плащане';

  @override
  String get premiumSelfServeRefundButton =>
      'Възстановяване на последната покупка';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'С покупката приемаш <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>.',
      'terms': 'С покупката приемаш <terms>Условията за ползване</terms>.',
      'other':
          'С покупката приемаш <privacy>Политиката за поверителност</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'С покупката си прие <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>.',
      'terms': 'С покупката си прие <terms>Условията за ползване</terms>.',
      'other':
          'С покупката си прие <privacy>Политиката за поверителност</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Общи условия</terms> и <privacy>Политика за поверителност</privacy>',
      'terms': '<terms>Общи условия</terms>',
      'other': '<privacy>Политика за поверителност</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Активно до $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Анулиране';

  @override
  String premiumCancelsOn(String date) {
    return 'Анулиране на $date. Предимствата остават активни дотогава.';
  }

  @override
  String get premiumReactivateSubscription => 'Активиране отново';

  @override
  String premiumGiftedUntil(String date) {
    return 'Подарено до $date. Не се подновява автоматично.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Времето на подаръка ви изтече. Абонирайте се, за да запазите Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Ще бъдете таксувани сега. Остатъчното ви безплатно време ще бъде добавено след платената ви услуга, така че няма да загубите нищо.';

  @override
  String get premiumComparisonFeatureColumn => 'Функция';

  @override
  String get premiumDisclaimerRefund =>
      'Възстановяване на суми със самообслужване до 3 дни след плащането, веднъж на всеки 30 дни. Възстановяването на сумата за абонамент го анулира. Купувачите от ЕС/ЕИП се отказват от 14-дневното право на отказ при плащането, за да получат незабавен достъп до съдържанието. Използвай бутона за възстановяване в приложението вместо оспорване на трансакция. Оспорванията могат трайно да ограничат акаунта ти. Stripe обработва плащането сигурно. Никога не виждаме пълния номер на картата ти.';

  @override
  String get premiumTermsOfService => 'Общи условия';

  @override
  String get premiumPrivacyPolicy => 'Политика за поверителност';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Неуспешно стартиране на плащането';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Нещо се обърка при стартирането на плащането. Опитай отново след малко.';

  @override
  String get premiumPlanUnavailable =>
      'Този план не е наличен. Свържи се с поддръжката.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Този план не е наличен. Свържи се с администраторите на тази инстанция.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Цените в тази версия на приложението са малко по-високи, защото $percent от всяко плащане отиват за разходите по разпространението му.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Завършване на плащането';

  @override
  String get premiumCompletePaymentBody =>
      'Сега ще бъдете пренасочени към Stripe, за да завършите плащането. Върнете се във Fluxer, след като сте готови.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Избери начин на плащане';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Платете с Pix автоматично, за да разрешите повтарящи се такси директно от вашата бразилска банка. Или изберете използване на карта, за да въведете кредитна карта на следващия екран на Stripe.';

  @override
  String get premiumUsePix => 'Използвай Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Платете с UPI, за да настроите съвместим с RBI електронен мандат от вашата индийска банка. Или изберете „Използване на карта“, за да въведете кредитна карта на следващия екран на Stripe.';

  @override
  String get premiumUseUpi => 'Използвай UPI';

  @override
  String get premiumUseCard => 'Използвай карта';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Неуспешно отваряне на портала за плащане';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Нещо се обърка при отварянето на портала за таксуване. Опитай отново след малко.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Вече си Визионер';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Визионер вече включва постоянен достъп, така че не е необходим абонамент с периодично плащане. Все още можеш да купуваш подаръци за други.';

  @override
  String get premiumExistingSubscriptionTitle => 'Вече имаш абонамент';

  @override
  String get premiumExistingSubscriptionBody =>
      'Открихме съществуващ абонамент за Fluxer Plutonium за този акаунт. Управлявайте го в защитения портал за плащания, за да актуализирате данните за плащане или да проверите статуса на подновяване. Ако току-що сте платили, изчакайте минута и отворете отново тази страница.';

  @override
  String get premiumPurchasesDisabledTitle => 'Покупките не са достъпни';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Покупки са деактивирани за този акаунт. Свържете се с $supportEmail, ако смятате, че това е грешка.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Покупки са деактивирани за този акаунт. Свържете се с администраторите на тази инстанция, ако смятате, че това е грешка.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Поискай акаунта си, за да закупиш Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Трябва да потвърдите имейла си, преди да можете да закупите Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Общности';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Лимит на знаците в съобщението';

  @override
  String get premiumPerkFileUploadSize => 'Размер на качваните файлове';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Използване на анимирани емоджита';

  @override
  String get premiumPerkVideoQuality => 'Качество на видеото';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Анимирани аватари и банери на профили';

  @override
  String get premiumPerkEarlyAccess => 'Ранен достъп до нови функции';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'До 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly или $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'или';

  @override
  String get storePlutoniumManageHeading => 'Твоят абонамент';

  @override
  String get storePlutoniumCompareProfile => 'Отделен профил за всяка общност';

  @override
  String get storePlutoniumCompareBadge => 'Значка на абонат в профила ви';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Фонове за видеообаждания, които можете да запазвате';

  @override
  String get storePlutoniumCompareCommunities =>
      'Общности, към които можете да се присъедините';

  @override
  String get storePlutoniumCompareCharacters => 'Символи в едно съобщение';

  @override
  String get storePlutoniumCompareUpload =>
      'Най-големият файл, който можете да качите';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Използвайте анимирани емоджита в съобщенията';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Използвайте персонализирани емоджита и стикери във всяка общност';

  @override
  String get storePlutoniumCompareAvatar =>
      'Анимиран аватар и банер на профила';

  @override
  String get storePlutoniumCompareThemes =>
      'Персонализирани теми за приложението';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Научете повече за Visionary.';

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
      'Персонализирани емоджита и стикери във всеки чат';

  @override
  String get storePlutoniumHighlightProfile =>
      'Анимиран профил, значка и избран 4-цифрен номер';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Отделен профил за всяка общност';

  @override
  String get storePlutoniumHighlightsMore => 'И още';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Автоматично се подновява през Google Play, докато не го анулирате.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Автоматично се подновява през App Store, докато не го анулирате.';

  @override
  String get storePlutoniumAppleEula =>
      'Стандартните условия за ползване на Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Възстановяване на покупките';

  @override
  String get storePlutoniumRestoreDone =>
      'Абонаментът ти за Plutonium е възстановен.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Няма абонамент за Plutonium за възстановяване за този Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Покупките не можаха да бъдат възстановени. Опитай отново след малко.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Вече имате абонамент за Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account на това устройство вече плаща за Plutonium на друг акаунт във Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium не беше добавен';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store потвърди покупката ти, но Plutonium не можа да бъде добавен към този акаунт. Докосни „Възстановяване на покупките“, за да опиташ отново, или се свържи с поддръжката, ако пак не работи.';

  @override
  String get storePlutoniumWaiting =>
      'Покупката е получена. Plutonium ще се покаже тук, след като се активира.';

  @override
  String get storePlutoniumApprovalPending =>
      'Покупката ти чака одобрение. Plutonium ще бъде добавен към акаунта ти, след като бъде одобрена.';

  @override
  String get storePlutoniumLoadFailed =>
      'Плановете за Plutonium не можаха да се заредят. Провери връзката си и опитай отново.';

  @override
  String get storePlutoniumRetry => 'Опитай отново';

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
      'Visionary вече включва постоянен достъп, така че не е необходим повтарящ се абонамент.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Табло за поверителност';

  @override
  String get userSettingsNavAuthorizedApps => 'Оторизирани приложения';

  @override
  String get userSettingsNavBlockedUsers => 'Блокирани потребители';

  @override
  String get userSettingsNavLinkedDevices => 'Свързани устройства';

  @override
  String get userSettingsNavConnections => 'Връзки';

  @override
  String get userSettingsNavLookAndFeel => 'Визия и усещане';

  @override
  String get userSettingsNavAccessibility => 'Достъпност';

  @override
  String get userSettingsNavChat => 'Чат';

  @override
  String get userSettingsNavAudioAndVideo => 'Аудио и видео';

  @override
  String get userSettingsNavShortcuts => 'Клавишни комбинации';

  @override
  String get audioAndVideoAudioSectionTitle => 'Аудио';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Настройте микрофона, високоговорителите и обработката на гласа си.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Видео';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Настройте качеството на вашата камера и споделяне на екрана.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Поведение по време на разговор';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Контролирайте подканите за потвърждение по време на гласови и видео разговори.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Входно устройство';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Изходно устройство';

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
  String get audioAndVideoDefaultDeviceLabel => 'По подразбиране';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Използвай високоговорител';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Когато е изключено, аудиото се възпроизвежда през слушалката или свързаните слушалки.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Сила на входния звук';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Сила на изходния звук';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Обработка на глас';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Фокусиран глас';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Препоръчително. Изчиства звука от микрофона ти за ясна реч.';

  @override
  String get audioAndVideoDirectInputLabel => 'Директен вход';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Изпраща звука ти без промени. Най-добре е, ако използваш външен аудио софтуер.';

  @override
  String get audioAndVideoCustomProfileLabel => 'По избор';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Настрой всяка опция ръчно: потискане на шума, потискане на ехото и усилване.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Потискане на шума';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Няма';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Потискане на ехото';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Автоматичен контрол на усилването';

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
  String get audioAndVideoMicTestSectionTitle => 'Тест на микрофон';

  @override
  String get audioAndVideoMicTestStartLabel =>
      'Стартиране на тест на микрофона';

  @override
  String get audioAndVideoMicTestStopLabel => 'Спиране на теста на микрофона';

  @override
  String get audioAndVideoCameraLabel => 'Камера';

  @override
  String get audioAndVideoMirrorCameraLabel =>
      'Огледално изображение на камерата';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Качество на камерата';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Качество на споделяне на екрана';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Кадрова честота';

  @override
  String get audioAndVideoFrameRate15Label => '15 кадъра/сек';

  @override
  String get audioAndVideoFrameRate30Label => '30 кадъра/сек';

  @override
  String get audioAndVideoFrameRate60Label => '60 кадъра в секунда';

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
      'Не питай, когато скривам камерата си';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Не питай, когато скривам споделянето на екрана си';

  @override
  String get userSettingsNavNotifications => 'Известия';

  @override
  String get notificationsGeneralSectionTitle => 'Общи';

  @override
  String get notificationsEnableNotificationsLabel => 'Включване на известията';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Получавай известия, когато получаваш съобщения. Може да се наложи да разрешиш известията за $productName в настройките на устройството си. За настройки за отделен канал или общност отвори настройките за известия от менюто на общността.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Включване на известия на работния плот';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Използва центъра за известия на операционната система. За настройки за отделен канал или общност щракни с десния бутон върху иконата на общността и отвори настройките за известия.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Време на неактивност преди push известия';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName избягва да изпраща push известия до мобилните ти устройства, докато си пред компютъра. Избери колко време трябва да си неактивен на компютъра, преди да получаваш push известия.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Предпочитания за споменаване';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Предпочитания за споменаване при отговор';

  @override
  String get notificationsMentionNoPreferenceName => 'Без предпочитания';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName =>
      'Предпочитам @споменаване';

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
      'Предпочитам без @споменаване';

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
  String get notificationsTtsSectionTitle => 'Известия с текст към говор';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Включване на възпроизвеждането на говор с /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Нека /tts прочете съобщението ти на глас. Изключването на настройката запазва тези команди като обикновен текст.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Регулирайте скоростта на възпроизвеждане в ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Достъпност';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Автоматично четене на съобщения';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Преобразува входящото съдържание в говор, независимо дали идва от /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Всеки канал';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Всяко входящо съобщение да се произнася, независимо кой канал е отворен.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Само в активния канал';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Чете само канала, който гледаш. Четенето те следва между каналите.';

  @override
  String get notificationsTtsModeNeverName => 'Никога автоматично';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Не чете нищо, освен ако някой не пусне /tts ръчно.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Прочитане на всички съобщения на глас';

  @override
  String get notificationsSoundsSectionTitle => 'Звуци';

  @override
  String get notificationsMasterVolumeLabel => 'Обща сила на звука';

  @override
  String get notificationsMasterVolumeDescription =>
      'Задава нивото на всеки звуков ефект. Настройките за отделни звуци игнорират това.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Възстановяване на силата на звука по подразбиране';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Изключване на всички звуци за известия';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Съществуващите ти настройки за звук на известията ще бъдат запазени.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Покажи повече звукови ефекти';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Покажи по-малко звукови ефекти';

  @override
  String get notificationsPreviewSound => 'Преглед на звука';

  @override
  String get notificationsPerSoundVolumeTitle =>
      'Сила на звука за отделни звуци';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Задай персонализирана сила на звука за отделни звуци. Звуците без персонализирана настройка следват общата сила на звука.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Активни персонализирани настройки за силата на звука: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Следване на основния • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Нулиране на $label до общата сила на звука';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Нулиране на всички персонализирани настройки';

  @override
  String notificationsMuteSound(String label) {
    return 'Изключване на звука за $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Включване на звука за $label';
  }

  @override
  String get notificationsSoundMessage => 'Известия за съобщения в общности';

  @override
  String get notificationsSoundDirectMessage =>
      'Известия за директни съобщения';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Известия за съобщения от текущия канал';

  @override
  String get notificationsSoundMute => 'Изключване на микрофона в гласов чат';

  @override
  String get notificationsSoundUnmute => 'Включване на микрофона в гласов чат';

  @override
  String get notificationsSoundDeaf => 'Изключване на звука в гласов чат';

  @override
  String get notificationsSoundUndeaf => 'Включване на звука в гласов чат';

  @override
  String get notificationsSoundUserJoin =>
      'Потребител се присъединява към канала';

  @override
  String get notificationsSoundUserLeave => 'Потребител напуска канала';

  @override
  String get notificationsSoundUserMove => 'Потребителят премести канала';

  @override
  String get notificationsSoundViewerJoin =>
      'Зрител се присъединява към потока';

  @override
  String get notificationsSoundViewerLeave => 'Зрител напуска потока';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Гласовата връзка е прекъсната';

  @override
  String get notificationsSoundIncomingRing => 'Входящо повикване';

  @override
  String get notificationsSoundCameraOn => 'Камерата е включена';

  @override
  String get notificationsSoundCameraOff => 'Камерата е изключена';

  @override
  String get notificationsSoundScreenShareStart =>
      'Споделянето на екрана започва';

  @override
  String get notificationsSoundScreenShareStop => 'Споделянето на екрана спира';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Не успяхме да актуализираме времето за изчакване на push известията. Опитайте отново.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Не успях да актуализирам предпочитанията за споменаване. Опитайте отново.';

  @override
  String get notificationsPermissionDeniedTitle => 'Известията са блокирани';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Не успяхме да активираме известията. Разрешете разрешения за известия, за да продължите.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Доставчик на push известия';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Дистрибутор';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Не е избран';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Избор на дистрибутор';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Промяна на дистрибутора на push известия';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Шлюз';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Препредаване Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Използва се';

  @override
  String get notificationsPushDeliveryRelayOff => 'Изкл';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Не се използва';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Препредаване на push известия';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider доставя push известия само през собствената си услуга, затова известията за това устройство минават през препредаването на Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Използване на push препредаването на Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Изключването премахва push регистрацията на това устройство и то спира да получава push известия.';

  @override
  String get pushRelayConsentTitle => 'Препредаване на push известия';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider доставя push известия само през собствената си услуга, затова известията за това устройство минават през препредаването на Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Приемете ';

  @override
  String get pushRelayConsentNoticeLink =>
      'декларацията за поверителност на push препредаването';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', за да включите push известията на това устройство. Приемането е нужно само веднъж на устройство.';

  @override
  String get pushRelayConsentAgree => 'Приемам и продължавам';

  @override
  String get pushRelayConsentDecline => 'Не сега';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Език и време';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Език на интерфейса';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Изберете езика, който ще се използва в цялото приложение';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Формат на часа';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Избери как да се показват часовете в приложението';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Избор на формат за час';

  @override
  String get languageAndTimeTimeFormatAuto => 'Автоматично';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-часов';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-часов';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Час според езика на приложението: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Час според настройките на системата: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Използване на езиковите настройки на системата за формат на часа';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Неуспешно обновяване на формата за час';

  @override
  String get userSettingsNavDefaultApps => 'Приложения по подразбиране';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Уеб браузър';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Изберете кой браузър да се отваря, когато докоснете връзка.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Ако дадено приложение е инсталирано за даден сайт, връзките ще се отварят първо в него.';

  @override
  String get defaultAppsWebBrowserInApp => 'Вграден браузър';

  @override
  String get defaultAppsWebBrowserExternal => 'Външен браузър';

  @override
  String get userSettingsNavAppIcon => 'Икона на приложението';

  @override
  String get appIconSectionTitle => 'Икона на приложението';

  @override
  String get appIconSectionDescription =>
      'Изберете коя икона да се показва на началния ви екран.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Избери коя икона да се показва на началния ти екран. Смяната на иконата рестартира приложението.';

  @override
  String get appIconAndroidChangeTitle => 'Смяна на иконата на приложението?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer ще се рестартира, за да приложи новата икона на началния екран.';

  @override
  String get appIconAndroidChangeConfirm => 'Смяна на икона';

  @override
  String get appIconOptionDefault => 'По подразбиране';

  @override
  String get appIconOptionStarfield => 'Звездно поле';

  @override
  String get appIconOptionSweden => 'Швеция';

  @override
  String get appIconOptionGreyscale => 'Сиви тонове';

  @override
  String get appIconOptionRainbow => 'Дъга';

  @override
  String get appIconOptionWaves => 'Вълни';

  @override
  String get appIconOptionChromaticAberration => 'Хроматична аберация';

  @override
  String get appIconOptionDefaultBrutalist => 'Бруталистична';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Бруталистична в сиви тонове';

  @override
  String get appIconUnsupported =>
      'Смяната на иконата на приложението не е налична на това устройство.';

  @override
  String get userSettingsNavAdvanced => 'Разширени';

  @override
  String get advancedPerformanceReportingTitle =>
      'Докладване на производителността';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Помогни на Fluxer да оправя грешки в това приложение, като споделяш данни за сривове и производителност. По подразбиране това е изключено.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Изпращане на отчети за сривове и производителност';

  @override
  String get advancedCrashReportingDescription =>
      'Отчетите отиват в системата за проследяване на грешки на Fluxer, дори когато си влязъл в друга инстанция. Те са свързани със случаен идентификатор за тази инсталация и не съдържат идентификатора на акаунта ти, имена на инстанции или съдържание на съобщения.';

  @override
  String get observabilityReportingConsentTitle =>
      'Помогни да оправим сривовете';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer се затвори неочаквано. Изпращането на отчет за срив ни помага да открием и оправим проблема по-бързо.';

  @override
  String get observabilityReportingConsentBody =>
      'Отчетите съдържат дневници на сривове, грешки, данни за производителността, времена на мрежовите заявки и екраните и докосванията, довели до проблема, свързани със случаен ID за тази инсталация. Те никога не съдържат съдържание на съобщения и отиват само в собствената система за проследяване на грешки на Fluxer. Можеш да изключиш това по всяко време.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'За да го включиш по-късно, отвори Настройки → Разширени → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Изпращане на отчети за сривове';

  @override
  String get observabilityReportingConsentDecline => 'Не питай отново';

  @override
  String get observabilityReportingConsentNotNow => 'Не сега';

  @override
  String get advancedSettingsConfigure => 'Конфигуриране';

  @override
  String get advancedSettingsCategoryPrivacy => 'Поверителност';

  @override
  String get advancedSettingsCategoryAppearance => 'Външен вид';

  @override
  String get advancedSettingsCategoryAccessibility => 'Достъпност';

  @override
  String get advancedSettingsCategoryChat => 'Чат';

  @override
  String get advancedSettingsCategoryMedia => 'Медия';

  @override
  String get advancedSettingsCategoryVoice => 'Глас';

  @override
  String get advancedSettingsCategoryDeveloper => 'Разработчик';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Разрешаване на избиране на текст';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Позволява избиране на текст в приложението';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Активиране на миниатюри при превъртане на видео';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Миниатюра или кадър на живо при превъртане на видео';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Хаптична обратна връзка';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Вибрационна обратна връзка при докосване и действия. Няма да се синхронизира между устройствата.';

  @override
  String get advancedSettingShowNekoLabel => 'Показване на Неко';

  @override
  String get advancedSettingShowNekoDescription =>
      'Котето Неко, което гони курсора ти';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Покажи Неко в полето за въвеждане на чат';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Анимация при мащабиране при стартиране';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Намали мащаба на логото при излизане от началния екран';

  @override
  String get advancedSettingSplashQuotesLabel => 'Цитати на началния екран';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Показва случаен цитат на началния екран. Не се синхронизира между устройствата.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Подсказки за клавиатурата';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Показване на клавишните комбинации в подсказките';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Поведение при присъединяване към гласов канал';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Потвърждение или двойно щракване при присъединяване към гласов канал в общност';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Изискване на двойно щракване за присъединяване към гласови канали';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Потвърждаване преди присъединяване към гласови канали';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Автоматично изпращане на GIF файлове при избиране';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Автоматично изпращане на GIF файлове от селектора без потвърждение';

  @override
  String get advancedSettingMediaButtonsLabel => 'Медийни бутони';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Персонализиране на бутоните и индикаторите върху прикачените файлове и вградените елементи';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Качване на прикачените файлове преди изпращане';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Качването на прикачените файлове започва веднага след добавянето им в полето за съобщение';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Премахване на параметри за проследяване от URL адреси';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Автоматично премахване на параметри за проследяване от URL адресите в съобщенията, които изпращаш';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Доверяване на всички външни линкове';

  @override
  String get advancedSettingSearchEnginesLabel => 'Търсачки';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Конфигуриране на търсачките, които се използват за избрания текст';

  @override
  String get advancedSettingTranslatorsLabel => 'Преводачи';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Конфигуриране на услугите за превод, използвани за избрания текст';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Търсене по изображение';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Доставчици за търсене по изображение';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Лента с действия за съобщения';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Персонализиране на лентата с действия, която се показва при задържане на курсора върху съобщения';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Автоматично довършване на изрази';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Избери какво се показва, когато напишеш двоеточие в полето за съобщение';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Бутони за въвеждане на съобщения';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Избери кои бутони да се показват в полето за съобщения';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Превъртане до долу при изпращане на съобщение';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Избери какво да се случва с чата, след като изпратиш съобщение';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Пропускане на потвърждението за „Маркирай всички като прочетени“';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Маркира веднага всички непрочетени канали във входящите като прочетени, без да пита за потвърждение';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Скрий заглушените канали по подразбиране';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Скриване на заглушени канали от страничните ленти на общностите';

  @override
  String get advancedSettingShowGifIndicatorLabel =>
      'Показване на индикатор за GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Показване на индикатор за изтичане на прикачен файл';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Показване на бутон за изтриване';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Показване на бутон за изтегляне';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Показване на бутон за потискане на вградени елементи';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Показване на лентата с действия за съобщения';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Показване само на бутона \"Още\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Показване на бързи реакции';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Разгъване при натискане на Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Показване на стандартни емоджита в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Показване на персонализирани емоджита в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Показване на стикери в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowGifsButtonLabel =>
      'Показване на бутона за GIF файлове';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Показване на бутона за стикери';

  @override
  String get advancedSettingShowEmojiButtonLabel =>
      'Показване на бутона за емоджита';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Показване на бутона за изпращане';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Показване на известия за нови устройства';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Показване на подкана при нови аудиоустройства';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Управление на силата на звука по връзки';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Показване на плъзгачи за силата на звука на участниците за всяко устройство в гласовите менюта';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Поведение при предварителен преглед на споделянето на екрана';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Преглед, изскачащ прозорец и поведение на миниатюрите на стрийма';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Кодек за споделяне на екран';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Видеокодек за споделяне на екрана';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Автоматично (препоръчително)';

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
      'Пауза на прегледа на споделения от мен екран във фонов режим';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Скрий миниатюрата за предварителен преглед на моя поток';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Включване на режим за разработчици';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Включване на режим за разработчици';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Търсачка по подразбиране';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Избери коя търсачка да се използва по подразбиране при търсене на избран текст.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'Вградени търсачки';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Активирай или деактивирай вградените търсачки. Активираните търсачки се показват в контекстното меню на съобщението, когато е избран текст.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Персонализирани търсачки';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Добавете собствени търсачки с персонализиран URL шаблон. Използвайте „$query“ като заместител на текста за търсене.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Добавяне на търсачка';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Активирай поне една търсачка по-долу.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Премахване на търсачка';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'Преводач по подразбиране';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Избери кой преводач да се използва по подразбиране при превод на избран текст.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Вградени преводачи';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Активирай или деактивирай вградените преводачи. Активираните преводачи се показват в контекстното меню на съобщението, когато е избран текст.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Персонализирани преводачи';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Добавете свои собствени преводачи с персонализиран URL шаблон. Използвайте \'$query\' като заместител на текста за превод.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Добавяне на преводач';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Активирай поне един преводач по-долу.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Премахване на преводача';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Търсене по изображение по подразбиране';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Избери коя услуга за обратно търсене на изображения да се използва по подразбиране, когато търсиш изображение.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Вградено търсене по изображение';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Включи или изключи вградените услуги за търсене по изображение. Включените услуги се показват в опциите на изображенията.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Персонализирано търсене по изображение';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Добавете свои собствени доставчици за търсене по изображение с персонализиран шаблон за URL адрес. Използвайте \'$url\' като заместител на URL адреса на изображението.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Добавяне на търсене по изображение';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Търсене с $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Превод с $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Активирай поне един доставчик на обратно търсене на изображения по-долу.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Премахване на обратно търсене на изображения';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Добавяне на търсачка';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Редактиране на търсачка';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Добавяне на доставчик на преводи';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Редактиране на доставчик на преводи';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Добавяне на търсачка по изображение';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Редактиране на търсачка по изображение';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Име';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL шаблон';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Моята търсачка';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Моят преводач';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Моето търсене по изображение';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Използвайте \'$query\', където трябва да се постави текстът за търсене.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Използвайте „$query“, където трябва да се постави текстът за превод.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Използвайте \'$url\', където трябва да се постави URL адресът на изображението.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Името е задължително.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Изисква се URL шаблон.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL шаблонът трябва да съдържа плейсхолдъра „$query“.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL шаблонът трябва да съдържа плейсхолдър \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL шаблонът трябва да е валиден URL адрес.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Добавяне';

  @override
  String get advancedSettingEditSearchProviderAction => 'Редактиране';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Премахване';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Сигурни ли сте, че искате да премахнете $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Приложения';

  @override
  String get userSettingsNavAppLogs => 'Дневници на приложението';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Политика за поверителност на приложението Fluxer';

  @override
  String get userSettingsTitle => 'Настройки';

  @override
  String get userSettingsCopyAppInfo =>
      'Копиране на информацията за приложението';

  @override
  String get userSettingsNavDeveloperTools => 'Инструменти за разработчици';

  @override
  String get userSettingsNavLimitsConfig => 'Конфигурация на лимити';

  @override
  String get userSettingsNavFeatureFlags => 'Знамена на функции';

  @override
  String get userSettingsNavHelp => 'Помощ и поддръжка';

  @override
  String get userSettingsNavWhatsNew => 'Какво ново';

  @override
  String get userSettingsJoinFluxerLabs => 'Присъединете се към Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Изпрати отзив';

  @override
  String get userSettingsNavAppLicenses => 'Лицензи на приложения';

  @override
  String get userSettingsAppLicensesDescription =>
      'Софтуер с отворен код, използван от това приложение. Това приложение е изградено с Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Не успяхме да заредим лицензите за приложенията.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лиценза',
      one: '1 лиценз',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Изход';

  @override
  String get userSettingsLogOutConfirmTitle => 'Да излезеш ли?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Можеш да влезеш отново по всяко време.';

  @override
  String get quickSwitcherTabSearch => 'Търсене';

  @override
  String get quickSwitcherTabFriends => 'Приятели';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Търсене на канали, хора или общности';

  @override
  String get quickSwitcherSearchFriends => 'Търсене на приятели';

  @override
  String get quickSwitcherNoMatchesFound => 'Няма намерени съвпадения';

  @override
  String get quickSwitcherEmptyHint =>
      'Опитай с друго име или използвай префиксите @ / # / ! / *, за да филтрираш резултатите.';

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
  String get quickSwitcherSectionPeople => 'Хора';

  @override
  String get quickSwitcherSectionTextChannels => 'Текстови канали';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Гласови канали';

  @override
  String get quickSwitcherSectionCommunities => 'Общности';

  @override
  String get quickSwitcherHomeLabel => 'Начало';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Директни съобщения';

  @override
  String get quickSwitcherUserSettingsLabel => 'Потребителски настройки';

  @override
  String get quickSwitcherNotificationsLabel => 'Известия';

  @override
  String get quickSwitcherBookmarksLabel => 'Отметки';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Премахване на отметката';

  @override
  String get savedMessagesAddedToast => 'Добавено към отметки';

  @override
  String get savedMessagesRemovedToast => 'Премахнато от отметки';

  @override
  String get quickSwitcherMentionsLabel => 'Споменавания';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Все още нямаш приятели';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Добави приятел, за да започнеш.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Няма приятели, които да отговарят на търсенето';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Опитай с друго име.';

  @override
  String get uiClose => 'Затвори';

  @override
  String get chatJumpToBottom => 'Премини към дъното';

  @override
  String get chatUnreadDividerNew => 'Нови';

  @override
  String get uiConfirm => 'Потвърди';

  @override
  String get uiUnderstood => 'Разбрано';

  @override
  String get uiLoading => 'Зареждане';

  @override
  String get uiSearch => 'Търсене';

  @override
  String get uiStartCall => 'Започване на разговор';

  @override
  String get uiStartVideoCall => 'Започване на видеоразговор';

  @override
  String get uiPlay => 'Пусни';

  @override
  String get uiPause => 'Пауза';

  @override
  String get uiDownload => 'Изтегляне';

  @override
  String get uiMoreActions => 'Още действия';

  @override
  String get uiUnsavedChanges => 'Незапазени промени';

  @override
  String get uiReset => 'Нулиране';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Отваряне на палитрата с цветове';

  @override
  String get uiSelectPlaceholder => 'Избери';

  @override
  String get uiSearchPlaceholder => 'Търсене';

  @override
  String get uiNoOptionsFound => 'Не са намерени опции';

  @override
  String get uiDismissNotification => 'Затвори известие';

  @override
  String get uiColorPickerTitle => 'Избор на цвят';

  @override
  String get mentionConfirmTitle => 'Споменаване на всички?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Това ще извести $count членове. Да продължим?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Това ще уведоми $count онлайн членове. Продължаване?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Това ще извести $count членове с ролята $roleName. Да продължим?';
  }

  @override
  String get mentionConfirmButton => 'Споменаване';

  @override
  String get composerEmojiUnavailable =>
      'Не можеш да използваш този емотикон тук.';

  @override
  String get instanceUrlLabel => 'URL на инстанцията';

  @override
  String get instanceUrlPlaceholder =>
      'Въведете URL на инстанцията (напр. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Използвайте fluxer.com за официалния инстанс или точния URL адрес на самохостван инстанс.';

  @override
  String get resetToDefaultInstance => 'Възстановяване до Fluxer';

  @override
  String get instanceConnect => 'Свързване';

  @override
  String get instanceConnecting => 'Свързване…';

  @override
  String get instanceConnectFailed => 'Неуспешно свързване към инстанция';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Не успяхме да се свържем с $domain. Опитай отново.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Не успяхме да прочетем конфигурацията на тази инстанция. Провери адреса и опитай отново.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Тази инстанция е твърде стара за това приложение. Помоли администратора на $domain да обнови Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain използва по-нова версия на Fluxer от това приложение. Обнови приложението и опитай отново.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain не използва защитена връзка (https). Fluxer се свързва през http само с инстанции в локалната ти мрежа.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Тази инстанция не може да се използва';

  @override
  String get instanceCompatibilityRetry => 'Опитай отново';

  @override
  String get instanceCompatibilityUpdateApp => 'Актуализиране на приложението';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Провери страницата за състоянието за новини.';

  @override
  String get instanceCompatibilityStatusPageLink => 'страница за състоянието';

  @override
  String get recentInstances => 'Последни инстанции';

  @override
  String removeRecentInstance(String domain) {
    return 'Премахни $domain от последните инстанции';
  }

  @override
  String get instanceSheetTitle => 'Свързване към инстанция';

  @override
  String get changeInstance => 'Промяна';

  @override
  String get instanceConnectionRequired =>
      'Свържете се с инстанцията, за да влезете';

  @override
  String get guildNavbarDirectMessages => 'Директни съобщения';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Разгледай общности';

  @override
  String get discoveryExplore => 'Разглеждане';

  @override
  String get discoveryExplorePublicCommunities =>
      'Разгледайте публични общности';

  @override
  String get discoveryListingSubheading =>
      'Искате да включите вашата общност тук? Кандидатствайте, ако отговаряте на изискванията в настройките на вашата общност > Разглеждане.';

  @override
  String get discoverySearchCommunities => 'Търсене на общности';

  @override
  String get discoveryFilterByLanguage => 'Филтриране по език';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Всички езици';

  @override
  String get discoveryAllCategories => 'Всички';

  @override
  String get discoveryCategoryGaming => 'Игри';

  @override
  String get discoveryCategoryMusic => 'Музика';

  @override
  String get discoveryCategoryEntertainment => 'Развлечения';

  @override
  String get discoveryCategoryEducation => 'Образование';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Наука и технологии';

  @override
  String get discoveryCategoryContentCreator => 'Създател на съдържание';

  @override
  String get discoveryCategoryAnimeAndManga => 'Аниме и манга';

  @override
  String get discoveryCategoryMoviesAndTv => 'Филми и телевизия';

  @override
  String get discoveryCategoryOther => 'Друго';

  @override
  String get discoveryNoCommunitiesMatch => 'Няма съвпадащи общности.';

  @override
  String get discoveryJoinCommunity => 'Присъединяване към общността';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Присъединих се';

  @override
  String discoveryOnlineCount(String count) {
    return '$count онлайн';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString членове',
      one: '1 член',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Няма описание.';

  @override
  String get discoveryCommunities => 'Общности';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Неуспешно присъединяване към общността';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Нещо се обърка. Опитай отново след малко.';

  @override
  String get discoveryJoinErrorFullTitle => 'Тази общност е пълна';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Тази общност е достигнала лимита си за членове, така че не можеш да се присъединиш в момента.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Достигна лимита за общности';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Достигна максималния брой общности. Напусни една и опитай отново.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Не можеш да се присъединиш към тази общност';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Наложена ти е забрана в тази общност.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Тази общност вече не е налична';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Може да е напуснала „Разглеждане“ или да е изключила новите присъединявания. Презареди страницата и няма да я виждаш повече.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Действаш твърде бързо';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Изчакай малко и опитай отново.';

  @override
  String get guildNavbarAddCommunity => 'Добавяне на общност';

  @override
  String get guildNavbarHelp => 'Помощ';

  @override
  String get scrollIndicatorNew => 'Ново';

  @override
  String get scrollIndicatorNewMessages => 'Нови съобщения';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Свиване на $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'избрано';

  @override
  String get guildNavbarGuildUnread => 'непрочетени';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count споменавания',
      one: '1 споменаване',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'заглушено';

  @override
  String get authShowPassword => 'Покажи паролата';

  @override
  String get authHidePassword => 'Скрий паролата';

  @override
  String get authCheckStillWorking => 'Все още работим по въпроса…';

  @override
  String get authVerificationFailed =>
      'Неуспешно завършване на проверката. Опитайте отново.';

  @override
  String get chatLoadingMessages => 'Зареждане на съобщения';

  @override
  String get friendsMessageFriend => 'Изпрати съобщение';

  @override
  String get friendsFriendActions => 'Действия с приятел';

  @override
  String get friendsAcceptRequest => 'Приемане на покана за приятелство';

  @override
  String get friendsDeclineRequest => 'Отхвърли заявката за приятелство';

  @override
  String get friendsCancelRequest => 'Отмяна на поканата за приятелство';

  @override
  String get friendsOpenInbox => 'Входящи';

  @override
  String get friendsPageTitle => 'Моите приятели';

  @override
  String get friendsActiveNowTitle => 'Активни сега';

  @override
  String get friendsActiveNowEmptyTitle => 'Засега е тихо...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Когато приятелите са активни в гласовите канали, тяхната активност ще се показва тук.';

  @override
  String get friendsTabOnline => 'Онлайн';

  @override
  String get friendsTabAll => 'Всички';

  @override
  String get friendsTabPending => 'В изчакване';

  @override
  String get friendsTabBlocked => 'Блокирани';

  @override
  String get friendsSearchOnline => 'Търсене на приятели онлайн';

  @override
  String get friendsSearchAll => 'Търсене на приятели';

  @override
  String get friendsSearchPending => 'Търсене на чакащи покани';

  @override
  String get friendsSearchBlocked => 'Търсене на блокирани потребители';

  @override
  String get friendsEmptySearchTitle =>
      'Няма приятели, които да отговарят на търсенето';

  @override
  String get friendsEmptySearchBody =>
      'Опитай с друго име или провери правописа.';

  @override
  String get friendsEmptyOnlineTitle => 'Няма приятели онлайн';

  @override
  String get friendsEmptyOnlineBody =>
      'Когато влязат онлайн, ще се появят тук.';

  @override
  String get friendsEmptyAllTitle => 'Все още нямаш приятели';

  @override
  String get friendsEmptyAllBody =>
      'Там, накъдето отиваме, ни трябват още приятели.';

  @override
  String get friendsEmptyPendingTitle => 'Няма чакащи покани';

  @override
  String get friendsEmptyPendingBody =>
      'Чакащите покани за приятелство се показват тук.';

  @override
  String get friendsEmptyBlockedBody => 'Не си блокирал никого.';

  @override
  String get friendsOutgoingStatus => 'Изходяща покана за приятелство';

  @override
  String get friendsBlockedStatus => 'Блокиран';

  @override
  String get profileRemoveFriend => 'Премахване от приятели';

  @override
  String get profileUnblockUser => 'Отблокиране на потребител';

  @override
  String get profileAcceptFriendRequest => 'Приемане на покана за приятелство';

  @override
  String get profileCancelFriendRequest => 'Отмяна на поканата за приятелство';

  @override
  String get profileSendFriendRequest => 'Добавяне на приятел';

  @override
  String get accountOverflowMenu => 'Опции на профила';

  @override
  String get navHome => 'Начало';

  @override
  String get navNotifications => 'Известия';

  @override
  String get navYou => 'Ти';

  @override
  String get guildFolderSettingsTitle => 'Настройки на папката';

  @override
  String get guildFolderNameLabel => 'Име на папката';

  @override
  String get guildFolderColorLabel => 'Цвят на папката';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Показване на икона при свиване';

  @override
  String get guildFolderIconLabel => 'Икона на папка';

  @override
  String get guildFolderDelete => 'Изтриване на папка';

  @override
  String get guildFolderIconFolder => 'Папка';

  @override
  String get guildFolderIconStar => 'Звезда';

  @override
  String get guildFolderIconHeart => 'Сърце';

  @override
  String get guildFolderIconBookmark => 'Отметка';

  @override
  String get guildFolderIconGameController => 'Геймпад';

  @override
  String get guildFolderIconShield => 'Щит';

  @override
  String get guildFolderIconMusicNote => 'Музикална нота';

  @override
  String get guildFolderMarkAsRead => 'Маркирай папката като прочетена';

  @override
  String get guildBulkMuteCommunities =>
      'Изключване на известията за общностите';

  @override
  String get guildBulkUnmuteCommunities =>
      'Включване на известията за общностите';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Настройки за известия на общността';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Настройки за поверителност на общността';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Разреши @everyone и @here';

  @override
  String get guildBulkAllowRoleMentions =>
      'Разрешаване на споменавания на роли';

  @override
  String get guildBulkEnableMobilePush => 'Включване на мобилни известия';

  @override
  String get guildBulkDisableMobilePush =>
      'Изключване на мобилните push известия';

  @override
  String get guildBulkAllowDirectMessages =>
      'Разрешаване на директни съобщения';

  @override
  String get guildBulkBlockDirectMessages => 'Блокиране на директни съобщения';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Разрешаване на директни съобщения от ботове';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Блокиране на директни съобщения от ботове';

  @override
  String get guildNavbarGroupDm => 'Групово DM';

  @override
  String get guildNavbarCreateChannel => 'Създаване на канал';

  @override
  String get guildNavbarChannelType => 'Тип на канала';

  @override
  String get guildNavbarTextChannel => 'Текстов канал';

  @override
  String get guildNavbarTextChannelDescription =>
      'Изпращайте съобщения, изображения, GIF файлове и емотикони';

  @override
  String get guildNavbarVoiceChannel => 'Гласов канал';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Прекарвайте време заедно с глас, видео и споделяне на екран';

  @override
  String get guildNavbarLinkChannel => 'Свързване на канал';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Бърз достъп до външен уебсайт или ресурс';

  @override
  String get guildNavbarNameLabel => 'Име';

  @override
  String get guildNavbarNewChannelHint => 'нов-канал';

  @override
  String get guildNavbarUrlLabel => 'URL адрес';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Избор на тип канал';

  @override
  String get guildNavbarPrivateChannel => 'Частен канал';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Само избрани членове и роли ще могат да виждат този канал.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Добавяне на членове или роли';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Търсене на членове или роли';

  @override
  String get guildNavbarCreateCategory => 'Създаване на категория';

  @override
  String get guildNavbarNewCategoryHint => 'Нова категория';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Покани приятели в $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Получателите ще бъдат пренасочени към #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Търсене на приятели';

  @override
  String get guildNavbarNoFriendsYet => 'Все още нямаш приятели';

  @override
  String get guildNavbarNoResults => 'Няма резултати';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Или изпратете покана по линк на приятел:';

  @override
  String get guildNavbarInviteLink => 'Линк за покана';

  @override
  String get guildNavbarCopy => 'Копирай';

  @override
  String get guildNavbarCopied => 'Копирано!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Вашата покана изтича след 7 дни.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Този линк за покана никога не изтича.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Вашата покана изтича след $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Редактиране на линк за покана';

  @override
  String get guildNavbarInviteLinkSettings => 'Настройки на линка за покана';

  @override
  String get guildNavbarExpireAfter => 'Изтича след';

  @override
  String get guildNavbarMaxUses => 'Макс. брой използвания';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Предоставяне на временен достъп';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Членовете ще бъдат премахвани, когато излязат офлайн, освен ако не им бъде присвоена роля';

  @override
  String get guildNavbarCreateNewLink => 'Създаване на нов линк';

  @override
  String get guildNavbarSent => 'Изпратено';

  @override
  String get guildNavbarInvite => 'Покани';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Напускане на общността';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Сигурни ли сте, че искате да напуснете тази общност? Вече няма да можете да виждате съобщения.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Напускане на общността';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Да изтриеш ли съобщенията си в тази общност?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Изтрийте завинаги всички съобщения, които сте изпратили тук, във всеки канал. Не може да бъде отменено.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm =>
      'Изтриване на съобщенията ми';

  @override
  String get guildNavbarDeletedYourMessages => 'Изтрихте съобщенията си';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Съобщенията ти не можаха да бъдат изтрити';

  @override
  String get guildNavbarRemoveOverride => 'Премахване на изключението';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Заглушен до $formattedDate';
  }

  @override
  String get channelMutedHint => 'Заглушено';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Достъпно само за служители на $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Поканите са временно на пауза в тази общност';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Поканите са на пауза след предполагаема атака';

  @override
  String get guildNavbarDurationNever => 'никога';

  @override
  String get guildNavbarDuration30Minutes => '30 минути';

  @override
  String get guildNavbarDuration1Hour => '1 час';

  @override
  String get guildNavbarDuration6Hours => '6 часа';

  @override
  String get guildNavbarDuration12Hours => '12 часа';

  @override
  String get guildNavbarDuration1Day => '1 ден';

  @override
  String get guildNavbarDuration7Days => '7 дни';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count секунди';
  }

  @override
  String get guildNavbarNever => 'Никога';

  @override
  String get guildNavbarNoLimit => 'Без ограничение';

  @override
  String get guildNavbarOneUse => '1 използване';

  @override
  String guildNavbarUses(int count) {
    return '$count пъти';
  }

  @override
  String get guildMenuMarkAsRead => 'Маркирай като прочетено';

  @override
  String get guildMenuInviteMembers => 'Покани членове';

  @override
  String get guildMenuCommunitySettings => 'Настройки на общността';

  @override
  String get guildMenuEditCommunityProfile =>
      'Редактиране на профила в общността';

  @override
  String get guildMenuUnmuteCommunity => 'Включване на известията за общността';

  @override
  String get guildMenuMuteCommunity => 'Изключване на известията за общността';

  @override
  String get guildMenuHideMutedChannels => 'Скрий заглушените канали';

  @override
  String get guildMenuDebugCommunity => 'Отстраняване на грешки в общността';

  @override
  String get guildMenuCopyCommunityId => 'Копирай ID на общността';

  @override
  String get guildMenuReportCommunity => 'Докладване на общност';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'До $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Общи';

  @override
  String get guildMenuSettingsRoles => 'Роли и разрешения';

  @override
  String get guildMenuSettingsEmoji => 'Емотикони';

  @override
  String get guildMenuSettingsStickers => 'Стикери';

  @override
  String get guildMenuSettingsSafetyModeration => 'Безопасност и модерация';

  @override
  String get guildMenuSettingsActivityLog => 'Дневник на активността';

  @override
  String get guildMenuSettingsWebhooks => 'Уебхукове';

  @override
  String get guildMenuSettingsDiscovery => 'Разглеждане';

  @override
  String get guildMenuSettingsMembers => 'Членове';

  @override
  String get guildMenuSettingsInviteLinks => 'Покани';

  @override
  String get guildMenuSettingsBans => 'Забрани';

  @override
  String get guildMenuSettingsChannels => 'Канали';

  @override
  String get guildSettingsNoPermission =>
      'Нямате разрешение да видите този раздел от настройките.';

  @override
  String get guildSettingsOverviewIconTitle => 'Икона';

  @override
  String get guildSettingsOverviewBannerTitle => 'Банер';

  @override
  String get guildSettingsOverviewNameTitle => 'Име';

  @override
  String get guildSettingsOverviewNameHint => 'Моята страхотна общност';

  @override
  String get guildSettingsCreateRole => 'Създаване на роля';

  @override
  String get guildSettingsRolesListTitle => 'Роли';

  @override
  String get guildSettingsRolesNewRole => 'Нова роля';

  @override
  String get guildSettingsRolesDeleteRole => 'Изтриване на роля';

  @override
  String get guildSettingsRolesBackToRoles => 'Назад към ролите';

  @override
  String get guildSettingsBackToSettings => 'Назад към настройките';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Редактиране на „$name“';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Настройване на ролята и нейните разрешения';

  @override
  String get guildSettingsRolesDisplaySection => 'Показване';

  @override
  String get guildSettingsRolesRoleName => 'Име на ролята';

  @override
  String get guildSettingsRolesRoleColor => 'Цвят на ролята';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Въведи цвят (шестнадесетичен код, rgb(), hsl() или име) или използвай палитрата.';

  @override
  String get guildSettingsRolesShowSeparately => 'Показвай тази роля отделно';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Показва членовете с тази роля в отделна секция в списъка с членове.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Разрешаване на споменавания за тази роля';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Членовете с разрешението „$permission“ винаги могат да споменават роли, независимо от тази настройка.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Икона на ролята';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Качи изображение или избери емоджи. До името на всеки член се показва иконата на най-високата му роля, която има икона.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Поне $minimumSize, до $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Качване на икона на ролята';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Текуща икона на ролята, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Текуща икона на ролята, качено изображение';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Избери емоджи';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Качване на изображение';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Премахване на икона';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Анимираните икони не се поддържат. Използвай статично изображение.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Този тип файл не се поддържа. Поддържаните типове са $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Това изображение не може да се зареди. Опитай с друго.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Така изглеждат съобщенията';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Икона на ролята, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Изрязване на икона на роля';

  @override
  String get roleIconCropSave => 'Запазване на иконата';

  @override
  String get roleIconCropSkip => 'Пропусни изрязването';

  @override
  String get roleIconCropFailed =>
      'Неуспешно изрязване на иконата. Опитай отново.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Плъзни, за да преместиш иконата на ролята, и използвай колелцето на мишката или щипка, за да мащабираш. Препоръчителният минимален размер е $minimumWidth×$minimumHeight пиксела.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Използвай този бутон, за да изчистиш бързо всички разрешения.';

  @override
  String get guildSettingsRolesClearPermissions => 'Изчистване на разрешенията';

  @override
  String get guildSettingsRolesPermissionsSection => 'Разрешения';

  @override
  String get guildSettingsRolesSearchPermissions => 'Търсене на разрешения';

  @override
  String get guildSettingsRolesDenseLayout => 'Сбит изглед';

  @override
  String get guildSettingsRolesComfyLayout => 'Удобно оформление';

  @override
  String get guildSettingsRolesSingleColumn => 'Една колона';

  @override
  String get guildSettingsRolesTwoColumns => 'Две колони';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Няма намерени разрешения';

  @override
  String get guildSettingsRolesHoistOrder => 'Подредба на показване';

  @override
  String get guildSettingsRolesResetHoistOrder =>
      'Възстановяване по подразбиране';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Плъзни ролите, за да промениш реда им в списъка с членове.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Няма роли, показвани отделно. Включи „Показвай тази роля отделно“ за дадена роля, за да я видиш тук.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Нужно е да имате разрешението „$permission“, за да редактирате тези разрешения';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Не можеш да редактираш роля, която е на твоето или по-високо ниво';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Не можеш да дадеш разрешение, което нямаш';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Не можеш да премахнеш това разрешение, защото така ще го премахнеш и от себе си';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Ролите са актуализирани успешно';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Ролята е създадена успешно';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Ролята е изтрита успешно';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Редът на показване е върнат към стойността по подразбиране';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Името на ролята е задължително';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Дай име на ролята, преди да запазиш.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Ролята не можа да бъде създадена';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Неуспешно актуализиране на ролите';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Ролята не можа да бъде изтрита';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name“ не може да бъде изтрит. Опитайте отново.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Неуспешно нулиране на реда на показване';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Опитай отново след малко.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Сигурни ли сте, че искате да изтриете ролята $name? Всички членове с тази роля вече няма да я имат.';
  }

  @override
  String get permissionCategoryCommunityWide => 'За цялата общност';

  @override
  String get permissionCategoryMessagesMedia => 'Съобщения и медия';

  @override
  String get permissionCategoryModeration => 'Модерация';

  @override
  String get permissionCategoryChannelAccess => 'Достъп до канал';

  @override
  String get permissionCategoryChannelManagement => 'Управление на канали';

  @override
  String get permissionCategoryAudioVideo => 'Аудио и видео';

  @override
  String get permissionAdministrator => 'Администратор';

  @override
  String get permissionAdministratorDescription =>
      'Предоставя всички разрешения и заобикаля ограниченията на канала. Изключително чувствително разрешение.';

  @override
  String get permissionViewActivityLog => 'Преглед на дневника за активност';

  @override
  String get permissionViewActivityLogDescription =>
      'Преглед на дневника за активност на общността с промените и модераторските действия.';

  @override
  String get permissionManageCommunity => 'Управление на общността';

  @override
  String get permissionManageCommunityDescription =>
      'Редактиране на общи настройки като име, описание и икона.';

  @override
  String get permissionManageRoles => 'Управление на роли';

  @override
  String get permissionManageRolesDescription =>
      'Създаване, редактиране или изтриване на роли под най-високата ти роля. Позволява също редактиране на презаписванията на разрешенията за канали.';

  @override
  String get permissionManageChannels => 'Управление на канали';

  @override
  String get permissionManageChannel => 'Управление на канала';

  @override
  String get permissionManageChannelDescription =>
      'Преименуване и редактиране на настройките на този канал.';

  @override
  String get permissionManagePermissions => 'Управление на разрешения';

  @override
  String get permissionManagePermissionsDescription =>
      'Редактиране на презаписванията за роли и членове в този канал.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Създаване, редактиране или изтриване на уебхукове за този канал.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Преглед на списъка с членове за този канал.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Управлявай линковете за покани за този канал.';

  @override
  String get permissionOverwriteDeny => 'Отказване';

  @override
  String get permissionOverwriteInherit => 'Неутрално (наследяване)';

  @override
  String get permissionOverwriteAllow => 'Разрешаване';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Използвай тези бутони, за да зададеш бързо всички разрешения.';

  @override
  String get permissionManageChannelsDescription =>
      'Създаване, редактиране или изтриване на канали и категории.';

  @override
  String get permissionKickMembers => 'Изгонване на членове';

  @override
  String get permissionBanMembers => 'Забраняване на достъп на членове';

  @override
  String get permissionCreateInviteLinks => 'Създаване на линкове за покани';

  @override
  String get permissionChangeOwnNickname => 'Промяна на собствения прякор';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Актуализиране на собствения прякор.';

  @override
  String get permissionManageNicknames => 'Управление на прякори';

  @override
  String get permissionManageNicknamesDescription =>
      'Промяна на прякорите на другите членове.';

  @override
  String get permissionCreateEmojiStickers => 'Създаване на емоджита и стикери';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Качване на нови емоджита и стикери и управление на собствените ти творения.';

  @override
  String get permissionManageEmojiStickers =>
      'Управление на емоджита и стикери';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Редактиране или изтриване на емоджита и стикери, създадени от други членове.';

  @override
  String get permissionManageWebhooks => 'Управление на уебхукове';

  @override
  String get permissionManageWebhooksDescription =>
      'Създаване, редактиране или изтриване на уебхукове.';

  @override
  String get permissionSendMessages => 'Изпращане на съобщения';

  @override
  String get permissionSendTtsMessages => 'Изпращане на TTS съобщения';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Изпращане на съобщения с преобразуване на текст в реч.';

  @override
  String get permissionManageMessages => 'Управление на съобщения';

  @override
  String get permissionManageMessagesDescription =>
      'Изтриване на съобщения от други членове. Закачането се контролира отделно.';

  @override
  String get permissionPinMessages => 'Закачане на съобщения';

  @override
  String get permissionEmbedLinks => 'Вграждане на линкове';

  @override
  String get permissionAttachFiles => 'Прикачване на файлове';

  @override
  String get permissionMentionEveryone => 'Използвайте @everyone/@here и @роля';

  @override
  String get permissionMentionEveryoneDescription =>
      'Споменаване на всички или на която и да е роля (дори ако ролята не е настроена да може да бъде споменавана).';

  @override
  String get permissionUseExternalEmoji => 'Използване на външни емоджита';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Използване на емоджита от други общности.';

  @override
  String get permissionUseExternalStickers => 'Използване на външни стикери';

  @override
  String get permissionAddReactions => 'Добавяне на реакции';

  @override
  String get permissionAddReactionsDescription =>
      'Добавяне на нови реакции към съобщения.';

  @override
  String get permissionBypassSlowmode => 'Заобикаляне на бавен режим';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Игнориране на ограниченията за честота на съобщенията за канал.';

  @override
  String get permissionTimeOutMembers =>
      'Налагане на време за изчакване на членове';

  @override
  String get permissionTimeOutMembersDescription =>
      'Забраняване на членовете да изпращат съобщения, да реагират и да се присъединяват към гласови канали за определен период.';

  @override
  String get permissionViewChannel => 'Преглед на канал';

  @override
  String get permissionViewChannelMembers => 'Преглед на членовете на канала';

  @override
  String get permissionViewChannelMembersDescription =>
      'Преглед на списъка с членове за каналите в тази общност.';

  @override
  String get permissionConnect => 'Свързване';

  @override
  String get permissionSpeak => 'Говорене';

  @override
  String get permissionStreamVideo => 'Предаване на видео';

  @override
  String get permissionUseVoiceActivity => 'Използване на гласова активност';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Без това разрешение се изисква „Натисни и говори“.';

  @override
  String get permissionPrioritySpeaker => 'Приоритетен говорител';

  @override
  String get permissionMuteMembers => 'Изключване на микрофона на членове';

  @override
  String get permissionDeafenMembers => 'Изключване на звука на членове';

  @override
  String get permissionMoveMembers => 'Преместване на членове';

  @override
  String get permissionMoveMembersDescription =>
      'Плъзнете членове между канали, до които имат достъп.';

  @override
  String get permissionSetVoiceRegion => 'Задаване на гласов регион';

  @override
  String get permissionManageThreads => 'Управление на нишки';

  @override
  String get permissionManageThreadsDescription =>
      'Преименуване, архивиране, заключване и изтриване на нишки, задаване на бавен режим за тях и преглед на частни нишки.';

  @override
  String get permissionCreatePublicThreads => 'Създаване на публични нишки';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Започване на нишки, които се виждат от всички, които имат достъп до канала.';

  @override
  String get permissionCreatePrivateThreads => 'Създаване на частни нишки';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Започване на нишки само с покана.';

  @override
  String get permissionSendMessagesInThreads =>
      'Изпращане на съобщения в нишки';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Изпращане на съобщения в нишки и публикации във форуми.';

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
  String get threadErrorArchived => 'Тази нишка е архивирана.';

  @override
  String get threadErrorLocked =>
      'Тази нишка е заключена. Само модераторите могат да пишат в нея или да я отворят отново.';

  @override
  String get threadErrorAlreadyCreated => 'За това съобщение вече има нишка.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Тази общност достигна ограничението си за активни нишки.';

  @override
  String get threadErrorMaxMembers =>
      'Тази нишка достигна ограничението си за членове.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'В този форум може да бъде закачена само една публикация.';

  @override
  String get threadErrorMaxForumTags =>
      'Един форум може да има най-много 20 етикета.';

  @override
  String get threadErrorTagNamesUnique =>
      'Имената на етикетите трябва да са уникални.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Добави етикет, който всички могат да използват, преди да направиш етикетите задължителни.';

  @override
  String get threadErrorTagRequired =>
      'Избери поне един етикет за тази публикация.';

  @override
  String get threadErrorUnknownTag =>
      'Един от избраните етикети вече не съществува.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Тези настройки за известия не са валидни за нишка.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Публикациите все още се индексират. Опитай отново след малко.';

  @override
  String get threadErrorInvalidChannelType =>
      'Това действие не е налично в този канал.';

  @override
  String get threadCreate => 'Създаване на нишка';

  @override
  String get threadName => 'Име на нишката';

  @override
  String get threadNameRequired => 'Дай име на нишката.';

  @override
  String get threadNewThreadPlaceholder => 'Нова нишка';

  @override
  String get threadPrivate => 'Частна нишка';

  @override
  String get threadPrivateDescription =>
      'Само поканените от теб хора и модераторите могат да виждат тази нишка.';

  @override
  String get threadStarterMessage => 'Съобщение';

  @override
  String get threadStarterMessagePlaceholder =>
      'Въведи съобщение, за да започнеш разговора!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Можеш да започнеш нова нишка след $seconds секунди.',
      one: 'Можеш да започнеш нова нишка след 1 секунда.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Нишката не можа да бъде започната: $detail';
  }

  @override
  String get threadBrowserTitle => 'Нишки';

  @override
  String get threadBrowserActive => 'Активни';

  @override
  String get threadBrowserArchived => 'Затворени';

  @override
  String get threadBrowserJoined => 'Присъединени';

  @override
  String get threadBrowserOtherActive => 'Други активни нишки';

  @override
  String get threadBrowserPublic => 'Публични нишки';

  @override
  String get threadBrowserPrivate => 'Частни нишки';

  @override
  String get threadBrowserEmpty =>
      'Няма нишки. Съсредоточи се върху един разговор с нишка – временен текстов канал.';

  @override
  String get threadBrowserArchivedEmpty => 'Няма затворени нишки.';

  @override
  String get threadBrowserLoadMore => 'Зареди още';

  @override
  String get threadBrowserSearch => 'Търсене в нишките';

  @override
  String get threadBrowserSearchEmpty => 'Няма намерени нишки';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Опитай друго име или провери другия раздел.';

  @override
  String get threadBrowserSearchFailed =>
      'Търсенето в нишките не успя. Опитай отново по-късно.';

  @override
  String get threadBrowserSearchIndexing =>
      'Търсенето в тази общност се подготвя. Скоро ще опитаме отново...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения',
      one: '1 съобщение',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Някои от споменатите роли не бяха добавени в тази нишка.';

  @override
  String get threadMembers => 'Членове на нишката';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членове',
      one: '1 член',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Все още никой не се е присъединил към тази нишка.';

  @override
  String threadRemoveMember(String name) {
    return 'Премахване на $name от нишката';
  }

  @override
  String get threadJoin => 'Присъединяване към нишката';

  @override
  String get threadLeave => 'Напускане на нишката';

  @override
  String get threadJoinNotice =>
      'Присъедини се към тази нишка, за да я следиш в списъка си с канали и да получаваш известия.';

  @override
  String get threadArchivedNotice =>
      'Тази нишка е затворена. Изпращането на съобщение ще я отвори отново.';

  @override
  String get threadLockedNotice =>
      'Тази нишка е заключена. Само модераторите могат да изпращат съобщения.';

  @override
  String get threadArchive => 'Затваряне на нишката';

  @override
  String get threadUnarchive => 'Повторно отваряне на нишката';

  @override
  String get threadLock => 'Заключване на нишката';

  @override
  String get threadUnlock => 'Отключване на нишката';

  @override
  String get threadDelete => 'Изтриване на нишката';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Сигурни ли сте, че искате да изтриете $threadName? Това не може да бъде отменено.';
  }

  @override
  String get threadDeleted => 'Нишката е изтрита';

  @override
  String get threadMarkAsRead => 'Маркирай като прочетено';

  @override
  String get threadMute => 'Изключване на известията за нишката';

  @override
  String get threadUnmute => 'Включване на известията за нишката';

  @override
  String get threadMuted => 'Известията за нишката са изключени';

  @override
  String get threadUnmuted => 'Известията за нишката са включени';

  @override
  String get threadNotificationSettings => 'Настройки за известия';

  @override
  String get threadNotificationParentDefault => 'Както е зададено за канала';

  @override
  String get threadCopyLink => 'Копирай линка';

  @override
  String get threadCopyId => 'Копирай ID на нишката';

  @override
  String get threadMoreOptions => 'Още опции';

  @override
  String get threadSettings => 'Настройки на нишката';

  @override
  String get threadSettingsSaved => 'Настройките на нишката са запазени';

  @override
  String get threadAutoArchive => 'Скриване след неактивност';

  @override
  String get threadAutoArchiveDescription =>
      'Нишката спира да се показва в списъка с канали след този период без активност.';

  @override
  String get threadDefaultAutoArchive =>
      'Скриване след неактивност по подразбиране';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Новите нишки спират да се показват в списъка с канали след този период без активност.';

  @override
  String get threadDefaultSlowmode => 'Бавен режим за нишки по подразбиране';

  @override
  String get threadAutoArchiveOneHour => '1 час';

  @override
  String get threadAutoArchiveOneDay => '24 часа';

  @override
  String get threadAutoArchiveThreeDays => '3 дни';

  @override
  String get threadAutoArchiveOneWeek => '1 седмица';

  @override
  String get threadInvitable => 'Всеки може да кани';

  @override
  String get threadInvitableDescription =>
      'Членовете на тази частна нишка могат да добавят други хора.';

  @override
  String threadStartedBy(String name) {
    return 'Започната от $name';
  }

  @override
  String get threadStarterDeleted => 'Оригиналното съобщение е изтрито.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username започна нишка: $threadLink. Виж $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'всички нишки';

  @override
  String get systemThreadCreatedThreadFallback => 'нишка';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username започна нишка.';
  }

  @override
  String get guildSettingsEmojiEmpty =>
      'Все още няма персонализирани емотикони.';

  @override
  String get guildSettingsStickersEmpty =>
      'Все още няма персонализирани стикери.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Потвърждение на членството';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Избери какво трябва да имат членовете, преди да могат да публикуват или да изпращат DM на членове на общността.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Членовете с роли могат да заобиколят тези проверки. За публични пространства препоръчваме да включиш потвърждението.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Общностите, включени в „Разглеждане“, трябва да изискват поне потвърждение на имейл. Не можеш да избереш „Няма“, докато общността ти е включена в „Разглеждане“.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Съдържание за възрастни и предупреждения за съдържание';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Конфигурирайте етикетирането на неподходящо съдържание и незадължителни предупреждения за съдържание за членовете.';

  @override
  String get guildSettingsModerationMatureToggle => 'Съдържание за възрастни';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Маркирайте тази общност като съдържаща неподходящо съдържание.';

  @override
  String get guildSettingsVerificationNone => 'Няма';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Не се изисква потвърждение.';

  @override
  String get guildSettingsVerificationLow => 'Ниско';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Изисква потвърден имейл адрес.';

  @override
  String get guildSettingsVerificationMedium => 'Средно';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Изисква потвърден имейл адрес и акаунт, създаден преди поне 5 минути.';

  @override
  String get guildSettingsVerificationHigh => 'Високо';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Изисква всичко от средно ниво, плюс членство в общността от поне 10 минути.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Проследяване на действията на модераторите в общността.';

  @override
  String get guildSettingsAuditLogEmpty => 'Все още няма записи';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Тук ще се показват действията за модериране и промените в общността.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Всички потребители';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Всички действия';

  @override
  String get guildSettingsAuditLogNoReason => 'Не е посочена причина.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Неизвестен потребител';

  @override
  String get guildSettingsAuditLogReason => 'Причина';

  @override
  String get guildSettingsAuditLogSomeone => 'някой';

  @override
  String get guildSettingsAuditLogSomething => 'нещо';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'неизвестно лице';

  @override
  String get guildSettingsAuditLogNothing => 'нищо';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Неизвестна цел';

  @override
  String get auditLogActionGuildUpdate => 'Общността е актуализирана';

  @override
  String get auditLogActionChannelCreate => 'Каналът е създаден';

  @override
  String get auditLogActionChannelUpdate => 'Каналът е актуализиран';

  @override
  String get auditLogActionChannelDelete => 'Каналът е изтрит';

  @override
  String get auditLogActionThreadCreate => 'Нишката е създадена';

  @override
  String get auditLogActionThreadUpdate => 'Нишката е актуализирана';

  @override
  String get auditLogActionThreadDelete => 'Нишката е изтрита';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Добавено е презаписване на канал';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Актуализирано разрешение за канал';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Премахнато е презаписване на канал';

  @override
  String get auditLogActionMemberKick => 'Членът е изгонен';

  @override
  String get auditLogActionMemberPrune => 'Членовете са премахнати';

  @override
  String get auditLogActionMemberBanAdd => 'На члена е наложена забрана';

  @override
  String get auditLogActionMemberBanRemove => 'Забраната на члена е премахната';

  @override
  String get auditLogActionMemberUpdate => 'Членът е актуализиран';

  @override
  String get auditLogActionMemberRoleUpdate =>
      'Ролите на члена са актуализирани';

  @override
  String get auditLogActionMemberMove => 'Членът е преместен';

  @override
  String get auditLogActionMemberDisconnect =>
      'Членът е изключен от гласов канал';

  @override
  String get auditLogActionBotAdd => 'Ботът е добавен';

  @override
  String get auditLogActionRoleCreate => 'Ролята е създадена';

  @override
  String get auditLogActionRoleUpdate => 'Ролята е актуализирана';

  @override
  String get auditLogActionRoleDelete => 'Ролята е изтрита';

  @override
  String get auditLogActionInviteCreate => 'Поканата е създадена';

  @override
  String get auditLogActionInviteUpdate => 'Поканата е актуализирана';

  @override
  String get auditLogActionInviteDelete => 'Поканата е изтрита';

  @override
  String get auditLogActionWebhookCreate => 'Уебхукът е създаден';

  @override
  String get auditLogActionWebhookUpdate => 'Уебхукът е актуализиран';

  @override
  String get auditLogActionWebhookDelete => 'Уебхукът е изтрит';

  @override
  String get auditLogActionEmojiCreate => 'Емоджито е създадено';

  @override
  String get auditLogActionEmojiUpdate => 'Емоджито е актуализирано';

  @override
  String get auditLogActionEmojiDelete => 'Емоджито е изтрито';

  @override
  String get auditLogActionStickerCreate => 'Стикерът е създаден';

  @override
  String get auditLogActionStickerUpdate => 'Стикерът е актуализиран';

  @override
  String get auditLogActionStickerDelete => 'Стикерът е изтрит';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Съобщението е изтрито';

  @override
  String get auditLogActionMessageBulkDelete => 'Съобщенията са изтрити';

  @override
  String get auditLogActionMessagePin => 'Съобщението е закачено';

  @override
  String get auditLogActionMessageUnpin => 'Съобщението е откачено';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor актуализира настройките на общността.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor създаде канала $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor актуализира канала $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor изтри канала $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor започна нишката $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor актуализира нишката $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor изтри нишката $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor добави разрешения за канала за $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor добави разрешения за канала за $target в $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor промени разрешенията за канала на $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor промени разрешенията за канала за $target в $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor премахна разрешенията за канала за $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor премахна разрешенията за канала за $target в $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor изгони $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor забрани $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor разблокира $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor актуализира $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor промени ролите на $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor изтри неактивни членове.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor премахна членове, неактивни от $days дни.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor премести $target в друг гласов канал.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor премести $target в $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor прекъсна връзката на $target от гласов канал.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor добави бота $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor създаде ролята $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor промени ролята на $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor изтри ролята $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor създаде поканата $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor създаде поканата $target за $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor актуализира поканата $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor актуализира поканата $target за $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor изтри поканата $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor изтри поканата $target за $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor създаде webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor актуализира уебкука $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor изтри уебкука $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor добави емотикона $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor актуализира емоджито $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor изтри емотикона $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor добави стикера $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor актуализира стикера $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor изтри стикера $target.';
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
    return '$actor изтри съобщение.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor изтри съобщение в $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor изтри няколко съобщения.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor изтри $count съобщения.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor изтри множество съобщения в $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor изтри $count съобщения в $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor прикачи съобщение.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor прикачи съобщение в $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor премахна щифта от съобщение.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor премахна закачане на съобщение в $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor извърши одит на $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Променихте $field от $oldValue на $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Задайте $field на $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Изчистено $field (беше $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Актуализирано $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Преименувах общността на $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Актуализира иконата на общността.';

  @override
  String get auditLogChangePausedInvites => 'Поканите бяха спрени временно.';

  @override
  String get auditLogChangeResumedInvites => 'Поканите бяха възобновени.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Отделеният банер беше включен.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Отделеният банер беше изключен.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Бяха разрешени гъвкави имена на текстови канали.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Гъвкавите имена на текстови канали вече не са разрешени.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Короната на собственика на общността беше скрита.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Короната на собственика на общността вече не е скрита.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Беше разрешено други да клонират емоджитата на тази общност.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Клонирането на емоджитата на тази общност от други вече не е разрешено.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Беше разрешено други да клонират стикерите на тази общност.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Клонирането на стикерите на тази общност от други вече не е разрешено.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Преименувах канала на $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Изчисти темата.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Промених темата на $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Разрешено е съдържание за възрастни.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Деактивирано съдържание за възрастни.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Задайте прякор на $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Премахнат прякор $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Заглуших члена.';

  @override
  String get auditLogChangeUnmutedMember => 'Членът беше размютен.';

  @override
  String get auditLogChangeDeafenedMember => 'Заглуших члена.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Премахнах заглушаването на члена.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Добавени $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Премахнати $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Зададе иконата на ролята на $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Смени иконата на ролята от $oldEmoji на $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Премахна иконата на ролята';

  @override
  String get auditLogChangeRoleIconSet =>
      'Зададе персонализирана икона за ролята';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Променена е персонализираната икона на ролята';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Премахна персонализираната икона на ролята';

  @override
  String auditLogOptionChannel(String value) {
    return 'Канал: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Съобщение: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Поканен от $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изтрити $count съобщения.',
      one: 'Изтрито $count съобщение.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Премахнати $count членове.',
      one: 'Премахнат $count член.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Тази покана никога не изтича.';

  @override
  String get auditLogOptionTemporaryMembership => 'Предоставя временен достъп.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Предоставя постоянно членство.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Преглеждай и управлявай всички уебхукове, конфигурирани в общността ти.';

  @override
  String get guildSettingsWebhooksEmpty => 'Няма уебхукове';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Тази общност все още няма уебкуки. Отидете на $channelSettingsPath, за да създадете такава.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'За да преглеждате и редактирате уебкуки за тази общност, се нуждаете от разрешението „$permission“.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Неуспешно зареждане на уебхукове';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Възникна грешка при зареждането на уебхуковете. Опитай отново.';

  @override
  String get guildSettingsWebhooksUpdated => 'Уебхуковете са актуализирани';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Неуспешно актуализиране на уебхукове';

  @override
  String get guildSettingsUnknownChannel => 'Неизвестен канал';

  @override
  String get guildSettingsCopiedUrl => 'URL адресът е копиран в клипборда';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Включи общността си в „Разглеждане“, за да могат другите да я намират и да се присъединяват към нея.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Няма достатъчно членове';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членове',
      one: '$count член',
    );
    return 'Общността ти трябва да има поне $_temp0, преди да може да бъде включена в „Разглеждане“.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Състояние:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'В изчакване';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Одобрено';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Отхвърлено';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Премахнато';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Общността ти е включена в „Разглеждане“. Можеш да актуализираш данните на обявата си по-долу или да я оттеглиш, за да я премахнеш.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Заявлението ти е в процес на преглед. Все още можеш да актуализираш данните за обявата си или да оттеглиш заявлението.';

  @override
  String get guildSettingsDiscoveryCategory => 'Категория';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Избери категорията, която най-добре описва общността ти. Можеш да я промениш по всяко време.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Основен език';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Езикът, който общността ти говори най-често. Използва се за филтриране на резултатите в „Разглеждане“.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Описание';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Опиши за какво е общността ти';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Изисква се описание.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Описанието трябва да е поне $minLength знака.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Описанието трябва да е до $maxLength знака.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Персонализирани етикети';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'До $maxTags етикета помагат на хората да открият общността ти. Те се показват, когато хората търсят в „Разглеждане“.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Добави етикет и натисни Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Добавяне';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Премахване на етикет $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Етикетът не можа да бъде добавен';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Етикетите трябва да са от 2 до $maxLength знака и да съдържат само букви и цифри.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Можеш да добавиш най-много $maxTags етикета.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Приложи';

  @override
  String get guildSettingsDiscoverySave => 'Запазване';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Оттегляне';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Заявлението за „Разглеждане“ е изпратено';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Обявата в „Разглеждане“ е актуализирана';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Заявлението за „Разглеждане“ е оттеглено';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Неуспешно оттегляне на заявлението';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Опитай отново след малко.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Търсене по потребителско име или ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count членове';
  }

  @override
  String get guildMembersRecentTitle => 'Нови членове';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Показване на $displayedCount от общо $totalCount членове';
  }

  @override
  String get guildMembersSort => 'Сортиране';

  @override
  String get guildSettingsMembersSortNewest => 'Първо най-новите';

  @override
  String get guildMembersSortOldest => 'Първо най-старите';

  @override
  String get guildMembersColumnName => 'Име';

  @override
  String get guildMembersColumnMemberSince => 'Член от';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'В $productName от';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Начин на присъединяване';

  @override
  String get guildMembersColumnRoles => 'Роли';

  @override
  String get guildMembersFilterMemberSince =>
      'Филтриране по дата на присъединяване';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Филтриране по дата на създаване на акаунт';

  @override
  String get guildMembersFilterJoinMethod =>
      'Филтриране по метод на присъединяване';

  @override
  String get guildMembersFilterRoles => 'Филтриране по роли';

  @override
  String get guildMembersFilterAll => 'Всички';

  @override
  String get guildMembersFilterPast1Hour => 'Последният час';

  @override
  String get guildMembersFilterPast24Hours => 'Последните 24 часа';

  @override
  String get guildMembersFilterPast7Days => 'Последните 7 дни';

  @override
  String get guildMembersFilterPast2Weeks => 'Последните 2 седмици';

  @override
  String get guildMembersFilterPast3Weeks => 'Последните 3 седмици';

  @override
  String get guildMembersFilterPast4Weeks => 'Последните 4 седмици';

  @override
  String get guildMembersFilterPast3Months => 'Последните 3 месеца';

  @override
  String get guildMembersFilterCustomRange => 'Персонализиран период...';

  @override
  String get guildMembersDateRangeTitle => 'Персонализиран период';

  @override
  String get guildMembersDateAfter => 'След дата';

  @override
  String get guildMembersDateBefore => 'Преди дата';

  @override
  String get guildMembersClearAll => 'Изчистване на всичко';

  @override
  String get guildMembersRowsPerPage => 'Редове на страница';

  @override
  String get guildMembersEmptySearch => 'Няма съвпадения с търсенето.';

  @override
  String get guildMembersLoadError =>
      'Възникна грешка при зареждане на членовете. Опитай отново по-късно.';

  @override
  String get guildMembersIndexing => 'Индексиране на членове…';

  @override
  String get guildMembersJoinSourceCreator => 'Създател на общността';

  @override
  String get guildMembersJoinSourceInvite => 'Покани';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Покана ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Поканен от $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Персонализиран URL адрес';

  @override
  String get guildMembersJoinSourceBotInvite => 'Покана за бот';

  @override
  String get guildMembersJoinSourcePlatformAdmin =>
      'Администратор на платформата';

  @override
  String get guildMembersJoinSourceDiscovery => 'Разглеждане';

  @override
  String get guildMembersJoinMethodUnknown => 'Неизвестен';

  @override
  String get guildMembersCommunityOwner => 'Собственик на общността';

  @override
  String get guildMembersViewAllRoles => 'Преглед на всички роли';

  @override
  String get guildMembersJoinedJustNow => 'Току-що';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count минути',
      one: 'преди 1 минута',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count часа',
      one: 'преди 1 час',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Членове';

  @override
  String get guildSettingsInvitesTitle => 'Покани';

  @override
  String get guildSettingsInvitesDescription =>
      'Преглед на всички покани за тази общност. За да създадеш нова покана, отиди в канал и използвай бутона за покана.';

  @override
  String get guildSettingsInvitesEmpty => 'Няма линкове за покани';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Тази общност все още няма линкове за покани. Отиди в канал и създай покана, за да поканиш хора.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Неуспешно зареждане на покани';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Възникна грешка при зареждането на поканите. Опитай отново.';

  @override
  String get guildSettingsInvitesTryAgain => 'Опитай отново';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Показване на дата на създаване вместо дата на изтичане';

  @override
  String get guildSettingsInvitesPauseInvites => 'Спиране на поканите';

  @override
  String get guildSettingsInvitesEnableInvites => 'Разрешаване на покани';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Спиране на поканите за тази общност';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Разрешаване на покани за тази общност';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Да спра ли поканите? Новите потребители няма да могат да се присъединяват чрез линкове за покани, докато не ги активираш отново. Това няма да засегне съществуващите членове.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Да се активират ли поканите? Потребителите отново ще могат да се присъединяват към тази общност чрез линкове за покани.';

  @override
  String get guildSettingsInvitesPause => 'Пауза';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Поканите за тази общност са на пауза.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Поканите са на пауза, защото $productName откри потенциална атака. Нови потребители не могат да се присъединят в момента.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Поканил:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Канал:';

  @override
  String get guildSettingsInvitesLabelCode => 'Код:';

  @override
  String get guildSettingsInvitesLabelUses => 'Използвания:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Създадена:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Изтича:';

  @override
  String get guildSettingsInvitesUnknown => 'Неизвестен';

  @override
  String get guildSettingsInvitesNoCategory => 'Без категория';

  @override
  String get guildSettingsInvitesExpired => 'Изтекло';

  @override
  String get guildSettingsInvitesNever => 'Никога';

  @override
  String get guildSettingsInvitesCopyLink => 'Копирай линк за покана';

  @override
  String get guildSettingsInvitesRevoke => 'Отмени поканата';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Поканата не можа да бъде отменена';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Възможно е линкът все още да работи. Опитай отново след малко.';

  @override
  String get guildSettingsBansDescription =>
      'Преглед и управление на забранените потребители.';

  @override
  String get guildSettingsBansSearchHint => 'Търсене на забрани';

  @override
  String get guildSettingsBansEmpty => 'Няма забранени потребители.';

  @override
  String get guildSettingsBanExpiresLabel => 'Изтича';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Няма забрани, отговарящи на търсенето ти.';

  @override
  String get guildSettingsBanDetailsTitle => 'Подробности за забраната';

  @override
  String get guildSettingsBanViewDetails => 'Преглед на подробности';

  @override
  String get guildSettingsBannedOn => 'Дата на забраната';

  @override
  String get guildSettingsBannedBy => 'Наложена от';

  @override
  String get guildSettingsRevokeBanTitle => 'Отмени забраната';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Сигурни ли сте, че искате да отмените забраната за $displayName? Той/тя ще може да се присъедини отново към общността.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Премахнахме забраната за $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Настройки на общността';

  @override
  String get guildSettingsDeleteCommunity => 'Изтриване на общност';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Наистина ли искаш да изтриеш тази общност? Това действие не може да бъде отменено. Всички канали, съобщения и настройки ще бъдат изтрити завинаги.';

  @override
  String get guildSettingsCommunityDeleted => 'Общността е изтрита';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Неуспешно изтриване на тази общност';

  @override
  String get guildSettingsCategoryExpressions => 'Изрази';

  @override
  String get guildSettingsCategoryCommunity => 'Общност';

  @override
  String get guildSettingsCategoryIntegrations => 'Интеграции';

  @override
  String get guildSettingsCategoryPeople => 'Хора';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Брандиране';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Актуализирайте иконата, името, банера и фоновото изображение за покани';

  @override
  String get guildSettingsOverviewBannerUpload => 'Качване на банер';

  @override
  String get guildSettingsOverviewIdleTitle => 'Настройки за неактивност';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Настройте AFK канал и време за изчакване';

  @override
  String get guildSettingsOverviewSystemTitle =>
      'Системни и приветствени съобщения';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Изберете дестинация за системни съобщения и съобщения за добре дошли';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Известия по подразбиране';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Общности с над 250 души се превключват на настройката „само споменавания“. Първоначалната ти настройка се запазва и ще бъде възстановена, ако общността спадне под 250 членове.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Разрешаване на гъвкави имена на текстови канали';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Скрий короната на собственика на общността';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Разкачен банер';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Показва банера в собствен раздел под заглавката на общността.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Качване на икона';

  @override
  String get guildSettingsOverviewRemoveImage => 'Премахване';

  @override
  String get guildSettingsOverviewSplashTitle => 'Фон на поканата';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Фон на вградения елемент в чата';

  @override
  String get guildSettingsOverviewUploadBackground => 'Качване на фон';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Няма банер на общността';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Няма фон на поканата';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Преглед';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Виж как изглежда поканата ти за посетителите.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Имена на текстови канали';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Корона на собственика на общността';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Настройте дали иконата на корона се показва до собственика на общността';

  @override
  String get guildSettingsSplashCardAlignment => 'Подравняване на картата';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Център';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Ляво';

  @override
  String get guildSettingsSplashAlignmentRight => 'Дясно';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Прилага се само на широки екрани.';

  @override
  String get permissionReadMessageHistory =>
      'Четене на историята на съобщенията';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Промени какво могат да виждат потребители без $permission';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Използвайте отделен прозорец, за да зададете дата за праг на историята на съобщенията за членове, които нямат разрешение $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Отваряне на настройките за праг на историята на съобщенията';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Праг на историята на съобщенията';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Включване на прага на историята на съобщенията';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Гранична дата';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Членове без история на прочетените съобщения могат да виждат съобщения, изпратени след тази дата.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Прагът на историята на съобщенията е актуализиран';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Позволява главни букви и интервали в имената на текстовите канали. Когато е изключено, имената се ограничават до малки букви, тирета и долни черти.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Скрива иконата с корона до собственика на общността на всички места.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Анимираните икони изискват функцията за общността „Анимирани икони“.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Анимираните банери изискват функцията за анимирани банери на общността.';

  @override
  String get guildSettingsAfkChannel => 'AFK канал за неактивни';

  @override
  String get guildSettingsAfkChannelHint =>
      'Премествай членовете в този канал, когато са неактивни.';

  @override
  String get guildSettingsNoAfkChannel => 'Няма AFK канал';

  @override
  String get guildSettingsAfkTimeout => 'Таймаут за AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 минута';

  @override
  String get guildSettingsAfkTimeout5Min => '5 минути';

  @override
  String get guildSettingsAfkTimeout15Min => '15 минути';

  @override
  String get guildSettingsAfkTimeout30Min => '30 минути';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 час';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds секунди';
  }

  @override
  String get guildSettingsSystemChannel => 'Целеви канал';

  @override
  String get guildSettingsSystemChannelHint =>
      'Добре дошли и системните съобщения ще се показват тук.';

  @override
  String get guildSettingsNoSystemChannel => 'Няма системен канал';

  @override
  String get guildSettingsHideJoinMessages =>
      'Скрий съобщенията за присъединяване';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Скрива съобщенията за присъединяване в избрания канал.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Настройки за известия по подразбиране';

  @override
  String get guildSettingsNotificationsAll => 'Всички съобщения';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Известия за всички съобщения';

  @override
  String get guildSettingsNotificationsMentions => 'Само споменавания';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Известия само при споменавания';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Максимум 10 MB. Минимум: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Максимум 10 MB. Минимум: 960×540px (16:9). Показва се в покани в чата.';

  @override
  String get guildSettingsModerationContentFilterTitle =>
      'Филтриране на съдържание';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Автоматично проверяване на съобщенията за изрично съдържание в канали, които не са маркирани за съдържание за възрастни.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Общностите, включени в „Разглеждане“, трябва да сканират съобщенията от всички членове. Не можеш да промениш тази настройка, докато общността ти е включена в „Разглеждане“.';

  @override
  String get guildSettingsContentFilterOff => 'Изкл';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Нека общността се самомодерира';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Филтриране на членове без роли';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Препоръчително за повечето общности';

  @override
  String get guildSettingsContentFilterAll => 'Филтриране на всички';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Максимална защита за пространства, подходящи за семейството';

  @override
  String get guildSettingsContentWarningToggle =>
      'Показване на предупреждение за съдържание';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Превключва подкана за съгласие преди влизане във всеки канал.';

  @override
  String get guildSettingsContentWarningText =>
      'Персонализиран текст за предупреждение';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Тук има чувствително съдържание.';

  @override
  String get guildSettingsModeration2faTitle =>
      'Изискване за двуфакторно удостоверяване';

  @override
  String get guildSettingsModeration2faDescription =>
      'Изискване на двуфакторно удостоверяване за модераторите, преди да могат да забраняват, изключват, временно ограничават или изтриват съобщения.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Изискване на двуфакторно удостоверяване за модераторски действия';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Включи двуфакторното удостоверяване в акаунта си, за да промениш тази настройка';

  @override
  String get guildSettingsEmojiSearchHint => 'Търсене на емоджита';

  @override
  String get guildSettingsEmojiUploadTitle => 'Качване на емоджи';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Слотове за емоджита';

  @override
  String get guildSettingsEmojiDropZone =>
      'Плъзни и пусни файлове с емоджита тук';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Неуспешно зареждане на емоджита. Опитай отново по-късно.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Няма емоджита, отговарящи на търсенето ти.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Достигна максималния брой емоджита. Изтрий някои от съществуващите, за да освободиш място.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Имената на емоджитата трябва да съдържат поне 2 знака и могат да използват букви, цифри и долни черти. Емоджитата трябва да са под $maxSize. Статичните изображения се преоразмеряват до 128x128 пиксела и автоматично се компресират. Анимираните емоджита и SVG файловете вече трябва да отговарят на изискванията за размер.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Някои емоджита не можаха да бъдат добавени';

  @override
  String get guildSettingsEmojiRenameTitle => 'Преименуване на емоджи';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 знака, букви, цифри, долни черти.';

  @override
  String get guildSettingsEmojiColumnName => 'Име';

  @override
  String get guildSettingsEmojiColumnUploader => 'Качено от';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Изтриване на емоджи';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Изтрий :$name:? Това не може да бъде отменено.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Изтриване на това емоджи от хранилището и CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Името на емоджито трябва да е поне 2 знака';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Името на емоджито трябва да е най-много 32 знака';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Невалидно име на емоджи';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Неуспешно преименуване на това емоджи';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Неуспешно изтриване на емоджито';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Позволяване на други да клонират емоджитата ви';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Когато е активирано, членове на други общности могат да използват пряката \"Клониране\" с едно докосване в приложението за вашите персонализирани емотикони. Това не им пречи да запазят изображението и да го качат сами.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Позволяване на други да клонират стикерите ви';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Когато е активирано, членове на други общности могат да използват пряката \"Клониране\" с едно докосване в приложението за вашите персонализирани стикери. Това не им пречи да запазват изображението и да го качват сами.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Само членове с разрешението „$permission“ могат да променят това.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Неуспешно актуализиране на клонирането на емоджита';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Неуспешно актуализиране на клонирането на стикери';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Неанимирани емотикони ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Анимирани емотикони ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Търсене на стикери';

  @override
  String get guildSettingsStickerSlotsTitle => 'Слотове за стикери';

  @override
  String get guildSettingsStickerUploadTitle => 'Качване на стикер';

  @override
  String get guildSettingsStickerDropZone =>
      'Плъзни и пусни файл със стикер тук (един по един)';

  @override
  String get guildSettingsStickerDensity => 'Плътност на стикерите';

  @override
  String get guildSettingsStickerDensityCozy => 'Уютен';

  @override
  String get guildSettingsStickerDensityCompact => 'Компактен';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Неуспешно зареждане на стикери';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Възникна грешка при зареждането на стикерите. Опитай отново.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Няма стикери, отговарящи на търсенето ти.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Достигна максималния брой стикери. Изтрий някои от съществуващите, за да освободиш място.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Стикерите се запазват в размер 320x320 пиксела и трябва да са под $maxSize. Статичните изображения се преоразмеряват и компресират автоматично. Анимираните стикери и SVG файловете трябва да се вместват в ограничението още при качването.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Добавяне на стикер';

  @override
  String get guildSettingsStickerEditTitle => 'Редактиране на стикер';

  @override
  String get guildSettingsStickerNameLabel => 'Име';

  @override
  String get guildSettingsStickerNameHint => 'Моят страхотен стикер';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Описание';

  @override
  String get guildSettingsStickerDescriptionHint => 'Опиши стикера';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Етикети ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Добавяне на етикет';

  @override
  String get guildSettingsStickerTagAdd => 'Добавяне';

  @override
  String get guildSettingsStickerNameRequired => 'Името е задължително';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Името трябва да е поне 2 знака';

  @override
  String get guildSettingsStickerNameTooLong => 'Името трябва да е до 30 знака';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Описанието трябва да е до 500 знака';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Стикерът не можа да бъде създаден';

  @override
  String get guildSettingsStickerDeleteTitle => 'Изтриване на стикер';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Изтрий \"$name\"? Това действие не може да бъде отменено.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Изтриване на този стикер от хранилището и CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Не успях да изтрия този стикер';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'За да създадете уебкука, отворете $channelSettingsPath. Все още можете да редактирате и организирате всички съществуващи уебкуки тук.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Забранени потребители';

  @override
  String get guildSettingsInvitesTableInviter => 'Поканил';

  @override
  String get guildSettingsInvitesTableChannel => 'Канал';

  @override
  String get guildSettingsInvitesTableCode => 'Код';

  @override
  String get guildSettingsInvitesTableUses => 'Използвания';

  @override
  String get guildSettingsInvitesTableCreated => 'Създадена';

  @override
  String get guildSettingsInvitesTableExpires => 'Изтича';

  @override
  String get guildSettingsAuditLogFilterUser => 'Филтриране по потребител';

  @override
  String get guildSettingsAuditLogFilterAction => 'Филтриране по действие';

  @override
  String get createDm => 'Създаване на DM';

  @override
  String get createGroupDm => 'Създаване на групово DM';

  @override
  String get createDmNewMessage => 'Ново съобщение';

  @override
  String get createDmSelectFriends => 'Избери приятели';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Избери приятели, на които да пишеш.';

  @override
  String get createDmSearchFriends => 'Търсене на приятели';

  @override
  String get createDmNoFriendsFound => 'Няма намерени приятели';

  @override
  String get createDmNoFriendsYet => 'Все още нямаш приятели';

  @override
  String get createDmClaimToStartDms => 'Заяви акаунта си, за да започваш DM.';

  @override
  String get createDmVerifyToStartDms =>
      'Потвърди имейла си, за да започнеш DM.';

  @override
  String get createDmVerifyYourEmail => 'Потвърди имейла си';

  @override
  String get createDmNewGroup => 'Нова група';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Създаване на нова група с $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Потвърди новата група';

  @override
  String get createDmCreateNewGroup => 'Създаване на нова група';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Премахване на $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Вече имаш група с тези потребители. Наистина ли искаш да създадеш нова? Няма проблем и така!';

  @override
  String get createDmNoActivityYet => 'Все още няма активност';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Някои потребители не могат да бъдат добавени';

  @override
  String get createDmCreateWithoutThem => 'Създаване без тях';

  @override
  String get createDmUnaddableIntro =>
      'Следните хора не могат да бъдат добавени към това групово DM:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Създаване на групов личен разговор с останалите $count получател(и) и пропускане на останалите?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Няма останали получатели, с които да създадеш групово DM.';

  @override
  String get createDmUnaddableUserNotFound => 'Потребителят не е намерен';

  @override
  String get createDmUnaddableBlocked =>
      'Не можеш да изпратиш съобщение на този потребител';

  @override
  String get createDmUnaddableNotFriends => 'Не е в списъка ти с приятели';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Не разрешава добавяне в групови DM';

  @override
  String get dmListMessagesTitle => 'Съобщения';

  @override
  String get dmListDirectMessagesTitle => 'Директни съобщения';

  @override
  String get dmListFriendsButton => 'Приятели';

  @override
  String get keybindsSearchShortcuts => 'Търсене на клавишни комбинации';

  @override
  String get keybindSectionDefaults => 'По подразбиране';

  @override
  String get keybindSectionMessages => 'Съобщения';

  @override
  String get keybindSectionNavigation => 'Навигация';

  @override
  String get keybindSectionDragAndDrop => 'Плъзгане и пускане';

  @override
  String get keybindSectionChat => 'Чат';

  @override
  String get keybindSectionVoiceAndVideo => 'Глас и видео';

  @override
  String get keybindSectionMisc => 'Разни';

  @override
  String get keybindActionShowShortcutsList =>
      'Показване на списъка с клавишни комбинации';

  @override
  String get keybindActionCopyText => 'Копирай текста';

  @override
  String get keybindActionMarkUnread => 'Маркирай като непрочетено';

  @override
  String get keybindActionFocusTextarea => 'Фокусиране на текстовото поле';

  @override
  String get keybindActionSwitchCommunities => 'Превключване между общности';

  @override
  String get keybindActionSwitchChannels => 'Превключване между канали';

  @override
  String get keybindActionHistoryBack =>
      'Назад в историята на прегледаните канали';

  @override
  String get keybindActionHistoryForward =>
      'Напред в историята на прегледаните канали';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Прескачане между непрочетени канали';

  @override
  String get keybindActionJumpMentionChannels =>
      'Прескачане между непрочетени канали със споменавания';

  @override
  String get keybindActionJumpCurrentCall => 'Към текущия разговор';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Превключване между последната общност и DM';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Превключване към предишна общност или DM';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Превключване към следваща общност или DM';

  @override
  String get keybindActionGoToDms => 'Към директни съобщения';

  @override
  String get keybindActionGoToFirstCommunity => 'Към първата общност';

  @override
  String get keybindActionGoToSecondCommunity => 'Към втората общност';

  @override
  String get keybindActionGoToThirdCommunity => 'Към третата общност';

  @override
  String get keybindActionGoToFourthCommunity => 'Към четвъртата общност';

  @override
  String get keybindActionGoToFifthCommunity => 'Към петата общност';

  @override
  String get keybindActionGoToSixthCommunity => 'Към шестата общност';

  @override
  String get keybindActionGoToSeventhCommunity => 'Към седмата общност';

  @override
  String get keybindActionGoToEighthCommunity => 'Към осмата общност';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Показване/скриване на бързия превключвател';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Създаване на общност или присъединяване към съществуваща';

  @override
  String get keybindActionStartDragAndDrop => 'Започване на плъзгане и пускане';

  @override
  String get keybindActionMove => 'Премести';

  @override
  String get keybindActionDropItem => 'Пускане на елемента';

  @override
  String get keybindActionCancel => 'Отказ';

  @override
  String get keybindActionMarkCommunityRead =>
      'Маркирай общността като прочетена';

  @override
  String get keybindActionMarkChannelRead => 'Маркирай канала като прочетен';

  @override
  String get keybindActionStartGroupDm => 'Започване на групово DM';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Показване/скриване на закачените съобщения';

  @override
  String get keybindActionToggleInbox => 'Показване/скриване на входящите';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Маркирай най-горния канал във входящите като прочетен';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Маркирай всички канали във входящите като прочетени';

  @override
  String get keybindActionToggleMemberList =>
      'Показване/скриване на списъка с членове или гласовия чат';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Показване/скриване на избора на емоджита';

  @override
  String get keybindActionToggleGifPicker =>
      'Показване/скриване на избора на GIF файлове';

  @override
  String get keybindActionToggleStickerPicker =>
      'Показване/скриване на избора на стикери';

  @override
  String get keybindActionScrollChatUp => 'Превъртане на чата нагоре';

  @override
  String get keybindActionScrollChatDown => 'Превъртане на чата надолу';

  @override
  String get keybindActionJumpOldestUnread =>
      'Към най-старото непрочетено съобщение';

  @override
  String get keybindActionFocusComposer => 'Фокусиране на текстовото поле';

  @override
  String get keybindActionUploadFile => 'Качване на файл';

  @override
  String get keybindActionCopyChannelLink => 'Копирай линка към канала';

  @override
  String get keybindActionSendVoiceMessage => 'Изпращане на гласово съобщение';

  @override
  String get keybindActionAnswerCall => 'Отговаряне на входящото повикване';

  @override
  String get keybindActionDeclineCall => 'Отхвърляне на входящото повикване';

  @override
  String get keybindActionStartDmCall => 'Започване на разговор в DM или група';

  @override
  String get keybindActionToggleSoundboard =>
      'Показване/скриване на панела със звуци';

  @override
  String get keybindActionToggleCompactCallView =>
      'Разгъване или свиване на компактен изглед на разговор';

  @override
  String get keybindActionPushToTalkPriority =>
      'Натисни и говори (приоритетно)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Приоритет на гласовата активност';

  @override
  String get keybindActionOpenHelp => 'Отваряне на помощта';

  @override
  String get keybindActionSearchMessages => 'Търсене в съобщенията';

  @override
  String get keybindActionOpenContextMenu => 'Отваряне на контекстното меню';

  @override
  String get keybindActionOpenSettings => 'Отваряне на настройките';

  @override
  String get keybindActionOpenThemeStudio =>
      'Отваряне на студиото за теми в изскачащ прозорец';

  @override
  String get keybindActionZoomIn => 'Увеличаване';

  @override
  String get keybindActionZoomOut => 'Намаляване';

  @override
  String get keybindActionZoomReset => 'Възстановяване на мащаба';

  @override
  String get clipboardPasteFailed =>
      'Не успях да поставя. Буферът за обмен е празен или блокиран за това приложение.';

  @override
  String get homeQuickActionDms => 'Лични съобщения';

  @override
  String get assistantNeedsLogin =>
      'Първо отворете Fluxer и влезте в профила си.';

  @override
  String get assistantNotInVoice => 'Не сте в разговор.';

  @override
  String get assistantNotFound => 'Fluxer не можа да намери това.';

  @override
  String get assistantDmsDisabled =>
      'Директните съобщения са деактивирани в този екземпляр.';

  @override
  String get assistantFailed => 'Fluxer не можа да изпълни това.';

  @override
  String get assistantOkMuted => 'Микрофонът е изключен.';

  @override
  String get assistantOkUnmuted => 'Микрофонът е включен.';

  @override
  String get assistantOkLeftVoice => 'Напуснахте гласовия канал.';

  @override
  String get assistantOkJoinedVoice => 'Присъединяване към гласовия канал.';

  @override
  String get assistantOkStartedCall => 'Започвам разговора.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Статусът е зададен на $status.';
  }

  @override
  String get assistantOkOpened => 'Отварям Fluxer.';

  @override
  String get assistantOkMessageSent => 'Съобщението е изпратено.';

  @override
  String get assistantOkCustomStatusSet =>
      'Персонализираният статус е актуализиран.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Персонализираният статус е изчистен.';

  @override
  String get guildNavbarAnnouncementChannel => 'Канал за обявления';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Публикувайте актуализации, които други общности могат да следват в собствените си канали';

  @override
  String get channelDetailsAnnouncementChannel => 'Канал за обявления';

  @override
  String get channelSettingsAnnouncementChannel => 'Канал за обявления';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Позволява на други общности да следват този канал и да получават копия на това, което публикувате.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Да спре ли да бъде канал за обявления?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count канала следват този канал. Ако го преобразувате в текстов канал, тези следвания ще бъдат премахнати.',
      one:
          '1 канал следва този канал. Ако го преобразувате в текстов канал, това следване ще бъде премахнато.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Ако преобразувате този канал в текстов канал, никой канал вече няма да го следва.';

  @override
  String get channelSettingsConvertChannel => 'Преобразуване';

  @override
  String get channelSettingsConvertFailed =>
      'Не успяхме да преобразуваме този канал';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Други канали все още следват този канал. Премахнете тези следвания, преди да го преобразувате.';

  @override
  String get channelMenuFollow => 'Следвай канала';

  @override
  String get channelFollowTitle => 'Следвай този канал';

  @override
  String get channelFollowBody =>
      'Изберете къде да отиват публикуваните съобщения. Можете да прекратите проследяването по всяко време в Настройки на общността → Уебхукове.';

  @override
  String get channelFollowCommunity => 'Общност';

  @override
  String get channelFollowChannel => 'Канал';

  @override
  String get channelFollowAgeWarning =>
      'Това е канал с възрастово ограничение. Актуализациите могат да отиват само в канали с възрастово ограничение.';

  @override
  String get channelFollowContentWarning =>
      'Този канал има предупреждение за съдържание. Актуализациите могат да отиват само в канали с предупреждение за съдържание или възрастово ограничение.';

  @override
  String get channelFollowHiddenHint =>
      'Общностите и каналите, където не можете да управлявате уебхукове, са скрити.';

  @override
  String get channelFollowEmpty =>
      'Не можете да управлявате уебхукове в никоя общност. Помолете администратор да следва този канал.';

  @override
  String get channelFollowSubmit => 'Следвай';

  @override
  String get channelFollowFailed => 'Неуспешно следване на този канал.';

  @override
  String get channelFollowSuccessTitle => 'Актуализациите са на път!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Съобщенията, публикувани в $sourceName, ще се показват в #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Разбрано!';

  @override
  String get channelFollowBarrier =>
      'Следвайте този канал, за да получавате тези обявления в канал по ваш избор.';

  @override
  String get channelHeaderFollow => 'Следвай канала';

  @override
  String get chatMessagePublish => 'Публикувай';

  @override
  String get chatMessagePublished => 'Публикувано';

  @override
  String get chatMessagePublishConfirmTitle => 'Публикуване на съобщение?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Това ще изпрати копие до всеки канал, който следва този.';

  @override
  String get chatMessagePublishedToast => 'Съобщението е публикувано';

  @override
  String get chatMessageAlreadyPublished =>
      'Това съобщение вече е публикувано.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Неуспешно публикуване на това съобщение';

  @override
  String get chatMessagePublishFailedBody =>
      'Нещо се обърка. Опитайте отново след малко.';

  @override
  String get chatMessagePublishLimitTitle => 'По-бавно';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Можете да публикувате отново след $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Публикувате твърде бързо. Опитайте отново след малко.';

  @override
  String get chatMessageDeletePublished =>
      'Това също премахва копията, които са били изпратени до канали, следващи този.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Редактиране на публикувано съобщение?';

  @override
  String get chatMessageEditPublishedBody =>
      'Това актуализира копията, които бяха изпратени до каналите, следващи този.';

  @override
  String get chatMessageEditPublishedSave => 'Запазване';

  @override
  String get chatMessageEditLimitTitle => 'По-бавно';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Можете да редактирате това публикувано съобщение отново след $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Редактирате това публикувано съобщение твърде бързо. Опитайте отново след малко.';

  @override
  String get chatMessageOriginalDeleted => '[Оригиналното съобщение е изтрито]';

  @override
  String get userTagCommunity => 'Общност';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username настрои този канал да следва $source. Публикуваните там съобщения ще се показват тук.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username настрои този канал да следва $source.';
  }

  @override
  String get publishNudgeNotSent => 'Все още не е изпратено до последователи.';

  @override
  String get publishNudgeHideForever => 'Не показвай повече';

  @override
  String get publishNudgeDismiss => 'Скрий';

  @override
  String get channelSettingsFollowedChannels => 'Следвани канали';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Канали за обявления, които този канал следва. Прекратете следването, за да спрете да получавате копия.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Канали за обявления, следвани от канали в тази общност.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'От $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Актуализациите са на пауза, защото изходният канал вече не е наличен.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Да се прекрати ли следването на $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Този канал ще спре да получава копия от онзи канал за обявления.';

  @override
  String get channelSettingsUnfollow => 'Прекрати следването';

  @override
  String get crosspostCommunityTitle => 'Общност';

  @override
  String get crosspostGoToCommunity => 'Към общността';

  @override
  String get crosspostJoinCommunity => 'Присъединяване към общността';

  @override
  String get crosspostSourceFailed =>
      'Не успяхме да заредим тази общност. Опитайте отново след малко.';

  @override
  String crosspostMembers(int count) {
    return '$count членове';
  }

  @override
  String crosspostOnline(int count) {
    return '$count онлайн';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минути',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      one: '1 секунда',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Неподдържан тип канал';

  @override
  String get channelUnsupportedBody =>
      'Тази версия на приложението не поддържа този тип канал.';

  @override
  String get channelDetailsUnsupportedChannel => 'Неподдържан канал';

  @override
  String get forumChannelTypeForum => 'Форум';

  @override
  String get forumChannelTypeForumDescription =>
      'Публикации, организирани по тема и етикети';

  @override
  String get forumChannelTypeMedia => 'Медия';

  @override
  String get forumChannelTypeMediaDescription =>
      'Публикации, изградени около изображения и видеоклипове';

  @override
  String get forumNewPost => 'Нова публикация';

  @override
  String get forumNewMediaPost => 'Нова медийна публикация';

  @override
  String get forumSearchPosts => 'Търсене в публикации';

  @override
  String get forumViewOptions => 'Сортиране и изглед';

  @override
  String get forumSearchIndexing =>
      'Търсенето все още се подготвя за тази общност. Публикациите ще се появят тук веднага щом е готово.';

  @override
  String get forumNoPosts => 'Все още няма публикации';

  @override
  String get forumNoPostsHint => 'Бъди първият, който ще започне разговор тук.';

  @override
  String get forumNoSearchResults =>
      'Няма публикации, отговарящи на търсенето ти';

  @override
  String get forumNoSearchResultsHint =>
      'Опитай други думи или изчисти филтъра по етикети.';

  @override
  String get forumCreateFirstPost => 'Създай първата публикация';

  @override
  String get forumOlderPosts => 'По-стари публикации';

  @override
  String get forumPostsLoadFailed =>
      'Публикациите не можаха да бъдат заредени.';

  @override
  String get forumRetry => 'Опитай отново';

  @override
  String get forumPostPinned => 'Закачено';

  @override
  String get forumPostLocked => 'Заключена';

  @override
  String get forumPostArchived => 'Архивирана';

  @override
  String get forumPostNewBadge => 'Нови';

  @override
  String get forumPostStarterDeleted => 'Първоначалното съобщение е изтрито.';

  @override
  String get forumPostBlockedAuthor =>
      'Публикация от човек, когото си блокирал';

  @override
  String get threadBlockedAuthor => 'Нишка от човек, когото си блокирал';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нови съобщения',
      one: '$count ново съобщение',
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
  String get forumPostReact => 'Добави реакцията по подразбиране';

  @override
  String get forumOpenPost => 'Отвори публикацията';

  @override
  String get forumEditTags => 'Редактиране на етикети';

  @override
  String get forumSaveTags => 'Запази етикетите';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Избери до $count етикета.',
      one: 'Избери до 1 етикет.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Закачи публикацията';

  @override
  String get forumUnpinPost => 'Откачи публикацията';

  @override
  String get forumMarkPostRead => 'Маркирай като прочетено';

  @override
  String get forumReportPost => 'Докладване на публикацията';

  @override
  String get forumCopyPostLink => 'Копирай линка';

  @override
  String get forumPostGuidelines => 'Насоки за публикуване';

  @override
  String get forumGuidelinesPlaceholder =>
      'Кажи на хората какво да публикуват тук и как да го правят.';

  @override
  String get forumPostTitle => 'Заглавие';

  @override
  String get forumPostMessage => 'Съобщение';

  @override
  String get forumPostMessagePlaceholder =>
      'Напиши първото съобщение на публикацията си';

  @override
  String get forumPostMediaPlaceholder => 'Добави надпис';

  @override
  String get forumPostTags => 'Етикети';

  @override
  String get forumPostTagsRequired => 'Етикети (задължително)';

  @override
  String get forumPostAddMedia => 'Добави медия';

  @override
  String get forumPostAddFile => 'Добави файл';

  @override
  String get forumPostRemoveAttachment => 'Премахване на прикачен файл';

  @override
  String get forumPostSubmit => 'Публикувай';

  @override
  String get forumPostTitleRequired => 'Дай заглавие на публикацията си.';

  @override
  String get forumPostMediaRequired =>
      'Добави поне едно изображение или видео, за да публикуваш тук.';

  @override
  String get forumPostContentRequired => 'Напиши съобщение или добави файл.';

  @override
  String get forumSortLatestActivity => 'Последна активност';

  @override
  String get forumSortCreationTime => 'Дата на публикуване';

  @override
  String get forumLayoutList => 'Изглед в списък';

  @override
  String get forumLayoutGallery => 'Изглед в галерия';

  @override
  String get forumNewPostsUnread => 'Показвай нови публикации като непрочетени';

  @override
  String get forumNewPostsUnreadDescription =>
      'Маркирай този канал като непрочетен, когато някой създаде публикация.';

  @override
  String get forumPostSlowmode => 'Бавен режим за публикации';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Изчакване между създаването на публикации. „$bypassSlowmodePermissionLabel“ може да го заобиколи.';
  }

  @override
  String get forumMessageSlowmode => 'Бавен режим за съобщения в публикациите';

  @override
  String get forumMessageSlowmodeDescription =>
      'Бавен режим, прилаган към съобщенията в новите публикации.';

  @override
  String get forumDefaultAutoArchive => 'Скриване след неактивност';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Новите публикации се архивират след толкова време без активност.';

  @override
  String get forumDefaultReaction => 'Реакция по подразбиране';

  @override
  String get forumSetDefaultReaction => 'Избери емоджи';

  @override
  String get forumChangeDefaultReaction => 'Промени';

  @override
  String get forumRemoveDefaultReaction => 'Премахване';

  @override
  String get forumDefaultSortOrder => 'Подредба по подразбиране';

  @override
  String get forumDefaultLayout => 'Изглед по подразбиране';

  @override
  String get forumTagMatchSetting => 'Филтър по етикети';

  @override
  String get forumTagMatchSome => 'Съвпадение с който и да е избран етикет';

  @override
  String get forumTagMatchAll => 'Съвпадение с всички избрани етикети';

  @override
  String get forumRequireTag => 'Изисквай етикети';

  @override
  String get forumRequireTagDescription =>
      'Хората трябва да изберат поне един етикет, когато създават публикация.';

  @override
  String get forumHideMediaDownloads =>
      'Скриване на опциите за изтегляне на медии';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Скрий изтеглянето, отварянето в браузър и копирането на връзка за изображенията и видеоклиповете в публикациите.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Етикети ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Етикетите помагат на хората да намират и филтрират публикации. Само модераторите могат да поставят модерирани етикети.';

  @override
  String get forumCreateTag => 'Създаване на етикет';

  @override
  String get forumEditTag => 'Редактиране на етикет';

  @override
  String get forumSaveTag => 'Запази етикета';

  @override
  String get forumDeleteTag => 'Изтриване на етикет';

  @override
  String get forumTagName => 'Име на етикет';

  @override
  String get forumTagEmoji => 'Емоджи';

  @override
  String get forumTagRemoveEmoji => 'Премахни емоджито';

  @override
  String get forumTagModerated => 'Само модераторите могат да го поставят';

  @override
  String get forumTagModeratedDescription =>
      'Само членове, които могат да управляват нишки, могат да поставят или премахват този етикет.';

  @override
  String get forumTagModeratedBadge => 'Модериран';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Можеш да публикуваш отново след $seconds секунди.',
      one: 'Можеш да публикуваш отново след 1 секунда.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Да се започне ли в P2P режим?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Аудиото и видеото се предават директно между участниците с по-малко забавяне. Другите участници могат да видят IP адреса ти. Могат да участват до $maxParticipants души. Който не може да се свърже директно, не може да участва, докато някой не превключи към стандартен разговор.';
  }

  @override
  String get voiceP2pStartConfirm => 'Започни в P2P режим';

  @override
  String get voiceP2pStartStandard => 'Започни стандартен разговор';

  @override
  String get voiceP2pJoinTitle => 'Да се присъединиш ли към P2P разговор?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Този разговор свързва участниците директно. Другите участници могат да видят IP адреса ти. Могат да участват до $maxParticipants души. Ако не можеш да се свържеш директно, няма да можеш да участваш, докато някой не превключи към стандартен разговор.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Този канал позволява само P2P разговори. Участниците се свързват директно и могат да видят IP адреса ти. Могат да участват до $maxParticipants души. Ако не можеш да се свържеш директно, няма да можеш да участваш.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Присъединяване';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Не питай отново, винаги се съгласявай';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Винаги приемай присъединяване към P2P разговори';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Присъединявай се към P2P разговори без питане. Другите участници могат да видят IP адреса ти.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Директна връзка. Аудиото и видеото са шифровани между участниците.';

  @override
  String get voiceP2pSwitchToStandard => 'Превключи към стандартен разговор';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Всички в разговора преминават към стандартен разговор през сървъра.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Не можа да се осъществи директна връзка. Напусни разговора или превключи всички към стандартен разговор.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P разговорите в момента са недостъпни.';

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
      'Този разговор е P2P и изисква съгласието ти, за да се присъединиш.';

  @override
  String get voiceChannelFullError => 'Този разговор е пълен.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Споделянето на екрана от това устройство не е налично в P2P разговори.';

  @override
  String get channelMenuJoinP2p => 'Започни P2P разговор';

  @override
  String get channelSettingsRtcP2pLabel => 'Само P2P разговори';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Участниците се свързват директно и могат да виждат IP адресите си един на друг. Всеки трябва да се съгласи, преди да се присъедини. Могат да участват до $maxParticipants души.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Не може да се осъществи директна връзка с $name';
  }

  @override
  String get favoritesRenameCategory => 'Преименуване на категория';

  @override
  String get friendAcceptFailedTitle =>
      'Поканата за приятелство не можа да бъде приета';

  @override
  String get friendAcceptUnavailable =>
      'Тази покана за приятелство вече не е налична. Обнови и опитай отново.';

  @override
  String get friendAcceptClaimToAccept =>
      'Завърши регистрацията, за да приемаш покани за приятелство.';

  @override
  String get friendAcceptFailedMessage =>
      'Поканата за приятелство не можа да бъде приета. Опитай отново.';

  @override
  String get friendCancelFailedTitle =>
      'Поканата за приятелство не можа да бъде отменена';

  @override
  String get friendIgnoreFailedTitle =>
      'Неуспешно игнориране на покана за приятелство';

  @override
  String get friendIgnoreFailedMessage =>
      'Поканата за приятелство не можа да бъде игнорирана. Опитай отново.';

  @override
  String get friendRemoveFailedTitle => 'Неуспешно премахване на приятел';

  @override
  String get friendRemoveFailedMessage =>
      'Този приятел не можа да бъде премахнат. Опитай отново.';

  @override
  String get userBlockFailedTitle => 'Потребителят не можа да бъде блокиран';

  @override
  String get userBlockSystemAccount => 'Този акаунт не може да бъде блокиран.';

  @override
  String get userBlockFailedMessage =>
      'Потребителят не можа да бъде блокиран. Опитай отново.';

  @override
  String get userUnblockFailedTitle =>
      'Потребителят не можа да бъде отблокиран';

  @override
  String get userUnblockFailedMessage =>
      'Потребителят не можа да бъде отблокиран. Опитай отново.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Да отмениш ли поканата за приятелство до $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Нещо се обърка';

  @override
  String get errorUnexpectedTryAgain =>
      'Възникна неочаквана грешка. Опитай отново.';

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
  String get errorMessagingPausedTitle => 'Изпращането на съобщения е на пауза';

  @override
  String get errorMessagingPausedMessage =>
      'Изпращането на съобщения от акаунта ти е на пауза. Погледни имейла си: остава само една бърза стъпка, за да продължиш.';

  @override
  String get errorFeatureDisabledTitle => 'Функцията е временно деактивирана';

  @override
  String get errorFeatureDisabledMessage =>
      'Тази функция е поставена на пауза. Опитай отново по-късно.';

  @override
  String get dmErrorStartConversationTitle =>
      'Неуспешно започване на разговора';

  @override
  String get dmErrorCannotMessageMessage =>
      'Може да не приемат съобщения от теб или вече да нямате обща общност.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Този потребител вече не съществува. Обнови и опитай отново.';

  @override
  String get dmErrorClaimMessage =>
      'Трябва да заявиш акаунта си, преди да можеш да започнеш директно съобщение.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Трябва да потвърдиш имейл адреса си, преди да можеш да започнеш директно съобщение.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Тази група има твърде много хора';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Добавил си повече хора, отколкото позволява едно групово DM. Премахни няколко и опитай отново.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Достигна лимита за групови DM';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Ти или някой, когото добавяш, вече има максималния брой отворени групови DM. Напусни едно и опитай отново.';

  @override
  String get groupDmAddFailedTitle => 'Неуспешно добавяне към групата';

  @override
  String get groupDmInviteFailedTitle =>
      'Неуспешно създаване на линк за покана';

  @override
  String get dmCloseFailedTitle => 'Неуспешно затваряне на DM';

  @override
  String get groupDmLeaveFailedTitle => 'Неуспешно напускане на групата';

  @override
  String get inviteJoinFailedTitle => 'Неуспешно присъединяване към общността';

  @override
  String get inviteErrorPausedMessage =>
      'Администраторите спряха поканите и в момента не можеш да се присъединиш.';

  @override
  String get inviteErrorAtCapacityTitle => 'Общността е пълна';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Тази общност е достигнала максималния си лимит за членове и в момента не приема нови членове.';

  @override
  String get inviteErrorPresenceTitle => 'Изисква се активна връзка';

  @override
  String get inviteErrorPresenceMessage =>
      'Временните покани изискват активна връзка. Провери връзката си и опитай отново.';

  @override
  String get inviteErrorBannedTitle => 'Наложена ти е забрана';

  @override
  String get inviteErrorBannedMessage =>
      'Наложена ти е забрана в тази общност и не можеш да се присъединиш.';

  @override
  String get inviteErrorIpBannedTitle => 'На IP адреса ти е наложена забрана';

  @override
  String get inviteErrorIpBannedMessage =>
      'На IP адреса ти е наложена забрана в тази общност и не можеш да се присъединиш.';

  @override
  String get inviteErrorClaimTitle => 'Изисква се потвърждение на акаунта';

  @override
  String get inviteErrorClaimMessage =>
      'Първо добави имейл и парола към акаунта си.';

  @override
  String get leaveCommunityFailedTitle => 'Неуспешно напускане на общността';

  @override
  String get leaveCommunityFailedMessage =>
      'В момента напускането не е възможно. Опитай отново след малко.';

  @override
  String get chatSendFailedTitle => 'Съобщението ти не беше изпратено';

  @override
  String get chatSendFailedMessage =>
      'Опитай да изпратиш съобщението си отново.';

  @override
  String get chatSendTooQuickTitle => 'Изпращаш съобщения твърде бързо';

  @override
  String get chatRateLimitedMessage =>
      'По-бавно — изчакай малко, преди да опиташ отново.';

  @override
  String get chatMatureContentTitle =>
      'Съдържанието за възрастни не е позволено';

  @override
  String get chatMatureContentGuildMessage =>
      'Този канал не е маркиран за съдържание за възрастни. Съдържание за възрастни може да се изпраща само в канали, маркирани за съдържание за възрастни. Помоли модератор да обнови този канал, ако е уместно.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Ти или човекът, с когото пишеш, сте избрали да блокирате чувствителни медии в директните съобщения. Всеки от вас може да промени това в $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Тази група не е маркирана за съдържание за възрастни. Собственикът на групата може да включи „Съдържание за възрастни“ в настройките на групата, ако всички в нея са навършили 18 години.';

  @override
  String get chatFileTooLargeTitle => 'Файлът е твърде голям';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Един или повече файлове, които се опитваш да качиш, надвишават максималния размер от $maxSize на файл.';
  }

  @override
  String get chatHeavyTitle => 'Леле, това е тежко';

  @override
  String get chatReactionsHeavyMessage =>
      'Това е доста тежко съобщение. Някои реакции трябва да бъдат премахнати, преди да можеш да добавиш още.';

  @override
  String get chatReactionTimedOut =>
      'Не можеш да добавяш нови реакции, докато си с наложено време за изчакване.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      one: '$count файл',
    );
    return 'Можеш да качваш само $_temp0 наведнъж. Опитай отново с по-малко файлове.';
  }

  @override
  String get chatEditTooQuickTitle => 'Редактираш съобщения твърде бързо';

  @override
  String get chatEditFailedMessage =>
      'Опитай да редактираш съобщението си отново.';

  @override
  String get chatDeleteTooQuickTitle => 'Изтриваш съобщения твърде бързо';

  @override
  String get chatDeleteTooQuickMessage =>
      'Изчакай малко, преди да изтриеш още съобщения.';

  @override
  String get chatDeleteFailedTitle => 'Съобщението не можа да бъде изтрито';

  @override
  String get chatDeleteFailedMessage => 'Опитай да изтриеш съобщението отново.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Прикаченият файл не можа да бъде изтрит';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Опитай отново да изтриеш този прикачен файл.';

  @override
  String get chatAltTextFailedTitle =>
      'Неуспешно актуализиране на алтернативния текст';

  @override
  String get chatAltTextUnknownMessage => 'Това съобщение вече не съществува.';

  @override
  String get chatAltTextNoPermission =>
      'Не можеш да редактираш това съобщение.';

  @override
  String get chatAltTextUnavailable =>
      'Редактирането е временно недостъпно. Опитай отново по-късно.';

  @override
  String get chatAltTextFailedMessage =>
      'Алтернативният текст не можа да бъде актуализиран. Опитай отново.';

  @override
  String get chatPinFailedTitle => 'Неуспешно закачане на съобщението';

  @override
  String get chatUnpinFailedTitle => 'Неуспешно откачане на съобщението';

  @override
  String get chatPinFailedMessage => 'Нещо се обърка. Опитай отново по-късно.';

  @override
  String get chatPinBlockedMessage =>
      'В момента не можеш да взаимодействаш с този потребител.';

  @override
  String get bookmarkLimitTitle => 'Достигнат лимит за отметки';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отметки',
      one: '$count отметка',
    );
    return 'Достигна лимита от $_temp0. Премахни една, за да добавиш друга.';
  }

  @override
  String get errorContentBlockedTitle => 'Съдържанието е блокирано';

  @override
  String get errorContentBlockedMessage =>
      'Действието ти не можа да бъде извършено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с поддръжката.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Действието ти не можа да бъде извършено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с администраторите на тази инстанция.';

  @override
  String get channelDeletedToast => 'Каналът е изтрит';

  @override
  String get categoryDeletedToast => 'Категорията е изтрита';

  @override
  String get channelDeleteNoPermissionTitle => 'Не можеш да изтриеш това';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Нямаш разрешение да изтриеш този канал.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Нямаш разрешение да изтриеш тази категория.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Вече не съществува';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Този канал вече не съществува. Може вече да е бил изтрит.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Тази категория вече не съществува. Може вече да е била изтрита.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Каналът не можа да бъде изтрит';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Неуспешно изтриване на тази категория';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Неуспешно актуализиране на разрешенията за канала';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Настройките на канала не можаха да бъдат запазени';

  @override
  String get emojiSlotsFullTitle => 'Няма свободни слотове за емоджита';

  @override
  String get stickerSlotsFullTitle => 'Няма свободни слотове за стикери';

  @override
  String get emojiSomeFailedMessage =>
      'Прегледай тези файлове и опитай отново с по-малки или по-прости изображения.';

  @override
  String get emojiNameInvalidCharacters =>
      'Имената на емоджитата могат да съдържат само букви, цифри и долни черти.';

  @override
  String get emojiErrorGoneTitle => 'Това емоджи вече не съществува';

  @override
  String get emojiRenameGoneMessage =>
      'Възможно е да е било изтрито. Името беше върнато към предишното.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Не можеш да преименуваш това емоджи';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Нямаш разрешение да преименуваш това емоджи. Името беше върнато към предишното.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Изчакай малко и опитай да преименуваш отново.';

  @override
  String get emojiRenameFailedMessage =>
      'Името беше върнато към предишното. Опитай отново след малко.';

  @override
  String get emojiDeleteGoneMessage => 'Изглежда, че вече е изтрито.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Не можеш да изтриеш това емоджи';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Нямаш разрешение да изтриеш това емоджи.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Изчакай малко и опитай да изтриеш отново.';

  @override
  String get stickerTooLargeTitle => 'Стикерът е твърде голям';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Услугата за качване отхвърли този стикер, тъй като е по-голям от $maxSize. Опитай с по-малък файл, по-опростено изображение или по-кратка анимация.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Нещо се обърка при подготовката на този стикер. Опитай друг файл или опитай отново след малко.';

  @override
  String get stickerUpdateFailedTitle =>
      'Стикерът не можа да бъде актуализиран';

  @override
  String get moderationTimeoutFailed =>
      'Неуспешно налагане на време за изчакване на члена. Опитай отново.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Неуспешно премахване на времето за изчакване. Опитай отново.';

  @override
  String get moderationKickFailed =>
      'Неуспешно изгонване на члена. Опитай отново.';

  @override
  String get moderationBanFailed =>
      'Неуспешно забраняване на достъпа на члена. Опитай отново.';

  @override
  String get transferOwnershipFailedTitle =>
      'Неуспешно прехвърляне на собствеността';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'В момента собствеността не може да бъде прехвърлена на $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Неуспешно отменяне на забраната';

  @override
  String get voiceModerationNoPermissionTitle => 'Не можеш да направиш това';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Нямаш разрешение да извършиш това действие с този член.';

  @override
  String get voiceModerationLeftTitle => 'Участникът напусна разговора';

  @override
  String get voiceModerationLeftMessage =>
      'Този член вече не е свързан с гласов канал.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Членът не е намерен';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Този член вече не е в общността. Обнови и опитай отново.';

  @override
  String get voiceJoinTimedOut =>
      'Не можеш да се присъединиш, докато си с наложено време за изчакване.';

  @override
  String get voiceJoinClaimAccount =>
      'Заяви акаунта си, за да се присъединиш към този гласов канал.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Заяви акаунта си, за да започваш или да се присъединяваш към разговори 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Този гласов канал е достигнал лимита си за потребители. Опитай отново по-късно или се присъедини към друг канал.';

  @override
  String get voiceJoinConnectionLimit =>
      'Достигна лимита за връзки в този гласов канал.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Този гласов канал вече не е наличен.';

  @override
  String get avatarUploadFailedTitle => 'Неуспешно качване на аватара';

  @override
  String get bannerUploadFailedTitle => 'Неуспешно качване на банер';

  @override
  String get animatedImageUseStatic => 'Вместо това качи статично изображение.';

  @override
  String get passkeyDeleteFailedTitle =>
      'Неуспешно изтриване на ключ за достъп';

  @override
  String get premiumPaymentsUnavailableTitle => 'Плащанията не са налични';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Плащанията временно не са налични. Опитай отново след малко.';

  @override
  String get premiumNoSubscriptionTitle => 'Няма активен абонамент';

  @override
  String get premiumNoSubscriptionMessage =>
      'Не успяхме да намерим активен абонамент за този акаунт. Презареди и опитай отново.';

  @override
  String get premiumAlreadyCancelingTitle => 'Анулирането вече е насрочено';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Абонаментът ти вече е настроен да се анулира в края на периода ти на таксуване.';

  @override
  String get premiumNotCancelingTitle =>
      'Абонаментът не е насрочен за анулиране';

  @override
  String get premiumNotCancelingMessage =>
      'Абонаментът ти не е настроен за анулиране, така че няма какво да активираш отново.';

  @override
  String get premiumCancelFailedTitle =>
      'Абонаментът ти не можа да бъде анулиран';

  @override
  String get premiumCancelFailedMessage =>
      'Нещо се обърка при анулирането на абонамента ти. Опитай отново след малко.';

  @override
  String get premiumReactivateFailedTitle =>
      'Абонаментът ти не можа да бъде активиран отново';

  @override
  String get premiumReactivateFailedMessage =>
      'Нещо се обърка при повторното активиране на абонамента ти. Опитай отново след малко.';

  @override
  String get premiumRefundConfirmTitle =>
      'Да възстановим ли сумата за последната ти покупка?';

  @override
  String get premiumRefundConfirmBody =>
      'Това възстановява сумата по последната ти фактура и анулира всички свързани абонаменти. Няма да можеш да поискаш ново самостоятелно възстановяване в следващите 30 дни.';

  @override
  String get premiumRefundConfirm => 'Възстановяване на сума за покупка';

  @override
  String get premiumRefundIssuedToast =>
      'Възстановяването е извършено. Може да отнеме няколко работни дни, докато се появи.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Извън срока за възстановяване на сума';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Последната ти покупка вече не е в срока за възстановяване на сума. Свържи се с поддръжката при проблеми с таксуването.';

  @override
  String get premiumRefundCooldownTitle => 'Наскоро заяви възстановяване';

  @override
  String get premiumRefundCooldownMessage =>
      'Наскоро вече възстанови сума самостоятелно. Можеш да го направиш отново, след като изтече периодът на изчакване.';

  @override
  String get premiumRefundNothingTitle => 'Няма нищо за възстановяване';

  @override
  String get premiumRefundNothingMessage =>
      'Не успяхме да намерим скорошна покупка за възстановяване на сума по този акаунт.';

  @override
  String get premiumRefundFailedTitle =>
      'Неуспешно възстановяване на сумата за тази покупка';

  @override
  String get premiumRefundFailedMessage =>
      'Нещо се обърка при възстановяването на сумата. Свържи се с поддръжката, ако това продължава да се случва.';

  @override
  String get premiumVerifyEmailTitle => 'Първо потвърди имейла си';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Трябва да потвърдиш имейла си, преди да можеш да закупиш $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Плащането е недостъпно';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Плащането е блокирано за този акаунт. Свържи се с $supportEmail, ако имаш нужда от помощ.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Плащането е блокирано за този акаунт.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Няма връзка с $domain. Провери интернет връзката си и опитай отново.';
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
