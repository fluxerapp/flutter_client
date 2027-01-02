// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class FluxerLocalizationsRu extends FluxerLocalizations {
  FluxerLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get chatJumpToPresent => 'Перейти к новым сообщениям';

  @override
  String get chatViewingOlderMessages => 'Вы просматриваете старые сообщения';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Перейти к первому непрочитанному сообщению';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Отметить как прочитанное';

  @override
  String get chatNewMessagesBarMarkRead => 'Отметить прочитанным';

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

    return '$unreadCountString+ новых сообщений с $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нового сообщения',
      many: '$unreadCount новых сообщений',
      few: '$unreadCount новых сообщения',
      one: '$unreadCount новое сообщение',
    );
    return '$_temp0 с $compactTime';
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

    return '$unreadCountString+ новых с $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нового',
      many: '$unreadCount новых',
      few: '$unreadCount новых',
      one: '$unreadCount новое',
    );
    return '$_temp0 с $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Что-то не так с сервером.\nПостараемся исправить в ближайшее время!';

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
  String get gatewayReconnectingToast => 'Переподключение…';

  @override
  String get gatewayReconnectTryAgain => 'Повторить';

  @override
  String get gatewayConnectedToast => 'Подключено';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Нет подключения к сети. Fluxer переподключится, когда вы снова будете в сети.';

  @override
  String get sessionExpiredToast =>
      'Ваша сессия истекла. Пожалуйста, войдите снова.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Ваш аккаунт будет удалён $date. Если вы войдёте до этой даты, удаление будет отменено.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Ваш аккаунт запланирован к удалению. Если вы войдёте до даты удаления, оно будет отменено.';

  @override
  String get accountDeletionImmediateNotice =>
      'Мы удаляем ваш аккаунт прямо сейчас. Если к аккаунту привязан адрес электронной почты, мы сообщим вам по почте, когда удаление завершится.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Мы удаляем ваш аккаунт прямо сейчас.';

  @override
  String get accountDisabledNotice =>
      'Ваш аккаунт отключён. Войдите снова, когда захотите им воспользоваться.';

  @override
  String splashStartupFailed(String error) {
    return 'Не удалось запустить: $error';
  }

  @override
  String get retry => 'Повторить';

  @override
  String get splashConnectionLost => 'Соединение потеряно';

  @override
  String get splashViewOnStatusPage => 'Посмотреть на странице статуса';

  @override
  String get splashConnectionIssuesPrompt => 'Проблемы с подключением?';

  @override
  String get splashStatusPageLink => 'Страница статуса';

  @override
  String get splashReadIncident => 'Подробнее об инциденте';

  @override
  String get splashIncidentHistory => 'История инцидентов';

  @override
  String get nagbarLearnMore => 'Подробнее';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Технические работы запланированы на $localizedTime. Ожидаемая продолжительность: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Проводятся технические работы. Ожидаемая продолжительность: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Технические работы завершены.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Привет, $displayName! Подтвердите аккаунт, чтобы не потерять к нему доступ.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Привет, $displayName! Пожалуйста, подтвердите свой адрес электронной почты.';
  }

  @override
  String get verificationResendEmail => 'Отправить письмо повторно';

  @override
  String get verificationEmailSent =>
      'Письмо для подтверждения отправлено. Проверьте входящие.';

  @override
  String get verificationEmailRateLimited =>
      'Вы запросили слишком много писем с подтверждением. Подождите немного и попробуйте снова.';

  @override
  String get nagbarOpenSettings => 'Открыть настройки';

  @override
  String get systemPermissionSettingsTitle => 'Включить разрешение';

  @override
  String get systemPermissionSettingsOpenSettings => 'Открыть настройки';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'У $productName нет доступа к вашему микрофону. Вы можете включить его в настройках конфиденциальности вашего устройства.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'У $productName нет доступа к вашей камере. Вы можете включить его в настройках конфиденциальности устройства.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'У $productName нет доступа к вашей фотогалерее. Вы можете включить его в настройках конфиденциальности вашего устройства.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'У $productName нет разрешения на отправку уведомлений. Вы можете включить его в настройках устройства.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Ваша подписка не была продлена, но у вас все еще есть доступ к преимуществам $productName до $graceDate. Примите меры сейчас, иначе вы потеряете все преимущества.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Не удалось продлить вашу подписку на $productName. Преимущества $productName сохранятся у вас до $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Ваша подписка на $productName истекла. Продлите её сейчас, чтобы сохранить свои преимущества.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Ваша подписка на $productName истекла.';
  }

  @override
  String get nagbarManageSubscription => 'Управлять подпиской';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Добро пожаловать в $productFullName. Изучите преимущества вашего $productName и управляйте подпиской.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Посмотреть функции $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'У вас есть новый подарочный код в инвентаре подарков.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'У вас $count новых подарочных кодов в инвентаре подарков.';
  }

  @override
  String get nagbarViewGiftInventory => 'Посмотреть подарки';

  @override
  String get nagbarVisionaryMfa =>
      'Включите двухфакторную аутентификацию для защиты вашей учётной записи Visionary.';

  @override
  String get nagbarEnableMfa => 'Включить двухфакторную аутентификацию';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Включите уведомления, чтобы не пропускать сообщения и упоминания.';

  @override
  String get nagbarEnableNotifications => 'Включить уведомления';

  @override
  String get email => 'Эл. почта';

  @override
  String get emailInvalid =>
      'Пожалуйста, введите действительный адрес электронной почты.';

  @override
  String get password => 'Пароль';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get logIn => 'Войти';

  @override
  String get logInWithPasskey => 'Войти с помощью ключа доступа';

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
          'Входя в аккаунт, вы принимаете <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>.',
      'terms':
          'Входя в аккаунт, вы принимаете <terms>Условия использования</terms>.',
      'other':
          'Входя в аккаунт, вы принимаете <privacy>Политику конфиденциальности</privacy>.',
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
    return 'Продолжить через $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Войти через систему единого входа вашей организации.';

  @override
  String get failedToStartSso => 'Не удалось запустить SSO';

  @override
  String get ssoCancelled => 'Вход через SSO был отменен';

  @override
  String preferSso(String provider) {
    return 'Предпочитаете использовать SSO? Продолжите через $provider.';
  }

  @override
  String get needAccountPrompt => 'Нужен аккаунт? ';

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
  String get cancel => 'Отмена';

  @override
  String get ipAuthCheckEmail => 'Проверьте почту';

  @override
  String ipAuthDescription(String email) {
    return 'Мы отправили ссылку для авторизации этого входа на $email. Пожалуйста, проверьте свой почтовый ящик.';
  }

  @override
  String get ipAuthConnectionLost => 'Соединение потеряно';

  @override
  String get ipAuthConnectionLostDescription =>
      'Мы потеряли соединение в ожидании авторизации. Пожалуйста, попробуйте снова.';

  @override
  String get ipAuthLinkExpired => 'Ссылка для входа истекла';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Срок действия этой ссылки авторизации истек. Пожалуйста, войдите снова.';

  @override
  String get ipAuthResendEmail => 'Отправить письмо повторно';

  @override
  String get ipAuthResent => 'Отправлено повторно';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsс';
  }

  @override
  String get back => 'Назад';

  @override
  String get next => 'Далее';

  @override
  String get create => 'Создать';

  @override
  String get mfaTitle => 'Двухфакторная аутентификация';

  @override
  String get mfaChooseMethod => 'Выберите способ проверки';

  @override
  String get mfaMethodTotp => 'Приложение-аутентификатор';

  @override
  String get mfaMethodWebauthn => 'Ключ безопасности / ключ доступа';

  @override
  String get mfaTotpDescription =>
      'Введите 6-значный код из вашего приложения-аутентификатора или один из ваших резервных кодов.';

  @override
  String get mfaCodeLabel => 'Код';

  @override
  String get mfaTryAnotherMethod => 'Попробовать другой способ';

  @override
  String get mfaPasskeyUnavailable =>
      'Ключи доступа с этого экземпляра не работают в этом приложении, а других способов проверки у вашего аккаунта нет. Войдите через веб-версию.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Попробовать ключ безопасности / ключ доступа';

  @override
  String get mfaUseBackupCode => 'Использовать резервный код';

  @override
  String get mfaUseAuthenticatorCode =>
      'Использовать код из приложения-аутентификатора';

  @override
  String get accountSelectorTitle => 'Выберите аккаунт';

  @override
  String get accountSelectorDescription =>
      'Выберите аккаунт или добавьте новый.';

  @override
  String get accountAdd => 'Добавить аккаунт';

  @override
  String get accountRemoveDescription =>
      'Это удалит сохраненную сессию для этого аккаунта.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Выйти из аккаунта $identifier?';
  }

  @override
  String get accountExpired => 'Истек срок действия';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Ваш сеанс для $name истек. Войдите снова.';
  }

  @override
  String get accountManageTitle => 'Управление аккаунтами';

  @override
  String get accountSwitchFailed =>
      'Не удалось сменить аккаунт. Повторите попытку.';

  @override
  String get profileTabMenuSwitchAccounts => 'Сменить аккаунт';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Установить статус';

  @override
  String get statusOnlineStatusSection => 'Статус в сети';

  @override
  String get statusOnline => 'В сети';

  @override
  String get statusIdle => 'Неактивен';

  @override
  String get statusDnd => 'Не беспокоить';

  @override
  String get statusInvisible => 'Невидимый';

  @override
  String get statusOffline => 'Не в сети';

  @override
  String get statusUntilIChangeIt => 'Пока не изменю';

  @override
  String get statusDontClear => 'Не очищать';

  @override
  String get statusFor10Seconds => 'На 10 секунд';

  @override
  String get statusClearAfter10Seconds => '10 секунд';

  @override
  String get statusClearAfter15Minutes => '15 минут';

  @override
  String get statusClearAfter30Minutes => '30 минут';

  @override
  String get statusClearAfter1Hour => '1 час';

  @override
  String get statusClearAfter3Hours => '3 часа';

  @override
  String get statusClearAfter4Hours => '4 часа';

  @override
  String get statusClearAfter8Hours => '8 часов';

  @override
  String get statusClearAfter24Hours => '24 часа';

  @override
  String get statusClearAfter3Days => '3 дня';

  @override
  String get statusDndDescription =>
      'Вы не будете получать уведомления на компьютере';

  @override
  String get statusInvisibleDescription => 'Вы будете отображаться офлайн';

  @override
  String get customStatusSetTitle => 'Установить статус';

  @override
  String get customStatusCurrentHint => 'Свой статус';

  @override
  String get customStatusClear => 'Очистить статус';

  @override
  String get customStatusPlaceholder => 'Что нового?';

  @override
  String get customStatusChooseEmoji => 'Выберите эмодзи';

  @override
  String get customStatusClearAfter => 'Убрать через';

  @override
  String get customStatusSave => 'Сохранить';

  @override
  String get accountActive => 'Активный аккаунт';

  @override
  String get signOut => 'Выйти';

  @override
  String get suspendedTemporaryTitle => 'Аккаунт заблокирован';

  @override
  String get suspendedBannedTitle => 'Аккаунт заблокирован';

  @override
  String get suspendedClosedTitle => 'Аккаунт закрыт';

  @override
  String get suspendedWhatHappened => 'Что произошло';

  @override
  String get suspendedWhy => 'Почему';

  @override
  String get suspendedHowWeDecided => 'Как мы приняли решение';

  @override
  String get suspendedHowToAppeal => 'Как обжаловать решение';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Комментарий нашей команды: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID решения: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Правило: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Если вы считаете, что мы ошиблись, напишите на $email и укажите своё имя пользователя.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Если вы считаете, что мы ошиблись, напишите на $email не позднее $deadline. Укажите ID решения и своё имя пользователя. Обжалование бесплатно, и каждую апелляцию рассматривает человек.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Если вы считаете, что мы ошиблись, напишите на $email не позднее $deadline. По возможности пишите с адреса электронной почты, привязанного к аккаунту, и укажите ID решения. Обжалование бесплатно, и каждую апелляцию рассматривает человек.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Чтобы попросить нас удалить ваш аккаунт и данные, напишите на $email с адреса, привязанного к аккаунту.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Чтобы попросить нас удалить ваш аккаунт и данные, напишите на $email и укажите своё имя пользователя.';
  }

  @override
  String get suspendedBackToLogin => 'Назад к входу';

  @override
  String get forgotPasswordTitle => 'Забыли пароль?';

  @override
  String get forgotPasswordDescription =>
      'Введите адрес электронной почты, и мы отправим вам ссылку для сброса пароля.';

  @override
  String get forgotPasswordSubmit => 'Отправить ссылку для сброса';

  @override
  String get forgotPasswordSentTitle => 'Проверьте почту';

  @override
  String get forgotPasswordSentDescription =>
      'Мы отправили инструкции по сбросу пароля на ваш адрес электронной почты. Пожалуйста, проверьте папку «Входящие» и перейдите по ссылке для сброса пароля.';

  @override
  String get forgotPasswordBackToLogin => 'Вернуться ко входу';

  @override
  String get resetPasswordTitle => 'Установить новый пароль';

  @override
  String get resetPasswordDescription =>
      'Введите ваш новый пароль ниже, чтобы завершить процесс сброса.';

  @override
  String get resetPasswordNewPassword => 'Новый пароль';

  @override
  String get resetPasswordConfirm => 'Подтвердите новый пароль';

  @override
  String get resetPasswordSubmit => 'Сброс пароля';

  @override
  String get resetPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get recoverAccountTitle => 'Восстановите доступ к аккаунту';

  @override
  String get recoverAccountDescription =>
      'Введите ваше имя пользователя и ключ восстановления из вашего набора для восстановления, затем выберите новый пароль.';

  @override
  String get recoverAccountNoKit =>
      'Нет набора для восстановления? Попросите администратора этого экземпляра выслать вам ссылку для сброса пароля.';

  @override
  String get recoveryKitTitle => 'Ваш комплект восстановления';

  @override
  String get recoveryKitCreatedDescription =>
      'Если вы забудете пароль, этот набор станет единственным способом восстановить доступ к своей учетной записи. Храните его в надежном месте, например, в менеджере паролей или в распечатанном виде.';

  @override
  String get recoveryKitReplacedDescription =>
      'Ваш старый комплект для восстановления больше не работает. Храните этот новый в надежном месте.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Ваш пароль сброшен. Ваш старый комплект для восстановления больше не работает. Сохраните этот новый комплект в надежном месте.';

  @override
  String get recoveryKitWarning =>
      'Любой, у кого есть этот ключ, может сбросить ваш пароль. Никогда никому его не передавайте.';

  @override
  String get recoveryKitKeyLabel => 'Ключ восстановления';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Ключ восстановления $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Сохраните эту страницу в надежном месте. Если вы забудете пароль, вы сможете использовать ее, чтобы снова войти в свою учетную запись. Любой, у кого есть этот ключ восстановления, может сбросить ваш пароль, поэтому никогда никому его не передавайте.';

  @override
  String get recoveryKitInstanceLabel => 'Экземпляр';

  @override
  String get recoveryKitCreatedAtLabel => 'Создано';

  @override
  String get recoveryKitQrCaption =>
      'Отсканируйте, чтобы открыть страницу восстановления с заполненными данными.';

  @override
  String get recoveryKitStepsTitle => 'Как восстановить аккаунт';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Перейдите по ссылке $recoverUrl или отсканируйте QR-код.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Введите ваше имя пользователя и этот ключ восстановления.';

  @override
  String get recoveryKitStepPassword =>
      'Выберите новый пароль. Вы получите новый комплект для восстановления, и этот перестанет работать.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Резервные коды двухфакторной аутентификации';

  @override
  String get recoveryKitBackupCodesNote =>
      'Каждый код можно использовать один раз вместо приложения для аутентификации.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Не удалось загрузить резервные коды.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Добавить мои резервные коды двухфакторной аутентификации в сохранённое изображение';

  @override
  String get recoveryKitCopy => 'Скопировать';

  @override
  String get recoveryKitCopied => 'Ключ восстановления скопирован';

  @override
  String get recoveryKitSaveImage => 'Сохранить изображение';

  @override
  String get recoveryKitSaved => 'Набор для восстановления сохранён';

  @override
  String get recoveryKitSavedToPhotos =>
      'Набор для восстановления сохранён в фото';

  @override
  String get recoveryKitSaveFailed =>
      'Не удалось сохранить набор для восстановления. Попробуй ещё раз или скопируй ключ.';

  @override
  String get recoveryKitAcknowledge =>
      'Я сохранил свой набор для восстановления в надежном месте';

  @override
  String get recoveryKitCreateFailed =>
      'Не удалось создать ваш комплект восстановления. Вы можете создать его позже в настройках аккаунта.';

  @override
  String get recoveryKitSectionTitle => 'Набор для восстановления';

  @override
  String get recoveryKitSectionDescription =>
      'Позволяет сбросить пароль, если вы его забудете.';

  @override
  String get recoveryKitNone => 'У вас еще нет комплекта восстановления';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Создано $time';
  }

  @override
  String get recoveryKitCreate => 'Создать комплект восстановления';

  @override
  String get recoveryKitCreateNew => 'Создать новый набор';

  @override
  String get recoveryKitReplaceTitle =>
      'Создать новый комплект восстановления?';

  @override
  String get recoveryKitReplaceDescription =>
      'Ваш текущий комплект перестанет работать, как только будет создан новый.';

  @override
  String get recoveryKitReminderTitle => 'Сохранить резервный комплект';

  @override
  String get recoveryKitReminderBody =>
      'На вашем аккаунте нет адреса электронной почты. Если вы забудете пароль, восстановить доступ можно будет только с помощью комплекта восстановления. Это займет всего минуту.';

  @override
  String get registerUsernameSignInHint =>
      'Вы входите в систему с этим именем пользователя. Выберите то, которое запомните.';

  @override
  String get registerUsernameTaken => 'Этот никнейм уже занят';

  @override
  String get registerUsernameAvailable => 'Этот никнейм свободен';

  @override
  String get claimAccountUsernameDescription =>
      'Зарегистрируйте свою учетную запись, выбрав имя пользователя и пароль. Вы будете входить в систему с их помощью, поэтому выберите те, которые вы запомните.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Ваша учётная запись ещё не подтверждена. Без имени пользователя и пароля вы не сможете войти с других устройств и можете потерять доступ к своей учётной записи. Подтвердите свою учётную запись сейчас, чтобы обезопасить её.';

  @override
  String get registerTitle => 'Создать аккаунт';

  @override
  String get registerDisplayName => 'Отображаемое имя (необязательно)';

  @override
  String get registerDisplayNameHint => 'Как вас называть?';

  @override
  String get registerUsername => 'Имя пользователя (необязательно)';

  @override
  String get registerUsernameHint =>
      'Оставьте пустым для случайного имени пользователя';

  @override
  String get registerUsernameTagHint =>
      '4-значный тег будет добавлен автоматически для обеспечения уникальности';

  @override
  String get registerDateOfBirth => 'Дата рождения';

  @override
  String get registerDateOfBirthDone => 'Готово';

  @override
  String get registerDateOfBirthNotSet => 'Не задано';

  @override
  String get registerMonth => 'Месяц';

  @override
  String get registerDay => 'День';

  @override
  String get registerYear => 'Год';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Я принимаю <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>',
      'terms': 'Я принимаю <terms>Условия использования</terms>',
      'other': 'Я принимаю <privacy>Политику конфиденциальности</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Я соглашаюсь с тем, что на этом экземпляре нет терпимости к неприемлемому контенту и оскорбительному поведению пользователей и что его администраторы могут удалять контент и аккаунты, нарушающие эти правила.';

  @override
  String get registerConfirmPassword => 'Подтвердите пароль';

  @override
  String get registerSubmit => 'Создать аккаунт';

  @override
  String get registerHaveAccount => 'Уже есть аккаунт? ';

  @override
  String get registerPendingApproval =>
      'Ваш запрос на создание аккаунта ожидает одобрения. Вы сможете войти после одобрения администратором.';

  @override
  String get registerClosed =>
      'Регистрация сейчас закрыта. Чтобы создать аккаунт, используйте регистрационную ссылку от администратора.';

  @override
  String get passkeyNoCredentials =>
      'Ключи доступа для этого приложения не найдены. Вместо этого войдите с помощью электронной почты и пароля.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'На этом устройстве нет ключа доступа для этого аккаунта. Используйте устройство или менеджер паролей, в котором вы его сохранили.';

  @override
  String get passkeyDeviceNotSupported =>
      'Ключи доступа не поддерживаются на этом устройстве.';

  @override
  String get passkeyDomainNotAssociated =>
      'Ключи доступа не настроены для этого приложения. Вместо этого войдите с помощью электронной почты и пароля.';

  @override
  String get passkeyTimeout =>
      'Время ожидания аутентификации ключа доступа истекло. Пожалуйста, попробуйте еще раз.';

  @override
  String get passkeyFailed =>
      'Не удалось выполнить аутентификацию с помощью ключа доступа. Попробуйте еще раз.';

  @override
  String get errorUnableToCreateAccount =>
      'Не удалось создать учетную запись. Попробуйте еще раз.';

  @override
  String get errorUnableToSignIn =>
      'Не удалось войти в систему прямо сейчас. Попробуйте еще раз.';

  @override
  String get errorServiceUnavailable =>
      'Этот экземпляр временно недоступен. Попробуйте снова через мгновение.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Неверный адрес электронной почты или пароль.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Неверное имя пользователя или пароль.';

  @override
  String get errorUnableToSendResetLink =>
      'Не удалось отправить ссылку для сброса. Попробуйте еще раз.';

  @override
  String get errorUnableToResetPassword =>
      'Не удалось сбросить пароль. Попробуйте еще раз.';

  @override
  String get embedInviteJoin => 'Присоединиться к сообществу';

  @override
  String get embedInviteGoTo => 'Перейти в сообщество';

  @override
  String embedInviteOnline(String count) {
    return '$count онлайн';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount участника',
      many: '$formattedCount участников',
      few: '$formattedCount участника',
      one: '$formattedCount участник',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Неизвестное приглашение';

  @override
  String get embedInviteUnknownSubtitle =>
      'Попробуйте запросить новое приглашение.';

  @override
  String get embedInviteUnavailable => 'Приглашение недоступно';

  @override
  String get embedInviteJoinGroup => 'Присоединиться к группе';

  @override
  String get embedInviteAlreadyJoined => 'Уже в чате';

  @override
  String get embedInviteDisabled => 'Приглашения отключены';

  @override
  String get embedInvitePaused =>
      'Приглашения для этого сообщества приостановлены.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName обнаружил потенциальный рейд, поэтому новые пользователи пока не могут присоединиться.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Приглашения в это сообщество приостановлены. Попробуйте позже.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName обнаружил в этом сообществе потенциальный рейд. Приглашения приостановлены, поэтому новые пользователи пока не могут присоединиться.';
  }

  @override
  String get inviteAcceptTitle => 'Вас пригласили присоединиться';

  @override
  String get inviteAcceptJoinButton => 'Присоединиться к сообществу';

  @override
  String get inviteAcceptGoToButton => 'Перейти в сообщество';

  @override
  String get inviteAcceptInvitesPaused => 'Приглашения приостановлены';

  @override
  String get inviteAcceptNotFoundTitle => 'Приглашение недействительно';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Это приглашение может быть просрочено или недействительно.';

  @override
  String get invalidDeepLinkTitle => 'Не удалось открыть ссылку';

  @override
  String get invalidDeepLinkDescription =>
      'Эта ссылка может быть недействительной, доступна только в интернете или у вас нет доступа. Проверьте ссылку и попробуйте снова.';

  @override
  String get invalidDeepLinkGoHomeButton => 'На главную';

  @override
  String get inviteAcceptJoinGroupButton => 'Присоединиться к группе';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Вас пригласил $inviterName в групповой чат';
  }

  @override
  String get inviteAcceptSomeone => 'кто-то';

  @override
  String get mentionUnknownChannel => 'неизвестный-канал';

  @override
  String get channelAccessDeniedTitle => 'Доступ к каналу запрещён';

  @override
  String get channelAccessDeniedDescription =>
      'У вас нет доступа к каналу, в котором было отправлено это сообщение.';

  @override
  String get messageJumpLinkNoAccess => 'Нет доступа';

  @override
  String get okay => 'ОК';

  @override
  String get embedThemeTitle => 'Тема, которой поделились';

  @override
  String get embedThemeWebOnly =>
      'Темы можно импортировать только в веб-версии или на компьютере.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return '«Визионер» (навсегда $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней $productName',
      one: '1 день $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недель $productName',
      one: '1 неделя $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяцев $productName',
      one: '1 месяц $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лет $productName',
      one: '1 год $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'От $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Нажмите, чтобы забрать подарок!';

  @override
  String get embedGiftAlreadyRedeemed => 'Уже активирован';

  @override
  String get embedGiftClaimAccountHelp =>
      'Подтвердите аккаунт, чтобы получить этот подарок.';

  @override
  String get embedGiftClaim => 'Забрать подарок';

  @override
  String get embedGiftClaimAccount => 'Подтвердите аккаунт, чтобы получить';

  @override
  String get embedGiftUnknownTitle => 'Неизвестный подарок';

  @override
  String get embedGiftUnknownSubtitle =>
      'Этот подарочный код недействителен или уже использован.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Получите свой подарок, чтобы активировать подписку на $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Этот подарок уже был получен.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Этот подарок нельзя получить в приложении для iOS. Получить его можно в приложении для компьютера.';

  @override
  String get giftAcceptMaybeLater => 'Позже';

  @override
  String get giftRedeemedToast => 'Подарок активирован!';

  @override
  String get giftRedeemInvalidTitle => 'Недействительный подарочный код';

  @override
  String get giftRedeemInvalidMessage =>
      'Этот код недействителен или уже использован.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Подарок уже активирован';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Этот код уже был активирован.';

  @override
  String get giftRedeemNotFoundTitle => 'Подарок не найден';

  @override
  String get giftRedeemNotFoundMessage => 'Такого кода не существует.';

  @override
  String get giftRedeemFailedTitle => 'Не удалось активировать подарок';

  @override
  String get giftRedeemFailedMessage =>
      'Не удалось активировать этот подарок. Попробуйте ещё раз.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Не удается активировать этот подарок';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Пользователи Visionary не могут активировать подарки Plutonium. Вместо этого скопируйте ссылку, чтобы поделиться ею с другом.';

  @override
  String get giftCopyLink => 'Скопировать ссылку на подарок';

  @override
  String get privacySettings => 'Настройки конфиденциальности';

  @override
  String get privacyDirectMessages => 'Личные сообщения';

  @override
  String get privacyDirectMessagesDescription =>
      'Разрешить личные сообщения от других участников этого сообщества';

  @override
  String get privacyBotDirectMessages => 'Личные сообщения от ботов';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Разрешить ботам из этого сообщества отправлять вам личные сообщения';

  @override
  String get privacyMutualDmsDisabled =>
      'Администраторы сообщества отключили получение личных сообщений только от общих участников этого сообщества.';

  @override
  String get communityDebug => 'Отладка сообщества';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get notificationSettings => 'Настройки уведомлений';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Отключить уведомления для $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Отключение уведомлений сообщества предотвращает появление индикаторов непрочитанных сообщений и уведомлений, если только вы не упомянуты.';

  @override
  String get notificationCommunitySettings =>
      'Настройки уведомлений сообщества';

  @override
  String get notificationAllMessages => 'Все сообщения';

  @override
  String get notificationOnlyMentions => 'Только упоминания';

  @override
  String get notificationNothing => 'Ничего';

  @override
  String get notificationSuppressEveryone => 'Подавлять @everyone и @here';

  @override
  String get notificationSuppressRoles => 'Подавлять все упоминания ролей';

  @override
  String get notificationMobilePush => 'Мобильные пуш-уведомления';

  @override
  String get notificationOverrides => 'Переопределения уведомлений';

  @override
  String get notificationSelectChannel => 'Выберите канал или категорию';

  @override
  String get notificationOnlyAtMentions => 'Только @упоминания';

  @override
  String get notificationMuteChannel => 'Отключить уведомления канала';

  @override
  String get notificationUnmuteChannel => 'Включить уведомления канала';

  @override
  String get notificationUseCategoryDefault =>
      'Использовать настройки категории по умолчанию';

  @override
  String get notificationUseCommunityDefault =>
      'Использовать настройки сообщества по умолчанию';

  @override
  String get notificationNoCategory => 'Без категории';

  @override
  String get dmMarkAsRead => 'Отметить как прочитанное';

  @override
  String get dmMuteConversation => 'Отключить уведомления личного чата';

  @override
  String get dmUnmuteConversation => 'Включить уведомления личного чата';

  @override
  String get dmPinDm => 'Закрепить личный чат';

  @override
  String get dmUnpinDm => 'Открепить личный чат';

  @override
  String get dmAlwaysShowInSidebar => 'Всегда показывать в боковой панели';

  @override
  String get dmRemoveFromAlwaysShown => 'Убрать из всегда показанных';

  @override
  String get dmCloseDm => 'Закрыть личный чат';

  @override
  String get dmCloseDmConfirmTitle => 'Закрыть личный чат';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Вы уверены, что хотите закрыть личные сообщения с $username? Вы всегда сможете открыть их позже.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Удалить свои сообщения в этом чате?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Это навсегда удалит все сообщения, которые вы когда-либо отправляли в этом чате. Отменить это действие будет невозможно.';

  @override
  String get dmCopyChannelId => 'Скопировать ID канала';

  @override
  String get dmChannelIdCopied => 'ID канала скопирован';

  @override
  String get dmCopyUserId => 'Скопировать ID пользователя';

  @override
  String get dmUserIdCopied => 'ID пользователя скопирован';

  @override
  String get dmViewProfile => 'Посмотреть профиль';

  @override
  String get dmVoiceCall => 'Начать голосовой звонок';

  @override
  String get incomingVoiceCallTitle => 'Входящий голосовой вызов';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Принять';

  @override
  String get incomingVoiceCallDecline => 'Отклонить';

  @override
  String get incomingVoiceCallLabel => 'Входящий звонок';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Игнорировать';

  @override
  String get directVoiceCallNotEligible =>
      'Этот вызов не может быть начат прямо сейчас. Попробуйте позже.';

  @override
  String get voiceJoinCallFailed =>
      'Не удалось подключиться к этому вызову. Проверьте соединение и попробуйте снова.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Не удалось присоединиться к этому вызову. Проверьте соединение и попробуйте снова.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Не удалось обновить этот вызов на сервере. Проверьте соединение и попробуйте снова.';

  @override
  String get dmAddNote => 'Добавить заметку';

  @override
  String get dmEditGroup => 'Изменить группу';

  @override
  String get dmInviteToCommunity => 'Пригласить в сообщество';

  @override
  String get dmBlock => 'Заблокировать';

  @override
  String get dmLeaveGroup => 'Покинуть группу';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Приглашение в сообщество «$communityName» отправлено';
  }

  @override
  String get dmInviteSendFailed =>
      'Не удалось отправить приглашение. Повторите попытку.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'На 15 минут';

  @override
  String get dmMuteFor30Min => 'На 30 минут';

  @override
  String get dmMuteFor1Hour => 'На 1 час';

  @override
  String get dmMuteFor3Hours => 'На 3 часа';

  @override
  String get dmMuteFor4Hours => 'На 4 часа';

  @override
  String get dmMuteFor8Hours => 'На 8 часов';

  @override
  String get dmMuteFor24Hours => 'На 24 часа';

  @override
  String get dmMuteFor3Days => 'На 3 дня';

  @override
  String get dmMuteForever => 'Пока не включу обратно';

  @override
  String get dmPinGroupDm => 'Закрепить групповой чат';

  @override
  String get dmUnpinGroupDm => 'Открепить групповой чат';

  @override
  String get dmUnnamedGroup => 'Безымянная группа';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Группа $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Изменить никнейм друга';

  @override
  String get dmRemoveFriend => 'Удалить из друзей';

  @override
  String get dmAddFriend => 'Добавить в друзья';

  @override
  String get dmAcceptFriendRequest => 'Принять запрос на добавление в друзья';

  @override
  String get dmIgnoreFriendRequest => 'Игнорировать запрос в друзья';

  @override
  String get dmFriendRequestSent => 'Запрос на добавление в друзья отправлен';

  @override
  String get dmUnblock => 'Разблокировать';

  @override
  String get dmDebugUser => 'Отладка пользователя';

  @override
  String get dmDebugChannel => 'Отладка канала';

  @override
  String get dmDebugCategory => 'Отладка категории';

  @override
  String get dmPinned => 'Закреплённый чат';

  @override
  String get dmUnpinned => 'Чат откреплен';

  @override
  String get dmMuted => 'ЛС заглушено';

  @override
  String get dmUnmuted => 'ЛС включено';

  @override
  String get dmRemoveFriendConfirmTitle => 'Удалить из друзей';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Вы уверены, что хотите удалить $username из друзей?';
  }

  @override
  String get dmBlockConfirmTitle => 'Заблокировать пользователя';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Вы уверены, что хотите заблокировать $username? Он не сможет писать вам или отправлять запросы в друзья.';
  }

  @override
  String get dmFriendRequestSentToast =>
      'Запрос на добавление в друзья отправлен';

  @override
  String get dmAddFriends => 'Добавить друзей';

  @override
  String get addFriendSheetTitle => 'Добавить в друзья';

  @override
  String get addFriendUsernameLabel => 'Имя пользователя друга';

  @override
  String get addFriendSendRequest => 'Отправить запрос';

  @override
  String get addFriendNoUserFound => 'Пользователь с таким именем не найден.';

  @override
  String get addFriendInvalidUsername =>
      'Введите корректное имя пользователя (Имя пользователя#0000).';

  @override
  String get addFriendOutgoingSuccess =>
      'Запрос на добавление в друзья отправлен';

  @override
  String get addFriendClaimTitle => 'Подтвердите аккаунт';

  @override
  String get addFriendClaimDescription =>
      'Подтвердите аккаунт, чтобы отправлять запросы на добавление в друзья.';

  @override
  String get addFriendVerifyTitle => 'Подтвердите почту';

  @override
  String get addFriendVerifyDescription =>
      'Чтобы отправлять запросы на добавление в друзья, подтвердите свой адрес электронной почты.';

  @override
  String get addFriendVerifyEmail => 'Подтвердить почту';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Входящие запросы в друзья ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Исходящие запросы в друзья ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Входящий запрос в друзья';

  @override
  String get addFriendOutgoingStatus =>
      'Запрос на добавление в друзья отправлен';

  @override
  String get addFriendViewProfile => 'Посмотреть профиль';

  @override
  String get addFriendAccept => 'Принять';

  @override
  String get addFriendIgnore => 'Игнорировать';

  @override
  String get addFriendAcceptTitle => 'Принять запрос на добавление в друзья';

  @override
  String get addFriendIgnoreTitle => 'Игнорировать запрос в друзья';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Принять запрос в друзья от $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Игнорировать запрос в друзья от $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Отменить запрос';

  @override
  String get addFriendCancelRequestFailed =>
      'Не удалось отменить запрос на добавление в друзья. Повторите попытку.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Этот пользователь сейчас не принимает запросы в друзья.';

  @override
  String get addFriendUnblockFirst =>
      'Сначала разблокируйте пользователя, чтобы отправить запрос на добавление в друзья.';

  @override
  String get addFriendCannotSendToSelf =>
      'Вы не можете отправить себе запрос в друзья.';

  @override
  String get addFriendAlreadyFriends => 'Вы уже друзья с этим пользователем.';

  @override
  String get addFriendClaimToSend =>
      'Завершите регистрацию, чтобы отправлять запросы на добавление в друзья.';

  @override
  String get addFriendVerifyToSend =>
      'Подтвердите почту, прежде чем отправлять запросы на добавление в друзья.';

  @override
  String get addFriendFriendsListFull =>
      'Ваш список друзей заполнен, или заполнен список другого пользователя. Удалите кого-нибудь и попробуйте снова.';

  @override
  String get addFriendSendFailedTitle =>
      'Не удалось отправить запрос на добавление в друзья';

  @override
  String get addFriendSendFailedMessage =>
      'Не удалось отправить запрос на добавление в друзья. Повторите попытку.';

  @override
  String get userTagBot => 'БОТ';

  @override
  String get userTagSystem => 'Система';

  @override
  String get userTagOp => 'ТС';

  @override
  String get emojiSearchPlaceholder => 'Найдите эмодзи своей мечты';

  @override
  String get emojiSearchEmpty => 'Эмодзи не найдены по вашему запросу';

  @override
  String get emojiAutocompleteDefaultLabel => 'Эмодзи по умолчанию';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Это эмодзи по умолчанию в $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Этот эмодзи из этого сообщества. Вы можете использовать его везде.';

  @override
  String get emojiInfoCustomUnknownDescription => 'Это эмодзи из сообщества.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Это эмодзи из сообщества. Попросите автора пригласить вас, чтобы использовать его.';

  @override
  String get emojiInfoFromHeader => 'Этот эмодзи из';

  @override
  String get emojiInfoDiscoverableCommunity => 'В разделе «Обзор»';

  @override
  String get emojiInfoPrivateCommunity => 'Закрытое сообщество';

  @override
  String get emojiInfoVerifiedCommunity => 'Подтвержденное сообщество';

  @override
  String get emojiFrequentlyUsed => 'Часто используемые';

  @override
  String get emojiTabGifs => 'GIF-файлы';

  @override
  String get emojiTabStickers => 'Стикеры';

  @override
  String get emojiTabEmojis => 'Эмодзи';

  @override
  String get gifPickerSearch => 'Поиск GIF';

  @override
  String get gifPickerSearchKlipy => 'Поиск Klipy';

  @override
  String get gifPickerSearchTenor => 'Поиск Tenor';

  @override
  String get gifPickerFavorites => 'Избранное';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Пока нет избранных GIF';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Популярные GIF-файлы';

  @override
  String get gifPickerNoResultsTitle => 'Нет результатов поиска';

  @override
  String get gifPickerNoResultsDescription => 'Попробуйте другой запрос';

  @override
  String get gifPickerLoadFailedTitle => 'Не удалось загрузить GIF-файлы';

  @override
  String get gifPickerLoadFailedBody =>
      'Проверьте подключение и повторите попытку.';

  @override
  String get emojiCategoryPeople => 'Люди';

  @override
  String get emojiCategoryNature => 'Природа';

  @override
  String get emojiCategoryFood => 'Еда и напитки';

  @override
  String get emojiCategoryActivity => 'Активности';

  @override
  String get emojiCategoryTravel => 'Путешествия и места';

  @override
  String get emojiCategoryObjects => 'Объекты';

  @override
  String get emojiCategorySymbols => 'Символы';

  @override
  String get emojiCategoryFlags => 'Флаги';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Разблокируйте $emojiCount из $communityCount с Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Больше не показывать';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count своих эмодзи',
      one: '1 свой эмодзи',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообществ',
      one: '1 сообщество',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Найдите идеальный стикер';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Нет доступных стикеров';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Вступите в сообщество со стикерами, чтобы использовать их здесь.';

  @override
  String get stickerPickerEmptyHereTitle => 'Нет доступных стикеров';

  @override
  String get stickerPickerEmptyHereBody =>
      'В этой беседе нет доступных стикеров.';

  @override
  String get stickerPickerNoResultsTitle => 'Стикеры не найдены';

  @override
  String get stickerPickerNoResultsBody =>
      'Попробуйте другой поисковый запрос.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Разблокируйте $stickerCount из $communityCount с Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стикера',
      many: '$count стикеров',
      few: '$count стикера',
      one: '$count стикер',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Предупреждение о внешней ссылке';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Вы собираетесь покинуть $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Внешние ссылки могут быть опасны. Пожалуйста, будьте осторожны.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL назначения:';

  @override
  String get externalLinksSectionTitle => 'Внешние ссылки';

  @override
  String get externalLinksSectionDescription =>
      'Настройте, как обрабатывать предупреждения о внешних ссылках.';

  @override
  String get externalLinkWarningTrustPrefix => 'Всегда доверять ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — пропустить это предупреждение в следующий раз';

  @override
  String get externalLinkVisitSite => 'Перейти на сайт';

  @override
  String get externalLinkTrustAllLabel => 'Доверять всем внешним ссылкам';

  @override
  String get externalLinkStripTrackingLabel =>
      'Удалять параметры отслеживания из ссылок';

  @override
  String get externalLinkStripTrackingDescription =>
      'Автоматически удалять параметры отслеживания (например, utm_source, fbclid, gclid) из ссылок в отправляемых вами сообщениях. Ссылка очищается до того, как ее получит кто-либо другой.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Доверять всем внешним ссылкам?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Это позволит доверять всем внешним ссылкам и пропускать предупреждение для каждого домена. Ваши существующие доверенные домены будут заменены. Это менее безопасно.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Доверять всем';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Перестать доверять всем ссылкам?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Предупреждения о внешних ссылках снова будут отображаться. Доверенные домены нужно будет добавлять по отдельности.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Отключить доверие ко всем ссылкам';

  @override
  String get externalLinkTrustedAllDescription =>
      'Все внешние ссылки считаются доверенными. Предупреждения показываться не будут.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'У вас есть $count доверенных домен(ов). Добавляйте больше, отмечая галочкой при посещении внешних ссылок.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'При включении предупреждения о внешних ссылках не будут показаны. Это менее безопасно.';

  @override
  String get imageFileTooLarge =>
      'Файл изображения слишком большой. Пожалуйста, выберите файл размером менее 10 МБ.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Анимированные аватары требуют Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Анимированные баннеры требуют Plutonium';

  @override
  String get animatedAvifNotSupported => 'Анимированные AVIF не поддерживаются';

  @override
  String get animatedAvifNotSupportedBody =>
      'Обрезка и вращение анимированных файлов AVIF пока не поддерживаются. Если вы продолжите, файл будет загружен в исходном виде.';

  @override
  String get uploadAsIs => 'Загрузить как есть';

  @override
  String get croppingAnimatedNotSupported =>
      'Обрезка анимированных изображений пока не поддерживается. Будет использован исходный файл.';

  @override
  String get cropAvatar => 'Обрезать аватар';

  @override
  String get cropBanner => 'Обрезать баннер';

  @override
  String get skip => 'Пропустить';

  @override
  String get crop => 'Обрезать';

  @override
  String get cropTouchHint =>
      'Сведите пальцы для масштабирования, перетащите для перемещения';

  @override
  String get cropMouseHint =>
      'Тяните за углы, чтобы изменить размер, и внутри, чтобы переместить';

  @override
  String get changeYourFluxerTag => 'Изменить имя пользователя';

  @override
  String get fluxerTagDescriptionBase =>
      'Имена пользователей могут содержать только буквы (a-z, A-Z), цифры (0-9) и символы подчеркивания. Имена пользователей не чувствительны к регистру.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Имена пользователей могут содержать только буквы (a-z, A-Z), цифры (0-9) и подчеркивания. Имена пользователей не чувствительны к регистру. Вы можете выбрать любой доступный 4-значный тег от #0000 до #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Имена пользователей могут содержать только буквы (a-z, A-Z), цифры (0-9) и подчеркивания. Имена пользователей не чувствительны к регистру. Вы можете выбрать любой доступный 4-значный тег от #0001 до #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'От $min до $max символов';
  }

  @override
  String get validationAllowedChars =>
      'Только буквы (a-z, A-Z), цифры (0-9) и знаки подчеркивания (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Имя пользователя уже занято';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Имя пользователя $username#$discriminator уже занят. Продолжение автоматически перевыберет ваш дискриминатор.';
  }

  @override
  String get customTagIsTemporary => 'Пользовательский тег временный';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Ваш пользовательский 4-значный тег будет доступен только во время действия вашей подписки Plutonium. Когда ваша подписка истечет $date, ваш тег будет заменен на случайно назначенный номер после 3-дневного льготного периода.';
  }

  @override
  String get customTagTemporaryBody =>
      'Ваш пользовательский 4-значный тег будет доступен только во время действия вашей подписки Plutonium. Когда ваша подписка истечет, ваш тег будет заменен на случайно назначенный номер после 3-дневного льготного периода.';

  @override
  String get iUnderstandContinue => 'Я понимаю, продолжить';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Если вы сохраните этот Имя пользователя, ваш пользовательский 4-значный тег будет заменен на случайный номер по окончании вашей подписки Plutonium. Если ваша подписка не будет продлена, у вас будет 3-дневный льготный период до изменения тега.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Ваш пользовательский 4-значный тег (#$discriminator) активен во время действия вашей подписки Plutonium. Если ваша подписка закончится или не будет продлена после 3-дневного льготного периода, ваш тег будет заменен на случайный номер.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Настройте свой 4-значный тег или сохраните его при изменении имени пользователя';

  @override
  String get fluxerTagUpdated => 'Имя пользователя обновлено';

  @override
  String get fluxerTagUpdateFailed =>
      'Не удалось обновить Имя пользователя. Пожалуйста, попробуйте еще раз.';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get profileCustomizationTitle => 'Настройка профиля';

  @override
  String get profileCustomizationDescription =>
      'Измените свой профиль и посмотрите, как он будет выглядеть';

  @override
  String get usernameLabel => 'Имя пользователя';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Подтвердите аккаунт, чтобы изменить имя пользователя';

  @override
  String get changeFluxerTag => 'Изменить имя пользователя';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Настройте свой 4-значный тег (#$discriminator) по своему вкусу с помощью Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Изменить имя пользователя и 4-значный тег';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Ваш пользовательский тег (#$discriminator) привязан к вашей подписке Plutonium и будет заменен случайным тегом, если она истечет.';
  }

  @override
  String get displayNameLabel => 'Отображаемое имя';

  @override
  String get pronounsLabel => 'Местоимения';

  @override
  String get avatarLabel => 'Аватар';

  @override
  String get changeAvatar => 'Изменить аватар';

  @override
  String get removeAvatar => 'Удалить аватар';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 МБ. Рекомендуется: 512×512px';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get changeBanner => 'Изменить баннер';

  @override
  String get removeBanner => 'Удалить баннер';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 МБ. Минимум: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Цвет акцента';

  @override
  String get accentColorDescription =>
      'Настраивает цвет рамки и баннера в вашем профиле';

  @override
  String get aboutMeLabel => 'О себе';

  @override
  String get aboutMeHelperText =>
      'Можно использовать ссылки, эмодзи и Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Эмодзи';

  @override
  String get profileBadgesSettingsTitle => 'Значки';

  @override
  String get profileBadgesSettingsDescription =>
      'Выберите, какие значки другие видят в вашем профиле.';

  @override
  String get profileBadgesSettingsEmpty => 'У вас пока нет значков.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Не удалось загрузить ваши значки.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Показывать $badgeLabel в вашем профиле';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Показать все значки';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё +$count значка, показать все',
      many: 'Ещё +$count значков, показать все',
      few: 'Ещё +$count значка, показать все',
      one: 'Ещё +$count значок, показать все',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Показывается, только когда ваш значок Visionary виден и не замаскирован под подписку.';

  @override
  String get plutoniumBadgePrivacyTitle =>
      'Конфиденциальность значка Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Управляйте отображением вашего значка Plutonium для других';

  @override
  String get hidePlutoniumBadgeLabel => 'Полностью скрыть значок Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Полностью скройте ваш значок Plutonium от других пользователей';

  @override
  String get hidePlutoniumPurchaseDate => 'Скрыть дату покупки Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Скрыть дату покупки Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Удалить дату первой покупки Plutonium из вашего значка';

  @override
  String get maskVisionaryAsSubscription =>
      'Маскировать Visionary под подписку';

  @override
  String get maskVisionaryDescription =>
      'Показывать Visionary как обычную подписку';

  @override
  String get hideVisionaryIdBadge => 'Скрыть значок Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Скрыть значок ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Удалить значок Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass с $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Показывать значок в моём профиле';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Скрывать, когда вы получили $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Скрывать, сколько у вас пропусков Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Макс. 10 МБ. Рекомендуется: 512×512px. Анимированные аватары (GIF) требуют Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Настройте свой профиль с помощью статического или анимированного баннера, чтобы он выделялся.';

  @override
  String get getPlutonium => 'Получить Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium нельзя купить в этой версии приложения.';

  @override
  String get profilePreviewLabel => 'Предпросмотр';

  @override
  String get profilePreviewMessage => 'Сообщение';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Участник $productName с';
  }

  @override
  String get unclaimedAccountTitle => 'Неподтвержденный аккаунт';

  @override
  String get unclaimedAccountDescription =>
      'Ваш аккаунт еще не востребован. Без электронной почты и пароля вы можете потерять доступ. Востребуйте свой аккаунт сейчас, чтобы обезопасить его.';

  @override
  String get claimAccount => 'Подтвердить аккаунт';

  @override
  String get profileTypeLabel => 'Тип профиля';

  @override
  String get profileTypeGlobal => 'Глобальный профиль';

  @override
  String get profileTypeGuildDescription =>
      'Вы редактируете свой профиль для этого сообщества. Он будет виден только здесь и заменит ваш глобальный профиль.';

  @override
  String get communityNicknameLabel => 'Никнейм в сообществе';

  @override
  String get perGuildPremiumUpsellText =>
      'Для настройки баннера, акцентного цвета и раздела «О себе» для отдельных сообществ требуется Plutonium. Никнеймы, аватары и местоимения в сообществах доступны всем бесплатно. Для анимированных аватаров требуется Plutonium.';

  @override
  String get avatarModeInherit => 'Использовать глобальный профиль';

  @override
  String get avatarModeCustom => 'Использовать свое изображение';

  @override
  String get avatarModeUnset => 'Не показывать';

  @override
  String get profileSavedToast => 'Профиль обновлен';

  @override
  String get sudoTitle => 'Подтвердите свою личность';

  @override
  String get sudoDescription =>
      'Для продолжения этого действия требуется подтверждение.';

  @override
  String get sudoAuthenticatorCode => 'Код аутентификатора';

  @override
  String get sudoMethodPassword => 'Пароль';

  @override
  String get sudoMethodTotp => 'Аутентификатор';

  @override
  String get sudoVerificationFailed =>
      'Не удалось подтвердить. Пожалуйста, попробуйте еще раз.';

  @override
  String get sudoWrongPassword => 'Неверный пароль. Попробуйте еще раз.';

  @override
  String get sudoEmailCodeSend => 'Отправить код на почту';

  @override
  String get sudoEmailCodeSent =>
      'Мы отправили 6-значный код на ваш адрес электронной почты.';

  @override
  String get sudoEmailCodeLabel => 'Код из письма';

  @override
  String get sudoEmailCodeResend => 'Отправить новый код';

  @override
  String get sudoSsoReauthHint =>
      'Войдите снова, чтобы подтвердить, что это вы.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Войти снова';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Войти через $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Ты вошёл в другой аккаунт. Войди в аккаунт, который используешь здесь.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ключи доступа с этого экземпляра не работают в этом приложении. Используйте приложение-аутентификатор или резервный код либо подтвердите действие в веб-версии.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Аккаунт';

  @override
  String get securityAccountDescription =>
      'Управляйте своей электронной почтой, паролем и настройками аккаунта';

  @override
  String get securitySectionTitle => 'Безопасность';

  @override
  String get securitySectionDescription =>
      'Защитите свой аккаунт с помощью двухфакторной аутентификации и парольных ключей';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Защитите свой аккаунт с помощью двухфакторной аутентификации';

  @override
  String get securityLoginEmailSectionTitle => 'Настройки электронной почты';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Управляйте адресом электронной почты, который вы используете для входа в $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Эл. почта';

  @override
  String get securityLoginNoEmailSet => 'Адрес эл. почты не указан';

  @override
  String get securityLoginChangeEmail => 'Изменить почту';

  @override
  String get securityLoginAddEmail => 'Добавить почту';

  @override
  String get securityLoginReveal => 'Показать';

  @override
  String get securityLoginHide => 'Скрыть';

  @override
  String get securityLoginPasswordSectionTitle => 'Пароль';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Измените свой пароль, чтобы обеспечить безопасность аккаунта';

  @override
  String get securityLoginCurrentPasswordLabel => 'Текущий пароль';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Последнее изменение: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Последнее изменение: Никогда';

  @override
  String get securityLoginNoPasswordSet => 'Пароль не установлен';

  @override
  String get securityLoginChangePassword => 'Сменить пароль';

  @override
  String get securityLoginSetPassword => 'Установить пароль';

  @override
  String get passwordChangeTitle => 'Сменить пароль';

  @override
  String get passwordChangeIntroDescription =>
      'Мы отправим проверочный код на ваш адрес электронной почты, чтобы подтвердить вашу личность перед изменением пароля.';

  @override
  String get passwordChangeStart => 'Начать';

  @override
  String get passwordChangeVerifyTitle => 'Подтвердите почту';

  @override
  String get passwordChangeVerifyDescription =>
      'Введите проверочный код, отправленный на ваш адрес электронной почты.';

  @override
  String get passwordChangeVerificationCode => 'Код подтверждения';

  @override
  String get passwordChangeVerify => 'Подтвердить';

  @override
  String get passwordChangeNewPasswordTitle => 'Установить новый пароль';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Введите ваш новый пароль ниже.';

  @override
  String get passwordChangeNewPassword => 'Новый пароль';

  @override
  String get passwordChangeConfirmPassword => 'Подтвердите новый пароль';

  @override
  String get passwordChangeSubmit => 'Сменить пароль';

  @override
  String get passwordChangeSuccess => 'Пароль изменён';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get passwordChangeInvalidCode => 'Неверный или просроченный код';

  @override
  String get emailChangeTitle => 'Изменить почту';

  @override
  String get emailChangeIntroDescription =>
      'Мы отправим коды подтверждения для проверки вашей личности перед сменой адреса электронной почты.';

  @override
  String get emailChangeStart => 'Начать';

  @override
  String get emailChangeVerifyOriginalTitle =>
      'Подтвердите текущий адрес электронной почты';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Введите код подтверждения, отправленный на ваш текущий адрес электронной почты.';

  @override
  String get emailChangeNewEmailTitle => 'Введите новый адрес эл. почты';

  @override
  String get emailChangeNewEmailDescription =>
      'Введите новый адрес электронной почты, который вы хотите использовать.';

  @override
  String get emailChangeNewEmailLabel => 'Новый адрес эл. почты';

  @override
  String get emailChangeNewEmailSubmit => 'Отправить код подтверждения';

  @override
  String get emailChangeVerifyNewTitle =>
      'Подтвердите новый адрес электронной почты';

  @override
  String get emailChangeVerifyNewDescription =>
      'Введите код подтверждения, отправленный на ваш новый адрес электронной почты.';

  @override
  String get emailChangeSuccess => 'Эл. почта изменена';

  @override
  String get emailChangeInvalidCode => 'Неверный или просроченный код';

  @override
  String get resend => 'Отправить повторно';

  @override
  String resendCountdown(int seconds) {
    return 'Отправить повторно ($secondsс)';
  }

  @override
  String get verificationCode => 'Код подтверждения';

  @override
  String get verify => 'Подтвердить';

  @override
  String get enable => 'Включить';

  @override
  String get disable => 'Отключить';

  @override
  String get delete => 'Удалить';

  @override
  String get save => 'Сохранить';

  @override
  String get securityTfaSectionTitle => 'Двухфакторная аутентификация';

  @override
  String get securityTfaSectionDescription =>
      'Добавьте дополнительный уровень защиты аккаунта';

  @override
  String get securityTfaAuthenticatorApp => 'Приложение для аутентификации';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Двухфакторная аутентификация включена';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Используйте приложение-аутентификатор для генерации кодов двухфакторной аутентификации';

  @override
  String get securityTfaBackupCodes => 'Резервные коды';

  @override
  String get securityTfaBackupCodesDescription =>
      'Просматривайте резервные коды для восстановления аккаунта и управляйте ими';

  @override
  String get securityTfaViewCodes => 'Посмотреть коды';

  @override
  String get securityPasskeysSectionTitle => 'Ключи доступа';

  @override
  String get securityPasskeysSectionDescription =>
      'Используйте ключи доступа для входа без пароля и двухфакторной аутентификации';

  @override
  String get securityPasskeysRegistered => 'Зарегистрированные ключи доступа';

  @override
  String get securityPasskeysNone => 'Ключи доступа не зарегистрированы';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ключа доступа',
      one: 'ключ доступа',
    );
    return '$_temp0 зарегистрировано (макс. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Добавить ключ доступа';

  @override
  String securityPasskeysAdded(String date) {
    return 'Добавлено: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Последнее использование: $date';
  }

  @override
  String get securityPasskeysRename => 'Переименовать';

  @override
  String get securityPasskeysDeleteTitle => 'Удалить ключ доступа';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Вы уверены, что хотите удалить ключ доступа «$name»?';
  }

  @override
  String get securityPasskeyNameTitle => 'Назвать ключ доступа';

  @override
  String get securityPasskeyNameLabel => 'Название ключа доступа';

  @override
  String get securityPasskeyNameHint =>
      'напр., YubiKey, iPhone, рабочий компьютер';

  @override
  String get securityClaimTitle => 'Функции безопасности';

  @override
  String get securityClaimDescription =>
      'Подтвердите аккаунт, чтобы получить доступ к функциям безопасности, таким как двухфакторная аутентификация и ключи доступа.';

  @override
  String get securityVerifyEmailRequired =>
      'Вы должны подтвердить свой адрес электронной почты, прежде чем сможете настроить двухфакторную аутентификацию или ключи доступа.';

  @override
  String get totpEnableTitle => 'Настройка приложения Authenticator';

  @override
  String get totpEnableDescription =>
      'Отсканируйте QR-код с помощью приложения Authenticator, чтобы сгенерировать коды для двухфакторной аутентификации.';

  @override
  String get totpEnableCodeLabel => 'Код';

  @override
  String get totpEnableCodeHint =>
      'Введите 6-значный код из вашего приложения Authenticator';

  @override
  String get totpEnableSuccess => 'Двухфакторная аутентификация включена';

  @override
  String get totpDisableTitle => 'Удалить приложение для аутентификации';

  @override
  String get totpDisableDescription =>
      'Введите 6-значный код из вашего приложения Authenticator, чтобы отключить двухфакторную аутентификацию.';

  @override
  String get totpDisableSuccess => 'Двухфакторная аутентификация отключена';

  @override
  String get backupCodesTitle => 'Резервные коды';

  @override
  String get backupCodesWarning =>
      'Если вы потеряете доступ к своему приложению Authenticator и у вас не будет этих кодов, вы навсегда потеряете доступ к своей учетной записи. Загрузите или скопируйте их сейчас и сохраните в надежном месте.';

  @override
  String get backupCodesCopy => 'Скопировать';

  @override
  String get backupCodesCopied => 'Резервные коды скопированы в буфер обмена';

  @override
  String get backupCodesAcknowledge =>
      'Я скачал или скопировал свои резервные коды и сохранил их в надежном месте.';

  @override
  String get backupCodesDone => 'Готово';

  @override
  String get dangerZoneSectionTitle => 'Опасная зона';

  @override
  String get dangerZoneSectionDescription =>
      'Необратимые и деструктивные действия';

  @override
  String get dangerZoneDisableTitle => 'Отключить аккаунт';

  @override
  String get dangerZoneDisableDescription =>
      'Временно отключить аккаунт. Вы сможете восстановить его позже, снова войдя в систему.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Удалите свой аккаунт и личные данные. Сообщения тоже можно удалить.';

  @override
  String get dangerZoneDeleteIntro =>
      'Ваш аккаунт, профиль и личные данные будут удалены. Сообщения, которые вы не удалите, останутся там, где вы их отправили, но без вашего имени и профиля.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Также удалить мои сообщения';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Удаляет вместе с аккаунтом все сообщения, которые вы отправили в личных сообщениях, групповых чатах и сообществах.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Чтобы сохранить копию своих данных, сначала запросите экспорт в разделе $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Удалить через 14 дней';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Вы можете отменить удаление, если войдёте в аккаунт в течение этих 14 дней.';

  @override
  String get dangerZoneDeleteSchedule => 'Запланировать удаление';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Ваш аккаунт будет удалён по истечении периода ожидания этого экземпляра. Если вы войдёте раньше, удаление будет отменено.';

  @override
  String get dangerZoneDeleteNow => 'Удалить сейчас';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Удалить аккаунт сейчас?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Ваш аккаунт будет удалён сразу, и восстановить его будет нельзя.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Ваша подписка Plutonium оплачивается через Apple. Удаление аккаунта не отменяет её, поэтому сначала отмените её в App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Ваша подписка Plutonium оплачивается через Google Play. Удаление аккаунта не отменяет её, поэтому сначала отмените её в Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Отключение вашей учетной записи приведет к выходу из всех сеансов. Вы можете повторно активировать свою учетную запись в любое время, войдя снова.';

  @override
  String get dangerZoneDeleteTitle => 'Удалить аккаунт';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Невозможно удалить аккаунт';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Вы владеете этими сообществами. Прежде чем удалить аккаунт, удалите каждое из них или передайте его другому участнику.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Нажмите на сообщество, чтобы открыть его настройки. Кнопка «Удалить сообщество» находится внизу. Чтобы передать сообщество, откройте «Участники», нажмите на участника, затем на три точки в его профиле и выберите «Передать права владельца».';

  @override
  String get claimAccountTitle => 'Подтвердите аккаунт';

  @override
  String get claimAccountDescription =>
      'Подтвердите аккаунт, добавив почту и пароль. Перед завершением мы отправим код для подтверждения вашей почты.';

  @override
  String get claimAccountEmailLabel => 'Эл. почта';

  @override
  String get claimAccountPasswordLabel => 'Пароль';

  @override
  String get claimAccountSendCode => 'Отправить код';

  @override
  String get claimAccountVerifyDescription =>
      'Введите код, который мы отправили на вашу почту, чтобы подтвердить ее. Пароль будет установлен после подтверждения кода.';

  @override
  String get claimAccountSuccess => 'Аккаунт успешно подтвержден';

  @override
  String get genericError => 'Произошла ошибка';

  @override
  String get networkErrorMessage => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get invalidCode => 'Неверный код';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лет назад',
      one: '1 год назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяцев назад',
      one: '1 месяц назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней назад',
      one: '1 день назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часов назад',
      one: '1 час назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут назад',
      one: '1 минуту назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недель назад',
      one: '1 неделю назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count минуты',
      one: 'через 1 минуту',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count часа',
      one: 'через час',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count дней',
      one: 'через 1 день',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count недели',
      one: 'через 1 неделю',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count месяца',
      one: 'через 1 месяц',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count лет',
      one: 'через 1 год',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'только что';

  @override
  String get authorizedAppsTitle => 'Авторизованные приложения';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Эти приложения получили доступ к вашей учетной записи $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Нет авторизованных приложений';

  @override
  String get authorizedAppsEmptyDescription =>
      'Вы пока не авторизовали ни одно приложение для доступа к вашему аккаунту.';

  @override
  String get authorizedAppsLoadError =>
      'Не удалось загрузить авторизованные приложения';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Авторизовано $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Предоставленные разрешения';

  @override
  String get authorizedAppsRevoke => 'Отозвать';

  @override
  String get authorizedAppsRevokeTitle => 'Отозвать доступ приложения';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Вы уверены, что хотите отозвать доступ для $appName? Это приложение больше не будет иметь доступа к вашей учетной записи.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Доступ к основной информации профиля (имя пользователя, аватар и т. д.)';

  @override
  String get authorizedAppsScopeEmail => 'Посмотреть адрес эл. почты';

  @override
  String get authorizedAppsScopeGuilds =>
      'Посмотреть сообщества, в которых вы состоите';

  @override
  String get authorizedAppsScopeConnections =>
      'Посмотреть подключенные аккаунты';

  @override
  String get authorizedAppsScopeBot =>
      'Добавить бота в сообщество с запрошенными разрешениями';

  @override
  String get authorizedAppsScopeAdmin =>
      'Доступ к административным конечным точкам';

  @override
  String get applicationsTitle => 'Приложения';

  @override
  String get applicationsCreate => 'Создать приложение';

  @override
  String get applicationsCreateSubmit => 'Создать';

  @override
  String get applicationsCreateClaimTooltip =>
      'Подтвердите аккаунт, чтобы создавать приложения.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Прочитать документацию ($domain)';
  }

  @override
  String get applicationsLoadError => 'Не удалось загрузить приложения';

  @override
  String get applicationsLoadErrorDescription =>
      'Проверьте подключение и повторите попытку.';

  @override
  String get applicationsEmptyTitle => 'Пока нет приложений';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Создайте свое первое приложение, чтобы начать работу с $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Создано $date';
  }

  @override
  String get applicationsName => 'Название приложения';

  @override
  String get applicationsNameHint => 'Моё приложение';

  @override
  String get applicationsNameRequired => 'Название приложения обязательно';

  @override
  String get applicationsBackToList => 'Назад к списку';

  @override
  String get applicationsDetailLoadError =>
      'Не удалось загрузить это приложение';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Повторите попытку или вернитесь к списку приложений.';

  @override
  String get applicationsId => 'ID приложения';

  @override
  String get applicationsCopyId => 'Скопировать ID';

  @override
  String get applicationsSecretsTitle => 'Секреты и токены';

  @override
  String get applicationsSecretsDescription =>
      'Храните их в безопасности. Повторная генерация нарушит существующие интеграции.';

  @override
  String get applicationsClientSecret => 'Секрет клиента';

  @override
  String get applicationsBotToken => 'Токен бота';

  @override
  String get applicationsRegenerate => 'Сгенерировать заново';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Сгенерировать секрет клиента заново?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Сгенерировать токен бота заново?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'После повторной генерации текущий секрет станет недействительным. Обновите весь код, использующий старое значение.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Повторная генерация сделает текущий токен недействительным. Обновите весь код, использующий старое значение.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Секрет клиента перевыпущен. Обновите код, который использует старый секрет.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Токен бота сгенерирован заново. Обновите код, который использует старый токен.';

  @override
  String get applicationsRegenerateFailed => 'Не удалось обновить секрет';

  @override
  String get applicationsInfoTitle => 'Информация о приложении';

  @override
  String get applicationsInfoDescription =>
      'Основные настройки и разрешенные URI перенаправления.';

  @override
  String get applicationsPublicBot => 'Публичный бот';

  @override
  String get applicationsPublicBotDescription =>
      'Разрешить всем приглашать этого бота в свои сообщества.';

  @override
  String get applicationsRequireCodeGrant => 'Требовать код авторизации OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Требует URI перенаправления и код авторизации при приглашении этого бота.';

  @override
  String get applicationsRedirectUris => 'URI перенаправления';

  @override
  String get applicationsAddRedirect => 'Добавить переадресацию';

  @override
  String get applicationsDeleteRedirect => 'Удалить URI перенаправления';

  @override
  String get applicationsBotProfileTitle => 'Профиль бота';

  @override
  String get applicationsBotProfileDescription =>
      'Аватар, тег и подробная информация профиля вашего бота.';

  @override
  String get applicationsBotAvatar => 'Аватар бота';

  @override
  String get applicationsUsernameRequired => 'Требуется имя пользователя';

  @override
  String get applicationsUsernameTooLong =>
      'Имя пользователя не может быть длиннее 32 символов';

  @override
  String get applicationsUsernameInvalid =>
      'Имя пользователя может содержать только буквы, цифры и символы подчеркивания';

  @override
  String get applicationsBotUsername => 'Имя пользователя бота';

  @override
  String get applicationsDiscriminator => 'Дискриминатор';

  @override
  String get applicationsBotBio => 'О боте';

  @override
  String get applicationsBotBioHint =>
      'Полезный бот, который делает удивительные вещи!';

  @override
  String get applicationsNoBotBanner => 'Без баннера бота';

  @override
  String get applicationsFriendlyBot => 'Дружелюбный бот';

  @override
  String get applicationsFriendlyBotDescription =>
      'Разрешить пользователям отправлять этому боту запросы на добавление в друзья для подтверждения вручную.';

  @override
  String get applicationsManualFriendApproval =>
      'Подтверждать запросы в друзья вручную';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Запросы на добавление в друзья к этому боту требуют подтверждения вручную.';

  @override
  String get applicationsOauthBuilderTitle => 'Конструктор URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Создайте URL авторизации с областями действия и разрешениями.';

  @override
  String get applicationsScopes => 'Разрешения';

  @override
  String get applicationsRedirectUri => 'URI перенаправления';

  @override
  String get applicationsSelectRedirectUri => 'Выберите URI перенаправления';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI перенаправления обязателен, так как этот бот требует предоставления кода OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI перенаправления обязателен, если используется не только область действия бота.';

  @override
  String get applicationsBotPermissions => 'Разрешения бота';

  @override
  String get applicationsAuthorizeUrl => 'URL авторизации';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Выберите области доступа (и URI перенаправления, если требуется)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Копировать URL авторизации';

  @override
  String get applicationsCopiedUrl => 'Ссылка скопирована в буфер обмена';

  @override
  String get applicationsDangerTitle => 'Опасная зона';

  @override
  String get applicationsDangerSubtitle =>
      'Это действие необратимо. При удалении приложения также будет удален его бот.';

  @override
  String get applicationsDangerHelper =>
      'После удаления приложение и его учетные данные будут безвозвратно удалены.';

  @override
  String get applicationsDelete => 'Удалить приложение';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Вы уверены, что хотите удалить $name? Это действие необратимо. Все связанные данные, включая пользователя-бота, будут безвозвратно удалены.';
  }

  @override
  String get applicationsDeleteFailed => 'Не удалось удалить приложение';

  @override
  String get applicationsUpdated => 'Приложение обновлено';

  @override
  String get applicationsNoChanges => 'Нет изменений для сохранения';

  @override
  String get applicationsSearchBots => 'Приложения и боты';

  @override
  String get applicationsSearchBotsDescription =>
      'Создавайте приложения и ботов для своего аккаунта и управляйте ими';

  @override
  String get applicationsSearchInfoDescription =>
      'Изменить основные данные приложения и URI перенаправления';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Изменить аватар, тег, описание, баннер бота и поведение запросов в друзья';

  @override
  String get applicationsSearchOauthDescription =>
      'Создать URL авторизации с областями действия, перенаправлениями и разрешениями бота';

  @override
  String get applicationsSearchSecretsDescription =>
      'Просмотр и повторная генерация секретов клиента и токенов бота';

  @override
  String get applicationsSearchBotsKeyword => 'Боты';

  @override
  String get applicationsSearchDocumentation => 'Документация';

  @override
  String get blockedUsersTitle => 'Заблокированные пользователи';

  @override
  String get blockedUsersDescription =>
      'Заблокированные пользователи не смогут отправлять вам запросы на добавление в друзья или личные сообщения.';

  @override
  String get blockedUsersEmptyTitle => 'Заблокированных пользователей нет';

  @override
  String get blockedUsersEmptyDescription => 'Вы пока никого не заблокировали.';

  @override
  String get blockedUsersLoadError =>
      'Не удалось загрузить заблокированных пользователей';

  @override
  String get blockedUsersUnblock => 'Разблокировать';

  @override
  String get blockedUsersUnblockTitle => 'Разблокировать пользователя';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Вы уверены, что хотите разблокировать $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Скопировать имя пользователя';

  @override
  String get blockedUsersCopyId => 'Скопировать ID пользователя';

  @override
  String get userProfileLoadError => 'Не удалось загрузить профиль';

  @override
  String get userProfileLoading => 'Загрузка профиля';

  @override
  String get userProfileRetry => 'Повторить';

  @override
  String get userProfileMessage => 'Сообщение';

  @override
  String get userProfileVoiceCall => 'Голосовой звонок';

  @override
  String get userProfileVideoCall => 'Видеозвонок';

  @override
  String get userProfileEditProfile => 'Изменить профиль';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Сотрудник $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Команда сообщества $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Партнёр $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Охотник за ошибками $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Подписчик $premiumProductFullName с $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return 'Визионер $productName с $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID визионера #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Общие друзья ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Общие сообщества ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Общие друзья';

  @override
  String get userProfileMutualCommunitiesTitle => 'Общие сообщества';

  @override
  String get userProfileNoMutualFriends => 'Общих друзей не найдено.';

  @override
  String get userProfileNoMutualCommunities => 'Общих сообществ не найдено.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Никнейм: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Открыть личный чат';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Вы заблокировали $username. Вы не сможете отправлять сообщения, пока не разблокируете его.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Разблокировать';

  @override
  String get userProfileOpenDm => 'Открыть личный чат';

  @override
  String get userProfileNoteTitle => 'Примечание';

  @override
  String get userProfileNoteVisibility => '(видно только вам)';

  @override
  String get userProfileNoteSave => 'Сохранить';

  @override
  String get userProfileNoteDelete => 'Удалить';

  @override
  String get userProfileMemberSince => 'Участник с';

  @override
  String get userProfileAboutMe => 'О себе';

  @override
  String get userProfileRoles => 'Роли';

  @override
  String get memberRoleAdd => 'Добавить роль';

  @override
  String memberRoleRemove(String roleName) {
    return 'Удалить роль «$roleName»';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'У этого пользователя нет ролей в этом сообществе.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ролей пока нет. Добавьте роли в $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Нет доступных ролей';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'В этом сообществе пока нет ролей для назначения, но вы можете создать новую роль в $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Настройки сообщества';

  @override
  String get guildSettingsRolesTab => 'Роли';

  @override
  String get memberRolesConfirmOk => 'ОК';

  @override
  String get userProfileLocalTime => 'Местное время';

  @override
  String get profileLocalTimeSettingsTitle => 'Местное время в профиле';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Укажите часовой пояс один раз, чтобы $productName обновлял ваше смещение UTC при переходе на летнее время и обратно. Другие пользователи видят только смещение UTC, а не точный идентификатор вашего часового пояса.';
  }

  @override
  String get profileLocalTimeEditButton => 'Изменить местное время в профиле';

  @override
  String get profileLocalTimeTimezoneLabel => 'Часовой пояс';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Выберите часовой пояс, по которому $productName вычисляет ваше смещение UTC для местного времени в профиле.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Поиск часовых поясов';

  @override
  String get profileLocalTimeNotSet => 'Не задано';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Другие пользователи видят только ваше текущее смещение относительно UTC, если вы включили показ местного времени в профиле. Точный идентификатор часового пояса, например $timezoneIdentifierExample, им не виден. $productName хранит этот идентификатор только для того, чтобы смещение автоматически обновлялось при переходе на летнее время.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Все';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Разрешить всем, кто может просматривать ваш полный профиль, видеть ваше местное время';

  @override
  String get profileLocalTimePrivacyFriends => 'Друзья';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Разрешить друзьям видеть ваше местное время';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Участники сообщества';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Разрешить участникам сообществ, в которых вы состоите, видеть ваше местное время';

  @override
  String get userProfileSameTimeAsYou => 'Время совпадает с вашим';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'На $duration впереди вас';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'На $duration позади вас';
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
      other: '$minutes минуты',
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
      other: '$minutes минут',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Скопировать имя пользователя';

  @override
  String get userProfileCopyUserId => 'Скопировать ID пользователя';

  @override
  String get userProfileViewMainProfile => 'Посмотреть основной профиль';

  @override
  String get userProfileViewCommunityProfile => 'Посмотреть профиль сообщества';

  @override
  String get userProfileBlockUser => 'Заблокировать пользователя';

  @override
  String get userProfileUnblockUser => 'Разблокировать пользователя';

  @override
  String get userProfileRemoveFriend => 'Удалить из друзей';

  @override
  String get userProfileBlockConfirmTitle => 'Заблокировать пользователя';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Вы уверены, что хотите заблокировать $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Разблокировать пользователя';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Вы уверены, что хотите разблокировать $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Удалить из друзей';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Вы уверены, что хотите удалить $username из друзей?';
  }

  @override
  String get userProfileFailedSaveNote => 'Не удалось сохранить заметку';

  @override
  String get userProfileChangeNickname => 'Изменить никнейм';

  @override
  String get userProfileKick => 'Исключить';

  @override
  String get userProfileBan => 'Забанить';

  @override
  String get userProfileTimeout => 'Тайм-аут';

  @override
  String get userProfileRemoveTimeout => 'Снять тайм-аут';

  @override
  String get userProfileTransferOwnership => 'Передать права владельца';

  @override
  String get userProfileReportMessage => 'Пожаловаться на сообщение';

  @override
  String get userProfileReportUserProfile => 'Пожаловаться на профиль';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Исключить $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Вы уверены, что хотите исключить $username? Он сможет вернуться по новому приглашению.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Снять ограничение?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Снятие ограничения позволит $username снова отправлять сообщения, ставить реакции и присоединяться к голосовым каналам.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Передать владение?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Передать владение этим сообществом пользователю $username? Это действие необратимо, и вы потеряете все права владельца.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Заблокировать $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Длительность бана';

  @override
  String get userProfileBanCustomSecondsLabel => 'Свой срок (секунды)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Любое значение от $min до $max секунд';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Удалить историю сообщений';

  @override
  String get userProfileBanDeleteNone => 'Не удалять';

  @override
  String get userProfileBanDelete24h => 'За последние 24 часа';

  @override
  String get userProfileBanDelete7d => 'За последние 7 дней';

  @override
  String get userProfileBanReasonLabel => 'Причина (необязательно)';

  @override
  String get userProfileBanReasonHint => 'Укажите причину бана';

  @override
  String get userProfileBanSubmit => 'Забанить участника';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Ограничить $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Длительность тайм-аута';

  @override
  String get userProfileTimeoutSubmit => 'Ограничить участника';

  @override
  String get userProfileNicknameLabel => 'Никнейм';

  @override
  String get userProfileNicknameHint => 'Введите никнейм';

  @override
  String get userProfileNicknameSave => 'Сохранить';

  @override
  String userProfileKickSuccess(String username) {
    return '$username исключен';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username заблокирован';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Для $username установлено ограничение';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Ограничение для $username снято';
  }

  @override
  String get userProfileNicknameSuccess => 'Никнейм обновлен';

  @override
  String get userProfileTransferSuccess => 'Права владельца переданы';

  @override
  String get durationPermanent => 'Навсегда';

  @override
  String get duration60Seconds => '60 секунд';

  @override
  String get duration5Minutes => '5 минут';

  @override
  String get duration10Minutes => '10 минут';

  @override
  String get duration1Hour => '1 час';

  @override
  String get duration12Hours => '12 часов';

  @override
  String get duration1Day => '1 день';

  @override
  String get duration3Days => '3 дня';

  @override
  String get duration5Days => '5 дней';

  @override
  String get duration1Week => '1 неделя';

  @override
  String get duration2Weeks => '2 недели';

  @override
  String get duration1Month => '1 месяц';

  @override
  String get durationCustom => 'Другое…';

  @override
  String typingIndicatorOne(String name) {
    return '$name печатает...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 и $name2 печатают...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 и $name3 печатают...';
  }

  @override
  String get typingIndicatorMultiple => 'Несколько человек печатают...';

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
      'Собирается горстка клавиатурных воинов...';

  @override
  String get typingIndicatorSymphony => 'Начинается симфония стука клавиш...';

  @override
  String get typingIndicatorFiesta =>
      'Здесь полным ходом идет фестиваль печатания!';

  @override
  String get typingIndicatorApocalypse => 'Ого, это апокалипсис печатающих!';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Рады, что вы здесь, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Добро пожаловать, $username! Чувствуйте себя как дома.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Привет, $username! Хорошо, что вы здесь.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Привет, $username! Подключайтесь, когда будете готовы.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Привет, $username, рады видеть вас здесь!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Привет, $username! Надеемся, вам у нас понравится.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Привет, $username, добро пожаловать!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Рады, что вы добрались, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Заходите, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Добро пожаловать, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Добро пожаловать, $username! Мы рады, что вы с нами.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Добро пожаловать, $username! Надеемся, вам здесь понравится.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Добро пожаловать, $username! Ваша следующая беседа начинается здесь.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Добро пожаловать, $username. Рады видеть вас здесь.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Рады видеть вас, $username! Добро пожаловать.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Вы здесь, $username! Рады, что вы с нами.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Вы на месте, $username! Начнём.';
  }

  @override
  String get relativeTimeShortNow => 'сейчас';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countм',
      one: '1м',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countч',
      one: '1ч',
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
      other: '$countм',
      one: '1м',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countг',
      one: '1г',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Мои устройства';

  @override
  String get linkedDevicesDescription =>
      'Просмотри все устройства, которые сейчас вошли в твой аккаунт. Отозови сеансы, которые ты не узнаешь.';

  @override
  String get linkedDevicesCurrentDevice => 'Текущее устройство';

  @override
  String get linkedDevicesOtherDevices => 'Другие устройства';

  @override
  String get linkedDevicesEnterSelection => 'Войти в режим выбора';

  @override
  String get linkedDevicesExitSelection => 'Выйти из режима выбора';

  @override
  String get linkedDevicesSelectAll => 'Выделить все';

  @override
  String get linkedDevicesClearSelection => 'Снять выбор';

  @override
  String get linkedDevicesRevokeTooltip => 'Отозвать устройство';

  @override
  String get linkedDevicesSignOutAll => 'Выйти со всех остальных устройств';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выйти с $count устройств',
      one: 'Выйти с 1 устройства',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выйти с $count устройств',
      one: 'Выйти с 1 устройства',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Выйти со всех остальных устройств';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Это приведет к выходу с выбранных устройств из твоего аккаунта. Тебе придется снова войти на этих устройствах.',
      one:
          'Это приведет к выходу с выбранного устройства из твоего аккаунта. Тебе придется снова войти на этом устройстве.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Это приведет к выходу с выбранных устройств из твоего аккаунта. Тебе придется снова войти на этих устройствах.';

  @override
  String get linkedDevicesSignOutConfirm => 'Продолжить';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Тебе придется снова войти на всех устройствах, с которых выполнен выход';

  @override
  String get linkedDevicesLoadErrorTitle => 'Ошибка сети';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'У нас возникли проблемы с подключением к пространственно-временному континууму. Пожалуйста, проверь свое подключение и попробуй снова.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Устройства отозваны',
      one: 'Устройство отозвано',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Не удалось выйти. Попробуй снова.';

  @override
  String get linkedDevicesUnknownOs => 'Неизвестная ОС';

  @override
  String get linkedDevicesUnknownPlatform => 'Неизвестная платформа';

  @override
  String get linkedDevicesViewDetails => 'Посмотреть детали';

  @override
  String get linkedDevicesDetailsTitle => 'Информация об устройстве';

  @override
  String get linkedDevicesDetailsDevice => 'Устройство';

  @override
  String get linkedDevicesDetailsClient => 'Клиент';

  @override
  String get linkedDevicesDetailsLocation => 'Местоположение';

  @override
  String get linkedDevicesDetailsIp => 'IP-адрес';

  @override
  String get linkedDevicesDetailsLastUsed => 'Последнее использование';

  @override
  String get linkedDevicesCurrentSession => 'Текущая сессия';

  @override
  String get linkedDevicesUnknown => 'Неизвестно';

  @override
  String get slowmodeStatusEnabled => 'Медленный режим включен';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Медленный режим активен ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Медленный режим установлен на $durationLabel, но на вас он не распространяется.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Медленный режим установлен на $durationLabel. Подождите, прежде чем отправить следующее сообщение.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'В этом канале установлен медленный режим: $durationLabel.';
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
      'Вы не можете отправлять сообщения в этом канале.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Системные объявления от сотрудников $productName. Здесь нельзя отвечать.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Обмен сообщениями временно приостановлен в этом сообществе.';

  @override
  String get channelComposerBarrierTimedOut =>
      'У вас тайм-аут. Сообщения, реакции и голосовая связь приостановлены до истечения тайм-аута.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Чтобы отправлять сообщения в этом сообществе, нужно подтвердить аккаунт.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Чтобы отправлять сообщения в этом сообществе, подтвердите свою почту.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Ваш аккаунт слишком новый, чтобы отправлять сообщения в этом сообществе.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Вы состоите в этом сообществе недостаточно долго, чтобы отправлять сообщения.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Подтвердить почту';

  @override
  String get accountLimitedNotice =>
      'Отправка сообщений в вашем аккаунте на паузе. Загляните в почту: чтобы продолжить, нужен всего один быстрый шаг.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Моё SMS не дошло';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Напишите на $supportEmail, и сотрудник проверит ваш аккаунт. Также можно ответить на письмо, которое мы вам отправили.';
  }

  @override
  String get messagingPausedHelpCountryLabel =>
      'Страна, в которой вы находитесь';

  @override
  String get messagingPausedHelpCopyDetails => 'Скопировать данные';

  @override
  String get messagingPausedHelpEmailSupport => 'Написать в поддержку';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID аккаунта: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Имя пользователя: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Аккаунт создан: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Страна: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Эти файлы слишком велики для отправки вместе';

  @override
  String get chatAttachmentDropToUpload => 'Перетащите файлы для загрузки';

  @override
  String get chatAttachmentDropToSend =>
      'Перетащите файлы для немедленной отправки';

  @override
  String get voiceMessageTitle => 'Голосовое сообщение';

  @override
  String get voiceMessageHoldHint =>
      'Удерживайте для записи. Перетащите в корзину, чтобы удалить, проведите вверх, чтобы заблокировать, или отпустите, чтобы отправить.';

  @override
  String get voiceMessageDiscard => 'Отменить голосовое сообщение';

  @override
  String get voiceMessageSend => 'Отправить голосовое сообщение';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Не удалось начать запись. Разрешите доступ к микрофону.';

  @override
  String get voiceMessageMicInUse =>
      'Покиньте голосовой вызов, чтобы записать голосовое сообщение.';

  @override
  String get voiceMessageRecordingFailed =>
      'Не удалось записать. Повторите попытку.';

  @override
  String get voiceMessageSendFailed =>
      'Не удалось отправить голосовое сообщение. Повторите попытку.';

  @override
  String get voiceMessagePlay => 'Воспроизвести';

  @override
  String get voiceMessagePause => 'Пауза';

  @override
  String get voiceMessageSeekForward => 'Перемотать вперёд';

  @override
  String get voiceMessageSeekBackward => 'Перемотать назад';

  @override
  String get chatAttachmentEditTitle => 'Изменить вложение';

  @override
  String get chatAttachmentFilenameLabel => 'Имя файла';

  @override
  String get chatAttachmentDescriptionLabel => 'Описание';

  @override
  String get chatAttachmentDescriptionHint =>
      'Необязательный альтернативный текст';

  @override
  String get chatAttachmentSpoilerLabel => 'Отметить как спойлер';

  @override
  String get chatAttachmentRemove => 'Удалить вложение';

  @override
  String get chatAttachmentDownload => 'Скачать';

  @override
  String get chatAttachmentDownloadedToast => 'Сохранено в фото';

  @override
  String get chatAttachmentDownloadFailedToast => 'Не удалось скачать вложение';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName нужен доступ к вашей фотогалерее, чтобы сохранить это вложение.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Срок действия вложения истёк';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Развернуть ($count строки)',
      one: 'Развернуть ($count строку)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Свернуть ($count строки)',
      one: 'Свернуть ($count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Развернуть ($count строки)',
      one: 'Развернуть ($count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Свернуть ($count строки)',
      many: 'Свернуть ($count строк)',
      few: 'Свернуть ($count строки)',
      one: 'Свернуть ($count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... осталось $count строк)',
      one: '... (осталась $count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (осталось $count строки)',
      many: '... (осталось $count строк)',
      few: '... (осталось $count строки)',
      one: '... (осталась $count строка)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Посмотреть весь файл';

  @override
  String get chatTextualPreviewChangeLanguage => 'Сменить язык';

  @override
  String get chatTextualPreviewSearchLanguage => 'Искать язык…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Подсветка синтаксиса';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Ничего не найдено';

  @override
  String get chatTextualPreviewMoreOptions => 'Другие действия';

  @override
  String get chatTextualPreviewWrapText => 'Переносить текст';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Файл слишком большой для предпросмотра (лимит $previewLimitKb КБ).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Не удалось загрузить предпросмотр.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Обычный текст';

  @override
  String get chatTextualPreviewCopy => 'Скопировать';

  @override
  String get chatAttachmentSourceGallery => 'Галерея';

  @override
  String get chatAttachmentSourceCamera => 'Камера';

  @override
  String get chatAttachmentSourceBrowse => 'Обзор файлов';

  @override
  String get chatAttachmentSpoiler => 'Спойлер';

  @override
  String get chatMediaSpoilerOverlayLabel => 'СПОЙЛЕР';

  @override
  String get chatMediaSpoilerRevealLabel => 'Показать скрытое';

  @override
  String get matureMediaRevealButton => 'Показать';

  @override
  String get matureMediaRevealLabel => 'Показать деликатные медиа';

  @override
  String get matureMediaAppLockedLabel =>
      'Деликатные медиа скрыты на iPhone и iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Деликатные медиа скрыты для вашего аккаунта.';

  @override
  String get matureContentTitle => 'Контент для взрослых';

  @override
  String get matureCommunityTitle => 'Сообщество для взрослых';

  @override
  String get matureCategoryTitle => 'Категория для взрослых';

  @override
  String get matureChannelTitle => 'Канал для взрослых';

  @override
  String get communityContentWarningTitle =>
      'Предупреждение о контенте сообщества';

  @override
  String get categoryContentWarningTitle =>
      'Предупреждение о контенте категории';

  @override
  String get channelContentWarningTitle => 'Предупреждение о контенте канала';

  @override
  String get defaultContentWarningBody => 'Содержит деликатный контент.';

  @override
  String get matureCommunityBody =>
      'Это сообщество помечено как содержащее контент для взрослых и может содержать материалы, которые могут быть неприемлемы для некоторых пользователей.';

  @override
  String get matureCategoryBody =>
      'Эта категория помечена как содержащая контент для взрослых и может содержать материалы, неприемлемые для некоторых пользователей.';

  @override
  String get matureChannelBody =>
      'Этот канал помечен как содержащий контент для взрослых и может содержать материалы, которые могут быть неприемлемы для некоторых пользователей.';

  @override
  String get matureVoiceChannelBody =>
      'Этот голосовой канал помечен как содержащий контент для взрослых и может содержать материалы, неприемлемые для некоторых пользователей.';

  @override
  String get matureLinkChannelBody =>
      'Этот канал-ссылка помечен как содержащий контент для взрослых и может открывать материалы, которые могут быть неприемлемы для некоторых пользователей.';

  @override
  String get matureCommunityUnavailableBody =>
      'Это сообщество для взрослых недоступно для вашего аккаунта.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Эта категория для взрослых недоступна для вашего аккаунта.';

  @override
  String get matureChannelUnavailableBody =>
      'Этот канал для взрослых недоступен для вашего аккаунта.';

  @override
  String get matureContentAppLockedBody =>
      'Контент 18+ отключён на iPhone и iPad. Чтобы просматривать здесь сообщества и каналы с отметкой 18+, откройте Fluxer в веб-версии или на компьютере, перейдите в раздел «Конфиденциальность» в настройках и включите «Разрешить контент 18+ на iPhone и iPad».';

  @override
  String get matureMessageHiddenPreview => 'Сообщение в канале 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer недоступен для этого аккаунта';

  @override
  String get ageRangeUnderMinimumBody =>
      'Ваш Apple Account сообщает возрастной диапазон младше 13 лет. Fluxer предназначен только для людей от 13 лет и старше.';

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
  String get matureContentProceedButton => 'Продолжить';

  @override
  String get matureContentUnderstandButton => 'Понятно';

  @override
  String get matureContentOpenLinkButton => 'Открыть ссылку';

  @override
  String get sensitiveContentFriendDmLabel => 'Личные сообщения от друзей';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Личные сообщения от других пользователей';

  @override
  String get sensitiveContentGuildLabel => 'Сообщения в каналах сообщества';

  @override
  String get sensitiveContentFilterShow => 'Показывать';

  @override
  String get sensitiveContentFilterBlur => 'Размыть';

  @override
  String get sensitiveContentFilterBlock => 'Блокировать';

  @override
  String get sensitiveContentResetButton => 'Сбросить';

  @override
  String get sensitiveContentSaveButton => 'Сохранить';

  @override
  String get sensitiveContentAppLockedHint =>
      'Чтобы выбрать здесь «Показывать», откройте Fluxer в веб-версии или на компьютере, перейдите в раздел «Конфиденциальность» в настройках и включите «Разрешить контент 18+ на iPhone и iPad».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов',
      one: '1 файла',
    );
    return 'Загрузка $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Истекает $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Срок действия с $start по $end';
  }

  @override
  String get connectionsTitle => 'Подключения';

  @override
  String connectionsDescription(String productName) {
    return 'Свяжите внешние учетные записи и домены с вашим профилем $productName. Подтвержденные подключения будут отображаться в вашем профиле для других.';
  }

  @override
  String get connectionsEmptyTitle => 'Пока нет подключений';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Свяжите свою учетную запись Bluesky или подтвердите владение доменом, чтобы отобразить их в своем профиле.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Подтвердите владение доменом, чтобы отобразить его в своем профиле.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Домен';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Добавить подключение Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Добавить доменное подключение';

  @override
  String get connectionEdit => 'Изменить';

  @override
  String get connectionRemove => 'Удалить';

  @override
  String get connectionVerifiedLabel => 'Это подключение подтверждено.';

  @override
  String get connectionUnverifiedLabel => 'Это подключение не подтверждено.';

  @override
  String get connectionAddTitle => 'Добавить подключение';

  @override
  String get connectionTypeLabel => 'Тип подключения';

  @override
  String get connectionHandleLabel => 'Имя пользователя';

  @override
  String get connectionDomainLabel => 'Домен';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'У вас уже есть это подключение.';

  @override
  String get connectionConnectBluesky => 'Подключиться через Bluesky';

  @override
  String get connectionContinue => 'Продолжить';

  @override
  String get connectionVerifyTitle => 'Подтвердить подключение';

  @override
  String get connectionVerifyInstructions =>
      'Используйте запись ниже, чтобы подтвердить владение доменом.';

  @override
  String get connectionDnsRecordTitle => 'TXT-запись DNS';

  @override
  String get connectionDnsHostLabel => 'Хост';

  @override
  String get connectionDnsValueLabel => 'Значение';

  @override
  String get connectionCopyHost => 'Скопировать хост';

  @override
  String get connectionCopyValue => 'Скопировать значение';

  @override
  String get connectionCopied => 'Скопировано!';

  @override
  String get connectionTokenFileTitle => 'Разместите файл токена';

  @override
  String get connectionTokenFileDescription =>
      'Скачайте **fluxer-verification** и поместите его в папку **.well-known**, чтобы мы могли проверить домен.';

  @override
  String get connectionTokenFileDownload => 'Скачать fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Файл содержит токен верификации, который мы получим по адресу **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Сохранить fluxer-verification';

  @override
  String get connectionVerifyButton => 'Подтвердить';

  @override
  String get connectionBack => 'Назад';

  @override
  String get connectionEditTitle => 'Изменить подключение';

  @override
  String get connectionEditDescription =>
      'Выберите, кто сможет видеть это подключение в вашем профиле.';

  @override
  String get connectionVisibilityEveryone => 'Все';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Разрешить всем видеть это подключение в вашем профиле';

  @override
  String get connectionVisibilityFriends => 'Друзья';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Разрешить друзьям видеть это подключение';

  @override
  String get connectionVisibilityCommunityMembers => 'Участники сообщества';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Разрешить участникам ваших сообществ видеть это подключение';

  @override
  String get connectionRemoveTitle => 'Удалить подключение';

  @override
  String get connectionRemoveDescription =>
      'Вы уверены, что хотите удалить это подключение? Это действие нельзя отменить.';

  @override
  String get connectionRemoveConfirm => 'Удалить';

  @override
  String get connectionsLoadError => 'Не удалось загрузить подключения';

  @override
  String get connectionsReorderError => 'Не удалось обновить порядок';

  @override
  String get connectionInitiateFailed =>
      'Не удалось начать проверку. Попробуйте снова.';

  @override
  String get connectionVerifyFailed =>
      'Не удалось проверить. Проверьте запись DNS и попробуйте снова.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Не удалось начать авторизацию Bluesky.';

  @override
  String get connectionUpdateFailed => 'Не удалось обновить подключение';

  @override
  String get connectionRemoveFailed => 'Не удалось удалить подключение';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification сохранен';

  @override
  String get connectionTokenSaveFailedToast => 'Не удалось сохранить файл';

  @override
  String get connectionEnterHandle => 'Введите имя пользователя Bluesky.';

  @override
  String get connectionEnterDomain => 'Введите домен.';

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
      'Выберите системное, темное, угольное или светлое оформление.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Расширенный динамический диапазон';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Настройте отображение HDR-изображений на HDR-совместимых мониторах.';

  @override
  String get lookAndFeelHdrFullName => 'Полный динамический диапазон';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Отображать HDR-изображения с полной яркостью и цветовым диапазоном.';

  @override
  String get lookAndFeelHdrStandardName => 'Стандартный диапазон';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Тональная компрессия HDR-изображений до стандартного диапазона, уменьшающая пиковую яркость.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Режим отображения с расширенным динамическим диапазоном';

  @override
  String get lookAndFeelThemeDark => 'Тёмная тема';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Тёмная (старая) тема';

  @override
  String get lookAndFeelThemeCoal => 'Тема «Уголь»';

  @override
  String get lookAndFeelThemeLight => 'Светлая тема';

  @override
  String get lookAndFeelThemeSystem => 'Системная тема';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Синхронизировать тему на всех устройствах';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Когда включено, изменения темы будут синхронизироваться со всеми вашими устройствами. Когда выключено, это устройство будет использовать собственные настройки темы.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Системная тема автоматически отключает синхронизацию, чтобы отслеживать предпочтения вашей системы на этом устройстве.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Не удалось синхронизировать тему с вашей учетной записью. Пожалуйста, попробуйте еще раз.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Цвета темы';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Настройте отдельные цвета темы для этого устройства.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Редактирование: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Синхронизация со «Студией тем»';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Использовать цвета из «Студии тем»';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Когда включено, изменения цветов из «Студии тем» на компьютере применяются на этом устройстве. Когда выключено, это устройство сохраняет собственные цвета.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Отправлять изменения цветов в «Студию тем»';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Когда включено, цвета, которые вы меняете здесь, синхронизируются со «Студией тем» на других ваших устройствах. Когда выключено, «Студия тем» на компьютере сохраняет собственные цвета.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Изменения цветов из «Студии тем» на компьютере не будут применяться на этом устройстве.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Основные цвета';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Если у вас установлены обои чата, этот цвет не будет виден.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Сбросить все цвета для режима $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'Сбросить цвета темы?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Ваши собственные цвета для режима $mode на этом устройстве будут удалены.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons =>
      'Фирменные цвета и кнопки';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Чат и сообщения';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Боковые панели и навигация';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Текст';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Заголовки';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Статус';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Встраивания и упоминания';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Акценты и оповещения';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Поверхности и элементы управления';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Масштаб шрифта чата';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Настройте размер шрифта в чате.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Размер шрифта чата';

  @override
  String get lookAndFeelAppZoomTitle => 'Масштаб приложения';

  @override
  String get lookAndFeelAppZoomDescription => 'Настроить масштаб приложения.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Обои чата';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Выберите фон для чата. Он сохранится на этом устройстве.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Эта настройка останется на этом устройстве';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Обои для чата сохранены только на этом устройстве и не синхронизируются с другими.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'По умолчанию';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Собственное изображение';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Звездное поле';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Цвет $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Градиент $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Затемнить обои';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Не удалось установить это изображение в качестве обоев.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Сообщения';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Выберите, как будут отображаться сообщения в чатах.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Расстояние между группами сообщений';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing пкс';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Режим отображения сообщений';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Просторный';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Просторный макет с чётким визуальным разделением между сообщениями.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Компактный';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Максимальное количество сообщений с минимальным интервалом.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Скрывать аватары пользователей';

  @override
  String get lookAndFeelInterfaceTitle => 'Интерфейс';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Настройте элементы интерфейса и поведение.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Индикаторы набора текста в списке каналов';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Выберите, как индикаторы набора текста отображаются в списке каналов, когда кто-то набирает сообщение в канале.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Индикатор набора текста + аватары';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Показывать индикатор набора текста с аватарами пользователей в списке каналов';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Только индикатор набора';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Показывать только индикатор набора текста без аватаров';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Скрыто';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Не показывать индикаторы набора текста в списке каналов';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Показывать набор в выбранном канале';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Когда выключено (по умолчанию), индикаторы набора текста не будут отображаться в канале, который вы просматриваете в данный момент.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'общий';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Подсказки клавиатуры';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Управляйте отображением подсказок сочетаний клавиш во всплывающих подсказках.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Скрыть подсказки клавиатуры во всплывающих подсказках';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Когда включено, значки сочетаний клавиш скрываются во всплывающих подсказках.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Боковая панель сервера';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Настройте отображение прямых сообщений в боковой панели сервера.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count сообществ временно недоступно из-за неисправности флюктуатора.',
      one: '1 сообщество временно недоступно из-за неисправности флюктуатора.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Сообщество временно недоступно';

  @override
  String get guildUnavailableDescription =>
      'Что-то пошло не так. Мы уже работаем над этим.';

  @override
  String get guildNotFoundTitle => 'Это не то сообщество, которое вы ищете.';

  @override
  String get guildNotFoundDescription =>
      'Возможно, сообщество, которое вы ищете, было удалено или у вас нет к нему доступа.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Сейчас сообщество «$communityName» доступно только сотрудникам $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'временно недоступно';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Свернуть ЛС в папку';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Когда включено, непрочитанные ЛС в боковой панели сервера сворачиваются в папку на кнопке $productName. Нажмите кнопку $productName, находясь на странице ЛС, чтобы развернуть или свернуть папку.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Открывать сообщества на последнем канале';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'При нажатии на сообщество вы сразу попадаете в последний канал, который просматривали в нем. Проведите вправо, чтобы увидеть список его каналов.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Список каналов';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Настройте поведение индикатора непрочитанных сообщений для заглушенных каналов в списках каналов.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Показывать индикатор непрочитанных сообщений в каналах без уведомлений';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Когда включено, в заглушенных каналах слева отображается бледный индикатор непрочитанных сообщений. Упоминания по-прежнему отображаются независимо от этой настройки.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Сейчас онлайн';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Управляйте тем, как отображается раздел «Активные сейчас» в приложении.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Показывать раздел «Сейчас онлайн» на главном экране';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Показывать раздел «Сейчас онлайн» на главном экране, чтобы видеть друзей в голосовых каналах. Вы увидите предпросмотр, в каком это канале, кто уже там и как быстро присоединиться.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Управляйте видимостью избранного во всем приложении.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Когда включено, вы можете добавлять каналы в избранное, и они будут отображаться в разделе «Избранное». Когда выключено, все элементы интерфейса, связанные с избранным (кнопки, пункты меню), будут скрыты. Ваши существующие избранные будут сохранены.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Отмечайте каналы звездочкой в заголовке чата, чтобы они отображались здесь.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Ваше личное пространство для быстрого доступа к любимым каналам, личным чатам и группам. Нажмите на звёздочку в любом канале, чтобы добавить его сюда.';

  @override
  String get favoritesWelcomeTip => 'Не подходит? Отключите в любой момент.';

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
  String get favoritesCreateCategory => 'Создать категорию';

  @override
  String get favoritesCategoryNameLabel => 'Название категории';

  @override
  String get favoritesHideMutedChannels => 'Скрыть заглушенные каналы';

  @override
  String get favoritesShowMutedChannels => 'Показывать каналы без уведомлений';

  @override
  String get favoritesSetNickname => 'Установить псевдоним';

  @override
  String get favoritesNicknameLabel => 'Никнейм';

  @override
  String get favoritesSaveNickname => 'Сохранить псевдоним';

  @override
  String get favoritesMoveToCategory => 'Переместить в категорию';

  @override
  String get favoritesUncategorized => 'Без категории';

  @override
  String get favoritesOtherCategory => 'Другое';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Это скроет все элементы интерфейса, связанные с избранным, включая кнопки и пункты меню. Ваши существующие избранные каналы будут сохранены и могут быть повторно включены в любое время в разделе «Настройки» > «Дополнительно» > «Внешний вид».';

  @override
  String get favoritesDirectMessageSubtitle => 'Личное сообщение';

  @override
  String get messagesMediaDisplayGroupTitle => 'Отображение';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Настройте отображение сообщений, медиафайлов и другого контента.';

  @override
  String get messagesMediaMediaGroupTitle => 'Медиа';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Настройте размер медиафайлов и кнопки.';

  @override
  String get messagesMediaInputGroupTitle => 'Ввод';

  @override
  String get messagesMediaInputGroupDescription =>
      'Настройте параметры ввода сообщений.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Боковая панель';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Настройте отображение боковой панели сообщества.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Скрывать заглушенные каналы по умолчанию';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Автоматически скрывать заглушенные каналы в боковой панели при вступлении в новые сообщества';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Скрывать заглушенные каналы по умолчанию?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'В новых сообществах, к которым вы присоединитесь, каналы без уведомлений будут скрываться автоматически. Хотите применить эту настройку ко всем существующим сообществам?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Перестать скрывать заглушенные каналы по умолчанию?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'В новых сообществах, к которым вы присоединитесь, каналы без уведомлений больше не будут скрываться автоматически. Хотите также показать каналы без уведомлений во всех существующих сообществах?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Применить ко всем сообществам';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Показывать во всех сообществах';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Только новые сообщества';

  @override
  String get messagesMediaDisplaySectionTitle => 'Отображение медиа';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Настройте отображение изображений, видео и других медиафайлов. Все медиафайлы изменяются в размере и конвертируются. Очень большие файлы, которые не могут быть сжаты в предварительный просмотр, не будут встраиваться независимо от этих настроек.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'При публикации в виде ссылок в чате';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'При загрузке напрямую в $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Предпросмотр ссылок';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Настройте предварительный просмотр веб-ссылок в чате';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Показывать встроенные материалы и предпросмотр ссылок';

  @override
  String get messagesMediaReactionsSectionTitle => 'Реакции';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Настройте реакции на сообщения';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Показывать реакции-эмодзи на сообщениях';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Контент со спойлером';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Управляйте отображением скрытого контента';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Показывать скрытый контент';

  @override
  String get messagesMediaSpoilersOnClickName => 'По нажатию';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Показывать содержимое спойлера по нажатию';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'В каналах, которые я модерирую';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Всегда показывать скрытый контент в каналах, где у вас есть разрешение \"Управлять сообщениями\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Всегда';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Всегда показывать скрытый контент';

  @override
  String get messagesMediaSizeSectionTitle => 'Настройки размера медиа';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Настройте максимальный размер отображения встроенных и прикрепленных медиа. Меньшие размеры занимают меньше места на экране, а большие показывают больше деталей.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Медиа из ссылок (встроенные)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Загруженные вложения';

  @override
  String get messagesMediaSizeCompactName => 'Компактный (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Меньший размер медиа';

  @override
  String get messagesMediaSizeComfortableName => 'Комфортный (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Больший размер медиа с большей детализацией';

  @override
  String get messagesMediaGifsSectionTitle => 'Поведение GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Управляйте вставкой GIF в чат';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Автоматически отправлять GIF при выборе';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Загрузка с камеры';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Выберите, будут ли фотографии и видео, снятые с помощью встроенной камеры, сохраняться на вашем устройстве';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Сохранить на устройство';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Автозаполнение выражений (автозаполнение по двоеточию)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Управляйте тем, что появляется в автозаполнении выражений при вводе двоеточия. Настройте, какие предложения отображаются, чтобы соответствовать вашим предпочтениям.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Показывать стандартные эмодзи в автозавершении выражений';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Показывать пользовательские эмодзи в автозавершении выражений';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Показывать стикеры в автозавершении выражений';

  @override
  String get accessibilitySaturationTitle => 'Насыщенность';

  @override
  String get accessibilityVisualGroupTitle => 'Отображение';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Всегда подчеркивать ссылки';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Показывать альтернативный текст на изображениях';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Отображать альтернативный текст под изображениями, если он доступен.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Приглушить зачеркнутый текст';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Предпросмотр сообщений в личных чатах';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Режим предпросмотра личных сообщений';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Все сообщения';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Показывать предпросмотр сообщений для всех личных чатов';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Только непрочитанные личные сообщения';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Показывать предпросмотр сообщений только для личных чатов с непрочитанными сообщениями';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Нет';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Не показывать предпросмотр сообщений в списке личных чатов';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Программа чтения с экрана';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Управляйте работой $productName с помощью программ чтения с экрана.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Объявлять о новых сообщениях';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Включите, чтобы программы чтения с экрана объявляли новые сообщения по мере их поступления в открытый канал. Звуки уведомлений останутся без изменений.';

  @override
  String get accessibilityTtsGroupTitle => 'Преобразование текста в речь';

  @override
  String get accessibilityTtsGroupDescription =>
      'Выберите скорость воспроизведения текста.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Скорость воспроизведения речи';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Воспроизвести образец';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Остановить образец';

  @override
  String get accessibilityPreviewButtonLabel => 'Кнопка предпросмотра';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Так выглядят ссылки: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName =>
      'Предварительный просмотр пользователя';

  @override
  String get accessibilityKeyboardGroupTitle => 'Клавиатура';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Показывать рамку фокуса в поле ввода чата';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Клавиша Escape отключает режим клавиатуры';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Показывать сочетания клавиш в контекстном меню';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Запрашивать подтверждение перед звонком';

  @override
  String get accessibilityAnimationGroupTitle => 'Анимация';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'У вас включено уменьшение движения, поэтому анимация контента по умолчанию приостановлена. Вы можете включить любую из них, чтобы она воспроизводилась.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Воспроизводить анимированные эмодзи';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Автоматически воспроизводить GIF-файлы';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Автоматически воспроизводить GIF-файлы, когда $productName в фокусе';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Воспроизводится, несмотря на уменьшение движения.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Приостановлено из-за уменьшения движения. Включите, чтобы анимированные эмодзи продолжали воспроизводиться.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Приостановлено из-за уменьшения движения. Включите, чтобы GIF-файлы воспроизводились.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Анимация стикеров';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Настройки анимации стикеров';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Всегда анимировать';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Стикеры всегда будут анимироваться';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Анимировать при взаимодействии';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Стикеры будут анимироваться при нажатии';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Стикеры будут анимироваться при наведении или взаимодействии с ними';

  @override
  String get accessibilityStickerNeverAnimateName => 'Никогда не анимировать';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Стикеры никогда не будут анимироваться';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Всегда анимируется, несмотря на уменьшение движения.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'При включенном режиме уменьшения движения стикеры анимируются только при взаимодействии. Выберите «Всегда анимировать», чтобы отменить это.';

  @override
  String get accessibilityMotionGroupTitle => 'Движение';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Синхронизировать настройки уменьшения движения с системой';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Используйте системные настройки устройства для уменьшения движения или настройте их ниже.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Уменьшить движение';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Отключить анимации и переходы. Сейчас управляется настройками системы.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Отключить анимации и переходы во всём приложении.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Анимированные эмодзи, GIF-файлы и стикеры остаются под вашим контролем на вкладке «Анимация».';

  @override
  String get accessibilityConfirmStartCallTitle => 'Начать звонок?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Вы уверены, что хотите начать этот звонок?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Начать звонок';

  @override
  String get accessibilityTtsSampleDescription =>
      'Прослушайте образец фразы с выбранной скоростью.';

  @override
  String get accessibilityTtsSampleText =>
      'Док, я из будущего. Я прибыл сюда на машине времени, которую вы изобрели. Теперь мне нужна ваша помощь, чтобы вернуться в 1985 год.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Синтез речи недоступен на этом устройстве.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Не удалось воспроизвести речь. Повторите попытку или проверьте работу аудиовыхода.';

  @override
  String get ttsSubstitutionUnknownUser => 'неизвестный пользователь';

  @override
  String get ttsSubstitutionUnknownRole => 'неизвестная роль';

  @override
  String get ttsSubstitutionUnknownChannel => 'неизвестный канал';

  @override
  String get ttsSubstitutionCodeBlock => 'блок кода';

  @override
  String get ttsSubstitutionSpoiler => 'спойлер';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'эмодзи «$emojiName»';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'слеш $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName говорит: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'В ответ на сообщение $replyAuthorName, $authorName говорит: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName: $description';
  }

  @override
  String get ttsSentSticker => 'отправил стикер';

  @override
  String get ttsSentAttachment => 'отправил вложение';

  @override
  String ttsSentAttachments(int count) {
    return 'отправлено $count вложения';
  }

  @override
  String get ttsSentEmbed => 'отправил вложение';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author отправил $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Отправил вложение';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username закрепил(а) сообщение в этом канале.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username добавил(а) $userName в группу.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username добавил(а) кого-то в группу.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username покинул(а) группу.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username удалил(а) $userName из группы.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username удалил(а) кого-то из группы.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username изменил(а) название канала на «$newName».';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username изменил(а) название канала.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username изменил(а) значок канала.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username начал(а) звонок.';
  }

  @override
  String get systemCallJoinTheCall => 'Присоединиться к звонку';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username начал звонок, который длился $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Вы пропустили звонок от $username, который длился $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Вы пропустили звонок от $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'несколько секунд';

  @override
  String get systemCallDurationMinute => 'минуту';

  @override
  String get systemCallDurationOneYear => '1 год';

  @override
  String get systemCallDurationOneMonth => '1 месяц';

  @override
  String get systemCallDurationOneWeek => '1 неделя';

  @override
  String get systemCallDurationOneDay => '1 день';

  @override
  String get systemCallDurationOneHour => '1 час';

  @override
  String systemCallDurationYears(int count) {
    return '$count лет';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count мес.';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count недель';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count дн.';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count часа';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count минут';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Обновите $productName, чтобы просмотреть это сообщение.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Подтверждение голосового соединения';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вы уже подключены к этому голосовому каналу с $count других устройств. Что вы хотите сделать?',
      one:
          'Вы уже подключены к этому голосовому каналу с 1 другого устройства. Что вы хотите сделать?',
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
  String get voiceConnectionConfirmSwitch => 'Переключиться на это устройство';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Просто присоединиться (сохранить другие подключения)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Ничего не делать, я не хочу присоединяться';

  @override
  String get voiceJoinFailedTitle =>
      'Не удалось присоединиться к голосовому каналу';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Не удалось отключить другие ваши устройства. Попробуйте снова через мгновение.';

  @override
  String get voiceChannelJoin => 'Присоединиться к голосовому каналу';

  @override
  String get voiceCallJoin => 'Присоединиться к звонку';

  @override
  String get voiceChannelJoinConnect => 'Подключаться к голосовым каналам';

  @override
  String get voiceChannelNoConnectPermission =>
      'У вас нет разрешения присоединиться к этому голосовому каналу';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Микрофон, камера и демонстрация экрана защищены сквозным шифрованием.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Микрофон, камера и демонстрация экрана защищены сквозным шифрованием.';

  @override
  String get voiceChannelE2eeBroken =>
      'Сквозное шифрование недоступно, так как в этом голосовом канале есть неподдерживаемый участник.';

  @override
  String get voiceCallE2eeBroken =>
      'Сквозное шифрование недоступно, так как в звонке участвует неподдерживаемый участник.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Этот клиент должен быть обновлен перед подключением к этому зашифрованному звонку.';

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
      'Не удалось включить ваш микрофон. Вы все еще в звонке.';

  @override
  String get voiceChannelStatusConnecting => 'Подключение…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Мобильное устройство';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Компьютер';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Отключен сообществом';

  @override
  String get voiceParticipantTooltipMuted => 'Отключен';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Заглушен сообществом';

  @override
  String get voiceParticipantTooltipDeafened => 'Звук отключён';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Подключение: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Выйти';

  @override
  String get voiceControlMute => 'Отключить микрофон';

  @override
  String get voiceControlUnmute => 'Включить микрофон';

  @override
  String get voiceControlDeafen => 'Отключить звук';

  @override
  String get voiceControlUndeafen => 'Включить звук';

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
  String get voiceControlFlipCamera => 'Переключить камеру';

  @override
  String get voiceControlScreenShare => 'Демонстрация экрана';

  @override
  String get voiceScreenShareNotificationText => 'Демонстрация вашего экрана.';

  @override
  String get voiceControlDisconnect => 'Отключиться';

  @override
  String get voiceInChat => 'В голосовом чате';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Не удалось подключиться';

  @override
  String get voiceConnectionRetry => 'Повторить';

  @override
  String get voiceConnectionDismiss => 'Закрыть';

  @override
  String get voiceCallControlsSheetLabel => 'Управление голосовым звонком';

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
  String get voiceConnectionDisconnected => 'Нет подключения';

  @override
  String voicePingMs(int currentLatency) {
    return 'Пинг: $currentLatency мс';
  }

  @override
  String get voiceMeasuringLatency => 'Измеряем задержку...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Перейти к $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Изменить размер боковой панели';

  @override
  String get voiceConnectionTitle => 'Голосовое соединение';

  @override
  String get voiceConnectionAdvancedStats => 'Дополнительно';

  @override
  String get voiceShowCallAvatars => 'Показывать аватары в звонке';

  @override
  String get voiceShowConnectionId => 'Показать ID подключения';

  @override
  String get voiceAudioProcessing => 'Обработка аудио';

  @override
  String get voiceConnectionSessionSection => 'Сессия';

  @override
  String get voiceConnectionDurationLabel => 'Длительность';

  @override
  String get voiceConnectionParticipantsLabel => 'Участники';

  @override
  String get voiceConnectionNetworkSection => 'Сеть';

  @override
  String get voiceConnectionPingLabel => 'Пинг';

  @override
  String get voiceConnectionJitterLabel => 'Джиттер';

  @override
  String get voiceConnectionSendLabel => 'Отправить';

  @override
  String get voiceConnectionReceiveLabel => 'Приём';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes м $seconds с';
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
    return '$bandwidth Кбит/с';
  }

  @override
  String get userAreaMuteMicrophone => 'Выключить микрофон';

  @override
  String get userAreaUnmuteMicrophone => 'Включить микрофон';

  @override
  String get userAreaUserSettings => 'Настройки пользователя';

  @override
  String get voiceParticipantMenuViewProfile => 'Посмотреть профиль';

  @override
  String get voiceParticipantMenuReport => 'Пожаловаться';

  @override
  String get voiceParticipantMenuFocus => 'Сфокусироваться на этом участнике';

  @override
  String get voiceParticipantMenuUnfocus => 'Убрать фокус';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Отключить микрофон в сообществе';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Отключить звук в сообществе';

  @override
  String get voiceParticipantMenuUserVolume => 'Громкость пользователя';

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
  String get voiceParticipantMenuStreamVolume => 'Громкость трансляции';

  @override
  String get voiceParticipantMenuStopStreaming => 'Прекратить трансляцию';

  @override
  String get voiceControlChat => 'Чат';

  @override
  String get voiceCallViewModeLabel => 'Вид';

  @override
  String get voiceCallViewModeGrid => 'Сетка';

  @override
  String get voiceCallViewModeFocus => 'Фокус';

  @override
  String get voicePanelSettingsSectionTitle => 'Настройки голоса';

  @override
  String get voicePanelUseEarpieceLabel => 'Использовать динамик телефона';

  @override
  String get voiceOutputRouteSpeaker => 'Динамик';

  @override
  String get voiceOutputRouteEarpiece => 'Динамик телефона';

  @override
  String get voiceOutputRouteHeadset => 'Наушники';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Изменить устройство вывода звука';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Показывать только видео';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Показывать только участников с включенной камерой.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Показывать мою камеру';

  @override
  String get voicePrioritizeSpeakersLabel => 'Приоритет говорящих';

  @override
  String get voiceTextChatShow => 'Показать чат';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанными сообщениями',
      one: '$count непрочитанным сообщением',
    );
    return 'Показать чат с $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Разрешение на использование камеры требуется для видео.';

  @override
  String get voiceMicPermissionRequired =>
      'Разрешите доступ к микрофону, чтобы включить его в этом звонке.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Не удалось начать демонстрацию экрана. Пожалуйста, попробуйте еще раз.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Разрешение на демонстрацию экрана было отклонено.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Демонстрация экрана недоступна на этом устройстве.';

  @override
  String get voiceWatchStream => 'Смотреть трансляцию';

  @override
  String get voiceStopWatching => 'Остановить просмотр';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Прекратить просмотр текущего потока';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Во весь экран';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Выйти из полноэкранного режима';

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
    return 'Масштаб $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Вы транслируете';

  @override
  String get voiceOwnScreenShareSubtitle => 'Ваш поток доступен участникам.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Видео от заблокированного вами пользователя';

  @override
  String get voiceLiveBadge => 'Прямой эфир';

  @override
  String get dmVoiceViewCall => 'Посмотреть звонок';

  @override
  String get dmVoiceCallFullScreen => 'На весь экран';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Открыть звонок на весь экран';

  @override
  String get dmVoiceStripStatusConnecting => 'Подключение…';

  @override
  String get dmVoiceStripStatusInCall => 'В звонке';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Голосовой звонок';

  @override
  String get dmVoiceCallBarConnecting => 'Подключение…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Прямой звонок';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Групповой звонок';

  @override
  String get dmVoiceCallBarIssueFallback => 'Проблема с голосом';

  @override
  String get dmVoiceFullscreenTitle => 'Голосовой';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Голос подключен';

  @override
  String get notificationsPageTitle => 'Уведомления';

  @override
  String get notificationsFilterUnreads => 'Непрочитанные';

  @override
  String get notificationsFilterMentions => 'Упоминания';

  @override
  String get notificationsBookmarksTooltip => 'Закладки';

  @override
  String get notificationsMentionFilterTooltip => 'Фильтровать упоминания';

  @override
  String get notificationsMentionFiltersTitle => 'Фильтры упоминаний';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Включить упоминания @everyone и @here';

  @override
  String get notificationsMentionIncludeRoles => 'Включить упоминания ролей';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Включить все упоминания сообщества';

  @override
  String get notificationsNoUnreadTitle => 'Нет непрочитанных сообщений';

  @override
  String get notificationsNoUnreadBody => 'Вы всё прочитали.';

  @override
  String get notificationsNoMentionsTitle => 'Нет недавних упоминаний';

  @override
  String get notificationsNoMentionsBody =>
      'Все упоминания вас будут отображаться здесь в течение 7 дней.';

  @override
  String get notificationsMentionsEndTitle => 'Вы достигли конца';

  @override
  String get notificationsMentionsEndBody =>
      'Вы просмотрели все свои недавние упоминания. Не волнуйтесь, скоро появятся новые.';

  @override
  String get notificationsJump => 'Перейти';

  @override
  String get notificationsRemoveMentionTooltip => 'Удалить упоминание';

  @override
  String get notificationsViewAllUnread => 'Показать все непрочитанные';

  @override
  String get notificationsMarkAsRead => 'Отметить как прочитанное';

  @override
  String get notificationsExpand => 'Развернуть';

  @override
  String get notificationsCollapse => 'Свернуть';

  @override
  String get notificationsMessageUnavailable =>
      'Это сообщение не удалось загрузить.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author упомянул(а) вас в $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ответил(а) вам в $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author упомянул(а) вас:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ответил(а) вам:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Ответить';

  @override
  String get notificationsRecentActivity => 'Недавняя активность';

  @override
  String get notificationsRemoveNotification => 'Удалить уведомление';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining символов осталось';
  }

  @override
  String get characterCounterTooLong => 'Сообщение слишком длинное';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Сообщение может содержать не более $maxLengthString символов. Сократите его, чтобы отправить.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining символов осталось. Получите $productName, чтобы писать до $premiumMaxLength символов.';
  }

  @override
  String get chatMessageFailedToSend => 'Не удалось отправить сообщение';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Не удалось отправить сообщение. Нажмите, чтобы выбрать действие.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Ваше сообщение не может быть доставлено. Обычно это происходит потому, что вы не состоите в одном сообществе с получателем или получатель принимает личные сообщения только от друзей. Возможно, вам также потребуется изменить собственные настройки конфиденциальности личных сообщений в разделе $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Ваше сообщение не удалось доставить. Чтобы отправлять личные сообщения, нужно подтвердить аккаунт.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Ваше сообщение не удалось доставить. Чтобы отправлять сообщения, вам нужно подтвердить аккаунт.';

  @override
  String get chatSendFailureContentBlocked =>
      'Ваше сообщение не было доставлено, так как оно было помечено нашей системой безопасности. Если вы считаете, что это ошибка, обратитесь в службу поддержки.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Ваше сообщение не было доставлено, так как оно было помечено нашей системой безопасности. Если вы считаете, что это ошибка, обратитесь к администраторам этого экземпляра.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Ваше сообщение не может быть доставлено, так как оно содержит неприемлемые эмодзи или стикеры, которые не разрешены в этом контексте.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Это сообщение видите только вы.';

  @override
  String get chatClientSystemDismiss => 'Закрыть';

  @override
  String get privacyDashboardCommunicationSection => 'Общение';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Конфиденциальность профиля';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Друзья и личные сообщения';

  @override
  String get privacyDashboardActivitySharingSection => 'Показ активности';

  @override
  String get privacyDashboardSensitiveContentSection => 'Деликатный контент';

  @override
  String get privacyDashboardDataExportSection => 'Экспорт данных';

  @override
  String get privacyDashboardDataDeletionSection => 'Удаление данных';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Кто может видеть ваш полный профиль';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Друзья и все сообщества';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Ваш полный профиль виден друзьям и всем участникам ваших сообществ';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Только друзья и небольшие сообщества';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Ваш полный профиль виден друзьям и участникам сообществ, в которых не более 200 человек';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Только друзья';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Ваш полный профиль виден только вашим друзьям';

  @override
  String get privacyDashboardFriendRequestsTitle =>
      'Запросы на добавление в друзья';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Все';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Друзья друзей';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Участники сообщества';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Личные сообщения';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Разрешить личные сообщения от участников сообщества';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Разрешить личные сообщения от ботов сообществ';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Входящие звонки';

  @override
  String get privacyDashboardAllowedCallers => 'Разрешенные звонки';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Блокировать все входящие звонки';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Разрешить звонки только друзьям (рекомендуется)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Разрешить друзьям и выбранным дополнительным группам';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Разрешить всем звонить вам, даже незнакомцам';

  @override
  String get privacyDashboardAdditionalGroups => 'Дополнительные группы';

  @override
  String get privacyDashboardRingBehavior => 'Поведение звонка';

  @override
  String get privacyDashboardSilentCalls => 'Тихие звонки от всех';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Кто может добавлять вас в групповые чаты';

  @override
  String get privacyDashboardAllowedInvites => 'Разрешенные приглашения';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Никто не сможет добавлять вас в групповые чаты без вашего разрешения';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Разрешить друзьям добавлять вас без запроса (рекомендуется)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Разрешить друзьям и дополнительным группам добавлять вас';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Разрешить всем добавлять вас в групповые чаты без подтверждения';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Голосовая активность в сети';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Делиться голосовой активностью с друзьями';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Делиться голосовой активностью со всеми друзьями?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Прекратить делиться голосовой активностью со всеми друзьями?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Вы собираетесь начать делиться своей голосовой активностью со всеми друзьями, включая тех, кто появится в будущем. Им будет отправлено уведомление, и это можно будет изменить только через 24 часа.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Вы собираетесь прекратить делиться своей голосовой активностью со всеми друзьями, включая тех, кто появится в будущем. Это отправит им всем уведомление, и изменить это снова можно будет только через 24 часа.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Да, поделиться со всеми друзьями';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Да, прекратить делиться';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Будет доступно через $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Настройки голосовой активности обновлены';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Не удалось обновить настройки голосовой активности';

  @override
  String get privacyDashboardDataExportDesc =>
      'Создайте загружаемый архив данных своего аккаунта, включая сообщения и URL-адреса вложений. Большинству пользователей нужно всё, но вы можете сузить область экспорта ниже.';

  @override
  String get privacyDashboardExportMyData => 'Экспорт моих данных';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Навсегда удалить отправленные вами сообщения в личных чатах, групповых чатах и сообществах. Процесс выполняется в фоновом режиме, и вы получите личное сообщение по его завершении.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Удалить мои сообщения';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Разрешить личные сообщения от участников сообщества?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Блокировать личные сообщения от участников сообщества?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Разрешить ботам отправлять вам личные сообщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Запретить ботам отправлять вам личные сообщения?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Вы также хотите разрешить личные сообщения от участников сообществ, в которых вы уже состоите?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Вы также хотите заблокировать личные сообщения от участников сообществ, в которых вы уже состоите?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Вы также хотите разрешить ботам из сообществ, в которых вы уже состоите, отправлять вам личные сообщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Вы также хотите заблокировать ботов из ваших текущих сообществ?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Вы также можете изменить эту настройку для каждого сообщества, нажав и удерживая название сообщества и выбрав «Настройки конфиденциальности».';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Разрешить для всех сообществ';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Заблокировать во всех сообществах';

  @override
  String get privacyDashboardDmConfirmSkip => 'Пропустить';

  @override
  String get privacyDashboardDataRequestGoBack => 'Назад';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Экспорт моих данных';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Удалить мои сообщения';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Мы обработаем запрос как можно скорее. Вы получите электронное письмо, когда ваш архив будет готов.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Мы обработаем это как можно скорее. Вы получите от нас личное сообщение, когда всё будет готово.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Что включить';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Всё';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Экспортировать все отправленные вами сообщения, а также все настройки аккаунта, участие в сообществах и метаданные.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Выборочно';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Выберите типы бесед, сообщества и временной интервал для включения в архив.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Выберите, что включить';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Выберите, какие типы бесед нужно удалить.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Только места, к которым у меня больше нет доступа';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Удалить сообщения только из сообществ и групповых чатов, которые вы покинули или из которых вас удалили.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Какие чаты';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Выберите типы бесед, которые вы хотите включить.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Открытые личные чаты';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Закрытые личные чаты';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Групповые чаты';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Сообщества';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Какие сообщества';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Фильтр сообществ';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Включить все, кроме выбранных';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Только выбранные';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Вы пока не состоите ни в одном сообществе.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Период времени';

  @override
  String get privacyDashboardDataRequestDateMode => 'Период времени';

  @override
  String get privacyDashboardDataRequestAllTime => 'За всё время';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Свой период';

  @override
  String get privacyDashboardDataRequestStartDate => 'Дата начала';

  @override
  String get privacyDashboardDataRequestEndDate => 'Дата окончания';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Оставьте одно из полей пустым, чтобы не ограничивать диапазон с этой стороны.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Выберите хотя бы один тип бесед для включения.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Дата начала должна быть раньше даты окончания.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Проверьте и подтвердите';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Мы создадим архив для скачивания со всеми сообщениями, которые вы когда-либо отправляли, и отправим вам электронное письмо, когда он будет готов. Срок действия ссылки для скачивания в этом письме истекает через 7 дней.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Мы создадим архив для скачивания, соответствующий указанным ниже фильтрам, и отправим вам электронное письмо, когда он будет готов. Срок действия ссылки для скачивания в этом письме истекает через 7 дней.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Безвозвратно удалить сообщения, соответствующие фильтрам ниже. Это действие нельзя отменить.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'После начала процесс нельзя будет отменить. Мы отправим вам личное сообщение, когда он завершится.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Запросить экспорт';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Удалить сообщения';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Область';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Беседы';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Сообщества';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Период времени';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Нет';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'С $start';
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
      other: '$count сообществ',
      one: '$count сообщества',
    );
    return 'Все, кроме $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщества',
      many: '$count сообществ',
      few: '$count сообщества',
      one: '$count сообщество',
    );
    return 'Только $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Открытые личные чаты';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Закрытые личные чаты';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Личные сообщения (открытые и закрытые)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Групповые чаты';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Сообщества';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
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
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунд',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Не удалось загрузить настройки конфиденциальности';

  @override
  String get privacyDashboardRetry => 'Повторить';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Не удалось сохранить настройки конфиденциального контента.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Не удалось выполнить запрос.';

  @override
  String get chatMessageDeleteFailed => 'Не удалось удалить сообщение';

  @override
  String get chatMessageAddReaction => 'Добавить реакцию';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Дважды нажмите на сообщение, чтобы';

  @override
  String get doubleTapEditHint =>
      'Дважды нажмите на свое сообщение, чтобы изменить его';

  @override
  String get doubleTapReactionEdit => 'Изменить';

  @override
  String get doubleTapReactionEditTitle => 'Изменить по умолчанию';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Выберите эмодзи для двойного касания';

  @override
  String get messagesMediaGesturesSectionTitle => 'Жесты';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Настройте двойное нажатие и смахивание по сообщениям.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Эмодзи реакции';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Используется, когда двойное нажатие добавляет реакцию.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Действие при двойном нажатии';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Добавить реакцию';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Добавляет ваш эмодзи для двойного нажатия в качестве реакции.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Изменить сообщение';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Открывает редактор для ваших сообщений. С другими сообщениями ничего не происходит.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Ничего';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Двойное нажатие отключено.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Смахивание справа налево';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Ответ смахиванием';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Смахните сообщение, чтобы ответить, или удерживайте свое сообщение, чтобы изменить его.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Показать сведения о канале';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Смахните сообщение или нажмите на заголовок канала, чтобы открыть сведения о канале на боковой панели.';

  @override
  String get chatMessageEdit => 'Изменить сообщение';

  @override
  String get chatMessageReply => 'Ответить';

  @override
  String get notificationReplyPlaceholder => 'Сообщение';

  @override
  String get notificationReplyFailed => 'Не удалось отправить ответ';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Сообщения';

  @override
  String get notificationChannelDirectMessages => 'Личные сообщения';

  @override
  String get notificationChannelForumPosts => 'Новые публикации на форуме';

  @override
  String get notificationChannelMessagesSilent => 'Сообщения без звука';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Личные сообщения без звука';

  @override
  String get notificationChannelDescription => 'Сообщения и оповещения';

  @override
  String get notificationNewMessageFallback => 'Новое сообщение';

  @override
  String get notificationLocalUserName => 'Я';

  @override
  String get notificationGroupDmTitle => 'Групповой чат';

  @override
  String get notificationUnknownSender => 'Неизвестно';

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
  String get chatMessageForward => 'Переслать';

  @override
  String get forwardMessageTitle => 'Переслать сообщение';

  @override
  String get forwardSearchHint => 'Поиск каналов или ЛС';

  @override
  String get forwardDirectMessagesSection => 'Личные сообщения';

  @override
  String get forwardCommentHint => 'Добавить комментарий (необязательно)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Отправить ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Каналы не найдены';

  @override
  String get forwardSuccessToast => 'Сообщение переслано';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Комментарии недоступны, так как в выбранном канале включен медленный режим.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Ожидание окончания медленного режима в одном или нескольких выбранных каналах.';

  @override
  String get slowmodeRateLimitedTitle => 'Медленный режим активен';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Медленный режим включен — подождите $duration, прежде чем отправить следующее сообщение.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Прямая загрузка отключена во время медленного режима.';

  @override
  String get shareMediaTitle => 'Поделиться';

  @override
  String get shareMediaMessageHint => 'Добавьте сообщение (необязательно)…';

  @override
  String get shareMediaSendButton => 'Отправить';

  @override
  String get shareMediaSuccessToast => 'Медиа отправлено';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Отправлено в $count чатов';
  }

  @override
  String get shareMediaFailedToast => 'Не удалось поделиться медиафайлом';

  @override
  String get forwardDestinationNoSendPermission =>
      'Вы не можете отправлять сообщения здесь';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Вы не можете вставлять ссылки здесь';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Вы не можете прикреплять файлы здесь';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Отправка сообщений в этом сообществе отключена';

  @override
  String get forwardDestinationTimedOut =>
      'Вы временно отключены в этом сообществе';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Медленный режим — подождите $remaining';
  }

  @override
  String get chatMessageCopyText => 'Скопировать сообщение';

  @override
  String get chatMessageCopyEmbedText => 'Скопировать текст вложения';

  @override
  String get chatMessageTranslate => 'Перевести';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Переведено с $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Посмотреть оригинал';

  @override
  String get chatMessageSeeTranslation => 'Посмотреть перевод';

  @override
  String get chatMessageTranslating => 'Перевод…';

  @override
  String get chatMessageTranslateFailed =>
      'Не удалось перевести это сообщение.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Перевод недоступен на этом устройстве.';

  @override
  String get chatMessageSpeak => 'Озвучить сообщение';

  @override
  String get chatMessageStopSpeaking => 'Остановить озвучивание';

  @override
  String get chatMessagePin => 'Закрепить сообщение';

  @override
  String get chatMessageUnpin => 'Открепить сообщение';

  @override
  String get chatMessageUnpinIt => 'Открепить';

  @override
  String get chatMessageBookmark => 'Добавить в закладки';

  @override
  String get chatMessageRemoveBookmark => 'Удалить из закладок';

  @override
  String get chatMessageMarkAsUnread => 'Отметить как непрочитанное';

  @override
  String get chatMessageCopyMessageLink => 'Скопировать ссылку на сообщение';

  @override
  String get chatMessageOpenLink => 'Открыть ссылку';

  @override
  String get chatMessageCopyLink => 'Скопировать ссылку';

  @override
  String get chatMessageCopyMessageId => 'Скопировать ID сообщения';

  @override
  String get chatMessageViewReactions => 'Посмотреть реакции';

  @override
  String get chatMessageRemoveAllReactions => 'Удалить все реакции';

  @override
  String get chatMessageDebug => 'Отладка сообщения';

  @override
  String get messageAlertNote => 'Примечание';

  @override
  String get messageAlertTip => 'Подсказка';

  @override
  String get messageAlertImportant => 'Важно';

  @override
  String get messageAlertWarning => 'Внимание';

  @override
  String get messageAlertCaution => 'Внимание';

  @override
  String get chatMessageDebugSheetTitle => 'Отладка сообщения';

  @override
  String get chatMessageDebugCopyJson => 'Копировать JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON сообщения скопирован в буфер обмена';

  @override
  String get chatReactionsSheetTitle => 'Реакции';

  @override
  String get chatReactionsSheetEmpty => 'Пока никто не отреагировал на это.';

  @override
  String get chatReactionAddFailed => 'Не удалось добавить реакцию';

  @override
  String get chatReactionRemoveFailed => 'Не удалось удалить реакцию';

  @override
  String get chatMessageReport => 'Пожаловаться на сообщение';

  @override
  String get reportFlowTitleMessage => 'Пожаловаться на сообщение';

  @override
  String get reportFlowTitleUserProfile => 'Пожаловаться на профиль';

  @override
  String get reportFlowTitleCommunity => 'Пожаловаться на сообщество';

  @override
  String get reportFlowSummaryTitle => 'Проверьте жалобу';

  @override
  String get reportFlowSummarySubtitle =>
      'Убедитесь, что всё выглядит правильно перед отправкой.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Жалуйтесь только на то, что, по вашему искреннему убеждению, нарушает правила. Злоупотребление жалобами противоречит нашим $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'правила сообщества';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Жалуйтесь только на то, что, по вашему искреннему убеждению, нарушает правила, и, пожалуйста, не отправляйте одну и ту же жалобу дважды.';

  @override
  String get reportFlowSelectedMessage => 'Сообщение, на которое вы жалуетесь';

  @override
  String get reportFlowSelectedPerson => 'Человек, на которого вы жалуетесь';

  @override
  String get reportFlowSelectedCommunity =>
      'Сообщество, на которое вы жалуетесь';

  @override
  String get reportFlowReportCategory => 'Ваши ответы';

  @override
  String get reportFlowSubmit => 'Отправить жалобу';

  @override
  String get reportFlowBack => 'Назад';

  @override
  String get reportFlowNext => 'Далее';

  @override
  String get reportFlowDone => 'Готово';

  @override
  String get reportFlowThankYouTitle => 'Жалоба отправлена';

  @override
  String get reportFlowThankYouNoReportTitle => 'Спасибо, что сообщили об этом';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Команда безопасности $productName рассмотрит вашу жалобу. Мы не раскроем, что она поступила от вас.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Администраторы этого экземпляра рассмотрят вашу жалобу. Мы не раскроем, что она поступила от вас.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Спасибо, что сообщили нам. Само по себе это не нарушает наших правил, поэтому мы не отправили жалобу. Если это направлено на кого-то или содержит оскорбления, пожалуйтесь снова и выберите «Оскорбительный или вредоносный контент».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Спасибо, что сообщили нам. Само по себе это не нарушает наших правил, поэтому мы не отправили жалобу.';

  @override
  String get reportFlowMoreYouCanDo => 'Ваши варианты';

  @override
  String reportFlowBlockName(String name) {
    return 'Заблокировать $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Скрывает сообщения пользователя и запрещает писать вам в личные сообщения';

  @override
  String get reportFlowBlockButton => 'Заблокировать';

  @override
  String get reportFlowBlockedButton => 'Заблокировано';

  @override
  String get reportFlowUrgentBanner =>
      'Если кто-то находится в непосредственной опасности, сначала свяжитесь с местными экстренными службами.';

  @override
  String get reportFlowLoadFailed => 'Не удалось загрузить форму жалобы.';

  @override
  String get reportFlowTryAgain => 'Повторить';

  @override
  String get reportFlowOutdated =>
      'Форма жалобы изменилась. Пожалуйста, начните заново.';

  @override
  String get reportFlowAlreadyReported =>
      'Вы уже пожаловались на это сообщение.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Вы уже пожаловались на этот профиль сегодня.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Вы уже пожаловались на это сообщество.';

  @override
  String get reportFlowRateLimited =>
      'Вы отправляете жалобы слишком часто. Попробуйте позже.';

  @override
  String get reportFlowSubmitFailed =>
      'Ваша жалоба не была отправлена. Повторите попытку.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Чтобы отправлять жалобы, подтвердите аккаунт и адрес электронной почты.';

  @override
  String get chatMessageSuppressEmbeds => 'Скрыть предпросмотр';

  @override
  String get chatMessageUnsuppressEmbeds => 'Показать предпросмотр';

  @override
  String get chatMessageDelete => 'Удалить сообщение';

  @override
  String get chatMessageDeleteConfirmTitle => 'Удалить сообщение';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Вы уверены, что хотите удалить это сообщение?';

  @override
  String get chatMessageDeleteAttachment => 'Удалить вложение';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Вы уверены, что хотите удалить это вложение?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Изменить альтернативный текст';

  @override
  String get chatMessageMore => 'Ещё';

  @override
  String get chatEditingMessage => 'Редактирование сообщения';

  @override
  String get chatReplyOriginalDeleted => 'Исходное сообщение удалено';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Не удалось загрузить исходное сообщение';

  @override
  String get chatReplyAttachedMedia => 'Сообщение содержит вложения';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заблокированных сообщений',
      one: '1 заблокированное сообщение',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потенциальных сообщений от спамеров',
      one: '1 потенциальное сообщение от спамера',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Ответ скрыт, так как автор исходного сообщения заблокирован.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Ответ скрыт, так как автор исходного сообщения помечен как спамер.';

  @override
  String get devMarkAsSpamLocally => 'Пометить как спам (только у меня)';

  @override
  String get devIgnoreSpamFlag => 'Игнорировать пометку спама';

  @override
  String get chatMessagesLoadError => 'Не удалось загрузить сообщения.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Не удалось загрузить сообщения';

  @override
  String get chatReplyMentionOverrideTitle => 'Изменить настройки упоминаний?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname предпочитает получать упоминания в ответах. Отправить без упоминания?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname предпочитает ответы без упоминания. Отправить с упоминанием?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Игнорировать настройку';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Нажмите, чтобы отключить упоминание пользователя, которому вы отвечаете.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Нажмите, чтобы включить упоминание пользователя, которому вы отвечаете.';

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
      'Упомянуть отвечающего пользователя';

  @override
  String get chatReplyMentionOn => 'ВКЛ';

  @override
  String get chatReplyMentionOff => 'ВЫКЛ';

  @override
  String chatReplyingTo(String authorName) {
    return 'Ответ пользователю $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Переслано из $source';
  }

  @override
  String get chatForwardedLabel => 'Переслано';

  @override
  String get chatForwardedFromLabel => 'Переслано из';

  @override
  String get chatReplyCancel => 'Отменить ответ';

  @override
  String get chatEditMessageHint => 'Изменить сообщение';

  @override
  String get chatEditNoChanges => 'Нет изменений для сохранения';

  @override
  String get chatEditFailed => 'Не удалось обновить сообщение';

  @override
  String get chatEditFailedEditAgain => 'Изменить снова';

  @override
  String get chatChannelNotReady =>
      'Этот канал еще не готов. Попробуйте через мгновение.';

  @override
  String get chatMessageEdited => '(изменено)';

  @override
  String get chatMessageSilent => 'Это было @silent сообщение.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Сегодня в $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Вчера в $time';
  }

  @override
  String get mediaViewerImagePreview => 'Предпросмотр изображения';

  @override
  String get mediaViewerClose => 'Закрыть просмотр медиа';

  @override
  String get mediaViewerOpenInBrowser => 'Открыть в браузере';

  @override
  String get mediaViewerOptions => 'Параметры медиа';

  @override
  String get mediaViewerCopyLink => 'Скопировать ссылку';

  @override
  String get mediaViewerForward => 'Переслать';

  @override
  String get mediaViewerZoomIn => 'Увеличить';

  @override
  String get mediaViewerZoomOut => 'Уменьшить';

  @override
  String get mediaViewerPreviousAttachment => 'Предыдущее вложение';

  @override
  String get mediaViewerNextAttachment => 'Следующее вложение';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Вложение $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Закрыть';

  @override
  String get videoPlayerPlay => 'Воспроизвести';

  @override
  String get videoPlayerPause => 'Пауза';

  @override
  String get videoPlayerVolume => 'Громкость';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Скорость воспроизведения ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Полноэкранный режим';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Показать/скрыть элементы управления видео';

  @override
  String get chatAttachmentVideoMute => 'Отключить звук видео';

  @override
  String get chatAttachmentVideoUnmute => 'Включить звук видео';

  @override
  String get chatAttachmentVideoPlay => 'Воспроизвести видео';

  @override
  String get chatAttachmentVideoPause => 'Приостановить видео';

  @override
  String get chatAttachmentVideoProgress => 'Прогресс видео';

  @override
  String get chatVideoPlaybackFailed => 'Не удалось воспроизвести это видео.';

  @override
  String get chatImageCouldNotLoad => 'Не удалось загрузить это изображение.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Уведомить пользователей с этой ролью, у которых есть разрешение на просмотр этого канала.';

  @override
  String get composerAutocompleteSuggestions => 'Предложения';

  @override
  String get composerAutocompleteCommandsHeading => 'Команды';

  @override
  String get composerAutocompleteChoicesHeading => 'Варианты';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Необязательные аргументы';

  @override
  String get composerAutocompleteStickersHeading => 'Стикеры';

  @override
  String get composerAutocompleteEmojisHeading => 'Эмодзи';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-файлы';

  @override
  String get composerAutocompleteNoGifs => 'GIF не найдены';

  @override
  String get composerCommandShrugDescription =>
      'Добавляет ¯\\_(ツ)_/¯ к вашему сообщению.';

  @override
  String get composerCommandTableflipDescription =>
      'Добавляет (╯°□°)╯︵ ┻━┻ к вашему сообщению.';

  @override
  String get composerCommandUnflipDescription =>
      'Добавляет ┬─┬ ノ( ゜-゜ノ) к вашему сообщению.';

  @override
  String get composerCommandMeDescription =>
      'Отправить сообщение-действие (выделяется курсивом).';

  @override
  String get composerCommandSpoilerDescription =>
      'Отправить сообщение со спойлером (скрывает текст под спойлером).';

  @override
  String get composerCommandTtsDescription =>
      'Отправить сообщение с преобразованием текста в речь.';

  @override
  String get composerCommandNickDescription =>
      'Изменить свой никнейм в этом сообществе.';

  @override
  String get composerCommandKickDescription =>
      'Исключить участника из сообщества.';

  @override
  String get composerCommandBanDescription =>
      'Забанить участника в этом сообществе.';

  @override
  String get composerCommandMsgDescription =>
      'Отправить личное сообщение пользователю.';

  @override
  String get composerCommandSavedDescription =>
      'Отправить сохраненный медиафайл.';

  @override
  String get composerCommandStickerDescription => 'Отправить стикер.';

  @override
  String get composerCommandGifDescription => 'Найти и отправить GIF.';

  @override
  String get composerCommandMemberOption =>
      'Участник, к которому применить действие.';

  @override
  String get composerCommandReasonOption => 'Причина (необязательно).';

  @override
  String get composerCommandMessageOption => 'Сообщение для отправки.';

  @override
  String get composerCommandQueryOption => 'Что искать.';

  @override
  String get composerCommandNicknameOption =>
      'Новый никнейм. Оставьте поле пустым, чтобы сбросить его.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Какую часть недавней истории сообщений участника удалить.';

  @override
  String get composerCommandDeleteMessagesNone => 'Не удалять';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Предыдущие $count дней';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'За последние 24 часа';

  @override
  String get composerCommandOptionRequired =>
      'Этот параметр обязателен. Укажите значение.';

  @override
  String get composerCommandClear => 'Очистить команду';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Вы изменили свой никнейм в этом сообществе с **$previousNickname** на **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Неизвестный пользователь';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Не удалось отправить сообщение **$username**. Возможно, у него отключены личные сообщения или вы заблокированы.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count ещё';
  }

  @override
  String get addGuildModalTitle => 'Добавить сообщество';

  @override
  String get addGuildModalLandingDescription =>
      'Создайте новое сообщество или присоединитесь к существующему.';

  @override
  String get addGuildCreateCommunity => 'Создать сообщество';

  @override
  String get addGuildJoinCommunity => 'Присоединиться к сообществу';

  @override
  String get addGuildImportDiscordTemplate => 'Импортировать шаблон Discord';

  @override
  String get addGuildJoinTitle => 'Присоединиться к сообществу';

  @override
  String get addGuildJoinDescription =>
      'Введите ссылку-приглашение, чтобы присоединиться к сообществу.';

  @override
  String get addGuildInviteLinkLabel => 'Ссылка-приглашение';

  @override
  String get addGuildJoinSubmit => 'Присоединиться к сообществу';

  @override
  String get addGuildInviteInvalid =>
      'Это приглашение недействительно или срок его действия истек.';

  @override
  String get addGuildCreateTitle => 'Создать сообщество';

  @override
  String get addGuildCreateDescription =>
      'Создайте сообщество для общения с друзьями.';

  @override
  String get addGuildCreateNameLabel => 'Название сообщества';

  @override
  String get addGuildCreateSubmit => 'Создать сообщество';

  @override
  String get addGuildCreateFailed =>
      'Не удалось создать сообщество. Попробуйте ещё раз.';

  @override
  String get addGuildCreateClaimTitle => 'Подтвердите аккаунт';

  @override
  String get addGuildCreateClaimDescription =>
      'Чтобы создать сообщество, нужно сначала подтвердить аккаунт.';

  @override
  String get addGuildCreateVerifyTitle => 'Подтвердите почту';

  @override
  String get addGuildCreateVerifyDescription =>
      'Чтобы создать сообщество, подтвердите адрес электронной почты.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'При создании нового сообщества нельзя использовать анимированные значки. Используйте статичное изображение.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Создавая сообщество, вы соглашаетесь соблюдать и поддерживать ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Правила сообщества $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'На этом сервере может быть только одно сообщество, поэтому дополнительные сообщества создать нельзя.';

  @override
  String get addGuildCreateChangeIcon => 'Изменить значок';

  @override
  String get addGuildCreateIconLabel => 'Значок сообщества';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Макс. 10 МБ. Рекомендуется: 512×512 пикс.';

  @override
  String get addGuildImportDescription =>
      'Вставьте URL-адрес шаблона Discord, чтобы импортировать его структуру в новое сообщество.';

  @override
  String get addGuildImportUrlLabel => 'URL шаблона';

  @override
  String get addGuildImportUrlInvalid =>
      'Введите действительный URL-адрес или код шаблона Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Не удалось получить шаблон сообщества. Шаблон может не существовать или внешний сервис недоступен.';

  @override
  String get addGuildImportInvalidResponse =>
      'Это не похоже на допустимый ответ шаблона.';

  @override
  String get addGuildImportTemplateLabel => 'Шаблон';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount текстовых, $voiceChannelCount голосовых, $categoryCount категорий, $roleCount ролей';
  }

  @override
  String get addGuildImportRemoveIcon => 'Удалить значок';

  @override
  String get addGuildImportTemplateInvalid =>
      'Данные шаблона сообщества недействительны или повреждены.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'Удалить все реакции';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Вы уверены, что хотите удалить все реакции из этого сообщения?';

  @override
  String get chatMessagePinConfirm => 'Закрепить';

  @override
  String get chatMessagePinConfirmDescription =>
      'Закрепить это сообщение в канале, чтобы его видели все.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Открепить сообщение';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Отправить это закрепление в прошлое?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username закрепил $messageLink в этом канале. См. $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'сообщение';

  @override
  String get systemPinMessageAllPinsLink => 'все закрепленные сообщения';

  @override
  String get channelPinsEmptyTitle => 'Нет закрепленных сообщений';

  @override
  String get channelPinsEmptyDescription =>
      'Закрепленные сообщения отображаются здесь.';

  @override
  String get channelDetailsFallbackTitle => 'Подробности';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Групповой чат · $count участника';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Закрыть беседу с $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Уйти из $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Настройки канала';

  @override
  String get channelDetailsGroupSettingsTitle => 'Настройки группы';

  @override
  String get channelDetailsDmSettingsTitle => 'Настройки личных сообщений';

  @override
  String get channelDetailsInvitePeople => 'Пригласить участников';

  @override
  String get channelDetailsCopyLink => 'Скопировать ссылку';

  @override
  String get channelMenuCopyChannelLink => 'Скопировать ссылку на канал';

  @override
  String get channelMenuCopyRedirectLink =>
      'Копировать ссылку для переадресации';

  @override
  String get channelDetailsAddFriendsToGroup => 'Добавить друзей в группу';

  @override
  String get channelDetailsGroupInvites => 'Приглашения в группу';

  @override
  String get channelDetailsEditChannel => 'Изменить канал';

  @override
  String get channelDetailsDeleteChannel => 'Удалить канал';

  @override
  String get channelSettingsEditCategory => 'Изменить категорию';

  @override
  String get channelSettingsTabOverview => 'Обзор';

  @override
  String get channelSettingsTabPermissions => 'Разрешения';

  @override
  String get channelSettingsTabInvites => 'Приглашения';

  @override
  String get channelSettingsTabWebhooks => 'Вебхуки';

  @override
  String get channelSettingsDeleteChannel => 'Удалить канал';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Вы уверены, что хотите удалить $channelName? Это действие нельзя будет отменить.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Вы уверены, что хотите удалить $categoryName? Это действие нельзя будет отменить.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Удалить категорию';

  @override
  String get channelSettingsChannelUpdated => 'Канал обновлен';

  @override
  String get channelSettingsChannelName => 'Название канала';

  @override
  String get channelSettingsCategoryName => 'Название категории';

  @override
  String get channelSettingsMyCategory => 'Моя категория';

  @override
  String get categoryExpandCategory => 'Развернуть категорию';

  @override
  String get categoryCollapseCategory => 'Свернуть категорию';

  @override
  String get categoryExpandAllCategories => 'Развернуть все категории';

  @override
  String get categoryCollapseAllCategories => 'Свернуть все категории';

  @override
  String get categoryMuteCategory => 'Отключить уведомления категории';

  @override
  String get categoryUnmuteCategory => 'Включить уведомления категории';

  @override
  String get categoryCopyCategoryId => 'Скопировать ID категории';

  @override
  String get categoryIdCopied => 'ID категории скопирован';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Общие';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Тема';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Добавьте тему для этого канала';

  @override
  String get channelSettingsInsertEmoji => 'Вставить эмодзи';

  @override
  String get channelSettingsTopicTooLongTitle => 'Тема канала слишком длинная.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Сократите тему и попробуйте снова.';

  @override
  String get channelSettingsSlowmode => 'Медленный режим';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Интервал между сообщениями. Пользователь с правами \"$bypassSlowmodePermissionLabel\" может его обойти.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Выкл';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds секунд';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes мин';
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
  String get channelSettingsVoiceQuality => 'Качество голоса';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Более высокий битрейт = лучшее качество и большее использование трафика.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits Кбит/с';
  }

  @override
  String get channelSettingsParticipantLimit => 'Лимит участников';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Максимальное количество участников, которые могут присоединиться одновременно. 0 означает без ограничений.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      one: '1 участник',
      zero: '∞ Без ограничений',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Лимит подключений';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Максимальное количество активных подключений, которое один участник может поддерживать в этом канале.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подключений',
      one: '1 подключение',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Регион для голосовых чатов';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Выберите голосовой регион для этого канала. Автоматический режим использует ближайший регион.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Автоматически';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Не удалось загрузить голосовые регионы';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Повторите попытку позже.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Переопределить настройку уровня $scopeLevel для этого канала. Контент для взрослых будет отображаться за экраном перед входом.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Наследовать';

  @override
  String get channelSettingsMatureContentOn => 'Вкл';

  @override
  String get channelSettingsMatureContentOff => 'Выкл';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Помечает этот канал как содержащий материалы для взрослых.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Оставить этот канал открытым для материалов для взрослых.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Унаследовано от $inheritedSourceLabel: включено';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Наследуется от $inheritedSourceLabel: выкл.';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Категория';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Сообщество';

  @override
  String get channelSettingsContentWarningToggle =>
      'Показывать предупреждение о контенте в этом канале';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Включает запрос согласия перед входом в этот канал.';

  @override
  String get channelSettingsContentWarningText =>
      'Пользовательский текст предупреждения';

  @override
  String get channelSettingsContentWarningDefault =>
      'Содержит деликатный контент.';

  @override
  String get channelSettingsUnknownRole => 'Неизвестная роль';

  @override
  String get channelSettingsUnknownUser => 'Неизвестный пользователь';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Переопределения доступа';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Изменить доступ для $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Назад к переопределениям';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Настроить базовый доступ для этого канала';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Настроить переопределения для этой роли';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Настроить переопределения для этого участника';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Поиск разрешений…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Доступ к каналу обновлён';

  @override
  String get channelSettingsPermissionsTitle => 'Управление доступом';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Этот канал синхронизирован с родительской категорией ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Этот канал не синхронизирован с родительской категорией ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Синхронизировать с категорией';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Канал синхронизирован с родительской категорией';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Добавить переопределение';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Поиск ролей или участников…';

  @override
  String get channelSettingsDeleteInvite => 'Удалить приглашение';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Удалить это приглашение? Это действие нельзя отменить.';

  @override
  String get channelSettingsCopyInviteCode => 'Скопировать код приглашения';

  @override
  String get channelSettingsCopyInviteUrl => 'Скопировать ссылку-приглашение';

  @override
  String get channelSettingsWebhookCreated => 'Вебхук создан';

  @override
  String get channelSettingsWebhookCreateFailed => 'Не удалось создать вебхук';

  @override
  String get channelSettingsCreateWebhook => 'Создать вебхук';

  @override
  String get channelSettingsInvitesDescription =>
      'Управляйте ссылками-приглашениями для этого канала.';

  @override
  String get channelSettingsInvitesCreate => 'Создать приглашение';

  @override
  String get channelSettingsInvitesEmpty => 'Нет ссылок-приглашений';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'В этом канале пока нет ссылок-приглашений. Создайте ссылку, чтобы пригласить людей в этот канал.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Произошла ошибка при загрузке ссылок-приглашений для этого канала. Повторите попытку.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Управляйте входящими вебхуками, которые могут публиковать сообщения в этот канал.';

  @override
  String get channelSettingsWebhooksEmpty => 'Вебхуков нет';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Для этого канала не настроены вебхуки. Создайте вебхук, чтобы внешние приложения могли публиковать сообщения.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Этот канал не поддерживает вебхуки.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Чтобы просматривать и редактировать веб-хуки для этого канала, вам нужно разрешение \"$permission\".';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Не удалось загрузить вебхуки';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Произошла ошибка при загрузке вебхуков для этого канала. Повторите попытку.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Создано $creator $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Аватар';

  @override
  String get channelSettingsWebhooksUploadImage => 'Загрузить изображение';

  @override
  String get channelSettingsWebhooksRemove => 'Удалить';

  @override
  String get channelSettingsWebhooksName => 'Название';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Название вебхука';

  @override
  String get channelSettingsWebhooksChannel => 'Канал';

  @override
  String get channelSettingsWebhooksUrl => 'URL вебхука';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Скопировать URL вебхука';

  @override
  String get channelSettingsWebhooksDelete => 'Удалить вебхук';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Не удалось удалить этот вебхук';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Удалить этот вебхук? Отменить действие нельзя.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Повторите попытку позже.';

  @override
  String get channelMenuOpenChat => 'Открыть чат';

  @override
  String get channelMenuDuplicateChannel => 'Дублировать канал';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Новый канал получит те же разрешения, что и $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Новый голосовой канал получит те же разрешения, лимит пользователей и битрейт, что и $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Переместить в категорию';

  @override
  String get channelMenuNoCategory => 'Без категории';

  @override
  String get channelMoveCategoryFullTitle => 'Категория заполнена';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'В этой категории уже максимальное количество каналов: $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Сбросить статус согласия на просмотр контента для взрослых';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Удалить ваши сообщения в этом канале?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Это навсегда удалит все сообщения, которые вы когда-либо отправляли в этом канале. Это действие невозможно отменить.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Удалить мои сообщения';

  @override
  String get channelMenuDeletedYourMessages => 'Ваши сообщения удалены';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Не удалось удалить ваши сообщения';

  @override
  String get channelDetailsSystemMessage => 'Системное сообщение';

  @override
  String get channelDetailsTextChannel => 'Текстовый канал';

  @override
  String get channelDetailsVoiceChannel => 'Голосовой канал';

  @override
  String get channelDetailsCategory => 'Категория';

  @override
  String get channelDetailsLinkChannel => 'Привязать канал';

  @override
  String get channelDetailsGenericChannel => 'Канал';

  @override
  String get channelDetailsMutedConversation => 'Беседа заглушена';

  @override
  String get channelDetailsUnmutedConversation => 'Беседа снова включена';

  @override
  String get channelDetailsMutedChannel => 'Канал заглушен';

  @override
  String get channelDetailsUnmutedChannel => 'Канал снова доступен';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Настройки уведомлений обновлены';

  @override
  String get channelDetailsTabMembers => 'Участники';

  @override
  String get channelDetailsTabPins => 'Закрепленные';

  @override
  String get channelDetailsActionMute => 'Выключить уведомления';

  @override
  String get channelDetailsActionUnmute => 'Включить уведомления';

  @override
  String get channelDetailsActionSearch => 'Поиск';

  @override
  String get channelDetailsActionMore => 'Ещё';

  @override
  String get channelDetailsMembersEmptyTitle => 'Нет участников';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Участники появятся здесь после загрузки данных сообщества.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Вы не можете просматривать участников';

  @override
  String get memberListPermissionDeniedBody =>
      'Вы не можете просматривать участников этого канала в этом сообществе';

  @override
  String get memberListUnavailableTitle => 'Список участников недоступен';

  @override
  String get memberListUnavailableBody =>
      'Списки участников временно недоступны в этом сообществе';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Не удалось загрузить закреплённые сообщения';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Участники с разрешением «Закреплять сообщения» могут закреплять сообщения, чтобы их видели все.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Вы можете закреплять сообщения в этом чате, чтобы их видели все.';

  @override
  String get channelDetailsPinsEndReached => 'Вы достигли конца';

  @override
  String get channelHeaderPinnedMessages => 'Закрепленные сообщения';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Непрочитанные закрепленные сообщения';

  @override
  String get channelHeaderMemberList => 'Список участников';

  @override
  String get channelHeaderInbox => 'Входящие';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Настройки уведомлений, отключено';

  @override
  String get channelHeaderOpenDetails => 'Открыть сведения о канале';

  @override
  String get channelDetailsSearchTitle => 'Поиск';

  @override
  String get channelDetailsSearchHint => 'Искать сообщения';

  @override
  String get channelDetailsSearchFilterFrom => 'От кого';

  @override
  String get channelDetailsSearchFilterHas => 'Содержит';

  @override
  String get channelDetailsSearchFilterIn => 'В канале';

  @override
  String get channelDetailsSearchFilterMentions => 'Упоминания';

  @override
  String get channelDetailsSearchFilterMore => 'Ещё';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Активна';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count канала';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count пользователя';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Пользователь';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Бот';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Вебхук';

  @override
  String get channelDetailsSearchFilterByChannel => 'Фильтр по каналу';

  @override
  String get channelDetailsSearchChannelsHint => 'Поиск каналов';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Каналы не найдены';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Закрепленные';

  @override
  String get channelDetailsSearchPinnedTrue => 'Только закреплённые';

  @override
  String get channelDetailsSearchPinnedFalse => 'Исключить закрепленные';

  @override
  String get channelDetailsSearchClearFilter => 'Очистить';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Тип автора';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Дата';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Режим даты';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Выберите дату';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Ссылка на хост';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Имя файла содержит';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Расширение файла';

  @override
  String get channelDetailsSearchContentPoll => 'Опрос';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Сообщения с опросом';

  @override
  String get channelDetailsSearchContentForward => 'Переслать';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Пересланные сообщения';

  @override
  String get channelDetailsSearchFilterSort => 'Сортировка';

  @override
  String get channelHeaderSearchFiltersTitle => 'Фильтры поиска';

  @override
  String get channelHeaderSearchRecentTitle => 'Недавние запросы';

  @override
  String get channelHeaderSearchUsersTitle => 'Пользователи';

  @override
  String get channelHeaderSearchChannelsTitle => 'Каналы';

  @override
  String get channelHeaderSearchValuesTitle => 'Значения';

  @override
  String get channelHeaderSearchDatesTitle => 'Даты';

  @override
  String get channelHeaderSearchDefaultBadge => 'По умолчанию';

  @override
  String get channelHeaderSearchClearHistory => 'Очистить';

  @override
  String get channelSearchRemoveRecent => 'Удалить из недавних поисков';

  @override
  String get channelSearchFiltersButton => 'Фильтры';

  @override
  String get channelSearchFilterMenuTitle => 'Фильтр результатов';

  @override
  String get channelSearchFilterFromLabel => 'От определенного человека';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Упоминает определенного человека';

  @override
  String get channelSearchFilterHasLabel =>
      'Содержит ссылку, файл или встраивание';

  @override
  String get channelSearchFilterInLabel => 'В определенном канале';

  @override
  String get channelSearchFilterDuringLabel => 'Отправлено в определенный день';

  @override
  String get channelSearchFilterBeforeLabel => 'Отправлено до даты';

  @override
  String get channelSearchFilterAfterLabel => 'Отправлено после даты';

  @override
  String get channelSearchFilterPinnedLabel => 'Закреплено или нет';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'По типу автора';

  @override
  String get channelSearchDateToday => 'Сегодня';

  @override
  String get channelSearchDateYesterday => 'Вчера';

  @override
  String get channelSearchTabMessages => 'Сообщения';

  @override
  String get channelSearchTabImages => 'Изображения';

  @override
  String get channelSearchTabPins => 'Закрепленные';

  @override
  String get channelSearchTabLinks => 'Ссылки';

  @override
  String get channelSearchTabFiles => 'Файлы';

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
  String get channelHeaderSearchFilterDescFrom => 'пользователь';

  @override
  String get channelHeaderSearchFilterDescMentions => 'пользователь';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'ссылка, встраивание, изображение, видео, звук, файл, стикер, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescOn => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescDuring => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescAfter => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescIn => 'канал';

  @override
  String get channelHeaderSearchFilterDescPinned => 'да или нет';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'пользователь, бот или вебхук';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'имя узла, например example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'часть имени файла вложения';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'расширение файла, например png';

  @override
  String get channelHeaderSearchFilterDescSort => 'по дате или релевантности';

  @override
  String get channelHeaderSearchFilterDescOrder =>
      'по возрастанию или по убыванию';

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
      other: '$countString результата',
      one: '1 результат',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Фильтр по пользователю';

  @override
  String get channelDetailsSearchFilterByContent => 'Фильтр по контенту';

  @override
  String get channelDetailsSearchSortBy => 'Сортировка результатов';

  @override
  String get channelDetailsSearchIn => 'Искать в';

  @override
  String get channelDetailsSearchEmptyTitle => 'Поиск по этому чату';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Введите текст, автора или фильтр контента, чтобы найти сообщения.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Сообщения индексируются';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Попробуйте снова чуть позже, когда поиск закончит индексацию этой области.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Нет результатов';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Попробуйте другие поисковые запросы или фильтры.';

  @override
  String get channelDetailsMembersOnline => 'В сети';

  @override
  String get channelDetailsMembersOffline => 'Не в сети';

  @override
  String get channelDetailsMemberYou => 'Вы';

  @override
  String get channelDetailsSearchUsersHint => 'Поиск пользователей';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Введите имя для поиска участников';

  @override
  String get channelDetailsSearchUsersEmpty => 'Пользователи не найдены';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Нет доступных пользователей';

  @override
  String get channelDetailsDone => 'Готово';

  @override
  String get channelDetailsHasFilterPrompt => 'Показать сообщения, содержащие:';

  @override
  String get channelDetailsRetry => 'Повторить';

  @override
  String get channelDetailsPinnedMessageTitle => 'Закрепленное сообщение';

  @override
  String get channelDetailsSearchResultTitle => 'Результат поиска';

  @override
  String get channelDetailsJumpToMessage => 'Перейти к сообщению';

  @override
  String get channelDetailsUnpinMessage => 'Открепить сообщение';

  @override
  String get channelDetailsCopyMessageLink => 'Скопировать ссылку на сообщение';

  @override
  String get channelDetailsCopyMessageId => 'Скопировать ID сообщения';

  @override
  String get channelDetailsMessageUnpinned => 'Сообщение откреплено';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Текущее сообщество';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Текущий личный чат';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Все сообщества';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Только личные чаты';

  @override
  String get channelDetailsSearchScopeAllDms => 'Все личные чаты';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Только открытые личные чаты';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Открытые личные чаты';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Все личные чаты + сообщества';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Открытые личные чаты + сообщества';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Искать только в текущем сообществе';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Искать только в текущем личном чате';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Во всех сообществах, в которых вы состоите';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Только во всех личных чатах, в которых вы когда-либо участвовали';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Во всех личных чатах, в которых вы когда-либо участвовали';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Во всех открытых личных сообщениях';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Во всех открытых личных сообщениях';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Во всех личных сообщениях и сообществах, в которых вы когда-либо участвовали';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Во всех открытых личных сообщениях и сообществах, в которых вы состоите';

  @override
  String get channelDetailsSearchSortNewest => 'Сначала новые';

  @override
  String get channelDetailsSearchSortOldest => 'Сначала старые';

  @override
  String get channelDetailsSearchSortRelevance => 'Самые релевантные';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Сначала показывать самые новые сообщения';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Сначала показывать самые старые сообщения';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Сначала показывать самые релевантные сообщения';

  @override
  String get channelDetailsSearchContentImage => 'Загрузка изображения';

  @override
  String get channelDetailsSearchContentVideo => 'Загрузка видео';

  @override
  String get channelDetailsSearchContentAudio => 'Загрузка аудио';

  @override
  String get channelDetailsSearchContentFile => 'Загрузка файла';

  @override
  String get channelDetailsSearchContentLink => 'Ссылка';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Предпросмотр ссылки или встраивание';

  @override
  String get channelDetailsSearchContentSticker => 'Стикер';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Только загруженные изображения';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Только загруженные видео';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Только загруженные аудиофайлы';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Любое загруженное вложение';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL в тексте сообщения';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Предпросмотры ссылок и расширенные встраиваемые элементы, а не загруженные файлы';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Стикер прикреплен к сообщению';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count типа';
  }

  @override
  String get personalNotesTitle => 'Личные заметки';

  @override
  String get personalNotesSubtitle =>
      'Ваше личное пространство для мыслей и напоминаний';

  @override
  String groupDmWelcome(String displayName) {
    return 'Добро пожаловать в $displayName. Добавляйте друзей, чтобы начать общение.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Изменить группу';

  @override
  String get groupDmWelcomeAddFriends => 'Добавить друзей в группу';

  @override
  String get dmGroupInvites => 'Приглашения';

  @override
  String get groupDmEditTitle => 'Изменить группу';

  @override
  String get groupDmGroupName => 'Название группы';

  @override
  String get groupDmMyGroup => 'Моя группа';

  @override
  String get groupDmGroupNameMaxLength =>
      'Название группы не может превышать 100 символов';

  @override
  String get groupDmGroupIcon => 'Значок группы';

  @override
  String get groupDmUploadIcon => 'Загрузить значок';

  @override
  String get groupDmChangeIcon => 'Изменить значок';

  @override
  String get groupDmRemoveIcon => 'Удалить значок';

  @override
  String get groupDmUpdated => 'Группа обновлена';

  @override
  String get groupDmUpdateFailed =>
      'Не удалось обновить группу. Попробуйте снова.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Анимированные значки не поддерживаются. Используйте статичное изображение.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Анимированные значки не поддерживаются';

  @override
  String get groupDmIconFileTooLargeTitle => 'Файл значка слишком большой';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Файл значка слишком большой. Выберите файл размером меньше $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Неподдерживаемый формат значка';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Неподдерживаемый тип файла.';

  @override
  String get groupDmInvalidImage => 'Недопустимое изображение';

  @override
  String get groupDmInvalidImageBody =>
      'Это изображение не подходит. Попробуйте другое.';

  @override
  String get groupDmAddFriends => 'Добавить';

  @override
  String get groupDmOrSendInvite => 'или отправьте приглашение другу:';

  @override
  String get groupDmGenerateInviteLink => 'Сгенерировать ссылку-приглашение';

  @override
  String get groupDmCreateInvite => 'Создать';

  @override
  String get groupDmInviteExpires24Hours =>
      'Срок действия приглашения истекает через 24 часа';

  @override
  String get groupDmAddFriendFailed =>
      'Не удалось добавить этого друга в группу. Повторите попытку.';

  @override
  String get groupDmGroupFull =>
      'Эта группа заполнена. Удалите кого-нибудь, прежде чем добавлять новых участников.';

  @override
  String get groupDmRateLimited =>
      'Вы слишком торопитесь. Подождите немного и попробуйте снова.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Не удалось создать ссылку-приглашение. Повторите попытку.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Не удалось создать ссылку-приглашение. Попробуйте ещё раз.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'У вас нет разрешения на создание приглашения в этом канале.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Этот канал достиг лимита приглашений.';

  @override
  String get groupDmCopyInviteFailed =>
      'Не удалось скопировать ссылку-приглашение';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Управлять приглашениями может только владелец группы.';

  @override
  String get groupDmNoInvitesCreated => 'Приглашения не созданы';

  @override
  String get groupDmLoadingInvites => 'Загрузка приглашений...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Не удалось загрузить приглашения. Повторите попытку.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Отозвать это приглашение? Действие необратимо.';

  @override
  String get groupDmInviteRevoked => 'Приглашение отозвано';

  @override
  String get groupDmRemoveFromGroup => 'Удалить из группы';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Удалить $userName из группы?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Удалить';

  @override
  String get groupDmRemovedFromGroup => 'Участник удалён из группы';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName всё ещё в группе. Попробуйте ещё раз чуть позже.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Создано $name. Истекает через $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Это начало $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Напишите себе';

  @override
  String channelComposerHint(String channelName) {
    return 'Написать в #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Написать @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Написать в $groupName';
  }

  @override
  String get groupDmComposerHint => 'Группа сообщений';

  @override
  String get composerHint => 'Сообщение';

  @override
  String get composerOpenExpressionPicker => 'Открыть выбор эмодзи';

  @override
  String get composerShowKeyboard => 'Показать клавиатуру';

  @override
  String get composerCloseAttachmentPanel => 'Закрыть выбор вложений';

  @override
  String get composerSendMessage => 'Отправить сообщение';

  @override
  String get chatAttachmentPanelPhotos => 'Фотографии';

  @override
  String get chatAttachmentPanelFiles => 'Файлы';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Требуется доступ к фотогалерее';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Разрешите доступ к фотогалерее, чтобы просматривать и прикреплять недавние фото и видео.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Открыть настройки';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Здесь показаны только фото и видео, к которым вы разрешили доступ.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Управление';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', отправка';

  @override
  String get messageAccessibilityFailedSuffix => ', не удалось отправить';

  @override
  String get messageAccessibilityAttachmentSummary => 'вложение';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count вложения';
  }

  @override
  String get messageAccessibilityImageSummary => 'изображение';

  @override
  String get messageAccessibilityVideoSummary => 'видео';

  @override
  String get messageAccessibilityAudioSummary => 'аудиофайл';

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
      'вложение со спойлером';

  @override
  String get messageAccessibilityEmbedSummary => 'вложение';

  @override
  String get messageAccessibilityEmptySummary => 'сообщение';

  @override
  String get personalNotesPrivateSpace => 'Ваше личное пространство';

  @override
  String get purgePersonalNotes => 'Удалить личные заметки';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Это навсегда удалит каждое сообщение и вложение в ваших личных заметках. Это действие нельзя отменить.';

  @override
  String get purgePersonalNotesConfirmButton => 'Очистить';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Очищено $count сообщений из личных заметок';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Личные заметки уже пусты';

  @override
  String get purgePersonalNotesFailed => 'Не удалось очистить личные заметки';

  @override
  String get userSettingsGroupYourAccount => 'Ваша учетная запись';

  @override
  String get userSettingsGroupBilling => 'Оплата';

  @override
  String get userSettingsGroupApplication => 'Приложение';

  @override
  String get userSettingsGroupDeveloper => 'Разработчик';

  @override
  String get userSettingsGroupStaffOnly => 'Только для сотрудников';

  @override
  String get userSettingsSearchPlaceholder => 'Поиск настроек…';

  @override
  String get userSettingsSearchClear => 'Очистить поиск';

  @override
  String get userSettingsSearchNoResults => 'Настройки не найдены';

  @override
  String get userSettingsCopyLinkToSection => 'Скопировать ссылку на раздел';

  @override
  String get userSettingsCopyLinkToPage => 'Скопировать ссылку на страницу';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Страница $productName';
  }

  @override
  String get userSettingsNavProfile => 'Профиль';

  @override
  String get userSettingsNavSecurityLogin => 'Безопасность и вход';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Подарки';

  @override
  String get giftSettingsClaimAccountTitle => 'Подтвердите аккаунт';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Заберите свою учетную запись, чтобы активировать или управлять подарочными кодами Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Активировать подарок';

  @override
  String get giftSettingsRedeemDescription =>
      'Введите подарочный код, чтобы получить Plutonium для своей учетной записи.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Введите подарочный код…';

  @override
  String get giftSettingsRedeemButton => 'Активировать';

  @override
  String get giftSettingsRedeemSuccess =>
      'Подарок успешно активирован. Наслаждайтесь вашим Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Купленные подарки';

  @override
  String get giftSettingsPurchasedDescription =>
      'Управляйте кодами подаренного Plutonium, которые вы приобрели. Поделитесь ссылкой на подарок с кем-то особенным или активируйте его для себя!';

  @override
  String get giftSettingsEmptyTitle => 'Подарков пока нет';

  @override
  String get giftSettingsEmptyDescription =>
      'Купите подарок Plutonium во вкладке Plutonium, чтобы поделиться с друзьями.';

  @override
  String get giftSettingsGoToPlutonium => 'Перейти в Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Не удалось загрузить инвентарь подарков';

  @override
  String get giftSettingsLoadFailedDescription => 'Повторите попытку позже.';

  @override
  String get giftSettingsTryAgain => 'Повторить';

  @override
  String get giftSettingsGiftUrl => 'Ссылка на подарок';

  @override
  String get giftSettingsCopy => 'Скопировать';

  @override
  String get giftSettingsCopied => 'Скопировано';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Куплено $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Получено $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Получено от $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Этот подарок уже активирован';

  @override
  String get giftSettingsRedeemForYourself => 'Активировать для себя';

  @override
  String get giftSettingsShareWithFriend => 'Поделиться с другом';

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
  String get premiumMonthly => 'Ежемесячно';

  @override
  String get premiumYearly => 'Ежегодно';

  @override
  String get premiumBuyGift => 'Купить подарок';

  @override
  String get premiumScrollPrompt =>
      'Прокрутите вниз, чтобы увидеть все преимущества Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Бесплатно или Plutonium';

  @override
  String get premiumFreeColumn => 'Бесплатно';

  @override
  String get premiumGiftBannerOne => 'У вас есть новый подарочный код!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'У вас есть $count новых подарочных кодов!';
  }

  @override
  String get premiumViewGifts => 'Посмотреть подарки';

  @override
  String get premiumReadyToUpgrade => 'Готовы оформить подписку?';

  @override
  String get premiumReadyToBuyGift => 'Готовы купить подарок?';

  @override
  String get premiumManageSubscription => 'Управлять подпиской';

  @override
  String get premiumRedeemGiftCode => 'Активировать подарочный код';

  @override
  String get premiumGiftBadge => 'Подарок';

  @override
  String get premiumCancelSubscriptionTitle => 'Отменить подписку?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Вы сохраните свои преимущества до следующей даты продления, а затем у вас будет 3 дня льготного периода, чтобы повторно подписаться и сохранить историю подписок.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Отменить подписку';

  @override
  String get premiumPurchaseHistoryTitle => 'История покупок';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Ваши последние счета. Чтобы изменить способ оплаты подписки, добавьте или выберите его на портале оплаты и сделайте его основным.';

  @override
  String get premiumManagePaymentMethods => 'Управление способами оплаты';

  @override
  String get premiumSelfServeRefundButton => 'Вернуть последний платёж';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Совершая покупку, вы принимаете <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>.',
      'terms':
          'Совершая покупку, вы принимаете <terms>Условия использования</terms>.',
      'other':
          'Совершая покупку, вы принимаете <privacy>Политику конфиденциальности</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Совершив покупку, вы приняли <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>.',
      'terms':
          'Совершив покупку, вы приняли <terms>Условия использования</terms>.',
      'other':
          'Совершив покупку, вы приняли <privacy>Политику конфиденциальности</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Условия использования</terms> и <privacy>Политика конфиденциальности</privacy>',
      'terms': '<terms>Условия использования</terms>',
      'other': '<privacy>Политика конфиденциальности</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Активно до $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Отмена подписки';

  @override
  String premiumCancelsOn(String date) {
    return 'Отмена произойдет $date. Бонусы останутся активны до этого времени.';
  }

  @override
  String get premiumReactivateSubscription => 'Возобновить';

  @override
  String premiumGiftedUntil(String date) {
    return 'Подарено до $date. Автоматически не продлевается.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Время вашего подарка истекло. Оформите подписку, чтобы сохранить Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'С вас спишутся средства. Оставшееся подарочное время будет добавлено после окончания оплаченного периода, так что оно не пропадет.';

  @override
  String get premiumComparisonFeatureColumn => 'Функция';

  @override
  String get premiumDisclaimerRefund =>
      'Возврат средств можно оформить самостоятельно в течение 3 дней после оплаты, но не чаще одного раза в 30 дней. Возврат средств за подписку отменяет ее. Покупатели из ЕС/ЕЭЗ отказываются от 14-дневного права на отказ при оформлении заказа, чтобы получить немедленный доступ к контенту. Используйте кнопку возврата средств в приложении вместо оспаривания платежа. Оспаривание платежа может привести к безвозвратному ограничению вашего аккаунта. Stripe безопасно обрабатывает платежи. Мы никогда не видим полный номер вашей карты.';

  @override
  String get premiumTermsOfService => 'Условия использования';

  @override
  String get premiumPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Не удалось начать оформление заказа';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Что-то пошло не так при запуске оформления заказа. Повторите попытку через минуту.';

  @override
  String get premiumPlanUnavailable =>
      'Этот тариф недоступен. Обратитесь в поддержку.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Этот тариф недоступен. Обратитесь к администраторам этого экземпляра.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Цены в этой версии приложения немного выше, потому что $percent от каждого платежа идут на расходы на его распространение.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Завершить оплату';

  @override
  String get premiumCompletePaymentBody =>
      'Теперь вы перейдете на сайт Stripe для завершения оплаты. Вернитесь в Fluxer после завершения.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Выберите способ оплаты';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Оплатите с помощью Pix automático, чтобы разрешить регулярные списания напрямую с вашего бразильского банковского счета. Или выберите оплату картой, чтобы ввести данные кредитной карты на следующем экране Stripe.';

  @override
  String get premiumUsePix => 'Использовать Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Оплатите через UPI, чтобы настроить электронное поручение от вашего индийского банка, соответствующее требованиям RBI. Или выберите оплату картой, чтобы ввести данные кредитной карты на следующем экране Stripe.';

  @override
  String get premiumUseUpi => 'Использовать UPI';

  @override
  String get premiumUseCard => 'Использовать карту';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Не удалось открыть портал оплаты';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Что-то пошло не так при открытии портала оплаты. Повторите попытку через минуту.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Вы уже Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'В Visionary уже есть постоянный доступ, поэтому регулярная подписка не нужна. Вы всё ещё можете покупать подарки для других.';

  @override
  String get premiumExistingSubscriptionTitle => 'Подписка уже оформлена';

  @override
  String get premiumExistingSubscriptionBody =>
      'Мы нашли действующую подписку Fluxer Plutonium для этой учетной записи. Управляйте ею в защищенном портале оплаты, чтобы обновить платежные данные или проверить статус продления. Если вы только что оплатили, подождите минуту и откройте эту страницу снова.';

  @override
  String get premiumPurchasesDisabledTitle => 'Покупки недоступны';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Покупки для этой учетной записи отключены. Свяжитесь с $supportEmail, если это выглядит неправильно.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Покупки для этой учетной записи отключены. Свяжитесь с администраторами этого экземпляра, если это выглядит неправильно.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Зарегистрируйте аккаунт, чтобы купить Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Чтобы купить Fluxer Plutonium, вам нужно подтвердить свою электронную почту.';

  @override
  String get premiumPerkCommunities => 'Сообщества';

  @override
  String get premiumPerkMessageCharacterLimit => 'Лимит символов в сообщении';

  @override
  String get premiumPerkFileUploadSize => 'Размер загружаемого файла';

  @override
  String get premiumPerkUseAnimatedEmojis =>
      'Использовать анимированные эмодзи';

  @override
  String get premiumPerkVideoQuality => 'Качество видео';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Анимированные аватары и баннеры профиля';

  @override
  String get premiumPerkEarlyAccess => 'Ранний доступ к новым функциям';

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
  String get storePlutoniumManageHeading => 'Ваша подписка';

  @override
  String get storePlutoniumCompareProfile =>
      'Отдельный профиль для каждого сообщества';

  @override
  String get storePlutoniumCompareBadge => 'Значок подписчика в вашем профиле';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Фоны для видеозвонков, которые можно сохранить';

  @override
  String get storePlutoniumCompareCommunities =>
      'Сообщества, к которым вы можете присоединиться';

  @override
  String get storePlutoniumCompareCharacters => 'Символов в одном сообщении';

  @override
  String get storePlutoniumCompareUpload =>
      'Максимальный размер загружаемого файла';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Использование анимированных эмодзи в сообщениях';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Используйте пользовательские эмодзи и стикеры в любом сообществе';

  @override
  String get storePlutoniumCompareAvatar =>
      'Анимированный аватар и баннер профиля';

  @override
  String get storePlutoniumCompareThemes =>
      'Пользовательские темы для приложения';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Подробнее о Visionary.';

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
      'Пользовательские эмодзи и стикеры в любом чате';

  @override
  String get storePlutoniumHighlightProfile =>
      'Анимированный профиль, значок и выбранный 4-значный номер';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Отдельный профиль для каждого сообщества';

  @override
  String get storePlutoniumHighlightsMore => 'И многое другое';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Автоматически продлевается через Google Play, пока вы не отмените подписку.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Автоматически продлевается через App Store, пока вы не отмените подписку.';

  @override
  String get storePlutoniumAppleEula =>
      'Стандартные условия использования Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Восстановить покупки';

  @override
  String get storePlutoniumRestoreDone =>
      'Ваша подписка Plutonium восстановлена.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Для этого Apple Account нет подписки Plutonium, которую можно восстановить.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Не удалось восстановить покупки. Попробуйте ещё раз чуть позже.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'У вас уже есть подписка Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account на этом устройстве уже оплачивает Plutonium для другого аккаунта Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium не добавлен';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store подтвердил вашу покупку, но добавить Plutonium к этому аккаунту не удалось. Нажмите «Восстановить покупки», чтобы попробовать снова, или обратитесь в поддержку, если это не поможет.';

  @override
  String get storePlutoniumWaiting =>
      'Покупка получена. Plutonium появится здесь после активации.';

  @override
  String get storePlutoniumApprovalPending =>
      'Ваша покупка ожидает одобрения. Plutonium будет добавлен к вашему аккаунту после одобрения.';

  @override
  String get storePlutoniumLoadFailed =>
      'Не удалось загрузить тарифы Plutonium. Проверьте подключение и попробуйте снова.';

  @override
  String get storePlutoniumRetry => 'Повторить';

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
      'Visionary уже включает постоянный доступ, поэтому регулярная подписка не требуется.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Панель конфиденциальности';

  @override
  String get userSettingsNavAuthorizedApps => 'Авторизованные приложения';

  @override
  String get userSettingsNavBlockedUsers => 'Заблокированные пользователи';

  @override
  String get userSettingsNavLinkedDevices => 'Связанные устройства';

  @override
  String get userSettingsNavConnections => 'Подключения';

  @override
  String get userSettingsNavLookAndFeel => 'Внешний вид';

  @override
  String get userSettingsNavAccessibility => 'Специальные возможности';

  @override
  String get userSettingsNavChat => 'Чат';

  @override
  String get userSettingsNavAudioAndVideo => 'Аудио и видео';

  @override
  String get userSettingsNavShortcuts => 'Быстрые клавиши';

  @override
  String get audioAndVideoAudioSectionTitle => 'Аудио';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Настройте микрофон, динамики и параметры обработки голоса.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Видео';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Настройте качество камеры и демонстрации экрана.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Поведение во время звонка';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Управлять запросами на подтверждение во время голосовых и видеозвонков.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Устройство ввода';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Устройство вывода';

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
  String get audioAndVideoDefaultDeviceLabel => 'По умолчанию';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Использовать динамик';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Когда выключено, звук воспроизводится через динамик телефона или подключенные наушники.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Громкость ввода';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Громкость вывода';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Обработка голоса';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Фокусировка на голосе';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Рекомендуется. Очищает звук микрофона для чёткой речи.';

  @override
  String get audioAndVideoDirectInputLabel => 'Прямой ввод';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Отправляет ваш звук без изменений. Лучший вариант, если вы используете внешние аудиопрограммы.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Пользовательский';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Настройте каждый параметр самостоятельно: шумоподавление, эхоподавление и усиление.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Подавление шума';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Нет';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Эхоподавление';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Автоматическая регулировка усиления';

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
  String get audioAndVideoMicTestSectionTitle => 'Тест микрофона';

  @override
  String get audioAndVideoMicTestStartLabel => 'Начать проверку микрофона';

  @override
  String get audioAndVideoMicTestStopLabel => 'Остановить проверку микрофона';

  @override
  String get audioAndVideoCameraLabel => 'Камера';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Зеркальное отображение камеры';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Качество камеры';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Качество демонстрации экрана';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Частота кадров';

  @override
  String get audioAndVideoFrameRate15Label => '15 кадр/с';

  @override
  String get audioAndVideoFrameRate30Label => '30 кадр/с';

  @override
  String get audioAndVideoFrameRate60Label => '60 кадров/с';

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
      'Не спрашивать при скрытии моей камеры';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Не спрашивать при скрытии моего экрана';

  @override
  String get userSettingsNavNotifications => 'Уведомления';

  @override
  String get notificationsGeneralSectionTitle => 'Общие';

  @override
  String get notificationsEnableNotificationsLabel => 'Включить уведомления';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Получайте уведомления о новых сообщениях. Возможно, вам потребуется разрешить уведомления для $productName в настройках вашего устройства. Чтобы настроить уведомления для отдельных каналов или сообществ, откройте настройки уведомлений из меню сообщества.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Включить уведомления на компьютере';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Использует центр уведомлений ОС. Чтобы настроить уведомления для отдельного канала или сообщества, нажмите правой кнопкой мыши на значок сообщества и откройте настройки уведомлений.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Время ожидания неактивности для push-уведомлений';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName не отправляет push-уведомления на мобильные устройства, пока вы за компьютером. Выберите, сколько времени вы должны быть неактивны на компьютере, прежде чем начнёте получать push-уведомления.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Настройка упоминаний';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Настройки упоминаний в ответах';

  @override
  String get notificationsMentionNoPreferenceName => 'Без предпочтений';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'С @упоминанием';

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
  String get notificationsMentionPreferNoMentionName => 'Без @упоминания';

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
  String get notificationsTtsSectionTitle => 'Озвучивание уведомлений';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Включить воспроизведение речи /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Разрешить /tts зачитывать ваши сообщения вслух. Если настройка выключена, такие команды остаются обычным текстом.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Настройте скорость воспроизведения в ';

  @override
  String get notificationsTtsAccessibilityLinkLabel =>
      'Специальные возможности';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Автоматическое озвучивание сообщений';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Преобразует входящий контент в речь, независимо от того, отправлен ли он через /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Все каналы';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Озвучивать все входящие сообщения, независимо от того, какой канал открыт.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Только активный канал';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Озвучивает только тот канал, который вы просматриваете. Озвучивание следует за вами при переключении между каналами.';

  @override
  String get notificationsTtsModeNeverName => 'Не озвучивать автоматически';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Молчать, пока кто-нибудь не запустит /tts вручную.';

  @override
  String get notificationsTtsModeAriaLabel => 'Озвучивать все сообщения';

  @override
  String get notificationsSoundsSectionTitle => 'Звуки';

  @override
  String get notificationsMasterVolumeLabel => 'Общая громкость';

  @override
  String get notificationsMasterVolumeDescription =>
      'Устанавливает общую громкость для всех звуковых эффектов. Индивидуальные настройки звуков будут игнорировать эту опцию.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Сбросить громкость до стандартной';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Отключить все звуки уведомлений';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Ваши текущие настройки звуков уведомлений будут сохранены.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Показать больше звуковых эффектов';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Показать меньше звуковых эффектов';

  @override
  String get notificationsPreviewSound => 'Предпросмотр звука';

  @override
  String get notificationsPerSoundVolumeTitle => 'Громкость отдельных звуков';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Установите пользовательскую громкость для отдельных звуков. Звуки без индивидуальных настроек будут использовать общую громкость.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Активных пользовательских настроек громкости звуков: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Как в основных настройках • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Сбросить $label до общей громкости';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Сбросить все индивидуальные настройки';

  @override
  String notificationsMuteSound(String label) {
    return 'Отключить звук для $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Включить звук для $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Уведомления о сообщениях в сообществах';

  @override
  String get notificationsSoundDirectMessage =>
      'Уведомления о личных сообщениях';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Уведомления о сообщениях текущего канала';

  @override
  String get notificationsSoundMute => 'Отключение микрофона';

  @override
  String get notificationsSoundUnmute => 'Включение микрофона';

  @override
  String get notificationsSoundDeaf => 'Отключение звука';

  @override
  String get notificationsSoundUndeaf => 'Включение звука';

  @override
  String get notificationsSoundUserJoin =>
      'Пользователь присоединяется к каналу';

  @override
  String get notificationsSoundUserLeave => 'Пользователь покидает канал';

  @override
  String get notificationsSoundUserMove => 'Пользователь переместил канал';

  @override
  String get notificationsSoundViewerJoin =>
      'Зритель присоединяется к трансляции';

  @override
  String get notificationsSoundViewerLeave => 'Зритель покидает трансляцию';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Голосовое соединение прервано';

  @override
  String get notificationsSoundIncomingRing => 'Входящий звонок';

  @override
  String get notificationsSoundCameraOn => 'Камера включена';

  @override
  String get notificationsSoundCameraOff => 'Камера выключена';

  @override
  String get notificationsSoundScreenShareStart => 'Начало демонстрации экрана';

  @override
  String get notificationsSoundScreenShareStop =>
      'Остановка демонстрации экрана';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Не удалось обновить время ожидания push-уведомлений. Попробуйте снова.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Не удалось обновить настройки упоминаний. Попробуйте снова.';

  @override
  String get notificationsPermissionDeniedTitle => 'Уведомления заблокированы';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Не удалось включить уведомления. Разрешите доступ к уведомлениям, чтобы продолжить.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Пуш-провайдер';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Дистрибьютор';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Не выбран';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Выберите дистрибьютор';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Изменить пуш-дистрибьютор';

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
  String get notificationsPushDeliveryRelayLabel => 'Ретранслятор Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Используется';

  @override
  String get notificationsPushDeliveryRelayOff => 'Выкл';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Не используется';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Ретранслятор push-уведомлений';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider доставляет push-уведомления только через свой сервис, поэтому уведомления для этого устройства идут через ретранслятор Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Использовать push-ретранслятор Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Если отключить, регистрация push для этого устройства будет удалена и устройство перестанет получать уведомления.';

  @override
  String get pushRelayConsentTitle => 'Ретранслятор push-уведомлений';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider доставляет push-уведомления только через свой сервис, поэтому уведомления для этого устройства идут через ретранслятор Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Примите ';

  @override
  String get pushRelayConsentNoticeLink =>
      'уведомление о конфиденциальности push-ретранслятора';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', чтобы включить push-уведомления на этом устройстве. Принять нужно один раз для каждого устройства.';

  @override
  String get pushRelayConsentAgree => 'Принять и продолжить';

  @override
  String get pushRelayConsentDecline => 'Не сейчас';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Язык и время';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Язык интерфейса';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Выберите язык, который будет использоваться во всем приложении';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Формат времени';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Выберите формат времени в приложении';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Выбор формата времени';

  @override
  String get languageAndTimeTimeFormatAuto => 'Авто';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-часовой';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-часовой';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Формат времени языка приложения: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Формат времени системы: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Использовать региональные настройки системы для формата времени';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Не удалось обновить формат времени';

  @override
  String get userSettingsNavDefaultApps => 'Приложения по умолчанию';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Веб-браузер';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Выберите браузер, который будет открывать ссылки при нажатии.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Если для сайта установлено приложение, ссылки будут открываться в нём в первую очередь.';

  @override
  String get defaultAppsWebBrowserInApp => 'Встроенный браузер';

  @override
  String get defaultAppsWebBrowserExternal => 'Внешний браузер';

  @override
  String get userSettingsNavAppIcon => 'Значок приложения';

  @override
  String get appIconSectionTitle => 'Значок приложения';

  @override
  String get appIconSectionDescription =>
      'Выберите значок, который будет отображаться на главном экране.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Выберите значок, который будет отображаться на главном экране. При смене значка приложение перезапустится.';

  @override
  String get appIconAndroidChangeTitle => 'Изменить значок приложения?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer перезапустится, чтобы применить новый значок на главном экране.';

  @override
  String get appIconAndroidChangeConfirm => 'Изменить значок';

  @override
  String get appIconOptionDefault => 'По умолчанию';

  @override
  String get appIconOptionStarfield => 'Звездное поле';

  @override
  String get appIconOptionSweden => 'Швеция';

  @override
  String get appIconOptionGreyscale => 'Оттенки серого';

  @override
  String get appIconOptionRainbow => 'Радуга';

  @override
  String get appIconOptionWaves => 'Волны';

  @override
  String get appIconOptionChromaticAberration => 'Хроматическая аберрация';

  @override
  String get appIconOptionDefaultBrutalist => 'Брутализм';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Брутализм в оттенках серого';

  @override
  String get appIconUnsupported =>
      'Изменение значка приложения недоступно на этом устройстве.';

  @override
  String get userSettingsNavAdvanced => 'Дополнительно';

  @override
  String get advancedPerformanceReportingTitle => 'Отчеты о производительности';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Помогите Fluxer исправлять ошибки в этом приложении, отправляя данные о сбоях и производительности. По умолчанию эта функция выключена.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Отправлять отчеты о сбоях и производительности';

  @override
  String get advancedCrashReportingDescription =>
      'Отчеты отправляются в систему отслеживания ошибок Fluxer, даже если вы вошли в другой экземпляр. Они привязаны к случайному ID этой установки и не содержат ID вашего аккаунта, названий экземпляров и содержимого сообщений.';

  @override
  String get observabilityReportingConsentTitle => 'Помогите исправить сбои';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer неожиданно закрылся. Отправка отчёта о сбое помогает нам быстрее найти и исправить проблему.';

  @override
  String get observabilityReportingConsentBody =>
      'Отчёты содержат журналы сбоев, ошибки, данные о производительности, время выполнения сетевых запросов, а также экраны и нажатия, которые привели к проблеме, и привязаны к случайному ID этой установки. Они никогда не содержат текст сообщений и отправляются только в собственную систему отслеживания ошибок Fluxer. Вы можете отключить это в любой момент.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Чтобы включить позже, откройте Настройки → Дополнительно → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Отправлять отчеты о сбоях';

  @override
  String get observabilityReportingConsentDecline => 'Больше не спрашивать';

  @override
  String get observabilityReportingConsentNotNow => 'Не сейчас';

  @override
  String get advancedSettingsConfigure => 'Настроить';

  @override
  String get advancedSettingsCategoryPrivacy => 'Конфиденциальность';

  @override
  String get advancedSettingsCategoryAppearance => 'Внешний вид';

  @override
  String get advancedSettingsCategoryAccessibility => 'Специальные возможности';

  @override
  String get advancedSettingsCategoryChat => 'Чат';

  @override
  String get advancedSettingsCategoryMedia => 'Медиа';

  @override
  String get advancedSettingsCategoryVoice => 'Голосовой';

  @override
  String get advancedSettingsCategoryDeveloper => 'Разработчик';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Включить выделение текста';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Разрешить выделение текста в приложении';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Включить миниатюры для навигации по видео';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Миниатюра или текущий кадр при перемотке видео';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Тактильная отдача';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Виброотклик при нажатиях и действиях. Не синхронизируется между устройствами.';

  @override
  String get advancedSettingShowNekoLabel => 'Показывать Неко';

  @override
  String get advancedSettingShowNekoDescription =>
      'Кот Неко, который гоняется за курсором';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Показывать Нэко во вводе чата';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Анимация масштабирования при запуске';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Уменьшать логотип при выходе из заставки';

  @override
  String get advancedSettingSplashQuotesLabel => 'Цитаты на экране загрузки';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Показывать случайную цитату на экране загрузки. Не синхронизируется между устройствами.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Подсказки клавиатуры';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Всплывающие подсказки для сочетаний клавиш';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Как присоединяться к голосовым каналам';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Подтверждение или двойной щелчок для входа в голосовой канал сообщества';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Требовать двойной щелчок для входа в голосовые каналы';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Запрашивать подтверждение перед входом в голосовые каналы';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Автоматически отправлять GIF при выборе';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Автоматически отправлять GIF из панели выбора без подтверждения';

  @override
  String get advancedSettingMediaButtonsLabel => 'Кнопки медиа';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Настройте, какие кнопки и индикаторы будут отображаться на медиафайлах и встраиваемых объектах';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Загружать вложения перед отправкой';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Начинать загрузку вложений сразу после их добавления в поле ввода сообщения';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Удалять параметры отслеживания из ссылок';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Автоматически удалять параметры отслеживания из URL в отправляемых сообщениях';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Доверять всем внешним ссылкам';

  @override
  String get advancedSettingSearchEnginesLabel => 'Поисковые системы';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Настроить поисковые системы для поиска по выделенному тексту';

  @override
  String get advancedSettingTranslatorsLabel => 'Переводчики';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Настроить переводчики для выделенного текста';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Поиск по картинке';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Поставщики для обратного поиска изображений';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Панель действий с сообщениями';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Настройте панель действий, которая появляется при наведении на сообщения';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Автозавершение выражений';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Выберите, что отображается при вводе двоеточия в поле ввода сообщения';

  @override
  String get advancedSettingInputButtonsLabel => 'Кнопки ввода сообщения';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Выберите, какие кнопки отображаются в поле ввода сообщений';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Прокручивать вниз при отправке сообщения';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Выберите, как чат будет прокручиваться после отправки сообщения';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Пропускать подтверждение «Отметить все как прочитанные»';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Сразу помечать все непрочитанные каналы входящих как прочитанные, без запроса подтверждения';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Скрывать заглушенные каналы по умолчанию';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Скрывать заглушенные каналы из боковых панелей сообществ';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Показывать индикатор GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Показывать индикатор срока действия вложений';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Показывать кнопку удаления';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Показывать кнопку загрузки';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Показывать кнопку «Скрыть предпросмотр»';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Показывать панель действий с сообщениями';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Показывать только кнопку \"Ещё\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Показывать быстрые реакции';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Включить Shift для разворачивания';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Показывать стандартные эмодзи в автозавершении выражений';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Показывать пользовательские эмодзи в автозавершении выражений';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Показывать стикеры в автозавершении выражений';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Показывать кнопку GIF';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Показывать кнопку стикеров';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Показывать кнопку эмодзи';

  @override
  String get advancedSettingShowSendButtonLabel => 'Показывать кнопку отправки';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Показывать оповещения о новых устройствах';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Оповещать о новых аудиоустройствах';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Регуляторы громкости подключений';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Показывать ползунки громкости участников для каждого устройства в голосовых меню';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Поведение предпросмотра демонстрации экрана';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Предпросмотр, открытие в отдельном окне и поведение миниатюр трансляции';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Кодек демонстрации экрана';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Видеокодек для демонстрации экрана';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Автоматически (рекомендуется)';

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
      'Приостанавливать предпросмотр демонстрации экрана в фоновом режиме';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Скрыть миниатюру предпросмотра моей трансляции';

  @override
  String get advancedSettingDeveloperModeLabel => 'Включить режим разработчика';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Включить режим разработчика';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Поисковая система по умолчанию';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Выберите поисковую систему, которая будет использоваться по умолчанию при поиске выделенного текста.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Встроенные поисковые системы';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Включите или отключите встроенные поисковые системы. Включенные системы будут отображаться в контекстном меню сообщения при выделении текста.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Пользовательские поисковые системы';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Добавьте свои поисковые системы с пользовательским шаблоном URL. Используйте «$query» в качестве заполнителя для текста поиска.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel =>
      'Добавить поисковую систему';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Включите хотя бы одну поисковую систему ниже.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Удалить поисковую систему';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Переводчик по умолчанию';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Выберите переводчик по умолчанию для перевода выделенного текста.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Встроенные переводчики';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Включите или отключите встроенные переводчики. Включенные переводчики появятся в контекстном меню сообщения при выделении текста.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Пользовательские переводчики';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Добавьте свои переводчики с помощью пользовательского шаблона URL. Используйте «$query» в качестве заполнителя для текста, который нужно перевести.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Добавить переводчик';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Включите хотя бы один переводчик ниже.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Удалить переводчик';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Поиск по изображению по умолчанию';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Выберите сервис, который будет использоваться по умолчанию для поиска по изображению.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Встроенный поиск по изображению';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Включите или отключите встроенные сервисы поиска по картинке. Включённые сервисы появляются в меню изображений.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Пользовательский поиск по изображению';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Добавьте свои собственные провайдеры обратного поиска изображений с пользовательским шаблоном URL. Используйте «$url» в качестве заполнителя для URL-адреса изображения.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Добавить обратный поиск по изображению';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Искать в $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Перевести в $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Включите хотя бы один сервис обратного поиска изображений ниже.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Удалить обратный поиск по изображению';

  @override
  String get advancedSettingAddSearchEngineTitle =>
      'Добавить поисковую систему';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Изменить поисковую систему';

  @override
  String get advancedSettingAddTranslatorTitle => 'Добавить сервис перевода';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Изменить поставщика перевода';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Добавить сервис обратного поиска по изображению';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Изменить сервис обратного поиска по изображению';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Название';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Шаблон URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Моя поисковая система';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Мой переводчик';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Мой обратный поиск по изображению';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Используйте «$query», где должен быть вставлен текст поиска.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Используйте «$query», где должен быть вставлен текст для перевода.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Используйте «$url», куда следует вставить URL изображения.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Укажите название.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Требуется шаблон URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL-шаблон должен содержать плейсхолдер \"$query\".';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-шаблон должен содержать плейсхолдер \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Шаблон URL должен быть действительным URL-адресом.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Добавить';

  @override
  String get advancedSettingEditSearchProviderAction => 'Изменить';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Удалить';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Вы уверены, что хотите удалить $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Приложения';

  @override
  String get userSettingsNavAppLogs => 'Журналы приложений';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Политика конфиденциальности приложения Fluxer';

  @override
  String get userSettingsTitle => 'Настройки';

  @override
  String get userSettingsCopyAppInfo => 'Скопировать сведения о приложении';

  @override
  String get userSettingsNavDeveloperTools => 'Инструменты разработчика';

  @override
  String get userSettingsNavLimitsConfig => 'Настройка лимитов';

  @override
  String get userSettingsNavFeatureFlags => 'Флаги функций';

  @override
  String get userSettingsNavHelp => 'Помощь и поддержка';

  @override
  String get userSettingsNavWhatsNew => 'Что нового';

  @override
  String get userSettingsJoinFluxerLabs => 'Присоединиться к Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Оставить отзыв';

  @override
  String get userSettingsNavAppLicenses => 'Лицензии приложений';

  @override
  String get userSettingsAppLicensesDescription =>
      'Программное обеспечение с открытым исходным кодом, используемое в этом приложении. Это приложение создано с помощью Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Не удалось загрузить лицензии приложений.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лицензий',
      one: '1 лицензия',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Выйти';

  @override
  String get userSettingsLogOutConfirmTitle => 'Выйти?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Вы сможете снова войти в аккаунт в любое время.';

  @override
  String get quickSwitcherTabSearch => 'Поиск';

  @override
  String get quickSwitcherTabFriends => 'Друзья';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Искать каналы, людей или сообщества';

  @override
  String get quickSwitcherSearchFriends => 'Поиск друзей';

  @override
  String get quickSwitcherNoMatchesFound => 'Совпадений не найдено';

  @override
  String get quickSwitcherEmptyHint =>
      'Попробуйте другое имя или используйте префиксы @ / # / ! / *, чтобы отфильтровать результаты.';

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
  String get quickSwitcherSectionPeople => 'Люди';

  @override
  String get quickSwitcherSectionTextChannels => 'Текстовые каналы';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Голосовые каналы';

  @override
  String get quickSwitcherSectionCommunities => 'Сообщества';

  @override
  String get quickSwitcherHomeLabel => 'Главная';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Личные сообщения';

  @override
  String get quickSwitcherUserSettingsLabel => 'Настройки пользователя';

  @override
  String get quickSwitcherNotificationsLabel => 'Уведомления';

  @override
  String get quickSwitcherBookmarksLabel => 'Закладки';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Удалить из закладок';

  @override
  String get savedMessagesAddedToast => 'Добавлено в закладки';

  @override
  String get savedMessagesRemovedToast => 'Удалено из закладок';

  @override
  String get quickSwitcherMentionsLabel => 'Упоминания';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Пока нет друзей';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Добавьте друга, чтобы начать.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Друзья по этому запросу не найдены';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Попробуйте другое имя.';

  @override
  String get uiClose => 'Закрыть';

  @override
  String get chatJumpToBottom => 'Перейти к последнему сообщению';

  @override
  String get chatUnreadDividerNew => 'Новое';

  @override
  String get uiConfirm => 'Подтвердить';

  @override
  String get uiUnderstood => 'Понятно';

  @override
  String get uiLoading => 'Загрузка';

  @override
  String get uiSearch => 'Поиск';

  @override
  String get uiStartCall => 'Начать звонок';

  @override
  String get uiStartVideoCall => 'Начать видеозвонок';

  @override
  String get uiPlay => 'Воспроизвести';

  @override
  String get uiPause => 'Пауза';

  @override
  String get uiDownload => 'Скачать';

  @override
  String get uiMoreActions => 'Другие действия';

  @override
  String get uiUnsavedChanges => 'Несохраненные изменения';

  @override
  String get uiReset => 'Сбросить';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Открыть палитру цветов';

  @override
  String get uiSelectPlaceholder => 'Выбрать';

  @override
  String get uiSearchPlaceholder => 'Поиск';

  @override
  String get uiNoOptionsFound => 'Опции не найдены';

  @override
  String get uiDismissNotification => 'Закрыть уведомление';

  @override
  String get uiColorPickerTitle => 'Выбор цвета';

  @override
  String get mentionConfirmTitle => 'Упомянуть всех?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Это уведомит $count участников. Продолжить?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Это уведомит $count онлайн-участников. Продолжить?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Это уведомит $count участников с ролью $roleName. Продолжить?';
  }

  @override
  String get mentionConfirmButton => 'Упомянуть';

  @override
  String get composerEmojiUnavailable =>
      'Вы не можете использовать этот эмодзи здесь.';

  @override
  String get instanceUrlLabel => 'URL экземпляра';

  @override
  String get instanceUrlPlaceholder =>
      'Введите URL экземпляра (например, fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Используйте fluxer.com для официального экземпляра или точный URL самостоятельно размещённого экземпляра.';

  @override
  String get resetToDefaultInstance => 'Сбросить до Fluxer';

  @override
  String get instanceConnect => 'Подключиться';

  @override
  String get instanceConnecting => 'Подключение…';

  @override
  String get instanceConnectFailed => 'Не удалось подключиться к экземпляру';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Не удалось подключиться к $domain. Повторите попытку.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Не удалось прочитать конфигурацию этого экземпляра. Проверьте адрес и попробуйте еще раз.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Этот экземпляр устарел для этого приложения. Попросите администратора $domain обновить Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return 'На $domain работает более новая версия Fluxer, чем в этом приложении. Обновите приложение и попробуйте еще раз.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain не использует защищённое соединение (https). Fluxer подключается по http только к экземплярам в вашей локальной сети.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Невозможно использовать этот экземпляр';

  @override
  String get instanceCompatibilityRetry => 'Повторить';

  @override
  String get instanceCompatibilityUpdateApp => 'Обновить приложение';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Следите за новостями на странице статуса.';

  @override
  String get instanceCompatibilityStatusPageLink => 'Страница статуса';

  @override
  String get recentInstances => 'Недавние экземпляры';

  @override
  String removeRecentInstance(String domain) {
    return 'Удалить $domain из недавних экземпляров';
  }

  @override
  String get instanceSheetTitle => 'Подключиться к экземпляру';

  @override
  String get changeInstance => 'Изменить';

  @override
  String get instanceConnectionRequired =>
      'Подключитесь к экземпляру для входа';

  @override
  String get guildNavbarDirectMessages => 'Личные сообщения';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Найти сообщества';

  @override
  String get discoveryExplore => 'Обзор';

  @override
  String get discoveryExplorePublicCommunities => 'Поиск публичных сообществ';

  @override
  String get discoveryListingSubheading =>
      'Хотите добавить свое сообщество сюда? Подайте заявку, если оно соответствует требованиям в настройках вашего сообщества > Обзор.';

  @override
  String get discoverySearchCommunities => 'Поиск сообществ';

  @override
  String get discoveryFilterByLanguage => 'Фильтр по языку';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Все языки';

  @override
  String get discoveryAllCategories => 'Все';

  @override
  String get discoveryCategoryGaming => 'Игры';

  @override
  String get discoveryCategoryMusic => 'Музыка';

  @override
  String get discoveryCategoryEntertainment => 'Развлечения';

  @override
  String get discoveryCategoryEducation => 'Образование';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Наука и технологии';

  @override
  String get discoveryCategoryContentCreator => 'Автор контента';

  @override
  String get discoveryCategoryAnimeAndManga => 'Аниме и манга';

  @override
  String get discoveryCategoryMoviesAndTv => 'Кино и ТВ';

  @override
  String get discoveryCategoryOther => 'Другое';

  @override
  String get discoveryNoCommunitiesMatch => 'Сообщества не найдены.';

  @override
  String get discoveryJoinCommunity => 'Присоединиться к сообществу';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Присоединились';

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
      other: '$countString участников',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Без описания.';

  @override
  String get discoveryCommunities => 'Сообщества';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Не удалось присоединиться к этому сообществу';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Что-то пошло не так. Повторите попытку через минуту.';

  @override
  String get discoveryJoinErrorFullTitle => 'Это сообщество заполнено';

  @override
  String get discoveryJoinErrorFullMessage =>
      'В этом сообществе достигнут лимит участников, поэтому вы не можете присоединиться прямо сейчас.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Вы достигли лимита сообществ';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Вы состоите в максимально возможном количестве сообществ. Покиньте одно из них и попробуйте снова.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Вы не можете присоединиться к этому сообществу';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Вы забанены в этом сообществе.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Это сообщество больше недоступно';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Возможно, оно покинуло раздел «Обзор» или отключило новые вступления. Обновите страницу, и вы больше его не увидите.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Слишком быстро';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Пожалуйста, подождите немного и попробуйте снова.';

  @override
  String get guildNavbarAddCommunity => 'Добавить сообщество';

  @override
  String get guildNavbarHelp => 'Справка';

  @override
  String get scrollIndicatorNew => 'Новое';

  @override
  String get scrollIndicatorNewMessages => 'Новые сообщения';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Свернуть «$folderName»';
  }

  @override
  String get guildNavbarGuildSelected => 'выбрано';

  @override
  String get guildNavbarGuildUnread => 'непрочитанные';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count упоминаний',
      one: '1 упоминание',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'без звука';

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get authCheckStillWorking => 'Обрабатываем…';

  @override
  String get authVerificationFailed =>
      'Не удалось завершить проверку. Повторите попытку.';

  @override
  String get chatLoadingMessages => 'Загрузка сообщений';

  @override
  String get friendsMessageFriend => 'Написать';

  @override
  String get friendsFriendActions => 'Действия с другом';

  @override
  String get friendsAcceptRequest => 'Принять запрос на добавление в друзья';

  @override
  String get friendsDeclineRequest => 'Отклонить запрос в друзья';

  @override
  String get friendsCancelRequest => 'Отменить запрос в друзья';

  @override
  String get friendsOpenInbox => 'Входящие';

  @override
  String get friendsPageTitle => 'Мои друзья';

  @override
  String get friendsActiveNowTitle => 'Сейчас онлайн';

  @override
  String get friendsActiveNowEmptyTitle => 'Пока тихо...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Когда друзья будут в голосовых каналах, их активность отобразится здесь.';

  @override
  String get friendsTabOnline => 'В сети';

  @override
  String get friendsTabAll => 'Все';

  @override
  String get friendsTabPending => 'В ожидании';

  @override
  String get friendsTabBlocked => 'Заблокированные';

  @override
  String get friendsSearchOnline => 'Поиск друзей онлайн';

  @override
  String get friendsSearchAll => 'Поиск друзей';

  @override
  String get friendsSearchPending => 'Поиск ожидающих запросов';

  @override
  String get friendsSearchBlocked => 'Поиск заблокированных пользователей';

  @override
  String get friendsEmptySearchTitle => 'Друзья по этому запросу не найдены';

  @override
  String get friendsEmptySearchBody =>
      'Попробуйте другое имя или проверьте правописание.';

  @override
  String get friendsEmptyOnlineTitle => 'Нет друзей в сети';

  @override
  String get friendsEmptyOnlineBody =>
      'Когда они появятся в сети, вы увидите их здесь.';

  @override
  String get friendsEmptyAllTitle => 'Пока нет друзей';

  @override
  String get friendsEmptyAllBody =>
      'Там, куда мы направляемся, нам понадобится больше друзей.';

  @override
  String get friendsEmptyPendingTitle => 'Нет ожидающих запросов';

  @override
  String get friendsEmptyPendingBody =>
      'Запросы на добавление в друзья будут отображаться здесь.';

  @override
  String get friendsEmptyBlockedBody => 'Вы никого не заблокировали.';

  @override
  String get friendsOutgoingStatus => 'Исходящий запрос в друзья';

  @override
  String get friendsBlockedStatus => 'Заблокирован';

  @override
  String get profileRemoveFriend => 'Удалить из друзей';

  @override
  String get profileUnblockUser => 'Разблокировать пользователя';

  @override
  String get profileAcceptFriendRequest =>
      'Принять запрос на добавление в друзья';

  @override
  String get profileCancelFriendRequest => 'Отменить запрос в друзья';

  @override
  String get profileSendFriendRequest => 'Добавить в друзья';

  @override
  String get accountOverflowMenu => 'Параметры аккаунта';

  @override
  String get navHome => 'Главная';

  @override
  String get navNotifications => 'Уведомления';

  @override
  String get navYou => 'Вы';

  @override
  String get guildFolderSettingsTitle => 'Настройки папки';

  @override
  String get guildFolderNameLabel => 'Название папки';

  @override
  String get guildFolderColorLabel => 'Цвет папки';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Показывать значок, когда папка свёрнута';

  @override
  String get guildFolderIconLabel => 'Значок папки';

  @override
  String get guildFolderDelete => 'Удалить папку';

  @override
  String get guildFolderIconFolder => 'Папка';

  @override
  String get guildFolderIconStar => 'Звезда';

  @override
  String get guildFolderIconHeart => 'Сердце';

  @override
  String get guildFolderIconBookmark => 'Закладка';

  @override
  String get guildFolderIconGameController => 'Игровой контроллер';

  @override
  String get guildFolderIconShield => 'Щит';

  @override
  String get guildFolderIconMusicNote => 'Музыкальная нота';

  @override
  String get guildFolderMarkAsRead => 'Отметить папку как прочитанную';

  @override
  String get guildBulkMuteCommunities => 'Отключить уведомления сообществ';

  @override
  String get guildBulkUnmuteCommunities => 'Включить уведомления сообществ';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Настройки уведомлений сообщества';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Настройки конфиденциальности сообщества';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Разрешить @everyone и @here';

  @override
  String get guildBulkAllowRoleMentions => 'Разрешить упоминания ролей';

  @override
  String get guildBulkEnableMobilePush => 'Включить мобильные push-уведомления';

  @override
  String get guildBulkDisableMobilePush =>
      'Отключить мобильные push-уведомления';

  @override
  String get guildBulkAllowDirectMessages => 'Разрешить личные сообщения';

  @override
  String get guildBulkBlockDirectMessages => 'Блокировать личные сообщения';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Разрешить личные сообщения от ботов';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Блокировать личные сообщения от ботов';

  @override
  String get guildNavbarGroupDm => 'Групповой чат';

  @override
  String get guildNavbarCreateChannel => 'Создать канал';

  @override
  String get guildNavbarChannelType => 'Тип канала';

  @override
  String get guildNavbarTextChannel => 'Текстовый канал';

  @override
  String get guildNavbarTextChannelDescription =>
      'Отправляйте сообщения, изображения, GIF-файлы и эмодзи';

  @override
  String get guildNavbarVoiceChannel => 'Голосовой канал';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Общайтесь вместе голосом, видео и с демонстрацией экрана';

  @override
  String get guildNavbarLinkChannel => 'Ссылка на канал';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Быстрый доступ к внешнему веб-сайту или ресурсу';

  @override
  String get guildNavbarNameLabel => 'Название';

  @override
  String get guildNavbarNewChannelHint => 'новый-канал';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Выбор типа канала';

  @override
  String get guildNavbarPrivateChannel => 'Закрытый канал';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Этот канал смогут просматривать только выбранные участники и роли.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Добавить участников или роли';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Поиск участников или ролей';

  @override
  String get guildNavbarCreateCategory => 'Создать категорию';

  @override
  String get guildNavbarNewCategoryHint => 'Новая категория';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Пригласить друзей в $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Получатели попадут в #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Поиск друзей';

  @override
  String get guildNavbarNoFriendsYet => 'Пока нет друзей';

  @override
  String get guildNavbarNoResults => 'Нет результатов';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Или отправьте ссылку-приглашение другу:';

  @override
  String get guildNavbarInviteLink => 'Ссылка-приглашение';

  @override
  String get guildNavbarCopy => 'Скопировать';

  @override
  String get guildNavbarCopied => 'Скопировано!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Ваша ссылка-приглашение истекает через 7 дней.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Эта ссылка-приглашение бессрочна.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Ваша ссылка-приглашение истекает через $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Изменить ссылку-приглашение';

  @override
  String get guildNavbarInviteLinkSettings => 'Настройки ссылки-приглашения';

  @override
  String get guildNavbarExpireAfter => 'Истекает через';

  @override
  String get guildNavbarMaxUses => 'Максимальное количество использований';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Предоставить временное членство';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Участники будут удалены при выходе из сети, если не назначена роль';

  @override
  String get guildNavbarCreateNewLink => 'Создать новую ссылку';

  @override
  String get guildNavbarSent => 'Отправлено';

  @override
  String get guildNavbarInvite => 'Пригласить';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Покинуть сообщество';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Вы уверены, что хотите покинуть это сообщество? Вы больше не сможете видеть сообщения.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Покинуть сообщество';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Удалить ваши сообщения в этом сообществе?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Безвозвратно удалить все отправленные вами сообщения здесь, во всех каналах. Отменить действие невозможно.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Удалить мои сообщения';

  @override
  String get guildNavbarDeletedYourMessages => 'Ваши сообщения удалены';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Не удалось удалить ваши сообщения';

  @override
  String get guildNavbarRemoveOverride => 'Удалить переопределение';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Временно заглушено до $formattedDate';
  }

  @override
  String get channelMutedHint => 'Без уведомлений';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Доступно только сотрудникам $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Приглашения в это сообщество сейчас приостановлены';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Приглашения приостановлены из-за подозрения на рейд';

  @override
  String get guildNavbarDurationNever => 'никогда';

  @override
  String get guildNavbarDuration30Minutes => '30 минут';

  @override
  String get guildNavbarDuration1Hour => '1 час';

  @override
  String get guildNavbarDuration6Hours => '6 часов';

  @override
  String get guildNavbarDuration12Hours => '12 часов';

  @override
  String get guildNavbarDuration1Day => '1 день';

  @override
  String get guildNavbarDuration7Days => '7 дней';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count секунд';
  }

  @override
  String get guildNavbarNever => 'Никогда';

  @override
  String get guildNavbarNoLimit => 'Без ограничений';

  @override
  String get guildNavbarOneUse => '1 использование';

  @override
  String guildNavbarUses(int count) {
    return '$count использований';
  }

  @override
  String get guildMenuMarkAsRead => 'Отметить как прочитанное';

  @override
  String get guildMenuInviteMembers => 'Пригласить участников';

  @override
  String get guildMenuCommunitySettings => 'Настройки сообщества';

  @override
  String get guildMenuEditCommunityProfile => 'Изменить профиль сообщества';

  @override
  String get guildMenuUnmuteCommunity => 'Включить уведомления сообщества';

  @override
  String get guildMenuMuteCommunity => 'Отключить уведомления сообщества';

  @override
  String get guildMenuHideMutedChannels => 'Скрыть заглушенные каналы';

  @override
  String get guildMenuDebugCommunity => 'Отладка сообщества';

  @override
  String get guildMenuCopyCommunityId => 'Скопировать ID сообщества';

  @override
  String get guildMenuReportCommunity => 'Пожаловаться на сообщество';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'До $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Общие';

  @override
  String get guildMenuSettingsRoles => 'Роли и разрешения';

  @override
  String get guildMenuSettingsEmoji => 'Эмодзи';

  @override
  String get guildMenuSettingsStickers => 'Стикеры';

  @override
  String get guildMenuSettingsSafetyModeration => 'Безопасность и модерация';

  @override
  String get guildMenuSettingsActivityLog => 'Журнал действий';

  @override
  String get guildMenuSettingsWebhooks => 'Вебхуки';

  @override
  String get guildMenuSettingsDiscovery => 'Обзор';

  @override
  String get guildMenuSettingsMembers => 'Участники';

  @override
  String get guildMenuSettingsInviteLinks => 'Приглашения';

  @override
  String get guildMenuSettingsBans => 'Баны';

  @override
  String get guildMenuSettingsChannels => 'Каналы';

  @override
  String get guildSettingsNoPermission =>
      'У вас нет разрешения на просмотр этой вкладки настроек.';

  @override
  String get guildSettingsOverviewIconTitle => 'Значок';

  @override
  String get guildSettingsOverviewBannerTitle => 'Баннер';

  @override
  String get guildSettingsOverviewNameTitle => 'Название';

  @override
  String get guildSettingsOverviewNameHint => 'Моё классное сообщество';

  @override
  String get guildSettingsCreateRole => 'Создать роль';

  @override
  String get guildSettingsRolesListTitle => 'Роли';

  @override
  String get guildSettingsRolesNewRole => 'Новая роль';

  @override
  String get guildSettingsRolesDeleteRole => 'Удалить роль';

  @override
  String get guildSettingsRolesBackToRoles => 'Назад к ролям';

  @override
  String get guildSettingsBackToSettings => 'Назад к настройкам';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Редактировать \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Настроить параметры и разрешения роли';

  @override
  String get guildSettingsRolesDisplaySection => 'Отображение';

  @override
  String get guildSettingsRolesRoleName => 'Название роли';

  @override
  String get guildSettingsRolesRoleColor => 'Цвет роли';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Введите цвет (hex, rgb(), hsl() или название) или используйте палитру.';

  @override
  String get guildSettingsRolesShowSeparately => 'Показывать эту роль отдельно';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Показывает участников с этой ролью в отдельном разделе списка участников.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Разрешить упоминания для этой роли';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Участники с разрешением \"$permission\" всегда смогут упоминать роли, независимо от этой настройки.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Значок роли';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Загрузите изображение или выберите эмодзи. У участников показывается значок их самой высокой роли, у которой он есть.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Не менее $minimumSize, до $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Загрузить значок роли';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Текущий значок роли, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Текущий значок роли, загруженное изображение';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Выбрать эмодзи';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Загрузить изображение';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Удалить значок';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Анимированные значки не поддерживаются. Используйте статичное изображение.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Этот тип файлов не поддерживается. Поддерживаемые типы: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Не удалось загрузить это изображение. Попробуйте другое.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Так выглядят сообщения';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Значок роли, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Обрезать значок роли';

  @override
  String get roleIconCropSave => 'Сохранить значок';

  @override
  String get roleIconCropSkip => 'Пропустить обрезку';

  @override
  String get roleIconCropFailed =>
      'Не удалось обрезать значок. Повторите попытку.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Перетащите, чтобы изменить положение значка роли, и используйте колесико прокрутки или жест масштабирования. Рекомендуемый минимальный размер: $minimumWidth×$minimumHeight пикселей.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Используйте эту кнопку, чтобы быстро сбросить все разрешения.';

  @override
  String get guildSettingsRolesClearPermissions => 'Очистить разрешения';

  @override
  String get guildSettingsRolesPermissionsSection => 'Разрешения';

  @override
  String get guildSettingsRolesSearchPermissions => 'Поиск разрешений';

  @override
  String get guildSettingsRolesDenseLayout => 'Компактный вид';

  @override
  String get guildSettingsRolesComfyLayout => 'Просторный вид';

  @override
  String get guildSettingsRolesSingleColumn => 'Одна колонка';

  @override
  String get guildSettingsRolesTwoColumns => 'Две колонки';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Разрешения не найдены';

  @override
  String get guildSettingsRolesHoistOrder => 'Порядок отображения';

  @override
  String get guildSettingsRolesResetHoistOrder =>
      'Вернуть порядок по умолчанию';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Перетаскивайте роли, чтобы изменить порядок их отображения в списке участников.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Нет отдельно отображаемых ролей. Чтобы увидеть роль здесь, включите для неё параметр «Показывать эту роль отдельно».';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Чтобы изменить эти разрешения, вам нужно разрешение \"$permission\".';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Вы не можете редактировать роль, которая равна вашей высшей роли или выше неё';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Вы не можете предоставить разрешение, которого у вас нет';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Вы не можете удалить это разрешение, потому что оно будет удалено у вас';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Роли успешно обновлены';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Роль успешно создана';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Роль успешно удалена';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Порядок отображения сброшен до стандартного';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Требуется название роли';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Присвойте роли имя, прежде чем сохранять.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Не удалось создать роль';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Не удалось обновить роли';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Не удалось удалить роль';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '«$name» не удалось удалить. Попробуйте снова.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Не удалось сбросить порядок отображения';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Повторите попытку позже.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Вы уверены, что хотите удалить роль $name? Участники с этой ролью больше не будут ее иметь.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Всё сообщество';

  @override
  String get permissionCategoryMessagesMedia => 'Сообщения и медиа';

  @override
  String get permissionCategoryModeration => 'Модерация';

  @override
  String get permissionCategoryChannelAccess => 'Доступ к каналам';

  @override
  String get permissionCategoryChannelManagement => 'Управление каналами';

  @override
  String get permissionCategoryAudioVideo => 'Аудио и видео';

  @override
  String get permissionAdministrator => 'Администратор';

  @override
  String get permissionAdministratorDescription =>
      'Предоставляет все разрешения и обходит ограничения канала. Крайне рискованно.';

  @override
  String get permissionViewActivityLog => 'Просмотр журнала действий';

  @override
  String get permissionViewActivityLogDescription =>
      'Просмотр журнала действий сообщества, включая изменения и действия модерации.';

  @override
  String get permissionManageCommunity => 'Управление сообществом';

  @override
  String get permissionManageCommunityDescription =>
      'Изменять общие настройки: название, описание и значок.';

  @override
  String get permissionManageRoles => 'Управление ролями';

  @override
  String get permissionManageRolesDescription =>
      'Создавать, изменять или удалять роли ниже вашей высшей роли. Также позволяет изменять переопределения разрешений в каналах.';

  @override
  String get permissionManageChannels => 'Управление каналами';

  @override
  String get permissionManageChannel => 'Управление каналом';

  @override
  String get permissionManageChannelDescription =>
      'Переименовать и изменить настройки канала.';

  @override
  String get permissionManagePermissions => 'Управление разрешениями';

  @override
  String get permissionManagePermissionsDescription =>
      'Изменять переопределения разрешений для ролей и участников в этом канале.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Создавать, изменять или удалять вебхуки для этого канала.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Просматривать список участников этого канала.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Управляйте ссылками-приглашениями для этого канала.';

  @override
  String get permissionOverwriteDeny => 'Отклонить';

  @override
  String get permissionOverwriteInherit => 'Нейтрально (наследовать)';

  @override
  String get permissionOverwriteAllow => 'Разрешить';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Используйте эти кнопки, чтобы быстро настроить все разрешения.';

  @override
  String get permissionManageChannelsDescription =>
      'Создавать, изменять или удалять каналы и категории.';

  @override
  String get permissionKickMembers => 'Исключать участников';

  @override
  String get permissionBanMembers => 'Банить участников';

  @override
  String get permissionCreateInviteLinks => 'Создавать ссылки-приглашения';

  @override
  String get permissionChangeOwnNickname => 'Изменить свой никнейм';

  @override
  String get permissionChangeOwnNicknameDescription => 'Изменить свой никнейм.';

  @override
  String get permissionManageNicknames => 'Управление никнеймами';

  @override
  String get permissionManageNicknamesDescription =>
      'Изменять никнеймы других участников.';

  @override
  String get permissionCreateEmojiStickers => 'Создавать эмодзи и стикеры';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Загружать новые эмодзи и стикеры, а также управлять своими творениями.';

  @override
  String get permissionManageEmojiStickers => 'Управление эмодзи и стикерами';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Изменять или удалять эмодзи и стикеры, созданные другими участниками.';

  @override
  String get permissionManageWebhooks => 'Управление вебхуками';

  @override
  String get permissionManageWebhooksDescription =>
      'Создавать, изменять или удалять вебхуки.';

  @override
  String get permissionSendMessages => 'Отправлять сообщения';

  @override
  String get permissionSendTtsMessages => 'Отправлять сообщения TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Отправлять сообщения голосом.';

  @override
  String get permissionManageMessages => 'Управление сообщениями';

  @override
  String get permissionManageMessagesDescription =>
      'Удалять сообщения других участников. Закрепление настраивается отдельно.';

  @override
  String get permissionPinMessages => 'Закреплять сообщения';

  @override
  String get permissionEmbedLinks => 'Встраивать ссылки';

  @override
  String get permissionAttachFiles => 'Прикреплять файлы';

  @override
  String get permissionMentionEveryone => 'Используйте @everyone/@here и @роль';

  @override
  String get permissionMentionEveryoneDescription =>
      'Упоминать всех или любую роль (даже если роль не отмечена как «упоминаемая»).';

  @override
  String get permissionUseExternalEmoji => 'Использовать внешние эмодзи';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Использовать эмодзи из других сообществ.';

  @override
  String get permissionUseExternalStickers => 'Использовать внешние стикеры';

  @override
  String get permissionAddReactions => 'Добавлять реакции';

  @override
  String get permissionAddReactionsDescription =>
      'Добавляйте новые реакции к сообщениям.';

  @override
  String get permissionBypassSlowmode => 'Обход медленного режима';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Игнорировать ограничения на частоту отправки сообщений в каналах.';

  @override
  String get permissionTimeOutMembers => 'Отправлять участников в тайм-аут';

  @override
  String get permissionTimeOutMembersDescription =>
      'Запретить участникам отправлять сообщения, ставить реакции и подключаться к голосовым каналам на определённое время.';

  @override
  String get permissionViewChannel => 'Просмотр канала';

  @override
  String get permissionViewChannelMembers => 'Просмотр участников канала';

  @override
  String get permissionViewChannelMembersDescription =>
      'Просматривать список участников каналов в этом сообществе.';

  @override
  String get permissionConnect => 'Подключиться';

  @override
  String get permissionSpeak => 'Говорить';

  @override
  String get permissionStreamVideo => 'Транслировать видео';

  @override
  String get permissionUseVoiceActivity => 'Использовать активацию голосом';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Без этого разрешения будет работать только режим «Нажми и говори».';

  @override
  String get permissionPrioritySpeaker => 'Приоритетный голос';

  @override
  String get permissionMuteMembers => 'Отключать микрофон участникам';

  @override
  String get permissionDeafenMembers => 'Отключать звук участникам';

  @override
  String get permissionMoveMembers => 'Перемещать участников';

  @override
  String get permissionMoveMembersDescription =>
      'Перетаскивайте участников между каналами, к которым у них есть доступ.';

  @override
  String get permissionSetVoiceRegion => 'Изменение голосового региона';

  @override
  String get permissionManageThreads => 'Управлять ветками';

  @override
  String get permissionManageThreadsDescription =>
      'Переименовывать, архивировать, блокировать и удалять ветки, настраивать в них медленный режим и просматривать приватные ветки.';

  @override
  String get permissionCreatePublicThreads => 'Создавать публичные ветки';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Создавать ветки, которые видят все, кто может просматривать канал.';

  @override
  String get permissionCreatePrivateThreads => 'Создавать приватные ветки';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Создавать ветки только по приглашению.';

  @override
  String get permissionSendMessagesInThreads => 'Отправлять сообщения в ветках';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Отправлять сообщения в ветках и публикациях форума.';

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
  String get threadErrorArchived => 'Эта ветка закрыта.';

  @override
  String get threadErrorLocked =>
      'Эта ветка заблокирована. Писать в ней или снова открыть ее могут только модераторы.';

  @override
  String get threadErrorAlreadyCreated => 'Для этого сообщения уже есть ветка.';

  @override
  String get threadErrorMaxActiveThreads =>
      'В этом сообществе достигнут лимит активных веток.';

  @override
  String get threadErrorMaxMembers =>
      'В этой ветке достигнут лимит участников.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'В этом форуме можно закрепить только одну публикацию.';

  @override
  String get threadErrorMaxForumTags =>
      'В форуме может быть не более 20 тегов.';

  @override
  String get threadErrorTagNamesUnique =>
      'Названия тегов должны быть уникальными.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Прежде чем требовать теги, добавьте тег, который могут использовать все.';

  @override
  String get threadErrorTagRequired =>
      'Выберите хотя бы один тег для этой публикации.';

  @override
  String get threadErrorUnknownTag =>
      'Один из выбранных тегов больше не существует.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Эти настройки уведомлений недопустимы для ветки.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Публикации ещё индексируются. Попробуйте чуть позже.';

  @override
  String get threadErrorInvalidChannelType =>
      'Это действие недоступно в этом канале.';

  @override
  String get threadCreate => 'Создать ветку';

  @override
  String get threadName => 'Название ветки';

  @override
  String get threadNameRequired => 'Укажите название ветки.';

  @override
  String get threadNewThreadPlaceholder => 'Новая ветка';

  @override
  String get threadPrivate => 'Приватная ветка';

  @override
  String get threadPrivateDescription =>
      'Эту ветку видят только приглашённые вами участники и модераторы.';

  @override
  String get threadStarterMessage => 'Сообщение';

  @override
  String get threadStarterMessagePlaceholder =>
      'Введите сообщение, чтобы начать беседу!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Вы сможете создать еще одну ветку через $seconds секунды.',
      many: 'Вы сможете создать еще одну ветку через $seconds секунд.',
      few: 'Вы сможете создать еще одну ветку через $seconds секунды.',
      one: 'Вы сможете создать еще одну ветку через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Не удалось создать ветку: $detail';
  }

  @override
  String get threadBrowserTitle => 'Ветки';

  @override
  String get threadBrowserActive => 'Активные';

  @override
  String get threadBrowserArchived => 'Закрытые';

  @override
  String get threadBrowserJoined => 'Вы участвуете';

  @override
  String get threadBrowserOtherActive => 'Другие активные ветки';

  @override
  String get threadBrowserPublic => 'Публичные ветки';

  @override
  String get threadBrowserPrivate => 'Приватные ветки';

  @override
  String get threadBrowserEmpty =>
      'Веток нет. Ветка — это временный текстовый канал, который помогает не отвлекаться от обсуждения.';

  @override
  String get threadBrowserArchivedEmpty => 'Закрытых веток нет.';

  @override
  String get threadBrowserLoadMore => 'Загрузить ещё';

  @override
  String get threadBrowserSearch => 'Поиск веток';

  @override
  String get threadBrowserSearchEmpty => 'Подходящих веток нет';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Попробуйте другое название или проверьте другую вкладку.';

  @override
  String get threadBrowserSearchFailed =>
      'Не удалось выполнить поиск по веткам. Попробуйте позже.';

  @override
  String get threadBrowserSearchIndexing =>
      'Поиск в этом сообществе ещё готовится. Скоро попробуем снова...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения',
      many: '$count сообщений',
      few: '$count сообщения',
      one: '$count сообщение',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Некоторые упомянутые роли не были добавлены в эту ветку.';

  @override
  String get threadMembers => 'Участники ветки';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'К этой ветке пока никто не присоединился.';

  @override
  String threadRemoveMember(String name) {
    return 'Удалить $name из ветки';
  }

  @override
  String get threadJoin => 'Присоединиться к ветке';

  @override
  String get threadLeave => 'Покинуть ветку';

  @override
  String get threadJoinNotice =>
      'Присоединитесь к этой ветке, чтобы видеть её в списке каналов и получать уведомления.';

  @override
  String get threadArchivedNotice =>
      'Эта ветка закрыта. Отправка сообщения снова откроет её.';

  @override
  String get threadLockedNotice =>
      'Эта ветка заблокирована. Писать в ней могут только модераторы.';

  @override
  String get threadArchive => 'Закрыть ветку';

  @override
  String get threadUnarchive => 'Снова открыть ветку';

  @override
  String get threadLock => 'Заблокировать ветку';

  @override
  String get threadUnlock => 'Разблокировать ветку';

  @override
  String get threadDelete => 'Удалить ветку';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Вы уверены, что хотите удалить $threadName? Это действие нельзя будет отменить.';
  }

  @override
  String get threadDeleted => 'Ветка удалена';

  @override
  String get threadMarkAsRead => 'Отметить как прочитанное';

  @override
  String get threadMute => 'Отключить уведомления в ветке';

  @override
  String get threadUnmute => 'Включить уведомления в ветке';

  @override
  String get threadMuted => 'Уведомления ветки отключены';

  @override
  String get threadUnmuted => 'Уведомления ветки включены';

  @override
  String get threadNotificationSettings => 'Настройки уведомлений';

  @override
  String get threadNotificationParentDefault =>
      'Использовать настройки канала по умолчанию';

  @override
  String get threadCopyLink => 'Скопировать ссылку';

  @override
  String get threadCopyId => 'Скопировать ID ветки';

  @override
  String get threadMoreOptions => 'Другие действия';

  @override
  String get threadSettings => 'Настройки ветки';

  @override
  String get threadSettingsSaved => 'Настройки ветки сохранены';

  @override
  String get threadAutoArchive => 'Скрывать после бездействия';

  @override
  String get threadAutoArchiveDescription =>
      'Ветка перестает отображаться в списке каналов после такого периода бездействия.';

  @override
  String get threadDefaultAutoArchive =>
      'Скрывать после бездействия по умолчанию';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Новые ветки перестают отображаться в списке каналов после такого периода бездействия.';

  @override
  String get threadDefaultSlowmode => 'Медленный режим веток по умолчанию';

  @override
  String get threadAutoArchiveOneHour => '1 час';

  @override
  String get threadAutoArchiveOneDay => '24 часа';

  @override
  String get threadAutoArchiveThreeDays => '3 дня';

  @override
  String get threadAutoArchiveOneWeek => '1 неделя';

  @override
  String get threadInvitable => 'Разрешить приглашать всем';

  @override
  String get threadInvitableDescription =>
      'Участники этой приватной ветки могут добавлять других людей.';

  @override
  String threadStartedBy(String name) {
    return 'Автор: $name';
  }

  @override
  String get threadStarterDeleted => 'Исходное сообщение было удалено.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username создал(а) ветку: $threadLink. Смотрите $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'все ветки';

  @override
  String get systemThreadCreatedThreadFallback => 'ветку';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username создал(а) ветку.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Пока нет пользовательских эмодзи.';

  @override
  String get guildSettingsStickersEmpty =>
      'Пока нет пользовательских стикеров.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Верификация участников';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Выберите, что должны иметь участники, прежде чем они смогут публиковать сообщения или писать личные сообщения другим участникам сообщества.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Участники с ролями могут обходить эти проверки. Для открытых сообществ рекомендуем включить верификацию.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Сообщества в разделе «Обзор» должны требовать как минимум подтвержденный адрес электронной почты. Пока ваше сообщество размещено в разделе «Обзор», выбрать «Нет» нельзя.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Контент для взрослых и предупреждения о контенте';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Настройте маркировку контента для взрослых и необязательные предупреждения о контенте для участников.';

  @override
  String get guildSettingsModerationMatureToggle => 'Контент для взрослых';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Отметьте это сообщество как содержащее контент для взрослых.';

  @override
  String get guildSettingsVerificationNone => 'Нет';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Проверка не требуется.';

  @override
  String get guildSettingsVerificationLow => 'Низкий';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Требуется подтвержденный адрес электронной почты.';

  @override
  String get guildSettingsVerificationMedium => 'Средний';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Требуется подтвержденный адрес электронной почты и учетная запись возрастом не менее 5 минут.';

  @override
  String get guildSettingsVerificationHigh => 'Высокий';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Всё то же, что и на среднем уровне, плюс членство в сообществе не менее 10 минут.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Отслеживайте действия модераторов в сообществе.';

  @override
  String get guildSettingsAuditLogEmpty => 'Пока нет записей';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Здесь будут отображаться действия модерации и изменения сообщества.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Все пользователи';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Все действия';

  @override
  String get guildSettingsAuditLogNoReason => 'Причина не указана.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Неизвестный пользователь';

  @override
  String get guildSettingsAuditLogReason => 'Причина';

  @override
  String get guildSettingsAuditLogSomeone => 'кто-то';

  @override
  String get guildSettingsAuditLogSomething => 'что-то';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'неизвестный объект';

  @override
  String get guildSettingsAuditLogNothing => 'ничего';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Неизвестный объект';

  @override
  String get auditLogActionGuildUpdate => 'Сообщество обновлено';

  @override
  String get auditLogActionChannelCreate => 'Канал создан';

  @override
  String get auditLogActionChannelUpdate => 'Канал обновлен';

  @override
  String get auditLogActionChannelDelete => 'Канал удалён';

  @override
  String get auditLogActionThreadCreate => 'Ветка создана';

  @override
  String get auditLogActionThreadUpdate => 'Ветка обновлена';

  @override
  String get auditLogActionThreadDelete => 'Ветка удалена';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Перезапись канала добавлена';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Перезапись канала обновлена';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Перезапись канала удалена';

  @override
  String get auditLogActionMemberKick => 'Участник исключен';

  @override
  String get auditLogActionMemberPrune => 'Участники удалены';

  @override
  String get auditLogActionMemberBanAdd => 'Участник забанен';

  @override
  String get auditLogActionMemberBanRemove => 'Участник разбанен';

  @override
  String get auditLogActionMemberUpdate => 'Участник изменен';

  @override
  String get auditLogActionMemberRoleUpdate => 'Роли участника обновлены';

  @override
  String get auditLogActionMemberMove => 'Участник перемещен';

  @override
  String get auditLogActionMemberDisconnect => 'Участник отключен';

  @override
  String get auditLogActionBotAdd => 'Бот добавлен';

  @override
  String get auditLogActionRoleCreate => 'Роль создана';

  @override
  String get auditLogActionRoleUpdate => 'Роль обновлена';

  @override
  String get auditLogActionRoleDelete => 'Роль удалена';

  @override
  String get auditLogActionInviteCreate => 'Приглашение создано';

  @override
  String get auditLogActionInviteUpdate => 'Приглашение обновлено';

  @override
  String get auditLogActionInviteDelete => 'Приглашение удалено';

  @override
  String get auditLogActionWebhookCreate => 'Вебхук создан';

  @override
  String get auditLogActionWebhookUpdate => 'Вебхук обновлён';

  @override
  String get auditLogActionWebhookDelete => 'Вебхук удалён';

  @override
  String get auditLogActionEmojiCreate => 'Эмодзи создан';

  @override
  String get auditLogActionEmojiUpdate => 'Эмодзи обновлён';

  @override
  String get auditLogActionEmojiDelete => 'Эмодзи удалён';

  @override
  String get auditLogActionStickerCreate => 'Стикер создан';

  @override
  String get auditLogActionStickerUpdate => 'Стикер обновлен';

  @override
  String get auditLogActionStickerDelete => 'Стикер удален';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Сообщение удалено';

  @override
  String get auditLogActionMessageBulkDelete => 'Сообщения удалены';

  @override
  String get auditLogActionMessagePin => 'Сообщение закреплено';

  @override
  String get auditLogActionMessageUnpin => 'Сообщение откреплено';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor обновил(а) настройки сообщества.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor создал(а) канал $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor обновил(а) канал $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor удалил(а) канал $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor создал(а) ветку $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor обновил(а) ветку $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor удалил(а) ветку $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor добавил(а) разрешения для канала $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor добавил(а) разрешения для канала $target в канале $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor обновил(а) разрешения для канала $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor обновил(а) разрешения для канала $target в канале $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor удалил(а) разрешения для канала $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor удалил(а) разрешения для канала $target в канале $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor исключил(а) $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor заблокировал(а) $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor разблокировал(а) $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor обновил(а) $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor обновил(а) роли для $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor удалил(а) неактивных участников.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor удалил(а) участников, неактивных в течение $days дней.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor переместил(а) $target в другой голосовой канал.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor переместил(а) $target в канал $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor отключил(а) $target от голосового канала.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor добавил(а) бота $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor создал(а) роль $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor обновил(а) роль $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor удалил(а) роль $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor создал(а) приглашение $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor создал(а) приглашение $target для канала $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor обновил(а) приглашение $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor обновил(а) приглашение $target для канала $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor удалил(а) приглашение $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor удалил(а) приглашение $target для канала $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor создал(а) вебхук $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor обновил(а) вебхук $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor удалил(а) вебхук $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor добавил(а) эмодзи $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor обновил(а) эмодзи $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor удалил(а) эмодзи $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor добавил(а) стикер $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor обновил(а) стикер $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor удалил(а) стикер $target.';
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
    return '$actor удалил(а) сообщение.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor удалил(а) сообщение в канале $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor удалил(а) несколько сообщений.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor удалил(а) $count сообщений.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor удалил(а) несколько сообщений в канале $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor удалил(а) $count сообщений в канале $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor закрепил(а) сообщение.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor закрепил(а) сообщение в канале $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor открепил(а) сообщение.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor открепил(а) сообщение в канале $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor выполнил(а) действие аудита над $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Обновлено $field с $oldValue на $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Установлено значение $field: $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Очищено поле $field (было $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Обновлено поле $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Сообщество переименовано в $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Значок сообщества обновлен.';

  @override
  String get auditLogChangePausedInvites => 'Приглашения приостановлены.';

  @override
  String get auditLogChangeResumedInvites => 'Приглашения возобновлены.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Откреплённый баннер включен.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Откреплённый баннер выключен.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Разрешены гибкие названия текстовых каналов.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Гибкие названия текстовых каналов больше не разрешены.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Корона владельца сообщества скрыта.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Корона владельца сообщества больше не скрыта.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Другим разрешено копировать эмодзи этого сообщества.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Другим больше не разрешено копировать эмодзи этого сообщества.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Другим разрешено копировать стикеры этого сообщества.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Другим больше не разрешено копировать стикеры этого сообщества.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Канал переименован в $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Тема очищена.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Тема обновлена: $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Включен контент для взрослых.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Контент для взрослых отключен.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Установлен никнейм: $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Удален никнейм $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Участник заглушен.';

  @override
  String get auditLogChangeUnmutedMember => 'Участник разглушен.';

  @override
  String get auditLogChangeDeafenedMember => 'Участник отключен от звука.';

  @override
  String get auditLogChangeUndeafenedMember => 'Участник включен в звук.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Добавлены роли: $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Удалены роли: $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Установлен значок роли: $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Изменён значок роли с $oldEmoji на $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Удален значок роли';

  @override
  String get auditLogChangeRoleIconSet =>
      'Установлен пользовательский значок роли';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Изменён пользовательский значок роли';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Удалён пользовательский значок роли';

  @override
  String auditLogOptionChannel(String value) {
    return 'Канал: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Сообщение: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Приглашен(а) $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count сообщений.',
      one: 'Удалено $count сообщение.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count участников.',
      one: 'Удален $count участник.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Это приглашение никогда не истечет.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Предоставляет временное членство.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Предоставляет постоянное членство.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Просматривайте вебхуки, настроенные для вашего сообщества, и управляйте ими.';

  @override
  String get guildSettingsWebhooksEmpty => 'Вебхуков нет';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'В этом сообществе пока нет веб-хуков. Перейдите в $channelSettingsPath, чтобы создать один.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Чтобы просматривать и редактировать веб-хуки для этого сообщества, вам нужно разрешение \"$permission\".';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Не удалось загрузить вебхуки';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Произошла ошибка при загрузке вебхуков. Повторите попытку.';

  @override
  String get guildSettingsWebhooksUpdated => 'Вебхуки обновлены';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Не удалось обновить вебхуки';

  @override
  String get guildSettingsUnknownChannel => 'Неизвестный канал';

  @override
  String get guildSettingsCopiedUrl => 'Ссылка скопирована в буфер обмена';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Разместите сообщество в разделе «Обзор», чтобы другие могли его найти и присоединиться.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Недостаточно участников';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      many: '$count участников',
      few: '$count участников',
      one: '$count участника',
    );
    return 'Чтобы разместить сообщество в разделе «Обзор», в нем должно быть не менее $_temp0.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Статус:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'В ожидании';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Одобрено';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Отклонено';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Удалено';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Ваше сообщество размещено в разделе «Обзор». Вы можете обновить данные карточки ниже или отозвать заявку, чтобы убрать его оттуда.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Ваша заявка находится на рассмотрении. Вы можете обновить данные объявления или отозвать заявку.';

  @override
  String get guildSettingsDiscoveryCategory => 'Категория';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Выберите категорию, которая лучше всего описывает ваше сообщество. Вы можете изменить ее в любое время.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Основной язык';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Язык, на котором говорит большинство участников вашего сообщества. По нему фильтруются результаты в разделе «Обзор».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Описание';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Опишите, чему посвящено ваше сообщество';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Требуется описание.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Описание должно быть не менее $minLength символов.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Описание должно быть не длиннее $maxLength символов.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Пользовательские теги';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'До $maxTags тегов помогут людям найти ваше сообщество. Они показываются, когда люди ищут в разделе «Обзор».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Добавьте тег и нажмите Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Добавить';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Удалить тег $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Не удалось добавить тег';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Теги должны содержать от 2 до $maxLength буквенно-цифровых символов.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Вы можете добавить не более $maxTags тегов.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Применить';

  @override
  String get guildSettingsDiscoverySave => 'Сохранить';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Отозвать';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Заявка в раздел «Обзор» отправлена';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Карточка в разделе «Обзор» обновлена';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Заявка в раздел «Обзор» отозвана';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Не удалось отозвать заявку';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Повторите попытку позже.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Поиск по имени пользователя или ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count участников';
  }

  @override
  String get guildMembersRecentTitle => 'Недавние участники';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Показано $displayedCount из $totalCount участников';
  }

  @override
  String get guildMembersSort => 'Сортировка';

  @override
  String get guildSettingsMembersSortNewest => 'Сначала новые';

  @override
  String get guildMembersSortOldest => 'Сначала старые';

  @override
  String get guildMembersColumnName => 'Название';

  @override
  String get guildMembersColumnMemberSince => 'Участник с';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'В $productName с';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Способ вступления';

  @override
  String get guildMembersColumnRoles => 'Роли';

  @override
  String get guildMembersFilterMemberSince => 'Фильтровать по дате вступления';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Фильтровать по дате создания аккаунта';

  @override
  String get guildMembersFilterJoinMethod =>
      'Фильтровать по способу присоединения';

  @override
  String get guildMembersFilterRoles => 'Фильтровать по ролям';

  @override
  String get guildMembersFilterAll => 'Все';

  @override
  String get guildMembersFilterPast1Hour => 'Последний час';

  @override
  String get guildMembersFilterPast24Hours => 'Последние 24 часа';

  @override
  String get guildMembersFilterPast7Days => 'Последние 7 дней';

  @override
  String get guildMembersFilterPast2Weeks => 'Последние 2 недели';

  @override
  String get guildMembersFilterPast3Weeks => 'Последние 3 недели';

  @override
  String get guildMembersFilterPast4Weeks => 'Последние 4 недели';

  @override
  String get guildMembersFilterPast3Months => 'Последние 3 месяца';

  @override
  String get guildMembersFilterCustomRange => 'Свой период...';

  @override
  String get guildMembersDateRangeTitle => 'Выбрать период';

  @override
  String get guildMembersDateAfter => 'После даты';

  @override
  String get guildMembersDateBefore => 'До даты';

  @override
  String get guildMembersClearAll => 'Сбросить все';

  @override
  String get guildMembersRowsPerPage => 'Строк на странице';

  @override
  String get guildMembersEmptySearch => 'По этому запросу никого не найдено.';

  @override
  String get guildMembersLoadError =>
      'Не удалось загрузить участников. Повторите попытку позже.';

  @override
  String get guildMembersIndexing => 'Индексируем участников…';

  @override
  String get guildMembersJoinSourceCreator => 'Создатель сообщества';

  @override
  String get guildMembersJoinSourceInvite => 'Пригласить';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Приглашение ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Пригласил(а) $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Короткая ссылка';

  @override
  String get guildMembersJoinSourceBotInvite => 'Приглашение бота';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Администратор платформы';

  @override
  String get guildMembersJoinSourceDiscovery => 'Обзор';

  @override
  String get guildMembersJoinMethodUnknown => 'Неизвестно';

  @override
  String get guildMembersCommunityOwner => 'Владелец сообщества';

  @override
  String get guildMembersViewAllRoles => 'Посмотреть все роли';

  @override
  String get guildMembersJoinedJustNow => 'Только что';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут назад',
      one: '1 минуту назад',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа назад',
      one: '1 час назад',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Участники';

  @override
  String get guildSettingsInvitesTitle => 'Приглашения';

  @override
  String get guildSettingsInvitesDescription =>
      'Посмотреть все приглашения в это сообщество. Чтобы создать новое приглашение, перейдите в канал и воспользуйтесь кнопкой приглашения.';

  @override
  String get guildSettingsInvitesEmpty => 'Нет ссылок-приглашений';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'В этом сообществе пока нет ссылок-приглашений. Перейдите в канал и создайте приглашение, чтобы пригласить людей.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Не удалось загрузить приглашения';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Произошла ошибка при загрузке приглашений. Повторите попытку.';

  @override
  String get guildSettingsInvitesTryAgain => 'Повторить';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Показывать дату создания вместо даты истечения';

  @override
  String get guildSettingsInvitesPauseInvites => 'Приостановить приглашения';

  @override
  String get guildSettingsInvitesEnableInvites => 'Включить приглашения';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Приостановить приглашения в это сообщество';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Включить приглашения для этого сообщества';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Приостановить приглашения? Новые пользователи не смогут присоединиться по ссылкам-приглашениям, пока вы их снова не включите. На существующих участниках это не отразится.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Включить приглашения? Пользователи снова смогут присоединяться к сообществу по ссылкам-приглашениям.';

  @override
  String get guildSettingsInvitesPause => 'Пауза';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Приглашения для этого сообщества приостановлены.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Приглашения приостановлены, так как $productName обнаружил возможный рейд. Новые пользователи пока не могут присоединиться.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Пригласивший:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Канал:';

  @override
  String get guildSettingsInvitesLabelCode => 'Код:';

  @override
  String get guildSettingsInvitesLabelUses => 'Число использований:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Создано:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Истекает:';

  @override
  String get guildSettingsInvitesUnknown => 'Неизвестно';

  @override
  String get guildSettingsInvitesNoCategory => 'Без категории';

  @override
  String get guildSettingsInvitesExpired => 'Истек срок действия';

  @override
  String get guildSettingsInvitesNever => 'Никогда';

  @override
  String get guildSettingsInvitesCopyLink => 'Скопировать ссылку-приглашение';

  @override
  String get guildSettingsInvitesRevoke => 'Отозвать приглашение';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Не удалось отозвать приглашение';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Ссылка всё ещё может работать. Повторите попытку чуть позже.';

  @override
  String get guildSettingsBansDescription =>
      'Просматривайте забаненных пользователей и управляйте ими.';

  @override
  String get guildSettingsBansSearchHint => 'Поиск по банам';

  @override
  String get guildSettingsBansEmpty => 'Нет заблокированных пользователей.';

  @override
  String get guildSettingsBanExpiresLabel => 'Истекает';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Не найдено ни одного бана по вашему запросу.';

  @override
  String get guildSettingsBanDetailsTitle => 'Подробности бана';

  @override
  String get guildSettingsBanViewDetails => 'Посмотреть детали';

  @override
  String get guildSettingsBannedOn => 'Дата бана';

  @override
  String get guildSettingsBannedBy => 'Кем забанен';

  @override
  String get guildSettingsRevokeBanTitle => 'Разбанить';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Вы уверены, что хотите отменить блокировку для $displayName? Он сможет снова присоединиться к сообществу.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Блокировка для $displayName отменена';
  }

  @override
  String get guildSettingsCommunitySettings => 'Настройки сообщества';

  @override
  String get guildSettingsDeleteCommunity => 'Удалить сообщество';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Вы уверены, что хотите удалить это сообщество? Это действие необратимо. Все каналы, сообщения и настройки будут удалены безвозвратно.';

  @override
  String get guildSettingsCommunityDeleted => 'Сообщество удалено';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Не удалось удалить это сообщество';

  @override
  String get guildSettingsCategoryExpressions => 'Выражения';

  @override
  String get guildSettingsCategoryCommunity => 'Сообщество';

  @override
  String get guildSettingsCategoryIntegrations => 'Интеграции';

  @override
  String get guildSettingsCategoryPeople => 'Люди';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Оформление';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Обновите значок, название, баннер и фон приглашения';

  @override
  String get guildSettingsOverviewBannerUpload => 'Загрузить баннер';

  @override
  String get guildSettingsOverviewIdleTitle => 'Настройки неактивности';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Настройте AFK-канал и время ожидания';

  @override
  String get guildSettingsOverviewSystemTitle => 'Система и приветствие';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Выберите назначение для системных и приветственных сообщений';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Уведомления по умолчанию';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'В сообществах, где более 250 участников, автоматически устанавливается режим уведомлений «Только упоминания». Ваши исходные настройки сохранятся и будут восстановлены, если число участников сообщества станет меньше 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Разрешить гибкие названия текстовых каналов';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Скрыть корону владельца сообщества';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Откреплённый баннер';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Показывает баннер в отдельном разделе под заголовком сообщества.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Загрузить значок';

  @override
  String get guildSettingsOverviewRemoveImage => 'Удалить';

  @override
  String get guildSettingsOverviewSplashTitle => 'Фон приглашения';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Фон чата';

  @override
  String get guildSettingsOverviewUploadBackground => 'Загрузить фон';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Без баннера сообщества';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Без фона приглашения';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Предпросмотр';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Посмотрите, как ваше приглашение выглядит для посетителей.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Названия текстовых каналов';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Корона владельца сообщества';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Настройте, будет ли значок короны отображаться рядом с владельцем сообщества';

  @override
  String get guildSettingsSplashCardAlignment => 'Выравнивание карточки';

  @override
  String get guildSettingsSplashAlignmentCenter => 'По центру';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Слева';

  @override
  String get guildSettingsSplashAlignmentRight => 'Справа';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Применяется только на широких экранах.';

  @override
  String get permissionReadMessageHistory => 'Читать историю сообщений';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Изменить, что могут видеть пользователи без \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Используйте отдельное окно для установки даты среза истории сообщений для участников, у которых нет разрешения $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Настроить порог истории сообщений';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Порог истории сообщений';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Включить порог истории сообщений';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Дата отсчёта';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Участники без разрешения «Читать историю сообщений» смогут просматривать сообщения, отправленные после этой даты.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Порог истории сообщений обновлен';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Разрешить заглавные буквы и пробелы в названиях текстовых каналов. Если отключено, названия будут только строчными с дефисами и подчеркиваниями.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Скрывает значок короны рядом с владельцем сообщества на всех поверхностях.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Анимированные значки требуют функции сообщества «Анимированный значок».';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Анимированные баннеры требуют функции сообщества «Анимированный баннер».';

  @override
  String get guildSettingsAfkChannel => 'AFK-канал';

  @override
  String get guildSettingsAfkChannelHint =>
      'Перемещать участников в этот канал, когда они неактивны.';

  @override
  String get guildSettingsNoAfkChannel => 'Нет AFK-канала';

  @override
  String get guildSettingsAfkTimeout => 'Время ожидания неактивности';

  @override
  String get guildSettingsAfkTimeout1Min => '1 минута';

  @override
  String get guildSettingsAfkTimeout5Min => '5 минут';

  @override
  String get guildSettingsAfkTimeout15Min => '15 минут';

  @override
  String get guildSettingsAfkTimeout30Min => '30 минут';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 час';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get guildSettingsSystemChannel => 'Канал назначения';

  @override
  String get guildSettingsSystemChannelHint =>
      'Приветственные и системные сообщения будут появляться здесь.';

  @override
  String get guildSettingsNoSystemChannel => 'Нет системного канала';

  @override
  String get guildSettingsHideJoinMessages =>
      'Скрыть сообщения о присоединении';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Подавляет сообщения о входе в целевой канал.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Настройки уведомлений по умолчанию';

  @override
  String get guildSettingsNotificationsAll => 'Все сообщения';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Уведомлять обо всех сообщениях';

  @override
  String get guildSettingsNotificationsMentions => 'Только упоминания';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Уведомлять только об упоминаниях';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Макс. 10 МБ. Минимум: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Макс. 10 МБ. Минимум: 960×540px (16:9). Отображается во встраиваемых приглашениях в чате.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Фильтрация контента';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Автоматически проверять сообщения на наличие откровенного контента в каналах без отметки «контент для взрослых».';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Сообщества в разделе «Обзор» обязаны проверять сообщения всех участников. Пока ваше сообщество размещено в разделе «Обзор», этот параметр изменить нельзя.';

  @override
  String get guildSettingsContentFilterOff => 'Выкл';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Сообщество модерирует себя само';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Фильтровать участников без ролей';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Рекомендуется для большинства сообществ';

  @override
  String get guildSettingsContentFilterAll => 'Фильтровать всех';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Максимальная защита для семейных чатов';

  @override
  String get guildSettingsContentWarningToggle =>
      'Показывать предупреждение о контенте';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Включает запрос согласия перед входом в любой канал.';

  @override
  String get guildSettingsContentWarningText =>
      'Пользовательский текст предупреждения';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Содержит деликатный контент.';

  @override
  String get guildSettingsModeration2faTitle => 'Требование 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Требовать двухфакторную аутентификацию для модераторов, прежде чем они смогут банить, исключать, временно блокировать или удалять сообщения.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Требовать 2FA для действий модерации';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Включите двухфакторную аутентификацию, чтобы изменить эту настройку';

  @override
  String get guildSettingsEmojiSearchHint => 'Поиск эмодзи';

  @override
  String get guildSettingsEmojiUploadTitle => 'Загрузить эмодзи';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Слоты для эмодзи';

  @override
  String get guildSettingsEmojiDropZone => 'Перетащите файлы эмодзи сюда';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Не удалось загрузить эмодзи. Повторите попытку позже.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Не найдено эмодзи по вашему запросу.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Вы достигли максимального количества эмодзи. Удалите некоторые из существующих эмодзи, чтобы освободить место.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Названия эмодзи должны содержать как минимум 2 символа и могут использовать буквы, цифры и знаки подчеркивания. Размер эмодзи должен быть менее $maxSize. Статические изображения автоматически изменяются до размера 128x128 пикселей и сжимаются. Анимированные эмодзи и SVG должны уже соответствовать этим требованиям.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Некоторые эмодзи не удалось добавить';

  @override
  String get guildSettingsEmojiRenameTitle => 'Переименовать эмодзи';

  @override
  String get guildSettingsEmojiRenameHint =>
      'От 2 до 32 символов, буквы, цифры, нижнее подчеркивание.';

  @override
  String get guildSettingsEmojiColumnName => 'Название';

  @override
  String get guildSettingsEmojiColumnUploader => 'Кем загружено';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Удалить эмодзи';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Удалить эмодзи :$name:? Это действие нельзя будет отменить.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Удалить этот эмодзи из хранилища и CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Название эмодзи должно содержать не менее 2 символов';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Название эмодзи не может быть длиннее 32 символов';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Недопустимое имя эмодзи';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Не удалось переименовать эмодзи';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'Не удалось удалить эмодзи';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Разрешить другим копировать ваши эмодзи';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Если включено, участники других сообществ смогут использовать ярлык \"Клонировать\" в приложении для ваших эмодзи. Это не помешает им сохранить изображение и загрузить его самостоятельно.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Разрешить другим клонировать ваши стикеры';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Если включено, участники других сообществ смогут использовать внутриигровую кнопку \"Клонировать\" для ваших стикеров. Это не помешает им сохранить изображение и загрузить его самостоятельно.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Только участники с разрешением \"$permission\" могут это изменить.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Не удалось обновить настройку клонирования эмодзи';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Не удалось обновить настройку клонирования стикеров';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Неанимированные эмодзи ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Анимированные эмодзи ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Поиск стикеров';

  @override
  String get guildSettingsStickerSlotsTitle => 'Слоты для стикеров';

  @override
  String get guildSettingsStickerUploadTitle => 'Загрузить стикер';

  @override
  String get guildSettingsStickerDropZone =>
      'Перетащите сюда файл стикера (по одному)';

  @override
  String get guildSettingsStickerDensity => 'Плотность стикеров';

  @override
  String get guildSettingsStickerDensityCozy => 'Уютный';

  @override
  String get guildSettingsStickerDensityCompact => 'Компактный';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Не удалось загрузить стикеры';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Произошла ошибка при загрузке стикеров. Попробуйте ещё раз.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Стикеры по вашему запросу не найдены.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Вы достигли максимального количества стикеров. Удалите некоторые из существующих стикеров, чтобы освободить место.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Стикеры сохраняются в размере 320x320 пикселей и должны быть меньше $maxSize. Статические изображения автоматически масштабируются и сжимаются. Анимированные стикеры и SVG должны сразу укладываться в этот лимит.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Добавить стикер';

  @override
  String get guildSettingsStickerEditTitle => 'Изменить стикер';

  @override
  String get guildSettingsStickerNameLabel => 'Название';

  @override
  String get guildSettingsStickerNameHint => 'Мой классный стикер';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Описание';

  @override
  String get guildSettingsStickerDescriptionHint => 'Опишите стикер';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Теги ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Добавить тег';

  @override
  String get guildSettingsStickerTagAdd => 'Добавить';

  @override
  String get guildSettingsStickerNameRequired => 'Укажите название';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Название должно содержать не менее 2 символов';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Имя должно быть не длиннее 30 символов';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Описание должно быть не более 500 символов';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Не удалось создать стикер';

  @override
  String get guildSettingsStickerDeleteTitle => 'Удалить стикер';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Удалить «$name»? Это действие нельзя отменить.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Удалить этот стикер из хранилища и CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Не удалось удалить стикер';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Чтобы создать вебхук, откройте $channelSettingsPath. Вы можете редактировать и упорядочивать все существующие вебхуки здесь.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Забаненные пользователи';

  @override
  String get guildSettingsInvitesTableInviter => 'Пригласивший';

  @override
  String get guildSettingsInvitesTableChannel => 'Канал';

  @override
  String get guildSettingsInvitesTableCode => 'Код';

  @override
  String get guildSettingsInvitesTableUses => 'Число использований';

  @override
  String get guildSettingsInvitesTableCreated => 'Создано';

  @override
  String get guildSettingsInvitesTableExpires => 'Истекает';

  @override
  String get guildSettingsAuditLogFilterUser => 'Фильтр по пользователю';

  @override
  String get guildSettingsAuditLogFilterAction => 'Фильтр по действию';

  @override
  String get createDm => 'Создать личный чат';

  @override
  String get createGroupDm => 'Создать групповой чат';

  @override
  String get createDmNewMessage => 'Новое сообщение';

  @override
  String get createDmSelectFriends => 'Выбрать друзей';

  @override
  String get createDmChooseFriendsSubtitle => 'Выберите друзей для переписки.';

  @override
  String get createDmSearchFriends => 'Поиск друзей';

  @override
  String get createDmNoFriendsFound => 'Друзья не найдены';

  @override
  String get createDmNoFriendsYet => 'У вас пока нет друзей';

  @override
  String get createDmClaimToStartDms =>
      'Подтвердите аккаунт, чтобы начинать личные чаты.';

  @override
  String get createDmVerifyToStartDms =>
      'Подтвердите почту, чтобы начинать личные чаты.';

  @override
  String get createDmVerifyYourEmail => 'Подтвердите почту';

  @override
  String get createDmNewGroup => 'Новая группа';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Создать новую группу с $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Подтвердите новую группу';

  @override
  String get createDmCreateNewGroup => 'Создать новую группу';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Удалить $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'У вас уже есть группа с этими пользователями. Вы действительно хотите создать новую? Это тоже нормально!';

  @override
  String get createDmNoActivityYet => 'Пока нет активности';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Некоторых пользователей нельзя добавить';

  @override
  String get createDmCreateWithoutThem => 'Создать без них';

  @override
  String get createDmUnaddableIntro =>
      'Этих людей нельзя добавить в групповой чат:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Создать групповой DM с оставшимися $count участниками и пропустить остальных?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Не осталось получателей для создания группового чата.';

  @override
  String get createDmUnaddableUserNotFound => 'Пользователь не найден';

  @override
  String get createDmUnaddableBlocked =>
      'Вы не можете отправить сообщение этому пользователю';

  @override
  String get createDmUnaddableNotFriends => 'Не в списке друзей';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Нельзя добавить в групповые чаты';

  @override
  String get dmListMessagesTitle => 'Сообщения';

  @override
  String get dmListDirectMessagesTitle => 'Личные сообщения';

  @override
  String get dmListFriendsButton => 'Друзья';

  @override
  String get keybindsSearchShortcuts => 'Поиск сочетаний клавиш';

  @override
  String get keybindSectionDefaults => 'По умолчанию';

  @override
  String get keybindSectionMessages => 'Сообщения';

  @override
  String get keybindSectionNavigation => 'Навигация';

  @override
  String get keybindSectionDragAndDrop => 'Перетаскивание';

  @override
  String get keybindSectionChat => 'Чат';

  @override
  String get keybindSectionVoiceAndVideo => 'Аудио и видео';

  @override
  String get keybindSectionMisc => 'Разное';

  @override
  String get keybindActionShowShortcutsList => 'Показать список быстрых клавиш';

  @override
  String get keybindActionCopyText => 'Скопировать текст';

  @override
  String get keybindActionMarkUnread => 'Отметить как непрочитанное';

  @override
  String get keybindActionFocusTextarea => 'Перейти к полю ввода';

  @override
  String get keybindActionSwitchCommunities =>
      'Переключаться между сообществами';

  @override
  String get keybindActionSwitchChannels => 'Переключаться между каналами';

  @override
  String get keybindActionHistoryBack =>
      'Перейти к предыдущему каналу в истории просмотров';

  @override
  String get keybindActionHistoryForward =>
      'Перейти к следующему каналу в истории просмотров';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Переключиться между непрочитанными каналами';

  @override
  String get keybindActionJumpMentionChannels =>
      'Переключиться между непрочитанными каналами с упоминаниями';

  @override
  String get keybindActionJumpCurrentCall => 'Перейти к текущему звонку';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Переключиться между последним сообществом и личными сообщениями';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Переключиться на предыдущее сообщество или личные чаты';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Переключиться на следующее сообщество или личные чаты';

  @override
  String get keybindActionGoToDms => 'Перейти в личные сообщения';

  @override
  String get keybindActionGoToFirstCommunity => 'Перейти к первому сообществу';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Перейти ко второму сообществу';

  @override
  String get keybindActionGoToThirdCommunity => 'Перейти к третьему сообществу';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Перейти к четвёртому сообществу';

  @override
  String get keybindActionGoToFifthCommunity => 'Перейти к пятому сообществу';

  @override
  String get keybindActionGoToSixthCommunity => 'Перейти к шестому сообществу';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Перейти к седьмому сообществу';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Перейти к восьмому сообществу';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Открыть/закрыть быстрый переход';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Создать сообщество или присоединиться к нему';

  @override
  String get keybindActionStartDragAndDrop => 'Начать перетаскивание';

  @override
  String get keybindActionMove => 'Переместить';

  @override
  String get keybindActionDropItem => 'Отпустить элемент';

  @override
  String get keybindActionCancel => 'Отмена';

  @override
  String get keybindActionMarkCommunityRead =>
      'Отметить сообщество как прочитанное';

  @override
  String get keybindActionMarkChannelRead => 'Отметить канал как прочитанный';

  @override
  String get keybindActionStartGroupDm => 'Создать групповой чат';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Показать/скрыть закреплённые сообщения';

  @override
  String get keybindActionToggleInbox => 'Открыть/закрыть входящие';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Отметить верхний канал входящих как прочитанный';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Отметить все каналы входящих как прочитанные';

  @override
  String get keybindActionToggleMemberList =>
      'Показать/скрыть список участников или голосовой чат';

  @override
  String get keybindActionToggleEmojiPicker => 'Открыть/закрыть панель эмодзи';

  @override
  String get keybindActionToggleGifPicker => 'Открыть/закрыть панель GIF';

  @override
  String get keybindActionToggleStickerPicker => 'Открыть/закрыть стикеры';

  @override
  String get keybindActionScrollChatUp => 'Прокрутить чат вверх';

  @override
  String get keybindActionScrollChatDown => 'Прокрутить чат вниз';

  @override
  String get keybindActionJumpOldestUnread =>
      'Перейти к самому старому непрочитанному сообщению';

  @override
  String get keybindActionFocusComposer => 'Перейти к полю ввода';

  @override
  String get keybindActionUploadFile => 'Загрузить файл';

  @override
  String get keybindActionCopyChannelLink => 'Скопировать ссылку на канал';

  @override
  String get keybindActionSendVoiceMessage => 'Отправить голосовое сообщение';

  @override
  String get keybindActionAnswerCall => 'Ответить на входящий звонок';

  @override
  String get keybindActionDeclineCall => 'Отклонить входящий звонок';

  @override
  String get keybindActionStartDmCall =>
      'Начать звонок в личном или групповом чате';

  @override
  String get keybindActionToggleSoundboard => 'Открыть/закрыть саундборд';

  @override
  String get keybindActionToggleCompactCallView =>
      'Развернуть или свернуть компактный вид звонка';

  @override
  String get keybindActionPushToTalkPriority => 'Нажми и говори (приоритет)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Приоритет голосовой активности';

  @override
  String get keybindActionOpenHelp => 'Открыть справку';

  @override
  String get keybindActionSearchMessages => 'Искать сообщения';

  @override
  String get keybindActionOpenContextMenu => 'Открыть контекстное меню';

  @override
  String get keybindActionOpenSettings => 'Открыть настройки';

  @override
  String get keybindActionOpenThemeStudio =>
      'Открыть всплывающее окно студии тем';

  @override
  String get keybindActionZoomIn => 'Увеличить';

  @override
  String get keybindActionZoomOut => 'Уменьшить';

  @override
  String get keybindActionZoomReset => 'Сбросить масштаб';

  @override
  String get clipboardPasteFailed =>
      'Не удалось вставить. Буфер обмена пуст или заблокирован для этого приложения.';

  @override
  String get homeQuickActionDms => 'Личные сообщения';

  @override
  String get assistantNeedsLogin =>
      'Сначала откройте Fluxer и войдите в систему.';

  @override
  String get assistantNotInVoice => 'Вы не участвуете в звонке.';

  @override
  String get assistantNotFound => 'Fluxer не удалось найти это.';

  @override
  String get assistantDmsDisabled =>
      'Личные сообщения отключены в этом экземпляре.';

  @override
  String get assistantFailed => 'Fluxer не смог выполнить это.';

  @override
  String get assistantOkMuted => 'Микрофон выключен.';

  @override
  String get assistantOkUnmuted => 'Микрофон включён.';

  @override
  String get assistantOkLeftVoice => 'Вы покинули голосовой канал.';

  @override
  String get assistantOkJoinedVoice => 'Подключаюсь к голосовому каналу.';

  @override
  String get assistantOkStartedCall => 'Начинаю звонок.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Статус изменён на «$status».';
  }

  @override
  String get assistantOkOpened => 'Открываю Fluxer.';

  @override
  String get assistantOkMessageSent => 'Сообщение отправлено.';

  @override
  String get assistantOkCustomStatusSet => 'Свой статус обновлен.';

  @override
  String get assistantOkCustomStatusCleared => 'Свой статус очищен.';

  @override
  String get guildNavbarAnnouncementChannel => 'Канал объявлений';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Публикуйте обновления, на которые другие сообщества могут подписаться в своих каналах';

  @override
  String get channelDetailsAnnouncementChannel => 'Канал объявлений';

  @override
  String get channelSettingsAnnouncementChannel => 'Канал объявлений';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Позволяет другим сообществам подписаться на этот канал и получать копии ваших публикаций.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Перестать быть каналом объявлений?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count канала подписаны на этот канал. Если преобразовать его в текстовый канал, эти подписки будут отменены.',
      many:
          '$count каналов подписаны на этот канал. Если преобразовать его в текстовый канал, эти подписки будут отменены.',
      few:
          '$count канала подписаны на этот канал. Если преобразовать его в текстовый канал, эти подписки будут отменены.',
      one:
          '$count канал подписан на этот канал. Если преобразовать его в текстовый канал, эта подписка будет отменена.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Если преобразовать этот канал в текстовый, все подписки других каналов на него будут отменены.';

  @override
  String get channelSettingsConvertChannel => 'Преобразовать';

  @override
  String get channelSettingsConvertFailed =>
      'Не удалось преобразовать этот канал';

  @override
  String get channelSettingsChannelHasFollowers =>
      'На этот канал всё ещё подписаны другие каналы. Удалите эти подписки, прежде чем преобразовывать канал.';

  @override
  String get channelMenuFollow => 'Подписаться на канал';

  @override
  String get channelFollowTitle => 'Подписаться на этот канал';

  @override
  String get channelFollowBody =>
      'Выберите, куда будут публиковаться сообщения. Вы можете отписаться в любое время в разделе «Настройки сообщества» → «Вебхуки».';

  @override
  String get channelFollowCommunity => 'Сообщество';

  @override
  String get channelFollowChannel => 'Канал';

  @override
  String get channelFollowAgeWarning =>
      'Это канал с возрастными ограничениями. Обновления могут отправляться только в каналы с возрастными ограничениями.';

  @override
  String get channelFollowContentWarning =>
      'Этот канал содержит предупреждение о контенте. Обновления могут отправляться только в каналы с предупреждением о контенте или возрастным ограничением.';

  @override
  String get channelFollowHiddenHint =>
      'Сообщества и каналы, где вы не можете управлять вебхуками, скрыты.';

  @override
  String get channelFollowEmpty =>
      'Вы не можете управлять вебхуками ни в одном сообществе. Попросите администратора подписаться на этот канал.';

  @override
  String get channelFollowSubmit => 'Подписаться';

  @override
  String get channelFollowFailed => 'Не удалось подписаться на этот канал.';

  @override
  String get channelFollowSuccessTitle => 'Обновления уже в пути!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Сообщения, опубликованные в $sourceName, будут отображаться в #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Понятно!';

  @override
  String get channelFollowBarrier =>
      'Подпишитесь, чтобы получать эти объявления в выбранном вами канале.';

  @override
  String get channelHeaderFollow => 'Подписаться на канал';

  @override
  String get chatMessagePublish => 'Опубликовать';

  @override
  String get chatMessagePublished => 'Опубликовано';

  @override
  String get chatMessagePublishConfirmTitle => 'Опубликовать сообщение?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Это отправит копию в каждый канал, который подписан на этот.';

  @override
  String get chatMessagePublishedToast => 'Сообщение опубликовано';

  @override
  String get chatMessageAlreadyPublished => 'Это сообщение уже опубликовано.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Не удалось опубликовать это сообщение';

  @override
  String get chatMessagePublishFailedBody =>
      'Что-то пошло не так. Повторите попытку через несколько секунд.';

  @override
  String get chatMessagePublishLimitTitle => 'Притормозите';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Вы сможете опубликовать сообщение снова через $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Вы публикуете слишком быстро. Повторите попытку через мгновение.';

  @override
  String get chatMessageDeletePublished =>
      'Это также удалит копии, отправленные в каналы, подписанные на этот канал.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Изменить опубликованное сообщение?';

  @override
  String get chatMessageEditPublishedBody =>
      'Это обновит копии, отправленные в каналы, подписанные на этот канал.';

  @override
  String get chatMessageEditPublishedSave => 'Сохранить';

  @override
  String get chatMessageEditLimitTitle => 'Притормозите';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Вы сможете снова изменить это опубликованное сообщение через $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Вы редактируете это опубликованное сообщение слишком быстро. Повторите попытку через некоторое время.';

  @override
  String get chatMessageOriginalDeleted => '[Исходное сообщение удалено]';

  @override
  String get userTagCommunity => 'Сообщество';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username подписал(а) этот канал на $source. Сообщения, опубликованные там, будут появляться здесь.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username подписал(а) этот канал на $source.';
  }

  @override
  String get publishNudgeNotSent => 'Еще не отправлено подписчикам.';

  @override
  String get publishNudgeHideForever => 'Больше не показывать';

  @override
  String get publishNudgeDismiss => 'Закрыть';

  @override
  String get channelSettingsFollowedChannels => 'Отслеживаемые каналы';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Каналы объявлений, на которые подписан этот канал. Отпишитесь, чтобы перестать получать копии.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Каналы объявлений, на которые подписаны каналы этого сообщества.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Из $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Обновления приостановлены, так как исходный канал больше недоступен.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Отписаться от $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Этот канал перестанет получать копии из указанного канала объявлений.';

  @override
  String get channelSettingsUnfollow => 'Отписаться';

  @override
  String get crosspostCommunityTitle => 'Сообщество';

  @override
  String get crosspostGoToCommunity => 'Перейти в сообщество';

  @override
  String get crosspostJoinCommunity => 'Присоединиться к сообществу';

  @override
  String get crosspostSourceFailed =>
      'Не удалось загрузить это сообщество. Попробуйте еще раз через мгновение.';

  @override
  String crosspostMembers(int count) {
    return 'Участников: $count';
  }

  @override
  String crosspostOnline(int count) {
    return 'В сети: $count';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Неподдерживаемый тип канала';

  @override
  String get channelUnsupportedBody =>
      'Эта версия приложения не поддерживает данный тип канала.';

  @override
  String get channelDetailsUnsupportedChannel => 'Неподдерживаемый канал';

  @override
  String get forumChannelTypeForum => 'Форум';

  @override
  String get forumChannelTypeForumDescription =>
      'Публикации, упорядоченные по темам и тегам';

  @override
  String get forumChannelTypeMedia => 'Медиа';

  @override
  String get forumChannelTypeMediaDescription =>
      'Публикации с изображениями и видео';

  @override
  String get forumNewPost => 'Новая публикация';

  @override
  String get forumNewMediaPost => 'Новая медиапубликация';

  @override
  String get forumSearchPosts => 'Поиск публикаций';

  @override
  String get forumViewOptions => 'Сортировка и вид';

  @override
  String get forumSearchIndexing =>
      'Поиск для этого сообщества ещё готовится. Публикации появятся здесь, как только он будет готов.';

  @override
  String get forumNoPosts => 'Публикаций пока нет';

  @override
  String get forumNoPostsHint => 'Начните здесь первое обсуждение.';

  @override
  String get forumNoSearchResults =>
      'Нет публикаций, соответствующих вашему запросу';

  @override
  String get forumNoSearchResultsHint =>
      'Попробуйте другие слова или очистите фильтр тегов.';

  @override
  String get forumCreateFirstPost => 'Создать первую публикацию';

  @override
  String get forumOlderPosts => 'Более старые публикации';

  @override
  String get forumPostsLoadFailed => 'Не удалось загрузить публикации.';

  @override
  String get forumRetry => 'Повторить';

  @override
  String get forumPostPinned => 'Закреплено';

  @override
  String get forumPostLocked => 'Заблокирована';

  @override
  String get forumPostArchived => 'В архиве';

  @override
  String get forumPostNewBadge => 'Новое';

  @override
  String get forumPostStarterDeleted => 'Исходное сообщение было удалено.';

  @override
  String get forumPostBlockedAuthor =>
      'Публикация заблокированного вами пользователя';

  @override
  String get threadBlockedAuthor => 'Ветка заблокированного вами пользователя';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новых сообщений',
      one: '$count новое сообщение',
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
  String get forumPostReact => 'Добавить реакцию по умолчанию';

  @override
  String get forumOpenPost => 'Открыть публикацию';

  @override
  String get forumEditTags => 'Редактировать теги';

  @override
  String get forumSaveTags => 'Сохранить теги';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выберите не более $count тегов.',
      one: 'Выберите не более $count тега.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Закрепить публикацию';

  @override
  String get forumUnpinPost => 'Открепить публикацию';

  @override
  String get forumMarkPostRead => 'Отметить как прочитанное';

  @override
  String get forumReportPost => 'Пожаловаться на публикацию';

  @override
  String get forumCopyPostLink => 'Скопировать ссылку';

  @override
  String get forumPostGuidelines => 'Правила публикации';

  @override
  String get forumGuidelinesPlaceholder =>
      'Расскажите, что здесь публиковать и как это делать.';

  @override
  String get forumPostTitle => 'Заголовок';

  @override
  String get forumPostMessage => 'Сообщение';

  @override
  String get forumPostMessagePlaceholder =>
      'Напишите первое сообщение публикации';

  @override
  String get forumPostMediaPlaceholder => 'Добавьте подпись';

  @override
  String get forumPostTags => 'Теги';

  @override
  String get forumPostTagsRequired => 'Теги (обязательно)';

  @override
  String get forumPostAddMedia => 'Добавить медиа';

  @override
  String get forumPostAddFile => 'Добавить файл';

  @override
  String get forumPostRemoveAttachment => 'Удалить вложение';

  @override
  String get forumPostSubmit => 'Опубликовать';

  @override
  String get forumPostTitleRequired => 'Укажите заголовок публикации.';

  @override
  String get forumPostMediaRequired =>
      'Чтобы опубликовать здесь, добавьте хотя бы одно изображение или видео.';

  @override
  String get forumPostContentRequired =>
      'Напишите сообщение или добавьте файл.';

  @override
  String get forumSortLatestActivity => 'Недавно активные';

  @override
  String get forumSortCreationTime => 'Дата публикации';

  @override
  String get forumLayoutList => 'Список';

  @override
  String get forumLayoutGallery => 'Галерея';

  @override
  String get forumNewPostsUnread =>
      'Отмечать новые публикации как непрочитанные';

  @override
  String get forumNewPostsUnreadDescription =>
      'Помечать этот канал непрочитанным, когда кто-то создаёт публикацию.';

  @override
  String get forumPostSlowmode => 'Медленный режим для публикаций';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Задержка между созданием публикаций. Участники с правом «$bypassSlowmodePermissionLabel» могут её обходить.';
  }

  @override
  String get forumMessageSlowmode => 'Медленный режим сообщений в публикациях';

  @override
  String get forumMessageSlowmodeDescription =>
      'Медленный режим для сообщений в новых публикациях.';

  @override
  String get forumDefaultAutoArchive => 'Скрывать после бездействия';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Новые публикации архивируются, если в них нет активности в течение этого времени.';

  @override
  String get forumDefaultReaction => 'Реакция по умолчанию';

  @override
  String get forumSetDefaultReaction => 'Выберите эмодзи';

  @override
  String get forumChangeDefaultReaction => 'Изменить';

  @override
  String get forumRemoveDefaultReaction => 'Удалить';

  @override
  String get forumDefaultSortOrder => 'Порядок сортировки по умолчанию';

  @override
  String get forumDefaultLayout => 'Макет по умолчанию';

  @override
  String get forumTagMatchSetting => 'Фильтр по тегам';

  @override
  String get forumTagMatchSome => 'Любой из выбранных тегов';

  @override
  String get forumTagMatchAll => 'Все выбранные теги';

  @override
  String get forumRequireTag => 'Требовать теги';

  @override
  String get forumRequireTagDescription =>
      'При создании публикации нужно выбрать хотя бы один тег.';

  @override
  String get forumHideMediaDownloads =>
      'Скрыть варианты скачивания медиафайлов';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Скрыть скачивание, открытие в браузере и копирование ссылки для изображений и видео в публикациях.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Теги ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Теги помогают находить и фильтровать публикации. Модерируемые теги могут ставить только модераторы.';

  @override
  String get forumCreateTag => 'Создать тег';

  @override
  String get forumEditTag => 'Редактировать тег';

  @override
  String get forumSaveTag => 'Сохранить тег';

  @override
  String get forumDeleteTag => 'Удалить тег';

  @override
  String get forumTagName => 'Название тега';

  @override
  String get forumTagEmoji => 'Эмодзи';

  @override
  String get forumTagRemoveEmoji => 'Убрать эмодзи';

  @override
  String get forumTagModerated => 'Только для модераторов';

  @override
  String get forumTagModeratedDescription =>
      'Ставить и снимать этот тег могут только участники с правом управлять ветками.';

  @override
  String get forumTagModeratedBadge => 'Модерируемый';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Вы сможете снова опубликовать через $seconds секунды.',
      many: 'Вы сможете снова опубликовать через $seconds секунд.',
      few: 'Вы сможете снова опубликовать через $seconds секунды.',
      one: 'Вы сможете снова опубликовать через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Начать в режиме P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Аудио и видео передаются напрямую между участниками с меньшей задержкой. Другие участники могут видеть ваш IP-адрес. Участвовать могут до $maxParticipants человек. Те, кто не может подключиться напрямую, не смогут участвовать, пока кто-нибудь не переключит звонок в обычный режим.';
  }

  @override
  String get voiceP2pStartConfirm => 'Начать в режиме P2P';

  @override
  String get voiceP2pStartStandard => 'Начать обычный звонок';

  @override
  String get voiceP2pJoinTitle => 'Присоединиться к P2P-звонку?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'В этом звонке участники подключаются напрямую. Другие участники могут видеть ваш IP-адрес. Участвовать могут до $maxParticipants человек. Если вы не можете подключиться напрямую, вы не сможете участвовать, пока кто-нибудь не переключит звонок в обычный режим.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'В этом канале разрешены только P2P-звонки. Участники подключаются напрямую и могут видеть ваш IP-адрес. Участвовать могут до $maxParticipants человек. Если вы не можете подключиться напрямую, вы не сможете участвовать.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Присоединиться';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Больше не спрашивать, всегда соглашаться';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Всегда соглашаться на P2P-звонки';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Присоединяться к P2P-звонкам без подтверждения. Другие участники могут видеть ваш IP-адрес.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Прямое соединение. Медиаданные шифруются между участниками.';

  @override
  String get voiceP2pSwitchToStandard => 'Переключиться на обычный звонок';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Все участники звонка перейдут на обычный звонок через сервер.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Не удалось установить прямое соединение. Покиньте звонок или переключите всех на обычный звонок.';

  @override
  String get voiceP2pUnavailableError => 'P2P-звонки сейчас недоступны.';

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
      'Это P2P-звонок, и для подключения нужно ваше согласие.';

  @override
  String get voiceChannelFullError => 'В этом звонке нет свободных мест.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Демонстрация экрана с этого устройства недоступна в P2P-звонках.';

  @override
  String get channelMenuJoinP2p => 'Начать P2P-звонок';

  @override
  String get channelSettingsRtcP2pLabel => 'Только P2P-звонки';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Участники подключаются напрямую и видят IP-адреса друг друга. Перед подключением каждый должен дать согласие. Участвовать могут до $maxParticipants человек.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Не удаётся подключиться напрямую к $name';
  }

  @override
  String get favoritesRenameCategory => 'Переименовать категорию';

  @override
  String get friendAcceptFailedTitle =>
      'Не удалось принять запрос на добавление в друзья';

  @override
  String get friendAcceptUnavailable =>
      'Этот запрос на добавление в друзья больше недоступен. Обновите данные и попробуйте снова.';

  @override
  String get friendAcceptClaimToAccept =>
      'Завершите регистрацию, чтобы принимать запросы на добавление в друзья.';

  @override
  String get friendAcceptFailedMessage =>
      'Не удалось принять запрос на добавление в друзья. Повторите попытку.';

  @override
  String get friendCancelFailedTitle =>
      'Не удалось отменить запрос на добавление в друзья';

  @override
  String get friendIgnoreFailedTitle =>
      'Не удалось проигнорировать запрос на добавление в друзья';

  @override
  String get friendIgnoreFailedMessage =>
      'Не удалось проигнорировать запрос на добавление в друзья. Попробуйте ещё раз.';

  @override
  String get friendRemoveFailedTitle => 'Не удалось удалить друга';

  @override
  String get friendRemoveFailedMessage =>
      'Не удалось удалить этого друга. Попробуйте ещё раз.';

  @override
  String get userBlockFailedTitle => 'Не удалось заблокировать пользователя';

  @override
  String get userBlockSystemAccount => 'Этот аккаунт нельзя заблокировать.';

  @override
  String get userBlockFailedMessage =>
      'Не удалось заблокировать пользователя. Повторите попытку.';

  @override
  String get userUnblockFailedTitle => 'Не удалось разблокировать пользователя';

  @override
  String get userUnblockFailedMessage =>
      'Не удалось разблокировать пользователя. Повторите попытку.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Отменить запрос в друзья пользователю $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Что-то пошло не так';

  @override
  String get errorUnexpectedTryAgain =>
      'Произошла непредвиденная ошибка. Повторите попытку.';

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
  String get errorMessagingPausedTitle => 'Отправка сообщений на паузе';

  @override
  String get errorMessagingPausedMessage =>
      'Отправка сообщений в вашем аккаунте на паузе. Загляните в почту: чтобы продолжить, нужен всего один быстрый шаг.';

  @override
  String get errorFeatureDisabledTitle => 'Функция временно отключена';

  @override
  String get errorFeatureDisabledMessage =>
      'Эта функция приостановлена. Повторите попытку позже.';

  @override
  String get dmErrorStartConversationTitle => 'Не удалось начать этот чат';

  @override
  String get dmErrorCannotMessageMessage =>
      'Возможно, этот пользователь не принимает от вас сообщения, или у вас больше нет общих сообществ.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Этого пользователя больше нет. Обновите данные и попробуйте снова.';

  @override
  String get dmErrorClaimMessage =>
      'Чтобы начать личный чат, нужно подтвердить аккаунт.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Чтобы начать личный чат, нужно подтвердить адрес электронной почты.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'В этой группе слишком много участников';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Вы добавили больше людей, чем допускает групповой чат. Уберите несколько человек и попробуйте снова.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Вы достигли лимита групповых чатов';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'У вас или у кого-то из добавляемых уже открыто максимальное количество групповых чатов. Закройте один и попробуйте снова.';

  @override
  String get groupDmAddFailedTitle => 'Не удалось добавить в группу';

  @override
  String get groupDmInviteFailedTitle =>
      'Не удалось создать ссылку-приглашение';

  @override
  String get dmCloseFailedTitle => 'Не удалось закрыть личный чат';

  @override
  String get groupDmLeaveFailedTitle => 'Не удалось покинуть группу';

  @override
  String get inviteJoinFailedTitle => 'Не удалось присоединиться к сообществу';

  @override
  String get inviteErrorPausedMessage =>
      'Администраторы приостановили приглашения, сейчас присоединиться нельзя.';

  @override
  String get inviteErrorAtCapacityTitle => 'Сообщество заполнено';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Это сообщество достигло максимального количества участников и сейчас не принимает новых.';

  @override
  String get inviteErrorPresenceTitle => 'Требуется подключение к шлюзу';

  @override
  String get inviteErrorPresenceMessage =>
      'Для временных приглашений требуется активное подключение. Проверьте его и попробуйте снова.';

  @override
  String get inviteErrorBannedTitle => 'Вы забанены';

  @override
  String get inviteErrorBannedMessage =>
      'Вы забанены в этом сообществе и не можете присоединиться.';

  @override
  String get inviteErrorIpBannedTitle => 'Ваш IP-адрес забанен';

  @override
  String get inviteErrorIpBannedMessage =>
      'Ваш IP-адрес забанен в этом сообществе, и вы не можете присоединиться.';

  @override
  String get inviteErrorClaimTitle => 'Требуется подтверждение аккаунта';

  @override
  String get inviteErrorClaimMessage =>
      'Сначала добавьте адрес электронной почты и пароль к своему аккаунту.';

  @override
  String get leaveCommunityFailedTitle => 'Не удалось покинуть сообщество';

  @override
  String get leaveCommunityFailedMessage =>
      'Сейчас не удалось покинуть сообщество. Повторите попытку позже.';

  @override
  String get chatSendFailedTitle => 'Сообщение не отправлено';

  @override
  String get chatSendFailedMessage => 'Попробуйте отправить сообщение ещё раз.';

  @override
  String get chatSendTooQuickTitle => 'Вы отправляете сообщения слишком быстро';

  @override
  String get chatRateLimitedMessage =>
      'Притормозите — подождите немного, прежде чем повторить попытку.';

  @override
  String get chatMatureContentTitle => 'Контент для взрослых не разрешен';

  @override
  String get chatMatureContentGuildMessage =>
      'Этот канал не помечен как содержащий контент для взрослых. Контент для взрослых можно отправлять только в каналах, помеченных соответствующим образом. Попросите модератора обновить этот канал, если это необходимо.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Вы или ваш собеседник решили блокировать деликатные медиафайлы в личных сообщениях. Каждый из вас может изменить это в $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Этот чат не помечен как содержащий материалы для взрослых. Владелец чата может включить материалы для взрослых в настройках чата, если всем участникам есть 18 лет или больше.';

  @override
  String get chatFileTooLargeTitle => 'Размер файла слишком большой';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Один или несколько файлов, которые вы пытаетесь загрузить, превышают максимальный размер $maxSize на файл.';
  }

  @override
  String get chatHeavyTitle => 'Ого, это слишком много';

  @override
  String get chatReactionsHeavyMessage =>
      'Слишком много реакций. Удалите некоторые, чтобы добавить новые.';

  @override
  String get chatReactionTimedOut =>
      'Вы не можете добавлять новые реакции, пока у вас тайм-аут.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов',
      one: '$count файла',
    );
    return 'За один раз можно загрузить не более $_temp0. Попробуйте снова с меньшим количеством файлов.';
  }

  @override
  String get chatEditTooQuickTitle =>
      'Вы слишком быстро редактируете сообщения';

  @override
  String get chatEditFailedMessage =>
      'Попробуйте отредактировать сообщение ещё раз.';

  @override
  String get chatDeleteTooQuickTitle => 'Вы слишком быстро удаляете сообщения';

  @override
  String get chatDeleteTooQuickMessage =>
      'Подождите немного, прежде чем удалять другие сообщения.';

  @override
  String get chatDeleteFailedTitle => 'Не удалось удалить сообщение';

  @override
  String get chatDeleteFailedMessage => 'Попробуйте удалить сообщение ещё раз.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Не удалось удалить вложение';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Попробуйте удалить это вложение ещё раз.';

  @override
  String get chatAltTextFailedTitle =>
      'Не удалось обновить альтернативный текст';

  @override
  String get chatAltTextUnknownMessage => 'Этого сообщения больше нет.';

  @override
  String get chatAltTextNoPermission =>
      'Вы не можете редактировать это сообщение.';

  @override
  String get chatAltTextUnavailable =>
      'Редактирование временно недоступно. Повторите попытку позже.';

  @override
  String get chatAltTextFailedMessage =>
      'Не удалось обновить альтернативный текст. Повторите попытку.';

  @override
  String get chatPinFailedTitle => 'Не удалось закрепить сообщение';

  @override
  String get chatUnpinFailedTitle => 'Не удалось открепить сообщение';

  @override
  String get chatPinFailedMessage =>
      'Что-то пошло не так. Повторите попытку позже.';

  @override
  String get chatPinBlockedMessage =>
      'Вы не можете взаимодействовать с этим пользователем прямо сейчас.';

  @override
  String get bookmarkLimitTitle => 'Достигнут лимит закладок';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count закладки',
      many: '$count закладок',
      few: '$count закладки',
      one: '$count закладка',
    );
    return 'У вас уже $_temp0. Удалите одну, чтобы добавить новую.';
  }

  @override
  String get errorContentBlockedTitle => 'Контент заблокирован';

  @override
  String get errorContentBlockedMessage =>
      'Ваше действие не удалось выполнить, так как оно было отмечено нашими системами безопасности. Если вы считаете, что это ошибка, обратитесь в поддержку.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Ваше действие не удалось выполнить, так как оно было отмечено нашими системами безопасности. Если вы считаете, что это ошибка, обратитесь к администраторам этого экземпляра.';

  @override
  String get channelDeletedToast => 'Канал удалён';

  @override
  String get categoryDeletedToast => 'Категория удалена';

  @override
  String get channelDeleteNoPermissionTitle => 'Вы не можете удалить это';

  @override
  String get channelDeleteNoPermissionChannel =>
      'У вас нет разрешения на удаление этого канала.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'У вас нет разрешения на удаление этой категории.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Уже удалено';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Этого канала больше не существует. Возможно, он уже был удален.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Этой категории больше не существует. Возможно, она уже была удалена.';

  @override
  String get channelDeleteFailedChannelTitle => 'Не удалось удалить этот канал';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Не удалось удалить эту категорию';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Не удалось обновить разрешения канала';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Не удалось сохранить настройки канала';

  @override
  String get emojiSlotsFullTitle => 'Нет свободных слотов для эмодзи';

  @override
  String get stickerSlotsFullTitle => 'Нет доступных слотов для стикеров';

  @override
  String get emojiSomeFailedMessage =>
      'Проверьте эти файлы и повторите попытку с меньшими или более простыми изображениями.';

  @override
  String get emojiNameInvalidCharacters =>
      'Названия эмодзи могут содержать только буквы, цифры и подчёркивания.';

  @override
  String get emojiErrorGoneTitle => 'Этого эмодзи больше нет';

  @override
  String get emojiRenameGoneMessage =>
      'Возможно, оно было удалено. Название вернулось к прежнему.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Вы не можете переименовать этот эмодзи';

  @override
  String get emojiRenameNoPermissionMessage =>
      'У вас нет разрешения на переименование этого эмодзи. Имя было возвращено к предыдущему.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Пожалуйста, подождите немного и попробуйте переименовать ещё раз.';

  @override
  String get emojiRenameFailedMessage =>
      'Имя вернулось к прежнему. Попробуйте ещё раз чуть позже.';

  @override
  String get emojiDeleteGoneMessage => 'Похоже, оно уже было удалено.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Вы не можете удалить этот эмодзи';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'У вас нет разрешения на удаление этого эмодзи.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Пожалуйста, подождите немного и попробуйте удалить снова.';

  @override
  String get stickerTooLargeTitle => 'Стикер слишком большой';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Сервис загрузки отклонил этот стикер, так как его размер превышает $maxSize. Попробуйте файл меньшего размера, более простое изображение или более короткую анимацию.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Что-то пошло не так при подготовке стикера. Попробуйте другой файл или повторите попытку через минуту.';

  @override
  String get stickerUpdateFailedTitle => 'Не удалось обновить этот стикер';

  @override
  String get moderationTimeoutFailed =>
      'Не удалось отправить участника в тайм-аут. Повторите попытку.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Не удалось снять тайм-аут. Повторите попытку.';

  @override
  String get moderationKickFailed =>
      'Не удалось исключить участника. Повторите попытку.';

  @override
  String get moderationBanFailed =>
      'Не удалось забанить участника. Повторите попытку.';

  @override
  String get transferOwnershipFailedTitle =>
      'Не удалось передать права владельца';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Сейчас не удалось передать права владельца пользователю $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Не удалось снять бан';

  @override
  String get voiceModerationNoPermissionTitle => 'Вы не можете это сделать';

  @override
  String get voiceModerationNoPermissionMessage =>
      'У вас нет разрешения на это действие с этим участником.';

  @override
  String get voiceModerationLeftTitle => 'Участник вышел из звонка';

  @override
  String get voiceModerationLeftMessage =>
      'Этот участник больше не подключен к голосовому каналу.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Участник не найден';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Этого участника больше нет в сообществе. Обновите данные и попробуйте снова.';

  @override
  String get voiceJoinTimedOut =>
      'Вы не можете присоединиться, пока находитесь в тайм-ауте.';

  @override
  String get voiceJoinClaimAccount =>
      'Подтвердите аккаунт, чтобы присоединиться к этому голосовому каналу.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Подтвердите аккаунт, чтобы начать или присоединиться к звонкам 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'В этом голосовом канале достигнут лимит пользователей. Попробуйте позже или присоединитесь к другому каналу.';

  @override
  String get voiceJoinConnectionLimit =>
      'Вы достигли лимита подключений для этого голосового канала.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Этот голосовой канал больше недоступен.';

  @override
  String get avatarUploadFailedTitle => 'Не удалось загрузить аватар';

  @override
  String get bannerUploadFailedTitle => 'Не удалось загрузить баннер';

  @override
  String get animatedImageUseStatic => 'Загрузите статичное изображение.';

  @override
  String get passkeyDeleteFailedTitle => 'Не удалось удалить ключ доступа';

  @override
  String get premiumPaymentsUnavailableTitle => 'Платежи недоступны';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Платежи временно недоступны. Пожалуйста, попробуйте ещё раз через некоторое время.';

  @override
  String get premiumNoSubscriptionTitle => 'Нет активной подписки';

  @override
  String get premiumNoSubscriptionMessage =>
      'Нам не удалось найти активную подписку в этом аккаунте. Обновите данные и попробуйте ещё раз.';

  @override
  String get premiumAlreadyCancelingTitle => 'Отмена уже запланирована';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Отмена подписки уже запланирована на конец расчётного периода.';

  @override
  String get premiumNotCancelingTitle => 'Отмена подписки не запланирована';

  @override
  String get premiumNotCancelingMessage =>
      'Отмена подписки не запланирована, поэтому возобновлять нечего.';

  @override
  String get premiumCancelFailedTitle => 'Не удалось отменить подписку';

  @override
  String get premiumCancelFailedMessage =>
      'Что-то пошло не так при отмене подписки. Повторите попытку через минуту.';

  @override
  String get premiumReactivateFailedTitle =>
      'Не удалось повторно активировать подписку';

  @override
  String get premiumReactivateFailedMessage =>
      'Что-то пошло не так при повторной активации подписки. Повторите попытку через минуту.';

  @override
  String get premiumRefundConfirmTitle =>
      'Вернуть деньги за последнюю покупку?';

  @override
  String get premiumRefundConfirmBody =>
      'Это вернет средства по последнему счету и отменит связанную с ним подписку. Вы не сможете самостоятельно вернуть средства в течение 30 дней.';

  @override
  String get premiumRefundConfirm => 'Вернуть деньги за покупку';

  @override
  String get premiumRefundIssuedToast =>
      'Возврат средств оформлен. Поступление средств может занять несколько рабочих дней.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Срок возврата истёк';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'С момента вашей последней покупки прошло слишком много времени, чтобы оформить возврат. Обратитесь в службу поддержки по вопросам оплаты.';

  @override
  String get premiumRefundCooldownTitle => 'Вы недавно оформляли возврат';

  @override
  String get premiumRefundCooldownMessage =>
      'Вы недавно уже использовали самостоятельный возврат средств. Вы сможете вернуть средства снова, как только закончится период ожидания.';

  @override
  String get premiumRefundNothingTitle => 'Возвращать нечего';

  @override
  String get premiumRefundNothingMessage =>
      'Нам не удалось найти недавнюю покупку для возврата на этом аккаунте.';

  @override
  String get premiumRefundFailedTitle =>
      'Не удалось вернуть средства за эту покупку';

  @override
  String get premiumRefundFailedMessage =>
      'Что-то пошло не так при оформлении возврата. Если это повторится, обратитесь в службу поддержки.';

  @override
  String get premiumVerifyEmailTitle => 'Сначала подтвердите почту';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Чтобы приобрести $productName, вам нужно подтвердить адрес электронной почты.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Оформление заказа недоступно';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Оформление заказа для этого аккаунта заблокировано. Если вам нужна помощь, свяжитесь с нами по адресу $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Оформление заказа для этого аккаунта заблокировано.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Не удаётся подключиться к $domain. Проверьте подключение к интернету и повторите попытку.';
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
